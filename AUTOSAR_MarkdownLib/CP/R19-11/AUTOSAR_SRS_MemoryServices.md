Added SRS\_Mem\_00139

Final to published

Editorial changes

Editorial changes

chapter

features

features

tracing

features

Editorial changes

Changed Document Status from

Added Requirements Tracing

Requirements linked to BSW

Requirements linked to BSW

Formal rework for requirements

to TPS\_STDT\_00078

Requirements reworked according

Requirements linked to BSW & RTE

1 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on Memory

Services

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 7

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

 Added NVM safety mechanism Added support for debugging and

 Added shared use of blocks Legal disclaimer revised

Document meta information

Removed statement about

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

Requirements on Block

reduction of write load,

configuration.

Initial Release

Small layout adaptations made

conformance and mandatory

Management Types changed New requirements, related to RAM Block Types, error detection,

 Requirements on "Spreading of write accesses" an "detection of

incomplete writes" removed

Removal of requirements belonging

Legal disclaimer revised

to the CRC library

diagnosis

extended

requirements

2 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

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

5 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

NVRAM Management

 NVRAM Manager Bulk NvData Manager

Those modules are of the following type:

Module specific requirements

The requirements are structured in the following way:

software layers:

Service Layer

Interfaces

**Constraints**

medium priority.

This document specifies requirements on Basic Software Modules of the following

The selection of modules is derived from the Basic Software Module List and the AUTOSAR Layered Software Architecture. The following modules are in scope:

General requirements on Basic Software Modules (other document)

General requirements which apply to all modules of the NVRAM Management

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

The representation of requirements in AUTOSAR documents follows the table

<span id="page-5-0"></span>**2 How to read this document**

<span id="page-5-1"></span>**2.1 Conventions used**

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

specified in [TPS\_STDT\_00078].

any behavior described with this label.

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

7 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling, ...)

<span id="page-6-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

Basic Storage Object A "Basic Storage Object" is the smallest entity of a *NVRAM Block*.

administrate and to store a block of *NV data*.

composition of a *NVRAM Block* in chunks of different

mandatory/optional *Basic Storage Objects* and the subsequent

*NVRAM Block*, which resides in the ROM. The "ROM Block" is an

RAM. The Administrative Block contains any RAM data, that are necessary to manage the *NVRAM block*, for being able to perform processing on it and to deliver status information. The "Administrative

*NVRAM Block*, which resides in the NV memory. The "NV Block" is a

Block Management Type Type of the *NVRAM Block*. It depends on the (configurable) individual

NV Block Header Additional information included in the NV Block if the mechanism

RAM Block The "RAM Block" is a *Basic Storage Object*. It represents the part of a *NVRAM Block*, which resides in the RAM.

ROM Block The "ROM Block" is a *Basic Storage Object*. It represents the part of a

optional part of a *NVRAM Block*. NV Block The "NV Block" is a *Basic Storage Object*. It represents the part of a

mandatory part of a *NVRAM Block*. Administrative Block The "Administrative Block" is a *Basic Storage Object*. It resides in

Block" is a mandatory part of a *NVRAM Block*.

handling of this *NVRAM block*.

"Static Block ID" is enabled.

See [SRS\_LIBS\_08534]

(RAM/ROM/NV memory). NVRAM Block The "NVRAM Block" is the entire structure, which is needed to

NV data The data to be stored in the Non-Volatile memory.

Several "Basic Storage Objects" can be used to build a *NVRAM Block*. A "Basic Storage Object" can reside in different memory locations

*Acronym: Description:*

The following UML diagram illustrates the relationship between the acronyms defined

«abstract» **NVRAM Block**

**constraints** {exact composition depends on Mangement type} {handling depends on Block Management Type}

- Block Management Type:

**ROM Block**

**responsibilities** stored in ROM

«realize» «realize» «realize» «realize»

**Basic Storage Object**

**RAM Block**

**responsibilities** stored in RAM

«user data» **NV Data**

*Abbreviation: Description:*

MemHwA Memory Hardware Abstraction see also

in the table above:

**NV Block**

**responsibilities** stored in NV memory

**id Component Model**

9 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

[**[AUTOSAR\\_SRS\\_MEMHW](#page-31-2)**]

AUTOSAR CP R19-11

**Administrativ e Block**

**responsibilities** stored in RAM

10 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

The Non-Volatile RAM Manager (NVRAM Manager) manages the storage of data in

The NVRAM manager itself shall be hardware independent, all functionality which is directly accessing hardware, e.g. internal or external EEPROM, emulated EEPROM in internal or external flash, etc. is encapsulated in lower layers of the Basic SW. The NVRAM manager handles concurrent accesses to the non-volatile data and provides reliability mechanisms like checksum protection for single data elements. To be usable in all domains of an automotive system, the NVRAM manager needs to be highly scalable (e.g. define the number and size of request queues, support different

<span id="page-9-0"></span>**4 Functional Overview**

all kinds of non-volatile memory.

block management types, EEPROM Emulation, …).

SRS\_Mem\_00030, SRS\_Mem\_00129, SRS\_Mem\_08001, SRS\_Mem\_08010, SRS\_Mem\_08545, SRS\_Mem\_08546, SRS\_Mem\_08547, SRS\_Mem\_08550, SRS\_Mem\_08552, SRS\_Mem\_08553,

SRS\_Mem\_00034, SRS\_Mem\_08542,

SRS\_Mem\_00013, SRS\_Mem\_00016, SRS\_Mem\_00017, SRS\_Mem\_00136, SRS\_Mem\_00138, SRS\_Mem\_00139,

SRS\_Mem\_00034, SRS\_Mem\_08543,

SRS\_Mem\_00041, SRS\_Mem\_08001, SRS\_Mem\_08009, SRS\_Mem\_08528, SRS\_Mem\_08529, SRS\_Mem\_08531, SRS\_Mem\_08533, SRS\_Mem\_08534, SRS\_Mem\_08538, SRS\_Mem\_08543,

SRS\_Mem\_00027, SRS\_Mem\_08014, SRS\_Mem\_08533, SRS\_Mem\_08538,

SRS\_Mem\_08555, SRS\_Mem\_08556

SRS\_Mem\_00137, SRS\_Mem\_08540

SRS\_Mem\_08544, SRS\_Mem\_08554

SRS\_Mem\_08549, SRS\_Mem\_08560

SRS\_Mem\_08558

SRS\_Mem\_00125

SRS\_Mem\_00038

SRS\_Mem\_00011

SRS\_Mem\_08000

SRS\_Mem\_08558

SRS\_Mem\_08549

11 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Requirements Tracing**

RS\_BRF\_00129 AUTOSAR shall support

RS\_BRF\_01048 AUTOSAR module design

environment

layer modules

RS\_BRF\_01064 AUTOSAR BSW shall

RS\_BRF\_01076 AUTOSAR basic software

possible

ECUs

RS\_BRF\_01096 AUTOSAR shall support

RS\_BRF\_01416 AUTOSAR services shall

memory data

independent layer

memory hardware

execution of jobs

RS\_BRF\_01800 AUTOSAR non-volatile

RS\_BRF\_01808 AUTOSAR non-volatile

RS\_BRF\_01812 AUTOSAR non-volatile

RS\_BRF\_01816 AUTOSAR non-volatile

blocks

RS\_BRF\_01824 AUTOSAR non-volatile

and protection

data corruption detection

shall support modules to cooperate in a multitasking

provide callback functions in order to access upper

shall perform module local error recovery to the extent

start-up and shutdown of

support standardized handling of non-volatile

memory functionality shall be divided into a hardware dependent and

memory handling shall support different kinds of

memory functionality shall support the prioritization and asynchronous

memory functionality shall organize persistent data based on logical memory

memory functionality shall provide a mapping of nonvolatile memory into

**Requirement Description Satisfied by**

SRS\_Mem\_00018, SRS\_Mem\_00030, SRS\_Mem\_00127, SRS\_Mem\_00129, SRS\_Mem\_00135, SRS\_Mem\_08010, SRS\_Mem\_08011, SRS\_Mem\_08015, SRS\_Mem\_08535, SRS\_Mem\_08541, SRS\_Mem\_08546, SRS\_Mem\_08547, SRS\_Mem\_08548, SRS\_Mem\_08552,

SRS\_Mem\_00018, SRS\_Mem\_08529, SRS\_Mem\_08531, SRS\_Mem\_08548,

SRS\_Mem\_08007, SRS\_Mem\_08531

SRS\_Mem\_08553, SRS\_Mem\_08556

SRS\_Mem\_08551, SRS\_Mem\_08554

12 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

random access memory

memory shall handle logical memory blocks independent of its physical

memory functionality shall secure integrity of memory

memory functionality shall provide mechanisms to enhance hardware

RS\_BRF\_01832 AUTOSAR non-volatile

address

blocks

RS\_BRF\_01840 AUTOSAR non-volatile

RS\_BRF\_01848 AUTOSAR non-volatile

reliability

13 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.1.1 [SRS\_Mem\_00041] Each application shall be enabled to declare the** 

*Description:* By use of configuration techniques each application shall be enabled to

**6.1.1.2 [SRS\_Mem\_08534] The NVRAM manager shall support two classes** 

*Description:* The NVRAM manager shall support two classes of RAM data blocks. These

NVRAM block during configuration time

*Use Case:* 1) Some NVRAM blocks are not frequently used and their data need not to

block during runtime

mutual exclusive.

NV data.

declare the memory requirements at configuration time. This information shall be useable to assign memory areas and to generate the appropriate interfaces. Wrong memory assignments and conflicts in requirements (sufficient memory not available) shall be detected at configuration time.

RAM data blocks are mandatory for data exchange between the NVRAM Manager and SW-Components. They have to be provided by the SW-Components or BSW modules. The assignment to a special NVRAM block

permanent, i.e. the RAM data block is assigned to exactly one

temporary, i.e. the RAM data block can be assigned to any NVRAM

be permanently available in RAM. For example, an application wants to use one RAM block shared for all its NVRAM blocks, which are used

2) Diagnostic service wants to read out data from NV that is used by some application, without endangering application's RAM block. It uses one RAM block (must be large enough) to read out any requested block of

**memory requirements at configuration time**

*Rationale:* Realization of higher reliability, interoperability

<span id="page-12-0"></span>**6 Requirements Specification**

<span id="page-12-1"></span>**6.1 Functional Requirements**

<span id="page-12-2"></span>**6.1.1 Configuration**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**of RAM data blocks**

can be:

*Rationale:* Reduce RAM consumption.

*Type:* Valid

⌋(RS\_BRF\_01816)

⌈

⌈

14 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

*Description:* The NVRAM manager shall allow the configuration of dataset Block

**6.1.1.5 [SRS\_Mem\_08531] The NVRAM manager shall allow the** 

**6.1.1.3 [SRS\_Mem\_08528] The NVRAM manager shall allow the configuration** 

*Description:* The NVRAM manager shall allow the configuration of native Block

ROM configurable ROM defaults.

**6.1.1.4 [SRS\_Mem\_08529] The NVRAM manager shall allow the** 

*Description:* The NVRAM manager shall allow the configuration of redundant Block

A native NVRAM block shall provide a basic storage of data and

A redundant NVRAM Block shall be transparent to application, and it shall be

Note: Redundancy does not necessarily mean double (or multiple)

management type. Such NVRAM block shall provide a configurable number

A redundant NVRAM Block shall be configurable to include default values.

able to provide data in case of inconsistencies (e.g. incomplete write).

**of native Block management types**

management types.

*Use Case:* Regular NVRAM data without special requirements. *Dependencies:* [SRS\_LIBS\_08534] Classes of RAM data blocks

**configuration of redundant Block management types**

management types.

storage.

*Use Case:* For saving safety relevant data (e.g. immobilization data)

**configuration of dataset Block management type**

*Dependencies:* [SRS\_Mem\_00038] Treatable errors shall not affect the application [SRS\_Mem\_00129] Automatic data repair [SRS\_LIBS\_08534] Classes of RAM data blocks

*Rationale:* Safety, enhanced data availability, integrity

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01816, RS\_BRF\_01848)

⌋(RS\_BRF\_01816)

*Rationale:* Basic block type

⌋(RS\_BRF\_01816)

⌈

⌈

⌈

A dataset NVRAM Block shall be configurable to include default

Depending on the car variant, the corresponding data set in NVRAM or ROM

One of these levels shall be "immediate", for those blocks

Write protection on: data given to the ECU from outside (e.g. EOL data,

15 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

*Description:* The NVRAM manager shall have a configuration identifier that is a unique

**6.1.1.8 [SRS\_Mem\_00135] The NVRAM manager shall have an unique** 

of selectable elements in NV.

*Rationale:* Make runtime selection of different datasets in ROM/NVRAM possible. *Use Case:* One ECU is used within several models/country variants of a car.

[SRS\_LIBS\_08534] Classes of RAM data blocks

**6.1.1.6 [SRS\_Mem\_08543] The priority of each NVRAM block shall be** 

*Description:* The priority of each NVRAM block shall be statically configurable (pre-

**6.1.1.7 [SRS\_Mem\_08009] The NVRAM Manager shall allow a static** 

*Description:* The NVRAM Manager shall allow a static configuration of a default write

*Use Case:* Write protection off: data generated by the application itself (e.g. adaptive

protection (on/off) for each NVRAM block.

**configuration of a default write protection (on/off) for each NVRAM** 

compile time) in different levels.

[SRS\_Mem\_08542] shall apply.

*Use Case:* Writing of crash data and writing of regular data *Dependencies:* [SRS\_Mem\_08542] Job order prioritization

data, error memory)

variant coding, parameters) *Dependencies:* [SRS\_Mem\_00127] Write protect/unprotect function

values.

is selected. *Dependencies:* [SRS\_Mem\_08007] Selection of datasets

⌋(RS\_BRF\_01816, RS\_BRF\_01848, RS\_BRF\_01832)

**statically configurable in different levels**

*Supporting Material:* --

*Type:* Valid

*Rationale:* Flexibility

⌋(RS\_BRF\_01816, RS\_BRF\_01812)

*Rationale:* Some data are read-only

**configuration identifier** 

*Supporting Material:* --

**block**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01816)

⌈

⌈

⌈

property of the non-volatile memory configuration. The ID can be either statically assigned to the configuration or it can be calculated from the configuration properties. The ID must be changed if the block configuration changes, i.e. if a block is added or removed, or if its size or type is changed. The ID shall be stored separately and shall be used to determine the validity

the application software. There must be a way to know if the contents of the

RAM data blocks with ROM defaults, after a software update. This shall be

are initialized with (new) ROM defaults, except immobilizer data, which shall

The mechanism shall be robust during production (e.g. power-off).

NVRAM match the configuration expected by the application.

*Rationale:* The NVRAM data configuration may change between different versions of

**6.1.1.9 [SRS\_Mem\_08549] The NVRAM manager shall provide functionality to automatically initialize RAM data blocks after a software update**

*Description:* The NVRAM manager shall provide functionality to automatically initialize

*Use Case:* After ECU reprogramming (mismatch of Configuration IDs) NVRAM blocks

**6.1.1.10 [SRS\_Mem\_00125] For each block a notification shall be** 

*Description:* For each block a notification shall be configurable (which is initiated at

completion of read/write jobs).

*Rationale:* Flexibility, integration with application software

**access multiple non-volatile memory devices**

The whole functionality shall be statically configurable. *Rationale:* Flexibility. So there is no need to update the NV memory during ECU

configurable per NVRAM block.

reprogramming.

not be updated. *Dependencies:* [SRS\_Mem\_00135] NVRAM configuration ID

of the NVRAM contents.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**configurable**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01064)

⌋(RS\_BRF\_01816, RS\_BRF\_01824)

⌋(RS\_BRF\_01840)

⌈

⌈

⌈

16 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.1.11 [SRS\_Mem\_08000] The NVRAM manager shall be able to** 

*Description:* The NVRAM manager shall be able to access multiple non-volatile memory

*Use Case:* Multiple Non-volatile memories in one ECU, e.g. external EEPROM and

**6.1.1.12 [SRS\_Mem\_08001] The NVRAM manager shall have a configurable** 

*Description:* The NVRAM manager shall have a configurable consistency check for each

*Use Case:* Data that are read or written can be checked immediately by checksum

[BSW023] Detection of incomplete write operations

**6.1.1.13 [SRS\_Mem\_08551] The maximum number of retries in case of an** 

**Description:** For read and write operations of the NVRAM manager, the maximum

**6.1.1.14 [SRS\_Mem\_08552] The NVRAM manager shall provide a** 

*Description:* The NVRAM manager shall provide a configurable verification of the unique block identifier when reading an NVRAM block.

**configurable verification of the unique block identifier**

*Rationale:* Protection against misaddressing of blocks if required *Use Case:* Hardware addressing error can be detected if required *Dependencies:* [SRS\_Mem\_08555] Verification of unique block identifier

number of retries in case of an error shall be separately configurable.

EEPROM Emulation in internal flash

*Dependencies:* [SRS\_Mem\_00011] (Memory) hardware independence

*Rationale:* Flexibility, integration with application software

**consistency check for each block**

block.

**error shall be separately configurable**

**Rationale:** Recover from temporary error situation

**Use Case:** Reading and writing of data under error conditions. **Dependencies:** [SRS\_Mem\_08554] Retrying of read and write operations

*Rationale:* Consistency check might not be used for all blocks

recalculation and comparison. *Dependencies:* [SRS\_Mem\_00030] Consistency/integrity check of data

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**Type:** Valid

**Supporting Material:** --

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

⌋(RS\_BRF\_01848)

⌋(RS\_BRF\_01816, RS\_BRF\_00129)

⌋(RS\_BRF\_01808)

⌈

⌈

⌈

devices. The non-volatile memory devices can be of different type.

17 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

18 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.1.15 [SRS\_Mem\_08553] The NVRAM manager shall provide a** 

*Description:* The NVRAM manager shall provide a configurable write verification of data

verification shall be configurable per NVRAM block.

**6.1.1.16 [SRS\_Mem\_08538] It shall be statically configurable which** 

*Description:* It shall be statically configurable which blocks are loaded automatically

*Use Case:* Load only those blocks needed to start communication via CAN within strict

*Supporting Material:* Only applicable for NVRAM Blocks configured with permanent RAM Blocks

**6.1.1.17 [SRS\_Mem\_08546] It shall be possible to protect permanent** 

*Description:* For each NVRAM block with permanent RAM data block it shall be a

*Rationale:* In case of resets due to voltage drops the RAM content might remain valid. This cannot be detected (or guaranteed) by all platforms.

*Use Case:* A currently moving sun-roof control can neither be fed with outdated position

*Dependencies:* [SRS\_Mem\_08545] Validation of RAM data and update of integrity

loose the position on every voltage drop.

configurable option to enforce mechanisms increasing integrity of RAM data

It increases robustness, if the most recent data (from RAM) can be delivered

data after a reset occurred (see [SRS\_Mem\_08011]) nor it is acceptable to

during startup of the NVRAM manager.

**blocks are loaded automatically during startup of the NVRAM manager**

by reading again the previously written data and comparing it. Write

**configurable write verification of data** 

*Rationale:* Verification of correctly stored data if required *Use Case:* Hardware write errors can be detected if required *Dependencies:* [SRS\_Mem\_08556] Write verification for data

*Rationale:* Allow flexibility – what is loaded during start-up

timing constraints.

SRS\_LIBS\_08534

**RAM data blocks against data loss due to reset**

in case of resets.

at startup.

information

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

*Dependencies:*

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

⌋(RS\_BRF\_01816, RS\_BRF\_01824)

**6.1.1.18 [SRS\_Mem\_08560] Each NVRAM block shall be configurable** 

*Description:* Each NVRAM block shall be configurable for shared access.

*Rationale:* This is on a block-by-block basis to keep memory consumption low.

**6.1.2.1 [SRS\_Mem\_08533] The NVRAM manager shall provide a service to** 

*Description:* The NVRAM manager shall provide a service to check and load those

before the application is running.

*Use Case:* ECU Start-up: provide NV data for application. *Dependencies:* [SRS\_LIBS\_08534] Classes of RAM data blocks

during start-up

other way round.

*Rationale:* The application needs RAM blocks with valid data after ECU start-up.

Note: Only NVRAM manager shall access non-volatile memory. All other software shall exclusively use NVRAM manager to access data in non-volatile memory. However, this is not a requirement on Memory Services but on the usage. Therefore, the former requirement [BSW176] ("Only access non-volatile memory via NVRAM

**6.1.3.1 [SRS\_Mem\_00027] The NVRAM manager shall provide an implicit way of accessing blocks in the NVRAM and in the shared memory (RAM).**

*Description:* The NVRAM manager only provides an implicit way of accessing blocks in

**check and load those NVRAM blocks, configured to have a permanent** 

NVRAM blocks, configured to have a permanent RAM data block to RAM.

This service has to be called by the ECU state manager once during start-up

[SRS\_Mem\_08538] Static configuration of NVRAM blocks being loaded

the NVRAM and in the shared memory (RAM). This means, the NVRAM manager copies one or more blocks from NV memory to RAM block(s) and

**for shared access**

**RAM data block to RAM**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**6.1.3 Normal Operation**

manager") has been removed.

*Type:* Valid

<span id="page-18-1"></span>⌋(RS\_BRF\_01816, RS\_BRF\_01824)

<span id="page-18-0"></span>⌋(RS\_BRF\_01816)

**6.1.2 Initialization**

*Dependencies:*

⌈

⌈

⌈

19 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

Explicit read and write access of variables inside a RAM block has to be

provided by application (access macro ...).

**6.1.3.2 [SRS\_Mem\_08014] The NVRAM manager shall allow a non-continuous RAM block allocation in the global RAM area**

*Description:* RAM block allocation can be defined as not continuous in the global RAM

*Use Case:* Each RAM block can be allocated without address constraint in the global

**6.1.3.3 [SRS\_Mem\_00013] The NVRAM manager shall provide a mechanism to** 

*Description:* The NVRAM manager shall provide a mechanism to handle multiple, concurrent read / write orders, e.g. queuing.

*Rationale:* The NVRAM manager handles all accesses to NVRAM in the entire SW

are buffered, not the data to be written!

Implementation requirement: if queuing is used, only the read / write orders

system. Therefore concurrent accesses are most likely to occur. The NVRAM manager must process these parallel accesses in a serial manner

with an NVRAM block from the non-volatile memory. The NVRAM block is

**handle multiple, concurrent read / write requests**

due to resource restrictions.

*Rationale:* Basic functionality of NVRAM manager

area

RAM area

*Use Case:* Accessing of parameters

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**memory**

*Type:* Valid

⌋(RS\_BRF\_01416)

⌋(RS\_BRF\_01824)

⌋(RS\_BRF\_01824)

⌈

⌈

⌈

20 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

referenced by a unique identifier.

*Description:* The NVRAM manager shall provide functionality to read out data associated

**6.1.3.4 [SRS\_Mem\_00016] The NVRAM manager shall provide functionality** 

**to read out data associated with an NVRAM block from the non-volatile** 

The NVRAM data is copied into the corresponding RAM block.

The availability of this service shall be configurable.

**6.1.3.5 [SRS\_Mem\_00017] The NVRAM manager shall provide functionality** 

*Description:* The NVRAM manager shall provide functionality to store data associated

The availability of this service shall be configurable.

**6.1.3.6 [SRS\_Mem\_08554] The NVRAM manager shall retry read and write** 

**Description:** The NVRAM manager shall retry read and write operations on NVRAM

**Use Case:** An electromagnetic pulse has altered the data just read and checksum

**Dependencies:** [SRS\_Mem\_08551] Configuration of maximum read and write retries

**operations on NVRAM blocks if they have not succeeded up to a** 

blocks if they have not succeeded up to a configurable number of times.

check has therefore failed. Reading again the data recovers from this error

*Use Case:* Non volatile storage of data before ECU power supply is switched off

referenced by a unique identifier.

**to store data associated with an NVRAM block in the non-volatile** 

with an NVRAM block in the non-volatile memory. The NVRAM block is

The data is copied from RAM block into the corresponding NV block.

*Rationale:* Basic functionality of NVRAM manager *Use Case:* Reading of application data from NV.

*Rationale:* Basic functionality of NVRAM manager

**configurable number of times**

**Rationale:** Recover from temporary error situation

situation.

**accepted write request will be processed**

processed.

*Dependencies:* -- *Supporting Material:* --

**memory**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**Type:** Valid

**Supporting Material:** --

*Type:* Valid

⌋(RS\_BRF\_01416, RS\_BRF\_01848)

⌋(RS\_BRF\_01416)

⌋(RS\_BRF\_01416)

⌈

⌈

⌈

21 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

*Description:* The NVRAM manager shall guarantee that an accepted write request will be

**6.1.3.7 [SRS\_Mem\_08541] The NVRAM manager shall guarantee that an** 

22 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.3.10 [SRS\_Mem\_08547] The NVRAM Manager shall be able to distinguish between explicitly invalidated and inconsistent data**

*Description:* The NVRAM Manager shall be able to distinguish between explicitly

*Rationale:* Explicitly invalidated (or even blank) data blocks shall not denote an error

*Use Case:* If the NVRAM manager detects inconsistent data, e.g. due to an aborted

invalidated and inconsistent data.

condition to be reported to the DEM.

*Rationale:* An application issuing a write request expects the data to be written.

*Dependencies:* [SRS\_Mem\_00017],[SRS\_Mem\_08535],[SRS\_Mem\_08540],

[SRS\_Mem\_08542]

*Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Use Case:* Radio factory settings

configurable.

*Use Case:* Calibration data cannot be provided by constant data.

⌋(RS\_BRF\_01840, RS\_BRF\_01848)

**the application**

*Type:* Valid

*Rationale:* Flexibility

⌋(RS\_BRF\_01840, RS\_BRF\_01848)

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01840)

⌈

⌈

⌈

*Use Case:* 1) Queued write jobs originating from the application shall not be influenced by the shutdown process or it's cancellation.

**6.1.3.8 [SRS\_Mem\_00018] The NVRAM manager shall provide functionality to restore an NVRAM block's associated data from ROM defaults**

*Description:* The NVRAM manager shall provide functionality to restore an NVRAM block's associated data from ROM defaults.

The availability of this service shall be configurable.

**6.1.3.9 [SRS\_Mem\_08548] The NVRAM Manager shall request default data from** 

*Description:* If there is no ROM Block available at configuration time, the NVRAM

Manager shall request default data from the application. This shall be

write operation or CRC error, it shall report an error. On invalidated data, no

2) On a minor crash the ECU remains operational, the NVRAM Manager shall behave like without this crash. Therefore the request for writing

corresponding crash data shall not abort any accepted write job.

23 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.3.13 [SRS\_Mem\_08011] The NVRAM manager shall provide a service to invalidate a block of data in the non-volatile memory**

error will be reported.

*Rationale:* Write cycle reduction, speed-up shutdown.

*Supporting Material:* SRS\_MemHwAb\_14014, SRS\_MemHwAb\_14015, SRS\_MemHwAb\_14016

**6.1.3.11 [SRS\_Mem\_08550] The NVRAM Manager shall provide a service for marking permanent RAM data blocks as modified/unmodified**

*Description:* The NVRAM Manager shall provide a service for marking permanent RAM

The availability of this service shall be configurable.

*Use Case:* Application knows best when to write back data to NV memory. Using this

due to underlying HW (providing pre-erased memory).

marked as modified shall be saved to NV.

*Dependencies:* [SRS\_Mem\_08546] Protection of RAM data blocks against data loss.

**6.1.3.12 [SRS\_Mem\_08545] The NVRAM Manager shall provide a** 

*Description:* The NVRAM Manager shall provide a service for marking the permanent RAM data block of an NVRAM block valid.

The availability of this service shall be configurable.

*Use Case:* A failure on Read may result in invalid RAM content. This content shall not

rather than reload old data from NV.

*Dependencies:* [SRS\_Mem\_08546] Protection of RAM data blocks against data loss

be saved to NV memory.

**service for marking the permanent RAM data block of an NVRAM block** 

Additionally this service shall update integrity information, if configured.

On start-up increase the possibility to use the most recent data in RAM,

In this case the application is responsible to handle this condition, by

presenting data and invoking this service to mark them as valid.

data blocks as modified/unmodified. On shutdown only data that have been

will reduce the number of required write cycles, and thus the need for walking blocks and NV memory consumption, as well as speed up shutdown operation due to possibly slow write because of significant overhead

*Dependencies:* [

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_00129)

**valid**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_00129)

*Rationale:* Save only valid data to NV.

⌈

⌈

⌈

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

*Description:* The NVRAM manager shall provide a service to invalidate a block of data in

The availability of this service shall be configurable.

*Use Case:* The position of a sunroof (incremental motor position) has to be saved to an

sunroof this position has to be marked as invalid.

**6.1.3.14 [SRS\_Mem\_08544] The NVRAM manager shall provide a service to erase the NV block(s) associated with an NVRAM block**

*Description:* The NVRAM manager shall provide a service to erase the NV block(s)

The availability of this service shall be configurable.

*Use Case:* Writing of crash data: no delay due to erase-before-write, therefore pre-

service). This cannot be done automatically.

**6.1.3.15 [SRS\_Mem\_08007] The NVRAM manager shall provide a** 

*Description:* The NVRAM manager shall provide a service for the selection of valid

NVRAM) to the corresponding RAM block. *Rationale:* Make runtime selection of different datasets in ROM/NVRAM possible. *Use Case:* One ECU is used within several models/country variants of a car.

*Rationale:* Avoid loading of outdated data, especially position information.

open) or in a serious injury.

unique identifier.

*Rationale:* Explicit erase to support the use cases listed below.

**service for the selection of valid dataset NV blocks**

is selected.

**prioritization for job processing order**

*Supporting Material:* --BSW08006 , Block management type--dataset

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01832)

⌋(RS\_BRF\_01416)

⌋(RS\_BRF\_01840)

⌈

⌈

⌈

the non-volatile memory. The block is referenced by a unique identifier.

NVRAM block after each movement. Before every new movement of the

Otherwise a reset during sunroof operation would cause an invalid sunroof position (because the old position from NVRAM is loaded). This could result in a damage of the sunroof mechanics (when crashing to end position slide

associated with an NVRAM block. The NVRAM block is referenced by a

erase NV block must be done at application-defined point (e.g. via diagnostic

dataset NV blocks. This service shall associate a dataset number (ROM or

Depending on the car variant, the corresponding data set in NVRAM or ROM

24 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.3.16 [SRS\_Mem\_08542] The NVRAM manager shall provide a** 

25 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

EOL (end of line)/diagnostic services

The availability of this service shall be configurable *Rationale:* Some data blocks are not to be changed by the application, only by special

*Description:* The NVRAM manager shall provide a prioritization for job processing order.

*Rationale:* Some data must be written faster than other. Therefore processing them

**6.1.3.17 [SRS\_Mem\_00020] The NVRAM manager shall provide** 

*Description:* The NVRAM manager shall provide functionality to read out the status of

*Rationale:* The NVRAM manager shall support a variety of non-volatile memory

**6.1.3.18 [SRS\_Mem\_00127] The NVRAM manager shall allow** 

*Description:* The NVRAM manager shall allow enabling/disabling a write protection for

each NVRAM block individually.

without restrictions.

initial write protection.

*Use Case:* Coding data, EOL (end of line) data.

**enabling/disabling a write protection for each NVRAM block individually**

**functionality to read out the status of read/write operations**

Immediate data shall preempt a running lower priority operation.

Priority based data saving like NVRAM Manager of SiemensVDO

level shall be executed in FIFO order.

FIFO order.

*Dependencies:* [SRS\_Mem\_08543] ,[SRS\_Mem\_08541]

*Use Case:* Writing of crash data

shall take precedence.

read/write operations.

operations.

*Use Case:* Read/write of serial EEPROM

The highest priority job shall be processed first; jobs with the same priority

This prioritization shall be configurable. If disabled, jobs shall be executed in

devices. The access time of some devices is long in comparison to the realtime requirements of the ECU. Therefore the NVRAM manager shall provide asynchronous API with a functionality to determine the current status of

The data area of RAM block of write-protected blocks can be changed

If an NV block is protected, further write access jobs for this block are rejected. NVRAM blocks with enabled write protection cannot be saved to NV memory. After reset, the write protection shall be set according to the

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01048)

⌈

⌋()

⌈

26 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**Dependencies:** [SRS\_Mem\_08553] Configuration of write verification for data

*Dependencies:* [SRS\_Mem\_08009] Default write protection of blocks

**6.1.3.19 [SRS\_Mem\_00030] The NVRAM manager shall implement** 

*Description:* The NVRAM manager shall implement mechanisms for consistency/integrity

access bytes (valid/invalid) can be used.

**6.1.3.20 [SRS\_Mem\_08555] The NVRAM manager shall provide** 

**Description:** The NVRAM manager shall provide mechanisms for static verification of the block identifier when reading an NVRAM block.

**6.1.3.21 [SRS\_Mem\_08556] The NVRAM manager shall provide a** 

**Description:** The NVRAM manager shall provide a mechanism for verification of the written block data by again reading and comparing it.

**mechanism for verification of the written block data by again reading** 

**mechanisms for static verification of the block identifier when reading** 

*Dependencies:* [SRS\_Mem\_08001] Configuration of consistency check of data

checks of data saved in NVRAM during operations even in case of asynchronous reset or power loss. Bit-flipping shall be covered as well.

Implementation hint: Checksums are one possibility; additionally write

**mechanisms for consistency/integrity checks of data saved in NVRAM**

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Rationale:* Detection of errors.

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

**an NVRAM block**

**and comparing it**

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

**Type:** Valid

**Supporting Material:** --

**Type:** Valid

**Supporting Material:** --

⌋(RS\_BRF\_00129)

*Use Case:* Signatures for the detection of Bit-flipping.

**Rationale:** Protection against misaddressing of blocks **Use Case:** Hardware addressing error can be detected

**Rationale:** Protection against wrongly written data **Use Case:** Hardware write errors can be detected

**Dependencies:** [SRS\_Mem\_00030] Consistency/integrity check of data

⌋(RS\_BRF\_01840)

⌈

⌈

⌈

27 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.3.22 [SRS\_Mem\_00034] Write accesses of the NVRAM manager to** 

*Description:* Write accesses of the NVRAM manager to persistent memory shall be

*Rationale:* The write access of some types of memories is by order of magnitude slower

**6.1.3.23 [SRS\_Mem\_08558] The NVRAM manager shall provide a** 

**Description:** The NVRAM manager shall provide a mechanism to remove all unprocessed

**Rationale:** A request originating from a partition (for example, from a SW-C belonging to

**6.1.3.24 [SRS\_Mem\_00136] The NVRAM manager shall provide** 

*Description:* The NVRAM manager shall provide functionality for determining updates of

referenced by a unique identifier.

*Rationale:* Determining updates of non-volatile data in RAM Blocks.

*Use Case:* Avoid superfluous storing operations.

**functionality for determining updates of data associated with an** 

requests associated with a NVRAM block

**Use Case:** Dealing with termination and restart of partitions.

**mechanism to remove all unprocessed requests associated with a** 

consistency must not be endangered.

compared to processor register accesses.

**of the ECU**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Use Case:* EEPROM write accesses.

⌋(RS\_BRF\_01048, RS\_BRF\_01812)

**NVRAM block**

**Type:** Valid

**Dependencies:** -- **Supporting Material:** --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋**(**RS\_BRF\_01416**)**

⌋(RS\_BRF\_01048, RS\_BRF\_01812)

**NVRAM Block during runtime**

⌈

⌈

⌈

**persistent memory shall be executed quasi-parallel to normal operation** 

executed quasi-parallel (concurrent) to normal operation of the ECU. Data

that partition) prior to the termination and subsequent restart of that partition should not be processed (and therefore no completion should be reported).

data associated with an NVRAM Block during runtime. The NVRAM Block is

This functionality will allow skipping write operations to NV memory in case

the RAM Block was not updated since last read or write operation.

The availability of this functionality shall be configurable.

28 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

*Description:* The NVRAM manager shall provide a function, which triggers update of

**6.1.4.1 [SRS\_Mem\_08535] The NVRAM manager shall provide a function,** 

**which triggers update of integrity information and saving of RAM data** 

**6.1.3.25 [SRS\_Mem\_00138] The NVRAM manager shall provide a function** 

*Description:* There shall be a multiblock operation available which does the following on

*Rationale:* Don't let the application or separately managed factory procedures do the

*Description:* Larger blocks with delta update only on the changed fragments shall be

*Rationale:* The fragmentation to equal blocks together with a delta update of only

*Use Case:* Big data collections with only local updates (e.g. log of driving cycle statistics

(2) clearing NV memory at development time

(3) Re-initialization via tester access

**6.1.3.26 [SRS\_Mem\_00139] Large block support with delta update**

(2) write these contents back to the NV memory media.

**and on NV memory**

initialization.

entire job.

supported.

saving write cycles).

over the last 100 cycles).

*Use Case:* (1) Factory (re-) initialization

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Dependencies:* -- *Supporting Material:* --

<span id="page-27-0"></span>**6.1.4 Shutdown Operation**

*Type:* Valid

**blocks to NV memory**

⌋**(**RS\_BRF\_01416**)**

⌋**(**RS\_BRF\_01416**)**

⌈

⌈

⌈

**which triggers first or re-initialization of selected blocks both in RAM** 

selected blocks with permanent RAM resp. explicit synchronization: (1) perform explicit recovery from ROM block and/or initialization callback

If these selected blocks do not have a recovery data source (i.e. ROM block and/or initialization callback), invalidation of this NV block shall be performed instead of writing recovery data. In case of DATASET blocks, all NV block instances of this NvM block shall be invalidated if selected for first

changed blocks shall take care for a better flash utilization (especially for

integrity information (recalculate a checksum, e.g. CRC) and saving of RAM data blocks to NV memory. This function can only affect permanent RAM

data blocks because temporary RAM data blocks cannot be written back

This function has to be called by the ECU state manager once

This function can be called by a diagnostic service ('Save NVRAM')

NVRAM manager shall provide a function to abort those write jobs originating from the shutdown process. Those write requests in the queue originating from the application shall not be affected by this cancellation

This cancellation shall not be destructive, i.e. the NVRAM Block currently

NVRAM. During this job processing, the ECU wake-up condition occurs. The ECU has to be operable within the given time limits (e.g. 100ms). It is not acceptable that the NVRAM Manager finishes all write jobs which may take

This service has to be called by the ECU state manager once in the early

automatically, e.g. triggered by the ECU state manager.

Information:

*Rationale:* Don't let the application do the entire job. *Use Case:* ECU Shut-down: save NV data of application

**aborting the shutdown process** 

routine.

e.g. 800 ms.

**auto-validating NVRAM blocks**

blocks.

phase of ECU shutdown.

Block data is valid.

outs, power drops).

*Supporting Material:* [SRS\_LIBS\_08534] Classes of RAM data blocks

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01096)

⌋(RS\_BRF\_01840)

⌈

⌈

before shutdown

**6.1.4.2 [SRS\_Mem\_08540] The NVRAM manager shall provide a function for**

*Description:* If during an ECU shutdown an ECU wake-up condition is detected, the

*Rationale:* Allow fast reaction to wake-up condition during ECU shut down procedure. *Use Case:* ECU Shutdown: the NVRAM manager has started saving all RAM blocks to

**6.1.4.3 [SRS\_Mem\_00137] The NVRAM manager shall provide a service for** 

*Description:* The NVRAM manager shall provide a service for auto-validating NVRAM

The availability of this service shall be configurable. *Rationale:* Avoid recovery of a RAM Block with ROM default data in case the RAM

*Use Case:* ECU Shut-down: normal shutdown cannot be completed (e.g. due to time

being written shall be completed.

29 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

30 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.5.1 [SRS\_Mem\_00038] Treatable errors shall not affect other software** 

*Description:* The NVRAM manager shall not report treatable (healable or recoverable)

*Rationale:* Separation of concerns, avoidance of unnecessary degradation of

*Use Case:* Data is saved redundantly (within two identical blocks). If a data corruption is

**6.1.5.2 [SRS\_Mem\_00129] The NVRAM manager shall repair data in blocks of** 

*Description:* The NVRAM manager shall repair data in blocks of management type

**6.1.5.3 [SRS\_Mem\_08010] The NVRAM manager shall copy the ROM default** 

*Description:* If the NVRAM manager cannot read data from NV into RAM, it shall copy the

*Use Case:* The calibration data set is damaged. A default calibration data set is loaded.

**data to the data area of the corresponding RAM block if it can not read** 

ROM default data to the data area of the corresponding RAM block.

detected in one block, the contents of the redundant block are used. The

'NVRAM redundant' if a data corruption is detected and valid data can be derived. The number of repair cycles shall be limited in order to avoid infinite

errors to other software components.

application is not affected.

*Supporting Material:* SRS\_LIBS\_08529 Block management type-- redundant

*Use Case:* Data corruption (bit flipping) in a redundant NVRAM block

*Supporting Material:* SRS\_LIBS\_08529 Block management type --redundant

functionality

*Dependencies:* [SRS\_Mem\_00129] Automatic data repair

**management type 'NVRAM redundant'**

loops.

*Supporting Material:* --

**6.1.5 Fault Operation**

**components** 

*Type:* Valid

⌋(RS\_BRF\_01076)

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Rationale:* Robustness

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

*Rationale:* Robustness

⌋(RS\_BRF\_01840, RS\_BRF\_00129)

**data from NV into RAM**

*Supporting Material:* See all Blocks management type

<span id="page-29-0"></span>⌋ (RS\_BRF\_01096)

⌈

⌈

⌈

31 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

**6.1.5.4 [SRS\_Mem\_08015] Some of the NV Blocks in the NVRAM shall** 

*Description:* After ECU reprogramming some NVRAM data has to be kept secure.

**6.2.1.1 [SRS\_Mem\_00011] The NVRAM manager shall be independent from** 

*Description:* Existing (standardized) interfaces shall be used by NVRAM-Manager to

*Rationale:* Portability, reusability, hardware cost reduction by flexible usage of memory

*Rationale:* Immobilizer code or vehicle identification number

Note: This is a requirement on configuration / bootloader.

<span id="page-30-0"></span>**6.2 Non-Functional Requirements (Qualities)**

**its underlying memory hardware.**

devices

memory hardware.

**initialization**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

<span id="page-30-1"></span>**6.2.1 Hardware independence**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

<span id="page-30-2"></span>⌋( RS\_BRF\_01800)

**6.2.2 Usability**

⌋(RS\_BRF\_01840)

⌈

⌈

**never be erased nor be replaced with the default ROM data after first** 

This means that some of the NV Blocks in the NVRAM should never be erased nor be replaced with the default ROM data after first initialization.

access the underlying memory hardware. The interfaces shall abstract the

32 of 32 Document ID 7: AUTOSAR\_SRS\_MemoryServices - AUTOSAR confidential -

<span id="page-31-0"></span>**7 References**

<span id="page-31-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

**[AUTOSAR\_SW\_ARCH]** Layered Software Architecture

**[AUTOSAR\_BASIC\_SW]** List of Basic Software Modules

<span id="page-31-2"></span>**[AUTOSAR\_SRS\_MEMHW**] Requirements on Memory Hardware Abstraction Layer

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SRS\_MemoryHWAbstractionLayer.pdf

**[TPS\_STDT\_0078]**SoftwareComponentTemplate AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf