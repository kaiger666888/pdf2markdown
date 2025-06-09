**Document Title** Requirements on Module XCP

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

• Added requirements tracing

published

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 429

• Removing the limitation "Flash

purposes"

• Editorial changes

• Editorial changes

• formal updates to

(TPS\_STDT\_00078)

transmission capabilities

documents

Programming for ECU development

• Link SRS requirements to new feature

TPS\_standardizationTemplate

• Added support for deactivation of

4

Administration • Initial Release

2 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Requirements Specification](#page-6-0) 7

[4 Requirements Tracing](#page-14-0) 15

[5 References](#page-15-0) 16

[A Change history of AUTOSAR traceable items](#page-16-0) 17

[lease R22-11](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.1.1 Added Specification Items in R22-11](#page-17-1) . . . . . . . . . . . . . . . 18 [A.1.2 Changed Specification Items in R22-11](#page-17-2) . . . . . . . . . . . . . 18 [A.1.3 Deleted Specification Items in R22-11](#page-18-0) . . . . . . . . . . . . . . 19

[lease R23-11](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.2.1 Added Requirements in R23-11](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.2.2 Changed Requirements in R23-11](#page-19-0) . . . . . . . . . . . . . . . . 20 [A.2.3 Deleted Requirements in R23-11](#page-19-1) . . . . . . . . . . . . . . . . . 20

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-17-0)

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-18-1)

4 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

[3.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Functional Requirements](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.1 General](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.2 Features](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2.3 Initialisation](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.2.4 Normal Operation](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.2.5 Shutdown Operation](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.2.6 Fault Operation](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.3 Non-Functional Requirements \(Qualities\)](#page-13-4) . . . . . . . . . . . . . . . . . . 14

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

This document defines general rules and formats for requirements specification within

The AUTOSAR Requirements on XCP specifies the XCP feature-set, which shall be

5 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

AUTOSAR. It shall be used as a basis for each requirements document.

supported by the AUTOSAR XCP Software Specification document.

A detailed list can be found on Chapter 4.2 "Functional Requirements".

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

Engineering Task Force IETF).

force of these words.

the specification.

different course.

this label.

provides.)

([\[1\]](#page-15-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

In requirements, the following specific semantics shall be used (based on the Internet

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

6 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

<span id="page-6-0"></span>**3 Requirements Specification**

**XCP provides the following basic features:**

• Online memory calibration (read / write access)

• Calibration data page initialization and switching

• Flash Programming for ECU development purposes

**XCP improves the following features compared to CCP 2.1:**

7 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

• Various transportation layers (CAN, Ethernet (TCP/IP, UDP), USB,...)

• Synchronous data acquisition

• Synchronous data stimulation

• Block communication mode

• Timestamped data transfer

• Priorization of data transfer

• compatibility and specification

• efficiency and throughput

• power-up data transfer

• data page freezing

• auto configuration

• flash programming.

• Atomic bit modification

• Bitwise data stimulation

• Interleaved communication mode

• Synchronization of data transfer

• Dynamic data transfer configuration

XCP is an ASAM standard for calibration purpose of an ECU. This protocol provides

<span id="page-6-1"></span>**3.1 Functional Overview**

the following functionality:

**XCP was designed according to the following principles:**

top of the Socket Adaptor.

within the layered architecture.

BSW Layered Software Architecture

• Efficient communication

**interfaces / Socket Adaptor** d

c*[\(RS\\_BRF\\_01016,](#page-14-1) [RS\\_BRF\\_01656\)](#page-14-2)*

**receive APIs of the Bus Interfaces** d

*Rationale:* Usage of available APIs

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

*Use Case:* Transmit and receive XCP Messages

<span id="page-7-1"></span>**3.2.1 General**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

• Simple Slave implementation

<span id="page-7-0"></span>**3.2 Functional Requirements**

• Minimal Slave resource consumption (RAM, ROM, runtime)

<span id="page-7-2"></span>**[SRS\_Xcp\_29001] The AUTOSAR XCP module shall be located above the bus**

*Rationale:* Due to performance reason, the AUTOSAR XCP is located as low as possible

<span id="page-7-3"></span>**[SRS\_Xcp\_29002] The AUTOSAR XCP shall make use of the data transmit- and**

SWS FlexRay Interface, SWS CAN Interface, SWS Socket Adaptor

8 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

*Description:* For sending and transmission of XCP Messages, the corresponding APIs provided by the bus specific interfaces shall be used

Within the AUTOSAR layered architecture, the AUTOSAR XCP module shall be located above the bus specific interfaces (CAN, FlexRay) and for Ethernet on

<span id="page-8-0"></span>**[SRS\_Xcp\_29003] The AUTOSAR XCP messages shall be identified by unique**

*Description:* Unique PDU-IDs have to be assigned to the the XCP messages by

BSW Layered Software Architecture

<span id="page-8-1"></span>**[SRS\_Xcp\_29004] The XCP Specification Version 1.1 shall be used** d

*Description:* The XCP Specification Version 1.1 shall be used for implementation

*Rationale:* XCP Specification Version 1.1 is the latest Version available for AUTOSAR at

*Description:* XCP on CAN shall be supported as described within the ASAM "XCP Transport

*Rationale:* It shall be possible to exchange XCP data using the CAN communications bus

*Description:* XCP on FlexRay shall be supported as described within the ASAM "XCP

*Rationale:* It shall be possible to exchange XCP data using the FlexRay communications

5

9 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

Transport Layer on FlexRay" specification

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

http://www.asam.net/doc\_int/getfile/getfile.php?id=239&memberlogin=

*Rationale:* PDU-IDs are used by the Bus Interfaces to route the PDUs to the assigned target AUTOSAR modules (PDUR, NM, TP, XCP, CDD)

configuration

*Use Case:* Routing / Scheduling

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_01024\)](#page-14-4)*

*Use Case:* Calibration purpose

this time

<span id="page-8-2"></span>**[SRS\_Xcp\_29005] XCP on CAN shall be supported** d

*Use Case:* Calibration/Stimulation purpose

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_01704\)](#page-14-5)*

bus

*Use Case:* Calibration/Stimulation purpose

Layer on CAN" specification

<span id="page-8-3"></span>**[SRS\_Xcp\_29006] XCP on FlexRay shall be supported** d

**PDU-IDs** d

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01656\)](#page-14-2)*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

4

*Description:* XCP on Ethernet shall be supported as described within the ASAM "XCP

*Rationale:* It shall be possible to exchange XCP data using the Ethernet communications

<span id="page-9-2"></span>**[SRS\_Xcp\_29008] The code generator of the XCP Module shall generate the A2L**

should also be used for the configuration of the XCP Master.

<span id="page-9-3"></span>**[SRS\_Xcp\_29009] The slave shall transfer the contents of the elements defined**

*Description:* The slave has to transfer the contents of the elements defined in each ODT of

10 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

*Description:* The code generator of the XCP Module shall generate the A2L IF\_DATA

section, based on the configuration of XCP.

*Use Case:* Ensure consistency of XCP Master and XCP Slave configuration.

http://www.asam.net/doc\_int/getfile/getfile.php?id=376&memberlogin=

Transport Layer on Ethernet" specification, using TCP/IP and/or UDP

http://www.asam.net/doc\_int/getfile/getfile.php?id=240&memberlogin=

The configuration information of the XCP Slave (AUTOSAR XCP Module)

http://www.asam.net/doc\_int/getfile/getfile.php?id=240&memberlogin=

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

<span id="page-9-0"></span>**3.2.2 Features**

**IF\_DATA section** d

*Dependencies:* –

*Rationale:* -

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_01752\)](#page-14-6)*

bus

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_01776\)](#page-14-7)*

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

*Use Case:* Calibration purpose

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

**in each ODT of the DAQ-list to the master** d

the DAQ-list to the master.

*Use Case:* Calibration/Stimulation purpose

<span id="page-9-1"></span>**[SRS\_Xcp\_29007] XCP on Ethernet shall be supported** d

<span id="page-10-0"></span>**[SRS\_Xcp\_29010] Synchronous Data Stimulation shall be the inverse mode of**

each ODT of the DAQ-list to the slave.

Synchronous Data Stimulation is the inverse mode of Synchronous Data Acquisition. The master has to transfer the contents of the elements defined in

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

<span id="page-10-1"></span>**[SRS\_Xcp\_29011] Multiple direct successive packets without acknowledge shall**

*Description:* Multiple direct successive packets without acknowledge can be sent / received

<span id="page-10-2"></span>**[SRS\_Xcp\_29012] The XCP master shall already send the next request before**

*Description:* The XCP master may already send the next request before having received the

<span id="page-10-3"></span>**[SRS\_Xcp\_29013] It shall be possible to configure the DAQ Lists dynamically** d

*Rationale:* Allow flexibility for selection of different data/signal values to be transmitted

11 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

**Synchronous Data Acquisition** d

*Use Case:* Stimulation purpose

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

*Rationale:* Speed up data transfer

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

*Use Case:* Stimulation/Calibration purpose

*Use Case:* Stimulation/Calibration purpose

*Rationale:* Speed up memory uploads and downloads

**having received the response on the previous request** d

response on the previous request.

*Description:* It shall be possible to configure the DAQ Lists dynamically

*Use Case:* Stimulation/Calibration purpose

*Description:*

*Supporting Material:*

*Rationale:* -

*Dependencies:* –

**be sent / received** d

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

<span id="page-11-0"></span>**[SRS\_Xcp\_29014] It shall be possible to transmit a timestamp within the XCP**

*Rationale:* Timing information of the XCP packets are important for the XCP master to be able to reorder the received XCP packets if necessary

<span id="page-11-1"></span>**[SRS\_Xcp\_29015] It shall be possible to bypass data by making use of Synchronous Data Acquisition and Synchronous Data Stimulation simultaneously**

Acquisition and Synchronous Data Stimulation simultaneously.

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

The master can request the slave to answer the current active PAGE. The XCP slave shall be able to switch to another page if this is requested by the XCP

*Dependencies:* Support of Synchronous Data Acquisition and Synchronous Data Stimulation,

<span id="page-11-2"></span>**[SRS\_Xcp\_29016] The feature "Seed&Key" shall be used for protection handling**

*Use Case:* The need for information hiding is different, depending on the project phase

*Use Case:* Data Page switching is required for high end ECUs because of the huge

amount of different data/variables to be transmitted via XCP 5

12 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

*Description:* It shall be possible to bypass data by making use of Synchronous Data

*Rationale:* Including additional calculation / manipulation of data

interaction with AUTSAR RTE required

*Description:* The feature "Seed&Key" is used for protection handling purpose.

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

*Description:* It shall be possible to transmit a timestamp within the XCP packet

*Use Case:* Reordering received XCP packets

*Use Case:* Calibration / Stimulation purpose

SWS RTE

*Rationale:* Secure access to the XCP slave's memory

<span id="page-11-3"></span>**[SRS\_Xcp\_29018] Page switching shall be supported** d

master at any point in time.

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

**packet** d

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**purpose** d

*Supporting Material:*

*Description:*

*Dependencies:* –

d

4

<span id="page-12-0"></span>**[SRS\_Xcp\_29019] DAQ configuration storing with power-up data transfer (RE-**

the RESUME mode to the XCP master autonomously. *Rationale:* The purpose of the resume mode is to enable automatic data transfer (DAQ, STIM) directly after the power up of the XCP slave *Use Case:* Calibration data are immediately needed after power-up of an ECU for

optimization purpose (e.g. optimization of engine start behaviour).

<span id="page-12-2"></span>**[SRS\_Xcp\_29021] The XCP shall provide a feature to enable and disable commu-**

*Description:* The XCP shall provide a feature to enable and disable communication on

*Use Case:* Allowing only requested channel communication in order to use bandwidth

<span id="page-12-1"></span>**[SRS\_Xcp\_29020] Flash Programming for ECU development purposes** d

*Description:* XCP shall support flash programming as described within the ASAM "XCP

*Rationale:* Speeding up ECU development purposes through enabling programming

ASAM\_XCP\_Part2-Protocol-Layer-Specification\_V1-1-0.pdf

13 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

specific channel (TX capabilities)

Protocol Layer Specification".

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

http://www.asam.net/doc\_int/getfile/getfile.php?id=238&memberlogin=

The XCP master requests the XCP slave to set the RESUME bit of selected DAQ lists. After power-up, the slave has to restore the DAQ lists and indicate

*Dependencies:* –

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

**SUME mode) shall be supported** d

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

effectively

–

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

feature.

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264\)](#page-14-3)*

**nication on specific channel** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-13-5"></span>**[SRS\_Xcp\_29017] The AUTOSAR XCP module shall implement an interface for**

This service shall initialize all global variables of the module.

The AUTOSAR XCP module shall operate as described within the ASAM XCP Specification Version 1.1. Please refer to [http://www.asam.net/doc\\_int/getfile/](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin=)

The AUTOSAR XCP module shall operate as described within the ASAM XCP Specification Version 1.1. Please refer to [http://www.asam.net/doc\\_int/getfile/](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin=)

The AUTOSAR XCP module shall operate as described within the ASAM XCP Specification Version 1.1. Please refer to [http://www.asam.net/doc\\_int/getfile/](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin=)

14 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

*Use Case:* Set the AUTOSAR XCP module into a defined state

c*[\(RS\\_BRF\\_01656,](#page-14-2) [RS\\_BRF\\_02264,](#page-14-3) [RS\\_BRF\\_01136\)](#page-14-8)*

The AUTOSAR XCP module implements an interface for initialization.

<span id="page-13-0"></span>**3.2.3 Initialisation**

*Dependencies:* –

<span id="page-13-1"></span>**3.2.4 Normal Operation**

<span id="page-13-2"></span>**3.2.5 Shutdown Operation**

<span id="page-13-3"></span>**3.2.6 Fault Operation**

Not applicable.

*Rationale:* Basic functionality.

–

[getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin=).

[getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin=).

[getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin=).

<span id="page-13-4"></span>**3.3 Non-Functional Requirements (Qualities)**

**initialization.** d

*Description:*

*Supporting Material:*

<span id="page-14-0"></span>**4 Requirements Tracing**

<span id="page-14-1"></span>**[RS\_BRF\_01016]** AUTOSAR shall provide a modular

<span id="page-14-4"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

<span id="page-14-8"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-14-2"></span>**[RS\_BRF\_01656]** AUTOSAR communication shall support XCP

<span id="page-14-5"></span>**[RS\_BRF\_01704]** AUTOSAR communication shall

<span id="page-14-6"></span>**[RS\_BRF\_01752]** AUTOSAR communication shall

<span id="page-14-7"></span>**[RS\_BRF\_01776]** AUTOSAR communication shall

<span id="page-14-3"></span>**[RS\_BRF\_02264]** AUTOSAR shall support XCP for

data

support FlexRay

support Ethernet

system start-up

**Requirement Description Satisfied by**

design inside software layers

configured BSW data resolved after

support the CAN communication bus

setting measurement and calibration

of these.

The following table references the features specified in [\[2\]](#page-15-2) and links to the fulfillments

[\[SRS\\_Xcp\\_29001\]](#page-7-2)

[\[SRS\\_Xcp\\_29003\]](#page-8-0)

[\[SRS\\_Xcp\\_29017\]](#page-13-5)

[\[SRS\\_Xcp\\_29021\]](#page-12-2)

[\[SRS\\_Xcp\\_29005\]](#page-8-2)

[\[SRS\\_Xcp\\_29006\]](#page-8-3)

[\[SRS\\_Xcp\\_29007\]](#page-9-1)

[\[SRS\\_Xcp\\_29021\]](#page-12-2)

**Table 4.1: RequirementsTracing**

15 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

[\[SRS\\_Xcp\\_29001\]](#page-7-2) [\[SRS\\_Xcp\\_29002\]](#page-7-3) [\[SRS\\_Xcp\\_29003\]](#page-8-0) [\[SRS\\_Xcp\\_29004\]](#page-8-1) [\[SRS\\_Xcp\\_29005\]](#page-8-2) [\[SRS\\_Xcp\\_29006\]](#page-8-3) [\[SRS\\_Xcp\\_29007\]](#page-9-1) [\[SRS\\_Xcp\\_29008\]](#page-9-2) [\[SRS\\_Xcp\\_29009\]](#page-9-3) [\[SRS\\_Xcp\\_29010\]](#page-10-0) [\[SRS\\_Xcp\\_29011\]](#page-10-1) [\[SRS\\_Xcp\\_29012\]](#page-10-2) [\[SRS\\_Xcp\\_29013\]](#page-10-3) [\[SRS\\_Xcp\\_29014\]](#page-11-0) [\[SRS\\_Xcp\\_29015\]](#page-11-1) [\[SRS\\_Xcp\\_29016\]](#page-11-2) [\[SRS\\_Xcp\\_29017\]](#page-13-5) [\[SRS\\_Xcp\\_29018\]](#page-11-3) [\[SRS\\_Xcp\\_29019\]](#page-12-0) [\[SRS\\_Xcp\\_29020\]](#page-12-1)

[\[SRS\\_Xcp\\_29002\]](#page-7-3) [\[SRS\\_Xcp\\_29008\]](#page-9-2) [\[SRS\\_Xcp\\_29009\]](#page-9-3) [\[SRS\\_Xcp\\_29010\]](#page-10-0) [\[SRS\\_Xcp\\_29011\]](#page-10-1) [\[SRS\\_Xcp\\_29012\]](#page-10-2) [\[SRS\\_Xcp\\_29013\]](#page-10-3) [\[SRS\\_Xcp\\_29014\]](#page-11-0) [\[SRS\\_Xcp\\_29015\]](#page-11-1) [\[SRS\\_Xcp\\_29016\]](#page-11-2) [\[SRS\\_Xcp\\_29017\]](#page-13-5) [\[SRS\\_Xcp\\_29018\]](#page-11-3) [\[SRS\\_Xcp\\_29019\]](#page-12-0) [\[SRS\\_Xcp\\_29020\]](#page-12-1)

<span id="page-15-0"></span>**5 References**

<span id="page-15-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

16 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

<span id="page-15-2"></span>[2] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-16-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

17 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

<span id="page-17-0"></span>**A.1 Requirement History of this Document According to AU-**

[\[SRS\\_Xcp\\_29003\]](#page-8-0) The AUTOSAR XCP messages shall be identified by unique PDU-IDs

The AUTOSAR XCP module shall be located above the bus interfaces /

The AUTOSAR XCP shall make use of the data transmit- and receive APIs

The code generator of the XCP Module shall generate the A2L IF\_DATA

The slave shall transfer the contents of the elements defined in each ODT of

Synchronous Data Stimulation shall be the inverse mode of Synchronous

The XCP master shall already send the next request before having received

Multiple direct successive packets without acknowledge shall be sent /

It shall be possible to bypass data by making use of Synchronous Data

DAQ configuration storing with power-up data transfer (RESUME mode)

The XCP shall provide a feature to enable and disable communication on

Acquisition and Synchronous Data Stimulation simultaneously

**TOSAR Release R22-11**

**Number Heading**

[\[SRS\\_Xcp\\_29001\]](#page-7-2)

[\[SRS\\_Xcp\\_29002\]](#page-7-3)

[\[SRS\\_Xcp\\_29008\]](#page-9-2)

[\[SRS\\_Xcp\\_29009\]](#page-9-3)

[\[SRS\\_Xcp\\_29010\]](#page-10-0)

[\[SRS\\_Xcp\\_29011\]](#page-10-1)

[\[SRS\\_Xcp\\_29012\]](#page-10-2)

[\[SRS\\_Xcp\\_29015\]](#page-11-1)

[\[SRS\\_Xcp\\_29019\]](#page-12-0)

[\[SRS\\_Xcp\\_29021\]](#page-12-2)

none

<span id="page-17-1"></span>**A.1.1 Added Specification Items in R22-11**

Socket Adaptor

[\[SRS\\_Xcp\\_29005\]](#page-8-2) XCP on CAN shall be supported [\[SRS\\_Xcp\\_29006\]](#page-8-3) XCP on FlexRay shall be supported [\[SRS\\_Xcp\\_29007\]](#page-9-1) XCP on Ethernet shall be supported

section

received

[\[SRS\\_Xcp\\_29018\]](#page-11-3) Page switching shall be supported

<span id="page-17-2"></span>**A.1.2 Changed Specification Items in R22-11**

shall be supported

specific channel

[\[SRS\\_Xcp\\_29020\]](#page-12-1) Flash Programming for ECU development purposes

of the Bus Interfaces

[\[SRS\\_Xcp\\_29004\]](#page-8-1) The XCP Specification Version 1.1 shall be used

the DAQ-list to the master

the response on the previous request [\[SRS\\_Xcp\\_29013\]](#page-10-3) It shall be possible to configure the DAQ Lists dynamically

[\[SRS\\_Xcp\\_29014\]](#page-11-0) It shall be possible to transmit a timestamp within the XCP packet

[\[SRS\\_Xcp\\_29016\]](#page-11-2) The feature "Seed&Key" shall be used for protection handling purpose [\[SRS\\_Xcp\\_29017\]](#page-13-5) The AUTOSAR XCP module shall implement an interface for initialization.

**Table A.1: Added Specification Items in R22-11**

18 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

Data Acquisition

<span id="page-18-0"></span>**A.1.3 Deleted Specification Items in R22-11**

**TOSAR Release R23-11**

Socket Adaptor

[\[SRS\\_Xcp\\_29005\]](#page-8-2) XCP on CAN shall be supported [\[SRS\\_Xcp\\_29006\]](#page-8-3) XCP on FlexRay shall be supported [\[SRS\\_Xcp\\_29007\]](#page-9-1) XCP on Ethernet shall be supported

section

received

[\[SRS\\_Xcp\\_29018\]](#page-11-3) Page switching shall be supported

shall be supported

specific channel

[\[SRS\\_Xcp\\_29020\]](#page-12-1) Flash Programming for ECU development purposes

of the Bus Interfaces

[\[SRS\\_Xcp\\_29004\]](#page-8-1) The XCP Specification Version 1.1 shall be used

the DAQ-list to the master

the response on the previous request [\[SRS\\_Xcp\\_29013\]](#page-10-3) It shall be possible to configure the DAQ Lists dynamically

[\[SRS\\_Xcp\\_29014\]](#page-11-0) It shall be possible to transmit a timestamp within the XCP packet

[\[SRS\\_Xcp\\_29016\]](#page-11-2) The feature "Seed&Key" shall be used for protection handling purpose [\[SRS\\_Xcp\\_29017\]](#page-13-5) The AUTOSAR XCP module shall implement an interface for initialization.

**Table A.2: Added Requirements in R23-11**

19 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

Data Acquisition

<span id="page-18-2"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

[\[SRS\\_Xcp\\_29001\]](#page-7-2)

[\[SRS\\_Xcp\\_29002\]](#page-7-3)

[\[SRS\\_Xcp\\_29008\]](#page-9-2)

[\[SRS\\_Xcp\\_29009\]](#page-9-3)

[\[SRS\\_Xcp\\_29010\]](#page-10-0)

[\[SRS\\_Xcp\\_29011\]](#page-10-1)

[\[SRS\\_Xcp\\_29012\]](#page-10-2)

[\[SRS\\_Xcp\\_29015\]](#page-11-1)

[\[SRS\\_Xcp\\_29019\]](#page-12-0)

[\[SRS\\_Xcp\\_29021\]](#page-12-2)

<span id="page-18-1"></span>**A.2 Requirement History of this Document According to AU-**

[\[SRS\\_Xcp\\_29003\]](#page-8-0) The AUTOSAR XCP messages shall be identified by unique PDU-IDs

The AUTOSAR XCP module shall be located above the bus interfaces /

The AUTOSAR XCP shall make use of the data transmit- and receive APIs

The code generator of the XCP Module shall generate the A2L IF\_DATA

The slave shall transfer the contents of the elements defined in each ODT of

Synchronous Data Stimulation shall be the inverse mode of Synchronous

The XCP master shall already send the next request before having received

Multiple direct successive packets without acknowledge shall be sent /

It shall be possible to bypass data by making use of Synchronous Data

DAQ configuration storing with power-up data transfer (RESUME mode)

The XCP shall provide a feature to enable and disable communication on

Acquisition and Synchronous Data Stimulation simultaneously

none

<span id="page-19-0"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-19-1"></span>**A.2.3 Deleted Requirements in R23-11**

20 of 20 Document ID 429: AUTOSAR\_CP\_SRS\_XCP

none

none