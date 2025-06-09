Set items from draft to valid:

Hardware Abstraction Layer

SRS\_MemHwAb\_14034 SRS\_MemHwAb\_14035 SRS\_MemHwAb\_14036 SRS\_MemHwAb\_14037 SRS\_MemHwAb\_14038 SRS\_MemHwAb\_14039 SRS\_MemHwAb\_14040 SRS\_MemHwAb\_14041 SRS\_MemHwAb\_14042 SRS\_MemHwAb\_14043 SRS\_MemHwAb\_14044 SRS\_MemHwAb\_14045 SRS\_MemHwAb\_14046 SRS\_MemHwAb\_14047 SRS\_MemHwAb\_14048 SRS\_MemHwAb\_14049 SRS\_MemHwAb\_14050 SRS\_MemHwAb\_14051 SRS\_MemHwAb\_14052 SRS\_MemHwAb\_14053 SRS\_MemHwAb\_14054 SRS\_MemHwAb\_14055 SRS\_MemHwAb\_14056 SRS\_MemHwAb\_14057

1 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**Document Change History**

**Document Title** Requirements on Memory

**Date Release Changed by Change Description**

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 116

Layer

Added MemAcc and Mem related

Memory stack rework concept

Changed Document Status from Final

Added Requirements Tracing chapter

Requirements linked to BSW features

Requirements linked to BSW features

 formal rework for requirements tracing requirements reworked according to

requirements linked to BSW & RTE

Document meta information extended

Small layout adaptations made

No content changes

No content changes

to published

Editorial changes

Editorial changes

Editorial changes

TPS\_STDT\_00078

Legal disclaimer revised

Legal disclaimer revised

 "Advice for users" revised "Revision Information" added

features

requirements (SRS\_MemHwAb\_14033 to SRS\_MemHwAb\_14056) due to

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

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

Administration

Administration

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

Legal disclaimer revised

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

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

4 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

This document specifies requirements on the modules making up the Memory Hardware Abstraction Layer (MemHwA). The picture below shows the architecture

<span id="page-5-1"></span>**Figure 1: Components and Interfaces of the Memory Hardware Abstraction Layer**

The Flash EEPROM Emulation (FEE) module and EEPROM Abstraction (EA) module shall provide a block based addressing scheme and a configurable, "virtually unlimited" number of erase-write-cycles. Thus, the upper layer module (the NVRAM manager) needs not be changed if the underlying memory driver and device is

The Memory Access (MemAcc) module shall abstract from the addressing scheme of the underlying memory (Mem) drivers and provide an address based addressing scheme. Also, it provides a device-agnostic address-based memory interface to maintain the access coordination of different upper layer modules like NvM, BndM or OTA client compenent and the synchronization of the hardware access. Thus, the upper layer module (FEE, EA, BndM, etc.) needs not be changed if the underlying

The Memory Abstraction Interface (MemIf) shall replace the driver interface layers (EEPROM and flash interface) and allow the NVRAM manager to access several

Instead of the combination of FEE / flash driver and / or EA / EEPROM driver, a vendor specific library might be used that provides the same functionality and API as those memory abstraction modules. The internals of such a library are of no concern as long as the functionality and API are supported. In case the vendor library replaces all needed FEE and EA modules, the Memory Abstraction Interface shall

<span id="page-5-0"></span>**1 Scope of Document**

changed.

Mem drivers and devices are changed.

only be a bunch of macros.

memory abstraction modules (FEE and EA modules).

and context of this Memory Hardware Abstraction Layer.

6 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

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

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

specified in [5].

any behavior described with this label.

<span id="page-6-1"></span>**2.1 Conventions used**

7 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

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

8 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

*Description:*

FEE Flash EEPROM Emulation EA EEPROM Abstraction Layer MemIf Memory Abstraction Interface

MemAcc Memory Access module BndM Bulk non-volatile data Manager OTA client Over The Air software update client

MemAcc

AP AUTOSAR Adaptive Platform CP AUTOSAR Classic Platform

MCU Microcontroller unit MPU Microprocessor unit

expected to be known.

Address Area Combination of multiple Sub Address Area

Mem Memory Driver

*Acronyms / abbreviations*

AUTOSAR glossary. These must appear in a local glossary.

configurable (pre-compile time).

Page Smallest amount of memory that can be written in one pass. Sector Smallest amount of memory that can be erased in one pass.

Sector Batch Combination of multiple consecutive sectors of the same size

Acronyms and abbreviations that have a local scope are not contained in the

(Logical) Block Continuous area of memory that can be individually addressed by the module user

Sub Address Area Combination of multiple non-contiguous sectors of the same size; used by

As this is a document from professionals for professionals, all other terms are

(i.e. for read / write / erase / compare operations). The block size is statically

9 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

<span id="page-9-0"></span>**4 Functional Overview**

<span id="page-9-1"></span>**4.1 Memory Access Module**

memory area for the upper layer module.

independent.

<span id="page-9-2"></span>access.

**4.2 Memory Driver**

on the physical segmentation.

**4.3 EEPROM Abstraction Layer** 

<span id="page-9-4"></span>**4.4 Flash EEPROM Emulation**

<span id="page-9-3"></span>addresses and supports data and code memory access.

provide the same functionality as an EEPROM driver.

(PCM), RAM, etc.

10 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

configuration based on that of the underlying flash driver and flash device.

The Flash EEPROM Emulation (FEE) shall emulate the behavior of the EEPROM Abstraction Layer on flash memory technology. Thus it shall have the same functional scope and API as the EEPROM Abstraction Layer and allow for a similar

The Memory Access (MemAcc) Module shall abstract any hardware dependency to the upper layer module which makes the memory access completely technology

By abstracting the memory mapping in the Memory Access Module, the upper layer module doesn't need to know the physical segmentation of the underlying memory technology because the Memory Access module provides a contiguous logical

The Memory Access Module shall handle all hardware independent functionality, such as iteration over multiple flash pages to program large memory areas. Apart from that it shall provide access coordination of different upper layer modules like NvM, BndM or OTA client compenent and the synchronization of the hardware

The Memory Driver (Mem) shall provide a memory device agnostic interface to support all kinds of memory devices like flash, EEPROM, phase change memory

It supports basic services for reading, writing, and erasing of memory devices based

In contrast to the FLS and EEP Driver, the Memory Driver works on physical

The EEPROM Abstraction Layer (EA) shall extend the EEPROM driver such that it provides upper layer modules with a virtual segmentation on a linear address space and a "virtually limitless" number of erase / write cycles. Apart from that it shall

Layer

<span id="page-10-0"></span>**4.5 Memory Abstraction Interface**

segmentation on a uniform linear address space.

The Memory Abstraction Interface (MemIf) shall abstract from the number of underlying FEE or EA modules and provide upper layer modules with a virtual

11 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

SRS\_MemHwAb\_14014, SRS\_MemHwAb\_14015,

SRS\_MemHwAb\_14017, SRS\_MemHwAb\_14018, SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14022,

SRS\_MemHwAb\_14017, SRS\_MemHwAb\_14018, SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14022, SRS\_MemHwAb\_14024, SRS\_MemHwAb\_14048

SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14020, SRS\_MemHwAb\_14021, SRS\_MemHwAb\_14039, SRS\_MemHwAb\_14042, SRS\_MemHwAb\_14046

SRS\_MemHwAb\_14031, SRS\_MemHwAb\_14034, SRS\_MemHwAb\_14038, SRS\_MemHwAb\_14044

SRS\_MemHwAb\_14001, SRS\_MemHwAb\_14002, SRS\_MemHwAb\_14010, SRS\_MemHwAb\_14013, SRS\_MemHwAb\_14026, SRS\_MemHwAb\_14028, SRS\_MemHwAb\_14029, SRS\_MemHwAb\_14032,

SRS\_MemHwAb\_14005, SRS\_MemHwAb\_14006, SRS\_MemHwAb\_14007, SRS\_MemHwAb\_14009,

SRS\_MemHwAb\_14014, SRS\_MemHwAb\_14015,

SRS\_MemHwAb\_14002, SRS\_MemHwAb\_14012

SRS\_MemHwAb\_14002, SRS\_MemHwAb\_14012

SRS\_MemHwAb\_14015, SRS\_MemHwAb\_14051,

SRS\_MemHwAb\_14016

SRS\_MemHwAb\_14024

SRS\_MemHwAb\_14057

SRS\_MemHwAb\_14057

SRS\_MemHwAb\_14016

SRS\_MemHwAb\_14053

SRS\_MemHwAb\_14023

<span id="page-11-0"></span>**5 Requirements Tracing**

RS\_BRF\_00129 AUTOSAR shall support

RS\_BRF\_01000 AUTOSAR architecture

RS\_BRF\_01800 AUTOSAR non-volatile

layer

RS\_BRF\_01808 AUTOSAR non-volatile

RS\_BRF\_01812 AUTOSAR non-volatile

RS\_BRF\_01816 AUTOSAR non-volatile

blocks

RS\_BRF\_01832 AUTOSAR non-volatile

address

RS\_BRF\_01840 AUTOSAR non-volatile

blocks

RS\_BRF\_01848 AUTOSAR non-volatile

RS\_BRF\_01850 AUTOSAR non-volatile

RS\_BRF\_02040 AUTOSAR BSW and RTE

RS\_BRF\_02232 AUTOSAR shall support

shall ensure data consistency

memory blocks

and protection

data corruption detection

shall organize the BSW in a hardware independent and a hardware dependent layer

memory functionality shall be divided into a hardware dependent and independent

memory handling shall support different kinds of memory hardware

memory functionality shall support the prioritization and asynchronous execution of jobs

memory functionality shall organize persistent data based on logical memory

memory shall handle logical

independent of its physical

memory functionality shall secure integrity of memory

memory functionality shall provide mechanisms to enhance hardware reliability

memory functionality shall be able to cope with hardware lifetime constraints

development with run-time

**Requirement Description Satisfied by**

12 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

assertion checks

13 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

<span id="page-13-0"></span>**6 Requirements Specification** 

<span id="page-13-1"></span>**6.1 Functional Requirements**

<span id="page-13-2"></span>**6.1.1 Memory Abstraction Modules**

**logical address area**

**6.1.1.1 Configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01816, RS\_BRF\_01832)

⌈

14 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.1.1 [SRS\_MemHwAb\_14057] MemAcc module shall allow the configuration of** 

*Description:* MemAcc module shall allow the configuration of non-contiguous physical

The following constraints shall be considered:

5) Only one job per address area is allowed *Rationale:* 1) Encapsulate hardware dependencies from upper layer modules

*Use Case:* 1) Combination of internal and external memory devices to one address

3) BndM with non-contiguous physical memory.

logical memory area

client implementation.

2) Address areas can span multiple memory devices

to the according physical memory segmentation 4) Within a sub-address area, only one sector size is allowed

**the non-contiguous physical memory areas of different memory devices to a** 

memory areas of different memory devices to a logical address area. The configuration parameters shall be used by the configuration tool to generate the memory areas allocated to each upper layer module.

1) An address area can only be assigned to one upper layer module

2) Simplify the memory acess by providing a logical address space

4) Enable merging of memory areas from different memory devices

3) Start address and length of memory access requests need to be aligned

3) Enable merging non-contiguous physical address areas to a contiguous

area for the OTA software update use case. The combination of the different physical areas to one logical address area simplifies the OTA

2) The OTA software update client use case may need one address area for active software and one address area for inactive software.

Layer

15 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.1.2 [SRS\_MemHwAb\_14034] MemAcc module shall allow the configuration of** 

*Description:* MemAcc module shall allow the configuration of the priority for different

*Rationale:* 1) Prioritization of writing crash data while OTA update running in the

needs to be prioritized/synchronized.

resources between code and data flash 3) FEE and HSM with shared data flash

**6.1.1.1.3 [SRS\_MemHwAb\_14035] MemAcc module shall support variant mapping**

*Description:* MemAcc module shall support variant mapping of two physical address

*Rationale:* For OTA software update use cases with an active and inactive memory

*Use Case:* OTA software update use case with active/inactive memory areas.

areas to one virtual address area at initialization time.

The variant selection shall be done at startup time.

This configuration parameter shall be used by the configuration tool to generate the assigned priority for each upper layer module (address area).

2) Typically, code- and data flash share the same flash controller, therefore the write access of different upper layer modules or different CPUs

2) OTA software update in combination with FEE and shared hardware

area, the memory access from the OTA software update client shall always work with the same address area. Therefore, a variant mapping of two physical memory areas is necessary to one logical address area is needed.

**the priority for different logical address areas**

logical address areas.

background.

*Use Case:* 1) Shared data flash access of BNDM and FEE.

**Figure 2: Overview of Address Translation/Mapping**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01812)

⌈

⌈

⌋()

Layer

**6.1.1.1.4 [SRS\_MemHwAb\_14036] Mem driver shall be statically configurable**

*Description:* The Mem driver shall allow the configuration of the physical attributes of a

*Use Case:* Physical segmentation needs to be considered by upper layer modules to

**configuration of the alignment of the start and end addresses of logical** 

*Description:* The FEE and EA modules shall allow the configuration of the alignment of the start and end addresses of logical blocks.

*Rationale:* 1) Ease handling of blocks inside the FEE and EA modules by aligning

*Use Case:* 1) The Freescale Star12 has an internal EEPROM with 4 byte sector and 2

behavior is no longer needed.

**6.1.1.1.6 [SRS\_MemHwAb\_14002] The FEE and EA modules shall allow the** 

**configuration of a required number of write cycles for each logical block**

technology specific attributes.

align memory access requests.

**6.1.1.1.5 [SRS\_MemHwAb\_14001] The FEE and EA modules shall allow the** 

memory device like the memory segmentation or any memory device

This configuration parameter shall be used by the configuration tool to

2) Allow for FEE and EA modules to calculate block start addresses instead

2) Example: The address alignment is set to 4 (bytes). The first logical block gets the block number 1, its start address is 0 (a device specific base address is added by the underlying memory driver). The block size is 22 bytes, so it takes up 6 4-byte "pages". The next logical block should then get not the number 2 but the number 7, thus allowing the memory abstraction module to deduce that its start address is 24 ((block number -1) \* page size).

byte page size. By aligning the block start and end addresses to 4 byte boundaries the handling of blocks can be simplified since read-modify-write

generate the block numbers according to the block start addresses.

logical blocks to the underlying physical memory technology.

of requiring a lookup table to map logical to physical addresses.

⌈

⌋()

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**blocks**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01816)

⌈

*Rationale:* Basic configuration

16 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

*Description:* The FEE and EA modules shall allow the configuration of a required number

*Use Case:* An external flash device is specified for 10.000 erase cycles per erase unit.

**6.1.1.1.7 [SRS\_MemHwAb\_14026] The block numbers 0x0000 and 0xFFFF shall not** 

*Description:* The block numbers 0x0000 and 0xFFFF shall not be used by the memory abstraction module / generated by the configuration tool.

*Rationale:* These numbers can not be distinguished from the erased value of a flash or

*Use Case:* The implementation stores the block number in non-volatile memory e.g. to

A logical block is configured that requires 50.000 erase cycles.

The FEE has to make sure that this logical block can be written 50.000 times while at the same time no flash cell must be erased more than 10.000 times.

mark the start or end of a logical block. When these numbers would be used, that marker could not be found / distinguished from an empty EEPROM or

of write cycles for each logical block. *Rationale:* Abstract from hardware properties of underlying physical devices.

*Dependencies:* [SRS\_MemHwAb\_14012] Spreading of write access

⌋(RS\_BRF\_01848, RS\_BRF\_01850, RS\_BRF\_01816)

EEPROM device.

flash memory.

**an interface for initialization**

*Rationale:* Basic functionality *Use Case:* ECU initialization.

*Type:* Valid

*Supporting Material:* --

**be used** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01816)

**6.1.1.2 Initialization**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌋()

17 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.2.1 [SRS\_MemHwAb\_14037] MemAcc module and Mem driver shall provide** 

*Description:* MemAcc module and Mem driver shall provide an interface for initialization of all states and all global variables of the module.

Before initialization, MemAcc module and Mem driver are inactive.

Layer

**6.1.1.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01808)

⌋(RS\_BRF\_01812)

*Rationale:* Basic functionality

**optional services** 

⌈

⌈

⌈

⌋()

⌈

18 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.3.4 [SRS\_MemHwAb\_14041] MemAcc module shall provide a job notification** 

**6.1.1.3.1 [SRS\_MemHwAb\_14038] MemAcc module and Mem driver shall provide** 

*Description:* MemAcc module and Mem driver shall provide asynchronous functions for

**6.1.1.3.2 [SRS\_MemHwAb\_14039] MemAcc module and Mem driver shall support** 

*Description:* MemAcc module and Mem driver shall provide measures to make Mem

*Rationale:* The erase service is not needed for all memory device technologies, e.g.,

**6.1.1.3.3 [SRS\_MemHwAb\_14040] MemAcc module and Mem driver shall provide** 

*Description:* MemAcc module and Mem driver shall provide a synchronous function which

returns the job processing status. *Rationale:* Provide memory job processing status to the upper layer module.

*Use Case:* 1) Memory device technologies which don't need an erase service

driver services optional and indicate to the upper layer module that a specific

*Use Case:* Memory access functions must be non-blocking since the upper layer modules expect an asynchronous interface.

**asynchronous memory access functions**

accessing memory devices.

service is not available.

phase change memory (PCM).

2) Read-only Mem drivers

**a synchronous status function** 

**mechanism for the upper layer modules** 

Layer

notify the upper layer module about the completion of a memory job request.

*Description:* MemAcc module and Mem driver shall provide a notification mechanism to

*Rationale:* Provide memory job processing status to the upper layer module. *Use Case:* Reduce runtime overhead for upper layer modules by providing a job

**6.1.1.3.5 [SRS\_MemHwAb\_14042] MemAcc module shall support multiple Mem**

*Description:* MemAcc module shall support multiple memory drivers for different types of

*Rationale:* Different memory device technologies require different memory driver

*Use Case:* 1) OTA software requires code memory access as well as data memory access with different memory drivers

**6.1.1.3.6 [SRS\_MemHwAb\_14043] Mem driver and shall support multiple instances of** 

*Description:* Mem driver shall support multiple instances of the same memory device. *Rationale:* Memory instance handling enables the usage of the same driver for multiple

**6.1.1.3.7 [SRS\_MemHwAb\_14044] MemAcc module shall manage the memory job** 

**requests from different upper layer modules**

*Use Case:* The OTA software update use case requires multiple memory devices of the same type to expand the memory resources.

memory devices of the same type.

memory (internal/external program flash, data flash, RAM, etc).

2) Usage of internal and external memory for OTA software updates

nontification mechanism.

**drivers for different types of memory**

implementations

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**the same memory device**

⌋(RS\_BRF\_01808)

⌋()

⌈

⌈

⌋()

⌈

19 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

*Description:* MemAcc module shall manage the memory job requests from different upper

1) Splitting of access request according to the physical memory

3) Synchronization of conflicting hardware access requests

5) Cancellation of job requests based on the physical memory

2) Processing of parallel job requests of distinct memory sub address areas

4) Prioritization of conflicting memory job requests from different upper

in an executable form because the Mem driver might be accidently called and overwrites the applications memory. Therefore, the Mem driver needs to be dynamically downloaded to RAM or stored in encrypted form and just be

for the OTA software update use case also CP MCUs need to be able to handle more than 4GBytes if the memory is shared with a POSIX/AP MPU.

The MemAcc job management includes

from different upper layer modules

segmentation, i.e. flash page/sector *Rationale:* The MemAcc job management reduces the impact on upper layer modules and simplifies the implementation of the Mem drivers.

**6.1.1.3.8 [SRS\_MemHwAb\_14045] MemAcc module and Mem driver shall provide** 

*Description:* The Mem driver shall provide measures for dynamic driver activation.

*Use Case:* Safety use cases to prevent accidental overwriting of memory areas.

**6.1.1.3.9 [SRS\_MemHwAb\_14046] MemAcc module and Mem driver shall provide** 

*Description:* MemAcc module and Mem driver shall provide the support for 64-Bit address

*Rationale:* 64-Bit address range is required to access more than 4GBytes memory. *Use Case:* Even though the typical CP ECUs don't need to address more than 4GBytes,

decrypted in RAM as needed.

*Rationale:* For some safety use-cases, it is undesirable that the Mem driver is available

layer modules.

segmentation

layer modules

**measures for dynamic driver activation**

**support for 64-Bit address range**

range.

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01808)

⌋(RS\_BRF\_01812)

⌈

⌋()

⌈

⌈

20 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.3.10 [SRS\_MemHwAb\_14047] MemAcc module shall provide optional support for the initialization and main function triggering of memory drivers**

Layer

*Description:* MemAcc module shall provide optional support for the initialization and main

*Use Case:* For some safety use-cases, it is not desired that the Mem driver is available

*Description:* The Mem driver shall only operate on the physical segmentation/physical

**6.1.1.3.12 [SRS\_MemHwAb\_14049] Mem driver shall use a standard binary format for** 

*Description:* The Mem driver shall use a standard binary format for dynamic driver

*Use Case:* Safety use cases to prevent accidental overwriting of memory areas.

**6.1.1.3.13 [SRS\_MemHwAb\_14050] Mem driver shall handle only one job at one time**

*Rationale:* Since the MemAcc module shall not be hardware dependent, the Mem driver

shall follow a standardized binary format so MemAcc can perform consistency checks for the activation of Mem drivers and provide a standardized method to call the Mem driver service functions.

shall be handled by MemAcc module.

usecases, the Mem drivers cannot directly be initialized/triggered by

in an executable form as the memory driver might be accidently called and overwrites the applications memory. In this case, the Mem driver needs to be either downloaded dynamically to RAM or stored in encrypted form and just

addresses defined by the memory device technology i.e., pages and sectors for flash memory. Operations on larger areas than the physical segmentation

*Rationale:* Since not all Mem drivers might be available all the time for some safety

function triggering of Mem drivers.

be decrypted in RAM as needed.

**6.1.1.3.11 [SRS\_MemHwAb\_14048] Mem driver shall operate on physical** 

ECUM/SCHM.

**segmentation/physical addresses**

*Rationale:* Simplify Mem driver implementation.

activation.

**dynamic driver activation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01800)

⌋()

⌈

⌈

⌋()

⌈

21 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

*Description:* The Mem driver shall handle only one job (read, write or erase) at one time. Job requests during a running job shall be rejected. *Rationale:* Different operations like write and erase can't be handled at the same time and the results are dependent on the execution order.

Layer

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02040)

⌋(RS\_BRF\_02040)

**6.1.1.3.14 [SRS\_MemHwAb\_14051] Mem driver shall not buffer data**

**6.1.1.3.15 [SRS\_MemHwAb\_14052] Mem driver multi-core type mapping**

*Description:* The Mem driver shall support multi-core type II requirements

*Rationale:* To provide the most flexibility and to enable usage of hardware protection

**6.1.1.3.16 [SRS\_MemHwAb\_14053] Mem driver shall provide a function to a system** 

*Description:* Mem driver shall provide a function to a system ECC handle to propagate non-correctable memory ECC errors to the Mem drive.

reaction needs to be handled on system level as well. *Use Case:* Typically, the Mem driver cannot detect an ECC error, thus cannot indicate

*Rationale:* Dealing with ECC errors needs to be done on a system level as the error

mechanisms (safety use cases), Mem driver shall support multi-core type II

an error to the upper layer module. Calling the Mem driver propagate ECC error API from a system ECC handler provides a way to propagate an ECC error using the normal fault handling mechanism to the Mem upper layer

*Rationale:* Avoid copy unnecessary copy operations.

requirements.

**ECC handle to propagate ECC errors**

modules.

**memory segmentation information**

*Use Case:* Multi-core and safety use cases

*Description:* The Mem driver shall not buffer data. The Mem driver services shall use the data buffers that are passed by the MemAcc module.

⌋()

⌈

⌈

⌋()

⌈

⌈

22 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.3.17 [SRS\_MemHwAb\_14054] MemAcc module shall provide a function to retrieve** 

Layer

align MemAcc access requests. No reference in the configuration required

memory through MemAcc (i.e., from FEE, BNDM & OTA client etc.) and

*Description:* MemAcc module shall provide a function to retrieve memory segment

*Rationale:* Upper layer modules need to know segmentation of physical memory to

**6.1.1.3.18 [SRS\_MemHwAb\_14055] MemAcc module shall provide a lock function to** 

*Description:* MemAcc module shall provide lock function to enable/disable the direct

**enable/disable the direct memory access from application**

memory access from application.

directly from application.

specific functionalities.

directly.

*Rationale:* Lock functionality is required to avoid the parallel access of the same

*Use Case:* BNDM use case writes the memory through MemAcc and reads the data

**6.1.1.3.19 [SRS\_MemHwAb\_14056] MemAcc module and Mem driver shall provide a generic function to access the hardware specific functionalities**

*Rationale:* The generic function enables MemAcc to be hardware independent. *Use Case:* Hardware specific fault handling and additional hardware features not addressed by the standard MemAcc APIs.

**6.1.1.3.20 [SRS\_MemHwAb\_14005] The FEE and EA modules shall provide** 

**upper layer modules with a virtual 32bit address space**

*Description:* MemAcc module shall provide a generic function to access the hardware

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋()

⌈

⌋()

⌈

⌋()

⌈

information

by upper layer modules. *Use Case:* OTA software update client with non-uniform sector layout

23 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

*Description:* The Flash EEPROM Emulation (FEE) and EEPROM Abstraction (EA) shall

can have a (theoretical) size of 64 KBytes. *Rationale:* Abstract from hardware properties that would require changing the NVRAM manager if the underlying devices / drivers change.

speech) or navigation (maps, routes).

*Use Case:* 1) Support systems with a high number of small blocks

*Dependencies:* [SRS\_MemHwAb\_14026] Don't use certain block numbers

*Supporting Material:* [Figure 3: Virtual vs. physical address space](#page-23-0)

Block 1

100 Bytes

32 Bytes

Virtual address space Page size: 64 KBytes

Block 2

38 Bytes

Block 3

provide upper layer modules with a virtual 32bit address space.

These 32 bit virtual (logical) addresses shall consist of a 16 bit logical block identifier and a 16 bit address offset within this logical block. Thus the memory abstraction layer shall support a (theoretical) number of 65534 logical (distinguishable) blocks per underlying physical device. Each block

2) Support systems with a few big blocks like e.g. MMI systems (fonts,

block type) in the logical block identifier (by making it big enough)

3) Allow NVRAM manager to encode block management information (e.g.

Physical address space Page size: 8 Bytes

100 Bytes

38 Bytes

32 Bytes

*Type:* Valid

⌋(RS\_BRF\_01832)

16 Bit Block Number

16 Bit Block Offset

⌈

24 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**Figure 3: Virtual vs. physical address space**

Note: Sizes not shown to scale

<span id="page-23-0"></span>**6.1.1.3.21 [SRS\_MemHwAb\_14006] The start address for a block erase or write operation shall always be aligned to the virtual 64K boundary**

Layer

AUTOSAR CP R22-11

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

**6.1.1.3.22 [SRS\_MemHwAb\_14007] The start address and length for reading a** 

*Description:* The start address and length for reading a block shall not be limited to a

*Supporting Material:* This allows reading a logical block in several passes, e.g. needed for CRC

**6.1.1.3.23 [SRS\_MemHwAb\_14009] The FEE and EA modules shall provide a**

**conversion between the logical linear addresses and the physical memory** 

**block shall not be limited to a certain alignment**

memory address.

by the underlying driver.

*Rationale:* Byte-wise reading of flash / EEPROM. *Use Case:* CRC calculation in the NVRAM manager.

calculation.

do so.

*Supporting Material:* Just to make this clear: you can not erase or write only parts of the configured block, it's either all or nothing.

every block erase / write request starts at address offset zero.

to the virtual 64K boundary.

boundaries.

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01832)

**addresses**

⌋(RS\_BRF\_01832)

⌈

⌈

25 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

between the logical linear addresses and the addresses used to access the

device specific base address as described in the flash and EEPROM driver

Interface to write a logical block to non-volatile memory. If there are several passes needed to write all of the addressed memory area, this shall be handled internally in the FEE or EA modules or the underlying device

*Description:* The FEE and EA modules shall provide an unambiguous conversion

*Rationale:* The physical device and the start address of a logical block shall be derived

*Supporting Material:* The memory addresses obtained by that conversion are address offsets to a

underlying flash memory or EEPROM.

*Use Case:* Transparent mapping of logical blocks to several physical non-volatile

**6.1.1.3.24 [SRS\_MemHwAb\_14010] The FEE and EA modules shall provide a** 

complete configured logical blocks.

*Rationale:* Decouple the upper layer modules from driver internals.

or part of a logical block.

*Use Case:* Read functionality of the NVRAM manager.

drivers.

*Rationale:* Allow for reading of NV memory.

**write service that operates only on complete configured logical blocks**

*Description:* The FEE and EA modules shall provide a write service that operates only on

*Use Case:* The upper layer module shall only make one call to the Memory Abstraction

**6.1.1.3.25 [SRS\_MemHwAb\_14029] The FEE and EA modules shall provide a read service that allows reading all or part of a logical block**

*Description:* The FEE and EA modules shall provide a read service that allows reading all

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

26 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.1.3.26 [SRS\_MemHwAb\_14031] The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous operation**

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

**6.1.1.3.27 [SRS\_MemHwAb\_14028] The FEE and EA modules shall provide a** 

*Rationale:* To enable a data block to be marked as invalid by the upper layer. *Use Case:* Allow an application to mark data as outdated or no longer valid when

*Description:* The FEE and EA modules shall provide a service to invalidate a logical

*Description:* If the configured number of write cycles for a logical block exceeds the

*Rationale:* Allow for "unlimited" number of write cycles while simultaneously preventing

*Use Case:* An external flash device is specified for 10.000 erase cycles per erase unit.

*Dependencies:* [SRS\_MemHwAb\_14002] Configuration of number of required write cycles *Supporting Material:* This requirement replaces [BSW032] Spreading of write access and

A logical block is configured that requires 50.000 write cycles.

logical block over a bigger memory area.

*Dependencies:* [SRS\_MemHwAb\_14013] Writing of "immediate" data must not be delayed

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

**service to invalidate a logical block**

currently in process.

data appropriately.

option but not required.

memory technology).

**6.1.1.3.28 [SRS\_MemHwAb\_14012] Spreading of write access**

vendor.

27 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

**6.1.1.3.29 [SRS\_MemHwAb\_14013] Writing of immediate data shall not be** 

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

⌋(RS\_BRF\_01816)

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

**6.1.1.3.30 [SRS\_MemHwAb\_14032] The FEE and EA modules shall provide an** 

**erase service that operates only on complete logical blocks containing** 

*Description:* The FEE and EA modules shall provide an erase service that operates only on complete logical blocks containing immediate data. *Rationale:* SRS\_MemHwAb\_14013 requires pre-erased memory, therefore this memory

*Dependencies:* [SRS\_MemHwAb\_14013] Writing of "immediate" data must not be delayed *Supporting Material:* - This service should only be called by a special application like e.g.

areas have to be somehow erasable.

diagnostics.

be (left) erased.

28 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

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

29 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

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

<span id="page-29-0"></span>**6.1.2 Memory Abstraction Interface**

shown in [Figure 1.](#page-5-1)

**6.1.2.1 General**

⌈

**modules** 

*Type:* Valid

⌈

30 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

services of the underlying memory abstraction modules that are required for

The initialization routines and the job processing functions are not mapped

memory abstraction module (FEE or EA module) by using a device index.

*Description:* The Memory Abstraction Interface shall provide uniform access to those API

**6.1.2.1.2 [SRS\_MemHwAb\_14020] The Memory Abstraction Interface shall allow the** 

*Description:* The Memory Abstraction Interface shall allow the selection of an underlying

*Use Case:* The NVRAM Manager uses a device index for selecting the appropriate

This requirement shall replace [BSW12173].

**6.1.2.2.1 [SRS\_MemHwAb\_14021] The Memory Abstraction Interface shall allow the pre-compile time configuration of the number of underlying memory** 

memory abstraction module.

**selection of an underlying memory abstraction module by using a device** 

usage within the NVRAM manager.

by the memory abstraction interface. *Rationale:* Allow usage of memory abstraction modules by one uniform interface. *Use Case:* Allow the upper layer module access to internal and external memory

devices without any difference.

Further comments:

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

⌈

⌈

31 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

configuration of the number of underlying memory abstraction modules.

another ECU uses both internal plus external EEPROM (thus needing two

*Description:* The Memory Abstraction Interface shall allow the pre-compile time

EA modules).

functionality.

*Supporting Material:* This requirement shall replace [BSW12175].

*Use Case:* One ECU only uses internal EEPROM (thus needing one EA module),

This requirement shall replace [BSW12174].

**6.1.2.3.1 [SRS\_MemHwAb\_14022] The Memory Abstraction Interface shall preserve the functionality of the underlying memory abstraction module**

*Description:* The Memory Abstraction Interface shall preserve the functionality of the

*Use Case:* The memory abstraction modules abstract from all hardware properties, the

underlying memory abstraction module. It shall not provide additional

Memory Abstraction Interface does not need to add anything (it only is

needed to access more than one memory abstraction module).

*Type:* Valid

*Dependencies:* --

**6.1.2.3 Normal Operation**

*Type:* Valid

*Dependencies:* --

**6.1.2.4 Fault Operation**

*Rationale:* Simplicity, efficiency

⌋(RS\_BRF\_01000,RS\_BRF\_01800)

⌋(RS\_BRF\_01808)

⌈

⌈

*Rationale:* Flexibility

*Supporting Material:* WP Architecture

32 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

**6.1.2.4.1 [SRS\_MemHwAb\_14023] The Memory Abstraction Interface shall only check those parameters that are used within the interface itself**

Layer

are used within the interface itself and that are not passed to the underlying

development error detection switch). The block address shall not be

*Description:* The Memory Abstraction Interface shall only check those parameters that

For the Onboard Device Abstraction the same requirements like for the Memory Hardware Abstraction apply. One member of the Onboard Device Abstraction is the

**6.2.1.1 [SRS\_MemHwAb\_14017] The EA module shall extend the functional** 

*Description:* The EEPROM Abstraction Layer (EA) shall extend the functional scope of an

*Use Case:* The NVRAM manager shall not need to be changed if the underlying EEPROM drivers and devices change.

EEPROM driver. In addition to the properties of an EEPROM driver, the EA shall work on a virtual 32bit address space and it shall abstract completely from the limitation of erase / write cycles given by the underlying device.

*Use Case:* The device index may be checked (depending on the setting of the

memory abstraction modules. *Rationale:* Simplicity, efficiency: avoid double checking of parameters.

checked.

*Supporting Material:* This requirement shall replace [BSW12176].

<span id="page-32-1"></span>**6.2 Non-Functional Requirements (Qualities)**

*Rationale:* Uniform handling of all EEPROM devices.

*Supporting Material:* AUTOSAR SRS EEPROM driver

*Type:* Valid

*Dependencies:* --

<span id="page-32-0"></span>**6.1.3 Onboard Device Abstraction**

<span id="page-32-2"></span>**6.2.1 Memory Abstraction Modules**

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01000,RS\_BRF\_01800)

**scope of an EEPROM driver**

⌋(RS\_BRF\_02232)

Watchdog Interface.

⌈

33 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

internal flash driver. It shall have the same functional scope and API as an

**6.2.1.2 [SRS\_MemHwAb\_14018] The FEE module shall extend the functional** 

*Description:* The Flash EEPROM Emulation (FEE) shall extend the functional scope of an

*Use Case:* The NVRAM manager shall not need to be changed if the underlying flash

**6.2.2.1.1 [SRS\_MemHwAb\_14024] The Memory Abstraction Interface shall preserve** 

*Description:* The Memory Abstraction Interface shall preserve the timing behavior of the

**the timing behavior of the underlying memory abstraction modules and their** 

underlying memory abstraction modules and their APIs by 1:1 mapping of the Memory Abstraction Interface API to the memory abstraction modules'

The write service of the Memory Abstraction Interface is directly mapped to the write service of an underlying memory abstraction module (FEE or EA).

drivers and devices change.

AUTOSAR SRS Flash driver

*Dependencies:* [SRS\_MemHwAb\_14017] Scope of EEPROM Abstraction Layer

**scope of an internal flash driver**

EA module. *Rationale:* Uniform handling of all flash devices.

*Supporting Material:* AUTOSAR SRS EEPROM driver

⌋(RS\_BRF\_01000,RS\_BRF\_01800)

<span id="page-33-0"></span>**6.2.2 Memory Abstraction Interface**

**6.2.2.1 Timing Requirements**

**APIs**

*Type:* Valid

*Use Case:* Example:

*Dependencies:* --

API

*Rationale:* Simplicity, efficiency

*Supporting Material:* WP Architecture

⌋( RS\_BRF\_01000,RS\_BRF\_01800)

⌈

*Type:* Valid

⌈

34 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

This requirement shall replace [BSW12177].

Layer

For the Onboard Device Abstraction the same requirements like for the Memory Hardware Abstraction apply. One member of the Onboard Device Abstraction is the

<span id="page-34-0"></span>**6.2.3 Onboard Device Abstraction**

Watchdog Interface.

35 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer

<span id="page-35-0"></span>**7 References**

<span id="page-35-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-35-2"></span>**7.2 Related standards and norms**

None

[5] Software Standardization Template

[4] General Requirements on SPAL

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

[1] List of Basic Software Modules

[2] Layered Software Architecture

36 of 36 Document ID 116: AUTOSAR\_SRS\_MemoryHWAbstractionLayer

Layer