**Document Title** Specification of Memory

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

**Document Identification No** 285

Abstraction Interface

• Editorial changes

MemIf\_00065

• Editorial changes

MemIf\_NA\_00999

sections'

reshaped

published

• Editorial changes

• Editorial changes

5

1 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

• Updated SWS\_MemIf\_00047

• Removed Obsolete status of SWS\_

• Changed SWS\_MemIf\_00999 to SWS\_

• Improve the structure of the 'error

• Cleanup diagrams in chapter 10

• Configuration layout added

• Chapter "7.1 Error classification" was

• Changed Document Status from Final to

• Updated tracing information

• Block result MEMIF\_BLOCK\_

• Links to requirements added

INCONSISTENT extended to blocks which can't be foundError classification

• Requirements linked to features, general and module specific requirements

• Timing requirement removed from

• "const" qualifier added to prototype of

• Editorial changes

• Editorial changes

• module's main function

function Fee\_Write

• Editorial changes

documentation

BSWGeneral

added

added

(clean-up)

• New configuration parameter FeeMainFunctionPeriod

• Removed chapter(s) on change

• Reworked according to the new SWS\_

• Scope attribute in tables in chapter 10

• Changes in file include structure

• Module short name changed

• Check for NULL pointer added

• Inter module checks detailed

• Requirement IDs for type definitions

• Consistency checking reformulated

reworked

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

2 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• Description of return values extended

• Variant requirement description added

• Return types of various APIs adapted

• Ranges of configuration parameters

• File include structure changed

• Legal disclaimer revised

• Legal disclaimer revised

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

adjusted

• File include structure updated

4

Administration • Initial Release

3 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-14-0) 15

5 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.1.1 Standard types](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.1 MemIf\\_StatusType](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2.2 MemIf\\_JobResultType](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3 Function definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.1 MemIf\\_Read](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.2 MemIf\\_Write](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.3.3 MemIf\\_Cancel](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.4 MemIf\\_GetStatus](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.5 MemIf\\_GetJobResult](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.6 MemIf\\_InvalidateBlock](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.7 MemIf\\_GetVersionInfo](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.8 MemIf\\_EraseImmediateBlock](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [8.4 Callback notifications](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5 Scheduled functions](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.6 Expected interfaces](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.6.1 Mandatory Interfaces](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.6.2 Optional Interfaces](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.6.3 Configurable interfaces](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 Error Classification](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Development Errors](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Runtime Errors](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 Production Errors](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4 Extended Production Errors](#page-13-5) . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[9 Sequence diagrams](#page-25-0) 26

[10 Configuration specification](#page-26-0) 27

[A Change history of AUTOSAR traceable items](#page-29-0) 30

[B Not applicable requirements](#page-30-0) 31

6 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

[lease R24-11](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.1.1 Added Specification Items in R24-11](#page-29-2) . . . . . . . . . . . . . . . 30 [A.1.2 Changed Specification Items in R24-11](#page-29-3) . . . . . . . . . . . . . 30 [A.1.3 Deleted Specification Items in R24-11](#page-29-4) . . . . . . . . . . . . . . 30

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-29-1)

[10.1 Containers and configuration parameters](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [10.1.1 MemIf](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [10.1.2 MemIfGeneral](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

«module» E a

«use»

«use»

«use»

«Peripheral» EEPROM

«use»

«module» Mem\_Eep

<span id="page-6-0"></span>**1 Introduction and functional overview**

«module» Fee

«use»

<span id="page-6-1"></span>«Peripheral» Flash Memory

«use»

«module» Mem\_Fls

modules) (see Figure [1.1\)](#page-6-1).

MemServices

MemHwA

MemAcc

Mem

Hardware

uniform linear address space.

This specification describes the functionality, API and configuration of the AUTOSAR Basic Software Module "Memory Abstraction Interface" (MemIf). This module allows the [\[1\]](#page-8-3) NVRAM manager to access several memory abstraction modules (FEE or EA

> «module» MemIf

«use»

«module» MemAcc

**Figure 1.1: Module overview of memory hardware abstraction layer**

The Memory Abstraction Interface (MemIf) shall abstract from the number of underlying [\[2\]](#page-8-4) FEE or [\[3\]](#page-8-5) EA modules and provide upper layers with a virtual segmentation on a

7 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

«use»

«use»

«module» NvM

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[4,](#page-8-6) AUTOSAR glossary].

**Abbreviation / Acronym: Description:**

EA EEPROM Abstraction

FEE Flash EEPROM Emulation

MemIf Memory Abstraction Interface

NvM NVRAM Manager

The glossary below includes acronyms and abbreviations relevant to the MemIf module

Address area Contiguous memory area in the logical address space. Typically, multiple physical memory sectors are combined to one logical address area. Fast Mode E.g. during startup / shutdown the underlying driver may be switched into fast mode in order to allow for fast reading / writing in those phases.

NVRAM manager and thus on the needs of a specific project. Slow Mode During normal operation the underlying driver may be used in slow mode in order to reduce

NVRAM manager and thus on the needs of a specific project. Vendor specific library A vendor specific library is an ICC-2 implementation of the FEE/FLS and EA/EEP modules

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

Note: Whether this is possible depends on the implementation of the driver and the capabilities of the underlying device. Whether it is done depends on the configuration of the

the resource usage in terms of runtime or blocking time of the underlying device /

Note: Whether this is possible depends on the implementation of the driver and the capabilities of the underlying device. Whether it is done depends on the configuration of the

respectively. It provides the same upper layer interface (API) and functionality as the

EEPROM Electrically Erasable and Programmable ROM (Read Only Memory)

LSB Least significant bit / byte (depending on context). Here it's bit.

MSB Most significant bit / byte (depending on context). Here it's bit.

communication media.

corresponding ICC-3 implementation.

Mem AUTOSAR Basic Software Module Memory Driver MemAcc AUTOSAR Basic Software Module Memory Access

NVRAM Non-volatile RAM (Random Access Memory)

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-3"></span>[1] Specification of NVRAM Manager

AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-8-4"></span>[2] Specification of Flash EEPROM Emulation

<span id="page-8-5"></span>[3] Specification of EEPROM Abstraction

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-8"></span>[6] General Requirements on SPAL

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-6"></span>[4] Glossary

AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-8-7"></span>[5] General Specification of Basic Software Modules

<span id="page-8-9"></span>[7] General Requirements on Basic Software Modules

<span id="page-8-10"></span>[8] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_RS\_MemoryHWAbstractionLayer

General], which is also valid for Memory Abstraction Interface.

quired specification for Memory Abstraction Interface.

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-8-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-10-0"></span>**5 Dependencies to other modules**

11 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

[\[SWS\\_MemIf\\_00042\]](#page-19-2)

[\[SWS\\_MemIf\\_00022\]](#page-17-1)

[\[SWS\\_MemIf\\_00024\]](#page-17-2)

[\[SWS\\_MemIf\\_00047\]](#page-23-4)

[\[SWS\\_MemIf\\_00065\]](#page-15-3)

[\[SWS\\_MemIf\\_00045\]](#page-22-2)

[\[SWS\\_MemIf\\_00040\]](#page-18-1)

[\[SWS\\_MemIf\\_00017\]](#page-16-1)

[\[SWS\\_MemIf\\_00035\]](#page-20-1)

[\[SWS\\_MemIf\\_00046\]](#page-22-3)

[\[SWS\\_MemIf\\_00006\]](#page-13-6) [\[SWS\\_MemIf\\_00023\]](#page-17-3)

[\[SWS\\_MemIf\\_00011\]](#page-14-5) [\[SWS\\_MemIf\\_00018\]](#page-16-2)

[\[SWS\\_MemIf\\_00018\]](#page-16-2) [\[SWS\\_MemIf\\_00019\]](#page-16-3) [\[SWS\\_MemIf\\_00020\]](#page-16-4) [\[SWS\\_MemIf\\_00022\]](#page-17-1)

[\[SWS\\_MemIf\\_00010\]](#page-14-6) [\[SWS\\_MemIf\\_00017\]](#page-16-1) [\[SWS\\_MemIf\\_00039\]](#page-17-4) [\[SWS\\_MemIf\\_00040\]](#page-18-1) [\[SWS\\_MemIf\\_00041\]](#page-19-3) [\[SWS\\_MemIf\\_00042\]](#page-19-2) [\[SWS\\_MemIf\\_00043\]](#page-20-2) [\[SWS\\_MemIf\\_00044\]](#page-21-1)

The following tables reference the requirements specified in [\[6,](#page-8-8) SRS SPALGeneral], [\[7,](#page-8-9) SRS BSWGeneral], [\[8,](#page-8-10) SRS MemoryHWAbstraction] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-12"></span>**[RS\_BRF\_02272]** AUTOSAR shall offer tracing of

<span id="page-11-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-11-10"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-11-14"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-11-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-11-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-5"></span>**[SRS\_MemHwAb\_-**

**14010]**

**14019]**

**14020]**

**14021]**

**14022]**

<span id="page-11-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

blocks

modules

module

they require

detecting an error

implementation

means that this requirement is not fulfilled by this document.

application software behavior

Modules shall check passed API

<span id="page-11-3"></span><span id="page-11-1"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_MemIf\\_00006\]](#page-13-6) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_MemIf\\_00006\]](#page-13-6)

> Modules shall not return specific development error codes via the API

specifications shall specify at least in the description which other modules

<span id="page-11-15"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_MemIf\\_00048\]](#page-24-2)

<span id="page-11-4"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_MemIf\\_00037\]](#page-14-4) [\[SWS\\_MemIf\\_00064\]](#page-15-2)

configuration and conditions for

function to read out the version information of a dedicated module

The FEE and EA modules shall provide a write service that operates only on complete configured logical

The Memory Abstraction Interface shall provide uniform access to the API services of the underlying memory abstraction modules

The Memory Abstraction Interface shall allow the selection of an underlying memory abstraction module by using a device index

The Memory Abstraction Interface shall allow the pre-compile time configuration of the number of underlying memory abstraction

The Memory Abstraction Interface shall preserve the functionality of the underlying memory abstraction

5

12 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

**Requirement Description Satisfied by**

parameters for validity

[\[SWS\\_MemIf\\_00022\]](#page-17-1)

[\[SWS\\_MemIf\\_00044\]](#page-21-1)

[\[SWS\\_MemIf\\_00039\]](#page-17-4)

[\[SWS\\_MemIf\\_00041\]](#page-19-3)

[\[SWS\\_MemIf\\_00046\]](#page-22-3)

[\[SWS\\_MemIf\\_00023\]](#page-17-3)

[\[SWS\\_MemIf\\_00019\]](#page-16-3) [\[SWS\\_MemIf\\_00020\]](#page-16-4)

4

**Table 6.1: Requirements Tracing**

13 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

**Requirement Description Satisfied by**

logical block

operation

<span id="page-12-0"></span>**[SRS\_SPAL\_12078]** The drivers shall be coded in a way

error detection

<span id="page-12-2"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

The Memory Abstraction Interface shall only check those parameters that are used within the interface itself

The FEE and EA modules shall provide a service to invalidate a

The FEE and EA modules shall provide a read service that allows reading all or part of a logical block

The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous

The FEE and EA modules shall provide an erase service that operates only on complete logical blocks containing immediate data

that is most efficient in terms of memory and runtime resources

specific behavior after a development

<span id="page-12-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-6"></span>**[SRS\_MemHwAb\_-**

**14023]**

**14028]**

**14029]**

**14031]**

**14032]**

<span id="page-13-0"></span>**7 Functional specification**

Section "Error Handling" of the document [\[5\]](#page-8-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-13-6"></span>**[SWS\_MemIf\_00006] Definiton of development errors in module MemIf** *Upstream requirements:* [SRS\\_BSW\\_00337,](#page-11-1) [SRS\\_BSW\\_00386,](#page-11-2) [SRS\\_BSW\\_00327](#page-11-3)

*Type of error Related error code Error value*

14 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

API service called with NULL pointer argument MEMIF\_E\_PARAM\_POINTER 0x02

MEMIF\_E\_PARAM\_DEVICE 0x01

<span id="page-13-1"></span>**7.1 Error Classification**

the respective subsections below.

<span id="page-13-2"></span>**7.1.1 Development Errors**

API service called with wrong device index

<span id="page-13-3"></span>**7.1.2 Runtime Errors**

There are no runtime errors.

<span id="page-13-4"></span>**7.1.3 Production Errors**

There are no production errors.

<span id="page-13-5"></span>**7.1.4 Extended Production Errors**

There are no extended production errors.

BSW modules.

d

c

parameter

<span id="page-14-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-11-4)

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

*Upstream requirements:* [SRS\\_MemHwAb\\_14022](#page-11-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14020](#page-11-6)

memory abstraction module or hardware platform.c

In this chapter, all types included from the following modules are listed:

<span id="page-14-4"></span>**[SWS\_MemIf\_00037] Definition of imported datatypes of module MemIf**

Std\_Types.h Std\_VersionInfoType

dThe types specified in this chapter shall not be changed or extended for a specific

dThe data type for the memory device index shall be uint8. The lowest value to be used for this device index shall be 0. The allowed range of indices thus shall be 0..MEMIF\_

15 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-14-1"></span>**8.1 Imported types**

<span id="page-14-3"></span>**8.2 Type definitions**

<span id="page-14-6"></span>**[SWS\_MemIf\_00010]**

<span id="page-14-5"></span>**[SWS\_MemIf\_00011]**

NUMBER\_OF\_DEVICES-1.c

<span id="page-14-2"></span>**8.1.1 Standard types**

d

c

driver has not been initialized (yet).

with internal management operations. The underlying device driver can be busy or idle.

driver is currently idle.

driver is currently busy.

<span id="page-15-6"></span>– 1. The requested block is inconsistent, it may

found.

performed.

contain corrupted data. 2. Block is NOT

invalid, the requested operation can not be

<span id="page-15-4"></span>MEMIF\_UNINIT – The underlying abstraction module or device

MEMIF\_IDLE – The underlying abstraction module or device

MEMIF\_BUSY – The underlying abstraction module or device

MEMIF\_BUSY\_INTERNAL – The underlying abstraction module is busy

<span id="page-15-5"></span>MEMIF\_JOB\_OK – The job has been finished successfully. MEMIF\_JOB\_FAILED – The job has not been finished successfully.

MEMIF\_BLOCK\_INVALID – The requested block has been marked as

MEMIF\_JOB\_PENDING – The job has not yet been finished. MEMIF\_JOB\_CANCELED – The job has been canceled.

16 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-15-0"></span>**8.2.1 MemIf\_StatusType**

d

c

d

c

*Range*

*Range*

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-11-4)

*Name* MemIf\_StatusType *Kind* Enumeration

*Available via* MemIf.h

<span id="page-15-1"></span>**8.2.2 MemIf\_JobResultType**

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-11-4)

MEMIF\_BLOCK\_ INCONSISTENT

*Description* Denotes the result of the last job.

*Name* MemIf\_JobResultType

*Kind* Enumeration

*Available via* MemIf.h

<span id="page-15-2"></span>**[SWS\_MemIf\_00064] Definition of datatype MemIf\_StatusType**

*Description* Denotes the current status of the underlying abstraction module and device drive.

<span id="page-15-3"></span>**[SWS\_MemIf\_00065] Definition of datatype MemIf\_JobResultType**

<span id="page-16-0"></span>**8.3 Function definitions**

*Upstream requirements:* [SRS\\_MemHwAb\\_14019,](#page-11-7) [SRS\\_MemHwAb\\_14022](#page-11-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14020,](#page-11-6) [SRS\\_MemHwAb\\_14021](#page-11-8)

*Upstream requirements:* [SRS\\_SPAL\\_12078,](#page-12-0) [SRS\\_MemHwAb\\_14021](#page-11-8)

#define MemIf\_Write(DeviceIndex, BlockNumber, DataPtr) \ Fee\_Write(BlockNumber, DataPtr)

*Upstream requirements:* [SRS\\_SPAL\\_12078,](#page-12-0) [SRS\\_MemHwAb\\_14021](#page-11-8)

#define MemIf\_Write(DeviceIndex, BlockNumber, DataPtr) \

respectively to that of the underlying memory drivers.c

the parameter DeviceIndex shall be ignored.c

dThe API specified in this chapter shall be mapped to the API of the underlying memory abstraction modules. For functional behavior refer to the specification of those modules

dThe parameter DeviceIndex shall be used for selection of memory abstraction modules (and thus memory devices). If only one memory abstraction module is configured,

dIf only one memory abstraction module is configured, the Memory Abstraction Interface shall be implemented as a set of macros mapping the Memory Abstraction

dIf more than one memory abstraction module is configured, the Memory Abstraction Interface shall use efficient mechanisms to map the API calls to the appropriate mem-

Note: One solution is to use tables of pointers to functions where the parameter De-

MemIf\_WriteFctPtr[DeviceIndex](BlockNumber,DataPtr)

Note: The service IDs given in this interface specification are related to the service IDs of the underlying memory abstraction module(s). For that reason, they may not start

17 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

Interface API to the API of the corresponding memory abstraction module.c

<span id="page-16-1"></span>**[SWS\_MemIf\_00017]**

<span id="page-16-2"></span>**[SWS\_MemIf\_00018]**

<span id="page-16-3"></span>**[SWS\_MemIf\_00019]**

<span id="page-16-4"></span>**[SWS\_MemIf\_00020]**

ory abstraction module.c

viceIndex is used as array index.

Example:

Example:

with 0.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-11-9) [SRS\\_MemHwAb\\_14021,](#page-11-8) [SRS\\_MemHwAb\\_14023](#page-12-1)

dIf more than one memory abstraction module is configured and development error detection is enabled for this module, the functions of the Memory Abstraction Interface API shall check the parameter DeviceIndex for being an existing device or the

dThe functions of the Memory Abstraction Interface API shall report detected errors attributed to an illegal parameter DeviceIndex to the Default Error Tracer (DET) with the error code MEMIF\_E\_PARAM\_DEVICE and the called service shall not be exe-

dIf a called function of the Memory Abstraction Interface API has detected an error attributed to an illegal parameter DeviceIndex and has a return value, it shall be set

5

18 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-17-1"></span>**[SWS\_MemIf\_00022]**

<span id="page-17-3"></span>**[SWS\_MemIf\_00023]**

<span id="page-17-2"></span>**[SWS\_MemIf\_00024]**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-11-10)

MemIf\_GetStatus: MEMIF\_UNINIT

All other functions: E\_NOT\_OKc

*Service Name* MemIf\_Read

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType MemIf\_Read (

)

<span id="page-17-0"></span>**8.3.1 MemIf\_Read**

MemIf\_GetJobResult: MEMIF\_JOB\_FAILED

<span id="page-17-4"></span>**[SWS\_MemIf\_00039] Definition of API function MemIf\_Read** *Upstream requirements:* [SRS\\_MemHwAb\\_14029,](#page-12-3) [SRS\\_MemHwAb\\_14022](#page-11-5)

> uint16 DeviceIndex, uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

uint16 Length

cuted.c

as follows:

d

broadcast identifier within the module's services.c

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-11-2) [SRS\\_SPAL\\_12448](#page-12-2)

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

4

*Return value* Std\_ReturnType In case development error detection is enabled for the Memory

*Description* Invokes the "Read" function of the underlying memory abstraction module selected by the

the underlying module.

DeviceIndex – BlockNumber – BlockOffset –

Length –

parameter DeviceIndex.

<span id="page-18-1"></span>**[SWS\_MemIf\_00040] Definition of API function MemIf\_Write** *Upstream requirements:* [SRS\\_MemHwAb\\_14010,](#page-11-11) [SRS\\_MemHwAb\\_14022](#page-11-5)

> uint16 DeviceIndex, uint16 BlockNumber, const uint8\* DataBufferPtr

DeviceIndex – BlockNumber –

DataBufferPtr –

parameter DeviceIndex.

*Return value* Std\_ReturnType In case development error detection is enabled for the Memory

*Description* Invokes the "Write" function of the underlying memory abstraction module selected by the

19 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

the underlying module.

*Reentrancy* Non Reentrant

*Parameters (out)* DataBufferPtr –

*Parameters (inout)* None

*Available via* MemIf.h

*Service Name* MemIf\_Write

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemIf.h

*Parameters (in)*

*Syntax* Std\_ReturnType MemIf\_Write (

)

<span id="page-18-0"></span>**8.3.2 MemIf\_Write**

*Parameters (in)*

c

d

c

<span id="page-19-0"></span>**8.3.3 MemIf\_Cancel**

*Service Name* MemIf\_Cancel

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemIf.h

<span id="page-19-1"></span>**8.3.4 MemIf\_GetStatus**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* MemIf\_GetStatus

)

*Parameters (in)* DeviceIndex –

*Return value* [MemIf\\_StatusType](#page-15-4) –

*Syntax* void MemIf\_Cancel (

)

*Parameters (in)* DeviceIndex –

d

c

d

c

<span id="page-19-3"></span>**[SWS\_MemIf\_00041] Definition of API function MemIf\_Cancel** *Upstream requirements:* [SRS\\_MemHwAb\\_14031,](#page-12-4) [SRS\\_MemHwAb\\_14022](#page-11-5)

uint16 DeviceIndex

parameter DeviceIndex.

<span id="page-19-2"></span>**[SWS\_MemIf\_00042] Definition of API function MemIf\_GetStatus**

*Upstream requirements:* [RS\\_BRF\\_02272,](#page-11-12) [SRS\\_MemHwAb\\_14022](#page-11-5)

uint16 DeviceIndex

parameter DeviceIndex.

*Syntax* [MemIf\\_StatusType](#page-15-4) MemIf\_GetStatus (

*Description* Invokes the "Cancel" function of the underlying memory abstraction module selected by the

*Description* Invokes the "GetStatus" function of the underlying memory abstraction module selected by the

20 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-20-1"></span>**[SWS\_MemIf\_00035]**

return the value

c

d

*Upstream requirements:* [SRS\\_MemHwAb\\_14020](#page-11-6)

states shall be ignored

<span id="page-20-0"></span>**8.3.5 MemIf\_GetJobResult**

device returned MEMIF\_UNINIT

*Upstream requirements:* [SRS\\_MemHwAb\\_14022](#page-11-5)

)

*Parameters (in)* DeviceIndex –

*Syntax* [MemIf\\_JobResultType](#page-15-5) MemIf\_GetJobResult ( uint16 DeviceIndex

the parameter DeviceIndex.

*Service Name* MemIf\_GetJobResult

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

dIf the function MemIf\_GetStatus is called with the device index denoting a broadcast to all configured devices (MEMIF\_BROADCAST\_ID), the Memory Abstraction Interface module shall call the "GetStatus" functions of all underlying devices in turn. It shall

• MEMIF\_UNINIT - if at least one device returned this state, all other returned

• MEMIF\_BUSY - if at least one configured device returned this state and no other

• MEMIF\_BUSY\_INTERNAL - if at least one configured device returned this state

**Note**: *The special "broadcast" device ID in the call to MemIf\_GetStatus is used to*

*Return value* [MemIf\\_JobResultType](#page-15-5) In case development error detection is enabled for the Memory

*Description* Invokes the "GetJobResult" function of the underlying memory abstraction module selected by

5

21 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return [MEMIF\\_JOB\\_FAILED](#page-15-6) else it shall return the value of the called

function of the underlying module.

• MEMIF\_IDLE - if all underlying devices have returned this state

and no other device returned MEMIF\_BUSY or MEMIF\_UNINIT

<span id="page-20-2"></span>**[SWS\_MemIf\_00043] Definition of API function MemIf\_GetJobResult**

*query whether all devices are idle in order to shut down the ECU*.

4

<span id="page-21-1"></span>**[SWS\_MemIf\_00044] Definition of API function MemIf\_InvalidateBlock**

*Upstream requirements:* [SRS\\_MemHwAb\\_14028,](#page-12-5) [SRS\\_MemHwAb\\_14022](#page-11-5)

*Syntax* Std\_ReturnType MemIf\_InvalidateBlock ( uint16 DeviceIndex, uint16 BlockNumber

BlockNumber –

the parameter DeviceIndex.

*Return value* Std\_ReturnType In case development error detection is enabled for the Memory

*Description* Invokes the "InvalidateBlock" function of the underlying memory abstraction module selected by

22 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

the underlying module.

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

*Available via* MemIf.h

<span id="page-21-0"></span>**8.3.6 MemIf\_InvalidateBlock**

*Service Name* MemIf\_InvalidateBlock

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Parameters (in)* DeviceIndex –

c

d

c

<span id="page-22-0"></span>**8.3.7 MemIf\_GetVersionInfo**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-11-13)

*Service Name* MemIf\_GetVersionInfo

*Service ID [hex]* 0x08

*Return value* None

*Available via* MemIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void MemIf\_GetVersionInfo (

)

*Description* Returns version information.

<span id="page-22-1"></span>**8.3.8 MemIf\_EraseImmediateBlock**

*Service Name* MemIf\_EraseImmediateBlock

)

*Parameters (in)* DeviceIndex –

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-22-2"></span>**[SWS\_MemIf\_00045] Definition of API function MemIf\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

<span id="page-22-3"></span>**[SWS\_MemIf\_00046] Definition of API function MemIf\_EraseImmediateBlock**

5

23 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

*Upstream requirements:* [SRS\\_MemHwAb\\_14032,](#page-12-6) [SRS\\_MemHwAb\\_14022](#page-11-5)

*Syntax* Std\_ReturnType MemIf\_EraseImmediateBlock ( uint16 DeviceIndex, uint16 BlockNumber

BlockNumber –

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

4 *Return value* Std\_ReturnType In case development error detection is enabled for the Memory

*Description* Invokes the "EraseImmediateBlock" function of the underlying memory abstraction module

None, the NVRAM manager shall provide the callback routines for the underlying mem-

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-23-4"></span>**[SWS\_MemIf\_00047] Definition of mandatory interfaces required by module Mem**

24 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

selected by the parameter DeviceIndex.

None, there are no asynchronous functions in this module.

*API Function Header File Description*

Ea\_EraseImmediateBlock Ea.h Erases the block BlockNumber. Ea\_GetStatus Ea.h Service to return the Status. Ea\_InvalidateBlock Ea.h Invalidates the block BlockNumber. Fee\_EraseImmediateBlock Fee.h Service to erase a logical block. Fee\_GetStatus Fee.h Service to return the status. Fee\_InvalidateBlock Fee.h Service to invalidate a logical block.

*Available via* MemIf.h

ory abstraction modules.

<span id="page-23-0"></span>**8.4 Callback notifications**

<span id="page-23-1"></span>**8.5 Scheduled functions**

<span id="page-23-2"></span>**8.6 Expected interfaces**

<span id="page-23-3"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-11-14)

the module.

**If**

d

c

c

the underlying module.

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-24-2"></span>**[SWS\_MemIf\_00048] Definition of optional interfaces requested by module Mem**

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of inter-

25 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

Det\_ReportError Det.h Service to report development errors.

<span id="page-24-0"></span>**8.6.2 Optional Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-11-15)

<span id="page-24-1"></span>**8.6.3 Configurable interfaces**

faces is not fixed because they are configurable.

There are no configurable interfaces for this module.

*API Function Header File Description*

of the module.

**If**

d

c

<span id="page-25-0"></span>**9 Sequence diagrams**

Refer to the specifications of the memory abstraction modules.

26 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

MemIfDevErrorDetect: EcucBooleanParamDef

MemIfNumberOfDevices: EcucIntegerParamDef

MemIfVersionInfoApi: EcucBooleanParamDef

<span id="page-26-0"></span>**10 Configuration specification**

<span id="page-26-2"></span>**10.1.1 MemIf**

**Included Containers**

MemIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-26-3"></span>**10.1.2 MemIfGeneral**

c

d

**Module Name** MemIf

**Post-Build Variant Support** false

+container

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

MemIfGeneral: EcucParamConfContainerDef

<span id="page-26-1"></span>**10.1 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-13-0) and Chapter [8.](#page-14-0)

**[ECUC\_MemIf\_00025] Definition of EcucModuleDef MemIf** d

**Description** Configuration of the MemIf (Memory Abstraction Interface) module.

[MemIfGeneral](#page-27-0) 1 Configuration of the memory abstraction interface (Memif)

+parameter

+parameter

+parameter

**Figure 10.1: Configuration of the MemIf**

**[ECUC\_MemIf\_00034] Definition of EcucParamConfContainerDef MemIfGeneral**

27 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-26-4"></span>module.

defaultValue = false

max = 2 min = 1

defaultValue = false

The following chapters summarize all configuration parameters. The detailed meaning

<span id="page-27-0"></span>**Container Name** MemIfGeneral **Parent Container** [MemIf](#page-26-4)

**Parameter Name** MemIfDevErrorDetect **Parent Container** [MemIfGeneral](#page-27-0)

**Type** EcucBooleanParamDef

**Parameter Name** MemIfNumberOfDevices

**Type** EcucIntegerParamDef

**Parent Container** [MemIfGeneral](#page-27-0)

**Multiplicity** 1

**Range** 1 .. 2 **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**vices** d

**Description** Configuration of the memory abstraction interface (Memif) module.

[MemIfDevErrorDetect](#page-27-1) 1 [\[ECUC\\_MemIf\\_00035\]](#page-27-2) [MemIfNumberOfDevices](#page-27-3) 1 [\[ECUC\\_MemIf\\_00033\]](#page-27-4) [MemIfVersionInfoApi](#page-28-0) 1 [\[ECUC\\_MemIf\\_00032\]](#page-28-1)

**Description** Switches the development error detection and notification on or off.

<span id="page-27-2"></span>**[ECUC\_MemIf\_00035] Definition of EcucBooleanParamDef MemIfDevErrorDetect**

<span id="page-27-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Concrete number of underlying memory abstraction modules.

<span id="page-27-4"></span>**[ECUC\_MemIf\_00033] Definition of EcucIntegerParamDef MemIfNumberOfDe-**

5

28 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-27-3"></span>Calculation Formula: Count number of configured EA and FEE modules.

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

4

<span id="page-28-1"></span>**[ECUC\_MemIf\_00032] Definition of EcucBooleanParamDef MemIfVersionInfoApi**

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

29 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

<span id="page-28-0"></span>information.

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

d

c

**Scope / Dependency** scope: local

**Parameter Name** MemIfVersionInfoApi **Parent Container** [MemIfGeneral](#page-27-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Pre-compile time** X All Variants

<span id="page-29-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

none

none

none

<span id="page-29-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-29-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-29-4"></span>**A.1.3 Deleted Specification Items in R24-11**

<span id="page-29-1"></span>**A.1 Traceable item history of this document according to AU-**

30 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-30-0"></span>**B Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00404, SRS\_BSW\_00101, SRS\_BSW\_00159, SRS\_BSW\_-

31 of 31 Document ID 285: AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

00168, SRS\_BSW\_00170, SRS\_BSW\_00330, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00343, SRS\_BSW\_00375, SRS\_BSW\_- 00380, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_- 00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_SPAL\_00157, SRS\_SPAL\_12056, SRS\_SPAL\_12057, SRS\_- SPAL\_12063, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_- 12068, SRS\_SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12077, SRS\_SPAL\_12092, SRS\_SPAL\_12125, SRS\_SPAL\_12129, SRS\_- SPAL\_12163, SRS\_SPAL\_12263, SRS\_SPAL\_12265, SRS\_SPAL\_- 12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463

**[SWS\_MemIf\_NA\_00999]**