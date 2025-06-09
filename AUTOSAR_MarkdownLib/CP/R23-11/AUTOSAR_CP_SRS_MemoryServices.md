**Document Title** Requirements on Memory

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

1 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

**Document Identification No** 7

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

Services

**Document Change History**

• Editorial changes

• No content changes

• No content changes

• No content changes

published

• Editorial changes

• Editorial changes

• Added [\[SRS\\_Mem\\_00139\]](#page-26-0)

• Changed Document Status from Final to

• Added Requirements Tracing chapter

• Requirements linked to BSW features

• Requirements linked to BSW features

• Formal rework for requirements tracing

• Requirements reworked according to

• Requirements linked to BSW & RTE

• Added NVM safety mechanism

• Added shared use of blocks

• Legal disclaimer revised

• Legal disclaimer revised

the CRC library

• Added support for debugging and

• Removal of requirements belonging to

• Document meta information extended

• Removed statement about conformance

• Small layout adaptations made

and mandatory requirements

• Legal disclaimer revised

• "Advice for users" revised

Types changed

load, configuration.

writes" removed

Administration • Initial release

2 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

• "Revision Information" added

• Requirements on Block Management

• Requirements on "Spreading of write accesses" an "detection of incomplete

• New requirements, related to RAM Block Types, error detection, reduction of write

• Editorial changes

[TPS\_STDT\_00078]

features

diagnosis

4

AUTOSAR Release Management

AUTOSAR Release Management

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

2007-21-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-9-0) 10

[5 Requirements Tracing](#page-30-0) 31

[6 References](#page-32-0) 33

4 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Functional Requirements](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Configuration](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Initialization](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.3 Normal Operation](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.4 Shutdown Operation](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.2.5 Fault Operation](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.3 Non-Functional Requirements \(Qualities\)](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [4.3.1 Hardware independence](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

Those modules are of the following type:

The requirements are structured in the following way:

• NVRAM Management

• NVRAM Manager

• Bulk NvData Manager

• Module specific requirements

ware layers:

• Service Layer

• Interfaces

**Constraints**

medium priority.

This document specifies requirements on Basic Software Modules of the following soft-

The selection of modules is derived from the Basic Software Module List and the AU-

• General requirements which apply to all modules of the NVRAM Management

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

TOSAR Layered Software Architecture. The following modules are in scope:

• General requirements on Basic Software Modules (other document)

<span id="page-5-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

document are to be interpreted as follows.

<span id="page-5-1"></span>**2.1 Conventions used**

force of these words.

the specification.

different course.

this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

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

6 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

tation, which does not include the option (except, of course, for the feature the option

The representation of requirements in AUTOSAR documents follows the table specified

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling, ...)

7 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

provides.)

in [TPS\_STDT\_00078].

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

• Initialization

<span id="page-6-0"></span>**2.1.1 Requirements structure**

the following headlines (where applicable):

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

**Acronym: Description:**

in the table above:

The glossary below includes acronyms and abbreviations relevant to Requirements on

Basic Storage Object A "Basic Storage Object" is the smallest entity of a NVRAM Block. Several "Basic

NVRAM Block The "NVRAM Block" is the entire structure, which is needed to administrate and to store a block of NV data.

NV Block Header Additional information included in the NV Block if the mechanism "Static Block

RAM Block The "RAM Block" is a Basic Storage Object. It represents the part of a NVRAM Block, which resides in the RAM.

ROM Block The "ROM Block" is a Basic Storage Object. It represents the part of a NVRAM

NV Block The "NV Block" is a Basic Storage Object. It represents the part of a NVRAM

Administrative Block The "Administrative Block" is a Basic Storage Object. It resides in RAM. The

**Table 3.1: Acronyms used in the scope of this Document**

The following UML diagram illustrates the relationship between the acronyms defined

8 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

Block Management Type Type of the NVRAM Block. It depends on the (configurable) individual

See [SRS\_LIBS\_08534]

Storage Objects" can be used to build a NVRAM Block. A "Basic Storage Object"

composition of a NVRAM Block in chunks of different mandatory/optional Basic

Block, which resides in the ROM. The "ROM Block" is an optional part of a

Block, which resides in the NV memory. The "NV Block" is a mandatory part of a

Administrative Block contains any RAM data, that are necessary to manage the NVRAM block, for being able to perform processing on it and to deliver status information. The "Administrative Block" is a mandatory part of a NVRAM Block.

can reside in different memory locations (RAM/ROM/NV memory).

Storage Objects and the subsequent handling of this NVRAM block.

Memory Services that are not included in the AUTOSAR Glossary [\[1\]](#page-32-1).

NV data The data to be stored in the Non-Volatile memory.

ID" is enabled.

NVRAM Block.

NVRAM Block.

**Figure 3.1: Relationship between the acronyms defined in the table in chapter 3**

**Table 3.2: Abbreviations used in the scope of this Document**

9 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

[AUTOSAR\_SRS\_MEMHW]

**Abbreviation: Description:**

MemHwA Memory Hardware Abstraction see also

<span id="page-9-0"></span>**4 Requirements Specification**

management types, EEPROM Emulation, ...).

<span id="page-9-2"></span>**4.2 Functional Requirements**

**quirements at configuration time** d

–

<span id="page-9-3"></span>**4.2.1 Configuration**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-30-1)*

The Non-Volatile RAM Manager (NVRAM Manager) manages the storage of data in all

The NVRAM manager itself shall be hardware independent, all functionality which is directly accessing hardware, e.g. internal or external EEPROM, emulated EEPROM in internal or external flash, etc. is encapsulated in lower layers of the Basic SW. The NVRAM manager handles concurrent accesses to the non-volatile data and provides reliability mechanisms like checksum protection for single data elements. To be usable in all domains of an automotive system, the NVRAM manager needs to be highly scalable (e.g. define the number and size of request queues, support different block

<span id="page-9-4"></span>**[SRS\_Mem\_00041] Each application shall be enabled to declare the memory re-**

not available) shall be detected at configuration time.

10 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

*Rationale:* Realization of higher reliability, interoperability

By use of configuration techniques each application shall be enabled to declare the memory requirements at configuration time. This information shall be useable to assign memory areas and to generate the appropriate interfaces. Wrong memory assignments and conflicts in requirements (sufficient memory

<span id="page-9-1"></span>**4.1 Functional Overview**

kinds of non-volatile memory.

<span id="page-10-1"></span>**[SRS\_Mem\_08534] The NVRAM manager shall support two classes of RAM data**

Manager and SW-Components. They have to be provided by the

The NVRAM manager shall support two classes of RAM data blocks. These RAM data blocks are mandatory for data exchange between the NVRAM

SW-Components or BSW modules. The assignment to a special NVRAM block

• permanent, i.e. the RAM data block is assigned to exactly one NVRAM block

• temporary, i.e. the RAM data block can be assigned to any NVRAM block

1. Some NVRAM blocks are not frequently used and their data need not to be permanently available in RAM. For example, an application wants to use one RAM block shared for all its NVRAM blocks, which are used mutual exclusive.

2. Diagnostic service wants to read out data from NV that is used by some application, without endangering application's RAM block. It uses one RAM block (must be large enough) to read out any requested block of NV data.

<span id="page-10-0"></span>**[SRS\_Mem\_08528] The NVRAM manager shall allow the configuration of native**

11 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The NVRAM manager shall allow the configuration of native Block

• A native NVRAM block shall provide a basic storage of data and ROM

**blocks** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01816\)](#page-30-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-30-1)*

**Block management types** d

*Rationale:* Basic block type

–

can be:

*Rationale:* Reduce RAM consumption.

–

during configuration time

during runtime

management types.

configurable ROM defaults.

*Use Case:* Regular NVRAM data without special requirements. *Dependencies:* [SRS\_LIBS\_08534] Classes of RAM data blocks

<span id="page-11-1"></span>**[SRS\_Mem\_08529] The NVRAM manager shall allow the configuration of redun-**

The NVRAM manager shall allow the configuration of redundant Block

A redundant NVRAM Block shall be transparent to application, and it shall be able to provide data in case of inconsistencies (e.g. incomplete write).

A redundant NVRAM Block shall be configurable to include default values. • Note: Redundancy does not necessarily mean double (or multiple) storage.

[\[SRS\\_Mem\\_00038\]](#page-28-1) Treatable errors shall not affect the application

<span id="page-11-2"></span>**[SRS\_Mem\_08531] The NVRAM manager shall allow the configuration of dataset**

The NVRAM manager shall allow the configuration of dataset Block

One ECU is used within several models/country variants of a car.

management type. Such NVRAM block shall provide a configurable number of

Depending on the car variant, the corresponding data set in NVRAM or ROM is

The priority of each NVRAM block shall be statically configurable (pre-compile

One of these levels shall be "immediate", for those blocks [\[SRS\\_Mem\\_08542\]](#page-22-1)

• A dataset NVRAM Block shall be configurable to include default values.

**dant Block management types** d

–

c*[\(RS\\_BRF\\_01816,](#page-30-1) [RS\\_BRF\\_01848\)](#page-31-0)*

selected.

–

**urable in different levels** d

*Rationale:* Flexibility

**Block management type** d

management types.

*Rationale:* Safety, enhanced data availability, integrity

selectable elements in NV.

c*[\(RS\\_BRF\\_01816,](#page-30-1) [RS\\_BRF\\_01848,](#page-31-0) [RS\\_BRF\\_01832\)](#page-30-2)*

time) in different levels.

shall apply.

*Use Case:* For saving safety relevant data (e.g. immobilization data)

[\[SRS\\_Mem\\_00129\]](#page-28-2) Automatic data repair

[SRS\_LIBS\_08534] Classes of RAM data blocks

*Rationale:* Make runtime selection of different datasets in ROM/NVRAM possible.

[SRS\_LIBS\_08534] Classes of RAM data blocks

<span id="page-11-0"></span>**[SRS\_Mem\_08543] The priority of each NVRAM block shall be statically config-**

5

12 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

[\[SRS\\_Mem\\_08007\]](#page-22-0) Selection of datasets

*Description:*

*Dependencies:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:*

*Supporting Material:*

*Description:*

4

<span id="page-12-1"></span>**[SRS\_Mem\_08009] The NVRAM Manager shall allow a static configuration of a**

<span id="page-12-0"></span>**[SRS\_Mem\_00135] The NVRAM manager shall have an unique configuration**

The NVRAM manager shall have a configuration identifier that is a unique property of the non-volatile memory configuration. The ID can be either statically assigned to the configuration or it can be calculated from the configuration properties. The ID must be changed if the block configuration changes, i.e. if a block is added or removed, or if its size or type is changed. The ID shall be stored separately and shall be used to determine the validity of

The mechanism shall be robust during production (e.g. power-off).

NVRAM match the configuration expected by the application.

13 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The NVRAM data configuration may change between different versions of the application software. There must be a way to know if the contents of the

Write protection off: data generated by the application itself (e.g. adaptive data,

Write protection on: data given to the ECU from outside (e.g. EOL data, variant

*Description:* The NVRAM Manager shall allow a static configuration of a default write

protection (on/off) for each NVRAM block.

*Use Case:* Writing of crash data and writing of regular data *Dependencies:* [\[SRS\\_Mem\\_08542\]](#page-22-1) Job order prioritization

**default write protection (on/off) for each NVRAM block** d

–

c*[\(RS\\_BRF\\_01816,](#page-30-1) [RS\\_BRF\\_01812\)](#page-30-3)*

*Rationale:* Some data are read-only

–

error memory)

coding, parameters)

the NVRAM contents.

*Dependencies:* [\[SRS\\_Mem\\_00127\]](#page-23-0) Write protect/unprotect function

*Supporting Material:*

*Use Case:*

*Supporting Material:*

**identifier** d

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01840\)](#page-31-1)*

–

c*[\(RS\\_BRF\\_01816\)](#page-30-1)*

<span id="page-13-2"></span>**[SRS\_Mem\_08549] The NVRAM manager shall provide functionality to automati-**

The whole functionality shall be statically configurable.

*Rationale:* Flexibility. So there is no need to update the NV memory during ECU

<span id="page-13-0"></span>**[SRS\_Mem\_00125] For each block a notification shall be configurable** d

*Description:* For each block a notification shall be configurable (which is initiated at

<span id="page-13-1"></span>**[SRS\_Mem\_08000] The NVRAM manager shall be able to access multiple non-**

14 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

devices. The non-volatile memory devices can be of different type.

*Description:* The NVRAM manager shall be able to access multiple non-volatile memory

*Use Case:* Multiple Non-volatile memories in one ECU, e.g. external EEPROM and

The NVRAM manager shall provide functionality to automatically initialize RAM

After ECU reprogramming (mismatch of Configuration IDs) NVRAM blocks are initialized with (new) ROM defaults, except immobilizer data, which shall not be

data blocks with ROM defaults, after a software update. This shall be

**cally initialize RAM data blocks after a software update** d

configurable per NVRAM block.

reprogramming.

*Dependencies:* [\[SRS\\_Mem\\_00135\]](#page-12-0) NVRAM configuration ID

completion of read/write jobs). *Rationale:* Flexibility, integration with application software

*Rationale:* Flexibility, integration with application software

EEPROM Emulation in internal flash *Dependencies:* [\[SRS\\_Mem\\_00011\]](#page-29-2) (Memory) hardware independence

updated.

–

c*[\(RS\\_BRF\\_01816,](#page-30-1) [RS\\_BRF\\_01824\)](#page-30-4)*

–

–

*Description:*

*Use Case:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01064\)](#page-30-5)*

**volatile memory devices** d

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01808\)](#page-30-6)*

<span id="page-14-1"></span>**[SRS\_Mem\_08001] The NVRAM manager shall have a configurable consistency**

*Description:* The NVRAM manager shall have a configurable consistency check for each

[\[SRS\\_Mem\\_00030\]](#page-23-1) Consistency/integrity check of data

<span id="page-14-0"></span>**[SRS\_Mem\_08551] The maximum number of retries in case of an error shall be**

*Description:* For read and write operations of the NVRAM manager, the maximum number of retries in case of an error shall be separately configurable.

<span id="page-14-3"></span>**[SRS\_Mem\_08552] The NVRAM manager shall provide a configurable verification**

<span id="page-14-2"></span>**[SRS\_Mem\_08553] The NVRAM manager shall provide a configurable write veri-**

5

15 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The NVRAM manager shall provide a configurable write verification of data by reading again the previously written data and comparing it. Write verification

*Description:* The NVRAM manager shall provide a configurable verification of the unique

block identifier when reading an NVRAM block.

*Rationale:* Protection against misaddressing of blocks if required *Use Case:* Hardware addressing error can be detected if required *Dependencies:* [\[SRS\\_Mem\\_08555\]](#page-24-0) Verification of unique block identifier

shall be configurable per NVRAM block.

*Use Case:* Data that are read or written can be checked immediately by checksum

[BSW023] Detection of incomplete write operations

**check for each block** d

*Dependencies:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**fication of data** d

*Description:*

c*[\(RS\\_BRF\\_01848\)](#page-31-0)*

block.

–

c*[\(RS\\_BRF\\_01816,](#page-30-1) [RS\\_BRF\\_00129\)](#page-30-7)*

–

**of the unique block identifier** d

–

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

*Rationale:* Recover from temporary error situation

*Use Case:* Reading and writing of data under error conditions.

*Dependencies:* [\[SRS\\_Mem\\_08554\]](#page-18-0) Retrying of read and write operations

**separately configurable** d

*Rationale:* Consistency check might not be used for all blocks

recalculation and comparison.

4

<span id="page-15-0"></span>**[SRS\_Mem\_08538] It shall be statically configurable which blocks are loaded**

*Description:* It shall be statically configurable which blocks are loaded automatically during

*Use Case:* Load only those blocks needed to start communication via CAN within strict

<span id="page-15-1"></span>**[SRS\_Mem\_08546] It shall be possible to protect permanent RAM data blocks**

This cannot be detected (or guaranteed) by all platforms.

*Dependencies:* [\[SRS\\_Mem\\_08545\]](#page-20-0) Validation of RAM data and update of integrity information

<span id="page-15-2"></span>**[SRS\_Mem\_08560] Each NVRAM block shall be configurable for shared access** d

5

16 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

loose the position on every voltage drop.

*Description:* Each NVRAM block shall be configurable for shared access.

*Rationale:* This is on a block-by-block basis to keep memory consumption low.

For each NVRAM block with permanent RAM data block it shall be a

configurable option to enforce mechanisms increasing integrity of RAM data in

It increases robustness, if the most recent data (from RAM) can be delivered at

A currently moving sun-roof control can neither be fed with outdated position data after a reset occurred (see [\[SRS\\_Mem\\_08011\]](#page-21-0)) nor it is acceptable to

In case of resets due to voltage drops the RAM content might remain valid.

Only applicable for NVRAM Blocks configured with permanent RAM Blocks

*Rationale:* Verification of correctly stored data if required *Use Case:* Hardware write errors can be detected if required *Dependencies:* [\[SRS\\_Mem\\_08556\]](#page-24-1) Write verification for data

**automatically during startup of the NVRAM manager** d

*Rationale:* Allow flexibility - what is loaded during start-up

timing constraints.

[SRS\_LIBS\_08534]

case of resets.

startup.

–

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

startup of the NVRAM manager.

–

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

c*[\(RS\\_BRF\\_01816,](#page-30-1) [RS\\_BRF\\_01824\)](#page-30-4)*

**against data loss due to reset** d

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Use Case:* –

4

<span id="page-16-2"></span>**[SRS\_Mem\_08533] The NVRAM manager shall provide a service to check and load those NVRAM blocks, configured to have a permanent RAM data block to**

blocks, configured to have a permanent RAM data block to RAM.

before the application is running.

*Use Case:* ECU Start-up: provide NV data for application.

start-up

–

c*[\(RS\\_BRF\\_01816,](#page-30-1) [RS\\_BRF\\_01824\)](#page-30-4)*

round.

<span id="page-16-1"></span>**4.2.3 Normal Operation**

*Rationale:* The application needs RAM blocks with valid data after ECU start-up.

[SRS\_LIBS\_08534] Classes of RAM data blocks

Note: Only NVRAM manager shall access non-volatile memory. All other software shall exclusively use NVRAM manager to access data in non-volatile memory. However, this is not a requirement on Memory Services but on the usage. Therefore, the former requirement [BSW176] ("Only access non-volatile memory via NVRAM manager") has

<span id="page-16-3"></span>**[SRS\_Mem\_00027] The NVRAM manager shall provide an implicit way of access-**

5

17 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The NVRAM manager only provides an implicit way of accessing blocks in the NVRAM and in the shared memory (RAM). This means, the NVRAM manager copies one or more blocks from NV memory to RAM block(s) and other way

Explicit read and write access of variables inside a RAM block has to be

**ing blocks in the NVRAM and in the shared memory (RAM).** d

provided by application (access macro ...).

The NVRAM manager shall provide a service to check and load those NVRAM

This service has to be called by the ECU state manager once during start-up

[\[SRS\\_Mem\\_08538\]](#page-15-0) Static configuration of NVRAM blocks being loaded during

*Supporting Material:*

**RAM** d

*Description:*

*Dependencies:*

*Supporting Material:*

been removed.

*Description:*

c*[\(RS\\_BRF\\_01816\)](#page-30-1)*

<span id="page-16-0"></span>**4.2.2 Initialization**

–

4

<span id="page-17-1"></span>**[SRS\_Mem\_08014] The NVRAM manager shall allow a non-continuous RAM**

*Description:* RAM block allocation can be defined as not continuous in the global RAM area

*Use Case:* Each RAM block can be allocated without address constraint in the global RAM

<span id="page-17-0"></span>**[SRS\_Mem\_00013] The NVRAM manager shall provide a mechanism to handle**

18 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

concurrent read / write orders, e.g. queuing.

buffered, not the data to be written!

resource restrictions.

The NVRAM manager shall provide a mechanism to handle multiple,

The NVRAM manager handles all accesses to NVRAM in the entire SW system. Therefore concurrent accesses are most likely to occur. The NVRAM manager must process these parallel accesses in a serial manner due to

Implementation requirement: if queuing is used, only the read / write orders are

*Rationale:* Basic functionality of NVRAM manager

*Use Case:* Accessing of parameters

**block allocation in the global RAM area** d

area

**multiple, concurrent read / write requests** d

–

–

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01824\)](#page-30-4)*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01824\)](#page-30-4)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-30-8)*

*Supporting Material:*

<span id="page-18-2"></span>**[SRS\_Mem\_00016] The NVRAM manager shall provide functionality to read out**

The NVRAM data is copied into the corresponding RAM block.

<span id="page-18-1"></span>**[SRS\_Mem\_00017] The NVRAM manager shall provide functionality to store data**

The availability of this service shall be configurable.

<span id="page-18-0"></span>**[SRS\_Mem\_08554] The NVRAM manager shall retry read and write operations on NVRAM blocks if they have not succeeded up to a configurable number of times**

*Description:* The NVRAM manager shall retry read and write operations on NVRAM blocks if they have not succeeded up to a configurable number of times.

*Use Case:* An electromagnetic pulse has altered the data just read and checksum check

19 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

*Dependencies:* [\[SRS\\_Mem\\_08551\]](#page-14-0) Configuration of maximum read and write retries

has therefore failed. Reading again the data recovers from this error situation.

*Use Case:* Non volatile storage of data before ECU power supply is switched off

The NVRAM manager shall provide functionality to store data associated with an NVRAM block in the non-volatile memory. The NVRAM block is referenced

The data is copied from RAM block into the corresponding NV block.

The availability of this service shall be configurable.

The NVRAM manager shall provide functionality to read out data associated with an NVRAM block from the non-volatile memory. The NVRAM block is

**data associated with an NVRAM block from the non-volatile memory** d

referenced by a unique identifier.

**associated with an NVRAM block in the non-volatile memory** d

*Rationale:* Basic functionality of NVRAM manager *Use Case:* Reading of application data from NV.

by a unique identifier.

*Rationale:* Basic functionality of NVRAM manager

*Rationale:* Recover from temporary error situation

–

–

–

c*[\(RS\\_BRF\\_01416,](#page-30-8) [RS\\_BRF\\_01848\)](#page-31-0)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

d

*Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-30-8)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-30-8)*

<span id="page-19-0"></span>**[SRS\_Mem\_08541] The NVRAM manager shall guarantee that an accepted write**

*Description:* The NVRAM manager shall guarantee that an accepted write request will be

1. Queued write jobs originating from the application shall not be influenced by

2. On a minor crash the ECU remains operational, the NVRAM Manager shall

The NVRAM manager shall provide functionality to restore an NVRAM block's

behave like without this crash. Therefore the request for writing corresponding crash data shall not abort any accepted write job.

[\[SRS\\_Mem\\_00017\]](#page-18-1),[\[SRS\\_Mem\\_08535\]](#page-26-2),[\[SRS\\_Mem\\_08540\]](#page-27-0),

<span id="page-19-1"></span>**[SRS\_Mem\_00018] The NVRAM manager shall provide functionality to restore an**

<span id="page-19-2"></span>**[SRS\_Mem\_08548] The NVRAM Manager shall request default data from the ap-**

*Description:* If there is no ROM Block available at configuration time, the NVRAM Manager

20 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

shall request default data from the application. This shall be configurable.

The availability of this service shall be configurable.

*Rationale:* An application issuing a write request expects the data to be written.

the shutdown process or it's cancellation.

**request will be processed** d

*Use Case:*

*Dependencies:*

c*[\(RS\\_BRF\\_01840\)](#page-31-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

**plication** d

*Rationale:* –

*Dependencies:* –

processed.

[\[SRS\\_Mem\\_08542\]](#page-22-1)

**NVRAM block's associated data from ROM defaults** d

associated data from ROM defaults.

*Use Case:* Calibration data cannot be provided by constant data.

–

*Use Case:* Radio factory settings

–

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_01848\)](#page-31-0)*

–

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_01848\)](#page-31-0)*

*Rationale:* Flexibility

*Dependencies:* –

*Supporting Material:*

<span id="page-20-1"></span>**[SRS\_Mem\_08547] The NVRAM Manager shall be able to distinguish between**

*Description:* The NVRAM Manager shall be able to distinguish between explicitly invalidated

If the NVRAM manager detects inconsistent data, e.g. due to an aborted write operation or CRC error, it shall report an error. On invalidated data, no error will

The NVRAM Manager shall provide a service for marking permanent RAM data blocks as modified/unmodified. On shutdown only data that have been marked

Application knows best when to write back data to NV memory. Using this will reduce the number of required write cycles, and thus the need for walking blocks and NV memory consumption, as well as speed up shut-down operation due to possibly slow write because of significant overhead due to underlying

The NVRAM Manager shall provide a service for marking the permanent RAM

On start-up increase the possibility to use the most recent data in RAM, rather

Additionally this service shall update integrity information, if configured.

*Rationale:* Explicitly invalidated (or even blank) data blocks shall not denote an error

[SRS\_MemHwAb\_14014], [SRS\_MemHwAb\_14015],

The availability of this service shall be configurable.

*Dependencies:* [\[SRS\\_Mem\\_08546\]](#page-15-1) Protection of RAM data blocks against data loss.

<span id="page-20-0"></span>**[SRS\_Mem\_08545] The NVRAM Manager shall provide a service for marking the**

The availability of this service shall be configurable.

5

21 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

<span id="page-20-2"></span>**[SRS\_Mem\_08550] The NVRAM Manager shall provide a service for marking per-**

**explicitly invalidated and inconsistent data** d

be reported.

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

–

*Use Case:*

*Dependencies: Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

c*[\(RS\\_BRF\\_00129\)](#page-30-7)*

and inconsistent data.

[SRS\_MemHwAb\_14016]

**manent RAM data blocks as modified/unmodified** d

*Rationale:* Write cycle reduction, speed-up shutdown.

**permanent RAM data block of an NVRAM block valid** d

Save only valid data to NV.

than reload old data from NV.

as modified shall be saved to NV.

HW (providing pre-erased memory).

data block of an NVRAM block valid.

condition to be reported to the DEM.

4

<span id="page-21-0"></span>**[SRS\_Mem\_08011] The NVRAM manager shall provide a service to invalidate a**

The availability of this service shall be configurable.

sunroof this position has to be marked as invalid.

<span id="page-21-1"></span>**[SRS\_Mem\_08544] The NVRAM manager shall provide a service to erase the NV**

22 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The availability of this service shall be configurable.

service). This cannot be done automatically.

*Rationale:* Explicit erase to support the use cases listed below.

The NVRAM manager shall provide a service to erase the NV block(s)

associated with an NVRAM block. The NVRAM block is referenced by a unique

Writing of crash data: no delay due to erase-before-write, therefore pre-erase NV block must be done at application-defined point (e.g. via diagnostic

*Rationale:* Avoid loading of outdated data, especially position information.

non-volatile memory. The block is referenced by a unique identifier.

*Dependencies:* [\[SRS\\_Mem\\_08546\]](#page-15-1) Protection of RAM data blocks against data loss

saved to NV memory.

–

**block of data in the non-volatile memory** d

or in a serious injury.

A failure on Read may result in invalid RAM content. This content shall not be

The NVRAM manager shall provide a service to invalidate a block of data in the

The position of a sunroof (incremental motor position) has to be saved to an NVRAM block after each movement. Before every new movement of the

Otherwise a reset during sunroof operation would cause an invalid sunroof position (because the old position from NVRAM is loaded). This could result in a damage of the sunroof mechanics (when crashing to end position slide open)

In this case the application is responsible to handle this condition, by presenting data and invoking this service to mark them as valid.

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-30-8)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01840\)](#page-31-1)*

–

**block(s) associated with an NVRAM block** d

identifier.

–

c*[\(RS\\_BRF\\_00129\)](#page-30-7)*

<span id="page-22-0"></span>**[SRS\_Mem\_08007] The NVRAM manager shall provide a service for the selection**

One ECU is used within several models/country variants of a car.

<span id="page-22-1"></span>**[SRS\_Mem\_08542] The NVRAM manager shall provide a prioritization for job**

*Rationale:* Make runtime selection of different datasets in ROM/NVRAM possible.

–BSW08006 , Block management type–dataset

the corresponding RAM block.

shall be executed in FIFO order.

selected.

FIFO order.

–

**the status of read/write operations** d

take precedence.

Writing of crash data

*Dependencies:* [\[SRS\\_Mem\\_08543\]](#page-11-0) ,[\[SRS\\_Mem\\_08541\]](#page-19-0)

write operations.

operations. *Use Case:* Read/write of serial EEPROM

The NVRAM manager shall provide a service for the selection of valid dataset NV blocks. This service shall associate a dataset number (ROM or NVRAM) to

Depending on the car variant, the corresponding data set in NVRAM or ROM is

The NVRAM manager shall provide a prioritization for job processing order. The highest priority job shall be processed first; jobs with the same priority level

This prioritization shall be configurable. If disabled, jobs shall be executed in

Some data must be written faster than other. Therefore processing them shall

The NVRAM manager shall support a variety of non-volatile memory devices. The access time of some devices is long in comparison to the real-time requirements of the ECU. Therefore the NVRAM manager shall provide asynchronous API with a functionality to determine the current status of

Immediate data shall preempt a running lower priority operation.

Priority based data saving like NVRAM Manager of SiemensVDO

**[SRS\_Mem\_00020] The NVRAM manager shall provide functionality to read out**

*Description:* The NVRAM manager shall provide functionality to read out the status of read/

5

23 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

**of valid dataset NV blocks** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01048\)](#page-30-9)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01832\)](#page-30-2)*

**processing order** d

4

<span id="page-23-0"></span>**[SRS\_Mem\_00127] The NVRAM manager shall allow enabling/disabling a write**

The availability of this service shall be configurable

EOL (end of line)/diagnostic services

*Dependencies:* [\[SRS\\_Mem\\_08009\]](#page-12-1) Default write protection of blocks

bytes (valid/invalid) can be used.

*Dependencies:* [\[SRS\\_Mem\\_08001\]](#page-14-1) Configuration of consistency check of data

*Rationale:* Some data blocks are not to be changed by the application, only by special

<span id="page-23-1"></span>**[SRS\_Mem\_00030] The NVRAM manager shall implement mechanisms for con-**

24 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The NVRAM manager shall implement mechanisms for consistency/integrity

Implementation hint: Checksums are one possibility; additionally write access

checks of data saved in NVRAM during operations even in case of asynchronous reset or power loss. Bit-flipping shall be covered as well.

The NVRAM manager shall allow enabling/disabling a write protection for each

The data area of RAM block of write-protected blocks can be changed without

If an NV block is protected, further write access jobs for this block are rejected. NVRAM blocks with enabled write protection cannot be saved to NV memory. After reset, the write protection shall be set according to the initial write

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01840\)](#page-31-1)*

c*()*

–

**protection for each NVRAM block individually** d

restrictions.

protection.

*Use Case:* Coding data, EOL (end of line) data.

**sistency/integrity checks of data saved in NVRAM** d

*Use Case:* Signatures for the detection of Bit-flipping.

–

*Rationale:* Detection of errors.

–

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

NVRAM block individually.

<span id="page-24-0"></span>**[SRS\_Mem\_08555] The NVRAM manager shall provide mechanisms for static**

<span id="page-24-1"></span>**[SRS\_Mem\_08556] The NVRAM manager shall provide a mechanism for verifica-**

*Description:* The NVRAM manager shall provide a mechanism for verification of the written

<span id="page-24-2"></span>**[SRS\_Mem\_00034] Write accesses of the NVRAM manager to persistent memory**

*Rationale:* The write access of some types of memories is by order of magnitude slower

25 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

Write accesses of the NVRAM manager to persistent memory shall be executed quasi-parallel (concurrent) to normal operation of the ECU. Data

*Description:* The NVRAM manager shall provide mechanisms for static verification of the

**verification of the block identifier when reading an NVRAM block** d

*Dependencies:* [\[SRS\\_Mem\\_00030\]](#page-23-1) Consistency/integrity check of data

**tion of the written block data by again reading and comparing it** d

block data by again reading and comparing it.

*Dependencies:* [\[SRS\\_Mem\\_08553\]](#page-14-2) Configuration of write verification for data

**shall be executed quasi-parallel to normal operation of the ECU** d

consistency must not be endangered.

compared to processor register accesses.

*Rationale:* Protection against misaddressing of blocks *Use Case:* Hardware addressing error can be detected

*Rationale:* Protection against wrongly written data *Use Case:* Hardware write errors can be detected

–

–

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

*Use Case:* EEPROM write accesses.

–

c*[\(RS\\_BRF\\_01048,](#page-30-9) [RS\\_BRF\\_01812\)](#page-30-3)*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_00129\)](#page-30-7)*

block identifier when reading an NVRAM block.

<span id="page-25-0"></span>**[SRS\_Mem\_08558] The NVRAM manager shall provide a mechanism to remove**

*Description:* The NVRAM manager shall provide a mechanism to remove all unprocessed

<span id="page-25-1"></span>**[SRS\_Mem\_00136] The NVRAM manager shall provide functionality for determin-**

RAM Block was not updated since last read or write operation.

The availability of this functionality shall be configurable.

<span id="page-25-2"></span>**[SRS\_Mem\_00138] The NVRAM manager shall provide a function which triggers first or re-initialization of selected blocks both in RAM and on NV memory** d

(2) write these contents back to the NV memory media.

*Rationale:* Don't let the application or separately managed factory procedures do the

5

26 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

There shall be a multiblock operation available which does the following on selected blocks with permanent RAM resp. explicit synchronization:

(1) perform explicit recovery from ROM block and/or initialization callback

If these selected blocks do not have a recovery data source (i.e. ROM block and/or initialization callback), invalidation of this NV block shall be performed instead of writing recovery data. In case of DATASET blocks, all NV block instances of this NvM block shall be invalidated if selected for first initialization.

**ing updates of data associated with an NVRAM Block during runtime** d

A request originating from a partition (for example, from a SW-C belonging to that partition) prior to the termination and subsequent restart of that partition should not be processed (and therefore no completion should be reported).

The NVRAM manager shall provide functionality for determining updates of data associated with an NVRAM Block during runtime. The NVRAM Block is

This functionality will allow skipping write operations to NV memory in case the

**all unprocessed requests associated with a NVRAM block** d

*Use Case:* Dealing with termination and restart of partitions.

referenced by a unique identifier.

*Rationale:* Determining updates of non-volatile data in RAM Blocks.

*Use Case:* Avoid superfluous storing operations.

–

entire job.

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-30-8)*

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01048,](#page-30-9) [RS\\_BRF\\_01812\)](#page-30-3)*

requests associated with a NVRAM block

4

(2) clearing NV memory at development time

*Description:* Larger blocks with delta update only on the changed fragments shall be

*Use Case:* Big data collections with only local updates (e.g. log of driving cycle statistics

<span id="page-26-2"></span>**[SRS\_Mem\_08535] The NVRAM manager shall provide a function, which triggers update of integrity information and saving of RAM data blocks to NV memory** d

automatically, e.g. triggered by the ECU state manager.

[SRS\_LIBS\_08534] Classes of RAM data blocks

27 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The NVRAM manager shall provide a function, which triggers update of integrity information (recalculate a checksum, e.g. CRC) and saving of RAM data blocks to NV memory. This function can only affect permanent RAM data

• This function has to be called by the ECU state manager once before

• This function can be called by a diagnostic service ('Save NVRAM')

blocks because temporary RAM data blocks cannot be written back

The fragmentation to equal blocks together with a delta update of only changed blocks shall take care for a better flash utilization (especially for saving write

(3) Re-initialization via tester access

<span id="page-26-0"></span>**[SRS\_Mem\_00139] Large block support with delta update** d

over the last 100 cycles).

(1) Factory (re-) initialization

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01840\)](#page-31-1)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-30-8)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01416\)](#page-30-8)*

<span id="page-26-1"></span>**4.2.4 Shutdown Operation**

–

supported.

cycles).

Information:

shutdown

*Rationale:* Don't let the application do the entire job. *Use Case:* ECU Shut-down: save NV data of application

–

<span id="page-27-0"></span>**[SRS\_Mem\_08540] The NVRAM manager shall provide a function for aborting**

application shall not be affected by this cancellation routine.

<span id="page-27-1"></span>**[SRS\_Mem\_00137] The NVRAM manager shall provide a service for auto-**

The availability of this service shall be configurable.

*Rationale:* Avoid recovery of a RAM Block with ROM default data in case the RAM Block

*Use Case:* ECU Shut-down: normal shutdown cannot be completed (e.g. due to time outs,

28 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

The NVRAM manager shall provide a service for auto-validating NVRAM

This service has to be called by the ECU state manager once in the early

*Rationale:* Allow fast reaction to wake-up condition during ECU shut down procedure.

written shall be completed.

800 ms.

blocks.

data is valid.

power drops).

–

phase of ECU shutdown.

–

If during an ECU shutdown an ECU wake-up condition is detected, the NVRAM manager shall provide a function to abort those write jobs originating from the shutdown process. Those write requests in the queue originating from the

This cancellation shall not be destructive, i.e. the NVRAM Block currently being

ECU Shutdown: the NVRAM manager has started saving all RAM blocks to NVRAM. During this job processing, the ECU wake-up condition occurs. The ECU has to be operable within the given time limits (e.g. 100ms). It is not acceptable that the NVRAM Manager finishes all write jobs which may take e.g.

**the shutdown process** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01096\)](#page-30-10)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01096\)](#page-30-10)*

**validating NVRAM blocks** d

<span id="page-28-1"></span>**[SRS\_Mem\_00038] Treatable errors shall not affect other software components** d

*Description:* The NVRAM manager shall not report treatable (healable or recoverable) errors

*Rationale:* Separation of concerns, avoidance of unnecessary degradation of functionality

[SRS\_LIBS\_08529] Block management type– redundant

<span id="page-28-2"></span>**[SRS\_Mem\_00129] The NVRAM manager shall repair data in blocks of manage-**

[SRS\_LIBS\_08529] Block management type –redundant

<span id="page-28-3"></span>**[SRS\_Mem\_08010] The NVRAM manager shall copy the ROM default data to the data area of the corresponding RAM block if it can not read data from NV into**

*Description:* If the NVRAM manager cannot read data from NV into RAM, it shall copy the

*Use Case:* The calibration data set is damaged. A default calibration data set is loaded.

29 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

ROM default data to the data area of the corresponding RAM block.

Data is saved redundantly (within two identical blocks). If a data corruption is detected in one block, the contents of the redundant block are used. The

The NVRAM manager shall repair data in blocks of management type 'NVRAM redundant' if a data corruption is detected and valid data can be derived. The

number of repair cycles shall be limited in order to avoid infinite loops.

to other software components.

application is not affected. *Dependencies:* [\[SRS\\_Mem\\_00129\]](#page-28-2) Automatic data repair

*Use Case:* Data corruption (bit flipping) in a redundant NVRAM block

See all Blocks management type

<span id="page-28-0"></span>**4.2.5 Fault Operation**

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**RAM** d

c*[\(RS\\_BRF\\_01076\)](#page-30-11)*

**ment type 'NVRAM redundant'** d

*Rationale:* Robustness

*Rationale:* Robustness

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

*Dependencies:* –

*Supporting Material:*

c*[\(RS\\_BRF\\_01840,](#page-31-1) [RS\\_BRF\\_00129\)](#page-30-7)*

*Dependencies:* –

<span id="page-29-3"></span>**[SRS\_Mem\_08015] Some of the NV Blocks in the NVRAM shall never be erased**

After ECU reprogramming some NVRAM data has to be kept secure.

nor be replaced with the default ROM data after first initialization.

<span id="page-29-2"></span>**[SRS\_Mem\_00011] The NVRAM manager shall be independent from its underly-**

*Rationale:* Portability, reusability, hardware cost reduction by flexible usage of memory

30 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

Existing (standardized) interfaces shall be used by NVRAM-Manager to access the underlying memory hardware. The interfaces shall abstract the memory

This means that some of the NV Blocks in the NVRAM should never be erased

**nor be replaced with the default ROM data after first initialization** d

*Rationale:* Immobilizer code or vehicle identification number

Note: This is a requirement on configuration / bootloader.

<span id="page-29-0"></span>**4.3 Non-Functional Requirements (Qualities)**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01840\)](#page-31-1)*

–

<span id="page-29-1"></span>**4.3.1 Hardware independence**

hardware.

devices

–

**ing memory hardware.** d

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01800\)](#page-30-12)*

[\[SRS\\_Mem\\_00030\]](#page-23-1) [\[SRS\\_Mem\\_00129\]](#page-28-2) [\[SRS\\_Mem\\_08001\]](#page-14-1) [\[SRS\\_Mem\\_08010\]](#page-28-3) [\[SRS\\_Mem\\_08545\]](#page-20-0) [\[SRS\\_Mem\\_08546\]](#page-15-1) [\[SRS\\_Mem\\_08547\]](#page-20-1) [\[SRS\\_Mem\\_08550\]](#page-20-2) [\[SRS\\_Mem\\_08552\]](#page-14-3) [\[SRS\\_Mem\\_08553\]](#page-14-2) [\[SRS\\_Mem\\_08555\]](#page-24-0) [\[SRS\\_Mem\\_08556\]](#page-24-1)

[\[SRS\\_Mem\\_00034\]](#page-24-2) [\[SRS\\_Mem\\_08542\]](#page-22-1)

[\[SRS\\_Mem\\_00137\]](#page-27-1) [\[SRS\\_Mem\\_08540\]](#page-27-0)

[\[SRS\\_Mem\\_00013\]](#page-17-0) [\[SRS\\_Mem\\_00016\]](#page-18-2) [\[SRS\\_Mem\\_00017\]](#page-18-1) [\[SRS\\_Mem\\_00136\]](#page-25-1) [\[SRS\\_Mem\\_00138\]](#page-25-2) [\[SRS\\_Mem\\_00139\]](#page-26-0) [\[SRS\\_Mem\\_08544\]](#page-21-1) [\[SRS\\_Mem\\_08554\]](#page-18-0)

[\[SRS\\_Mem\\_00034\]](#page-24-2) [\[SRS\\_Mem\\_08543\]](#page-11-0)

[\[SRS\\_Mem\\_00041\]](#page-9-4) [\[SRS\\_Mem\\_08001\]](#page-14-1) [\[SRS\\_Mem\\_08009\]](#page-12-1) [\[SRS\\_Mem\\_08528\]](#page-10-0) [\[SRS\\_Mem\\_08529\]](#page-11-1) [\[SRS\\_Mem\\_08531\]](#page-11-2) [\[SRS\\_Mem\\_08533\]](#page-16-2) [\[SRS\\_Mem\\_08534\]](#page-10-1) [\[SRS\\_Mem\\_08538\]](#page-15-0) [\[SRS\\_Mem\\_08543\]](#page-11-0) [\[SRS\\_Mem\\_08549\]](#page-13-2) [\[SRS\\_Mem\\_08560\]](#page-15-2)

[\[SRS\\_Mem\\_00027\]](#page-16-3) [\[SRS\\_Mem\\_08014\]](#page-17-1) [\[SRS\\_Mem\\_08533\]](#page-16-2) [\[SRS\\_Mem\\_08538\]](#page-15-0)

[\[SRS\\_Mem\\_08007\]](#page-22-0) [\[SRS\\_Mem\\_08531\]](#page-11-2)

[\[SRS\\_Mem\\_08558\]](#page-25-0)

[\[SRS\\_Mem\\_00125\]](#page-13-0)

[\[SRS\\_Mem\\_00038\]](#page-28-1)

[\[SRS\\_Mem\\_00011\]](#page-29-2)

[\[SRS\\_Mem\\_08000\]](#page-13-1)

[\[SRS\\_Mem\\_08558\]](#page-25-0)

[\[SRS\\_Mem\\_08549\]](#page-13-2)

<span id="page-30-0"></span>**5 Requirements Tracing**

<span id="page-30-7"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-30-9"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-30-5"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-30-11"></span>**[RS\_BRF\_01076]** AUTOSAR basic software shall

<span id="page-30-10"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-30-8"></span>**[RS\_BRF\_01416]** AUTOSAR services shall support

<span id="page-30-12"></span>**[RS\_BRF\_01800]** AUTOSAR non-volatile memory

<span id="page-30-6"></span>**[RS\_BRF\_01808]** AUTOSAR non-volatile memory

<span id="page-30-3"></span>**[RS\_BRF\_01812]** AUTOSAR non-volatile memory

<span id="page-30-1"></span>**[RS\_BRF\_01816]** AUTOSAR non-volatile memory

<span id="page-30-4"></span>**[RS\_BRF\_01824]** AUTOSAR non-volatile memory

**Requirement Description Satisfied by**

corruption detection and protection

support modules to cooperate in a multitasking environment

callback functions in order to access

perform module local error recovery

standardized handling of non-volatile

functionality shall be divided into a hardware dependent and independent layer

handling shall support different kinds

functionality shall organize persistent data based on logical memory blocks

functionality shall provide a mapping of non-volatile memory into random

5

31 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

handle logical memory blocks independent of its physical address

upper layer modules

to the extent possible

shutdown of ECUs

of memory hardware

execution of jobs

access memory

<span id="page-30-2"></span>**[RS\_BRF\_01832]** AUTOSAR non-volatile memory shall

functionality shall support the prioritization and asynchronous

memory data

of these.

The following table references the features specified in [\[2\]](#page-32-2) and links to the fulfillments

[\[SRS\\_Mem\\_00018\]](#page-19-1) [\[SRS\\_Mem\\_00030\]](#page-23-1) [\[SRS\\_Mem\\_00127\]](#page-23-0) [\[SRS\\_Mem\\_00129\]](#page-28-2) [\[SRS\\_Mem\\_00135\]](#page-12-0) [\[SRS\\_Mem\\_08010\]](#page-28-3) [\[SRS\\_Mem\\_08011\]](#page-21-0) [\[SRS\\_Mem\\_08015\]](#page-29-3) [\[SRS\\_Mem\\_08535\]](#page-26-2) [\[SRS\\_Mem\\_08541\]](#page-19-0) [\[SRS\\_Mem\\_08546\]](#page-15-1) [\[SRS\\_Mem\\_08547\]](#page-20-1) [\[SRS\\_Mem\\_08548\]](#page-19-2) [\[SRS\\_Mem\\_08552\]](#page-14-3) [\[SRS\\_Mem\\_08553\]](#page-14-2) [\[SRS\\_Mem\\_08556\]](#page-24-1)

[\[SRS\\_Mem\\_00018\]](#page-19-1) [\[SRS\\_Mem\\_08529\]](#page-11-1) [\[SRS\\_Mem\\_08531\]](#page-11-2) [\[SRS\\_Mem\\_08548\]](#page-19-2) [\[SRS\\_Mem\\_08551\]](#page-14-0) [\[SRS\\_Mem\\_08554\]](#page-18-0)

4

**Table 5.1: RequirementsTracing**

32 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

**Requirement Description Satisfied by**

functionality shall provide mechanisms to enhance hardware

functionality shall secure integrity of

<span id="page-31-1"></span>**[RS\_BRF\_01840]** AUTOSAR non-volatile memory

<span id="page-31-0"></span>**[RS\_BRF\_01848]** AUTOSAR non-volatile memory

reliability

memory blocks

<span id="page-32-0"></span>**6 References**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-32-2"></span>[2] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

33 of 33 Document ID 7: AUTOSAR\_CP\_SRS\_MemoryServices

<span id="page-32-1"></span>[1] Glossary