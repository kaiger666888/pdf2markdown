**Document Title** Requirements on SPI

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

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

5

1 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

**Document Identification No** 77

Handler/Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• Modified requirements:

• No content changes

• No content changes

• Editorial changes

• Editorial changes

published

[\[SRS\\_Spi\\_12197\]](#page-15-0), [\[SRS\\_Spi\\_12256\]](#page-12-0)

• Changed Document Status from Final to

• New chapter "Requirements tracing"

4

• Editorial changes

• Editorial changes

Document

according to

• Link Requirement with BSW Feature

• Updating format of requirements

• Legal disclaimer revised

• Legal disclaimer revised

TPS\_StandardizationTemplate [\[1\]](#page-32-0)

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0.

• Change of the document scope [\(1\)](#page-5-0), the functional overview [\(4.2/](#page-11-0) [4.2.2](#page-22-0) / [4.2.3\)](#page-27-0)

functional perimeter, [\[SRS\\_Spi\\_13401\]](#page-15-1)

• Add of [\[SRS\\_Spi\\_13400\]](#page-13-0) Scalable

Functional perimeter statically

• Change of following requirements [\[SRS\\_Spi\\_12151\]](#page-28-0), [\[SRS\\_Spi\\_12152\]](#page-27-1), [\[SRS\\_Spi\\_12153\]](#page-27-2), [\[SRS\\_Spi\\_12154\]](#page-28-1)

[\[SRS\\_Spi\\_13400\]](#page-13-0), [\[SRS\\_Spi\\_13401\]](#page-15-1)

• Approvement of [\[SRS\\_Spi\\_12151\]](#page-28-0), [\[SRS\\_Spi\\_13400\]](#page-13-0), [\[SRS\\_Spi\\_13401\]](#page-15-1), [\[SRS\\_Spi\\_12152\]](#page-27-1), [\[SRS\\_Spi\\_12153\]](#page-27-2)

and [\[SRS\\_Spi\\_12197\]](#page-15-0),

and [\[SRS\\_Spi\\_12154\]](#page-28-1)

5

2 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

configurable

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

• Initial release as a part of the SRS SPAL

4

3 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

V1.0.0

Administration

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[5 Requirements Tracing](#page-30-0) 31

[6 References](#page-32-1) 33

5 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 SPI Handler/Driver, common functionality](#page-9-2) . . . . . . . . . . . . 10 [4.1.2 Asynchronous SPI functionality](#page-11-1) . . . . . . . . . . . . . . . . . . 12 [4.1.3 Synchronous SPI functionality](#page-11-2) . . . . . . . . . . . . . . . . . . 12 [4.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 SPI Handler/Driver, common functionality](#page-11-3) . . . . . . . . . . . . 12 [4.2.1.1 General](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.2 Configuration](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.1.3 Normal Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [4.2.1.4 Fault Operation](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.2 Asynchronous SPI functionality](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [4.2.2.1 Configuration](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.2.2 Normal Operation](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [4.2.3 Synchronous SPI functionality](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [4.2.3.1 Normal Operation](#page-27-3) . . . . . . . . . . . . . . . . . . . . . 28

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

<span id="page-5-0"></span>**1 Scope of Document**

• Multiple SPI busses handling

• Synchronous SPI transmission

• Asynchronous SPI transmission

including:

**Constraints**

priority.

This document specifies requirements on the monolithic SPI Handler/Driver module

First scope for specification of requirements on basic software module is systems which are not safety relevant. For this reason safety requirements are assigned to medium

6 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

<span id="page-6-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

7 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

<span id="page-6-1"></span>**2.1 Document Conventions**

([\[1\]](#page-32-0)).

Traceability ([\[1\]](#page-32-0)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

provides.)

<span id="page-7-0"></span>**2.2 Requirements structure**

**Functional Requirements:**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements:**

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialisation

the following headlines (where applicable):

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** CS Chip Select DIO Digital Input Output ECU Electric Control Unit DMA Direct Memory Access ICU Input Capture Unit

Driver that are not included in the AUTOSAR Glossary [\[2\]](#page-32-2).

MCAL MicroController Abstraction Layer

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

Destination) or location.

MCU MicroController Unit MISO Master Input Slave Output MMU Memory Management Unit MOSI Master Output Slave Input

NMI Non Maskable Interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

STD Standard REQ Requirement

are expected to be known.

*Term/Expression: Description:*

SPAL The name of this working group SFR Special Function Register RTE RunTime Environment

UNINIT Uninitialized (= not initialized)

The glossary below includes acronyms and abbreviations relevant to SPI Handler/-

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms/expressions

Channel A Channel is a software exchange medium for data that are defined with the same criteria:

Job A Job is composed of one or several Channels with the same Chip Select (is not released

interrupted by another Job. A Job has an assigned priority. Sequence A Sequence is a number of consecutive Jobs to transmit but it can be rescheduled between

9 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

Sequence transmission) or not depending on a static configuration.

Config. Parameters, Number of Data elements with same size and data pointers (Source &

during the processing of Job). A Job is considered atomic and therefore cannot be

Jobs using a priority mechanism. A Sequence transmission is interruptible (by another

<span id="page-9-0"></span>**4 Requirements Specification**

<span id="page-9-2"></span>**4.1.1 SPI Handler/Driver, common functionality**

input (MOSI), serial data output (MISO) and Serial ClocK (SCK).

<span id="page-9-1"></span>**4.1 Functional Overview**

Driver.

This chapter describes all requirements driving the work to define the SPI Handler/-

A SPI bus is a master slave multi node bus system, the master sets a Chip Select (CS) to select a slave for data communication. The SPI (Serial Peripheral Interface) has a 4-wire synchronous serial interface. Data communication is enabled with a Chip Select wire (CS). Data is transmitted with a 3-wire interface consisting of wires for serial data

10 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

**Figure 4.1**

The following SPI module provides channel based read, write and transfer access to different devices on SPI busses. A SPI channel represents data elements (8 to 16 data bits). These channels could be combined in sequence which shall not be interrupted (e.g. Daisy-Chain, EEPROM). Channels have a static configuration defining baud rate, chip select,... A SPI device is generally identified by the used SPI hardware unit and

The functional perimeter of this software module will be statically configurable to fit as far as possible to the real needs of each ECU. That means for instance synchronous, asynchronous or both SPI access could be present in the ECU. Consequently, two SPI drivers could exist but just one handler interface. This chapter contains common

11 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

the associated chip select line. The module can operate only as SPI master.

requirements that are valid both for synchronous and asynchronous SPI drivers.

<span id="page-11-1"></span>**4.1.2 Asynchronous SPI functionality**

<span id="page-11-2"></span>**4.1.3 Synchronous SPI functionality**

<span id="page-11-0"></span>**4.2 Functional Requirements**

<span id="page-11-4"></span>**4.2.1.1 General**

**of communication**

*Use Case:* – *Dependencies:* –

*Description:*

*Supporting Material:*

d

c

<span id="page-11-3"></span>**4.2.1 SPI Handler/Driver, common functionality**

channels..

–

This part of the monolithic SPI Handler/Driver could be so-called driver and provides asynchronous read, write and transfer access to different devices on SPI busses and callback notifications. The access to the different SPI channels is priority controlled.

This part of the monolithic SPI Handler/Driver could be so-called driver and provides

<span id="page-11-5"></span>**[SRS\_Spi\_12093] The SPI Handler/Driver shall be able to handle multiple busses**

The SPI Handler/Driver shall be able to handle multiple busses of

*Rationale:* This will abstract the upper layers from the hardware, making reference to the

12 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

communication. Every device connected to SPI busses will be handled by

synchronous read and write access to different devices on SPI busses.

*Upstream requirements:* [RS\\_BRF\\_00241,](#page-30-1) [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

information and not to the hardware.

<span id="page-12-1"></span>**[SRS\_Spi\_12094] The SPI Handler/Driver shall handle the chip select**

<span id="page-12-0"></span>**[SRS\_Spi\_12256] The SPI Handler/Driver shall support all controller peripherals**

<span id="page-12-2"></span>**[SRS\_Spi\_12257] The SPI Handler/Driver shall support the communication to**

*Rationale:* Due to limited controller resources (CS signals) some external HW devices can

13 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

be daisy chained, using the same CS signal.

The SPI Handler/Driver shall support the communication to daisy chained HW devices. During the transfer to/from the HW devices, the CS signal shall remain

The SPI Handler/Driver shall support all controller peripherals, which are capable of performing the SPI functionality (data in/ data out/ clock + optional

*Upstream requirements:* [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01792](#page-30-2)

*Rationale:* Basic functionality

–

*Rationale:* HW encapsulation

–

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

asserted.

–

**daisy chained HW devices**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Description:* The SPI Handler/Driver shall handle the chip select.

*Upstream requirements:* [RS\\_BRF\\_01080,](#page-30-3) [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

chip select signal and optional IRQn signal(s)).

d

c

d

c

d

c

<span id="page-13-0"></span>**[SRS\_Spi\_13400] The SPI Handler/Driver shall have a scalable functionality to fit**

The SPI Handler/Driver shall have a scalable functionality to fit the needs of the

For example: Asynchronous, synchronous, interruptible sequences...

*Use Case:* If only non interruptible sequences are used do not implement any scheduling

<span id="page-13-2"></span>**[SRS\_Spi\_12025] The SPI Handler/Driver shall allow the static configuration of**

2. assigned chip select pin (it is possible to assign no pin)

5

14 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

5. Chip select mode (normal mode or hold mode)

The SPI Handler/Driver shall allow the static configuration of all software and hardware properties related to SPI. The following list is a list of proposed

5

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-30-4) [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

*Rationale:* To optimize the memory and CPU resource usage.

strategies based on priorities.

**all software and hardware properties related to SPI** *Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

1. assigned SPI HW Unit

3. Chip select functionality on/off

8. data width (1 up to 32 bits) 9. transfer start LSB or MSB

4. Chip select pin polarity high or low

7. Timing between clock and chip select

properties:

6. Baud rate

**the needs of the ECU**

ECU.

–

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-13-1"></span>**4.2.1.2 Configuration**

d

c

d

*Description:*

4

<span id="page-14-0"></span>**[SRS\_Spi\_12179] The SPI Handler/Driver shall allow linking consecutive SPI**

*Description:* The SPI Handler/Driver shall allow linking consecutive SPI channels by static

someone uses channels 30 to 35 in such a way that:

<span id="page-14-1"></span>**[SRS\_Spi\_12026] The SPI Handler/Driver shall allow the static configuration of**

*Description:* The SPI Handler/Driver shall allow the static configuration of the desired

5

15 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

number of SPI channels (max. 255).. *Rationale:* The SPI-Master normally controls more than one device.

• Channel 30 is the action command • Channel 31 is the high address • Channel 32 is the low address

• Channel 34 is the first byte of the data • Channel 35 is the second byte of the data

As a clarifying example: To communicate with an external SPI EEPROM

10. shift clock idle low or idle high

*Rationale:* Flexibility and Scalability

**channels by static configuration**

*Dependencies:* [\[SRS\\_Spi\\_12181\]](#page-17-0)

**the desired number of SPI channels**

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

*Rationale:* Allow to form streams of SPI communication.

configuration.

[\[SRS\\_Spi\\_12093\]](#page-11-5)

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

*Use Case:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

d

c

d

11. data shift with leading or trailing edge

*Dependencies:* [\[SRS\\_Spi\\_12259\]](#page-16-1), [\[SRS\\_Spi\\_12032\]](#page-18-0), [\[SRS\\_Spi\\_12033\]](#page-18-1)

12. MCU dependent properties for the channels

BMW Specification MCAL V1.0a, MAL40.1.1

4

4

<span id="page-15-0"></span>**[SRS\_Spi\_12197] The transmission data width of each SPI channel shall be con-**

*Rationale:* There is HW IP available with 64 bits. (Allowed HW configuration to be

device done without releasing the CS.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

only those needed by the ECU. *Rationale:* To optimize the memory and CPU resource usage.

*Use Case:* ADC result register is 10 bit, port extension is 8 bit. Whole transfer to one

<span id="page-15-1"></span>**[SRS\_Spi\_13401] The SPI Handler/Driver functionalities shall be statically con-**

*Description:* The SPI Handler/Driver functionalities shall be statically configurable to include

*Use Case:* If only synchronous SPI access is required, do not include asynchronous SPI

16 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

The SPI Handler/Driver shall offer the possibility of configuring the transmission data width for each SPI channel in the range of 1 to 64 bits (not only 8, 16 or 32

BMW Specification MCAL V1.0a, MAL40.1.2

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

bits).

–

access.

*Dependencies:* [\[SRS\\_Spi\\_13400\]](#page-13-0)

–

configurable)

*Use Case:* – *Dependencies:* –

*Supporting Material:*

**figurable**

*Description:*

*Supporting Material:*

**figurable**

*Supporting Material:*

*Dependencies:* –

c

d

c

d

c

<span id="page-16-0"></span>**4.2.1.3 Normal Operation**

d

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

–

*Dependencies:* –

<span id="page-16-2"></span>**[SRS\_Spi\_12258] Data shall be accessible from each device individually**

*Description:* The SPI Handler/Driver shall support access to transferred data (read /write)

<span id="page-16-1"></span>**[SRS\_Spi\_12259] Different timing and HW parameters shall be supported**

related to a certain HW device independent of the HW configuration

To ensure HW device abstraction, the transferred data shall be individually accessible by the corresponding HW device driver, independent of the HW

In case of daisy chained HW devices (different HW devices using same CS signal), the data related to each of the HW devices must be accessible

The SPI Handler/Driver shall support the configuration of the following

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

configuration.

individually.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

• Baud rate

parameters for each HW device:

• shift clock idle low or idle high

• Chip select pin polarity high or low • Timing between clock and chip select

• data shift with leading or trailing edge *Rationale:* Each connected HW device has different timing requirements

17 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

–

<span id="page-17-2"></span>**[SRS\_Spi\_12260] Different priorities of sequences shall be supported**

*Rationale:* Allow prioritization of asynchronous communication requests.

delayed until crash data is saved.

*Description:* The SPI Handler/Driver shall support static assignment of a priority to each

<span id="page-17-1"></span>**[SRS\_Spi\_12180] The SPI Driver shall access the SPI bus only for the channel**

*Description:* If an SPI access request for a single (not linked) SPI channel is performed, the SPI Handler/Driver shall access the SPI bus only for this channel.

<span id="page-17-0"></span>**[SRS\_Spi\_12181] If an SPI access request for a linked channel is performed, the**

5

18 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

If an SPI access request for a linked channel is performed, the SPI

Handler/Driver shall use this SPI channel and all consecutive channels of the

Support different communication stream lengths. In an SPI communication using linked channels, the starting channel of an action could be any of the

**SPI Handler/Driver shall use this SPI channel and all the linked channels**

*Rationale:* This is nearly trivial, but helps understanding the following requirement

Saving of crash data to external EEPROM should not be delayed due to other SPI communication. Already requested other SPI communication shall be

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

[\[SRS\\_Spi\\_12181\]](#page-17-0). *Use Case:* Simple transmission of one SPI channel.

[\[SRS\\_Spi\\_12093\]](#page-11-5)

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

same link for SPI bus access.

channels that form the stream.

sequence

–

d

c

d

c

d

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

4

<span id="page-18-0"></span>**[SRS\_Spi\_12032] For an SPI channel assigned to an SPI HW Unit the chip select**

BMW Specification MCAL V1.0a, MAL40.6.0

<span id="page-18-1"></span>**[SRS\_Spi\_12033] For an SPI channel assigned to an SPI HW Unit the chip select**

*Rationale:* Some SPI slave devices require to be kept selected during data processing or

19 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

between some coherent data transmissions.

BMW Specification MCAL V1.0a, MAL40.6.0

only channels 35, 36, 37 and 38 will be used for that SPI access.

If an SPI access request selects channel 35 as starting channel for the access,

For an SPI channel assigned to an SPI HW Unit the chip select mode "normal"

deselection after the transfer has been finished. The SPI HW unit is released.

For an SPI channel assigned to an SPI HW Unit the chip select mode "hold"

Selection of the assigned chip select pin before the transfer starts. If the transfer has been finished, the chip select is kept active. The SPI HW is kept

Selection of the assigned chip select pin before the transfer starts and

Channels 30 to 38 are linked.

[\[SRS\\_Spi\\_12093\]](#page-11-5)

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

shall be available:

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

shall be available:

allocated.

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

c

d

c

d

c

*Dependencies:* [\[SRS\\_Spi\\_12179\]](#page-14-0)

**mode "normal" shall be available**

*Rationale:* Normal SPI transfer.

**mode "hold" shall be available**

<span id="page-19-0"></span>**[SRS\_Spi\_12198] The SPI Handler/Driver shall provide the functionality of trans-**

<span id="page-19-1"></span>**[SRS\_Spi\_12253] The SPI Handler/Driver shall provide the functionality of trans-**

<span id="page-19-2"></span>**[SRS\_Spi\_12199] The SPI Handler/Driver shall provide the functionality of trans-**

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01544,](#page-30-5) [RS\\_BRF\\_01592](#page-30-6)

Static definition of communication sequences.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01544,](#page-30-5) [RS\\_BRF\\_01592](#page-30-6)

The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with variable data content. "Variable" means data contents change between two transmissions not during a transmit. "Short data

The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with constant data content. "Short data sequence" means about

The SPI Handler/Driver shall provide the functionality of transferring any data to any devices like [\[SRS\\_Spi\\_12198\]](#page-19-0) and [\[SRS\\_Spi\\_12253\]](#page-19-1) in one transfer

The amount of data sent shall not be limited by HW implementation.

5

20 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01544,](#page-30-5) [RS\\_BRF\\_01592](#page-30-6)

**ferring one short data sequence with variable data content**

sequence" means e.g. 10 words.

**ferring one short data sequence with constant data content**

*Use Case:* Send commands and addresses, receive results

**ferring any data to any devices in one transfer sequence**

*Rationale:* Base requirement for data transfer

–

10 words.

sequence.

–

*Use Case:* Transfer data to a simple SPI slave device

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Rationale:* –

*Dependencies:* –

*Dependencies:* –

4

<span id="page-20-0"></span>**[SRS\_Spi\_12200] Reading large data sequences from one slave device using**

*Use Case:* Read multiple result registers from a complex SPI device sending only a

<span id="page-20-1"></span>**[SRS\_Spi\_12261] Reading large data sequences from one slave device using**

*Use Case:* Read multiple result registers from a complex SPI device transferring

21 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

Transfer data to multiple devices connected to the same SPI bus.

One single trigger (e.g. periodic 10 ms) can start the communication to multiple

The SPI Handler/Driver shall provide the functionality of transferring large (up to the magnitude of 100 words) data sequences with only one constant data to

The SPI Handler/Driver shall provide the functionality of transferring large (up to the magnitude of 100 words) data sequences with variable data to send to

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

c

d

c

d

c

*Dependencies:* –

HW devices.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

–

**dummy send data shall be possible**

send.

–

**variable send data shall be possible**

–

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

addresses of the registers

one device.

dummy data

<span id="page-21-0"></span>**[SRS\_Spi\_12201] Reading large data sequences from multiple slave devices us-**

<span id="page-21-2"></span>**[SRS\_Spi\_12262] Reading large data sequences from multiple slave devices us-**

<span id="page-21-1"></span>**[SRS\_Spi\_12202] The SPI Handler/Driver shall support data streams to a HW**

*Description:* The SPI Handler/Driver shall support data streams to a HW device (CS signal)

5

22 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

*Use Case:* Some external EEPROM devices support Burst modes and are capable of transfering data streams from 1 to 32 data bytes.

The SPI Handler/Driver shall provide the functionality of transferring large (up to the magnitude of 100 words) data sequences with constant data to send to

The SPI Handler/Driver shall provide the functionality of transferring large (up to the magnitude of 100 words) data sequences with variable data to send to

**ing dummy send data shall be possible**

–

**ing variable send data shall be possible**

–

**device with variable number of data**

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

multiple slave devices.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

with variable number of data.

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

multiple SPI slave devices.

*Use Case:* Read multiple result registers from multiple complex SPI devices

*Use Case:* Read multiple result registers from multiple complex SPI devices

4

As the behaviour of the SPI bus is synchronous, no timeout detection is supported by

For the asynchronous SPI Driver also the general SPI Handler/Driver requirements

<span id="page-22-3"></span>**[SRS\_Spi\_12024] The SPI Handler/Driver shall allow the static configuration of**

• MCU dependent properties for SPI HW unit

BMW Specification MCAL V1.0a, MAL40.1.0

23 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

The SPI Handler/Driver shall allow the static configuration of the following

*Supporting Material:*

c

apply.

d

c

–

<span id="page-22-1"></span>**4.2.1.4 Fault Operation**

the SPI Handler/Driver itself.

<span id="page-22-2"></span>**4.2.2.1 Configuration**

**the following options**

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-22-0"></span>**4.2.2 Asynchronous SPI functionality**

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

• Buffer / FIFO usage

*Use Case:* Configuration of DMA buffering for SPI

options:

*Rationale:* Flexibility and Scalability

<span id="page-23-2"></span>**[SRS\_Spi\_12150] The SPI Handler/Driver shall allow the static configuration of**

The SPI Handler/Driver shall allow the static configuration of all software and hardware properties related to asynchronous SPI aspects. The following list is

1: If a window watchdog and an EEPROM are connected to the SPI interface, the triggering of the watchdog shall have a higher priority than reading/writing

Other HW configurations may require different behavior and priorities.

<span id="page-23-1"></span>**[SRS\_Spi\_12108] The SPI Handler/Driver shall call the statically configured noti-**

The SPI Handler/Driver shall call the statically configured notification function

• A single SPI channel when its transmission has been performed,

24 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

• Linked SPI channels when their transmissions have been performed.

**all software and hardware properties related to asynchronous SPI aspects**

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

• Priority: 4 levels

*Rationale:* Flexibility and Scalability

*Dependencies:* [\[SRS\\_Spi\\_12025\]](#page-13-2)

<span id="page-23-0"></span>**4.2.2.2 Normal Operation**

**fication function**

*Description:*

*Supporting Material:*

*Use Case:* –

a list of proposed properties:

• Transmission end notification function

streams from the external EEPROM.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01064](#page-30-7)

associated to :

*Dependencies:* [\[SRS\\_Spi\\_12180\]](#page-17-1), [\[SRS\\_Spi\\_12181\]](#page-17-0)

*Rationale:* Real time behavior, flexibility.

–

BMW Specification MCAL V1.0a, MAL40.1.1

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

<span id="page-24-0"></span>**[SRS\_Spi\_12099] The SPI Handler/Driver shall provide an asynchronous read**

SPI device giving the following parameters to the driver:

• Address of data buffer where received data is written to

<span id="page-24-1"></span>**[SRS\_Spi\_12101] The SPI Handler/Driver shall provide an asynchronous write**

device giving the following parameters to the driver:

*Rationale:* This action will be buffered and done when the driver is ready again.

BMW Specification MCAL V1.0a, MAL40.4.0

25 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

*Rationale:* To allow reading buffered data without blocking SPI transmissions.

BMW Specification MCAL V1.0a, MAL40.2.0

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

This action shall be buffered and done when the driver is ready again.

The caller shall be informed about the end of the transaction with a notification

The SPI Handler/Driver shall provide an asynchronous write functionality. This functionality shall write a data block with the passed length to the selected SPI

The caller shall be informed about the end of the transaction with a notification

The application should be able to read asynchronously the requested

The SPI Handler/Driver shall provide an asynchronous read functionality. This functionality shall read a data block with the passed length from the selected

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

• Channel

as configured.

• Channel

as configured.

information.

• Source address • Length of the data

• Length of the data

**functionality**

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

**functionality**

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

c

d

d

<span id="page-25-0"></span>**[SRS\_Spi\_12103] The SPI Handler/Driver shall provide an asynchronous read-**

The SPI Handler/Driver shall provide an asynchronous read-write functionality. This functionality shall write a data block with the passed length to the selected SPI device and simultaneously read a data block of the same length from the

selected SPI device, giving the following parameters to the driver:

The application should be able to read asynchronously the requested

Write-read functionality for SPI devices with simultaneous feedback, e.g. control outputs using a SPI ASIC. These devices use to give you a feedback of

The SPI Handler/Driver shall allow a priority controlled allocation of the HW SPI

The SPI channels can have different priorities. After release of the SPI HW unit, the requesting SPI channel with the highest priority gets the transfer right.

<span id="page-25-1"></span>**[SRS\_Spi\_12037] The SPI Handler/Driver shall allow a priority controlled alloca-**

*Rationale:* This action will be buffered and done when the driver is ready again.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

• Channel

information.

• Source address • Write address

• Length of the data

the status of the outputs.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

unit:

BMW Specification MCAL V1.0a

*Rationale:* Efficient allocation algorithm with deterministic job execution.

BMW Specification MCAL V1.0a, MAL40.7.0

26 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

**write functionality**

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c

d

c

*Dependencies:* –

**tion of the HW SPI unit**

d

<span id="page-26-0"></span>**[SRS\_Spi\_12104] The SPI Handler/Driver shall provide a synchronous function-**

*Description:* The SPI Handler/Driver shall provide a synchronous functionality which returns

<span id="page-26-1"></span>**[SRS\_Spi\_12170] The SPI Handler/Driver shall not provide the ability to prevent**

The SPI Handler/Driver does not provide the ability to prevent a channel data

Because of this, it is the user's responsibility to take care of data consistency by waiting for the completion of a SPI channel's transmission before writing new

This has to be described as a constraint in the software specification of the SPI

3. Call 'write SPI channel' (may overwrite the data if the SPI is not fast enough)

*Use Case:* To know if data transfer is done but also to know if ECU could go to sleep.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

**ality which returns any transfer status**

–

any transfer status.. *Rationale:* Check whether the SPI transmission is done.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

data to the same SPI channel.

1. Call 'write SPI channel'

4. Call 'write SPI channel'

1. Call 'write SPI channel'

2. Call 'start SPI channel transfer' 3. Wait for end of transmission

2. Call 'start SPI channel transfer'

The user shall follow the following sequence:

The following sequence may cause overwriting of data:

27 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

overwrite.

Handler/Driver..

d

c

d

*Dependencies:* –

**a channel data overwrite**

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* –

*Dependencies:* –

–

<span id="page-27-0"></span>**4.2.3 Synchronous SPI functionality**

• Channel

–

• Channel

• Source address • Length of the data

• Length of the data

*Use Case:* Read data from an I/O Shift register on board device.

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

<span id="page-27-3"></span>**4.2.3.1 Normal Operation**

ply.

**tionality**

*Description:*

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

**tionality**

*Description:*

c

d

d

For the synchronous SPI Driver also the general SPI Handler/Driver requirements ap-

<span id="page-27-1"></span>**[SRS\_Spi\_12152] The SPI Handler/Driver shall provide a synchronous read func-**

The SPI Handler/Driver shall provide a synchronous read functionality. This functionality shall allow the reading of a data block with the passed length from

the selected SPI device giving the following parameters to the driver:

• Address of data buffer where received data is written to

This action shall be done synchronously with the call of function.

<span id="page-27-2"></span>**[SRS\_Spi\_12153] The SPI Handler/Driver shall provide a synchronous write func-**

The SPI Handler/Driver shall provide a synchronous write functionality. This functionality shall allow the writing of a data block with the passed length to the

selected SPI device giving the following parameters to the driver:

This action shall be done synchronously with the call of function. 5

28 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

4

<span id="page-28-1"></span>**[SRS\_Spi\_12154] The SPI Handler/Driver shall provide a synchronous write-read**

The SPI Handler/Driver shall provide a synchronous write-read functionality. This functionality shall allow the writing of a data block with the passed length to the selected SPI device, and simultaneously the reading of a data block with the same length from the selected SPI device, giving the following parameters

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912,](#page-31-0) [RS\\_BRF\\_01056](#page-30-4)

This action shall be done synchronously.

*Use Case:* Write-read functionality for SPI devices with simultaneous feedback (SMART

<span id="page-28-0"></span>**[SRS\_Spi\_12151] The SPI Handler/Driver shall perform jobs in the order re-**

5

29 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

The SPI Handler/Driver shall perform jobs in the order requested by the caller. During the processing of an SPI bus transmission all other requests to the

*Use Case:* Write data to an external EEPROM device.

*Rationale:* –

*Dependencies:* –

–

to the driver: • Channel

• Source address

• Destination address • Length of the data

devices for power stages).

*Upstream requirements:* [RS\\_BRF\\_01792,](#page-30-2) [RS\\_BRF\\_01912](#page-31-0)

same SPI bus shall be discarded.

*Rationale:* To support a pre-emptive multi tasking system.

*Supporting Material:*

**functionality**

*Description:*

*Rationale:* –

*Dependencies:* –

**quested by the caller**

–

*Supporting Material:*

*Description:*

*Use Case:* –

c

d

c

d

4

30 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

*Dependencies:* –

–

*Supporting Material:*

c

<span id="page-30-0"></span>**5 Requirements Tracing**

<span id="page-30-1"></span>**[RS\_BRF\_00241]** AUTOSAR shall support redundant

<span id="page-30-4"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-30-7"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-30-3"></span>**[RS\_BRF\_01080]** AUTOSAR shall allow access to

<span id="page-30-5"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall

devices

<span id="page-30-6"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer

underlying bus

**Requirement Description Satisfied by**

multiple communication links

provide standardized interfaces

callback functions in order to access

define transmission and reception of

data transfer on user request, time based, and requested via the

<span id="page-30-2"></span>**[RS\_BRF\_01792]** AUTOSAR shall support SPI [\[SRS\\_Spi\\_12024\]](#page-22-3) [\[SRS\\_Spi\\_12025\]](#page-13-2)

5

31 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

internal and external peripheral

upper layer modules

communication data

of these.

The following table references the features specified in [\[3\]](#page-32-3) and links to the fulfillments

[\[SRS\\_Spi\\_12093\]](#page-11-5)

[\[SRS\\_Spi\\_13401\]](#page-15-1)

[\[SRS\\_Spi\\_12108\]](#page-23-1)

[\[SRS\\_Spi\\_12256\]](#page-12-0)

[\[SRS\\_Spi\\_12253\]](#page-19-1)

[\[SRS\\_Spi\\_12253\]](#page-19-1)

[\[SRS\\_Spi\\_12099\]](#page-24-0) [\[SRS\\_Spi\\_12101\]](#page-24-1) [\[SRS\\_Spi\\_12103\]](#page-25-0) [\[SRS\\_Spi\\_12104\]](#page-26-0) [\[SRS\\_Spi\\_12152\]](#page-27-1) [\[SRS\\_Spi\\_12153\]](#page-27-2) [\[SRS\\_Spi\\_12154\]](#page-28-1) [\[SRS\\_Spi\\_13400\]](#page-13-0)

[\[SRS\\_Spi\\_12198\]](#page-19-0) [\[SRS\\_Spi\\_12199\]](#page-19-2)

[\[SRS\\_Spi\\_12198\]](#page-19-0) [\[SRS\\_Spi\\_12199\]](#page-19-2)

[\[SRS\\_Spi\\_12026\]](#page-14-1) [\[SRS\\_Spi\\_12032\]](#page-18-0) [\[SRS\\_Spi\\_12033\]](#page-18-1) [\[SRS\\_Spi\\_12037\]](#page-25-1) [\[SRS\\_Spi\\_12093\]](#page-11-5) [\[SRS\\_Spi\\_12094\]](#page-12-1) [\[SRS\\_Spi\\_12099\]](#page-24-0) [\[SRS\\_Spi\\_12101\]](#page-24-1) [\[SRS\\_Spi\\_12103\]](#page-25-0) [\[SRS\\_Spi\\_12104\]](#page-26-0) [\[SRS\\_Spi\\_12108\]](#page-23-1) [\[SRS\\_Spi\\_12150\]](#page-23-2) [\[SRS\\_Spi\\_12151\]](#page-28-0) [\[SRS\\_Spi\\_12152\]](#page-27-1) [\[SRS\\_Spi\\_12153\]](#page-27-2) [\[SRS\\_Spi\\_12154\]](#page-28-1) [\[SRS\\_Spi\\_12170\]](#page-26-1) [\[SRS\\_Spi\\_12179\]](#page-14-0) [\[SRS\\_Spi\\_12180\]](#page-17-1) [\[SRS\\_Spi\\_12181\]](#page-17-0) [\[SRS\\_Spi\\_12197\]](#page-15-0) [\[SRS\\_Spi\\_12198\]](#page-19-0) [\[SRS\\_Spi\\_12199\]](#page-19-2) [\[SRS\\_Spi\\_12200\]](#page-20-0) [\[SRS\\_Spi\\_12201\]](#page-21-0) [\[SRS\\_Spi\\_12202\]](#page-21-1) [\[SRS\\_Spi\\_12253\]](#page-19-1) [\[SRS\\_Spi\\_12256\]](#page-12-0) [\[SRS\\_Spi\\_12257\]](#page-12-2) [\[SRS\\_Spi\\_12258\]](#page-16-2) [\[SRS\\_Spi\\_12259\]](#page-16-1) [\[SRS\\_Spi\\_12260\]](#page-17-2) [\[SRS\\_Spi\\_12261\]](#page-20-1) [\[SRS\\_Spi\\_12262\]](#page-21-2) [\[SRS\\_Spi\\_13400\]](#page-13-0) [\[SRS\\_Spi\\_13401\]](#page-15-1)

[\[SRS\\_Spi\\_12024\]](#page-22-3) [\[SRS\\_Spi\\_12025\]](#page-13-2) [\[SRS\\_Spi\\_12026\]](#page-14-1) [\[SRS\\_Spi\\_12032\]](#page-18-0) [\[SRS\\_Spi\\_12033\]](#page-18-1) [\[SRS\\_Spi\\_12037\]](#page-25-1) [\[SRS\\_Spi\\_12093\]](#page-11-5) [\[SRS\\_Spi\\_12094\]](#page-12-1) [\[SRS\\_Spi\\_12099\]](#page-24-0) [\[SRS\\_Spi\\_12101\]](#page-24-1) [\[SRS\\_Spi\\_12103\]](#page-25-0) [\[SRS\\_Spi\\_12104\]](#page-26-0) [\[SRS\\_Spi\\_12108\]](#page-23-1) [\[SRS\\_Spi\\_12150\]](#page-23-2) [\[SRS\\_Spi\\_12151\]](#page-28-0) [\[SRS\\_Spi\\_12152\]](#page-27-1) [\[SRS\\_Spi\\_12153\]](#page-27-2) [\[SRS\\_Spi\\_12154\]](#page-28-1) [\[SRS\\_Spi\\_12170\]](#page-26-1) [\[SRS\\_Spi\\_12179\]](#page-14-0) [\[SRS\\_Spi\\_12180\]](#page-17-1) [\[SRS\\_Spi\\_12181\]](#page-17-0) [\[SRS\\_Spi\\_12197\]](#page-15-0) [\[SRS\\_Spi\\_12198\]](#page-19-0) [\[SRS\\_Spi\\_12199\]](#page-19-2) [\[SRS\\_Spi\\_12200\]](#page-20-0) [\[SRS\\_Spi\\_12201\]](#page-21-0) [\[SRS\\_Spi\\_12202\]](#page-21-1) [\[SRS\\_Spi\\_12253\]](#page-19-1) [\[SRS\\_Spi\\_12256\]](#page-12-0) [\[SRS\\_Spi\\_12257\]](#page-12-2) [\[SRS\\_Spi\\_12258\]](#page-16-2) [\[SRS\\_Spi\\_12259\]](#page-16-1) [\[SRS\\_Spi\\_12260\]](#page-17-2) [\[SRS\\_Spi\\_12261\]](#page-20-1) [\[SRS\\_Spi\\_12262\]](#page-21-2) [\[SRS\\_Spi\\_13400\]](#page-13-0) [\[SRS\\_Spi\\_13401\]](#page-15-1)

4

**Table 5.1: Requirements Tracing**

32 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver

**Requirement Description Satisfied by**

shall provide access to SPI

<span id="page-31-0"></span>**[RS\_BRF\_01912]** AUTOSAR microcontroller abstraction

<span id="page-32-1"></span>**6 References**

<span id="page-32-2"></span>[2] Glossary

<span id="page-32-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-32-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

33 of 33 Document ID 77: AUTOSAR\_CP\_RS\_SPIHandlerDriver