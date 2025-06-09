Hardware Abstraction Layer

• Editorial changes

• Set items from draft to valid: SRS\_ MemHwAb\_14034, SRS\_MemHwAb\_ 14035, SRS\_MemHwAb\_14036, SRS\_ MemHwAb\_14037, SRS\_MemHwAb\_ 14038, SRS\_MemHwAb\_14039, SRS\_ MemHwAb\_14040, SRS\_MemHwAb\_ 14041, SRS\_MemHwAb\_14042, SRS\_ MemHwAb\_14043, SRS\_MemHwAb\_ 14044, SRS\_MemHwAb\_14045, SRS\_ MemHwAb\_14046, SRS\_MemHwAb\_ 14047, SRS\_MemHwAb\_14048, SRS\_ MemHwAb\_14049, SRS\_MemHwAb\_ 14050, SRS\_MemHwAb\_14051, SRS\_ MemHwAb\_14052, SRS\_MemHwAb\_ 14053, SRS\_MemHwAb\_14054, SRS\_ MemHwAb\_14055, SRS\_MemHwAb\_ 14056, SRS\_MemHwAb\_14057

• Added MemAcc and Mem related

• No content changes

requirements (SRS\_MemHwAb\_14033 to SRS\_MemHwAb\_14056) due to Memory stack rework concept

**Document Title** Requirements on Memory

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

**Document Identification No** 116

Layer

• Changed Document Status from Final to

• Added Requirements Tracing chapter

• Requirements linked to BSW features

• Requirements linked to BSW features

• formal rework for requirements tracing

• requirements reworked according to

• requirements linked to BSW & RTE

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

TPS\_STDT\_00078

• Legal disclaimer revised

• Legal disclaimer revised

features

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

2 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.0 AUTOSAR

2006-05-16 2.0.0 AUTOSAR

Layer

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Layer

[1 Scope of Document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Functional Overview](#page-8-0) 9

[5 Requirements Tracing](#page-10-0) 11

[6 Requirements Specification](#page-11-0) 12

[7 References](#page-33-0) 34

4 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

[6.1 Functional Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.1 Memory Abstraction Modules](#page-11-2) . . . . . . . . . . . . . . . . . . . 12 [6.1.1.1 Configuration](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.1.2 Initialization](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.1.1.3 Normal Operation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . 16 [6.1.1.4 Shutdown Operation](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [6.1.1.5 Fault Operation](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [6.1.2 Memory Abstraction Interface](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [6.1.2.1 General](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.1.2.2 Configuration](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [6.1.2.3 Normal Operation](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [6.1.2.4 Fault Operation](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [6.1.3 Onboard Device Abstraction](#page-30-2) . . . . . . . . . . . . . . . . . . . 31 [6.2 Non-Functional Requirements \(Qualities\)](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [6.2.1 Memory Abstraction Modules](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [6.2.2 Memory Abstraction Interface](#page-31-2) . . . . . . . . . . . . . . . . . . . 32 [6.2.2.1 Timing Requirements](#page-31-3) . . . . . . . . . . . . . . . . . . 32 [6.2.3 Onboard Device Abstraction](#page-32-0) . . . . . . . . . . . . . . . . . . . 33

[4.1 Memory Access Module](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Memory Driver](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.3 EEPROM Abstraction Layer](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.4 Flash EEPROM Emulation](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.5 Memory Abstraction Interface](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

Layer

This document specifies requirements on the modules making up the Memory Hardware Abstraction Layer (MemHwA). The picture below shows the architecture and con-

MEMACC

<span id="page-4-1"></span>MEM\_DFLS MEM\_EEP MEM\_PFLS MEM\_EXFLS

**Figure 1.1: Components and Interfaces of the Memory Hardware Abstraction Layer**

The Flash EEPROM Emulation (FEE) module and EEPROM Abstraction (EA) module shall provide a block based addressing scheme and a configurable, "virtually unlimited" number of erase-write-cycles. Thus, the upper layer module (the NVRAM manager)

The Memory Access (MemAcc) module shall abstract from the addressing scheme of the underlying memory (Mem) drivers and provide an address based addressing scheme. Also, it provides a device-agnostic address-based memory interface to maintain the access coordination of different upper layer modules like NvM, BndM or OTA client compenent and the synchronization of the hardware access. Thus, the upper layer module (FEE, EA, BndM, etc.) needs not be changed if the underlying Mem

The Memory Abstraction Interface (MemIf) shall replace the driver interface layers (EEPROM and flash interface) and allow the NVRAM manager to access several mem-

Instead of the combination of FEE / flash driver and / or EA / EEPROM driver, a vendor specific library might be used that provides the same functionality and API as those memory abstraction modules. The internals of such a library are of no concern as long as the functionality and API are supported. In case the vendor library replaces all needed FEE and EA modules, the Memory Abstraction Interface shall only be a bunch

5 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

needs not be changed if the underlying memory driver and device is changed.

MEMIF BNDM OTA Client

<span id="page-4-0"></span>**1 Scope of Document**

drivers and devices are changed.

of macros.

ory abstraction modules (FEE and EA modules).

text of this Memory Hardware Abstraction Layer.

NVM

FEE EA

Layer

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

6 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

Layer

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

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

• Initialization

the following headlines (where applicable):

Layer

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

that are not included in the [\[1,](#page-33-1) AUTOSAR glossary].

FEE Flash EEPROM Emulation EA EEPROM Abstraction Layer MemIf Memory Abstraction Interface

MemAcc Memory Access module BndM Bulk non-volatile data Manager OTA client Over The Air software update client

MCU Microcontroller unit MPU Microprocessor unit

to be known.

AP AUTOSAR Adaptive Platform CP AUTOSAR Classic Platform

**Abbreviation / Acronym: Description:**

Mem Memory Driver

The glossary below includes acronyms and abbreviations relevant to this document

(Logical) Block Continuous area of memory that can be individually addressed by the module

Page Smallest amount of memory that can be written in one pass. Sector Smallest amount of memory that can be erased in one pass.

Sector Batch Combination of multiple consecutive sectors of the same size

Acc Address Area Combination of multiple Sub Address Area

Sub Address Area Combination of multiple non-contiguous sectors of the same size; used by Mem

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

8 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

statically configurable (pre-compile time).

user (i.e. for read / write / erase / compare operations). The block size is

Layer

The Memory Access (MemAcc) Module shall abstract any hardware dependency to the upper layer module which makes the memory access completely technology inde-

By abstracting the memory mapping in the Memory Access Module, the upper layer module doesn't need to know the physical segmentation of the underlying memory technology because the Memory Access module provides a contiguous logical memory

The Memory Access Module shall handle all hardware independent functionality, such as iteration over multiple flash pages to program large memory areas. Apart from that it shall provide access coordination of different upper layer modules like NvM, BndM or

The Memory Driver (Mem) shall provide a memory device agnostic interface to support all kinds of memory devices like flash, EEPROM, phase change memory (PCM), RAM,

It supports basic services for reading, writing, and erasing of memory devices based

In contrast to the FLS and EEP Driver, the Memory Driver works on physical addresses

The EEPROM Abstraction Layer (EA) shall extend the EEPROM driver such that it provides upper layer modules with a virtual segmentation on a linear address space and a "virtually limitless" number of erase / write cycles. Apart from that it shall provide

The Flash EEPROM Emulation (FEE) shall emulate the behavior of the EEPROM Abstraction Layer on flash memory technology. Thus it shall have the same functional scope and API as the EEPROM Abstraction Layer and allow for a similar configuration

9 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

OTA client compenent and the synchronization of the hardware access.

<span id="page-8-0"></span>**4 Functional Overview**

<span id="page-8-1"></span>**4.1 Memory Access Module**

area for the upper layer module.

<span id="page-8-2"></span>**4.2 Memory Driver**

on the physical segmentation.

and supports data and code memory access.

<span id="page-8-3"></span>**4.3 EEPROM Abstraction Layer**

the same functionality as an EEPROM driver.

based on that of the underlying flash driver and flash device.

<span id="page-8-4"></span>**4.4 Flash EEPROM Emulation**

pendent.

etc.

Layer

<span id="page-9-0"></span>**4.5 Memory Abstraction Interface**

uniform linear address space.

The Memory Abstraction Interface (MemIf) shall abstract from the number of underlying FEE or EA modules and provide upper layer modules with a virtual segmentation on a

10 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

Layer

[\[SRS\\_MemHwAb\\_14014\]](#page-27-1) [\[SRS\\_MemHwAb\\_14015\]](#page-27-2)

[\[SRS\\_MemHwAb\\_14017\]](#page-31-4) [\[SRS\\_MemHwAb\\_14018\]](#page-31-5) [\[SRS\\_MemHwAb\\_14019\]](#page-28-3) [\[SRS\\_MemHwAb\\_14022\]](#page-30-3)

[\[SRS\\_MemHwAb\\_14017\]](#page-31-4) [\[SRS\\_MemHwAb\\_14018\]](#page-31-5) [\[SRS\\_MemHwAb\\_14019\]](#page-28-3) [\[SRS\\_MemHwAb\\_14022\]](#page-30-3) [\[SRS\\_MemHwAb\\_14024\]](#page-31-6) [\[SRS\\_MemHwAb\\_14048\]](#page-19-0)

[\[SRS\\_MemHwAb\\_14019\]](#page-28-3) [\[SRS\\_MemHwAb\\_14020\]](#page-29-1) [\[SRS\\_MemHwAb\\_14021\]](#page-29-2) [\[SRS\\_MemHwAb\\_14039\]](#page-15-2) [\[SRS\\_MemHwAb\\_14042\]](#page-16-0) [\[SRS\\_MemHwAb\\_14046\]](#page-18-0)

[\[SRS\\_MemHwAb\\_14031\]](#page-24-0) [\[SRS\\_MemHwAb\\_14034\]](#page-12-0) [\[SRS\\_MemHwAb\\_14038\]](#page-15-3) [\[SRS\\_MemHwAb\\_14044\]](#page-17-0)

[\[SRS\\_MemHwAb\\_14001\]](#page-13-0) [\[SRS\\_MemHwAb\\_14002\]](#page-14-0) [\[SRS\\_MemHwAb\\_14010\]](#page-24-1) [\[SRS\\_MemHwAb\\_14013\]](#page-26-1) [\[SRS\\_MemHwAb\\_14026\]](#page-14-1) [\[SRS\\_MemHwAb\\_14028\]](#page-25-0) [\[SRS\\_MemHwAb\\_14029\]](#page-24-2) [\[SRS\\_MemHwAb\\_14032\]](#page-26-2)

[\[SRS\\_MemHwAb\\_14005\]](#page-22-0) [\[SRS\\_MemHwAb\\_14006\]](#page-23-0) [\[SRS\\_MemHwAb\\_14007\]](#page-23-1) [\[SRS\\_MemHwAb\\_14009\]](#page-23-2)

[\[SRS\\_MemHwAb\\_14014\]](#page-27-1) [\[SRS\\_MemHwAb\\_14015\]](#page-27-2)

[\[SRS\\_MemHwAb\\_14002\]](#page-14-0) [\[SRS\\_MemHwAb\\_14012\]](#page-25-1)

[\[SRS\\_MemHwAb\\_14002\]](#page-14-0) [\[SRS\\_MemHwAb\\_14012\]](#page-25-1)

[\[SRS\\_MemHwAb\\_14015\]](#page-27-2) [\[SRS\\_MemHwAb\\_14051\]](#page-20-0)

[\[SRS\\_MemHwAb\\_14016\]](#page-28-2)

[\[SRS\\_MemHwAb\\_14024\]](#page-31-6)

[\[SRS\\_MemHwAb\\_14057\]](#page-11-4)

[\[SRS\\_MemHwAb\\_14057\]](#page-11-4)

[\[SRS\\_MemHwAb\\_14016\]](#page-28-2)

[\[SRS\\_MemHwAb\\_14053\]](#page-20-1)

[\[SRS\\_MemHwAb\\_14023\]](#page-30-4)

The following table references the features specified in [\[2\]](#page-33-2) and links to the fulfillments

<span id="page-10-0"></span>**5 Requirements Tracing**

<span id="page-10-9"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-10-7"></span>**[RS\_BRF\_01800]** AUTOSAR non-volatile memory

<span id="page-10-6"></span>**[RS\_BRF\_01808]** AUTOSAR non-volatile memory

<span id="page-10-3"></span>**[RS\_BRF\_01812]** AUTOSAR non-volatile memory

<span id="page-10-1"></span>**[RS\_BRF\_01816]** AUTOSAR non-volatile memory

<span id="page-10-2"></span>**[RS\_BRF\_01832]** AUTOSAR non-volatile memory shall

memory blocks

<span id="page-10-10"></span>**[RS\_BRF\_01840]** AUTOSAR non-volatile memory

<span id="page-10-4"></span>**[RS\_BRF\_01848]** AUTOSAR non-volatile memory

<span id="page-10-5"></span>**[RS\_BRF\_01850]** AUTOSAR non-volatile memory

<span id="page-10-8"></span>**[RS\_BRF\_02040]** AUTOSAR BSW and RTE shall

reliability

<span id="page-10-12"></span>**[RS\_BRF\_02232]** AUTOSAR shall support development

<span id="page-10-11"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

**Requirement Description Satisfied by**

corruption detection and protection

the BSW in a hardware independent and a hardware dependent layer

functionality shall be divided into a hardware dependent and independent layer

handling shall support different kinds

functionality shall organize persistent data based on logical memory blocks

of memory hardware

execution of jobs

functionality shall support the prioritization and asynchronous

handle logical memory blocks independent of its physical address

functionality shall provide mechanisms to enhance hardware

ensure data consistency

with run-time assertion checks

**Table 5.1: RequirementsTracing**

11 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

functionality shall secure integrity of

functionality shall be able to cope with hardware lifetime constraints

of these.

Layer

<span id="page-11-0"></span>**6 Requirements Specification**

<span id="page-11-4"></span>**[SRS\_MemHwAb\_14057] MemAcc module shall allow the configuration of the non-contiguous physical memory areas of different memory devices to a logical**

The following constraints shall be considered:

2. Address areas can span multiple memory devices

the according physical memory segmentation

5. Only one job per address area is allowed

logical memory area

implementation.

4. Within a sub-address area, only one sector size is allowed

1. Encapsulate hardware dependencies from upper layer modules 2. Simplify the memory acess by providing a logical address space

4. Enable merging of memory areas from different memory devices

active software and one address area for inactive software.

12 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

3. BndM with non-contiguous physical memory.

3. Enable merging non-contiguous physical address areas to a contiguous

1. Combination of internal and external memory devices to one address area for the OTA software update use case. The combination of the different physical areas to one logical address area simplifies the OTA client

2. The OTA software update client use case may need one address area for

MemAcc module shall allow the configuration of non-contiguous physical memory areas of different memory devices to a logical address area. The configuration parameters shall be used by the configuration tool to generate the memory areas allocated to each upper layer module.

1. An address area can only be assigned to one upper layer module

3. Start address and length of memory access requests need to be aligned to

<span id="page-11-1"></span>**6.1 Functional Requirements**

<span id="page-11-2"></span>**6.1.1 Memory Abstraction Modules**

<span id="page-11-3"></span>**6.1.1.1 Configuration**

**address area** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01816,](#page-10-1) [RS\\_BRF\\_01832\)](#page-10-2)*

Layer

Logical

**Figure 6.1: Overview of Address Translation/Mapping**

<span id="page-12-0"></span>**[SRS\_MemHwAb\_14034] MemAcc module shall allow the configuration of the**

the assigned priority for each upper layer module (address area).

1. Prioritization of writing crash data while OTA update running in the

2. OTA software update in combination with FEE and shared hardware

13 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

MemAcc module shall allow the configuration of the priority for different logical

This configuration parameter shall be used by the configuration tool to generate

2. Typically, code- and data flash share the same flash controller, therefore the write access of different upper layer modules or different CPUs needs to be

Physical

**priority for different logical address areas** d

address areas.

background.

prioritized/synchronized.

1. Shared data flash access of BNDM and FEE.

resources between code and data flash

3. FEE and HSM with shared data flash

Sector Batch

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01812\)](#page-10-3)*

–

Sector Batch

Layer

Address Area

AUTOSAR CP R23-11

Sub Address

Sub Address

Sub Address

Area

Area

Area

**[SRS\_MemHwAb\_14035] MemAcc module shall support variant mapping** d

to one virtual address area at initialization time.

*Use Case:* OTA software update use case with active/inactive memory areas.

**[SRS\_MemHwAb\_14036] Mem driver shall be statically configurable** d

*Use Case:* Physical segmentation needs to be considered by upper layer modules to align

<span id="page-13-0"></span>**[SRS\_MemHwAb\_14001] The FEE and EA modules shall allow the configuration**

the block numbers according to the block start addresses.

requiring a lookup table to map logical to physical addresses. 5

14 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

blocks to the underlying physical memory technology.

The FEE and EA modules shall allow the configuration of the alignment of the

This configuration parameter shall be used by the configuration tool to generate

1) Ease handling of blocks inside the FEE and EA modules by aligning logical

2) Allow for FEE and EA modules to calculate block start addresses instead of

**of the alignment of the start and end addresses of logical blocks** d

start and end addresses of logical blocks.

shall be done at startup time.

technology specific attributes.

memory access requests.

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

–

*Rationale:* Basic configuration

–

*Description:* MemAcc module shall support variant mapping of two physical address areas

For OTA software update use cases with an active and inactive memory area, the memory access from the OTA software update client shall always work with the same address area. Therefore, a variant mapping of two physical memory areas is necessary to one logical address area is needed. The variant selection

The Mem driver shall allow the configuration of the physical attributes of a memory device like the memory segmentation or any memory device

Layer

4

1) The Freescale Star12 has an internal EEPROM with 4 byte sector and 2 byte page size. By aligning the block start and end addresses to 4 byte boundaries the handling of blocks can be simplified since read-modify-write behavior is no

2) Example: The address alignment is set to 4 (bytes). The first logical block gets the block number 1, its start address is 0 (a device specific base address is added by the underlying memory driver). The block size is 22 bytes, so it takes up 6 4-byte "pages". The next logical block should then get not the number 2 but the number 7, thus allowing the memory abstraction module to

An external flash device is specified for 10.000 erase cycles per erase unit. A

The FEE has to make sure that this logical block can be written 50.000 times while at the same time no flash cell must be erased more than 10.000 times.

The implementation stores the block number in non-volatile memory e.g. to mark the start or end of a logical block. When these numbers would be used, that marker could not be found / distinguished from an empty EEPROM or flash

deduce that its start address is 24 ((block number -1) \* page size).

<span id="page-14-0"></span>**[SRS\_MemHwAb\_14002] The FEE and EA modules shall allow the configuration**

*Description:* The FEE and EA modules shall allow the configuration of a required number of

logical block is configured that requires 50.000 erase cycles.

<span id="page-14-1"></span>**[SRS\_MemHwAb\_14026] The block numbers 0x0000 and 0xFFFF shall not be**

15 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

*Description:* The block numbers 0x0000 and 0xFFFF shall not be used by the memory abstraction module / generated by the configuration tool. *Rationale:* These numbers can not be distinguished from the erased value of a flash or

**of a required number of write cycles for each logical block** d

write cycles for each logical block.

*Dependencies:* [SRS\_MemHwAb\_14012] Spreading of write access

c*[\(RS\\_BRF\\_01848,](#page-10-4) [RS\\_BRF\\_01850,](#page-10-5) [RS\\_BRF\\_01816\)](#page-10-1)*

EEPROM device.

memory.

–

*Rationale:* Abstract from hardware properties of underlying physical devices.

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

**used** d

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-10-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-10-1)*

–

–

longer needed.

Layer

**[SRS\_MemHwAb\_14037] MemAcc module and Mem driver shall provide an inter-**

<span id="page-15-3"></span>**[SRS\_MemHwAb\_14038] MemAcc module and Mem driver shall provide asyn-**

*Description:* MemAcc module and Mem driver shall provide asynchronous functions for

*Use Case:* Memory access functions must be non-blocking since the upper layer modules

<span id="page-15-2"></span>**[SRS\_MemHwAb\_14039] MemAcc module and Mem driver shall support optional**

*Rationale:* The erase service is not needed for all memory device technologies, e.g.,

1. Memory device technologies which don't need an erase service

5

16 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

MemAcc module and Mem driver shall provide measures to make Mem driver services optional and indicate to the upper layer module that a specific service

Before initialization, MemAcc module and Mem driver are inactive.

all states and all global variables of the module.

MemAcc module and Mem driver shall provide an interface for initialization of

<span id="page-15-0"></span>**6.1.1.2 Initialization**

**face for initialization** d

*Dependencies:* –

*Rationale:* Basic functionality *Use Case:* ECU initialization.

–

**chronous memory access functions** d

*Rationale:* Basic functionality

–

is not available.

phase change memory (PCM).

2. Read-only Mem drivers

*Dependencies:* –

c*[\(RS\\_BRF\\_01812\)](#page-10-3)*

*Supporting Material:*

**services** d

*Description:*

*Use Case:*

*Dependencies:* –

accessing memory devices.

expect an asynchronous interface.

<span id="page-15-1"></span>**6.1.1.3 Normal Operation**

*Description:*

*Supporting Material:*

c*()*

Layer

4

**[SRS\_MemHwAb\_14040] MemAcc module and Mem driver shall provide a syn-**

*Description:* MemAcc module and Mem driver shall provide a synchronous function which

**[SRS\_MemHwAb\_14041] MemAcc module shall provide a job notification mech-**

<span id="page-16-0"></span>**[SRS\_MemHwAb\_14042] MemAcc module shall support multiple Mem drivers for**

*Description:* MemAcc module shall support multiple memory drivers for different types of memory (internal/external program flash, data flash, RAM, etc).

*Rationale:* Different memory device technologies require different memory driver

with different memory drivers

notify the upper layer module about the completion of a memory job request.

1. OTA software requires code memory access as well as data memory access

2. Usage of internal and external memory for OTA software updates

17 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

*Description:* MemAcc module and Mem driver shall provide a notification mechanism to

*Rationale:* Provide memory job processing status to the upper layer module. *Use Case:* Reduce runtime overhead for upper layer modules by providing a job

nontification mechanism.

implementations

returns the job processing status.

*Rationale:* Provide memory job processing status to the upper layer module.

*Supporting Material:*

c*[\(RS\\_BRF\\_01808\)](#page-10-6)*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01808\)](#page-10-6)*

c*()*

*Supporting Material:*

c*()*

**chronous status function** d

–

–

**anism for the upper layer modules** d

–

–

**different types of memory** d

Layer

**[SRS\_MemHwAb\_14043] Mem driver and shall support multiple instances of the**

*Description:* Mem driver shall support multiple instances of the same memory device.

memory devices of the same type.

*Rationale:* Memory instance handling enables the usage of the same driver for multiple

*Use Case:* The OTA software update use case requires multiple memory devices of the

<span id="page-17-0"></span>**[SRS\_MemHwAb\_14044] MemAcc module shall manage the memory job re-**

3. Synchronization of conflicting hardware access requests

*Rationale:* The MemAcc job management reduces the impact on upper layer modules and

**[SRS\_MemHwAb\_14045] MemAcc module and Mem driver shall provide mea-**

5

18 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

simplifies the implementation of the Mem drivers.

*Description:* The Mem driver shall provide measures for dynamic driver activation.

decrypted in RAM as needed.

MemAcc module shall manage the memory job requests from different upper

1. Splitting of access request according to the physical memory segmentation 2. Processing of parallel job requests of distinct memory sub address areas

4. Prioritization of conflicting memory job requests from different upper layer

5. Cancellation of job requests based on the physical memory segmentation,

For some safety use-cases, it is undesirable that the Mem driver is available in an executable form because the Mem driver might be accidently called and overwrites the applications memory. Therefore, the Mem driver needs to be dynamically downloaded to RAM or stored in encrypted form and just be

same type to expand the memory resources.

The MemAcc job management includes

from different upper layer modules

**same memory device** d

*Dependencies:* –

–

**quests from different upper layer modules** d

layer modules.

modules

–

**sures for dynamic driver activation** d

i.e. flash page/sector

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01812\)](#page-10-3)*

*Supporting Material:*

*Rationale:*

c*()*

Layer

4

<span id="page-18-0"></span>**[SRS\_MemHwAb\_14046] MemAcc module and Mem driver shall provide support**

*Description:* MemAcc module and Mem driver shall provide the support for 64-Bit address

Even though the typical CP ECUs don't need to address more than 4GBytes, for the OTA software update use case also CP MCUs need to be able to handle

more than 4GBytes if the memory is shared with a POSIX/AP MPU.

**[SRS\_MemHwAb\_14047] MemAcc module shall provide optional support for the**

*Description:* MemAcc module shall provide optional support for the initialization and main

19 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

Since not all Mem drivers might be available all the time for some safety usecases, the Mem drivers cannot directly be initialized/triggered by ECUM/

For some safety use-cases, it is not desired that the Mem driver is available in an executable form as the memory driver might be accidently called and overwrites the applications memory. In this case, the Mem driver needs to be either downloaded dynamically to RAM or stored in encrypted form and just be

**initialization and main function triggering of memory drivers** d

function triggering of Mem drivers.

decrypted in RAM as needed.

*Rationale:* 64-Bit address range is required to access more than 4GBytes memory.

*Use Case:* Safety use cases to prevent accidental overwriting of memory areas.

*Dependencies:* –

**for 64-Bit address range** d

–

range.

–

SCHM.

–

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01808\)](#page-10-6)*

c*()*

Layer

<span id="page-19-0"></span>**[SRS\_MemHwAb\_14048] Mem driver shall operate on physical segmentation/**

**[SRS\_MemHwAb\_14049] Mem driver shall use a standard binary format for dy-**

Since the MemAcc module shall not be hardware dependent, the Mem driver shall follow a standardized binary format so MemAcc can perform consistency checks for the activation of Mem drivers and provide a standardized method to

*Description:* The Mem driver shall use a standard binary format for dynamic driver

*Use Case:* Safety use cases to prevent accidental overwriting of memory areas.

**[SRS\_MemHwAb\_14050] Mem driver shall handle only one job at one time** d

*Description:* The Mem driver shall handle only one job (read, write or erase) at one time. Job requests during a running job shall be rejected.

the results are dependent on the execution order.

*Rationale:* Different operations like write and erase can't be handled at the same time and

20 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

call the Mem driver service functions.

be handled by MemAcc module.

*Rationale:* Simplify Mem driver implementation.

–

activation.

–

–

The Mem driver shall only operate on the physical segmentation/physical addresses defined by the memory device technology i.e., pages and sectors for flash memory. Operations on larger areas than the physical segmentation shall

**physical addresses** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01800\)](#page-10-7)*

**namic driver activation** d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c*()*

Layer

<span id="page-20-0"></span>**[SRS\_MemHwAb\_14051] Mem driver shall not buffer data** d

**[SRS\_MemHwAb\_14052] Mem driver multi-core type mapping** d

*Description:* The Mem driver shall support multi-core type II requirements

*Rationale:* Avoid copy unnecessary copy operations.

requirements. *Use Case:* Multi-core and safety use cases

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_02040\)](#page-10-8)*

*Dependencies:* –

–

–

**handle to propagate ECC errors** d

–

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_02040\)](#page-10-8)*

c*()*

*Description:* The Mem driver shall not buffer data. The Mem driver services shall use the data buffers that are passed by the MemAcc module.

> To provide the most flexibility and to enable usage of hardware protection mechanisms (safety use cases), Mem driver shall support multi-core type II

Typically, the Mem driver cannot detect an ECC error, thus cannot indicate an error to the upper layer module. Calling the Mem driver propagate ECC error API from a system ECC handler provides a way to propagate an ECC error using the normal fault handling mechanism to the Mem upper layer modules.

<span id="page-20-1"></span>**[SRS\_MemHwAb\_14053] Mem driver shall provide a function to a system ECC**

21 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

*Description:* Mem driver shall provide a function to a system ECC handle to propagate non-correctable memory ECC errors to the Mem drive. *Rationale:* Dealing with ECC errors needs to be done on a system level as the error reaction needs to be handled on system level as well.

Layer

**[SRS\_MemHwAb\_14054] MemAcc module shall provide a function to retrieve**

**[SRS\_MemHwAb\_14055]MemAcc module shall provide a lock function to enable/**

*Description:* MemAcc module shall provide lock function to enable/disable the direct

*Use Case:* BNDM use case writes the memory through MemAcc and reads the data

**[SRS\_MemHwAb\_14056] MemAcc module and Mem driver shall provide a**

22 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

*Description:* MemAcc module shall provide a generic function to access the hardware

*Rationale:* The generic function enables MemAcc to be hardware independent. *Use Case:* Hardware specific fault handling and additional hardware features not addressed by the standard MemAcc APIs.

**generic function to access the hardware specific functionalities** d

specific functionalities.

Upper layer modules need to know segmentation of physical memory to align MemAcc access requests. No reference in the configuration required by upper

Lock functionality is required to avoid the parallel access of the same memory through MemAcc (i.e., from FEE, BNDM & OTA client etc.) and directly from

*Description:* MemAcc module shall provide a function to retrieve memory segment

*Use Case:* OTA software update client with non-uniform sector layout

**memory segmentation information** d

–

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c*()*

c*()*

*Dependencies:* –

information

layer modules.

**disable the direct memory access from application** d

application.

directly.

–

–

memory access from application.

Layer

Physical address space Page size: 8 Bytes

100 Bytes

38 Bytes

32 Bytes

<span id="page-22-0"></span>**[SRS\_MemHwAb\_14005] The FEE and EA modules shall provide upper layer**

provide upper layer modules with a virtual 32bit address space.

*Rationale:* Abstract from hardware properties that would require changing the NVRAM manager if the underlying devices / drivers change.

1) Support systems with a high number of small blocks

The Flash EEPROM Emulation (FEE) and EEPROM Abstraction (EA) shall

These 32 bit virtual (logical) addresses shall consist of a 16 bit logical block identifier and a 16 bit address offset within this logical block. Thus the memory

(distinguishable) blocks per underlying physical device. Each block can have a

2) Support systems with a few big blocks like e.g. MMI systems (fonts, speech)

3) Allow NVRAM manager to encode block management information (e.g.

<span id="page-22-1"></span>Note: Sizes not shown to scale

**Figure 6.2: Virtual vs. physical address space**

23 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

block type) in the logical block identifier (by making it big enough)

abstraction layer shall support a (theoretical) number of 65534 logical

**modules with a virtual 32bit address space** d

(theoretical) size of 64 KBytes.

or navigation (maps, routes).

*Dependencies:* [SRS\_MemHwAb\_14026] Don't use certain block numbers

Block 1

100 Bytes

32 Bytes

Virtual address space Page size: 64 KBytes

Block 2

38 Bytes

Block 3

Figure [6.2:](#page-22-1) Virtual vs. physical address space

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01832\)](#page-10-2)*

16 Bit Block Number

16 Bit Block Offset

Layer

Block #1 with 32 byte uses 4 pages, no internal residue

Block #5 with 100 byte uses 13 pages, 4 byte internal residue

Block #17 with 38 byte uses 5 pages, 2 byte internal residue

<span id="page-23-0"></span>**[SRS\_MemHwAb\_14006] The start address for a block erase or write operation**

every block erase / write request starts at address offset zero.

<span id="page-23-1"></span>**[SRS\_MemHwAb\_14007] The start address and length for reading a block shall**

*Use Case:* Optimization of FEE and EA, simplify configuration and implementation.

The start address for a block erase or write operation shall always be aligned to

In other words: The offset shall be ignored for block erase / write requests,

drivers if virtual 64K boundaries are mapped to physical sector / page

Allow optimized erase / write operations in underlying emulation modules and

Just to make this clear: you can not erase or write only parts of the configured

The start address and length for reading a block shall not be limited to a certain alignment, i.e. it shall be possible to read one byte starting from any memory

This allows reading a logical block in several passes, e.g. needed for CRC

Note 1: If there are certain hardware properties that require an alignment of the read address, e.g. only 32bit aligned read possible, this shall be handled by the

Note 2: This requirement shall allow the NVRAM manager to do a byte-wise read access on a logical block, it does not require the NVRAM manager to do

The FEE and EA modules shall provide an unambiguous conversion between the logical linear addresses and the addresses used to access the underlying

<span id="page-23-2"></span>**[SRS\_MemHwAb\_14009] The FEE and EA modules shall provide a conversion**

**between the logical linear addresses and the physical memory addresses** d

*Rationale:* The physical device and the start address of a logical block shall be derived

*Use Case:* Transparent mapping of logical blocks to several physical non-volatile memory

5

24 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

**shall always be aligned to the virtual 64K boundary** d

the virtual 64K boundary.

block, it's either all or nothing.

boundaries.

**not be limited to a certain alignment** d

address.

calculation.

so.

devices.

underlying driver.

flash memory or EEPROM.

from the logical block identifier.

*Rationale:* Byte-wise reading of flash / EEPROM. *Use Case:* CRC calculation in the NVRAM manager.

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01832\)](#page-10-2)*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01832\)](#page-10-2)*

Layer

4

<span id="page-24-1"></span>**[SRS\_MemHwAb\_14010] The FEE and EA modules shall provide a write service**

*Description:* The FEE and EA modules shall provide a write service that operates only on

The memory addresses obtained by that conversion are address offsets to a device specific base address as described in the flash and EEPROM driver

The upper layer module shall only make one call to the Memory Abstraction Interface to write a logical block to non-volatile memory. If there are several passes needed to write all of the addressed memory area, this shall be handled

internally in the FEE or EA modules or the underlying device drivers.

<span id="page-24-2"></span>**[SRS\_MemHwAb\_14029] The FEE and EA modules shall provide a read service**

*Description:* The FEE and EA modules shall provide a read service that allows reading all or

<span id="page-24-0"></span>**[SRS\_MemHwAb\_14031] The FEE and EA modules shall provide a service that**

*Use Case:* Immediate data (crash data) has to be written, while a read operation is

*Dependencies:* [SRS\_MemHwAb\_14013] Writing of "immediate" data must not be delayed 5

25 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous operation like e.g. a read, write, erase or compare

*Dependencies:* –

c*[\(RS\\_BRF\\_01832\)](#page-10-2)*

specifications.

**that operates only on complete configured logical blocks** d

complete configured logical blocks. *Rationale:* Decouple the upper layer modules from driver internals.

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-10-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-10-1)*

*Supporting Material:*

*Description:*

–

**that allows reading all or part of a logical block** d

part of a logical block.

*Use Case:* Read functionality of the NVRAM manager.

**allows canceling an ongoing asynchronous operation** d

*Rationale:* Allow for reading of NV memory.

operation.

*Rationale:* Needed for writing "immediate" data.

currently in process.

–

Layer

4

<span id="page-25-0"></span>**[SRS\_MemHwAb\_14028] The FEE and EA modules shall provide a service to**

*Rationale:* To enable a data block to be marked as invalid by the upper layer.

The FEE and EA modules shall provide a service to invalidate a logical block. This shall be done by setting the module internal block management data

Note: Erasing the contents of the physical memory is an implementation option

If the configured number of write cycles for a logical block exceeds the number provided by the underlying physical device, the FEE or EA module has to provide sufficient mechanisms to spread the write requests for that logical block

Allow for "unlimited" number of write cycles while simultaneously preventing memory cells from being erased more often than specified by the hardware

An external flash device is specified for 10.000 erase cycles per erase unit. A

The FEE has to make sure that this logical block can be written 50.000 times while at the same time no flash cell must be erased more than 10.000 times.

This requirement replaces [BSW032] Spreading of write access and [SRS\_

logical block is configured that requires 50.000 write cycles.

LIBS\_08530] NVRAM block type - walking from MemSvc SRS.

26 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

*Dependencies:* [SRS\_MemHwAb\_14002] Configuration of number of required write cycles

Allow an application to mark data as outdated or no longer valid when physically erasing the data is not possible or not desirable (e.g. on flash

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-10-1)*

–

vendor.

c*[\(RS\\_BRF\\_01848,](#page-10-4) [RS\\_BRF\\_01850\)](#page-10-5)*

c*[\(RS\\_BRF\\_01812\)](#page-10-3)*

**invalidate a logical block** d

–

appropriately.

but not required.

memory technology).

<span id="page-25-1"></span>**[SRS\_MemHwAb\_14012] Spreading of write access** d

over a bigger memory area.

Layer

<span id="page-26-1"></span>**[SRS\_MemHwAb\_14013] Writing of immediate data shall not be delayed by internal management operations nor by erasing the memory area to be written to**

operations nor by erasing the memory area to be written to.

*Rationale:* Immediate data has to be written immediately (that's what the name implies) that is as fast as the underlying hardware allows.

*Use Case:* The FEE is reorganizing the blocks currently stored in flash when crash data

<span id="page-26-2"></span>**[SRS\_MemHwAb\_14032] The FEE and EA modules shall provide an erase service**

*Description:* The FEE and EA modules shall provide an erase service that operates only on complete logical blocks containing immediate data.

*Rationale:* SRS\_MemHwAb\_14013 requires pre-erased memory, therefore this memory

*Dependencies:* [SRS\_MemHwAb\_14013] Writing of "immediate" data must not be delayed

The modules of the Memory Abstraction Layer don't need any shutdown capabilities

27 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

(also there are no shutdown capabilities in the flash or EEPROM driver).

• This service should only be called by a special application like e.g.

• A possible implementation would be to invalidate the block containing

immediate data and subsequently force a re-organization of blocks. During this re-organization invalidated blocks shall not be copied to the new memory location, thus the memory area for the immediate data will be (left) erased.

areas have to be somehow erasable.

**that operates only on complete logical blocks containing immediate data** d

non-volatile memory.

available at all times.

has to be written.

diagnostics.

–

immediate write operations.

Writing of immediate data shall not be delayed by internal management

There has to be a pre-erased memory area for writing of immediate data

If internal management operations are under way when immediate data has to be written, they have to be interrupted until the data has been written to

If an ongoing hardware access, e.g. an erase operation, can not be aborted its runtime has to be taken into account as the maximum allowable delay for

d

*Description:*

*Dependencies:*

c*[\(RS\\_BRF\\_01816\)](#page-10-1)*

*Use Case:* –

c*[\(RS\\_BRF\\_01816\)](#page-10-1)*

<span id="page-26-0"></span>**6.1.1.4 Shutdown Operation**

*Supporting Material:*

*Supporting Material:*

Layer

<span id="page-27-1"></span>**[SRS\_MemHwAb\_14014] The FEE and EA modules shall detect possible data**

*Description:* The FEE and EA modules shall detect possible data inconsistencies due to

*Rationale:* The "user" shall not work on inconsistent data therefore it has to be recognized.

<span id="page-27-2"></span>**[SRS\_MemHwAb\_14015] The FEE and EA modules shall report possible data**

*Rationale:* Avoid "endless loops" in error reporting on every block read operation.

*Dependencies:* [SRS\_MemHwAb\_14014] Detection of data inconsistencies

*Use Case:* A write operation is interrupted or cancelled, the inconsistency is detected and reported upon the next read access to the affected memory area.

block has to be explicitly invalidated before it is overwritten.

28 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

1) A write operation is interrupted by a loss of power, after power-on-reset the possible inconsistency of data shall be detected upon the next read access to

2) A write operation is cancelled by the upper layer. Upon next read access to the affected memory area the possible data inconsistency shall be detected.

Depending on the implementation, the physical device and the point in the write operation at which the interrupt occurs the FEE or EA module might be able to determine that the operation has failed but not which was the block that should

The FEE and EA modules shall report possible data inconsistencies due to aborted / interrupted write operations to the DEM exactly once. After that the inconsistent memory area has to be marked such that no further errors are

Depending on the implementation and the point in the write operation at which the interrupt occurs the FEE or EA module might be able to determine that the operation has failed but not which was the block that should have been written. In this case a read operation on that block might return old (outdated) data to the caller if such data is available. If this is not desired from the application, the

**inconsistencies due to aborted / interrupted write operations** d

aborted / interrupted write operations.

the affected memory area.

have been written.

reported for that block.

c*[\(RS\\_BRF\\_00129,](#page-10-9) [RS\\_BRF\\_01840,](#page-10-10) [RS\\_BRF\\_02040\)](#page-10-8)*

c*[\(RS\\_BRF\\_00129,](#page-10-9) [RS\\_BRF\\_01840\)](#page-10-10)*

<span id="page-27-0"></span>**6.1.1.5 Fault Operation**

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**inconsistencies** d

*Description:*

*Supporting Material:*

Layer

<span id="page-28-2"></span>**[SRS\_MemHwAb\_14016] The FEE and EA modules shall not return inconsistent**

A write operation is interrupted or cancelled, the data of that block thus is inconsistent. This inconsistency is detected on the next read access to that

Providing default data for an inconsistent block is the job of the NVRAM

Depending on the implementation and the point in the write operation at which the interrupt occurs the FEE or EA module might be able to determine that the operation has failed but not which was the block that should have been written. In this case a read operation on that block might return old (outdated) data to the caller if such data is available. If this is not desired from the application, the

*Description:* The FEE and EA modules shall not return inconsistent data to the caller.

block, the data shall then not be returned to the caller.

block has to be explicitly invalidated before it is overwritten.

The following requirements have been taken over from the SPAL SRS on Memory Abstraction and have been adapted (in wording only) to the architectural concept shown

<span id="page-28-3"></span>**[SRS\_MemHwAb\_14019] The Memory Abstraction Interface shall provide uniform access to the API services of the underlying memory abstraction modules**

usage within the NVRAM manager.

the memory abstraction interface.

*Rationale:* Allow usage of memory abstraction modules by one uniform interface.

*Use Case:* Allow the upper layer module access to internal and external memory devices

5

29 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

Further comments:

without any difference.

The Memory Abstraction Interface shall provide uniform access to those API services of the underlying memory abstraction modules that are required for

The initialization routines and the job processing functions are not mapped by

*Dependencies:* [SRS\_MemHwAb\_14014] Detection of data inconsistencies

*Rationale:* The "user" shall not work on inconsistent data.

manager.

c*[\(RS\\_BRF\\_00129,](#page-10-9) [RS\\_BRF\\_01840\)](#page-10-10)*

<span id="page-28-0"></span>**6.1.2 Memory Abstraction Interface**

**data to the caller** d

*Use Case:*

*Supporting Material:*

in Figure [1.1.](#page-4-1)

*Description:*

*Dependencies:* –

d

<span id="page-28-1"></span>**6.1.2.1 General**

Layer

4

<span id="page-29-1"></span>**[SRS\_MemHwAb\_14020] The Memory Abstraction Interface shall allow the selection of an underlying memory abstraction module by using a device index**

*Description:* The Memory Abstraction Interface shall allow the selection of an underlying

*Use Case:* The NVRAM Manager uses a device index for selecting the appropriate

<span id="page-29-2"></span>**[SRS\_MemHwAb\_14021] The Memory Abstraction Interface shall allow the precompile time configuration of the number of underlying memory abstraction**

*Use Case:* One ECU only uses internal EEPROM (thus needing one EA module), another

30 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

configuration of the number of underlying memory abstraction modules.

ECU uses both internal plus external EEPROM (thus needing two EA modules).

This requirement shall replace [BSW12173].

*Description:* The Memory Abstraction Interface shall allow the pre-compile time

This requirement shall replace [BSW12174].

memory abstraction module (FEE or EA module) by using a device index.

This requirement shall replace [BSW12172].

c*[\(RS\\_BRF\\_01000,](#page-10-11) [RS\\_BRF\\_01800,](#page-10-7) [RS\\_BRF\\_01808\)](#page-10-6)*

*Rationale:* Requirement of the NVRAM Manager

WP Architecture

memory abstraction module.

SWS NVRAM Manager

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01808\)](#page-10-6)*

<span id="page-29-0"></span>**6.1.2.2 Configuration**

*Rationale:* Flexibility

*Dependencies:* –

c*[\(RS\\_BRF\\_01808\)](#page-10-6)*

*Supporting Material:*

*Supporting Material:*

**modules** d

d

Layer

<span id="page-30-3"></span>**[SRS\_MemHwAb\_14022] The Memory Abstraction Interface shall preserve the**

to access more than one memory abstraction module).

<span id="page-30-4"></span>**[SRS\_MemHwAb\_14023] The Memory Abstraction Interface shall only check**

For the Onboard Device Abstraction the same requirements like for the Memory Hardware Abstraction apply. One member of the Onboard Device Abstraction is the Watch-

31 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

This requirement shall replace [BSW12175].

**those parameters that are used within the interface itself** d

memory abstraction modules.

*Rationale:* Simplicity, efficiency: avoid double checking of parameters.

*Use Case:* The device index may be checked (depending on the setting of the

This requirement shall replace [BSW12176].

The Memory Abstraction Interface shall preserve the functionality of the underlying memory abstraction module. It shall not provide additional

The memory abstraction modules abstract from all hardware properties, the Memory Abstraction Interface does not need to add anything (it only is needed

The Memory Abstraction Interface shall only check those parameters that are used within the interface itself and that are not passed to the underlying

development error detection switch). The block address shall not be checked.

**functionality of the underlying memory abstraction module** d

functionality.

*Rationale:* Simplicity, efficiency

c*[\(RS\\_BRF\\_01000,](#page-10-11) [RS\\_BRF\\_01800\)](#page-10-7)*

<span id="page-30-0"></span>**6.1.2.3 Normal Operation**

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

dog Interface.

*Dependencies:* –

c*[\(RS\\_BRF\\_02232\)](#page-10-12)*

<span id="page-30-2"></span>**6.1.3 Onboard Device Abstraction**

*Dependencies:* –

<span id="page-30-1"></span>**6.1.2.4 Fault Operation**

Layer

<span id="page-31-0"></span>**6.2 Non-Functional Requirements (Qualities)**

*Rationale:* Uniform handling of all EEPROM devices.

drivers and devices change.

AUTOSAR SRS EEPROM driver

<span id="page-31-4"></span>**[SRS\_MemHwAb\_14017] The EA module shall extend the functional scope of an**

*Use Case:* The NVRAM manager shall not need to be changed if the underlying EEPROM

<span id="page-31-5"></span>**[SRS\_MemHwAb\_14018] The FEE module shall extend the functional scope of**

*Use Case:* The NVRAM manager shall not need to be changed if the underlying flash

<span id="page-31-6"></span>**[SRS\_MemHwAb\_14024] The Memory Abstraction Interface shall preserve the timing behavior of the underlying memory abstraction modules and their APIs** d

5

32 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

The Memory Abstraction Interface shall preserve the timing behavior of the underlying memory abstraction modules and their APIs by 1:1 mapping of the Memory Abstraction Interface API to the memory abstraction modules' API

*Dependencies:* [SRS\_MemHwAb\_14017] Scope of EEPROM Abstraction Layer

The EEPROM Abstraction Layer (EA) shall extend the functional scope of an EEPROM driver. In addition to the properties of an EEPROM driver, the EA shall work on a virtual 32bit address space and it shall abstract completely from

The Flash EEPROM Emulation (FEE) shall extend the functional scope of an internal flash driver. It shall have the same functional scope and API as an EA

the limitation of erase / write cycles given by the underlying device.

<span id="page-31-1"></span>**6.2.1 Memory Abstraction Modules**

c*[\(RS\\_BRF\\_01000,](#page-10-11) [RS\\_BRF\\_01800\)](#page-10-7)*

module.

c*[\(RS\\_BRF\\_01000,](#page-10-11) [RS\\_BRF\\_01800\)](#page-10-7)*

<span id="page-31-2"></span>**6.2.2 Memory Abstraction Interface**

<span id="page-31-3"></span>**6.2.2.1 Timing Requirements**

*Rationale:* Uniform handling of all flash devices.

drivers and devices change.

AUTOSAR SRS Flash driver

AUTOSAR SRS EEPROM driver

**EEPROM driver** d

*Dependencies:* –

**an internal flash driver** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

Layer

4

For the Onboard Device Abstraction the same requirements like for the Memory Hardware Abstraction apply. One member of the Onboard Device Abstraction is the Watch-

33 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

This requirement shall replace [BSW12177].

The write service of the Memory Abstraction Interface is directly mapped to the

write service of an underlying memory abstraction module (FEE or EA).

*Rationale:* Simplicity, efficiency

c*[\(RS\\_BRF\\_01000,](#page-10-11) [RS\\_BRF\\_01800\)](#page-10-7)*

<span id="page-32-0"></span>**6.2.3 Onboard Device Abstraction**

Example:

WP Architecture

*Use Case:*

*Supporting Material:*

dog Interface.

*Dependencies:* –

Layer

<span id="page-33-0"></span>**7 References**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-33-2"></span>[2] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

34 of 34 Document ID 116: AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

<span id="page-33-1"></span>[1] Glossary

Layer