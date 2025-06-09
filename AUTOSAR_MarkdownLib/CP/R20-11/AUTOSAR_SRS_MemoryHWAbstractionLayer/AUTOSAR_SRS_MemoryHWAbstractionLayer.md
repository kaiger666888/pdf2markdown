No content changes

Hardware Abstraction Layer

No content changes

Final to published

Editorial changes

Editorial changes

chapter

features

features

Editorial changes

Changed Document Status from

Added Requirements Tracing

Requirements linked to BSW

Requirements linked to BSW

1 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**Document Change History**

**Document Title** Requirements on Memory

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 116

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Layer

formal rework for requirements

TPS\_STDT\_00078

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Small layout adaptations made

requirements reworked according to

requirements linked to BSW & RTE

tracing

features

extended

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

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

3 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

**Memory Hardware Abstraction:: EEPROM Abstraction**

**Memory Driv ers:: EEPROM Driv er**

This document specifies requirements on the modules making up the Memory Hardware Abstraction Layer (MemHwA). The picture below shows the architecture

**Memory Hardware Abstraction::Memory Abstraction Interface**

<span id="page-4-0"></span>**1 Scope of Document**

**id Component Model**

**NVRAM Manager**

**Memory Hardware Abstraction**

**Memory Hardware Abstraction:: Flash EEPROM Emulation**

**Memory Driv ers:: Flash Driv er**

and context of this Memory Hardware Abstraction Layer.

5 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

<span id="page-4-1"></span>**Figure 1: Components and Interfaces of the Memory Hardware Abstraction Layer**

**Memory Driv ers:: Vendor Specific Library**

The EEPROM Abstraction (EA) module shall abstract from the addressing scheme of the underlying EEPROM driver and provide a uniform addressing scheme. Also it shall allow for a configurable, "virtually unlimited" number of erase-write-cycles. Thus the upper layer (the NVRAM manager) needs not be changed if the underlying

The Flash EEPROM Emulation (FEE) module shall abstract from the addressing scheme of the underlying flash driver and provide a uniform addressing scheme and a configurable, "virtually unlimited" number of erase-write-cycles. Thus the upper layer (the NVRAM manager) needs not be changed if the underlying flash driver and

EEPROM driver and device is changed.

**Memory Driv ers**

device is changed.

Layer

The driver interface layers (EEPROM and flash interface) have been skipped in order to allow for an efficient implementation of the memory abstraction modules (FEE and EA modules). The FEE and EA directly interface to the underlying memory drivers. The requirements set forth for those interface layers shall instead apply to the

The Memory Abstraction Interface (MemIf) shall replace the driver interface layers (EEPROM and flash interface) and allow the NVRAM manager to access several

Instead of the combination of FEE / flash driver and / or EA / EEPROM driver, a vendor specific library might be used that provides the same functionality and API as those memory abstraction modules. The internals of such a library are of no concern as long as the functionality and API are supported. In case the vendor library replaces all needed FEE and EA modules, the Memory Abstraction Interface shall

memory abstraction interface.

only be a bunch of macros.

memory abstraction modules (FEE and EA modules).

6 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

<span id="page-6-0"></span>**2 How to read this document**

<span id="page-6-1"></span>**2.1 Conventions used**

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

specified in [5].

any behavior described with this label.

7 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

The representation of requirements in AUTOSAR documents follows the table

Layer

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-7-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

Acronyms and abbreviations that have a local scope are not contained in the

(Logical) Block Continuous area of memory that can be individually addressed by the module user

As this is a document from professionals for professionals, all other terms are

(i.e. for read / write / erase / compare operations). The block size is statically

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

*Description:*

FEE Flash EEPROM Emulation EA EEPROM Abstraction Layer MemIf Memory Abstraction Interface

expected to be known.

*Acronyms / abbreviations*

AUTOSAR glossary. These must appear in a local glossary.

configurable (pre-compile time).

Page Smallest amount of memory that can be written in one pass. Sector Smallest amount of memory that can be erased in one pass.

9 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

<span id="page-9-0"></span>**4 Functional Overview**

<span id="page-9-1"></span>**4.1 EEPROM Abstraction Layer** 

same functionality as an EEPROM driver.

<span id="page-9-2"></span>**4.2 Flash EEPROM Emulation**

<span id="page-9-3"></span>**4.3 Memory Abstraction Interface**

on a uniform linear address space.

10 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

The EEPROM Abstraction Layer (EA) shall extend the EEPROM driver such that it provides upper layers with a virtual segmentation on a linear address space and a "virtually limitless" number of erase / write cycles. Apart from that it shall provide the

The Flash EEPROM Emulation (FEE) shall emulate the behavior of the EEPROM Abstraction Layer on flash memory technology. Thus it shall have the same functional scope and API as the EEPROM Abstraction Layer and allow for a similar

The Memory Abstraction Interface (MemIf) shall abstract from the number of underlying FEE or EA modules and provide upper layers with a virtual segmentation

configuration based on that of the underlying flash driver and flash device.

Layer

SRS\_MemHwAb\_14026

SRS\_MemHwAb\_14014, SRS\_MemHwAb\_14015, SRS\_MemHwAb\_14016

SRS\_MemHwAb\_14017, SRS\_MemHwAb\_14018, SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14022, SRS\_MemHwAb\_14024

SRS\_MemHwAb\_14017, SRS\_MemHwAb\_14018, SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14022, SRS\_MemHwAb\_14024

SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14020, SRS\_MemHwAb\_14021

SRS\_MemHwAb\_14031

SRS\_MemHwAb\_14001, SRS\_MemHwAb\_14002, SRS\_MemHwAb\_14010, SRS\_MemHwAb\_14028, SRS\_MemHwAb\_14029, SRS\_MemHwAb\_14032

SRS\_MemHwAb\_14005, SRS\_MemHwAb\_14006, SRS\_MemHwAb\_14007, SRS\_MemHwAb\_14009

SRS\_MemHwAb\_14014, SRS\_MemHwAb\_14015, SRS\_MemHwAb\_14016

SRS\_MemHwAb\_14002, SRS\_MemHwAb\_14012

SRS\_MemHwAb\_14002, SRS\_MemHwAb\_14012

SRS\_MemHwAb\_14015

SRS\_MemHwAb\_14023

<span id="page-10-0"></span>**5 Requirements Tracing**

RS\_BRF\_00129 AUTOSAR shall support data

protection

RS\_BRF\_01000 AUTOSAR architecture shall

dependent layer

RS\_BRF\_01800 AUTOSAR non-volatile memory

RS\_BRF\_01808 AUTOSAR non-volatile memory

RS\_BRF\_01812 AUTOSAR non-volatile memory

execution of jobs

RS\_BRF\_01816 AUTOSAR non-volatile memory

memory blocks

RS\_BRF\_01832 AUTOSAR non-volatile memory

physical address

RS\_BRF\_01840 AUTOSAR non-volatile memory

RS\_BRF\_01848 AUTOSAR non-volatile memory

RS\_BRF\_01850 AUTOSAR non-volatile memory

constraints

RS\_BRF\_02232 AUTOSAR shall support

RS\_BRF\_02040 AUTOSAR BSW and RTE shall

assertion checks

independent layer

corruption detection and

organize the BSW in a hardware independent and a hardware

functionality shall be divided into a hardware dependent and

handling shall support different kinds of memory hardware

functionality shall support the prioritization and asynchronous

functionality shall organize persistent data based on logical

shall handle logical memory blocks independent of its

functionality shall secure integrity of memory blocks

functionality shall provide mechanisms to enhance hardware reliability

functionality shall be able to cope with hardware lifetime

ensure data consistency

development with run-time

**Requirement Description Satisfied by**

RS\_BFR\_01816 - SRS\_MemHwAb\_14013,

11 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

12 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

<span id="page-12-0"></span>**6 Requirements Specification** 

<span id="page-12-1"></span>**6.1 Functional Requirements**

<span id="page-12-2"></span>**6.1.1 Memory Abstraction Modules**

**6.1.1.1.1 [SRS\_MemHwAb\_14001] The FEE and EA modules shall allow the** 

**configuration of the alignment of the start and end addresses of logical** 

*Description:* The FEE and EA modules shall allow the configuration of the alignment of the start and end addresses of logical blocks.

*Rationale:* 1) Ease handling of blocks inside the FEE and EA modules by aligning

*Use Case:* 1) The Freescale Star12 has an internal EEPROM with 4 byte sector and 2

behavior is no longer needed.

**6.1.1.1.2 [SRS\_MemHwAb\_14002] The FEE and EA modules shall allow the** 

**configuration of a required number of write cycles for each logical block**

This configuration parameter shall be used by the configuration tool to

2) Allow for FEE and EA modules to calculate block start addresses instead

2) Example: The address alignment is set to 4 (bytes). The first logical block gets the block number 1, its start address is 0 (a device specific base address is added by the underlying memory driver). The block size is 22 bytes, so it takes up 6 4-byte "pages". The next logical block should then get not the number 2 but the number 7, thus allowing the memory abstraction module to deduce that its start address is 24 ((block number -1) \* page size).

byte page size. By aligning the block start and end addresses to 4 byte boundaries the handling of blocks can be simplified since read-modify-write

generate the block numbers according to the block start addresses.

logical blocks to the underlying physical memory technology.

of requiring a lookup table to map logical to physical addresses.

**6.1.1.1 Configuration**

**blocks**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01816)

⌈

⌈

13 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

*Description:* The FEE and EA modules shall allow the configuration of a required number

*Use Case:* An external flash device is specified for 10.000 erase cycles per erase unit.

**6.1.1.1.3 [SRS\_MemHwAb\_14026] The block numbers 0x0000 and 0xFFFF shall not** 

*Description:* The block numbers 0x0000 and 0xFFFF shall not be used by the memory abstraction module / generated by the configuration tool.

*Rationale:* These numbers can not be distinguished from the erased value of a flash or

*Use Case:* The implementation stores the block number in non-volatile memory e.g. to

No additional requirements, the "standard" requirements from the general section of

**6.1.1.3.1 [SRS\_MemHwAb\_14005] The FEE and EA modules shall provide upper** 

A logical block is configured that requires 50.000 erase cycles.

The FEE has to make sure that this logical block can be written 50.000 times while at the same time no flash cell must be erased more than 10.000 times.

mark the start or end of a logical block. When these numbers would be used, that marker could not be found / distinguished from an empty EEPROM or

of write cycles for each logical block. *Rationale:* Abstract from hardware properties of underlying physical devices.

*Dependencies:* [SRS\_MemHwAb\_14012] Spreading of write access

⌋(RS\_BRF\_01848, RS\_BRF\_01850, RS\_BRF\_01816)

EEPROM device.

flash memory.

the SPAL SRS regarding initialization shall be applied.

**layers with a virtual 32bit address space**

*Type:* Valid

*Supporting Material:* --

**be used** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BFR\_01816)

**6.1.1.2 Initialization**

**6.1.1.3 Normal Operation**

⌈

⌈

14 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

These 32 bit virtual (logical) addresses shall consist of a 16 bit logical block identifier and a 16 bit address offset within this logical block. Thus the memory abstraction layer shall support a (theoretical) number of 65534 logical (distinguishable) blocks per underlying physical device. Each block

2) Support systems with a few big blocks like e.g. MMI systems (fonts,

block type) in the logical block identifier (by making it big enough)

3) Allow NVRAM manager to encode block management information (e.g.

Physical address space Page size: 8 Bytes

100 Bytes

38 Bytes

32 Bytes

*Description:* The Flash EEPROM Emulation (FEE) and EEPROM Abstraction (EA) shall provide upper layers with a virtual 32bit address space.

can have a (theoretical) size of 64 KBytes. *Rationale:* Abstract from hardware properties that would require changing the NVRAM manager if the underlying devices / drivers change.

speech) or navigation (maps, routes).

*Use Case:* 1) Support systems with a high number of small blocks

*Dependencies:* [SRS\_MemHwAb\_14026] Don't use certain block numbers

*Supporting Material:* [Figure 2: Virtual vs. physical address space](#page-14-0)

Block 1

100 Bytes

32 Bytes

Virtual address space Page size: 64 KBytes

Block 2

38 Bytes

Block 3

*Type:* Valid

⌋(RS\_BRF\_01832)

16 Bit Block Number

16 Bit Block Offset

⌈

15 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**Figure 2: Virtual vs. physical address space**

Note: Sizes not shown to scale

<span id="page-14-0"></span>**6.1.1.3.2 [SRS\_MemHwAb\_14006] The start address for a block erase or write operation shall always be aligned to the virtual 64K boundary**

Layer

AUTOSAR CP R20-11

Block #1 with 32 byte uses 4 pages, no internal residue

Block #5 with 100 byte uses 13 pages, 4 byte internal residue

Block #17 with 38 byte uses 5 pages, 2 byte internal residue

In other words: The offset shall be ignored for block erase / write requests,

and drivers if virtual 64K boundaries are mapped to physical sector / page

certain alignment, i.e. it shall be possible to read one byte starting from any

Note 1: If there are certain hardware properties that require an alignment of the read address, e.g. only 32bit aligned read possible, this shall be handled

Note 2: This requirement shall **allow** the NVRAM manager to do a byte-wise read access on a logical block, it does not **require** the NVRAM manager to

*Description:* The start address for a block erase or write operation shall always be aligned

*Rationale:* Allow optimized erase / write operations in underlying emulation modules

*Use Case:* Optimization of FEE and EA, simplify configuration and implementation.

**6.1.1.3.3 [SRS\_MemHwAb\_14007] The start address and length for reading a block** 

*Description:* The start address and length for reading a block shall not be limited to a

*Supporting Material:* This allows reading a logical block in several passes, e.g. needed for CRC

*Supporting Material:* Just to make this clear: you can not erase or write only parts of the configured block, it's either all or nothing.

every block erase / write request starts at address offset zero.

to the virtual 64K boundary.

boundaries.

**shall not be limited to a certain alignment**

memory address.

by the underlying driver.

**6.1.1.3.4 [SRS\_MemHwAb\_14009] The FEE and EA modules shall provide a**

**conversion between the logical linear addresses and the physical memory** 

*Rationale:* Byte-wise reading of flash / EEPROM. *Use Case:* CRC calculation in the NVRAM manager.

calculation.

do so.

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01832)

**addresses**

⌋(RS\_BRF\_01832)

⌈

⌈

16 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

between the logical linear addresses and the addresses used to access the

device specific base address as described in the flash and EEPROM driver

to write a logical block to non-volatile memory. If there are several passes needed to write all of the addressed memory area, this shall be handled internally in the FEE or EA modules or the underlying device drivers.

*Description:* The FEE and EA modules shall provide an unambiguous conversion

*Rationale:* The physical device and the start address of a logical block shall be derived

*Supporting Material:* The memory addresses obtained by that conversion are address offsets to a

underlying flash memory or EEPROM.

*Use Case:* Transparent mapping of logical blocks to several physical non-volatile

**6.1.1.3.5 [SRS\_MemHwAb\_14010] The FEE and EA modules shall provide a write service that operates only on complete configured logical blocks**

*Description:* The FEE and EA modules shall provide a write service that operates only on

*Use Case:* The upper layer shall only make one call to the Memory Abstraction Interface

**6.1.1.3.6 [SRS\_MemHwAb\_14029] The FEE and EA modules shall provide a read** 

*Description:* The FEE and EA modules shall provide a read service that allows reading all

**service that allows reading all or part of a logical block**

or part of a logical block.

*Use Case:* Read functionality of the NVRAM manager.

*Rationale:* Allow for reading of NV memory.

complete configured logical blocks.

*Rationale:* Decouple the upper layer from driver internals.

from the logical block identifier.

memory devices.

specifications.

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01816)

⌋(RS\_BRF\_01816)

⌋(RS\_BRF\_01832)

⌈

⌈

⌈

17 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.3.7 [SRS\_MemHwAb\_14031] The FEE and EA modules shall provide a service** 

**that allows canceling an ongoing asynchronous operation**

Layer

ongoing asynchronous operation like e.g. a read, write, erase or compare

block. This shall be done by setting the module internal block management

Note: Erasing the contents of the physical memory is an implementation

number provided by the underlying physical device, the FEE or EA module has to provide sufficient mechanisms to spread the write requests for that

memory cells from being erased more often than specified by the hardware

The FEE has to make sure that this logical block can be written 50.000 times while at the same time no flash cell must be erased more than 10.000 times.

[SRS\_LIBS\_08530] NVRAM block type – walking from MemSvc SRS.

physically erasing the data is not possible or not desirable (e.g. on flash

*Description:* The FEE and EA modules shall provide a service that allows canceling an

*Use Case:* Immediate data (crash data) has to be written, while a read operation is

*Dependencies:* [SRS\_MemHwAb\_14013] Writing of "immediate" data must not be delayed

**6.1.1.3.8 [SRS\_MemHwAb\_14028] The FEE and EA modules shall provide a service** 

*Description:* The FEE and EA modules shall provide a service to invalidate a logical

*Description:* If the configured number of write cycles for a logical block exceeds the

*Rationale:* Allow for "unlimited" number of write cycles while simultaneously preventing

*Use Case:* An external flash device is specified for 10.000 erase cycles per erase unit.

*Dependencies:* [SRS\_MemHwAb\_14002] Configuration of number of required write cycles *Supporting Material:* This requirement replaces [BSW032] Spreading of write access and

A logical block is configured that requires 50.000 write cycles.

logical block over a bigger memory area.

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01848, RS\_BRF\_01850)

⌋(RS\_BRF\_01816)

⌋(RS\_BRF\_01812)

⌈

⌈

operation. *Rationale:* Needed for writing "immediate" data.

**to invalidate a logical block**

currently in process.

data appropriately.

option but not required.

memory technology).

**6.1.1.3.9 [SRS\_MemHwAb\_14012] Spreading of write access**

vendor.

*Rationale:* To enable a data block to be marked as invalid by the upper layer. *Use Case:* Allow an application to mark data as outdated or no longer valid when

18 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

**6.1.1.3.10 [SRS\_MemHwAb\_14013] Writing of immediate data shall not be** 

non-volatile memory.

available at all times.

has to be written.

immediate write operations.

**to be written to**

*Type:* Valid

*Supporting Material:* --

**immediate data**

*Type:* Valid

*Use Case:* --

⌋(RS\_BRF\_01816)

⌋(RS\_BFR\_01816)

⌈

⌈

**delayed by internal management operations nor by erasing the memory area** 

operations nor by erasing the memory area to be written to.

If internal management operations are under way when immediate data has to be written, they have to be interrupted until the data has been written to

There has to be a pre-erased memory area for writing of immediate data

its runtime has to be taken into account as the maximum allowable delay for

- A possible implementation would be to invalidate the block containing immediate data and subsequently force a re-organization of blocks. During this re-organization invalidated blocks shall not be copied to the new memory location, thus the memory area for the immediate data will

*Description:* Writing of immediate data shall not be delayed by internal management

*Rationale:* Immediate data has to be written immediately (that's what the name implies) that is as fast as the underlying hardware allows. *Use Case:* The FEE is reorganizing the blocks currently stored in flash when crash data

*Dependencies:* If an ongoing hardware access, e.g. an erase operation, can not be aborted

**6.1.1.3.11 [SRS\_MemHwAb\_14032] The FEE and EA modules shall provide an** 

**erase service that operates only on complete logical blocks containing** 

*Description:* The FEE and EA modules shall provide an erase service that operates only on complete logical blocks containing immediate data. *Rationale:* SRS\_MemHwAb\_14013 requires pre-erased memory, therefore this memory

*Dependencies:* [SRS\_MemHwAb\_14013] Writing of "immediate" data must not be delayed *Supporting Material:* - This service should only be called by a special application like e.g.

areas have to be somehow erasable.

diagnostics.

be (left) erased.

19 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

The modules of the Memory Abstraction Layer don't need any shutdown capabilities

**6.1.1.5.1 [SRS\_MemHwAb\_14014] The FEE and EA modules shall detect possible data inconsistencies due to aborted / interrupted write operations**

*Description:* The FEE and EA modules shall detect possible data inconsistencies due to

*Use Case:* 1) A write operation is interrupted by a loss of power, after power-on-reset

*Supporting Material:* Depending on the implementation, the physical device and the point in the

**6.1.1.5.2 [SRS\_MemHwAb\_14015] The FEE and EA modules shall report possible** 

*Description:* The FEE and EA modules shall report possible data inconsistencies due to

*Rationale:* Avoid "endless loops" in error reporting on every block read operation. *Use Case:* A write operation is interrupted or cancelled, the inconsistency is detected

*Supporting Material:* Depending on the implementation and the point in the write operation at

the possible inconsistency of data shall be detected upon the next read

2) A write operation is cancelled by the upper layer. Upon next read access to the affected memory area the possible data inconsistency shall be

write operation at which the interrupt occurs the FEE or EA module might be able to determine that the operation has failed but not which was the block

aborted / interrupted write operations to the DEM exactly once. After that the inconsistent memory area has to be marked such that no further errors are

which the interrupt occurs the FEE or EA module might be able to determine that the operation has failed but not which was the block that should have

In this case a read operation on that block might return old (outdated) data to the caller if such data is available. If this is not desired from the application,

and reported upon the next read access to the affected memory area.

the block has to be explicitly invalidated before it is overwritten.

aborted / interrupted write operations. *Rationale:* The "user" shall not work on inconsistent data therefore it has to be

access to the affected memory area.

that should have been written.

reported for that block.

been written.

⌋( RS\_BRF\_00129,RS\_BRF\_01840,RS\_BRF\_02040)

*Dependencies:* [SRS\_MemHwAb\_14014] Detection of data inconsistencies

recognized.

detected.

(also there are no shutdown capabilities in the flash or EEPROM driver).

**6.1.1.4 Shutdown Operation**

**6.1.1.5 Fault Operation**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋(RS\_BRF\_00129,RS\_BRF\_01840)

**data inconsistencies** 

⌈

⌈

20 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

**6.1.1.5.3 [SRS\_MemHwAb\_14016] The FEE and EA modules shall not return** 

*Description:* The FEE and EA modules shall not return inconsistent data to the caller.

*Use Case:* A write operation is interrupted or cancelled, the data of that block thus is

*Supporting Material:* Depending on the implementation and the point in the write operation at

The following requirements have been taken over from the SPAL SRS on Memory Abstraction and have been adapted (in wording only) to the architectural concept

**6.1.2.1.1 [SRS\_MemHwAb\_14019] The Memory Abstraction Interface shall provide** 

**uniform access to the API services of the underlying memory abstraction** 

*Dependencies:* [SRS\_MemHwAb\_14014] Detection of data inconsistencies

block, the data shall then not be returned to the caller.

inconsistent. This inconsistency is detected on the next read access to that

which the interrupt occurs the FEE or EA module might be able to determine that the operation has failed but not which was the block that should have

In this case a read operation on that block might return old (outdated) data to the caller if such data is available. If this is not desired from the application,

Providing default data for an inconsistent block is the job of the NVRAM

the block has to be explicitly invalidated before it is overwritten.

**inconsistent data to the caller**

*Rationale:* The "user" shall not work on inconsistent data.

been written.

manager.

⌋(RS\_BRF\_00129,RS\_BRF\_01840)

<span id="page-20-0"></span>**6.1.2 Memory Abstraction Interface**

shown in [Figure 1.](#page-4-1)

**6.1.2.1 General**

⌈

**modules** 

*Type:* Valid

⌈

21 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

services of the underlying memory abstraction modules that are required for

The initialization routines and the job processing functions are not mapped

memory abstraction module (FEE or EA module) by using a device index.

configuration of the number of underlying memory abstraction modules.

another ECU uses both internal plus external EEPROM (thus needing two

*Description:* The Memory Abstraction Interface shall provide uniform access to those API

**6.1.2.1.2 [SRS\_MemHwAb\_14020] The Memory Abstraction Interface shall allow the** 

*Description:* The Memory Abstraction Interface shall allow the selection of an underlying

*Use Case:* The NVRAM Manager uses a device index for selecting the appropriate

This requirement shall replace [BSW12173].

**6.1.2.2.1 [SRS\_MemHwAb\_14021] The Memory Abstraction Interface shall allow the pre-compile time configuration of the number of underlying memory** 

*Description:* The Memory Abstraction Interface shall allow the pre-compile time

EA modules).

*Use Case:* One ECU only uses internal EEPROM (thus needing one EA module),

This requirement shall replace [BSW12174].

memory abstraction module.

**selection of an underlying memory abstraction module by using a device** 

usage within the NVRAM manager.

by the memory abstraction interface. *Rationale:* Allow usage of memory abstraction modules by one uniform interface. *Use Case:* Allow the upper layer access to internal and external memory devices

Further comments:

without any difference.

*Supporting Material:* This requirement shall replace [BSW12172].

⌋(RS\_BRF\_01000,RS\_BRF\_01800,RS\_BRF\_01808)

*Rationale:* Requirement of the NVRAM Manager

*Supporting Material:* SWS NVRAM Manager

**abstraction modules**

*Type:* Valid

*Dependencies:* --

**index**

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01808)

**6.1.2.2 Configuration**

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01808)

*Rationale:* Flexibility

*Supporting Material:* WP Architecture

⌈

⌈

22 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

**6.1.2.3.1 [SRS\_MemHwAb\_14022] The Memory Abstraction Interface shall preserve the functionality of the underlying memory abstraction module**

*Description:* The Memory Abstraction Interface shall preserve the functionality of the

*Use Case:* The memory abstraction modules abstract from all hardware properties, the

**6.1.2.4.1 [SRS\_MemHwAb\_14023] The Memory Abstraction Interface shall only check those parameters that are used within the interface itself**

*Description:* The Memory Abstraction Interface shall only check those parameters that

*Use Case:* The device index may be checked (depending on the setting of the

memory abstraction modules. *Rationale:* Simplicity, efficiency: avoid double checking of parameters.

checked.

*Supporting Material:* This requirement shall replace [BSW12176].

functionality.

*Supporting Material:* This requirement shall replace [BSW12175].

underlying memory abstraction module. It shall not provide additional

Memory Abstraction Interface does not need to add anything (it only is

are used within the interface itself and that are not passed to the underlying

development error detection switch). The block address shall not be

needed to access more than one memory abstraction module).

**6.1.2.3 Normal Operation**

*Type:* Valid

*Dependencies:* --

**6.1.2.4 Fault Operation**

*Type:* Valid

*Dependencies:* --

<span id="page-22-0"></span>**6.1.3 Onboard Device Abstraction**

⌋(RS\_BRF\_02232)

Watchdog Interface.

*Rationale:* Simplicity, efficiency

⌋(RS\_BRF\_01000,RS\_BRF\_01800)

⌈

⌈

23 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

For the Onboard Device Abstraction the same requirements like for the Memory Hardware Abstraction apply. One member of the Onboard Device Abstraction is the

Layer

<span id="page-23-0"></span>**6.2 Non-Functional Requirements (Qualities)**

*Rationale:* Uniform handling of all EEPROM devices.

*Supporting Material:* AUTOSAR SRS EEPROM driver

**scope of an internal flash driver**

EA module. *Rationale:* Uniform handling of all flash devices.

*Supporting Material:* AUTOSAR SRS EEPROM driver

⌋(RS\_BRF\_01000,RS\_BRF\_01800)

**6.2.1.1 [SRS\_MemHwAb\_14017] The EA module shall extend the functional** 

*Description:* The EEPROM Abstraction Layer (EA) shall extend the functional scope of an

*Use Case:* The NVRAM manager shall not need to be changed if the underlying EEPROM drivers and devices change.

**6.2.1.2 [SRS\_MemHwAb\_14018] The FEE module shall extend the functional** 

*Description:* The Flash EEPROM Emulation (FEE) shall extend the functional scope of an

*Use Case:* The NVRAM manager shall not need to be changed if the underlying flash

drivers and devices change.

AUTOSAR SRS Flash driver

*Dependencies:* [SRS\_MemHwAb\_14017] Scope of EEPROM Abstraction Layer

EEPROM driver. In addition to the properties of an EEPROM driver, the EA shall work on a virtual 32bit address space and it shall abstract completely from the limitation of erase / write cycles given by the underlying device.

internal flash driver. It shall have the same functional scope and API as an

<span id="page-23-1"></span>**6.2.1 Memory Abstraction Modules**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋(RS\_BRF\_01000,RS\_BRF\_01800)

⌈

⌈

**scope of an EEPROM driver**

24 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

**6.2.2.1.1 [SRS\_MemHwAb\_14024] The Memory Abstraction Interface shall preserve** 

*Description:* The Memory Abstraction Interface shall preserve the timing behavior of the

This requirement shall replace [BSW12177].

For the Onboard Device Abstraction the same requirements like for the Memory Hardware Abstraction apply. One member of the Onboard Device Abstraction is the

**the timing behavior of the underlying memory abstraction modules and their** 

underlying memory abstraction modules and their APIs by 1:1 mapping of the Memory Abstraction Interface API to the memory abstraction modules'

The write service of the Memory Abstraction Interface is directly mapped to the write service of an underlying memory abstraction module (FEE or EA).

<span id="page-24-0"></span>**6.2.2 Memory Abstraction Interface**

API

*Rationale:* Simplicity, efficiency

*Supporting Material:* WP Architecture

⌋( RS\_BRF\_01000,RS\_BRF\_01800)

<span id="page-24-1"></span>**6.2.3 Onboard Device Abstraction**

**6.2.2.1 Timing Requirements**

**APIs**

*Type:* Valid

*Use Case:* Example:

*Dependencies:* --

Watchdog Interface.

⌈

25 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

<span id="page-25-0"></span>**7 References**

<span id="page-25-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

<span id="page-25-2"></span>**7.2 Related standards and norms**

None

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[5] Software Standardization Template

[4] General Requirements on SPAL

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

[1] List of Basic Software Modules

[2] Layered Software Architecture

26 of 26 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer