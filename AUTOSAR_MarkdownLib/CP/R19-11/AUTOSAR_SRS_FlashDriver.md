1 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

**Document Change History**

Document Title Requirements on Flash Driver

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

tracing

features

Formal rework for requirements

to TPS\_STDT\_00078

Legal disclaimer revised

Legal disclaimer revised

Requirements reworked according

Requirements linked to BSW&RTE

Changed Document Status from

Removed references to HIS

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 194

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

for Release 2.0

changed

SPAL V1.0.0

Small layout adaptations made

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 15 independent documents

Requirement SRS\_Fls\_13301,

and SRS\_Fls\_13304 added Requirement SRS\_Fls\_12132

Initial release as a part of the SRS

SRS\_Fls\_13302, SRS\_Fls\_13303

extended

2 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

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

3 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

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

5 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

**Constraints**

medium priority.

This document specifies requirements on the module Flash Driver.

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

<span id="page-5-0"></span>**2 How to read document**

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [5].

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

any behavior described with this label.

7 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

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

8 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Description:*

MCAL Microconroller Abstraction Layer

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package STD Standard REQ Requirement

UNINIT Uninitialized (= not initialized)

expected to be known.

MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

*Acronym / Abbreviation*

CS Chip select

EOL End Of Line

DIO Digital Input Output ECU Electric Control Unit

ICU Interrupt Capture Unit

MCU Microcontroller Unit

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is

9 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

The internal Flash driver provides services for initialization and reading, writing, erasing the internal Flash memory. The Flash driver provides a built-in loader capability that allows loading the flash access code to RAM and execute the

In application mode of the ECU, the flash driver is only to be used by the Flash EEPROM emulation module for writing data. It is not intended to write program code to flash memory in application mode. This shall be done in boot mode which is out of

The external Flash driver provides services for initialization and reading, writing, erasing an external Flash memory. It has the same functional scope as an internal

<span id="page-8-0"></span>**4 Functional Overwiew**

<span id="page-8-1"></span>**4.1 Internal Flash Driver**

<span id="page-8-2"></span>**4.2 External Flash Driver**

scope of AUTOSAR.

flash driver.

write/erase operations from there if this is required.

SRS\_Fls\_12158, SRS\_Fls\_12160

SRS\_Fls\_12149

SRS\_Fls\_12148

SRS\_Fls\_12182

SRS\_Fls\_13304

SRS\_Fls\_12141, SRS\_Fls\_12159

SRS\_Fls\_12149

SRS\_Fls\_13302

SRS\_Fls\_12158, SRS\_Fls\_12160

10 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

BS\_BRF\_00129 - SRS\_Fls\_12141,

BS\_BRF\_01008 - SRS\_Fls\_12147,

BS\_BRF\_01080 - SRS\_Fls\_12147,

BS\_BRF\_01136 - SRS\_Fls\_12132,

BS\_BRF\_01144 - SRS\_Fls\_13303,

BS\_BRF\_02232 - SRS\_Fls\_12107,

BS\_BRF\_1800 - SRS\_Fls\_12147,

which allow to trade interrupt response time against

RS\_BRF\_01144 AUTOSAR shall support configuration parameters

RS\_BRF\_02232 AUTOSAR shall support development with run-time

runtime

assertion checks

11 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

*Use Case:* 1: The NVRAM manager wants to perform an flash blank check. For that he needs the value of an erased flash cell.

<span id="page-10-0"></span>**6 Requirement Specification**

**6.1.1.1.1 [SRS\_Fls\_12132] Flash driver shall be statically configurable**

1. Flash memory base address

function for write and erase

2. Flash memory size

7. Flash write protection

*Description:* The following constants of the Flash driver shall be statically configurable:

*Use Case:* 1+2: can also be used for restricting the accessible flash memory area (protect program code from being overwritten)

and/or deadline checks are necessary

**6.1.1.1.2 [SRS\_Fls\_12133] Flash memory properties shall be published**

1. value of erased flash cell

3. flash memory size in bytes 4. flash memory base address

protectable units)

to segmentation borders.

properties:

*Rationale:* For configuration of higher layers

*Description:* The flash driver description shall publish the following flash memory

2. size of one flash cell (e.g. 8bit, 16bit, …)

3. Maximum block sizes for read (compare), write and erase operations processed within the job processing function in normal mode 4. Maximum block sizes for read (compare), write and erase operations

5. Job processing triggered by interrupt or cyclic job processing (polling)

5: Needed if the flash memory hardware does not provide this timing

5. physical memory segmentation (minimum writable / readable / erasable /

5: During NVRAM layout configuration data blocks shall not be misaligned

6. Call cycle of cyclic job processing function for writeand erase, protect (in

processed within the job processing function in fast mode

case the flash hardware does not provide this timing)

4: Some microcontrollers provide flash memory interrupts

<span id="page-10-1"></span>**6.1 Functional requirements**

<span id="page-10-2"></span>**6.1.1 Internal Flash Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(BS\_BRF\_01136)

⌈

⌋()

*Rationale:* Basic configuration

**6.1.1.1 Configuration**

⌈

12 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

**6.1.1.2.1 [SRS\_Fls\_12134] The flash driver shall provide an asynchronous read** 

*Description:* The flash driver shall provide an asynchronous read function that reads a

*Use Case:* Flash EEPROM Emulation; access of flash that is not memory mapped

**6.1.1.2.2 [SRS\_Fls\_12135] The flash driver shall provide an asynchronous write** 

*Description:* The flash driver shall provide an asynchronous write function that writes a

rejected by the flash driver with an error code.

**6.1.1.2.3 [SRS\_Fls\_12136] The flash driver shall provide an asynchronous erase** 

*Description:* The flash driver shall provide an asynchronous erase function that erases

rejected by the flash driver with an error code.

block erase commands if supported by flash hardware.

with the passed length.

from the internal flash memory.

to the internal flash memory.

data block starting from the requested flash address with the passed length

data block starting from the requested flash address with the passed length

The flash address and the length shall be aligned to the physical memory segmentation of the flash memory. Unaligned write requests shall be

one or multiple flash segments starting from the requested flash address

The flash address and the length shall be aligned to the physical memory segmentation of the flash memory. Unaligned erase requests shall be

The flash driver shall choose the optimal erase strategy internally. E.g. use

**6.1.1.2 Normal Operation**

**function** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**function** 

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**function** 

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Rationale:* Basic functionality

*Rationale:* Basic functionality

*Rationale:* Basic functionality

⌈

⌋()

⌈

⌋()

⌈

13 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

**6.1.1.2.4 [SRS\_Fls\_13301] The flash driver shall provide an asynchronous compare** 

*Description:* The flash driver shall provide an asynchronous compare function that

**6.1.1.2.5 [SRS\_Fls\_12137] The flash driver shall provide a synchronous cancel** 

*Description:* The flash driver shall provide a synchronous cancel function that stops the

*Rationale:* Needed for EEPROM emulation only (urgent write commands can be

**6.1.1.2.6 [SRS\_Fls\_12138] The flash driver shall provide a synchronous status** 

*Description:* The flash driver shall provide a synchronous function which returns the job

*Use Case:* Writing crash relevant data in case of detected vehicle crash without any

performed without any delay).

The flash driver and controller itself is ready for new jobs.

but the writing/erasing of further data blocks is aborted.

*Rationale:* The flash driver shall provide the same functionality as the EEPROM driver

*Use Case:* Internal mechanisms in the Flash EEPROM Emulation can use this function

to allow for transparency towards the NVRAM manager.

passed length.

undefined!

Note:

delay.

processing status.

UNINIT.

*Use Case:* Only example (will be specified within API definition):

*Rationale:* Check if flash driver is busy

compares a section in memory with a section in flash memory with the

to determine, whether erasing / writing a sector / page is needed or not.

currently processed job. The states and data of the affected flash cells are

In most cases, ongoing hardware write/erase processes cannot be stopped,

After Reset and before a successful initialization the driver state is

 After a successful initialization the driver state is IDLE. During job processing the driver state is BUSY. After canceling a job the driver state is IDLE.

⌋()

⌈

⌋()

⌈

⌋()

⌈

**function** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**function** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**function** 

*Type:* Valid

*Dependencies:* --

14 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

This feature shall be statically configurable (on/off).

**6.1.1.2.7 [SRS\_Fls\_13302] The flash driver shall provide a synchronous selection** 

*Description:* The flash driver shall provide a synchronous function that allows to switch

*Rationale:* The flash driver shall provide the same functionality as the EEPROM driver

**6.1.1.2.8 [SRS\_Fls\_12159] The write and erase functions of the Flash driver shall** 

*Description:* The write and erase functions of the Flash driver shall check the passed

*Rationale:* Avoid write attempts to not allowed flash areas (e.g. program code).

*Dependencies:* [SRS\_Fls\_12132] Flash driver static configuration, items 1 + 2

**6.1.1.2.9 [SRS\_Fls\_12158] Before writing, the flash driver shall verify if the** 

*Description:* Before writing data to flash memory, the flash driver shall verify if the addressed memory area has been erased.

aborted with an error notification.

*Rationale:* Avoid write attempts to not erased flash memory.

*Dependencies:* [SRS\_Fls\_12132] ,[SRS\_Fls\_13304] ,[SRS\_Fls\_13303]

the operation mode between normal and fast flash memory access.

address parameters for being within the valid configured address borders.

Write/erase accesses beyond the allowed borders shall be rejected with an

If the memory is not erased, the processing of the write function shall be

For specification of these two modes see the links below.

to allow for transparency towards the NVRAM manager.

Supporting Material: --

**function** 

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02232,BS\_BRF\_00129)

⌋(BS\_BRF\_02232)

⌋(RS\_BRF\_01144)

Comment:

**check the passed address parameters** 

error code.

**addressed memory area has been erased**

⌋()

⌈

⌈

⌈

15 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

**6.1.1.2.13 [SRS\_Fls\_12144] The flash driver shall provide a function that has to** 

**6.1.1.2.10 [SRS\_Fls\_12141] The flash driver shall verify written data** 

*Description:* The flash driver shall verify written data by reading back from flash and

Differences shall be notified as error.

comparing with the source data after each write access.

This feature shall be statically configurable (on/off).

**6.1.1.2.11 [SRS\_Fls\_12160] After execution of an erase job, the flash driver shall** 

**6.1.1.2.12 [SRS\_Fls\_12143] The flash driver shall handle only one job at one time**

*Description:* The flash driver shall handle only one job (write or erase) at one time. Job

*Rationale:* Different operations like write and erase can't be handled at the same time and the results are dependent of the execution order. *Use Case:* During development, the error detection is enabled. For production code, the error detection is disabled for efficiency reasons.

Further explanation:

flash driver.

**be called for job processing**

requests during a running job shall be rejected and handled as error.

The calling function is responsible for buffering and queueing of jobs, not the

This error detection shall be statically configurable (on/off).

**verify that the addressed block has been erased completely**

*Description:* After execution of an erase job, the flash driver shall verify that the addressed block has been erased completely. This feature shall be statically configurable (on/off).

The checking shall be done within the processing of the write function.

⌈

⌈

⌈

⌋()

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale:* Detecting data corruption.

⌋(BS\_BRF\_02232,BS\_BRF\_00129)

⌋( RS\_BRF\_02232,BS\_BRF\_00129)

16 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* Example:

*Supporting Material:* --

*Type:* Valid

*Use Case:* Example:

*Supporting Material:* --

⌋(BS\_BRF\_01144)

⌋(BS\_BRF\_01144)

⌋()

⌈

⌈

*Description:* The flash driver shall provide a function that has to be called for job

Further comments for better understanding:

**6.1.1.2.14 [SRS\_Fls\_13303] In normal mode, one cycle of the job processing** 

*Description:* In normal mode, one cycle of the job processing function of the flash driver

*Rationale:* The flash driver shall provide the same functionality as the EEPROM driver

**6.1.1.2.15 [SRS\_Fls\_13304] In fast mode, one cycle of the job processing function of the flash driver shall limit the block size to the maximum block size**

*Description:* In fast mode, one cycle of the job processing function of the flash driver shall

*Rationale:* The flash driver shall provide the same functionality as the EEPROM driver

to allow for transparency towards the NVRAM manager.

In normal mode, the maximum block size of read data is 16. In fast mode, the maximum block size of read data is 128.

to allow for transparency towards the NVRAM manager.

In normal mode, the maximum block size of read data is 16. In fast mode, the maximum block size of read data is 128.

**function of the flash driver shall limit the block size to the default block size**

*Use Case:* Example: The job processing function is called every 10ms.

*Rationale:* Allow flexible possibilities of job processing.

default block size.

*Dependencies:* [SRS\_Fls\_12132] ,[SRS\_Fls\_13302]

Simplified comment:

maximum block size.

Simplified comment:

*Dependencies:* [SRS\_Fls\_12132] ,[SRS\_Fls\_13302]

processing. All job processing shall be done within this function.

Otherwise, this function can be called with a fixed cycle time.

If supported by hardware, this function can be called from an interrupt.

The job processing function usually contains a big state machine which processes the write and erase jobs and sets the driver status variable.

shall limit the block size that is read from flash memory to the configured

Only read a few bytes during one call of the job processing function.

limit the block size that is read from flash memory to the configured

Read a big block of data during one call of the job processing function.

17 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

**6.1.1.2.16 [SRS\_Fls\_12193] The flash driver shall load the code that accesses the flash hardware to RAM whenever an erase or write job is started**

*Description:* The flash driver shall load the code that accesses the flash hardware

*Rationale:* During an erase / write operation on a flash bank, read access to this bank

*Supporting Material:* This is only necessary if the erase / write routines are located in the same bank that shall be erased or reprogrammed.

**6.1.1.2.17 [SRS\_Fls\_12194] The flash driver shall execute the code that accesses** 

*Description:* The flash driver shall execute the code that accesses the flash hardware

*Rationale:* During an erase / write operation on a flash bank, read access to this bank

*Use Case:* The flash bank containing the flash driver code is also the bank currently addressed for an erase / write operation. *Dependencies:* [SRS\_Fls\_12193] Load flash access code to RAM on job start

**6.1.1.2.18 [SRS\_Fls\_13300] The flash driver shall remove the code that accesses the flash hardware from RAM after the current job has been finished or** 

*Description:* The flash driver shall remove the code that accesses the flash hardware

has been finished or canceled.

remove the code from RAM.

addressed for an erase / write operation.

*Use Case:* The flash bank containing the flash access routines is also the bank currently

(internal erase / write routines) to RAM whenever an erase or write job is

This feature shall be statically configurable on/off (pre-compile

(and therefore execution of code located in this bank) is not possible.

(internal erase / write routines) from RAM. This requirement is only applicable if the flash access code has been loaded to RAM.

(and therefore execution of code located in this bank) is not possible.

The flash driver has to ensure, that this code execution is not interrupted. Therefore the runtime of this routine shall be kept as short as possible.

(internal erase / write routines) from RAM after the current erase or write job

Removing the flash access code from RAM is only necessary if the flash driver has loaded that code to RAM during start of an erase / write job. If the FAC has been loaded to RAM during initialization the flash driver shall not

⌈

⌋()

⌈

⌋()

⌈

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Supporting Material:* --

**canceled**

*Type:* Valid

started.

**the flash hardware from RAM**

configuration).

This feature shall be statically configurable on/off (pre-compile

operations (flash erase / write) outside of the flash driver's operation.

beginning of an erase job and unloaded after the erase job has finished to

only external flash memory. On both types of microcontrollers the same

*Rationale:* The flash access code shall be removed from RAM to avoid possibly harmful

prevent further (unwanted) erasure of flash memory.

*Use Case:* The flash access code for erasing the flash memory is loaded at the

**6.1.2.1.1 [SRS\_Fls\_12147] The same requirements shall apply for an external** 

*Description:* For an external flash driver the same requirements shall apply like for an

Keep the functional scope the same.

NVRAM Manager shall be used.

**6.1.2.2.1 [SRS\_Fls\_12182] The external flash driver shall allow the static configuration of the hardware flash ID and the suspend time**

*Description:* In addition to the basic configuration parameters the external flash driver

1. Expected hardware flash ID

shall allow the static configuration of the following parameters:

2: [SRS\_Fls\_12184] Limit read access blocking times

2. Maximum read access blocking time ("suspend time")

*Rationale:* Make no functional differences between internal and external flash memory.

*Use Case:* The STAR12 has internal flash memory. Other microcontrollers are using

internal flash driver.

*Dependencies:* [SRS\_Fls\_12193] Load flash access code to RAM on job start

configuration).

*Supporting Material:* --

**6.1.2.1 General**

<span id="page-17-0"></span>**6.1.2 External Flash Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.2.2 Configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.2.3 Fault operation**

⌋(BS\_BRF\_01136)

*Rationale:* Basic configuration

*Use Case:* 1: [SRS\_Fls\_12107] Check Flash type

**and internal flash driver**

⌋(BS\_BRF\_01080,BS\_BRF\_01008,BS\_BRF\_1800)

⌋()

⌈

⌈

18 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

19 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

**6.2.2.2 [SRS\_Fls\_12148] The external flash driver shall have a semantically** 

**6.1.2.3.1 [SRS\_Fls\_12107] The external flash driver shall check if the configured** 

*Description:* The external flash driver shall check within it's initialization function if the

**6.2.1.1 [SRS\_Fls\_12145] The job processing function of the flash driver shall process only as much data as the flash hardware can handle** 

*Description:* The job processing function of the flash driver shall process only as much

*Use Case:* E.g. the job processing function performs the writing of one byte and the reading of max. 8 bytes during one call.

**6.2.2.1 [SRS\_Fls\_12184] The flash driver shall limit the read access blocking** 

*Description:* The flash driver shall limit the read access blocking times to the configured time (Maximum read access blocking time). *Rationale:* Avoid blocking the scheduling and the interrupts of the whole system.

data as the flash hardware can handle in one step (particularly write operation) or as much as a defined user limit (particularly read operation).

mismatch shall be reported to the Error Manager.

configured flash type matches with the hardware flash ID. A detected

This check is only to be provided if the flash hardware provides a flash ID.

**flash type matches with the hardware flash ID**

*Rationale:* Avoid use of wrong configuration for programming

RS\_LLD\_CONFIG/ 7.11

*Rationale:* Minimize processor load, reduce blocking times.

*Use Case:* Bosch EDC16: blocking time shall be maximum 40µs.

<span id="page-18-0"></span>**6.2 Non-Functional Requirements** 

*Dependencies:* [SRS\_Fls\_12182] External flash driver static configuration *Supporting Material:* Requirements Specification CAS LLD – Configuration Tool:

⌈

⌈

⌋()

⌈

⌋()

⌈

*Type:* Valid

*Use Case:* --

<span id="page-18-1"></span>**6.2.1 Internal Flash Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-18-2"></span>**6.2.2 External Flash Driver**

*Type:* Valid

*Supporting Material:* --

**times to the configured time** 

*Dependencies:* [SRS\_Fls\_12194] ,[SRS\_Fls\_12182]

**identical API as an internal flash driver**

⌋(BS\_BRF\_02232)

20 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(BS\_BRF\_01008,BS\_BRF\_1800)

⌋(BS\_BRF\_01080)

⌈

*Description:* The external flash driver shall have a semantically identical API as an

*Rationale:* Ease Memory Abstraction. Keep handling of internal and external flash

Flash/EEPROM emulation) shall be used.

**6.2.2.3 [SRS\_Fls\_12149] The source code of the external flash driver shall be** 

*Description:* The source code of the external flash driver shall be independent from the

*Use Case:* The same external flash driver for a flash device can be used on a NEC V850 and on a MPC563 without any modification.

Another ECU uses a controller with only external flash memory. On both microcontrollers the same upper layer (NVRAM Manager,

internal flash driver.

*Use Case:* One ECU uses the STAR12 with internal flash memory.

**independent from the underlying microcontroller**

underlying microcontroller.

*Rationale:* Reuse of external flash driver across multiple microcontrollers

memory similar.

*Dependencies:* Requirements on internal flash driver.

21 of 21 Document ID 194: AUTOSAR\_SRS\_FlashDriver - AUTOSAR confidential -

<span id="page-20-0"></span>**7 References**

<span id="page-20-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[5]** Software Standardization Template

**[4]** General Requirements on SPAL

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[3]** General Requirements on Basic Software Modules

**[1]** List of Basic Software Modules

**[2]** Layered Software Architecture