1 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**Document Change History**

Handler/Driver

No content changes

No content changes

Modified requirements:

No content changes

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

SRS\_Spi\_12197, SRS\_Spi\_12256

Changed Document Status from

New chapter "Requirements tracing"

**Date Release Changed by Change Description**

**Document Title** Requirements on SPI

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2023-11-23 R23-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 77

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Link Requirement with BSW Feature

Updating format of requirements

TPS\_StandardizationTemplate

Editorial changes

Document

extended

according to

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

for Release 2.0.

§5.2.1 / §5.3.1)

functional perimeter,

and SRS\_Spi\_12197], [SRS\_Spi\_13400], [SRS\_Spi\_13401]

[SRS\_Spi\_13400],

SRS\_Spi\_12154

SRS\_Spi\_12153 and

Small layout adaptations made

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

 Change of the document scope (§1), the functional overview (§5.1.1 /

Add of [SRS\_Spi\_13400] Scalable

Approvement of [SRS\_Spi\_12151],

[SRS\_Spi\_13401], SRS\_Spi\_12152,

[SRS\_Spi\_13401] Functional perimeter statically configurable Change of following requirements SRS\_Spi\_12151, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154

2 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Initial release as a part of the SRS

SPAL V1.0.0

3 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

2005-05-31 1.0 AUTOSAR

4 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

6 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

This document specifies requirements on the monolithic SPI Handler/Driver module

First scope for specification of requirements on basic software module is systems which are not safety relevant. For this reason safety requirements are assigned to

<span id="page-5-0"></span>**1 Scope of document**

 Multiple SPI busses handling Synchronous SPI transmission Asynchronous SPI transmission

including:

**Constraints**

medium priority.

7 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

<span id="page-6-0"></span>**2 How to read this document**

<span id="page-6-1"></span>**2.1 Conventions used**

specified in [5].

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

any behavior described with this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

8 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

<span id="page-7-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialisation

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

9 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

Channel A Channel is a software exchange medium for data that are defined with the same

Job A Job is composed of one or several Channels with the same Chip Select (is not

cannot be interrupted by another Job. A Job has an assigned priority. Sequence A Sequence is a number of consecutive Jobs to transmit but it can be

criteria: Config. Parameters, Number of Data elements with same size and data

released during the processing of Job). A Job is considered atomic and therefore

rescheduled ⌋()between Jobs using a priority mechanism. A Sequence

(by another Sequence transmission) or not depending on a static configuration.

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

*Acronym: Description:* CS Chip Select

DIO Digital Input Output ECU Electric Control Unit DMA Direct Memory Access ICU Input Capture Unit

MCU MicroController Unit MISO Master Input Slave Output MMU Memory Management Unit MOSI Master Output Slave Input

NMI Non Maskable Interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

*Abbreviation: Description:* STD Standard REQ Requirement

*Term / Expression:*

SPAL The name of this working group SFR Special Function Register RTE RunTime Environment

UNINIT Uninitialized (= not initialized)

terms/expressions are expected to be known.

*Description:*

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

As this is a document from professionals for professionals, all other

pointers (Source & Destination) or location.

transmission is interruptible

MCAL MicroController Abstraction Layer

Acronyms and abbreviations that have a local scope are not contained in the

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is

10 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

requirements that are valid both for synchronous and asynchronous SPI drivers.

The functional perimeter of this software module will be statically configurable to fit as far as possible to the real needs of each ECU. That means for instance synchronous, asynchronous or both SPI access could be present in the ECU. Consequently, two SPI drivers could exist but just one handler interface. This chapter contains common

Queued SPI

Feature #1

… Feature #n

DMA SPI

**µC** Simple SPI

**SPI Handler/Driver**

Feature #1

SPI API standardized

… Feature #m

<span id="page-9-0"></span>**4 Functional Overview**

**MCAL**

**HAL**

SPI master.

<span id="page-9-1"></span>**4.1 SPI Handler/Driver, common functionality**

A SPI bus is a master slave multi node bus system, the master sets a Chip Select (CS) to select a slave for data communication. The SPI (Serial Peripheral Interface) has a 4-wire synchronous serial interface. Data communication is enabled with a Chip Select wire (CS). Data is transmitted with a 3-wire interface consisting of wires

The following SPI module provides channel based read, write and transfer access to different devices on SPI busses. A SPI channel represents data elements (8 to 16 data bits). These channels could be combined in sequence which shall not be interrupted (e.g. Daisy-Chain, EEPROM). Channels have a static configuration defining baud rate, chip select,… A SPI device is generally identified by the used SPI hardware unit and the associated chip select line. The module can operate only as

for serial data input (MOSI), serial data output (MISO) and Serial ClocK (SCK).

Scalability of functionalities

Feature

… Feature #k

#1

11 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

<span id="page-10-0"></span>**4.2 Asynchronous SPI functionality**

<span id="page-10-1"></span>**4.3 Synchronous SPI functionality**

This part of the monolithic SPI Handler/Driver could be so-called driver and provides asynchronous read, write and transfer access to different devices on SPI busses and callback notifications. The access to the different SPI channels is priority controlled.

This part of the monolithic SPI Handler/Driver could be so-called driver and provides

synchronous read and write access to different devices on SPI busses.

12 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

<span id="page-11-0"></span>**5 Requirement Specification**

**busses of communication**

<span id="page-11-2"></span>**5.1.1 SPI Handler/Driver, common requirements**

channels..

⌋(RS\_BRF\_00241, RS\_BRF\_01792,RS\_BRF\_01912)

**5.1.1.1.1 [SRS\_Spi\_12093] The SPI Handler/Driver shall be able to handle multiple** 

*Description:* The SPI Handler/Driver shall be able to handle multiple busses of

**5.1.1.1.2 [SRS\_Spi\_12094] The SPI Handler/Driver shall handle the chip select**

**5.1.1.1.3 [SRS\_Spi\_12256] The SPI Handler/Driver shall support all controller** 

*Description:* The SPI Handler/Driver shall support all controller peripherals, which are

optional chip select signal and optional IRQn signal(s)).

capable of performing the SPI functionality (data in/ data out/ clock +

*Description:* The SPI Handler/Driver shall handle the chip select.

*Rationale:* This will abstract the upper layers from the hardware, making reference to the information and not to the hardware.

communication. Every device connected to SPI busses will be handled by

<span id="page-11-1"></span>**5.1 Functional Requirements**

**5.1.1.1 General**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**peripherals**

⌈

*Rationale:* Basic functionality

⌋(RS\_BRF\_01912, RS\_BRF\_01792)

*Rationale:* HW encapsulation

⌋( RS\_BRF\_01080, RS\_BRF\_01792, RS\_BRF\_01912)

⌈

⌈

13 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**5.1.1.1.4 [SRS\_Spi\_12257] The SPI Handler/Driver shall support the communication to** 

*Description:* The SPI Handler/Driver shall support the communication to daisy chained

*Rationale:* Due to limited controller resources (CS signals) some external HW devices can be daisy chained, using the same CS signal.

**5.1.1.1.5 [SRS\_Spi\_13400] The SPI Handler/Driver shall have a scalable functionality** 

*Description:* The SPI Handler/Driver shall have a scalable functionality to fit the needs of

*Use Case:* If only non interruptible sequences are used do not implement any scheduling strategies based on priorities.

**5.1.1.2.1 [SRS\_Spi\_12025] The SPI Handler/Driver shall allow the static configuration** 

*Description:* The SPI Handler/Driver shall allow the static configuration of all software and

5. Chip select mode (normal mode or hold mode)

7. Timing between clock and chip select

11. data shift with leading or trailing edge 12. MCU dependent properties for the channels

2. assigned chip select pin (it is possible to assign no pin)

**of all software and hardware properties related to SPI**

1. assigned SPI HW Unit

3. Chip select functionality on/off 4. Chip select pin polarity high or low

8. data width (1 up to 32 bits) 9. transfer start LSB or MSB 10. shift clock idle low or idle high

*Dependencies:* [SRS\_Spi\_12259], [SRS\_Spi\_12032], [SRS\_Spi\_12033]

For example: Asynchronous, synchronous, interruptible sequences…

hardware properties related to SPI. The following list is a list of proposed

remain asserted.

the ECU.

⌋( RS\_BRF\_01056, RS\_BRF\_01792, RS\_BRF\_01912)

properties:

6. Baud rate

*Rationale:* Flexibility and Scalability

*Rationale:* To optimize the memory and CPU resource usage.

HW devices. During the transfer to/from the HW devices, the CS signal shall

**daisy chained HW devices**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**to fit the needs of the ECU**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.1.1.2 Configuration**

*Type:* Valid

*Use Case:* --

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌈

⌈

⌈

14 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.1.1

configuration. *Rationale:* Allow to form streams of SPI communication.

*Dependencies:* [SRS\_Spi\_12181] Handling of linked SPI channels

*Supporting Material:* [SRS\_Spi\_12093] SPI Channel support

**of the desired number of SPI channels**

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.1.2

only 8, 16 or 32 bits).

configurable)

**channels by static configuration**

**5.1.1.2.2 [SRS\_Spi\_12179] The SPI Handler/Driver shall allow linking consecutive SPI** 

*Description:* The SPI Handler/Driver shall allow linking consecutive SPI channels by static

someone uses channels 30 to 35 in such a way that:

*Use Case:* As a clarifying example: To communicate with an external SPI EEPROM

 Channel 30 is the action command Channel 31 is the high address Channel 32 is the low address

 Channel 34 is the first byte of the data Channel 35 is the second byte of the data

**5.1.1.2.3 [SRS\_Spi\_12026] The SPI Handler/Driver shall allow the static configuration** 

*Description:* The SPI Handler/Driver shall allow the static configuration of the desired

**5.1.1.2.4 [SRS\_Spi\_12197] The transmission data width of each SPI channel shall be** 

transmission data width for each SPI channel in the range of 1 to 64 bits (not

*Description:* The SPI Handler/Driver shall offer the possibility of configuring the

*Rationale:* There is HW IP available with 64 bits. (Allowed HW configuration to be

*Use Case:* ADC result register is 10 bit, port extension is 8 bit. Whole transfer to one device done without releasing the CS.

number of SPI channels (max. 255)..

*Rationale:* The SPI-Master normally controls more than one device.

⌋(RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

**configurable**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌈

⌈

⌈

15 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

*Type:* Valid

*Supporting Material:* --

**5.1.1.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋(RS\_BRF\_01792,RS\_BRF\_01912)

**configurable**

⌈

⌈

⌈

**5.1.1.2.5 [SRS\_Spi\_13401] The SPI Handler/Driver functionalities shall be statically** 

*Description:* The SPI Handler/Driver functionalities shall be statically configurable to include only those needed by the ECU.

**5.1.1.3.1 [SRS\_Spi\_12258] Data shall be accessible from each device individually**

*Description:* The SPI Handler/Driver shall support access to transferred data (read /write)

*Rationale:* To ensure HW device abstraction, the transferred data shall be individually

*Use Case:* In case of daisy chained HW devices (different HW devices using same CS

**5.1.1.3.2 [SRS\_Spi\_12259] Different timing and HW parameters shall be supported**

*Description:* The SPI Handler/Driver shall support the configuration of the following

 Chip select pin polarity high or low Timing between clock and chip select

data shift with leading or trailing edge

parameters for each HW device:

shift clock idle low or idle high

*Rationale:* Each connected HW device has different timing requirements

related to a certain HW device independent of the HW configuration

accessible by the corresponding HW device driver, independent of the HW

signal), the data related to each of the HW devices must be accessible

*Use Case:* If only synchronous SPI access is required, do not include asynchronous SPI

*Rationale:* To optimize the memory and CPU resource usage.

access. *Dependencies:* [SRS\_Spi\_13400] Scalable functionality

⌋(RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

configuration.

individually.

Baud rate

16 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**5.1.1.3.6 [SRS\_Spi\_12032] For an SPI channel assigned to an SPI HW Unit the chip** 

*Description:* For an SPI channel assigned to an SPI HW Unit the chip select mode

"normal" shall be available:

**5.1.1.3.3 [SRS\_Spi\_12260] Different priorities of sequences shall be supported**

*Rationale:* Allow prioritization of asynchronous communication requests.

be delayed until crash data is saved.

**5.1.1.3.4 [SRS\_Spi\_12180] The SPI Driver shall access the SPI bus only for the** 

*Description:* If an SPI access request for a single (not linked) SPI channel is performed,

*Rationale:* This is nearly trivial, but helps understanding the following requirement

**5.1.1.3.5 [SRS\_Spi\_12181] If an SPI access request for a linked channel is performed,** 

*Rationale:* Support different communication stream lengths. In an SPI communication

*Description:* If an SPI access request for a linked channel is performed, the SPI

same link for SPI bus access.

channels that form the stream.

**the SPI Handler/Driver shall use this SPI channel and all the linked channels** 

[SRS\_Spi\_12181]. *Use Case:* Simple transmission of one SPI channel.

*Supporting Material:* [SRS\_Spi\_12093] SPI Channel support

*Use Case:* Channels 30 to 38 are linked.

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

*Type:* Valid

*Dependencies:* [SRS\_Spi\_12179] SPI Channel linkage *Supporting Material:* [SRS\_Spi\_12093] SPI Channel support

**select mode "normal" shall be available**

sequence

*Description:* The SPI Handler/Driver shall support static assignment of a priority to each

*Use Case:* Saving of crash data to external EEPROM should not be delayed due to

other SPI communication. Already requested other SPI communication shall

the SPI Handler/Driver shall access the SPI bus only for this channel.

Handler/Driver shall use this SPI channel and all consecutive channels of the

using linked channels, the starting channel of an action could be any of the

If an SPI access request selects channel 35 as starting channel for the access, only channels 35, 36, 37 and 38 will be used for that SPI access.

Selection of the assigned chip select pin before the transfer starts and

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**channel** 

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

deselection after the transfer has been finished. The SPI HW unit is

Selection of the assigned chip select pin before the transfer starts. If the transfer has been finished, the chip select is kept active. The SPI HW is kept

"Variable" means data contents change between two transmissions not

released.

**select mode "hold" shall be available**

allocated.

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.6.0

shall be available:

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.6.0

during a transmit.

*Use Case:* Transfer data to a simple SPI slave device

*Rationale:* Base requirement for data transfer

**5.1.1.3.7 [SRS\_Spi\_12033] For an SPI channel assigned to an SPI HW Unit the chip** 

*Description:* For an SPI channel assigned to an SPI HW Unit the chip select mode "hold"

*Rationale:* Some SPI slave devices require to be kept selected during data processing or between some coherent data transmissions.

**5.1.1.3.8 [SRS\_Spi\_12198] The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with** variable **data content**

*Description:* The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with **variable** data content.

"Short data sequence" means e.g. 10 words.

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01544, RS\_BRF\_01592)

*Use Case:* Send commands and addresses, receive results

**5.1.1.3.9 [SRS\_Spi\_12253] The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with** constant **data content**

*Description:* The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with **constant** data content.

*Rationale:* Normal SPI transfer.

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌈

⌈

⌈

*Type:* Valid

*Rationale:* --

17 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

"Short data sequence" means about 10 words.

18 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌈

⌈

⌈

⌋( RS\_BRF\_01792, RS\_BRF\_01912, RS\_BRF\_01544, RS\_BRF\_01592)

sequence.

**dummy send data shall be possible**

data to send.

dummy data

**variable send data shall be possible**

send to one device.

addresses of the registers

multiple HW devices.

**5.1.1.3.10 [SRS\_Spi\_12199] The SPI Handler/Driver shall provide the functionality of transferring any data to any devices in one transfer sequence**

*Rationale:* The amount of data sent shall not be limited by HW implementation. Static definition of communication sequences.

*Use Case:* Transfer data to multiple devices connected to the same SPI bus.

⌋( RS\_BRF\_01792, RS\_BRF\_01912, RS\_BRF\_01544, RS\_BRF\_01592)

*Description:* The SPI Handler/Driver shall provide the functionality of transferring any data

**5.1.1.3.11 [SRS\_Spi\_12200] Reading large data sequences from one slave device using** 

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

*Use Case:* Read multiple result registers from a complex SPI device sending only a

**5.1.1.3.12 [SRS\_Spi\_12261] Reading large data sequences from one slave device using** 

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

*Use Case:* Read multiple result registers from a complex SPI device transferring

to any devices like [SRS\_Spi\_12198] and [SRS\_Spi\_12253] in one transfer

One single trigger (e.g. periodic 10 ms) can start the communication to

(up to the magnitude of 100 words) data sequences with only one constant

(up to the magnitude of 100 words) data sequences with variable data to

19 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**5.1.1.3.13 [SRS\_Spi\_12201] Reading large data sequences from multiple slave devices** 

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

**5.1.1.3.14 [SRS\_Spi\_12262] Reading large data sequences from multiple slave devices** 

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

**5.1.1.3.15 [SRS\_Spi\_12202] The SPI Handler/Driver shall support data streams to a HW** 

*Description:* The SPI Handler/Driver shall support data streams to a HW device (CS signal) with variable number of data.

*Use Case:* Some external EEPROM devices support Burst modes and are capable of transfering data streams from 1 to 32 data bytes.

As the behaviour of the SPI bus is synchronous, no timeout detection is supported by

For the asynchronous SPI Driver also the general SPI Handler/Driver requirements

send to multiple slave devices.

*Use Case:* Read multiple result registers from multiple complex SPI devices

send to multiple SPI slave devices.

*Use Case:* Read multiple result registers from multiple complex SPI devices

(up to the magnitude of 100 words) data sequences with constant data to

(up to the magnitude of 100 words) data sequences with variable data to

**using dummy send data shall be possible**

**using variable send data shall be possible**

**device with variable number of data**

⌈

⌈

⌈

apply.

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**5.1.1.4 Fault Operation**

**5.1.2.1 Configuration**

the SPI Handler/Driver itself.

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

<span id="page-18-0"></span>**5.1.2 Asynchronous SPI functionality**

20 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**5.1.2.1.1 [SRS\_Spi\_12024] The SPI Handler/Driver shall allow the static configuration** 

*Description:* The SPI Handler/Driver shall allow the static configuration of the following

MCU dependent properties for SPI HW unit

**5.1.2.1.2 [SRS\_Spi\_12150] The SPI Handler/Driver shall allow the static configuration** 

*Description:* The SPI Handler/Driver shall allow the static configuration of all software and

Transmission end notification function

*Use Case:* 1: If a window watchdog and an EEPROM are connected to the SPI

*Dependencies:* [SRS\_Spi\_12025] Configuration of SPI general SW and HW properties

**5.1.2.2.1 [SRS\_Spi\_12108] The SPI Handler/Driver shall call the statically configured** 

*Description:* The SPI Handler/Driver shall call the statically configured notification function

reading/writing streams from the external EEPROM.

is a list of proposed properties:

Priority: 4 levels

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.1.1

associated to :

*Dependencies:* [SRS\_Spi\_12180], [SRS\_Spi\_12181]

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01064)

*Rationale:* Real time behavior, flexibility.

**of all software and hardware properties related to asynchronous SPI aspects**

hardware properties related to asynchronous SPI aspects. The following list

interface, the triggering of the watchdog shall have a higher priority than

Other HW configurations may require different behavior and priorities.

 A single SPI channel when its transmission has been performed, Linked SPI channels when their transmissions have been performed.

**of the following options**

*Rationale:* Flexibility and Scalability

*Rationale:* Flexibility and Scalability

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

**notification function**

**5.1.2.2 Normal Operation**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

options:

*Use Case:* Configuration of DMA buffering for SPI

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.1.0

Buffer / FIFO usage

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌈

⌈

⌈

21 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**5.1.2.2.2 [SRS\_Spi\_12099] The SPI Handler/Driver shall provide an asynchronous** 

*Description:* The SPI Handler/Driver shall provide an asynchronous read functionality.

This functionality shall read a data block with the passed length from the

This action shall be buffered and done when the driver is ready again. The caller shall be informed about the end of the transaction with a

This functionality shall write a data block with the passed length to the selected SPI device giving the following parameters to the driver:

The caller shall be informed about the end of the transaction with a

The application should be able to read asynchronously the requested

functionality. This functionality shall write a data block with the passed length to the selected SPI device and simultaneously read a data block of the same length from the selected SPI device, giving the following parameters to the

selected SPI device giving the following parameters to the driver:

Address of data buffer where received data is written to

**read functionality**

Channel

Length of the data

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.2.0

⌋( RS\_BRF\_01792, RS\_BRF\_01912, RS\_BRF\_01056)

Channel

information..

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.4.0

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

driver: Channel

 Source address Write address

**read-write functionality**

 Source address Length of the data

notification as configured.

notification as configured..

*Rationale:* To allow reading buffered data without blocking SPI transmissions.

**5.1.2.2.3 [SRS\_Spi\_12101] The SPI Handler/Driver shall provide an asynchronous** 

*Description:* The SPI Handler/Driver shall provide an asynchronous write functionality.

*Rationale:* This action will be buffered and done when the driver is ready again.

**5.1.2.2.4 [SRS\_Spi\_12103] The SPI Handler/Driver shall provide an asynchronous** 

*Description:* The SPI Handler/Driver shall provide an asynchronous read-write

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**write functionality**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

⌈

⌈

⌈

The application should be able to read asynchronously the requested

control outputs using a SPI ASIC. These devices use to give you a feedback

The SPI channels can have different priorities. After release of the SPI HW unit, the requesting SPI channel with the highest priority gets the transfer

22 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

Length of the data

of the status of the outputs.

*Rationale:* This action will be buffered and done when the driver is ready again. *Use Case:* Write-read functionality for SPI devices with simultaneous feedback, e.g.

**5.1.2.2.5 [SRS\_Spi\_12037] The SPI Handler/Driver shall allow a priority controlled** 

*Rationale:* Efficient allocation algorithm with deterministic job execution.

**5.1.2.2.6 [SRS\_Spi\_12104] The SPI Handler/Driver shall provide a synchronous** 

*Description:* The SPI Handler/Driver shall provide a synchronous functionality which

*Use Case:* To know if data transfer is done but also to know if ECU could go to sleep.

**5.1.2.2.7 [SRS\_Spi\_12170] The SPI Handler/Driver shall not provide the ability to** 

*Description:* The SPI Handler/Driver does not provide the ability to prevent a channel

new data to the same SPI channel.

Because of this, it is the user's responsibility to take care of data consistency by waiting for the completion of a SPI channel's transmission before writing

This has to be described as a constraint in the software specification of the

*Description:* The SPI Handler/Driver shall allow a priority controlled allocation of the HW

information.

*Supporting Material:* BMW Specification MCAL V1.0a

**allocation of the HW SPI unit**

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

SPI unit:

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.7.0

**functionality which returns any transfer status**

*Rationale:* Check whether the SPI transmission is done.

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

**prevent a channel data overwrite**

data overwrite.

SPI Handler/Driver..

returns any transfer status..

right.

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌈

⌈

⌈

23 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

**5.1.3.1.2 [SRS\_Spi\_12153] The SPI Handler/Driver shall provide a synchronous write** 

*Description:* The SPI Handler/Driver shall provide a synchronous write functionality. This

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**5.1.3.1 Normal Operation**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**functionality**

*Type:* Valid

**functionality**

apply.

⌈

⌈

⌋(RS\_BRF\_01792, RS\_BRF\_01912)

<span id="page-22-0"></span>**5.1.3 Synchronous SPI functionality**

*Use Case:* The user shall follow the following sequence:

enough)

Channel

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

Channel

 Source address Length of the data

Length of the data

*Use Case:* Read data from an I/O Shift register on board device.

1. Call 'write SPI channel'

1. Call 'write SPI channel'

2. Call 'start SPI channel transfer' 3. Wait for end of transmission 4. Call 'write SPI channel'

2. Call 'start SPI channel transfer'

The following sequence may cause overwriting of data:

For the synchronous SPI Driver also the general SPI Handler/Driver requirements

**5.1.3.1.1 [SRS\_Spi\_12152] The SPI Handler/Driver shall provide a synchronous read** 

*Description:* The SPI Handler/Driver shall provide a synchronous read functionality. This

Address of data buffer where received data is written to

This action shall be done synchronously with the call of function.

3. Call 'write SPI channel' (may overwrite the data if the SPI is not fast

functionality shall allow the reading of a data block with the passed length from the selected SPI device giving the following parameters to the driver:

functionality shall allow the writing of a data block with the passed length to the selected SPI device giving the following parameters to the driver:

This action shall be done synchronously with the call of function.

This functionality shall allow the writing of a data block with the passed length to the selected SPI device, and simultaneously the reading of a data block with the same length from the selected SPI device, giving the following

caller. During the processing of an SPI bus transmission all other requests to

**5.1.3.1.3 [SRS\_Spi\_12154] The SPI Handler/Driver shall provide a synchronous write-**

*Description:* The SPI Handler/Driver shall provide a synchronous write-read functionality.

This action shall be done synchronously.

**5.1.3.1.4 [SRS\_Spi\_12151] The SPI Handler/Driver shall perform jobs in the order** 

*Description:* The SPI Handler/Driver shall perform jobs in the order requested by the

the same SPI bus shall be discarded.

*Rationale:* To support a pre-emptive multi tasking system.

*Use Case:* Write-read functionality for SPI devices with simultaneous feedback (SMART

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌈

⌈

**read functionality**

*Use Case:* Write data to an external EEPROM device.

parameters to the driver:

devices for power stages).

 Source address. Destination address Length of the data.

Channel.

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

**requested by the caller**

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

24 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103, SRS\_Spi\_12104, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154, SRS\_Spi\_13400, SRS\_Spi\_13401

SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12253

SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12253

SRS\_Spi\_12024, SRS\_Spi\_12025, SRS\_Spi\_12026, SRS\_Spi\_12032, SRS\_Spi\_12033, SRS\_Spi\_12037, SRS\_Spi\_12093, SRS\_Spi\_12094, SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103, SRS\_Spi\_12104, SRS\_Spi\_12108, SRS\_Spi\_12150, SRS\_Spi\_12151, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154, SRS\_Spi\_12170, SRS\_Spi\_12179, SRS\_Spi\_12180, SRS\_Spi\_12181, SRS\_Spi\_12197, SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12200, SRS\_Spi\_12201, SRS\_Spi\_12202, SRS\_Spi\_12253, SRS\_Spi\_12256, SRS\_Spi\_12257, SRS\_Spi\_12258, SRS\_Spi\_12259, SRS\_Spi\_12260, SRS\_Spi\_12261, SRS\_Spi\_12262,

SRS\_Spi\_12024, SRS\_Spi\_12025, SRS\_Spi\_12026, SRS\_Spi\_12032, SRS\_Spi\_12033, SRS\_Spi\_12037, SRS\_Spi\_12093, SRS\_Spi\_12094, SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103, SRS\_Spi\_12104, SRS\_Spi\_12108, SRS\_Spi\_12150, SRS\_Spi\_12151, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154, SRS\_Spi\_12170, SRS\_Spi\_12179, SRS\_Spi\_12180, SRS\_Spi\_12181, SRS\_Spi\_12197, SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12200, SRS\_Spi\_12201, SRS\_Spi\_12202, SRS\_Spi\_12253, SRS\_Spi\_12256, SRS\_Spi\_12257, SRS\_Spi\_12258, SRS\_Spi\_12259, SRS\_Spi\_12260, SRS\_Spi\_12261, SRS\_Spi\_12262,

SRS\_Spi\_13400, SRS\_Spi\_13401

SRS\_Spi\_13400, SRS\_Spi\_13401

25 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

<span id="page-24-0"></span>**6 Requirements Tracing**

RS\_BRF\_00241 AUTOSAR shall support

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

layer modules

RS\_BRF\_01064 AUTOSAR BSW shall

RS\_BRF\_01080 AUTOSAR shall allow

devices

RS\_BRF\_01544 AUTOSAR communication

RS\_BRF\_01592 AUTOSAR communication

RS\_BRF\_01792 AUTOSAR shall support SPI

RS\_BRF\_01912 AUTOSAR microcontroller

access to SPI

abstraction shall provide

and reception of communication data

underlying bus

redundant multiple communication links

shall provide standardized

provide callback functions in order to access upper

access to internal and external peripheral

shall define transmission

shall offer data transfer on user request, time based, and requested via the

**Requirement Description Satisfied by**

SRS\_Spi\_12093

SRS\_Spi\_12108

SRS\_Spi\_12256

26 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

27 of 27 Document ID 77: AUTOSAR\_CP\_SRS\_SPIHandlerDriver

<span id="page-26-0"></span>**7 Related Documentation**

<span id="page-26-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_CP\_TR\_BSWModuleList.pdf

AUTOSAR\_CP\_SRS\_BSWGeneral.pdf

AUTOSAR\_CP\_SRS\_SPALGeneral.pdf

AUTOSAR\_FOTPS\_StandardizationTemplate.pdf

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[1] List of Basic Software Modules

[2] Layered Software Architecture

[4] General Requirements on SPAL

[5] Software Standardization Template