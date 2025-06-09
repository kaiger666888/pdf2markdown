**Document Title** Requirements on Flash Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

Final to Published

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

• Changed Document Status from

• Removed references to HIS

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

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

1 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

**Document Identification No** 194

• Editorial changes

TPS\_STDT\_00078

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

• Release as a separate document. The SRS SPAL V1.0.0 has been

• Initial release as a part of the SRS

splint into 15 independent documents for Release 2.0 • Requirement SRS\_Fls\_13301,

SRS\_Fls\_13302 and SRS\_Fls\_13304 added • Requirement SRS\_Fls\_12132

tracing

features

Administration • Legal disclaimer revised

Administration • Legal disclaimer revised

Administration • Legal disclaimer revised

changed

SPAL V1.0.0

extended

• Formal rework for requirements

• Requirements reworked according to

• Requirements linked to BSW & RTE

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

2 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1 Internal Flash Driver](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.2 External Flash Driver](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Internal Flash Driver](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1.1 Configuration](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1.2 Normal Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [4.2.2 External Flash Driver](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.2.1 General](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.2.2 Configuration](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.2.3 Fault operation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19

[4.3 Non-Functional Requirements \(Qualities\)](#page-18-1) . . . . . . . . . . . . . . . . . 19 [4.4 Non-Functional Requirements](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [4.4.1 Internal Flash Driver](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . 19 [4.4.2 External Flash Driver](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20

[5 Requirements Tracing](#page-20-0) 21

[6 References](#page-21-0) 22

4 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Conventions to be used](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.3 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

This document specifies requirements on the module Flash Driver.

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

<span id="page-5-0"></span>**2 How to read this document**

ID rather than chapter or page numbers!

<span id="page-5-1"></span>**2.1 Document Conventions**

<span id="page-5-2"></span>**2.2 Conventions to be used**

document are to be interpreted as follows.

([\[1\]](#page-21-1)).

Traceability ([\[1\]](#page-21-1)).

force of these words.

the specification.

different course.

this label.

Each requirement has its unique identifier starting with prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this unique

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

6 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

another vendor may omit the same item.

<span id="page-6-0"></span>**2.3 Requirements structure**

**Functional Requirements**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements**

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialisation

the following headlines (where applicable):

provides.)

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-21-2).

**Acronym: Description:** CS Chip select

DIO Digital Input Output ECU Electric Control Unit EOL End Of Line

ICU Interrupt Capture Unit

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

**Abbreviation: Description:** STD Standard REQ Requirement

to be known.

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package

UNINIT Uninitialized (= not initialized)

MCAL Microconroller Abstraction Layer

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

The glossary below includes acronyms and abbreviations relevant to Flash Driver that

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

**Table 3.1: Acronyms used in the scope of this Document**

**Table 3.2: Abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

8 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

Often used in the term 'EOL Programming' or 'EOL Configuration'

<span id="page-8-0"></span>**4 Requirements Specification**

<span id="page-8-1"></span>**4.1 Functional Overview**

<span id="page-8-2"></span>**4.1.1 Internal Flash Driver**

from there if this is required.

<span id="page-8-3"></span>**4.1.2 External Flash Driver**

scope of AUTOSAR.

driver.

This chapter describes all requirements driving the work to define the Flash Driver.

The internal Flash driver provides services for initialization and reading, writing, erasing the internal Flash memory. The Flash driver provides a built-in loader capability that allows loading the flash access code to RAM and execute the write/erase operations

In application mode of the ECU, the flash driver is only to be used by the Flash EEP-ROM emulation module for writing data. It is not intended to write program code to flash memory in application mode. This shall be done in boot mode which is out of

The external Flash driver provides services for initialization and reading, writing, erasing an external Flash memory. It has the same functional scope as an internal flash

9 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

<span id="page-9-0"></span>**4.2 Functional Requirements**

<span id="page-9-3"></span>**[SRS\_Fls\_12132] Flash driver shall be statically configurable** d

1. Flash memory base address

function for write and erase

7. Flash write protection

deadline checks are necessary

program code from being overwritten)

**[SRS\_Fls\_12133] Flash memory properties shall be published** d

1. value of erased flash cell

3. flash memory size in bytes 4. flash memory base address

protectable units)

*Rationale:* For configuration of higher layers

2. size of one flash cell (e.g. 8bit, 16bit, ...)

5

10 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

2. Flash memory size

The following constants of the Flash driver shall be statically configurable:

3. Maximum block sizes for read (compare), write and erase operations processed within the job processing function in normal mode

4. Maximum block sizes for read (compare), write and erase operations

5. Job processing triggered by interrupt or cyclic job processing (polling)

1+2: can also be used for restricting the accessible flash memory area (protect

5: Needed if the flash memory hardware does not provide this timing and/or

The flash driver description shall publish the following flash memory properties:

5. physical memory segmentation (minimum writable / readable / erasable /

6. Call cycle of cyclic job processing function for writeand erase, protect (in

processed within the job processing function in fast mode

case the flash hardware does not provide this timing)

4: Some microcontrollers provide flash memory interrupts

<span id="page-9-1"></span>**4.2.1 Internal Flash Driver**

*Rationale:* Basic configuration

–

<span id="page-9-2"></span>**4.2.1.1 Configuration**

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(BS\\_BRF\\_01136\)](#page-20-1)*

4

**[SRS\_Fls\_12134] The flash driver shall provide an asynchronous read function** d

**[SRS\_Fls\_12135] The flash driver shall provide an asynchronous write function**

11 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

*Use Case:* Flash EEPROM Emulation; access of flash that is not memory mapped

needs the value of an erased flash cell.

segmentation borders.

internal flash memory.

internal flash memory.

by the flash driver with an error code.

1: The NVRAM manager wants to perform an flash blank check. For that he

5: During NVRAM layout configuration data blocks shall not be misaligned to

The flash driver shall provide an asynchronous read function that reads a data block starting from the requested flash address with the passed length from the

The flash driver shall provide an asynchronous write function that writes a data block starting from the requested flash address with the passed length to the

The flash address and the length shall be aligned to the physical memory segmentation of the flash memory. Unaligned write requests shall be rejected

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

*Use Case:* – *Dependencies:* –

c*()*

d

*Dependencies:* –

c*()*

*Dependencies:* –

–

<span id="page-10-0"></span>**4.2.1.2 Normal Operation**

*Rationale:* Basic functionality

–

*Rationale:* Basic functionality

–

**[SRS\_Fls\_12136] The flash driver shall provide an asynchronous erase function**

block erase commands if supported by flash hardware.

**[SRS\_Fls\_13301] The flash driver shall provide an asynchronous compare func-**

*Description:* The flash driver shall provide an asynchronous compare function that compares

*Rationale:* The flash driver shall provide the same functionality as the EEPROM driver to allow for transparency towards the NVRAM manager.

*Use Case:* Internal mechanisms in the Flash EEPROM Emulation can use this function to

**[SRS\_Fls\_12137] The flash driver shall provide a synchronous cancel function** d

The flash driver and controller itself is ready for new jobs.

*Use Case:* Writing crash relevant data in case of detected vehicle crash without any delay. 5

12 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

the writing/erasing of further data blocks is aborted.

*Rationale:* Needed for EEPROM emulation only (urgent write commands can be

performed without any delay).

a section in memory with a section in flash memory with the passed length.

determine, whether erasing / writing a sector / page is needed or not.

The flash driver shall provide a synchronous cancel function that stops the currently processed job. The states and data of the affected flash cells are

In most cases, ongoing hardware write/erase processes cannot be stopped, but

The flash driver shall provide an asynchronous erase function that erases one or multiple flash segments starting from the requested flash address with the

The flash address and the length shall be aligned to the physical memory segmentation of the flash memory. Unaligned erase requests shall be rejected

The flash driver shall choose the optimal erase strategy internally. E.g. use

d

*Description:*

*Supporting Material:*

c*()*

**tion** d

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

c*()*

passed length.

*Rationale:* Basic functionality

–

–

undefined!

Note:

by the flash driver with an error code.

4

**[SRS\_Fls\_12138] The flash driver shall provide a synchronous status function** d

*Description:* The flash driver shall provide a synchronous function which returns the job

Only example (will be specified within API definition):

• After Reset and before a successful initialization the driver state is

The flash driver shall provide a synchronous function that allows to switch the

• After a successful initialization the driver state is IDLE.

• During job processing the driver state is BUSY. • After canceling a job the driver state is IDLE.

<span id="page-12-0"></span>**[SRS\_Fls\_13302] The flash driver shall provide a synchronous selection function**

operation mode between normal and fast flash memory access.

For specification of these two modes see the links below. *Rationale:* The flash driver shall provide the same functionality as the EEPROM driver to allow for transparency towards the NVRAM manager.

13 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

*Dependencies:* [\[SRS\\_Fls\\_12132\]](#page-9-3), [\[SRS\\_Fls\\_13304\]](#page-15-0), [\[SRS\\_Fls\\_13303\]](#page-15-1)

*Dependencies:* –

–

processing status.

UNINIT.

*Rationale:* Check if flash driver is busy

–

Comment:

–

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

c*[\(RS\\_BRF\\_01144\)](#page-20-2)*

c*()*

d

*Dependencies:* –

c*()*

<span id="page-13-2"></span>**[SRS\_Fls\_12159] The write and erase functions of the Flash driver shall check**

<span id="page-13-1"></span>**[SRS\_Fls\_12158] Before writing, the flash driver shall verify if the addressed**

This feature shall be statically configurable (on/off).

Before writing data to flash memory, the flash driver shall verify if the addressed

If the memory is not erased, the processing of the write function shall be

The flash driver shall verify written data by reading back from flash and

The checking shall be done within the processing of the write function.

comparing with the source data after each write access.

This feature shall be statically configurable (on/off).

14 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

*Rationale:* Avoid write attempts to not allowed flash areas (e.g. program code).

memory area has been erased.

aborted with an error notification.

*Rationale:* Avoid write attempts to not erased flash memory.

<span id="page-13-0"></span>**[SRS\_Fls\_12141] The flash driver shall verify written data** d

Differences shall be notified as error.

The write and erase functions of the Flash driver shall check the passed address parameters for being within the valid configured address borders. Write/erase accesses beyond the allowed borders shall be rejected with an

**the passed address parameters** d

*Dependencies:* [\[SRS\\_Fls\\_12132\]](#page-9-3)

**memory area has been erased** d

–

c*[\(RS\\_BRF\\_02232,](#page-20-4) [BS\\_BRF\\_00129\)](#page-20-5)*

*Rationale:* Detecting data corruption.

–

c*[\(BS\\_BRF\\_02232,](#page-20-3) [BS\\_BRF\\_00129\)](#page-20-5)*

–

error code.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Use Case:* –

c*[\(BS\\_BRF\\_02232\)](#page-20-3)*

<span id="page-14-0"></span>**[SRS\_Fls\_12160] After execution of an erase job, the flash driver shall verify that**

This feature shall be statically configurable (on/off).

**[SRS\_Fls\_12143] The flash driver shall handle only one job at one time** d

This error detection shall be statically configurable (on/off).

*Rationale:* Different operations like write and erase can't be handled at the same time and

*Use Case:* During development, the error detection is enabled. For production code, the error detection is disabled for efficiency reasons.

**[SRS\_Fls\_12144] The flash driver shall provide a function that has to be called**

Otherwise, this function can be called with a fixed cycle time.

5

15 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

All job processing shall be done within this function.

Further comments for better understanding:

*Use Case:* Example: The job processing function is called every 10ms.

*Rationale:* Allow flexible possibilities of job processing.

the results are dependent of the execution order.

After execution of an erase job, the flash driver shall verify that the addressed

The flash driver shall handle only one job (write or erase) at one time. Job requests during a running job shall be rejected and handled as error.

The calling function is responsible for buffering and queueing of jobs, not the

The flash driver shall provide a function that has to be called for job processing.

If supported by hardware, this function can be called from an interrupt.

The job processing function usually contains a big state machine which processes the write and erase jobs and sets the driver status variable.

**the addressed block has been erased completely** d

Further explanation:

flash driver.

–

block has been erased completely.

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

**for job processing** d

*Dependencies:* –

*Supporting Material:*

*Description:*

c*()*

*Rationale:* – *Use Case:* – *Dependencies:* –

–

c*[\(RS\\_BRF\\_02232,](#page-20-4) [BS\\_BRF\\_00129\)](#page-20-5)*

4

<span id="page-15-1"></span>**[SRS\_Fls\_13303] In normal mode, one cycle of the job processing function of**

In normal mode, one cycle of the job processing function of the flash driver shall limit the block size that is read from flash memory to the configured default

Only read a few bytes during one call of the job processing function.

*Rationale:* The flash driver shall provide the same functionality as the EEPROM driver to allow for transparency towards the NVRAM manager.

> In normal mode, the maximum block size of read data is 16. In fast mode, the maximum block size of read data is 128.

<span id="page-15-0"></span>**[SRS\_Fls\_13304] In fast mode, one cycle of the job processing function of the**

*Rationale:* The flash driver shall provide the same functionality as the EEPROM driver to allow for transparency towards the NVRAM manager.

> In normal mode, the maximum block size of read data is 16. In fast mode, the maximum block size of read data is 128.

16 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

In fast mode, one cycle of the job processing function of the flash driver shall limit the block size that is read from flash memory to the configured maximum

Read a big block of data during one call of the job processing function.

**flash driver shall limit the block size to the maximum block size** d

**the flash driver shall limit the block size to the default block size** d

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(BS\\_BRF\\_01144\)](#page-20-6)*

c*[\(BS\\_BRF\\_01144\)](#page-20-6)*

c*()*

–

block size.

Example:

block size.

Example:

–

*Dependencies:* [\[SRS\\_Fls\\_12132\]](#page-9-3), [\[SRS\\_Fls\\_13302\]](#page-12-0)

Simplified comment:

–

*Dependencies:* [\[SRS\\_Fls\\_12132\]](#page-9-3), [\[SRS\\_Fls\\_13302\]](#page-12-0)

Simplified comment:

<span id="page-16-0"></span>**[SRS\_Fls\_12193] The flash driver shall load the code that accesses the flash**

*Rationale:* During an erase / write operation on a flash bank, read access to this bank (and therefore execution of code located in this bank) is not possible.

*Use Case:* The flash bank containing the flash access routines is also the bank currently

<span id="page-16-1"></span>**[SRS\_Fls\_12194] The flash driver shall execute the code that accesses the flash**

*Rationale:* During an erase / write operation on a flash bank, read access to this bank (and therefore execution of code located in this bank) is not possible.

**[SRS\_Fls\_13300] The flash driver shall remove the code that accesses the flash**

*Rationale:* The flash access code shall be removed from RAM to avoid possibly harmful

5

17 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

The flash driver shall remove the code that accesses the flash hardware (internal erase / write routines) from RAM after the current erase or write job

Removing the flash access code from RAM is only necessary if the flash driver has loaded that code to RAM during start of an erase / write job. If the FAC has been loaded to RAM during initialization the flash driver shall not remove the

This feature shall be statically configurable on/off (pre-compile configuration).

operations (flash erase / write) outside of the flash driver's operation.

**hardware from RAM after the current job has been finished or canceled** d

has been finished or canceled.

code from RAM.

*Use Case:* The flash bank containing the flash driver code is also the bank currently

addressed for an erase / write operation.

the flash access code has been loaded to RAM.

The flash driver shall load the code that accesses the flash hardware (internal erase / write routines) to RAM whenever an erase or write job is started.

This feature shall be statically configurable on/off (pre-compile configuration).

This is only necessary if the erase / write routines are located in the same bank

The flash driver shall execute the code that accesses the flash hardware (internal erase / write routines) from RAM. This requirement is only applicable if

The flash driver has to ensure, that this code execution is not interrupted. Therefore the runtime of this routine shall be kept as short as possible.

**hardware to RAM whenever an erase or write job is started** d

addressed for an erase / write operation.

that shall be erased or reprogrammed.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c*()*

c*()*

*Dependencies:* –

**hardware from RAM** d

*Dependencies:* [\[SRS\\_Fls\\_12193\]](#page-16-0)

–

4

<span id="page-17-4"></span>**[SRS\_Fls\_12147] The same requirements shall apply for an external and internal**

*Description:* For an external flash driver the same requirements shall apply like for an

Keep the functional scope the same.

*Rationale:* Make no functional differences between internal and external flash memory.

<span id="page-17-3"></span>**[SRS\_Fls\_12182] The external flash driver shall allow the static configuration of**

allow the static configuration of the following parameters:

2: [\[SRS\\_Fls\\_12184\]](#page-19-1) Limit read access blocking times

5

18 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

2. Maximum read access blocking time ("suspend time")

1. Expected hardware flash ID

1: [\[SRS\\_Fls\\_12107\]](#page-18-4) Check Flash type

The STAR12 has internal flash memory. Other microcontrollers are using only external flash memory. On both types of microcontrollers the same NVRAM

In addition to the basic configuration parameters the external flash driver shall

internal flash driver.

Manager shall be used.

c*[\(BS\\_BRF\\_01080,](#page-20-7) [BS\\_BRF\\_01008,](#page-20-8) [BS\\_BRF\\_1800\)](#page-20-9)*

**the hardware flash ID and the suspend time** d

(unwanted) erasure of flash memory.

The flash access code for erasing the flash memory is loaded at the beginning of an erase job and unloaded after the erase job has finished to prevent further

*Use Case:*

*Supporting Material:*

<span id="page-17-1"></span>**4.2.2.1 General**

**flash driver** d

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:* –

*Dependencies:* –

<span id="page-17-2"></span>**4.2.2.2 Configuration**

–

*Rationale:* Basic configuration

c*()*

*Dependencies:* [\[SRS\\_Fls\\_12193\]](#page-16-0)

<span id="page-17-0"></span>**4.2.2 External Flash Driver**

–

4

<span id="page-18-4"></span>**[SRS\_Fls\_12107] The external flash driver shall check if the configured flash type**

**[SRS\_Fls\_12145] The job processing function of the flash driver shall process**

much as a defined user limit (particularly read operation).

19 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

*Use Case:* E.g. the job processing function performs the writing of one byte and the

reading of max. 8 bytes during one call.

shall be reported to the Error Manager.

*Rationale:* Avoid use of wrong configuration for programming

<span id="page-18-1"></span>**4.3 Non-Functional Requirements (Qualities)**

**only as much data as the flash hardware can handle** d

*Rationale:* Minimize processor load, reduce blocking times.

The external flash driver shall check within it's initialization function if the configured flash type matches with the hardware flash ID. A detected mismatch

This check is only to be provided if the flash hardware provides a flash ID.

Requirements Specification CAS LLD - Configuration Tool: RS\_LLD\_CONFIG/

The job processing function of the flash driver shall process only as much data as the flash hardware can handle in one step (particularly write operation) or as

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

*Dependencies:* –

–

*Use Case:* –

c*[\(BS\\_BRF\\_02232\)](#page-20-3)*

c*[\(BS\\_BRF\\_01136\)](#page-20-1)*

<span id="page-18-0"></span>**4.2.2.3 Fault operation**

–

**matches with the hardware flash ID** d

*Dependencies:* [\[SRS\\_Fls\\_12182\]](#page-17-3)

<span id="page-18-3"></span>**4.4.1 Internal Flash Driver**

7.11

<span id="page-18-2"></span>**4.4 Non-Functional Requirements**

<span id="page-19-0"></span>**4.4.2 External Flash Driver**

**the configured time** d

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c*[\(BS\\_BRF\\_01080\)](#page-20-7)*

*Dependencies:* –

*Supporting Material:*

c*()*

<span id="page-19-1"></span>**[SRS\_Fls\_12184] The flash driver shall limit the read access blocking times to**

*Description:* The flash driver shall limit the read access blocking times to the configured time

<span id="page-19-3"></span>**[SRS\_Fls\_12148] The external flash driver shall have a semantically identical API**

*Description:* The external flash driver shall have a semantically identical API as an internal

One ECU uses the STAR12 with internal flash memory.

Another ECU uses a controller with only external flash memory.

<span id="page-19-2"></span>**[SRS\_Fls\_12149] The source code of the external flash driver shall be indepen-**

*Description:* The source code of the external flash driver shall be independent from the

*Use Case:* The same external flash driver for a flash device can be used on a NEC V850

20 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

*Rationale:* Reuse of external flash driver across multiple microcontrollers

and on a MPC563 without any modification.

On both microcontrollers the same upper layer (NVRAM Manager, Flash/

*Rationale:* Ease Memory Abstraction. Keep handling of internal and external flash

EEPROM emulation) shall be used.

(Maximum read access blocking time).

*Use Case:* Bosch EDC16: blocking time shall be maximum 40µs.

*Dependencies:* [\[SRS\\_Fls\\_12194\]](#page-16-1), [\[SRS\\_Fls\\_12182\]](#page-17-3)

flash driver.

memory similar.

*Dependencies:* Requirements on internal flash driver.

**dent from the underlying microcontroller** d

underlying microcontroller.

–

–

c*[\(BS\\_BRF\\_01008,](#page-20-8) [BS\\_BRF\\_1800\)](#page-20-9)*

–

**as an internal flash driver** d

*Rationale:* Avoid blocking the scheduling and the interrupts of the whole system.

<span id="page-20-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-20-2"></span>**[RS\_BRF\_01144]** AUTOSAR shall support configuration

runtime

<span id="page-20-4"></span>**[RS\_BRF\_02232]** AUTOSAR shall support development

of these.

The following table references the features specified in [\[3\]](#page-21-3) and links to the fulfillments

[\[SRS\\_Fls\\_12160\]](#page-14-0)

[\[SRS\\_Fls\\_12159\]](#page-13-2)

[\[SRS\\_Fls\\_13302\]](#page-12-0)

[\[SRS\\_Fls\\_12158\]](#page-13-1) [\[SRS\\_Fls\\_12160\]](#page-14-0)

<span id="page-20-5"></span>**[BS\_BRF\_00129]** No description [\[SRS\\_Fls\\_12141\]](#page-13-0) [\[SRS\\_Fls\\_12158\]](#page-13-1)

<span id="page-20-8"></span><span id="page-20-7"></span><span id="page-20-6"></span><span id="page-20-1"></span>**[BS\_BRF\_01008]** No description [\[SRS\\_Fls\\_12147\]](#page-17-4) [\[SRS\\_Fls\\_12149\]](#page-19-2) **[BS\_BRF\_01080]** No description [\[SRS\\_Fls\\_12147\]](#page-17-4) [\[SRS\\_Fls\\_12148\]](#page-19-3) **[BS\_BRF\_01136]** No description [\[SRS\\_Fls\\_12132\]](#page-9-3) [\[SRS\\_Fls\\_12182\]](#page-17-3) **[BS\_BRF\_01144]** No description [\[SRS\\_Fls\\_13303\]](#page-15-1) [\[SRS\\_Fls\\_13304\]](#page-15-0) **[BS\_BRF\_02232]** No description [\[SRS\\_Fls\\_12107\]](#page-18-4) [\[SRS\\_Fls\\_12141\]](#page-13-0)

<span id="page-20-9"></span><span id="page-20-3"></span>**[BS\_BRF\_1800]** No description [\[SRS\\_Fls\\_12147\]](#page-17-4) [\[SRS\\_Fls\\_12149\]](#page-19-2)

**Table 5.1: RequirementsTracing**

21 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver

parameters which allow to trade interrupt response time against

with run-time assertion checks

<span id="page-21-0"></span>**6 References**

<span id="page-21-2"></span>[2] Glossary

<span id="page-21-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-21-3"></span>[3] Requirements on AUTOSAR Features

AUTOSAR\_TPS\_StandardizationTemplate

22 of 22 Document ID 194: AUTOSAR\_SRS\_FlashDriver