1 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on EEPROM

Driver

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Formal updates to

Traceability of

extended

(TPS\_STDT\_00078)

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Small layout adaptations made

BSWAndRTE\_Features

Changed Document Status from

Removed obsolete references

TPS\_standardizationTemplate

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 192

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

minor changes regarding formal

Initial release as a part of the SRS

for Release 2.0

SPAL V1.0.0

issues

2 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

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

5 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

**Constraints**

medium priority.

This document specifies requirements on the module EEPROM Driver.

First scope for specification of requirements on basic software modules is systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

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

7 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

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

8 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Acronym: Description:* CS Chip select

EOL End Of Line

DIO Digital Input Output ECU Electric Control Unit

ICU Interrupt Capture Unit

MCU Microcontroller Unit

MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

*Abbreviation: Description:* STD Standard REQ Requirement

expected to be known.

MCAL Microcontroller Abstraction Layer

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package

UNINIT Uninitialized (= not initialized)

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is

9 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

The internal EEPROM driver provides services for initialization and reading, writing,

The external EEPROM driver provides services for initialization and reading, writing,

<span id="page-8-0"></span>**4 Functional Overview**

<span id="page-8-1"></span>**4.1 Internal EEPROM Driver**

erasing to/from internal EEPROM.

<span id="page-8-2"></span>**4.2 External EEPROM Driver**

erasing to/from external EEPROM.

10 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

RS\_BRF\_01000 AUTOSAR architecture shall

RS\_BRF\_01008 AUTOSAR shall organize the

RS\_BRF\_01080 AUTOSAR shall allow access

RS\_BRF\_01136 AUTOSAR shall support

start-up

RS\_BRF\_01928 AUTOSAR microcontroller

hardware

RS\_BRF\_01808 AUTOSAR non-volatile

organize the BSW in a hardware independent and a hardware dependent layer

to internal and external peripheral devices

memory handling shall support different kinds of memory hardware

abstraction shall provide access to non-volatile memory

variants of configured BSW data resolved after system

hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

**Requirement Description Satisfied by**

SRS\_Eep\_12053

SRS\_Eep\_12053

SRS\_Eep\_12124, SRS\_Eep\_12164

SRS\_Eep\_00096, SRS\_Eep\_12164

SRS\_Eep\_12051, SRS\_Eep\_12052

SRS\_Eep\_00087, SRS\_Eep\_00088, SRS\_Eep\_00089, SRS\_Eep\_00090, SRS\_Eep\_00091, SRS\_Eep\_00092, SRS\_Eep\_00094, SRS\_Eep\_00095, SRS\_Eep\_12047, SRS\_Eep\_12050, SRS\_Eep\_12072, SRS\_Eep\_12091, SRS\_Eep\_12156, SRS\_Eep\_12157

11 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

length from the internal EEPROM.

*Description:* The EEPROM driver shall provide an asynchronous read function that reads

a data block starting from the requested EEPROM address with the passed

**6.1.1.2.1 [SRS\_Eep\_00087] The EEPROM driver shall provide an asynchronous read** 

<span id="page-10-0"></span>**6 Requirement Specification**

**6.1.1.1.1 [SRS\_Eep\_00096] EEPROM driver static shall be configured**

configurable:

size)

*Dependencies:* [SRS\_Eep\_12072] Job processing – fast mode

properties:

*Rationale:* For configuration of higher layers

*Description:* The following constants of the EEPROM driver shall be statically

1. EEPROM base address

processing function

deadline checks are necessary

**6.1.1.1.2 [SRS\_Eep\_12071] The EEPROM properties shall be published**

*Description:* The EEPROM driver description shall publish the following EEPROM

 total physical EEPROM size value of erased EEPROM cell

*Use Case:* 5: needed if the EEPROM hardware does not provide this timing and/or

[SRS\_Eep\_12157] Job processing – normal mode

 size of one EEPROM cell (e.g. 8bit, 16bit, …) Physical memory segmentation (minimum writable/readable/erasable units)

2. EEPROM size (can be equal or smaller than physical EEPROM

3. maximum block sizes (write, erase) processed within the job

processed within the job processing function

4. maximum read block sizes for normal and fast EEPROM mode

5. call cycle of cyclic job processing function for read, write, erase

<span id="page-10-1"></span>**6.1 Functional requirements**

*Rationale:* Basic configuration

<span id="page-10-2"></span>**6.1.1 Internal EEPROM Driver**

**6.1.1.1 Configuration**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.1.2 Normal Operation**

**function**

*Type:* Valid

⌋(RS\_BRF\_01136)

⌈

⌈

⌋()

⌈

EEPROM driver shall provide byte-wise data read access.

**6.1.1.2.2 [SRS\_Eep\_00088] The EEPROM driver shall provide an asynchronous write** 

*Description:* The EEPROM driver shall provide an asynchronous write function that writes

done automatically before the write command is executed.

EEPROM driver shall provide byte-wise data write access.

and rewrite the additional affected data in the block.

**6.1.1.2.3 [SRS\_Eep\_00089] The EEPROM driver shall provide an asynchronous erase** 

*Description:* The EEPROM driver shall provide an asynchronous erase function that

passed length from the internal EEPROM.

and rewrite the additional affected data in the block.

*Rationale:* For some EEPROM types an erased EEPROM can be programmed much

Get sure that data is really erased

Fast saving of crash data

length to the internal EEPROM.

a data block starting from the requested EEPROM address with the passed

If the erasable block doesn't align to the write request, the driver shall buffer

erases a data block starting from the requested EEPROM address with the

If the erasable block doesn't align to the erase request, the driver shall buffer

The EEPROM driver shall choose the optimal erase strategy internally. E.g. use block erase commands if supported by EEPROM hardware and the passed borders of the data block to be erased fit to a physically erasable

If an addressed EEPROM cell is not empty, an erase operation shall be

*Rationale:* Basic functionality

*Rationale:* Basic functionality

block.

faster.

*Use Case:* ECU Production and fast EOL programming

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**function**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**function**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01928)

⌋( RS\_BRF\_01928)

⌋( RS\_BRF\_01928)

⌈

⌈

12 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

13 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

**6.1.1.2.7 [SRS\_Eep\_12156] The EEPROM driver shall provide a synchronous selection** 

**6.1.1.2.4 [SRS\_Eep\_12091] The EEPROM driver shall provide an asynchronous** 

*Description:* The EEPROM driver shall provide an asynchronous compare function that

*Use Case:* Compare a complete block after a hot reset could speed up the recovery of

**6.1.1.2.5 [SRS\_Eep\_00090] The EEPROM driver shall provide a synchronous cancel** 

*Description:* The EEPROM driver shall provide a synchronous cancel function that stops

**6.1.1.2.6 [SRS\_Eep\_00091] The EEPROM driver shall provide a synchronous function** 

*Description:* The EEPROM driver shall provide a synchronous function which returns the

 During job processing the RW state is BUSY. After canceling a job the RW state is READY.

compares a section in memory with a section in EEPROM with the passed

This function can also be used for verifying complete data blocks after

the currently processed job. The states and data of the affected EEPROM

The EEPROM driver and controller itself shall be ready for valid jobs.

After Reset and before a successful initialization the RW state is

After an detected error the RW state is the associated ERROR\_xxx

After a successful initialization the RW state is READY.

EEPROM driver shall provide byte-wise data compare access.

**compare function**

*Rationale:* Basic functionality

length.

the system.

writing to EEPROM.

cells are undefined!

**which returns the job processing status**

*Rationale:* Check if EEPROM driver is busy

job processing status.

UNINIT.

status.

*Use Case:* Only example (will be specified within API definition):

*Rationale:* Urgent write commands can be performed without any delay *Use Case:* Writing crash relevant data in case of detected vehicle crash.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**function**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**function**

⌋( RS\_BRF\_01928)

⌋( RS\_BRF\_01928)

⌋(RS\_BRF\_01928)

⌈

⌈

⌈

14 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

*Description:* The EEPROM driver shall handle only one job (read or write or erase or

**6.1.1.2.10[SRS\_Eep\_00095] The EEPROM driver shall handle only one job at the same** 

*Description:* The EEPROM driver shall provide a synchronous function which allows to

*Rationale:* Fast read operation during ECU start-up, fast write operation during ECU

**6.1.1.2.8 [SRS\_Eep\_00092] The EEPROM driver shall only write data if at least one** 

*Description:* The EEPROM driver shall only write data if at least one data value of the

*Rationale:* An erase and write cycle is only done if necessary. Thereby the lifetime of EEPROM is elongated.

contained in this EEPROM cell.

This feature shall be statically configurable (on/off).

*Use Case:* The value '0x45' shall be written to an EEPROM cell. This value is already

**6.1.1.2.9 [SRS\_Eep\_00094] The EEPROM driver shall handle the EEPROM memory** 

*Description:* The EEPROM driver shall handle the EEPROM memory segmentation.

read-modify-write operations if necessary.

*Rationale:* Identical API behavior for different EEPROM types.

segmentation.

*Dependencies:* [SRS\_Eep\_12072] ,[SRS\_Eep\_12157],[SRS\_Eep\_12124]

For specification of these two modes see the links below.

**data value of the affected erasable block is different from the data value to** 

shut down, "cooperative" operation during normal ECU mode.

switch the operation mode between normal and fast EEPROM access.

affected erasable block in the EEPROM is different from the data value to be

The read, write, erase and compare functions of the EEPROM driver shall resolve the physical EEPROM block sizes and segment borders by using

The EEPROM driver knows the most efficient way to handle and resolve the

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**be written**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**segmentation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01928)

**time**

*Type:* Valid

⌋( RS\_BRF\_01928)

⌋(RS\_BRF\_01928)

Comment:

written.

compare) at the same time. Requested jobs during a running job shall be

The calling function is responsible for buffering and queueing of jobs, not the

This error detection shall be statically configurable (on/off).

same time and the results are dependent of the execution order.

processing. All job processing shall be done within this function.

If supported by hardware, this function can be called from an interrupt. Otherwise, this function should be handled by a dedicated module.

The job processing function usually contains a big state machine which processes the read/write/erase jobs and sets the driver status variable.

driver shall limit the block size that is read from EEPROM to the configured

Only read a few bytes during one call of the job processing function.

In normal EEPROM mode, the maximum block size of read data is 16. In fast EEPROM mode, the maximum block size of read data is 128.

*Rationale:* Different operations like read, write, erase, compare can't be handled at the

**6.1.1.2.11[SRS\_Eep\_12047] The EEPROM driver shall provide a function that has to be** 

*Description:* The EEPROM driver shall provide a function that has to be called for job

Further comments for better understanding:

*Rationale:* Allow flexible possibilities of job processing. Fulfill requirements of OS

**6.1.1.2.12[SRS\_Eep\_12157] In normal mode, one cycle of the job processing function** 

*Description:* In normal mode, one cycle of the job processing function of the EEPROM

*Rationale:* Cooperative, non-blocking scheduling of EEPROM driver in normal operation

**of the EEPROM driver shall limit the block size that is read from EEPROM to** 

*Use Case:* Example: The job processing function is called every 10ms.

rejected and handled as error.

Further explanation:

EEPROM driver.

independency.

**the configured default block size**

mode.

*Dependencies:* [SRS\_Eep\_00096] ,[SRS\_Eep\_12156]

default block size.

Simplified comment:

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* Example:

*Supporting Material:* --

⌋( RS\_BRF\_01928)

⌋( RS\_BRF\_01928)

**called for job processin**

⌋( RS\_BRF\_01928)

⌈

⌈

15 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

16 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

*Use Case:* Use the SPI EEPROM driver together with other SPI device drivers on the

**6.1.2.2.1 [SRS\_Eep\_12164] A driver for an external SPI EEPROM shall allow the static** 

*Description:* A driver for an external SPI EEPROM shall allow the static configuration of

Those parameters are specified by the SPI Handler specification.

**6.1.1.2.13[SRS\_Eep\_12072] In fast mode, one cycle of the job processing function of** 

*Description:* In fast mode, one cycle of the job processing function of the EEPROM driver

*Rationale:* Allow fast reading and checking of EEPROM during ECU start-up

**6.1.2.1.1 [SRS\_Eep\_12051] The same requirements shall apply for an external and** 

*Description:* For an external EEPROM driver the same requirements shall apply like for

*Rationale:* Make no functional differences between internal and external EEPROM.

Keep the functional scope the same. *Use Case:* The STAR12 has internal EEPROM. The NEC V850 needs external

an internal EEPROM driver.

**configuration of the required SPI parameters**

the required SPI parameters.

*Dependencies:* [SRS\_Eep\_00096] EEPROM driver static configuration.

**configured maximum block size**

maximum block size.

Simplified comment:

*Dependencies:* [SRS\_Eep\_00096] ,[SRS\_Eep\_12156]

*Type:* Valid

*Use Case:* Example:

<span id="page-15-0"></span>**6.1.2 External EEPROM Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.2.2 Configuration**

*Type:* Valid

⌋(RS\_BRF\_01808)

**internal EEPROM driver** 

used.

*Rationale:* Basic configuration of SPI access

same SPI bus.

*Supporting Material:* --

⌋( RS\_BRF\_01928)

**6.1.2.1 General**

⌈

⌈

⌈

**the EEPROM driver shall limit the block size that is read from EEPROM to the** 

shall limit the block size that is read from EEPROM to the configured

Read a big block of data during one call of the job processing function.

In normal EEPROM mode, the maximum block size of read data is 16. In fast EEPROM mode, the maximum block size of read data is 128.

EEPROM. On both microcontrollers the same NVRAM Manager shall be

17 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

**6.2.1.1 [SRS\_Eep\_12050] The job processing function of the EEPROM driver** 

*Description:* The job processing function of the EEPROM driver shall process only as

*Use Case:* The job processing function performs the writing of one byte and the reading

**shall process only as much data as the EEPROM hardware can handle** 

*Supporting Material:* AUTOSAR SWS SPI Handler

**6.1.2.3.1 [SRS\_Eep\_12124] The EEPROM driver for an external SPI EEPROM device shall access the SPI depending on the current EEPROM mode**

*Description:* The EEPROM driver for an external SPI EEPROM device shall access the SPI depending on the current EEPROM mode:

*Rationale:* Fast read operation during ECU start-up, non-blocking SPI usage during

normal operation. *Use Case:* External SPI EEPROM, SPI baud rate 500kbaud.

bus for approx. 560µs.

request with higher priority.

normal EEPROM mode: SPI channel with single byte/word mode

During ECU start-up the EEPROM is operated in burst mode in order to reduce start-up time. An EEPROM access (32bytes+header) blocks the SPI

During normal operation, the EEPROM is operated in normal mode so that the SPI bus access of the EEPROM driver does not block a communication

much data as the EEPROM hardware can handle in one step (particularly write operation) or as much as a defined user limit (particularly read

fast EEPROM mode: SPI channel with burst mode

⌋(RS\_BRF\_01080,RS\_BRF\_01136)

**6.1.2.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-16-0"></span>**6.2 Non-Functional Requirements**

operation).

*Rationale:* Minimize processor load, reduce blocking times.

*Dependencies:* [SRS\_Eep\_12157] Job processing – normal mode

of max. 8 bytes during one call.

<span id="page-16-1"></span>**6.2.1 Internal EEPROM Driver**

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01928)

⌋( RS\_BRF\_01080)

⌈

⌈

18 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-17-0"></span>**6.2.2 External EEPROM Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01008,RS\_BRF\_01000)

⌋( RS\_BRF\_01808)

⌈

⌈

**6.2.2.1 [SRS\_Eep\_12052] The external EEPROM driver shall have a semantically identical API as an internal EEPROM driver**

internal EEPROM driver.

similar.

used.

*Description:* The external EEPROM driver shall have a semantically identical API as an

*Rationale:* Ease Memory Abstraction. Keep handling of internal and external EEPROM

**6.2.2.2 [SRS\_Eep\_12053] The source code of the external EEPROM driver shall** 

*Description:* The source code of the external EEPROM driver shall be independent from

*Use Case:* The same external EEPROM driver for an SPI EEPROM device can be used

**be independent from the underlying microcontroller**

the underlying microcontroller.

*Rationale:* Reuse of external EEPROM driver across multiple microcontrollers

standardized SPI Handler interface.

EEPROM. On both microcontrollers the same NVRAM Manager shall be

on a NEC V850 and on a MPC563 without any modification using the

*Use Case:* The STAR12 has internal EEPROM. The NEC V850 needs external

19 of 19 Document ID 192: AUTOSAR\_SRS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-18-0"></span>**7 References**

<span id="page-18-1"></span>**7.1 Deliverables of AUTOSAR**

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