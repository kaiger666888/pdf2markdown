**Document Title** Requirements on I2C Driver

**Document Change History**

1 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1100

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-12-0) 13

[6 References](#page-13-0) 14

[A Change history of AUTOSAR traceable items](#page-14-0) 15

3 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

[lease R24-11](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [A.1.1 Added Requirements in R24-11](#page-14-2) . . . . . . . . . . . . . . . . . 15 [A.1.2 Changed Requirements in R24-11](#page-14-3) . . . . . . . . . . . . . . . . 15 [A.1.3 Deleted Requirements in R24-11](#page-14-4) . . . . . . . . . . . . . . . . . 15

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-14-1)

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.1 I2C Driver, common functionality](#page-6-2) . . . . . . . . . . . . . . . . . 7 [4.1.2 Asynchronous I2C functionality](#page-6-3) . . . . . . . . . . . . . . . . . . 7 [4.1.3 Synchronous I2C functionality](#page-6-4) . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 External standard](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.2 Initialization](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.3 Configuration](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.4 Normal Operation](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

<span id="page-3-0"></span>**1 Scope of Document**

This document specifies requirements on the I2C Driver module.

4 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling, ...).

5 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

<span id="page-4-1"></span>**2.1 Document Conventions**

<span id="page-4-2"></span>**2.2 Requirements Guidelines**

the following headlines (where applicable):

Functional Requirements:

• Normal Operation.

• Fault Operation.

• ...

• ...

• Shutdown Operation.

Non-Functional Requirements:

• Timing Requirements.

• Resource Usage.

• Usability.

• Initialization.

([\[1\]](#page-13-1)).

Traceability ([\[1\]](#page-13-1)).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-13-2).

**Abbreviation / Acronym Description**

SCL Serial Clock SDA Serial Data

**Terms Description**

The glossary below includes acronyms and abbreviations relevant to I2C Driver that

<span id="page-5-4"></span>Controller A device controlling other devices ([Target](#page-5-1)s). Further it initiates

Formerly known as "Master".

Formerly known as "Slave".

Rx Reception (in the context of bus communication)

<span id="page-5-1"></span>Target A device being addressed by a Controller device.

data itself. active request An active request is an ongoing transmission.

TX Transmission (in the context of bus communication)

<span id="page-5-5"></span><span id="page-5-2"></span>Sequence A Sequence is a number of consecutive [Job](#page-5-2)s to transmit. Job A Job is a software exchange medium for data that are defined

<span id="page-5-3"></span>Request Queue A request queue queues only the tranmission request without the

pending request An pending request is an queued [transmission request](#page-5-3).

6 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

a transfer, generates clock signals and terminates a transfer.

with the same criteria: Config. Parameters, Number of Data ele-

ments with the same size and data pointers.

<span id="page-6-0"></span>**4 Requirements Specification**

Serial Data Line (SDA) and a Serial Clock Line (SCL).

configuration that specifies specific parameters.

<span id="page-6-3"></span>**4.1.2 Asynchronous I2C functionality**

I2C Sequences can be priority controlled.

<span id="page-6-4"></span>**4.1.3 Synchronous I2C functionality**

different devices on I2C busses.

An I2C (Inter-Integrated Circuit) bus is a multi-node bus system, where the [Con](#page-5-4)[troller](#page-5-4) initiates communication with a [Target](#page-5-1) device. The I2C protocol uses a 2-wire interface for serial communication. Data transmission is facilitated through a

The I2C module provides Job-based read write, and transfer access to various devices on the I2C bus. Jobs can be combined and transmitted in a sequential manner. These Sequences can potentially be sorted by priorities if implemented. They have a static

In the I2C system, a device is typically identified by the I2C hardware unit being used and the associated device address. The module functions exclusively as an I2C [Con-](#page-5-4)

This part of the I2C Driver provides asynchronous read, write and transfer access to different devices on I2C busses and callback notifications. The access to the different

This part of the I2C Driver provides synchronous read, write and transfer access to

7 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

[troller](#page-5-4), controlling the data flow and addressing of devices on the bus.

<span id="page-6-2"></span>**4.1.1 I2C Driver, common functionality**

<span id="page-6-1"></span>**4.1 Functional Overview**

<span id="page-7-0"></span>**4.2 Functional Requirements**

<span id="page-7-5"></span>**[CP\_RS\_I2C\_00016] I2C Driver Compliance with UM10204 I2C-Bus Specification**

*Description:* The I2C driver shall be compliant with UM10204 I2C-bus specification and user

https://www.nxp.com/docs/en/user-guide/UM10204.pdf

*Description:* The I2C driver shall provide a service to setup transmission relevant

parameters such as buffers and the number of data elements.

8 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

manual Rev. 7.0 - 1 October 2021.

<span id="page-7-4"></span>**[CP\_RS\_I2C\_00002] I2C Driver Transmission Setup** d

*Rationale:* To prepare a fault free transmission.

–

<span id="page-7-1"></span>**4.2.1 External standard**

*Rationale:* – *Use Case:* – *Dependencies:* –

<span id="page-7-2"></span>**4.2.2 Initialization**

<span id="page-7-3"></span>**4.2.3 Configuration**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

*Supporting Material:*

d

c

<span id="page-8-0"></span>**4.2.4 Normal Operation**

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

*Rationale:* – *Use Case:* – *Dependencies:* –

<span id="page-8-1"></span>**[CP\_RS\_I2C\_00003] I2C Driver Data Transfer Speeds** d

• Standard-mode (Sm)

• Fast-mode Plus (Fm+)

• Ultra Fast-mode (UFm)

<span id="page-8-2"></span>**[CP\_RS\_I2C\_00004] I2C Driver Multi Controller Mode** d

*Description:* The I2C Driver shall support the configuration of Multi Controler Mode.

*Rationale:* To ensure that, if more than one controller simultaneously attempts to control

the bus, only one of them is allowed to so that no message will be corrupted.

As a clarifying example: Microcontroller A and microcontroller B want to put information on the bus at the same time. A produces a '1' and B produces a '0'.

Now A stops sending due to arbitration loss and B can keep going.

9 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

Additional Information:

Hardware.

–

–

• High-speed mode (Hs-mode)

• Fast-mode (Fm)

The I2C driver shall support the configuratiopn of the data transfer modes:

The configuration shall limit the data transfer modes supported by the

<span id="page-9-0"></span>**[CP\_RS\_I2C\_00005] I2C Driver 7-bit and 10-bit Bus Addressing Modes** d

Additional Information:

number of targets can be increased. *Rationale:* 10-bit addressing expands the number of possible addresses.

<span id="page-9-2"></span>**[CP\_RS\_I2C\_00017] Independent Treatment of Each Hardware Unit** d

<span id="page-9-1"></span>**[CP\_RS\_I2C\_00006] I2C Driver Queuing Mechanism for Sequences** d

The same [sequence](#page-5-5) can be queued only once.

10 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

*Rationale:* To guarantee continuous transmissions on the I2C-bus.

The I2C driver shall support for different [sequence](#page-5-5)s a queuing mechanism

*Description:* The I2C driver shall support independent transmissions of a [sequence](#page-5-5)s per

The I2C driver shall support both 7-bit and 10-bit bus addressing modes.

Usually, a fully functional header consists of 8 bits. The target address, that is 7 bits long followed by one bit for data direction. Due to 7-bit addressing the number of [Target](#page-5-1) devices is limited to 128. By using 10-bit addressing, the

*Description:*

*Supporting Material:*

c

c

*Use Case:* – *Dependencies:* –

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

–

–

–

hardware unit.

Additional Information:

<span id="page-10-0"></span>**[CP\_RS\_I2C\_00007] I2C Driver Support for Asynchronous, Interrupt Driven**

The I2C driver shall support asynchronous, interrupt driven transmit/ read operations. This functionality shall allow reading/ writing data to/from the selected I2C device, giving the following parameters to the driver:

• Pointer to TX transmission data location (equals Null Pointer in case of a

• Pointer to RX transmission data location (equals Null Pointer in case of a

**Transmit/ Read Operations**

d

*Description:*

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:* –

c

d

*Upstream requirements:* [RS\\_BRF\\_01056](#page-12-1)

• [Job](#page-5-2)

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-12-1)

• [Job](#page-5-2)

• Address of the [Job](#page-5-2)

read operation)

write operation)

• Length if the transmission

**Transmit/ Read Operations**

• Address of the [Job](#page-5-2)

read operation)

write operation)

• Length if the transmission

This action shall be done asynchronously.

<span id="page-10-1"></span>**[CP\_RS\_I2C\_00008] I2C Driver Support for Synchronous, Non-interrupt Driven**

The I2C driver shall support synchronous, non-interrupt driven transmit/ read operations. This functionality shall allow reading/ writing data to/from the selected I2C device, giving the following parameters to the driver:

• Pointer to TX transmission data location (equals Null Pointer in case of a

• Pointer to RX transmission data location (equals Null Pointer in case of a

This action shall be done synchronously with the call of function.

5

11 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

4

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

–

–

<span id="page-11-0"></span>**[CP\_RS\_I2C\_00012] I2C Driver Error Handling** d

<span id="page-11-1"></span>**[CP\_RS\_I2C\_00015] I2C Target device support** d

*Description:* The I2C driver shall support Target devices

*Description:* The I2C driver shall provide specific error handling.

*Rationale:* To help the driver identify and respond appropriately to different errors. *Use Case:* An I2C reset if SCL is stuck or sending 9 clock pulses if SDA is stuck.

12 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

*Supporting Material:*

c

c

c

[\[CP\\_RS\\_I2C\\_00007\]](#page-10-0) [\[CP\\_RS\\_I2C\\_00008\]](#page-10-1)

<span id="page-12-0"></span>**5 Requirements Tracing**

<span id="page-12-1"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

**Requirement Description Satisfied by**

provide standardized interfaces

of these.

The following table references the features specified in [\[3\]](#page-13-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

13 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

<span id="page-13-0"></span>**6 References**

<span id="page-13-2"></span>[2] Glossary

<span id="page-13-1"></span>[1] Standardization Template

<span id="page-13-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

14 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

<span id="page-14-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R24-11**

[\[CP\\_RS\\_I2C\\_00002\]](#page-7-4) I2C Driver Transmission Setup [\[CP\\_RS\\_I2C\\_00003\]](#page-8-1) I2C Driver Data Transfer Speeds [\[CP\\_RS\\_I2C\\_00004\]](#page-8-2) I2C Driver Multi Controller Mode

Operations

Operations

[\[CP\\_RS\\_I2C\\_00012\]](#page-11-0) I2C Driver Error Handling [\[CP\\_RS\\_I2C\\_00015\]](#page-11-1) I2C Target device support

<span id="page-14-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-14-4"></span>**A.1.3 Deleted Requirements in R24-11**

[\[CP\\_RS\\_I2C\\_00005\]](#page-9-0) I2C Driver 7-bit and 10-bit Bus Addressing Modes [\[CP\\_RS\\_I2C\\_00006\]](#page-9-1) I2C Driver Queuing Mechanism for Sequences

[\[CP\\_RS\\_I2C\\_00016\]](#page-7-5) I2C Driver Compliance with UM10204 I2C-Bus Specification

**Table A.1: Added Requirements in R24-11**

15 of 15 Document ID 1100: AUTOSAR\_CP\_RS\_I2CDriver

[\[CP\\_RS\\_I2C\\_00017\]](#page-9-2) Independent Treatment of Each Hardware Unit

<span id="page-14-2"></span>**A.1.1 Added Requirements in R24-11**

**Number Heading**

[\[CP\\_RS\\_I2C\\_00007\]](#page-10-0)

[\[CP\\_RS\\_I2C\\_00008\]](#page-10-1)

none

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-14-1"></span>**A.1 Traceable item history of this document according to AU-**

I2C Driver Support for Asynchronous, Interrupt Driven Transmit/ Read

I2C Driver Support for Synchronous, Non-interrupt Driven Transmit/ Read