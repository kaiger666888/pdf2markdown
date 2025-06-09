**Document Title** Requirements on EEPROM Driver

**Document Change History**

• No content changes

• No content changes

• Editorial changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

• Removed obsolete references

published

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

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

**Document Identification No** 192

4

• Editorial changes

• Formal updates to

([TPS\_STDT\_00078])

• Legal disclaimer revised

• Legal disclaimer revised

• "Advice for users" revised

• Legal disclaimer revised

V1.0.0

2 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

TPS\_StandardizationTemplate

• Traceability of BSWAndRTE\_Features

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0

• minor changes regarding formal issues

• Initial release as a part of the SRS SPAL

• Small layout adaptations made

• "Revision Information" added

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Functional Overview](#page-8-0) 9

[5 Requirements Tracing](#page-9-0) 10

[6 Requirement Specification](#page-10-0) 11

[6.1 Functional Requirements](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.1.1 Internal EEPROM Driver](#page-10-2) . . . . . . . . . . . . . . . . . . . . . 11 [6.1.1.1 Configuration](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . 11 [6.1.1.2 Normal Operation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [6.1.2 External EEPROM Driver](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [6.1.2.1 General](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [6.1.2.2 Configuration](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [6.1.2.3 Normal Operation](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19

[6.2 Non-Functional Requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [6.2.1 Internal EEPROM Driver](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 [6.2.2 External EEPROM Driver](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20

[7 References](#page-21-0) 22

[8 Change history of AUTOSAR traceable items](#page-22-0) 23

[lease R24-11](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.1 Added Requirements in R24-11](#page-22-2) . . . . . . . . . . . . . . . . . 23 [8.1.2 Changed Requirements in R24-11](#page-22-3) . . . . . . . . . . . . . . . . 23 [8.1.3 Deleted Requirements in R24-11](#page-22-4) . . . . . . . . . . . . . . . . . 23

[lease R23-11](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.1 Added Requirements in R23-11](#page-22-6) . . . . . . . . . . . . . . . . . 23 [8.2.2 Changed Requirements in R23-11](#page-22-7) . . . . . . . . . . . . . . . . 23 [8.2.3 Deleted Requirements in R23-11](#page-22-8) . . . . . . . . . . . . . . . . . 23

[8.1 Traceable item history of this document according to AUTOSAR Re-](#page-22-1)

[8.2 Traceable item history of this document according to AUTOSAR Re-](#page-22-5)

4 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

[4.1 Internal EEPROM Driver](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 External EEPROM Driver](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

This document specifies requirements on the module EEPROM Driver.

First scope for specification of requirements on basic software modules is systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

<span id="page-5-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

document are to be interpreted as follows.

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [\[1\]](#page-21-1).

force of these words.

the specification.

different course.

this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

• The representation of requirements in AUTOSAR documents follows the table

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

6 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

• In requirements, the following specific semantics are used

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

provides.)

<span id="page-6-0"></span>**2.2 Requirements structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialisation

the following headlines (where applicable):

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

Glossary [\[2\]](#page-21-2). These must appear in a local glossary.

NMI Non maskable interrupt PLL Phase Locked Loop

SFR Special Function Register SPAL The name of this working group

UNINIT Uninitialized (= not initialized)

WP Work Package

**Abbreviation: Description:** STD Standard REQ Requirement

to be known.

**Acronym: Description:** CS Chip select EOL End Of Line

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

**Table 3.1: Acronyms used in the scope of this Document**

**Table 3.2: Abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

8 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

Master A device controlling other devices (slaves, see below)

Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

Often used in the term 'EOL Programming' or 'EOL Configuration'

<span id="page-8-0"></span>**4 Functional Overview**

<span id="page-8-1"></span>**4.1 Internal EEPROM Driver**

erasing to/from internal EEPROM.

<span id="page-8-2"></span>**4.2 External EEPROM Driver**

erasing to/from external EEPROM.

The internal EEPROM driver provides services for initialization and reading, writing,

The external EEPROM driver provides services for initialization and reading, writing,

9 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

<span id="page-9-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

the BSW in a hardware independent and a hardware dependent layer

hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

internal and external peripheral

configured BSW data resolved after

handling shall support different kinds

abstraction shall provide access to non-volatile memory hardware

<span id="page-9-6"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

<span id="page-9-5"></span>**[RS\_BRF\_01008]** AUTOSAR shall organize the

<span id="page-9-4"></span>**[RS\_BRF\_01080]** AUTOSAR shall allow access to

devices

<span id="page-9-1"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-9-3"></span>**[RS\_BRF\_01808]** AUTOSAR non-volatile memory

<span id="page-9-2"></span>**[RS\_BRF\_01928]** AUTOSAR microcontroller

system start-up

of memory hardware

of these.

The following table references the features specified in [\[3\]](#page-21-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

10 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

[\[SRS\\_Eep\\_12053\]](#page-20-0)

[\[SRS\\_Eep\\_12053\]](#page-20-0)

[\[SRS\\_Eep\\_12124\]](#page-18-2) [\[SRS\\_Eep\\_12164\]](#page-18-3)

[\[SRS\\_Eep\\_00096\]](#page-10-4) [\[SRS\\_Eep\\_12164\]](#page-18-3)

[\[SRS\\_Eep\\_12051\]](#page-17-2) [\[SRS\\_Eep\\_12052\]](#page-19-3)

[\[SRS\\_Eep\\_00087\]](#page-11-1) [\[SRS\\_Eep\\_00088\]](#page-11-2) [\[SRS\\_Eep\\_00089\]](#page-12-0) [\[SRS\\_Eep\\_00090\]](#page-13-0) [\[SRS\\_Eep\\_00091\]](#page-13-1) [\[SRS\\_Eep\\_00092\]](#page-14-0) [\[SRS\\_Eep\\_00094\]](#page-15-0) [\[SRS\\_Eep\\_00095\]](#page-15-1) [\[SRS\\_Eep\\_12047\]](#page-16-0) [\[SRS\\_Eep\\_12050\]](#page-19-4) [\[SRS\\_Eep\\_12072\]](#page-17-3) [\[SRS\\_Eep\\_12091\]](#page-12-1) [\[SRS\\_Eep\\_12156\]](#page-14-1) [\[SRS\\_Eep\\_12157\]](#page-16-1)

<span id="page-10-0"></span>**6 Requirement Specification**

<span id="page-10-4"></span>**[SRS\_Eep\_00096] EEPROM driver static shall be configured**

within the job processing function

**[SRS\_Eep\_12071] The EEPROM properties shall be published** d

• size of one EEPROM cell (e.g. 8bit, 16bit, ...)

5

11 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

• total physical EEPROM size • value of erased EEPROM cell

deadline checks are necessary

*Use Case:* 5: needed if the EEPROM hardware does not provide this timing and/or

[\[SRS\\_Eep\\_12072\]](#page-17-3) Job processing - fast mode [\[SRS\\_Eep\\_12157\]](#page-16-1) Job processing - normal mode

1. EEPROM base address

function

The following constants of the EEPROM driver shall be statically configurable:

4. maximum read block sizes for normal and fast EEPROM mode processed

2. EEPROM size (can be equal or smaller than physical EEPROM size) 3. maximum block sizes (write, erase) processed within the job processing

5. call cycle of cyclic job processing function for read, write, erase

The EEPROM driver description shall publish the following EEPROM

• Physical memory segmentation (minimum writable/readable/erasable units)

<span id="page-10-1"></span>**6.1 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01136](#page-9-1)

*Rationale:* Basic configuration

–

properties:

*Rationale:* For configuration of higher layers

<span id="page-10-2"></span>**6.1.1 Internal EEPROM Driver**

<span id="page-10-3"></span>**6.1.1.1 Configuration**

d

*Description:*

*Dependencies:*

*Supporting Material:*

*Description:*

*Use Case:* –

c

4

<span id="page-11-1"></span>**[SRS\_Eep\_00087] The EEPROM driver shall provide an asynchronous read func-**

EEPROM driver shall provide byte-wise data read access.

<span id="page-11-2"></span>**[SRS\_Eep\_00088] The EEPROM driver shall provide an asynchronous write func-**

automatically before the write command is executed.

and rewrite the additional affected data in the block.

EEPROM driver shall provide byte-wise data write access.

5

12 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

length from the internal EEPROM.

length to the internal EEPROM.

The EEPROM driver shall provide an asynchronous read function that reads a data block starting from the requested EEPROM address with the passed

The EEPROM driver shall provide an asynchronous write function that writes a data block starting from the requested EEPROM address with the passed

If an addressed EEPROM cell is not empty, an erase operation shall be done

If the erasable block doesn't align to the write request, the driver shall buffer

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

*Rationale:* Basic functionality

<span id="page-11-0"></span>**6.1.1.2 Normal Operation**

*Supporting Material:*

c

**tion**

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

d

c

**tion**

d

4

<span id="page-12-0"></span>**[SRS\_Eep\_00089] The EEPROM driver shall provide an asynchronous erase**

and rewrite the additional affected data in the block.

*Rationale:* For some EEPROM types an erased EEPROM can be programmed much

<span id="page-12-1"></span>**[SRS\_Eep\_12091] The EEPROM driver shall provide an asynchronous compare**

EEPROM driver shall provide byte-wise data compare access.

5

13 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

The EEPROM driver shall provide an asynchronous compare function that compares a section in memory with a section in EEPROM with the passed

• ECU Production and fast EOL programming

length from the internal EEPROM.

• Fast saving of crash data

• Get sure that data is really erased

The EEPROM driver shall provide an asynchronous erase function that erases a data block starting from the requested EEPROM address with the passed

If the erasable block doesn't align to the erase request, the driver shall buffer

The EEPROM driver shall choose the optimal erase strategy internally. E.g. use block erase commands if supported by EEPROM hardware and the passed

borders of the data block to be erased fit to a physically erasable block.

*Use Case:* – *Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

faster.

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

length.

*Rationale:* Basic functionality

*Supporting Material:*

**function**

*Description:*

*Use Case:*

*Supporting Material:*

**function**

*Description:*

c

d

*Dependencies:* –

c

d

4

<span id="page-13-0"></span>**[SRS\_Eep\_00090] The EEPROM driver shall provide a synchronous cancel func-**

Compare a complete block after a hot reset could speed up the recovery of the

This function can also be used for verifying complete data blocks after writing to

The EEPROM driver shall provide a synchronous cancel function that stops the currently processed job. The states and data of the affected EEPROM cells are

The EEPROM driver and controller itself shall be ready for valid jobs.

<span id="page-13-1"></span>**[SRS\_Eep\_00091] The EEPROM driver shall provide a synchronous function**

*Description:* The EEPROM driver shall provide a synchronous function which returns the job

• After a successful initialization the RW state is READY.

5

14 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

• After Reset and before a successful initialization the RW state is UNINIT.

• After an detected error the RW state is the associated ERROR\_xxx status.

Only example (will be specified within API definition):

• During job processing the RW state is BUSY. • After canceling a job the RW state is READY.

*Rationale:* Urgent write commands can be performed without any delay *Use Case:* Writing crash relevant data in case of detected vehicle crash.

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:*

*Dependencies:* –

c

**tion**

d

c

d

*Dependencies:* –

system.

EEPROM.

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

–

**which returns the job processing status**

processing status.

*Rationale:* Check if EEPROM driver is busy

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

undefined!

4

<span id="page-14-1"></span>**[SRS\_Eep\_12156] The EEPROM driver shall provide a synchronous selection**

For specification of these two modes see the links below. *Rationale:* Fast read operation during ECU start-up, fast write operation during ECU shut down, "cooperative" operation during normal ECU mode.

<span id="page-14-0"></span>**[SRS\_Eep\_00092] The EEPROM driver shall only write data if at least one data value of the affected erasable block is different from the data value to be written**

This feature shall be statically configurable (on/off).

*Use Case:* The value '0x45' shall be written to an EEPROM cell. This value is already

15 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

lifetime of EEPROM is elongated.

contained in this EEPROM cell.

An erase and write cycle is only done if necessary. Thereby the

The EEPROM driver shall only write data if at least one data value of the affected erasable block in the EEPROM is different from the data value to be

*Dependencies:* [\[SRS\\_Eep\\_12072\]](#page-17-3), [\[SRS\\_Eep\\_12157\]](#page-16-1), [\[SRS\\_Eep\\_12124\]](#page-18-2)

The EEPROM driver shall provide a synchronous function which allows to switch the operation mode between normal and fast EEPROM access.

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

written.

–

Comment:

*Supporting Material:*

**function**

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Use Case:* –

c

d

c

d

<span id="page-15-0"></span>**[SRS\_Eep\_00094] The EEPROM driver shall handle the EEPROM memory seg-**

read-modify-write operations if necessary.

Identical API behavior for different EEPROM types.

<span id="page-15-1"></span>**[SRS\_Eep\_00095] The EEPROM driver shall handle only one job at the same time**

This error detection shall be statically configurable (on/off).

*Rationale:* Different operations like read, write, erase, compare can't be handled at the

same time and the results are dependent of the execution order.

16 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

The EEPROM driver shall handle only one job (read or write or erase or compare) at the same time. Requested jobs during a running job shall be

The calling function is responsible for buffering and queueing of jobs, not the

The EEPROM driver shall handle the EEPROM memory segmentation. The read, write, erase and compare functions of the EEPROM driver shall resolve the physical EEPROM block sizes and segment borders by using

The EEPROM driver knows the most efficient way to handle and resolve the

**mentation**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

d

*Use Case:* – *Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

segmentation.

–

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

–

rejected and handled as error.

Further explanation:

EEPROM driver.

<span id="page-16-0"></span>**[SRS\_Eep\_12047] The EEPROM driver shall provide a function that has to be**

The EEPROM driver shall provide a function that has to be called for job

If supported by hardware, this function can be called from an interrupt. Otherwise, this function should be handled by a dedicated module.

The job processing function usually contains a big state machine which processes the read/write/erase jobs and sets the driver status variable.

processing. All job processing shall be done within this function.

Further comments for better understanding:

*Use Case:* Example: The job processing function is called every 10ms.

*Rationale:* Allow flexible possibilities of job processing. Fulfill requirements of OS

<span id="page-16-1"></span>**[SRS\_Eep\_12157] In normal mode, one cycle of the job processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the**

> In normal mode, one cycle of the job processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured default

Only read a few bytes during one call of the job processing function.

In normal EEPROM mode, the maximum block size of read data is 16. In fast EEPROM mode, the maximum block size of read data is 128.

*Rationale:* Cooperative, non-blocking scheduling of EEPROM driver in normal operation

17 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

**called for job processing**

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

c

d

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

independency.

–

**configured default block size**

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

block size.

mode.

–

Example:

Simplified comment:

*Dependencies:* [\[SRS\\_Eep\\_00096\]](#page-10-4), [\[SRS\\_Eep\\_12156\]](#page-14-1)

<span id="page-17-3"></span>**[SRS\_Eep\_12072] In fast mode, one cycle of the job processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the con-**

> In fast mode, one cycle of the job processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured maximum

Read a big block of data during one call of the job processing function.

In normal EEPROM mode, the maximum block size of read data is 16. In fast EEPROM mode, the maximum block size of read data is 128.

<span id="page-17-2"></span>**[SRS\_Eep\_12051] The same requirements shall apply for an external and internal**

*Description:* For an external EEPROM driver the same requirements shall apply like for an

*Rationale:* Make no functional differences between internal and external EEPROM. Keep

*Use Case:* The STAR12 has internal EEPROM. The NEC V850 needs external EEPROM.

18 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

On both microcontrollers the same NVRAM Manager shall be used.

*Rationale:* Allow fast reading and checking of EEPROM during ECU start-up

**figured maximum block size**

d

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-17-1"></span>**6.1.2.1 General**

**EEPROM driver**

*Dependencies:* –

*Supporting Material:*

c

d

c

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

block size.

Example:

–

<span id="page-17-0"></span>**6.1.2 External EEPROM Driver**

*Upstream requirements:* [RS\\_BRF\\_01808](#page-9-3)

–

internal EEPROM driver.

the functional scope the same.

Simplified comment:

*Dependencies:* [\[SRS\\_Eep\\_00096\]](#page-10-4), [\[SRS\\_Eep\\_12156\]](#page-14-1)

<span id="page-18-3"></span>**[SRS\_Eep\_12164] A driver for an external SPI EEPROM shall allow the static**

Those parameters are specified by the SPI Handler specification.

*Use Case:* Use the SPI EEPROM driver together with other SPI device drivers on the

<span id="page-18-2"></span>**[SRS\_Eep\_12124] The EEPROM driver for an external SPI EEPROM device shall**

The EEPROM driver for an external SPI EEPROM device shall access the SPI

During ECU start-up the EEPROM is operated in burst mode in order to reduce start-up time. An EEPROM access (32bytes+header) blocks the SPI bus for

During normal operation, the EEPROM is operated in normal mode so that the SPI bus access of the EEPROM driver does not block a communication request

• normal EEPROM mode: SPI channel with single byte/word mode

A driver for an external SPI EEPROM shall allow the static configuration of the

<span id="page-18-0"></span>**6.1.2.2 Configuration**

d

c

d

*Description:*

*Use Case:*

*Dependencies:* –

*Description:*

*Supporting Material:*

<span id="page-18-1"></span>**6.1.2.3 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_01080](#page-9-4)

**configuration of the required SPI parameters**

*Rationale:* Basic configuration of SPI access

same SPI bus.

*Upstream requirements:* [RS\\_BRF\\_01080,](#page-9-4) [RS\\_BRF\\_01136](#page-9-1)

required SPI parameters.

*Dependencies:* [\[SRS\\_Eep\\_00096\]](#page-10-4) EEPROM driver static configuration.

AUTOSAR SWS SPI Handler

**access the SPI depending on the current EEPROM mode**

normal operation.

approx. 560µs.

with higher priority.

depending on the current EEPROM mode:

• fast EEPROM mode: SPI channel with burst mode *Rationale:* Fast read operation during ECU start-up, non-blocking SPI usage during

5

19 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

External SPI EEPROM, SPI baud rate 500kbaud.

4

<span id="page-19-4"></span>**[SRS\_Eep\_12050] The job processing function of the EEPROM driver shall pro-**

*Use Case:* The job processing function performs the writing of one byte and the reading of

<span id="page-19-3"></span>**[SRS\_Eep\_12052] The external EEPROM driver shall have a semantically identi-**

*Description:* The external EEPROM driver shall have a semantically identical API as an

*Rationale:* Ease Memory Abstraction. Keep handling of internal and external EEPROM

5

20 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

The job processing function of the EEPROM driver shall process only as much data as the EEPROM hardware can handle in one step (particularly write operation) or as much as a defined user limit (particularly read operation).

**cess only as much data as the EEPROM hardware can handle**

*Rationale:* Minimize processor load, reduce blocking times.

max. 8 bytes during one call. *Dependencies:* [\[SRS\\_Eep\\_12157\]](#page-16-1) Job processing - normal mode

*Supporting Material:*

c

d

c

d

*Description:*

*Supporting Material:*

–

<span id="page-19-1"></span>**6.2.1 Internal EEPROM Driver**

*Upstream requirements:* [RS\\_BRF\\_01928](#page-9-2)

–

<span id="page-19-2"></span>**6.2.2 External EEPROM Driver**

**cal API as an internal EEPROM driver** *Upstream requirements:* [RS\\_BRF\\_01808](#page-9-3)

similar.

internal EEPROM driver.

<span id="page-19-0"></span>**6.2 Non-Functional Requirements**

4

*Use Case:* The STAR12 has internal EEPROM. The NEC V850 needs external EEPROM.

<span id="page-20-0"></span>**[SRS\_Eep\_12053] The source code of the external EEPROM driver shall be inde-**

*Description:* The source code of the external EEPROM driver shall be independent from the

21 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

The same external EEPROM driver for an SPI EEPROM device can be used

on a NEC V850 and on a MPC563 without any modification using the

*Rationale:* Reuse of external EEPROM driver across multiple microcontrollers

*Dependencies:* –

–

**pendent from the underlying microcontroller**

*Upstream requirements:* [RS\\_BRF\\_01008,](#page-9-5) [RS\\_BRF\\_01000](#page-9-6)

underlying microcontroller.

standardized SPI Handler interface.

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

–

c

d

c

On both microcontrollers the same NVRAM Manager shall be used.

<span id="page-21-0"></span>**7 References**

<span id="page-21-2"></span>[2] Glossary

<span id="page-21-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-21-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

22 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver

<span id="page-22-0"></span>**8 Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-22-2"></span>**8.1.1 Added Requirements in R24-11**

<span id="page-22-3"></span>**8.1.2 Changed Requirements in R24-11**

<span id="page-22-4"></span>**8.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-22-6"></span>**8.2.1 Added Requirements in R23-11**

<span id="page-22-7"></span>**8.2.2 Changed Requirements in R23-11**

<span id="page-22-8"></span>**8.2.3 Deleted Requirements in R23-11**

none

none

none

none

none

none

<span id="page-22-1"></span>**8.1 Traceable item history of this document according to AU-**

<span id="page-22-5"></span>**8.2 Traceable item history of this document according to AU-**

23 of 23 Document ID 192: AUTOSAR\_CP\_RS\_EEPROMDriver