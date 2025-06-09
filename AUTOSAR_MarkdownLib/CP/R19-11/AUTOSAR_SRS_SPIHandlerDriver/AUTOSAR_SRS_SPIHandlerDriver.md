1 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

**Document Change History**

Handler/Driver

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Document

according to

Legal disclaimer revised

Legal disclaimer revised

Changed Document Status from

New chapter "Requirements tracing"

Link Requirement with BSW Feature

Updating format of requirements

TPS\_StandardizationTemplate

**Date Release Changed by Change Description**

**Document Title** Requirements on SPI

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

4.4.0 AUTOSAR

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 77

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2018-10-19- 1131

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

for Release 2.0.

§5.2.1 / §5.3.1)

functional perimeter,

and SRS\_Spi\_12197], [SRS\_Spi\_13400], [SRS\_Spi\_13401]

[SRS\_Spi\_13400],

SRS\_Spi\_12154

SPAL V1.0.0

SRS\_Spi\_12153 and

Small layout adaptations made

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

 Change of the document scope (§1), the functional overview (§5.1.1 /

Add of [SRS\_Spi\_13400] Scalable

[SRS\_Spi\_13401] Functional perimeter statically configurable Change of following requirements SRS\_Spi\_12151, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154

Approvement of [SRS\_Spi\_12151],

Initial release as a part of the SRS

[SRS\_Spi\_13401], SRS\_Spi\_12152,

extended

2 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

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

4 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

1 Scope of document [.............................................................................................](#page-4-0) 5

2 [How to read this document..................................................................................](#page-5-0) 6

3 Acronyms and abbreviations [...............................................................................](#page-7-0) 8

4 [Functional Overview............................................................................................](#page-8-0) 9

5 [Requirement Specification.................................................................................](#page-10-0) 11

6 Requirements Tracing [.......................................................................................](#page-23-0) 24

7 [Related Documentation.....................................................................................](#page-25-0) 26

7.1 Deliverables of AUTOSAR [.........................................................................](#page-25-1) 26

5.1 Functional Requirements [...........................................................................](#page-10-1) 11 5.1.1 [SPI Handler/Driver, common requirements.........................................](#page-10-2) 11 5.1.2 [Asynchronous SPI functionality...........................................................](#page-17-0) 18 5.1.3 [Synchronous SPI functionality.............................................................](#page-21-0) 22

4.1 [SPI Handler/Driver, common functionality....................................................](#page-8-1) 9 4.2 [Asynchronous SPI functionality....................................................................](#page-8-2) 9 4.3 [Synchronous SPI functionality....................................................................](#page-9-0) 10

2.1 [Conventions used.........................................................................................](#page-5-1) 6 2.2 Requirements structure [................................................................................](#page-6-0) 7

**Table of Content**

5 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

This document specifies requirements on the monolithic SPI Handler/Driver module

First scope for specification of requirements on basic software module is systems which are not safety relevant. For this reason safety requirements are assigned to

<span id="page-4-0"></span>**1 Scope of document**

 Multiple SPI busses handling Synchronous SPI transmission Asynchronous SPI transmission

including:

**Constraints**

medium priority.

6 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

<span id="page-5-1"></span>**2.1 Conventions used**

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

7 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**2.2 Requirements structure**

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

8 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

Channel A Channel is a software exchange medium for data that are defined with the same

Job A Job is composed of one or several Channels with the same Chip Select (is not

cannot be interrupted by another Job. A Job has an assigned priority. Sequence A Sequence is a number of consecutive Jobs to transmit but it can be

criteria: Config. Parameters, Number of Data elements with same size and data

released during the processing of Job). A Job is considered atomic and therefore

rescheduled ⌋()between Jobs using a priority mechanism. A Sequence

(by another Sequence transmission) or not depending on a static configuration.

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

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

9 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

requirements that are valid both for synchronous and asynchronous SPI drivers.

<span id="page-8-2"></span>**4.2 Asynchronous SPI functionality**

**MCAL**

**HAL**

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

<span id="page-8-0"></span>**4 Functional Overview**

SPI master.

<span id="page-8-1"></span>**4.1 SPI Handler/Driver, common functionality**

A SPI bus is a master slave multi node bus system, the master sets a Chip Select (CS) to select a slave for data communication. The SPI (Serial Peripheral Interface) has a 4-wire synchronous serial interface. Data communication is enabled with a Chip Select wire (CS). Data is transmitted with a 3-wire interface consisting of wires

The following SPI module provides channel based read, write and transfer access to different devices on SPI busses. A SPI channel represents data elements (8 to 16 data bits). These channels could be combined in sequence which shall not be interrupted (e.g. Daisy-Chain, EEPROM). Channels have a static configuration defining baud rate, chip select,… A SPI device is generally identified by the used SPI hardware unit and the associated chip select line. The module can operate only as

for serial data input (MOSI), serial data output (MISO) and Serial ClocK (SCK).

Scalability of functionalities

Feature

… Feature #k

#1

This part of the monolithic SPI Handler/Driver could be so-called driver and provides asynchronous read, write and transfer access to different devices on SPI busses and callback notifications. The access to the different SPI channels is priority controlled.

This part of the monolithic SPI Handler/Driver could be so-called driver and provides

synchronous read and write access to different devices on SPI busses.

<span id="page-9-0"></span>**4.3 Synchronous SPI functionality**

10 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

11 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

**5.1.1.1.4 [SRS\_Spi\_12257] The SPI Handler/Driver shall support the communication to** 

<span id="page-10-0"></span>**5 Requirement Specification**

**busses of communication**

<span id="page-10-2"></span>**5.1.1 SPI Handler/Driver, common requirements**

channels..

⌋(RS\_BRF\_00241, RS\_BRF\_01792,RS\_BRF\_01912)

**5.1.1.1.1 [SRS\_Spi\_12093] The SPI Handler/Driver shall be able to handle multiple** 

*Description:* The SPI Handler/Driver shall be able to handle multiple busses of

**5.1.1.1.2 [SRS\_Spi\_12094] The SPI Handler/Driver shall handle the chip select**

**5.1.1.1.3 [SRS\_Spi\_12256] The SPI Handler/Driver shall support all controller** 

*Description:* The SPI Handler/Driver shall support all controller peripherals, which are

capable of performing the SPI functionality (data in/ data out/ clock+ optional

*Description:* The SPI Handler/Driver shall handle the chip select.

chip select signal).

⌋( RS\_BRF\_01080, RS\_BRF\_01792, RS\_BRF\_01912)

*Rationale:* This will abstract the upper layers from the hardware, making reference to the information and not to the hardware.

communication. Every device connected to SPI busses will be handled by

<span id="page-10-1"></span>**5.1 Functional Requirements**

**5.1.1.1 General**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**daisy chained HW devices**

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**peripherals**

⌈

⌈

*Rationale:* Basic functionality

⌋(RS\_BRF\_01912, RS\_BRF\_01792)

*Rationale:* HW encapsulation

⌈

⌈

12 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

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

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.1.1

*Rationale:* Flexibility and Scalability

⌋(RS\_BRF\_01792, RS\_BRF\_01912)

*Rationale:* To optimize the memory and CPU resource usage.

HW devices. During the transfer to/from the HW devices, the CS signal shall

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**to fit the needs of the ECU**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.1.1.2 Configuration**

*Type:* Valid

*Use Case:* --

⌈

⌈

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

13 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

**5.1.1.2.5 [SRS\_Spi\_13401] The SPI Handler/Driver functionalities shall be statically** 

**5.1.1.2.2 [SRS\_Spi\_12179] The SPI Handler/Driver shall allow linking consecutive SPI** 

*Description:* The SPI Handler/Driver shall allow linking consecutive SPI channels by static

someone uses channels 30 to 35 in such a way that:

*Use Case:* As a clarifying example: To communicate with an external SPI EEPROM

 Channel 30 is the action command Channel 31 is the high address Channel 32 is the low address

 Channel 34 is the first byte of the data Channel 35 is the second byte of the data

**5.1.1.2.3 [SRS\_Spi\_12026] The SPI Handler/Driver shall allow the static configuration** 

*Description:* The SPI Handler/Driver shall allow the static configuration of the desired

**5.1.1.2.4 [SRS\_Spi\_12197] The transmission data width of each SPI channel shall be** 

*Rationale:* The size of the registers in the SPI devices varies depending on application

*Use Case:* ADC result register is 10 bit, port extension is 8 bit. Whole transfer to one device done without releasing the CS.

transmission data width for each SPI channel in the range of 1 to 32 bits (not

*Description:* The SPI Handler/Driver shall offer the possibility of configuring the

number of SPI channels (max. 255)..

*Rationale:* The SPI-Master normally controls more than one device.

**channels by static configuration**

configuration. *Rationale:* Allow to form streams of SPI communication.

*Dependencies:* [SRS\_Spi\_12181] Handling of linked SPI channels

*Supporting Material:* [SRS\_Spi\_12093] SPI Channel support

**of the desired number of SPI channels**

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.1.2

only 8, 16 or 32 bits).

needs.

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

**configurable**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**configurable**

⌈

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

⌈

⌈

⌈

14 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

*Description:* The SPI Handler/Driver shall support static assignment of a priority to each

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

**5.1.1.3.3 [SRS\_Spi\_12260] Different priorities of sequences shall be supported**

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

sequence

*Type:* Valid

*Supporting Material:* --

**5.1.1.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋(RS\_BRF\_01792,RS\_BRF\_01912)

⌈

⌈

⌈

15 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

*Rationale:* Allow prioritization of asynchronous communication requests.

*Dependencies:* -- *Supporting Material:* --

**channel** 

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌈

⌈

⌈

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

be delayed until crash data is saved.

**5.1.1.3.4 [SRS\_Spi\_12180] The SPI Driver shall access the SPI bus only for the** 

*Description:* If an SPI access request for a single (not linked) SPI channel is performed,

*Rationale:* This is nearly trivial, but helps understanding the following requirement

**5.1.1.3.5 [SRS\_Spi\_12181] If an SPI access request for a linked channel is performed,** 

*Rationale:* Support different communication stream lengths. In an SPI communication

**5.1.1.3.6 [SRS\_Spi\_12032] For an SPI channel assigned to an SPI HW Unit the chip** 

*Description:* For an SPI channel assigned to an SPI HW Unit the chip select mode

"normal" shall be available:

*Description:* If an SPI access request for a linked channel is performed, the SPI

same link for SPI bus access.

channels that form the stream.

**the SPI Handler/Driver shall use this SPI channel and all the linked channels** 

[SRS\_Spi\_12181]. *Use Case:* Simple transmission of one SPI channel.

*Supporting Material:* [SRS\_Spi\_12093] SPI Channel support

*Use Case:* Channels 30 to 38 are linked.

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

*Rationale:* Normal SPI transfer.

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Dependencies:* [SRS\_Spi\_12179] SPI Channel linkage *Supporting Material:* [SRS\_Spi\_12093] SPI Channel support

**select mode "normal" shall be available**

released.

*Use Case:* Saving of crash data to external EEPROM should not be delayed due to

other SPI communication. Already requested other SPI communication shall

the SPI Handler/Driver shall access the SPI bus only for this channel.

Handler/Driver shall use this SPI channel and all consecutive channels of the

using linked channels, the starting channel of an action could be any of the

If an SPI access request selects channel 35 as starting channel for the access, only channels 35, 36, 37 and 38 will be used for that SPI access.

Selection of the assigned chip select pin before the transfer starts and deselection after the transfer has been finished. The SPI HW unit is

16 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.6.0

shall be available:

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.6.0

during a transmit.

*Use Case:* Transfer data to a simple SPI slave device

*Rationale:* Base requirement for data transfer

**select mode "hold" shall be available**

allocated.

**5.1.1.3.7 [SRS\_Spi\_12033] For an SPI channel assigned to an SPI HW Unit the chip** 

*Description:* For an SPI channel assigned to an SPI HW Unit the chip select mode "hold"

*Rationale:* Some SPI slave devices require to be kept selected during data processing or between some coherent data transmissions.

**5.1.1.3.8 [SRS\_Spi\_12198] The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with** variable **data content**

*Description:* The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with **variable** data content.

"Short data sequence" means e.g. 10 words.

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01544, RS\_BRF\_01592)

*Use Case:* Send commands and addresses, receive results

⌋( RS\_BRF\_01792, RS\_BRF\_01912, RS\_BRF\_01544, RS\_BRF\_01592)

**5.1.1.3.9 [SRS\_Spi\_12253] The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with** constant **data content**

*Description:* The SPI Handler/Driver shall provide the functionality of transferring one short data sequence with **constant** data content.

"Short data sequence" means about 10 words.

Selection of the assigned chip select pin before the transfer starts. If the transfer has been finished, the chip select is kept active. The SPI HW is kept

"Variable" means data contents change between two transmissions not

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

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

*Dependencies:* -- *Supporting Material:* --

17 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

**5.1.1.3.13[SRS\_Spi\_12201] Reading large data sequences from multiple slave devices** 

**5.1.1.3.10[SRS\_Spi\_12199] The SPI Handler/Driver shall provide the functionality of transferring any data to any devices in one transfer sequence**

*Rationale:* The amount of data sent shall not be limited by HW implementation. Static definition of communication sequences.

*Use Case:* Transfer data to multiple devices connected to the same SPI bus.

⌋( RS\_BRF\_01792, RS\_BRF\_01912, RS\_BRF\_01544, RS\_BRF\_01592)

*Description:* The SPI Handler/Driver shall provide the functionality of transferring any data

**5.1.1.3.11[SRS\_Spi\_12200] Reading large data sequences from one slave device using** 

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

*Use Case:* Read multiple result registers from a complex SPI device sending only a

**5.1.1.3.12[SRS\_Spi\_12261] Reading large data sequences from one slave device using** 

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

*Use Case:* Read multiple result registers from a complex SPI device transferring

to any devices like [SRS\_Spi\_12198] and [SRS\_Spi\_12253] in one transfer

One single trigger (e.g. periodic 10 ms) can start the communication to

(up to the magnitude of 100 words) data sequences with only one constant

(up to the magnitude of 100 words) data sequences with variable data to

(up to the magnitude of 100 words) data sequences with constant data to

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

sequence.

**dummy send data shall be possible**

data to send.

dummy data

**variable send data shall be possible**

send to one device.

**using dummy send data shall be possible**

addresses of the registers

multiple HW devices.

18 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

*Description:* The SPI Handler/Driver shall allow the static configuration of the following

send to multiple SPI slave devices.

*Use Case:* Read multiple result registers from multiple complex SPI devices

**using variable send data shall be possible**

**device with variable number of data**

**5.1.1.3.14[SRS\_Spi\_12262] Reading large data sequences from multiple slave devices** 

*Description:* The SPI Handler/Driver shall provide the functionality of transferring large

**5.1.1.3.15[SRS\_Spi\_12202] The SPI Handler/Driver shall support data streams to a HW** 

*Description:* The SPI Handler/Driver shall support data streams to a HW device (CS signal) with variable number of data.

*Use Case:* Some external EEPROM devices support Burst modes and are capable of transfering data streams from 1 to 32 data bytes.

As the behaviour of the SPI bus is synchronous, no timeout detection is supported by

For the asynchronous SPI Driver also the general SPI Handler/Driver requirements

**5.1.2.1.1 [SRS\_Spi\_12024] The SPI Handler/Driver shall allow the static configuration** 

send to multiple slave devices.

*Use Case:* Read multiple result registers from multiple complex SPI devices

(up to the magnitude of 100 words) data sequences with variable data to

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

*Type:* Valid

the SPI Handler/Driver itself.

⌈

⌈

apply.

⌈

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

<span id="page-17-0"></span>**5.1.2 Asynchronous SPI functionality**

**of the following options**

options:

19 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

*Description:* The SPI Handler/Driver shall provide an asynchronous read functionality.

**5.1.2.2.2 [SRS\_Spi\_12099] The SPI Handler/Driver shall provide an asynchronous** 

Buffer / FIFO usage

*Rationale:* Flexibility and Scalability

*Rationale:* Flexibility and Scalability

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

**notification function**

**5.1.2.2 Normal Operation**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

**read functionality**

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

*Dependencies:* --

*Type:* Valid

⌈

⌈

⌈

*Use Case:* Configuration of DMA buffering for SPI

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.1.0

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

This functionality shall read a data block with the passed length from the

selected SPI device giving the following parameters to the driver:

20 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

*Rationale:* This action will be buffered and done when the driver is ready again. *Use Case:* Write-read functionality for SPI devices with simultaneous feedback, e.g.

of the status of the outputs.

Channel

*Use Case:* -- *Dependencies:* --

⌈

⌈

**write functionality**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

Length of the data

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.2.0

⌋( RS\_BRF\_01792, RS\_BRF\_01912, RS\_BRF\_01056)

Channel

information..

*Supporting Material:* BMW Specification MCAL V1.0a, MAL40.4.0

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

driver: Channel

information.

 Source address Write address Length of the data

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

Address of data buffer where received data is written to

This action shall be buffered and done when the driver is ready again. The caller shall be informed about the end of the transaction with a

This functionality shall write a data block with the passed length to the selected SPI device giving the following parameters to the driver:

The caller shall be informed about the end of the transaction with a

The application should be able to read asynchronously the requested

functionality. This functionality shall write a data block with the passed length to the selected SPI device and simultaneously read a data block of the same length from the selected SPI device, giving the following parameters to the

The application should be able to read asynchronously the requested

control outputs using a SPI ASIC. These devices use to give you a feedback

21 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

The following sequence may cause overwriting of data:

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

⌈

⌈

⌈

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

1. Call 'write SPI channel'

*Use Case:* The user shall follow the following sequence:

returns any transfer status..

right.

**5.1.2.2.5 [SRS\_Spi\_12037] The SPI Handler/Driver shall allow a priority controlled** 

*Rationale:* Efficient allocation algorithm with deterministic job execution.

**5.1.2.2.6 [SRS\_Spi\_12104] The SPI Handler/Driver shall provide a synchronous** 

*Description:* The SPI Handler/Driver shall provide a synchronous functionality which

*Use Case:* To know if data transfer is done but also to know if ECU could go to sleep.

**5.1.2.2.7 [SRS\_Spi\_12170] The SPI Handler/Driver shall not provide the ability to** 

*Description:* The SPI Handler/Driver does not provide the ability to prevent a channel

new data to the same SPI channel.

2. Call 'start SPI channel transfer' 3. Wait for end of transmission 4. Call 'write SPI channel'

Because of this, it is the user's responsibility to take care of data consistency by waiting for the completion of a SPI channel's transmission before writing

This has to be described as a constraint in the software specification of the

*Description:* The SPI Handler/Driver shall allow a priority controlled allocation of the HW

The SPI channels can have different priorities. After release of the SPI HW unit, the requesting SPI channel with the highest priority gets the transfer

22 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

1. Call 'write SPI channel'

enough)

Channel

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

Channel

*Use Case:* Write data to an external EEPROM device.

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

 Source address Length of the data

Length of the data

*Use Case:* Read data from an I/O Shift register on board device.

*Dependencies:* -- *Supporting Material:* --

**5.1.3.1 Normal Operation**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**functionality**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**functionality**

apply.

⌈

⌈

⌋(RS\_BRF\_01792, RS\_BRF\_01912)

<span id="page-21-0"></span>**5.1.3 Synchronous SPI functionality**

2. Call 'start SPI channel transfer'

For the synchronous SPI Driver also the general SPI Handler/Driver requirements

**5.1.3.1.1 [SRS\_Spi\_12152] The SPI Handler/Driver shall provide a synchronous read** 

*Description:* The SPI Handler/Driver shall provide a synchronous read functionality. This

**5.1.3.1.2 [SRS\_Spi\_12153] The SPI Handler/Driver shall provide a synchronous write** 

*Description:* The SPI Handler/Driver shall provide a synchronous write functionality. This

Address of data buffer where received data is written to

This action shall be done synchronously with the call of function.

3. Call 'write SPI channel' (may overwrite the data if the SPI is not fast

functionality shall allow the reading of a data block with the passed length from the selected SPI device giving the following parameters to the driver:

functionality shall allow the writing of a data block with the passed length to the selected SPI device giving the following parameters to the driver:

This action shall be done synchronously with the call of function.

23 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

**5.1.3.1.3 [SRS\_Spi\_12154] The SPI Handler/Driver shall provide a synchronous write-**

*Description:* The SPI Handler/Driver shall provide a synchronous write-read functionality.

This action shall be done synchronously.

**5.1.3.1.4 [SRS\_Spi\_12151] The SPI Handler/Driver shall perform jobs in the order** 

*Description:* The SPI Handler/Driver shall perform jobs in the order requested by the

the same SPI bus shall be discarded.

*Rationale:* To support a pre-emptive multi tasking system.

*Use Case:* Write-read functionality for SPI devices with simultaneous feedback (SMART

parameters to the driver:

devices for power stages).

 Source address. Destination address Length of the data.

Channel.

⌋( RS\_BRF\_01792, RS\_BRF\_01912,RS\_BRF\_01056)

**requested by the caller**

⌋( RS\_BRF\_01792, RS\_BRF\_01912)

This functionality shall allow the writing of a data block with the passed length to the selected SPI device, and simultaneously the reading of a data block with the same length from the selected SPI device, giving the following

caller. During the processing of an SPI bus transmission all other requests to

**read functionality**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌈

⌈

SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103, SRS\_Spi\_12104, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154, SRS\_Spi\_13400, SRS\_Spi\_13401

SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12253

SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12253

SRS\_Spi\_12024, SRS\_Spi\_12025, SRS\_Spi\_12026, SRS\_Spi\_12032, SRS\_Spi\_12033, SRS\_Spi\_12037, SRS\_Spi\_12093, SRS\_Spi\_12094, SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103, SRS\_Spi\_12104, SRS\_Spi\_12108, SRS\_Spi\_12150, SRS\_Spi\_12151, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154, SRS\_Spi\_12170, SRS\_Spi\_12179, SRS\_Spi\_12180, SRS\_Spi\_12181, SRS\_Spi\_12197, SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12200, SRS\_Spi\_12201, SRS\_Spi\_12202, SRS\_Spi\_12253, SRS\_Spi\_12256, SRS\_Spi\_12257, SRS\_Spi\_12258, SRS\_Spi\_12259, SRS\_Spi\_12260, SRS\_Spi\_12261, SRS\_Spi\_12262,

SRS\_Spi\_12024, SRS\_Spi\_12025, SRS\_Spi\_12026, SRS\_Spi\_12032, SRS\_Spi\_12033, SRS\_Spi\_12037, SRS\_Spi\_12093, SRS\_Spi\_12094, SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103, SRS\_Spi\_12104, SRS\_Spi\_12108, SRS\_Spi\_12150, SRS\_Spi\_12151, SRS\_Spi\_12152, SRS\_Spi\_12153, SRS\_Spi\_12154, SRS\_Spi\_12170, SRS\_Spi\_12179, SRS\_Spi\_12180, SRS\_Spi\_12181, SRS\_Spi\_12197, SRS\_Spi\_12198, SRS\_Spi\_12199, SRS\_Spi\_12200, SRS\_Spi\_12201, SRS\_Spi\_12202, SRS\_Spi\_12253, SRS\_Spi\_12256, SRS\_Spi\_12257, SRS\_Spi\_12258, SRS\_Spi\_12259, SRS\_Spi\_12260, SRS\_Spi\_12261, SRS\_Spi\_12262,

SRS\_Spi\_13400, SRS\_Spi\_13401

SRS\_Spi\_13400, SRS\_Spi\_13401

24 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-23-0"></span>**6 Requirements Tracing**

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

25 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

26 of 26 Document ID 77: AUTOSAR\_SRS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-25-0"></span>**7 Related Documentation**

<span id="page-25-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[5] Software Standardization Template

[4] General Requirements on SPAL

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[1] List of Basic Software Modules

[2] Layered Software Architecture