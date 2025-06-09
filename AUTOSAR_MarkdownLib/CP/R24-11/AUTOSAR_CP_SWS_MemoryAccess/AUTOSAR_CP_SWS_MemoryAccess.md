**Document Title** Specification of Memory Access

**Document Change History**

• Removed all draft markings

• Added SynchronizationGroups

MemAccMemNamePrefix and MemAccMemInvocation to MemDrv

• Minor corrections and bugfixes

• Additional DET checks added

• Minor corrections and bugfixes

• Renamed MemAcc\_MemApiType in MemAcc\_MemBinaryHeaderType

• Updated Configurable Interface chapter

• Fixed inconsistencies

• Corrected Service IDs

• Editorial changes

• Initial release

1 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

• Moved MemAccUseMemFuncPtrTable,

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1017

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related Documentation](#page-10-0) 11

[4 Constraints and Assumptions](#page-11-0) 12

[5 Dependencies to Other Modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional Specification](#page-16-0) 17

[7.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Key Aspects](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3 Functional Elements](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.1 Memory Address Translation](#page-16-4) . . . . . . . . . . . . . . . . . . 17 [7.3.1.1 Memory Mapping Constraints](#page-17-0) . . . . . . . . . . . . . 18 [7.3.2 Memory Access Coordination](#page-18-0) . . . . . . . . . . . . . . . . . 19 [7.3.3 Job Management](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.4 Job Processing](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.4.1 Job Status](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.4.2 Job Result](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.5 Hardware Specific Services](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [7.3.6 Performance Optimization](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.3.7 Generic Locking Mechanism](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [7.3.8 Dynamic Memory Driver Handling](#page-23-1) . . . . . . . . . . . . . . . 24 [7.3.8.1 Dynamic Memory Driver Activation](#page-23-2) . . . . . . . . . . 24 [7.3.8.2 Service Invocation](#page-23-3) . . . . . . . . . . . . . . . . . . . 24

[7.4 Module Handling](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.1 Initialization](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.2 Scheduling](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5 General Design Rules](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5.1 Retry Mechanism](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.2 Address Alignment](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.3 64-Bit Support](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.6 Error Classification](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

3 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[1.1 Supported Use-Cases](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Physical Segmentation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input Documents & Related Standards and Norms](#page-10-1) . . . . . . . . . . . 11 [3.2 Related Specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.1 General Limitations](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.2 Memory Mapped Access](#page-11-3) . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to Car Domains](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.6.1 Development Errors](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . 28 [7.6.2 Runtime Errors](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.6.3 Production Errors](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6.4 Extended Production Errors](#page-28-1) . . . . . . . . . . . . . . . . . . . 29

[8 API Specification](#page-29-0) 30

4 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[8.1 Imported Types](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2 Type Definitions](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.1 MemAcc\\_AddressAreaIdType](#page-29-3) . . . . . . . . . . . . . . . . . 30 [8.2.2 MemAcc\\_AddressType](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.2.3 MemAcc\\_ConfigType](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.4 MemAcc\\_DataType](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.5 MemAcc\\_JobResultType](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [8.2.6 MemAcc\\_JobStatusType](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [8.2.7 MemAcc\\_JobType](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.8 MemAcc\\_LengthType](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.9 MemAcc\\_MemoryInfoType](#page-33-1) . . . . . . . . . . . . . . . . . . . 34 [8.2.10 MemAcc\\_JobInfoType](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.11 MemAcc\\_HwIdType](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.12 MemAcc\\_MemBinaryHeaderType](#page-36-0) . . . . . . . . . . . . . . . 37 [8.2.13 MemAcc\\_MemAddressType](#page-37-0) . . . . . . . . . . . . . . . . . . 38 [8.2.14 MemAcc\\_MemConfigType](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [8.2.15 MemAcc\\_MemDataType](#page-38-1) . . . . . . . . . . . . . . . . . . . . 39 [8.2.16 MemAcc\\_MemInstanceIdType](#page-38-2) . . . . . . . . . . . . . . . . . 39 [8.2.17 MemAcc\\_MemJobResultType](#page-39-0) . . . . . . . . . . . . . . . . . 40 [8.2.18 MemAcc\\_MemLengthType](#page-39-1) . . . . . . . . . . . . . . . . . . . 40 [8.2.19 MemAcc\\_MemHwServiceIdType](#page-40-0) . . . . . . . . . . . . . . . . 41 [8.2.20 MemAcc\\_MemInitFuncType](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [8.2.21 MemAcc\\_MemDeInitFuncType](#page-41-0) . . . . . . . . . . . . . . . . . 42 [8.2.22 MemAcc\\_MemGetJobResultFuncType](#page-41-1) . . . . . . . . . . . . 42 [8.2.23 MemAcc\\_MemSuspendFuncType](#page-42-0) . . . . . . . . . . . . . . . 43 [8.2.24 MemAcc\\_MemResumeFuncType](#page-42-1) . . . . . . . . . . . . . . . 43 [8.2.25 MemAcc\\_MemPropagateErrorFuncType](#page-43-0) . . . . . . . . . . . 44 [8.2.26 MemAcc\\_MemReadFuncType](#page-43-1) . . . . . . . . . . . . . . . . . 44 [8.2.27 MemAcc\\_MemWriteFuncType](#page-44-0) . . . . . . . . . . . . . . . . . 45 [8.2.28 MemAcc\\_MemEraseFuncType](#page-45-0) . . . . . . . . . . . . . . . . . 46 [8.2.29 MemAcc\\_MemBlankCheckFuncType](#page-45-1) . . . . . . . . . . . . . 46 [8.2.30 MemAcc\\_MemHwSpecificServiceFuncType](#page-46-0) . . . . . . . . . . 47 [8.2.31 MemAcc\\_MemMainFuncType](#page-47-0) . . . . . . . . . . . . . . . . . 48 [8.2.32 MemAcc\\_ApplicationLockNotificationType](#page-47-1) . . . . . . . . . . . 48 [8.2.33 Extension of Std\\_ReturnType](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [8.3 Function Definitions](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.1 Synchronous Functions](#page-48-2) . . . . . . . . . . . . . . . . . . . . . 49 [8.3.1.1 MemAcc\\_Init](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.1.2 MemAcc\\_DeInit](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1.3 MemAcc\\_GetVersionInfo](#page-49-1) . . . . . . . . . . . . . . . . 50

[8.3.1.4 MemAcc\\_GetJobResult](#page-50-0) . . . . . . . . . . . . . . . . 51 [8.3.1.5 MemAcc\\_GetJobStatus](#page-51-0) . . . . . . . . . . . . . . . . 52 [8.3.1.6 MemAcc\\_GetMemoryInfo](#page-53-0) . . . . . . . . . . . . . . . 54 [8.3.1.7 MemAcc\\_GetProcessedLength](#page-54-0) . . . . . . . . . . . . 55 [8.3.1.8 MemAcc\\_GetJobInfo](#page-55-0) . . . . . . . . . . . . . . . . . . 56 [8.3.1.9 MemAcc\\_ActivateMem](#page-56-0) . . . . . . . . . . . . . . . . . 57 [8.3.1.10 MemAcc\\_DeactivateMem](#page-57-0) . . . . . . . . . . . . . . . 58 [8.3.1.11 MemAcc\\_ReleaseLock](#page-58-0) . . . . . . . . . . . . . . . . . 59 [8.3.2 Asynchronous Functions](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [8.3.2.1 MemAcc\\_Cancel](#page-60-1) . . . . . . . . . . . . . . . . . . . . 61 [8.3.2.2 MemAcc\\_Read](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [8.3.2.3 MemAcc\\_Write](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64 [8.3.2.4 MemAcc\\_Erase](#page-64-0) . . . . . . . . . . . . . . . . . . . . . 65 [8.3.2.5 MemAcc\\_Compare](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [8.3.2.6 MemAcc\\_BlankCheck](#page-67-0) . . . . . . . . . . . . . . . . . 68 [8.3.2.7 MemAcc\\_HwSpecificService](#page-69-0) . . . . . . . . . . . . . 70 [8.3.2.8 MemAcc\\_RequestLock](#page-70-0) . . . . . . . . . . . . . . . . . 71

[8.4 Callback Notifications](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.5 Scheduled Functions](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.5.1 MemAcc\\_MainFunction](#page-72-2) . . . . . . . . . . . . . . . . . . . . . 73 [8.6 Expected Interfaces](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.6.1 Mandatory Interfaces](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . 74 [8.6.2 Optional Interfaces](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.6.3 Configurable Interfaces](#page-75-0) . . . . . . . . . . . . . . . . . . . . . 76 [8.6.3.1 <AddressAreaJobEndNotification>](#page-75-1) . . . . . . . . . . 76

[8.7 Service Interfaces](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77

[9.1 Job Handling with Result Polling](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . 78 [9.2 Job Handling with Job End Notification](#page-78-0) . . . . . . . . . . . . . . . . . . 79 [9.3 Mem Driver Initialization by MemAcc](#page-78-1) . . . . . . . . . . . . . . . . . . . 79 [9.4 Mem Driver Initialization by EcuM](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [9.5 Mem Driver Scheduling by MemAcc](#page-80-0) . . . . . . . . . . . . . . . . . . . 81 [9.6 Mem Driver Scheduling by SchM](#page-81-0) . . . . . . . . . . . . . . . . . . . . . 82 [9.7 Generic Lock Sequence](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 83

[9 Sequence Diagrams](#page-77-0) 78

[10 Configuration Specification](#page-83-0) 84

[A Change history of AUTOSAR traceable items](#page-97-0) 98

5 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[10.1 How to Read this Chapter](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.2 Containers and Configuration Parameters](#page-83-2) . . . . . . . . . . . . . . . . 84 [10.2.1 MemAcc](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2.2 MemAccAddressAreaConfiguration](#page-88-0) . . . . . . . . . . . . . . 89 [10.2.3 MemAccSubAddressAreaConfiguration](#page-91-0) . . . . . . . . . . . . 92 [10.2.4 MemAccSynchronizationGroupConfiguration](#page-95-0) . . . . . . . . . 96 [10.3 Published Information](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 97

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-97-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-99-1)

[B Not applicable requirements](#page-101-0) 102

6 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[lease R24-11](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [A.1.1 Added Specification Items in R24-11](#page-97-2) . . . . . . . . . . . . . . 98 [A.1.2 Changed Specification Items in R24-11](#page-97-3) . . . . . . . . . . . . 98 [A.1.3 Deleted Specification Items in R24-11](#page-99-0) . . . . . . . . . . . . . 100

[lease R23-11](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [A.2.1 Added Specification Items in R23-11](#page-99-2) . . . . . . . . . . . . . . 100 [A.2.2 Changed Specification Items in R23-11](#page-99-3) . . . . . . . . . . . . 100 [A.2.3 Deleted Specification Items in R23-11](#page-100-0) . . . . . . . . . . . . . 101

<span id="page-6-0"></span>**1 Introduction and Functional Overview**

AUTOSAR Basic Software module Memory Access (MemAcc).

independent part (MemAcc) and a hardware dependent part (Mem).

NVM

FEE EA

by an address-based API.

memory.

upper layers:

This specification describes the functionality, API and the configuration for the

The Memory Access module provides access to different memory technology devices

The Memory Access module is always complemented by one or more Memory Driver (Mem). The Memory Access module is memory device technology agnostic and can be used with typical memory devices such as flash, EEPROM, RAM or phase change

The Memory Access module and Memory Driver are located in the same layer of the AUTOSAR architecture as Fls and Eep Driver but split these modules into a hardware

Figure [1.1](#page-6-1) shows an example architectural overview with different Memory Drivers and

MEMACC

MEM\_DFLS MEM\_EEP MEM\_PFLS MEM\_EXFLS

<span id="page-6-1"></span>**Figure 1.1: MemAcc Architecture Example**

7 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MEMIF BNDM OTA Client

<span id="page-7-0"></span>**1.1 Supported Use-Cases**

• OTA software update

Combinations of these use cases are also supported.

Ea

The combination of MemAcc module and Mem driver supports the following use cases:

• Block based non-volatile memory access for data storage using NvM and Fee or

• General address-based memory access, e.g. for BndM or flash bootloader usage

Since MemAcc module and Mem driver also cover the Fls and Eep use cases

8 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

for non-volatile data storage, Fls and Eep become obsolete for the future.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

ECC Error Correction Code

**Abbreviation / Acronym Description**

**Terms Description**

Memory Device Group of banks

Bank Group of sector batches

area.

Sector Smallest erasable memory unit (in bytes)

Sector Batch Aggregation of sectors with uniform size

Sector Burst Aggregation of sectors for improved erase performance

Sub Address Area Contiguous memory area in the logical address space mapped

9 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

ule that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

BndM Bulk Non-Volatile Data Manager

The glossary below includes acronyms and abbreviations relevant to the MemAcc mod-

FOTA Firmware Over The Air - remote firmware update using wireless

SOTA Software Over The Air - remote software update using wireless

Job Request Memory access request by an upper layer module for an address

Page Burst Aggregated access of memory pages for improved performance

read operation in one memory bank while at the same time a

Typically multiple physical memory sectors are combined to one

In case a memory technology is segmented in sectors, a bank is an instance of a sector batch group in which no read-while-write operation is permitted. In case of a flash memory device, this

In case a memory device technology has a physical segmentation, some memory devices provide an optimized access method to read or write multiple pages at a time. Page burst denotes the aggregation of memory pages used for the access optimization.

Some memory device technologies require an explicit physical erase operation before the memory can be written. A sector defines the minimum size of such an erase unit. Depending on the memory device, sectors can be either uniform- or variable-sized.

Logical aggregation of contiguous sectors with the same size.

by erasing an aggregation of sectors in one step.

to a sector batch of one memory device.

In case a memory technology needs a physical erase operation, some devices provide an erase performance optimization

write/erase operation takes place in another bank

typically maps to an individual flash controller.

communication

communication

Address Area Contiguous memory area in the logical address space

logical address area.

HSM Hardware Security Module - dedicated security MCU core OTA Over The Air - general term for wireless communication between OEM backend and vehicle RWW Read While Write - capability of a memory device to perform a

Some memory device technologies must be accessed considering a physical segmentation. Hence a byte-wise access is not possible for all memory device technologies. This term defines

the minimum size that needs to be written in one access.

<span id="page-9-1"></span>Sector Bank Device

Sector Burst

Sector Batch

**Terms Description**

<span id="page-9-0"></span>**2.1 Physical Segmentation**

terms:

Byte/Word

Page

Write Page Smallest writeable unit of a memory device (in bytes)

Figure [2.1](#page-9-1) gives an overview of the physical segmentation and the according technical

**Figure 2.1: Overview of Physical Segmentation**

10 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Page Burst

<span id="page-10-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-10-7"></span>[5] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-10-2"></span>**3.2 Related Specification**

quired specification for MemAcc.

General], which is also valid for MemAcc.

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

<span id="page-10-5"></span>[3] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_RS\_MemoryHWAbstractionLayer

<span id="page-10-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-11-0"></span>**4 Constraints and Assumptions**

crete points in time.

<span id="page-11-1"></span>**4.1 Limitations**

<span id="page-11-2"></span>**4.1.1 General Limitations**

access is not considered.

memory resource.

<span id="page-11-3"></span>**4.1.2 Memory Mapped Access**

is performed on the shared memory.

<span id="page-11-4"></span>**4.2 Applicability to Car Domains**

either store data or perform a software update.

To be able to control and coordinate the access of shared memory resources, all memory upper layers shall use the MemAcc module to access these shared memory resources. The only exception to this constraint are exclusive memory accesses at dis-

The MemAcc module is targeted for address based memory access. File based

Block based memory devices like NAND flash devices which require an explicit

It's not possible to perform a memory-mapped access on a shared memory resource while at the same time, the AUTOSAR memory stack performs an access on a shared

This restriction applies to memory devices like flash or EEPROM where the memory must be put into a special programming mode in which a concurrent read access is not possible. This restriction applies to internal and external shared memory devices and

In case a memory-mapped access is needed, MemAcc coordination must be implemented at the application level. The application must ensure that no concurrent access

The MemAcc module can be used in any domain application that needs MemAcc to

12 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

bad block management are out of scope of this specification.

also affects hardware-based flash EEPROM emulations.

<span id="page-12-0"></span>**5 Dependencies to Other Modules**

The MemAcc module includes header files of DET and MemMap.

Complex Device Drivers (CDD).

The MemAcc module has interfaces towards the Flash EEPROM Emulation (Fee), the EEPROM Abstraction (Ea), Bulk Nv Data Manager (BndM), Memory Drivers (Mem), the Default Error Tracer (DET) and, in case of a OTA software update client, also to

13 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-9"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-13-2"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-13-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-6"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-13-3"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

plausibility checks

parameters for validity

The following tables reference the requirements specified in [\[3\]](#page-10-5), [\[4\]](#page-10-6) and [\[5\]](#page-10-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_MemAcc\\_10016\]](#page-49-2)

[\[SWS\\_MemAcc\\_00002\]](#page-25-2)

[\[SWS\\_MemAcc\\_00002\]](#page-25-2)

[\[SWS\\_MemAcc\\_10038\]](#page-27-4)

[\[SWS\\_MemAcc\\_00002\]](#page-25-2) [\[SWS\\_MemAcc\\_00027\]](#page-50-1) [\[SWS\\_MemAcc\\_00031\]](#page-61-1) [\[SWS\\_MemAcc\\_00034\]](#page-51-1) [\[SWS\\_MemAcc\\_00036\]](#page-53-1) [\[SWS\\_MemAcc\\_00037\]](#page-54-1) [\[SWS\\_MemAcc\\_00039\]](#page-55-1) [\[SWS\\_MemAcc\\_00041\]](#page-55-2) [\[SWS\\_MemAcc\\_00042\]](#page-56-1) [\[SWS\\_MemAcc\\_00044\]](#page-62-0) [\[SWS\\_MemAcc\\_00045\]](#page-62-1) [\[SWS\\_MemAcc\\_00046\]](#page-62-2) [\[SWS\\_MemAcc\\_00047\]](#page-62-3) [\[SWS\\_MemAcc\\_00049\]](#page-63-1) [\[SWS\\_MemAcc\\_00050\]](#page-64-1) [\[SWS\\_MemAcc\\_00051\]](#page-64-2) [\[SWS\\_MemAcc\\_00052\]](#page-64-3) [\[SWS\\_MemAcc\\_00054\]](#page-65-0) [\[SWS\\_MemAcc\\_00055\]](#page-65-1) [\[SWS\\_MemAcc\\_00056\]](#page-65-2) [\[SWS\\_MemAcc\\_00058\]](#page-66-1) [\[SWS\\_MemAcc\\_00059\]](#page-67-1) [\[SWS\\_MemAcc\\_00060\]](#page-67-2) [\[SWS\\_MemAcc\\_00061\]](#page-67-3) [\[SWS\\_MemAcc\\_00063\]](#page-68-0) [\[SWS\\_MemAcc\\_00064\]](#page-68-1) [\[SWS\\_MemAcc\\_00065\]](#page-68-2) [\[SWS\\_MemAcc\\_00067\]](#page-70-1) [\[SWS\\_MemAcc\\_00068\]](#page-70-2) [\[SWS\\_MemAcc\\_00070\]](#page-70-3) [\[SWS\\_MemAcc\\_00071\]](#page-71-0) [\[SWS\\_MemAcc\\_00072\]](#page-72-3) [\[SWS\\_MemAcc\\_00073\]](#page-72-4) [\[SWS\\_MemAcc\\_00077\]](#page-59-0) [\[SWS\\_MemAcc\\_00093\]](#page-59-1) [\[SWS\\_MemAcc\\_00124\]](#page-52-0)

[\[SWS\\_MemAcc\\_00035\]](#page-53-2) [\[SWS\\_MemAcc\\_00038\]](#page-54-2) [\[SWS\\_MemAcc\\_00040\]](#page-55-3) [\[SWS\\_MemAcc\\_00043\]](#page-62-4) [\[SWS\\_MemAcc\\_00048\]](#page-63-2) [\[SWS\\_MemAcc\\_00053\]](#page-65-3) [\[SWS\\_MemAcc\\_00057\]](#page-66-2) [\[SWS\\_MemAcc\\_00062\]](#page-68-3) [\[SWS\\_MemAcc\\_00066\]](#page-69-1) [\[SWS\\_MemAcc\\_00076\]](#page-59-2) [\[SWS\\_MemAcc\\_00088\]](#page-57-1) [\[SWS\\_MemAcc\\_00090\]](#page-58-1) [\[SWS\\_MemAcc\\_00099\]](#page-71-1) [\[SWS\\_MemAcc\\_00117\]](#page-52-1)

[\[SWS\\_MemAcc\\_10002\]](#page-30-3) [\[SWS\\_MemAcc\\_91012\]](#page-38-3)

[\[SWS\\_MemAcc\\_10035\]](#page-75-2) [\[SWS\\_MemAcc\\_10036\]](#page-73-2)

[\[SWS\\_MemAcc\\_00005\]](#page-25-3) [\[SWS\\_MemAcc\\_00100\]](#page-25-4)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

version and identification information

pre-processor check of the versions of all imported include files

Modules shall provide configuration rules and constraints to enable

Modules shall check passed API

<span id="page-13-7"></span><span id="page-13-5"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_MemAcc\\_10038\]](#page-27-4) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_MemAcc\\_10038\]](#page-27-4)

<span id="page-13-10"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_MemAcc\\_00030\]](#page-61-2) [\[SWS\\_MemAcc\\_00033\]](#page-51-2)

5

14 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

configuration and conditions for

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

The FEE and EA modules shall allow the configuration of a required number of write cycles for each

detecting an error

<span id="page-13-8"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

logical block

<span id="page-13-11"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-13-4"></span>**[SRS\_MemHwAb\_-**

**14002]**

[\[SWS\\_MemAcc\\_00029\]](#page-60-2) [\[SWS\\_MemAcc\\_00123\]](#page-58-2)

[\[SWS\\_MemAcc\\_00014\]](#page-19-2) [\[SWS\\_MemAcc\\_00017\]](#page-20-2)

[\[SWS\\_MemAcc\\_00025\]](#page-48-5) [\[SWS\\_MemAcc\\_10015\]](#page-48-4)

[\[SWS\\_MemAcc\\_00028\]](#page-60-3) [\[SWS\\_MemAcc\\_00076\]](#page-59-2) [\[SWS\\_MemAcc\\_00115\]](#page-71-2) [\[SWS\\_MemAcc\\_10018\]](#page-60-4) [\[SWS\\_MemAcc\\_10023\]](#page-61-3) [\[SWS\\_MemAcc\\_10024\]](#page-63-3) [\[SWS\\_MemAcc\\_10025\]](#page-64-4) [\[SWS\\_MemAcc\\_10026\]](#page-66-3) [\[SWS\\_MemAcc\\_10027\]](#page-67-4) [\[SWS\\_MemAcc\\_10028\]](#page-69-2)

[\[SWS\\_MemAcc\\_10018\]](#page-60-4) [\[SWS\\_MemAcc\\_10023\]](#page-61-3) [\[SWS\\_MemAcc\\_10024\]](#page-63-3) [\[SWS\\_MemAcc\\_10025\]](#page-64-4) [\[SWS\\_MemAcc\\_10026\]](#page-66-3) [\[SWS\\_MemAcc\\_10027\]](#page-67-4) [\[SWS\\_MemAcc\\_10028\]](#page-69-2) [\[SWS\\_MemAcc\\_10030\]](#page-70-4)

[\[SWS\\_MemAcc\\_00020\]](#page-20-3) [\[SWS\\_MemAcc\\_00021\]](#page-21-0) [\[SWS\\_MemAcc\\_00092\]](#page-51-3) [\[SWS\\_MemAcc\\_00104\]](#page-20-4) [\[SWS\\_MemAcc\\_00105\]](#page-21-1) [\[SWS\\_MemAcc\\_00106\]](#page-21-2) [\[SWS\\_MemAcc\\_00107\]](#page-21-3) [\[SWS\\_MemAcc\\_00108\]](#page-21-4) [\[SWS\\_MemAcc\\_00109\]](#page-21-5) [\[SWS\\_MemAcc\\_00112\]](#page-21-6) [\[SWS\\_MemAcc\\_00113\]](#page-20-5) [\[SWS\\_MemAcc\\_00114\]](#page-67-5) [\[SWS\\_MemAcc\\_00118\]](#page-52-2) [\[SWS\\_MemAcc\\_00119\]](#page-52-3) [\[SWS\\_MemAcc\\_00120\]](#page-54-3) [\[SWS\\_MemAcc\\_10009\]](#page-32-2) [\[SWS\\_MemAcc\\_10011\]](#page-32-3) [\[SWS\\_MemAcc\\_10013\]](#page-34-1) [\[SWS\\_MemAcc\\_10019\]](#page-50-2) [\[SWS\\_MemAcc\\_10021\]](#page-54-4) [\[SWS\\_MemAcc\\_10022\]](#page-55-4) [\[SWS\\_MemAcc\\_10037\]](#page-29-4) [\[SWS\\_MemAcc\\_10039\]](#page-31-1) [\[SWS\\_MemAcc\\_10040\]](#page-51-4)

[\[SWS\\_MemAcc\\_00015\]](#page-19-4) [\[SWS\\_MemAcc\\_10029\]](#page-75-3)

[\[SWS\\_MemAcc\\_00098\]](#page-25-5) [\[SWS\\_MemAcc\\_10010\]](#page-35-1)

[\[SWS\\_MemAcc\\_00006\]](#page-18-1) [\[SWS\\_MemAcc\\_00007\]](#page-18-2) [\[SWS\\_MemAcc\\_00008\]](#page-18-3) [\[SWS\\_MemAcc\\_00028\]](#page-60-3)

[\[SWS\\_MemAcc\\_00085\]](#page-23-4) [\[SWS\\_MemAcc\\_00089\]](#page-57-2) [\[SWS\\_MemAcc\\_00121\]](#page-56-2) [\[SWS\\_MemAcc\\_00122\]](#page-58-3) [\[SWS\\_MemAcc\\_10014\]](#page-36-1) [\[SWS\\_MemAcc\\_10033\]](#page-56-3) [\[SWS\\_MemAcc\\_10034\]](#page-57-3) [\[SWS\\_MemAcc\\_91000\]](#page-40-2) [\[SWS\\_MemAcc\\_91001\]](#page-47-2) [\[SWS\\_MemAcc\\_91002\]](#page-41-2) [\[SWS\\_MemAcc\\_91003\]](#page-43-2) [\[SWS\\_MemAcc\\_91004\]](#page-44-1) [\[SWS\\_MemAcc\\_91005\]](#page-45-2) [\[SWS\\_MemAcc\\_91006\]](#page-43-3) [\[SWS\\_MemAcc\\_91007\]](#page-45-3) [\[SWS\\_MemAcc\\_91008\]](#page-42-2) [\[SWS\\_MemAcc\\_91009\]](#page-42-3) [\[SWS\\_MemAcc\\_91010\]](#page-46-1)

[\[SWS\\_MemAcc\\_00024\]](#page-19-3)

[\[SWS\\_MemAcc\\_10015\]](#page-48-4)

[\[SWS\\_MemAcc\\_10041\]](#page-49-3)

[\[SWS\\_MemAcc\\_10030\]](#page-70-4)

[\[SWS\\_MemAcc\\_91016\]](#page-39-2)

[\[SWS\\_MemAcc\\_91011\]](#page-38-4)

[\[SWS\\_MemAcc\\_91018\]](#page-41-3)

5

15 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

4

**Requirement Description Satisfied by**

operation

mapping

initialization

function

layer modules

types of memory

upper layer modules

driver activation

access functions

The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous

MemAcc module shall allow the configuration of the priority for different logical address areas

MemAcc module shall support variant

MemAcc module and Mem driver shall provide an interface for

MemAcc module and Mem driver shall provide asynchronous memory

MemAcc module and Mem driver shall support optional services

MemAcc module and Mem driver shall provide a synchronous status

MemAcc module shall provide a job notification mechanism for the upper

Mem driver and shall support multiple instances of the same memory device

MemAcc module shall manage the memory job requests from different

MemAcc module and Mem driver shall provide measures for dynamic

MemAcc module shall support multiple Mem drivers for different

<span id="page-14-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-10"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-0"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-4"></span>**[SRS\_MemHwAb\_-**

**14041]**

**14042]**

**14043]**

**14044]**

**14045]**

**14031]**

**14034]**

**14035]**

**14037]**

**14038]**

**14039]**

**14040]**

[\[SWS\\_MemAcc\\_00081\]](#page-27-5) [\[SWS\\_MemAcc\\_00082\]](#page-27-6) [\[SWS\\_MemAcc\\_10001\]](#page-30-4) [\[SWS\\_MemAcc\\_10007\]](#page-33-2) [\[SWS\\_MemAcc\\_91013\]](#page-37-1) [\[SWS\\_MemAcc\\_91014\]](#page-39-3)

[\[SWS\\_MemAcc\\_00025\]](#page-48-5) [\[SWS\\_MemAcc\\_00084\]](#page-73-3) [\[SWS\\_MemAcc\\_00111\]](#page-49-4) [\[SWS\\_MemAcc\\_00121\]](#page-56-2) [\[SWS\\_MemAcc\\_00122\]](#page-58-3) [\[SWS\\_MemAcc\\_10017\]](#page-72-5) [\[SWS\\_MemAcc\\_10033\]](#page-56-3) [\[SWS\\_MemAcc\\_10034\]](#page-57-3)

[\[SWS\\_MemAcc\\_00003\]](#page-26-0) [\[SWS\\_MemAcc\\_00004\]](#page-26-1) [\[SWS\\_MemAcc\\_00087\]](#page-22-2) [\[SWS\\_MemAcc\\_00101\]](#page-22-3) [\[SWS\\_MemAcc\\_00102\]](#page-22-4) [\[SWS\\_MemAcc\\_00125\]](#page-26-2) [\[SWS\\_MemAcc\\_00126\]](#page-26-3) [\[SWS\\_MemAcc\\_00127\]](#page-26-4)

[\[SWS\\_MemAcc\\_10012\]](#page-33-3) [\[SWS\\_MemAcc\\_10020\]](#page-53-3)

[\[SWS\\_MemAcc\\_00116\]](#page-71-3) [\[SWS\\_MemAcc\\_10030\]](#page-70-4)

[\[SWS\\_MemAcc\\_00083\]](#page-24-4) [\[SWS\\_MemAcc\\_10008\]](#page-40-3)

[\[SWS\\_MemAcc\\_00012\]](#page-17-1) [\[SWS\\_MemAcc\\_00018\]](#page-19-5) [\[SWS\\_MemAcc\\_00078\]](#page-17-2) [\[SWS\\_MemAcc\\_00079\]](#page-17-3) [\[SWS\\_MemAcc\\_00080\]](#page-18-4) [\[SWS\\_MemAcc\\_10000\]](#page-29-5)

[\[SWS\\_MemAcc\\_00089\]](#page-57-2)

[\[SWS\\_MemAcc\\_10031\]](#page-58-4)

[\[SWS\\_MemAcc\\_10028\]](#page-69-2)

Mem driver shall not buffer data [\[SWS\\_MemAcc\\_10004\]](#page-30-5) [\[SWS\\_MemAcc\\_91020\]](#page-38-5)

4

**Table 6.1: Requirements Tracing**

16 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Requirement Description Satisfied by**

address range

memory drivers

activation

functionalities

area

MemAcc module and Mem driver shall provide support for 64-Bit

MemAcc module shall provide optional support for the initialization and main function triggering of

Mem driver shall operate on physical segmentation/physical addresses

Mem driver shall use a standard binary format for dynamic driver

MemAcc module shall provide a function to retrieve memory segmentation information

MemAcc module shall provide a lock function to enable/disable the direct memory access from application

MemAcc module and Mem driver shall provide a generic function to access the hardware specific

MemAcc module shall allow the configuration of the non-contiguous physical memory areas of different memory devices to a logical address

<span id="page-15-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-0"></span>**[SRS\_MemHwAb\_-**

**14046]**

**14047]**

**14048]**

**14049]**

**14051]**

**14054]**

**14055]**

**14056]**

**14057]**

<span id="page-16-0"></span>**7 Functional Specification**

cesses aligned to physical segments.

<span id="page-16-1"></span>**7.1 Overview**

<span id="page-16-2"></span>**7.2 Key Aspects**

date client

ing code memories

<span id="page-16-3"></span>**7.3 Functional Elements**

<span id="page-16-4"></span>**7.3.1 Memory Address Translation**

• Memory access job management

This chapter defines the behavior of the MemAcc module.

• Coordination of CPU cores like host- and HSM core

• Mapping of memory locations to memory devices

driver to the upper layer by means of a logical address space.

pages and sectors for flash memories

well as spanning areas across different memory devices

The API of the module is defined in chapter [8,](#page-29-0) while the configuration is defined in [10.](#page-83-0)

The MemAcc module provides a memory device agnostic address-based memory access for different upper layers modules. It implements all high level functionality like job management, access coordination and allocation of Memory Driver access requests according to the physical segmentation as the Memory Drivers expect all memory ac-

• Access coordination of different upper layers like Fee, Ea and OTA software up-

• Memory technology device agnostic API supporting all kinds of memories includ-

• Virtualization of memory areas to support mapping of non-contiguous areas as

• Splitting of Memory Driver access requests according to physical segments like

The MemAcc module abstracts the physical memory addressing scheme of the Mem

Figure [7.1](#page-17-4) provides an overview of the memory address translation/mapping scheme:

17 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Sub Address

Sub Address

Sub Address

Area

Area

Area

Logical

<span id="page-17-4"></span>**Figure 7.1: Overview Memory Address Translation Scheme**

dAll MemAcc services, i.e. erase, read and write, shall support access requests which cross memory device boundaries based on the logical/physical memory mapping.c

*Note: Since only one memory job is allowed per address area, there's a 1:1 relation*

18 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Physical

Sector Batch

<span id="page-17-1"></span>**[SWS\_MemAcc\_00012]**

<span id="page-17-2"></span>**[SWS\_MemAcc\_00078]**

<span id="page-17-3"></span>**[SWS\_MemAcc\_00079]**

*Upstream requirements:* [SRS\\_MemHwAb\\_14057](#page-15-0)

<span id="page-17-0"></span>**7.3.1.1 Memory Mapping Constraints**

*between address area and upper layer.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14057](#page-15-0)

*Upstream requirements:* [SRS\\_MemHwAb\\_14057](#page-15-0)

*Note: A sub-address area maps to a sector batch.*

dAn address area shall only be assigned to one upper layer module.c

dWithin a sub-address area, only a uniform sector size is allowed.c

Sector Batch

AUTOSAR CP R24-11

Address Area

<span id="page-18-4"></span>**[SWS\_MemAcc\_00080]**

<span id="page-18-1"></span>**[SWS\_MemAcc\_00006]**

<span id="page-18-2"></span>**[SWS\_MemAcc\_00007]**

<span id="page-18-3"></span>**[SWS\_MemAcc\_00008]**

it once the resource is free.c

*segmentation.*

layers.c

*impact.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14057](#page-15-0)

<span id="page-18-0"></span>**7.3.2 Memory Access Coordination**

*Upstream requirements:* [SRS\\_MemHwAb\\_14044](#page-14-0)

*MemAcc needs to coordinate these accesses.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14044](#page-14-0)

*Upstream requirements:* [SRS\\_MemHwAb\\_14044](#page-14-0)

*nisms as this would affect every upper layer.*

dependencies shall be configurable in the configuration tool.c

dStart address and length of address areas shall be aligned to the physical sectors.c

*Note: Start address and length of memory accesses have to be aligned to the physical*

dThe MemAcc module shall coordinate conflicting memory accesses by multiple upper

*Note: Typically, code- and data flash share the same flash controller and therefore it's not possible to perform a write access at the same time. Since code- and data flash write access might happen at the same time for the software update use case,*

dThe MemAcc module shall only coordinate conflicting resource accesses. The access

*Note: Only relevant resource conflicts shall be coordinated to prevent any performance*

dThe MemAcc module shall support multiple memory access requests from different upper layers for distinct memory areas at the same time. In case there is a hardware resource conflict, the memory stack shall still accept the access request and process

*Note: The AUTOSAR BSW upper layers shall not have to deal with any retry mecha-*

19 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

In general, all MemAcc services that need a significant amount of time to process an operation are defined as asynchronous services. Therefore, MemAcc job requests get only queued by the asynchronous services like [MemAcc\\_Read](#page-61-4) and the processing of

*Note: Simplification of job management since one address area can only have one upper layer and job request are typically requested sequentially from the upper layer.*

dBased on [MemAccAddressAreaPriority](#page-90-0), MemAcc shall prioritize memory access

*Note: Writing crash non-volatile data shall have priority over background software up-*

dThe prioritization of memory operations shall use the Mem\_Suspend and

If the memory hardware does not support a suspend/resume functionality, the prioritization shall be implemented on a page/page burst, respectively sector/sector burst

dIf a job end notification function is configured by [MemAccJobEndNotification-](#page-91-1)[Name](#page-91-1), MemAcc shall notify the upper layer BSW module by calling the configured no-

20 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Mem\_Resume service if the memory hardware supports this functionality.

dThe MemAcc module shall allow only one job request per address area.c

the queued jobs happen in the [MemAcc\\_MainFunction](#page-72-6).

*Upstream requirements:* [SRS\\_MemHwAb\\_14057](#page-15-0)

*Upstream requirements:* [SRS\\_MemHwAb\\_14034](#page-14-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14034](#page-14-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14041](#page-14-2)

requests from AUTOSAR BSW upper layer modules.c

<span id="page-19-0"></span>**7.3.3 Job Management**

<span id="page-19-5"></span>**[SWS\_MemAcc\_00018]**

<span id="page-19-2"></span>**[SWS\_MemAcc\_00014]**

<span id="page-19-3"></span>**[SWS\_MemAcc\_00024]**

<span id="page-19-1"></span>**7.3.4 Job Processing**

<span id="page-19-4"></span>**[SWS\_MemAcc\_00015]**

tification function.c

*date tasks.*

basis.c

*Note: In case no notification function is configured, the upper layer BSW module has*

dIf the MemAcc module is not able to process a job request, e.g. due to a pending request on the same address area or due to an invalid parameter, the job request shall

The MemAcc module provides the current job processing status information via the

dAfter initialization via the [MemAcc\\_Init](#page-48-6) service, the job precessing status shall be

dIn case the job processing was completed or no job is currently pending, the job

dOnce a job request was accepted, the job processing status shall be set to

The results of the last MemAcc job is provided by the [MemAcc\\_GetJobResult](#page-50-3) service. It can be used by upper layer modules to retrieve detailed information for fine-

21 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*to poll the MemAcc job status.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14034](#page-14-1)

be rejected by an E\_NOT\_OK return code.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

processing status shall be set to MEMACC\_JOB\_IDLE.c

[MemAcc\\_GetJobStatus](#page-51-5) service.

<span id="page-20-2"></span>**[SWS\_MemAcc\_00017]**

<span id="page-20-0"></span>**7.3.4.1 Job Status**

<span id="page-20-5"></span>**[SWS\_MemAcc\_00113]**

set to MEMACC\_JOB\_IDLE.c

<span id="page-20-4"></span>**[SWS\_MemAcc\_00104]**

<span id="page-20-3"></span>**[SWS\_MemAcc\_00020]**

MEMACC\_JOB\_PENDING.c

<span id="page-20-1"></span>**7.3.4.2 Job Result**

tuned fault handling.

<span id="page-21-6"></span>**[SWS\_MemAcc\_00112]**

<span id="page-21-1"></span>**[SWS\_MemAcc\_00105]**

<span id="page-21-2"></span>**[SWS\_MemAcc\_00106]**

<span id="page-21-3"></span>**[SWS\_MemAcc\_00107]**

<span id="page-21-4"></span>**[SWS\_MemAcc\_00108]**

<span id="page-21-0"></span>**[SWS\_MemAcc\_00021]**

MEMACC\_CANCELED.c

<span id="page-21-5"></span>**[SWS\_MemAcc\_00109]**

MEMACC\_OK.c

MEMACC\_OK.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

the job result shall be set to MEMACC\_FAILED.c

dAfter initialization via the [MemAcc\\_Init](#page-48-6) service, the job result shall be set to

dIn case the job processing was completed successfully, the job result shall be set to

dIn case the job processing was completed but the results of the last MemAcc job didn't meet the expected result, e.g. a blank check operation was applied on a non-

dIn case the last memory operation was completed but the ECC circuit corrected an

dIn case the last memory operation didn't complete due to an uncorrectable ECC error,

dIn case the last memory operation was canceled, the job result shall be set to

dIn case the memory operation was not successfully completed for any other reason,

22 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

blank memory area, the job result shall be set to MEMACC\_INCONSISTENT.c

ECC error, the job result shall be set to MEMACC\_ECC\_CORRECTED.c

the job result shall be set to MEMACC\_ECC\_UNCORRECTED.c

<span id="page-22-0"></span>**7.3.5 Hardware Specific Services**

the [hwServiceId](#page-69-4) parameter.

*can be kept hardware independent.*

<span id="page-22-1"></span>**7.3.6 Performance Optimization**

offer two burst modes:

• Erase multiple sectors

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

*latency when configuring the burst modes.*

the MemMaxRead value of the respective Mem driver.c

• Write multiple pages

<span id="page-22-2"></span>**[SWS\_MemAcc\_00087]**

<span id="page-22-3"></span>**[SWS\_MemAcc\_00101]**

<span id="page-22-4"></span>**[SWS\_MemAcc\_00102]**

[vice](#page-69-3).

To support memory device specific services, the MemAcc module provides a generic API to call hardware specific Mem driver services - see [MemAcc\\_HwSpecificSer-](#page-69-3)

Each Mem driver can have multiple hardware specific services which are selected by

*Note: By providing a generic API for hardware specific services, the MemAcc module*

Some Mem drivers provide burst capabilities, i.e. instead of writing/erasing one smallest possible unit, several of these units are written/erased at once to increase the write/erase throughput. Depending on the hardware capabilities, a Mem driver might

dIf enabled by [MemAccUseEraseBurst](#page-94-0), MemAcc shall align and split the Mem driver

dMemAcc shall split the Mem driver read requests according to the maximum read length defined by MemMaxRead if the length of the MemAcc read request is larger than

dIf enabled by [MemAccUseWriteBurst](#page-94-1), MemAcc shall align and split the Mem driver

*Note: Enabling burst mode also increases the latency when a job shall be processed with a higher priority. Therefore, system integrators have to consider the maximum*

23 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

erase requests according to the erase burst size of the Mem driver.c

write requests according to the write burst size of the Mem driver.c

<span id="page-23-0"></span>**7.3.7 Generic Locking Mechanism**

*nested locks are not supported.*

<span id="page-23-3"></span>**7.3.8.2 Service Invocation**

<span id="page-23-4"></span>**[SWS\_MemAcc\_00085]**

<span id="page-23-1"></span>**7.3.8 Dynamic Memory Driver Handling**

an upper layer wants to do a direct memory mapped access.

Figure [9.7](#page-82-1) shows an example lock/unlock sequence.

indirectly using the Mem driver function pointer table.

<span id="page-23-2"></span>**7.3.8.1 Dynamic Memory Driver Activation**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

To support upper layers like the BndM, the MemAcc module provides a generic lock API which can be used to restrict the memory access by a certain Mem driver, e.g., if

*Note: The application or upper layer module has to maintain the lock state and release the lock once the direct memory access was completed. For the sake of simplicity,*

For some safety-relevant use cases, it is not desirable for the Mem driver to be permanently available in an executable form, e.g. to prevent accidental overwriting of memory areas. For these use cases, the Mem driver is compiled as a separate binary which contains a function pointer table to expose the Mem driver service functions to the MemAcc module and the MemAcc module calls the Mem driver service functions

For the dynamic memory driver activation, the upper layer module has to ensure that the Mem driver binary is available for execution, e.g. downloaded to RAM and initialized

dIf enabled by MemUseFuncPtrTable (see [ECUC\_Mem\_00026]), MemAcc shall call the Mem driver service functions via the Mem driver function pointer table. Otherwise

24 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

before any MemAcc job is requested for the according address area.

the MemAcc shall directly call the Mem driver service functions.c

<span id="page-24-0"></span>**7.4 Module Handling**

Mem driver initialization via EcuM.

called after the module has been properly initialized.

[MainFunction](#page-72-6) needs to be cyclically triggered.

the Mem main function triggering via SchM.

*Upstream requirements:* [SRS\\_MemHwAb\\_14056](#page-15-2)

<span id="page-24-3"></span>**7.5 General Design Rules**

<span id="page-24-4"></span>**[SWS\_MemAcc\_00083]**

*independent.*

can also initialize the Mem driver's individual initialization functions.

can call all Mem main functions within [MemAcc\\_MainFunction](#page-72-6).

The MemAcc module is initialized via [MemAcc\\_Init](#page-48-6). Except for [MemAcc\\_GetVer](#page-49-5)[sionInfo](#page-49-5) and [MemAcc\\_Init](#page-48-6), the API functions of the MemAcc module may only be

Depending on the MemInvocation (see [ECUC\_Mem\_00025]) attribute, MemAcc

Figure [9.3](#page-78-2) shows the Mem driver initialization via MemAcc while figure [9.4](#page-79-1) shows the

Since most of the MemAcc module services are asynchronous services, the [MemAcc\\_-](#page-72-6)

Depending on the MemInvocation (see [ECUC\_Mem\_00025]) attribute, MemAcc

*Note: In case Mem drivers shall be dynamically activated, the scheduling of the Mem driver main functions cannot be done via the SchM. Therefore, the MemAcc module has to take care of the main function triggering depending on the individual Mem driver*

Figure [9.5](#page-80-1) shows the Mem main function triggering via MemAcc while figure [9.6](#page-81-1) shows

*Note: The MemAcc module will be used with different kinds of Mem drivers, e.g., for internal and external memory devices. Thus, MemAcc has to be completely hardware*

25 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

dThe MemAcc module implementation shall be hardware independent.c

<span id="page-24-1"></span>**7.4.1 Initialization**

<span id="page-24-2"></span>**7.4.2 Scheduling**

*state.*

<span id="page-25-5"></span>**[SWS\_MemAcc\_00098]**

<span id="page-25-2"></span>**[SWS\_MemAcc\_00002]**

<span id="page-25-0"></span>**7.5.1 Retry Mechanism**

<span id="page-25-3"></span>**[SWS\_MemAcc\_00005]**

<span id="page-25-4"></span>**[SWS\_MemAcc\_00100]**

<span id="page-25-1"></span>**7.5.2 Address Alignment**

requirements.

*Upstream requirements:* [SRS\\_MemHwAb\\_14042](#page-14-5)

latest during compile time) for correctness.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14002](#page-13-4)

operation resulted in MEM\_JOB\_FAILED.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14002](#page-13-4)

operation resulted in MEM\_JOB\_FAILED.c

*types. Not all memory devices support a write retry.*

dThe MemAcc module implementation shall support multiple Mem drivers.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-1) [SRS\\_BSW\\_00167,](#page-13-2) [SRS\\_BSW\\_00004](#page-13-3)

dThe MemAcc module shall check static configuration parameters statically (at the

dIf [MemAccNumberOfEraseRetries](#page-92-0) is set to a value > 0, MemAcc shall retry the Mem driver erase operation according to the configured value if the Mem driver erase

dIf [MemAccNumberOfWriteRetries](#page-93-0) is set to a value > 0, MemAcc shall retry the Mem driver write operation according to the configured value if the Mem driver write

*Note: Upper layers shall not have to deal with transient memory write/erase issues. The retry mechanism strongly depends on the underlying memory technology/devices*

The MemAcc module does not perform any kind of buffer alignment. Therefore, the buffers provided by the upper layers need to consider already the alignment require-

[MemAccBufferAlignmentValue](#page-90-1) must be configured to the least common multiple value needed by the underlying Mem drivers. The same applies to the write page

26 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

ments defined by the [MemAccBufferAlignmentValue](#page-90-1) attribute.

<span id="page-26-0"></span>**[SWS\_MemAcc\_00003]**

<span id="page-26-1"></span>**[SWS\_MemAcc\_00004]**

<span id="page-26-2"></span>**[SWS\_MemAcc\_00125]**

<span id="page-26-3"></span>**[SWS\_MemAcc\_00126]**

<span id="page-26-4"></span>**[SWS\_MemAcc\_00127]**

MemEraseBurstSize.c

BurstSize.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

shall reject such job requests with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14048](#page-15-1)

[Erase](#page-64-5) shall reject such job requests with E\_NOT\_OK.c

such job requests with E\_NOT\_OK.c

dThe MemAcc module shall split memory write access requests for the Mem driver layer according to page/page burst size defined by MemWritePageSize/MemWrite-

dIf the start address or the length of a memory write request does not match the physical write segmentation of the device defined by MemWritePageSize, [MemAcc\\_Write](#page-63-4)

dIf the start address or the length of a memory read request does not match the minimum read size of the device defined by MemMinReadSize, [MemAcc\\_Read](#page-61-4) shall reject

dIf the start address or the length of a memory erase request does not match the physical erase segmentation of the device defined by MemEraseSectorSize, [MemAcc\\_-](#page-64-5)

dThe MemAcc module shall split memory erase access requests for the Mem driver layer according to sector/sector burst sizes defined by MemEraseSectorSize/

27 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Note: Mem driver expects request aligned to the physical erase segmentation.*

*Note: Memory requests must be aligned to the physical memory segmentation.*

*Note: Mem driver expects request aligned to the physical write segmentation.*

<span id="page-27-0"></span>**7.5.3 64-Bit Support**

<span id="page-27-5"></span>**[SWS\_MemAcc\_00081]**

<span id="page-27-6"></span>**[SWS\_MemAcc\_00082]**

<span id="page-27-1"></span>**7.6 Error Classification**

API service called with address and length not belonging to the passed address area ID

API service called for an address area ID with a

Dynamic MEM driver activation failed due to

API service called with a hardware ID not belonging to the passed address area ID

pending job request

inconsistent MEM driver binary

<span id="page-27-3"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

<span id="page-27-2"></span>**7.6.1 Development Errors**

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-15-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-15-3)

[LengthType](#page-33-4) shall be defined as a 32-Bit types.c

*Note: Avoid unnecessary overhead due to 64-Bit types.*

dThe MemAcc module shall support address areas larger than 4GBytes, thus [MemAcc\\_AddressType](#page-30-6) and [MemAcc\\_LengthType](#page-33-4) shall be defined as a 64-Bit types

dIf all address areas don't exceed 4GBytes, [MemAcc\\_AddressType](#page-30-6) and [MemAcc\\_-](#page-33-4)

<span id="page-27-4"></span>**[SWS\_MemAcc\_10038] Definiton of development errors in module MemAcc**

*Type of error Related error code Error value* API service called without module initialization MEMACC\_E\_UNINIT 0x01 API service called with NULL pointer argument MEMACC\_E\_PARAM\_POINTER 0x02 API service called with wrong address area ID MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID 0x03

28 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MEMACC\_E\_PARAM\_ADDRESS\_LENGTH 0x04

MEMACC\_E\_PARAM\_HW\_ID 0x05

MEMACC\_E\_BUSY 0x06

MEMACC\_E\_MEM\_INIT\_FAILED 0x07

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-5) [SRS\\_BSW\\_00386,](#page-13-6) [SRS\\_BSW\\_00327](#page-13-7)

in case the address area configuration of one address area exceeds 4GBytes.c

<span id="page-28-0"></span>**7.6.3 Production Errors**

There are no production errors.

<span id="page-28-1"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

29 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-29-0"></span>**8 API Specification**

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

In this chapter all types included from the following files are listed.

<span id="page-29-4"></span>**[SWS\_MemAcc\_10037] Definition of imported datatypes of module MemAcc**

Mem.h Mem\_AddressType Mem.h Mem\_ConfigType Mem.h Mem\_DataType

Mem.h Mem\_HwServiceIdType Mem.h Mem\_InstanceIdType

Mem.h Mem\_LengthType

Std\_Types.h Std\_VersionInfoType

<span id="page-29-5"></span>**[SWS\_MemAcc\_10000] Definition of datatype MemAcc\_AddressAreaIdType**

30 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-29-1"></span>**8.1 Imported Types**

<span id="page-29-2"></span>**8.2 Type Definitions**

*Kind* Type *Derived from* uint16

<span id="page-29-3"></span>**8.2.1 MemAcc\_AddressAreaIdType**

<span id="page-29-6"></span>*Name* MemAcc\_AddressAreaIdType

*Description* Unique address area ID type. *Available via* MemAcc\_GeneralTypes.h

*Upstream requirements:* [SRS\\_MemHwAb\\_14057](#page-15-0)

d

c

d

c

Mem

<span id="page-30-0"></span>**8.2.2 MemAcc\_AddressType**

*Name* MemAcc\_AddressType

*Description* Logical memory address type. *Available via* MemAcc\_GeneralTypes.h

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-13-8)

*Description* Postbuild configuration structure type.

*Upstream requirements:* [SRS\\_MemHwAb\\_14051](#page-15-4)

<span id="page-30-7"></span>*Name* MemAcc\_ConfigType

*Kind* Structure

*Available via* MemAcc.h

<span id="page-30-2"></span>**8.2.4 MemAcc\_DataType**

*Name* MemAcc\_DataType

*Kind* Type *Derived from* uint8

<span id="page-30-1"></span>**8.2.3 MemAcc\_ConfigType**

*Kind* Type

*Derived from*

d

c

d

c

d

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-15-3)

<span id="page-30-4"></span>**[SWS\_MemAcc\_10001] Definition of datatype MemAcc\_AddressType**

<span id="page-30-6"></span>*Basetype Variation*

<span id="page-30-3"></span>**[SWS\_MemAcc\_10002] Definition of datatype MemAcc\_ConfigType**

<span id="page-30-5"></span>**[SWS\_MemAcc\_10004] Definition of datatype MemAcc\_DataType**

<span id="page-30-8"></span>5

31 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

uint32 –

uint64 –

4

<span id="page-31-1"></span>**[SWS\_MemAcc\_10039] Definition of datatype MemAcc\_JobResultType**

<span id="page-31-2"></span>MEMACC\_OK 0x00 The last MemAcc job was finished

MEMACC\_FAILED 0x01 The last MemAcc job resulted in an unspecific

MEMACC\_INCONSISTENT 0x02 The results of the last MemAcc job didn't

MEMACC\_CANCELED 0x03 The last MemAcc job was canceled

32 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

successfully

memory area

0x04 The last memory operation returned an uncorrectable ECC error

0x05 The last memory operation returned a correctable ECC error

memory driver

0x06 The service requested is not available for this

failure and the job was not completed

meet the expected result, e.g. a blank check operation was applied on a non-blank

*Description* General data type. *Available via* MemAcc\_GeneralTypes.h

<span id="page-31-0"></span>**8.2.5 MemAcc\_JobResultType**

*Name* MemAcc\_JobResultType

*Kind* Enumeration

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

MEMACC\_ECC\_ UNCORRECTED

MEMACC\_ECC\_ CORRECTED

MEMACC\_MEM\_ SERVICE\_NOT\_AVAIL

*Description* Asynchronous job result type. *Available via* MemAcc\_GeneralTypes.h

c

d

c

*Range*

<span id="page-32-0"></span>**8.2.6 MemAcc\_JobStatusType**

*Name* MemAcc\_JobStatusType

*Description* Asynchronous job status type. *Available via* MemAcc\_GeneralTypes.h

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

MEMACC\_

MEMACC\_

JOB

*Description* Type for asynchronous jobs. *Available via* MemAcc\_GeneralTypes.h

MEMHWSPECIFIC\_JOB

REQUESTLOCK\_JOB

MEMACC\_BLANKCHECK\_

*Kind* Enumeration

<span id="page-32-1"></span>**8.2.7 MemAcc\_JobType**

*Name* MemAcc\_JobType *Kind* Enumeration

d

c

d

c

*Range*

*Range*

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

<span id="page-32-2"></span>**[SWS\_MemAcc\_10009] Definition of datatype MemAcc\_JobStatusType**

<span id="page-32-3"></span>**[SWS\_MemAcc\_10011] Definition of datatype MemAcc\_JobType**

<span id="page-32-5"></span>MEMACC\_JOB\_IDLE 0x00 Job processing was completed or no job

MEMACC\_JOB\_PENDING 0x01 A job is currently being processed

<span id="page-32-4"></span>MEMACC\_NO\_JOB 0x00 No job currently pending MEMACC\_WRITE\_JOB 0x01 Write job pending MEMACC\_READ\_JOB 0x02 Read job pending MEMACC\_COMPARE\_JOB 0x03 Compare job pending MEMACC\_ERASE\_JOB 0x04 Erase job pending

33 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

currently pending

0x05 Hardware specific job pending

0x06 Blank check job pending

0x07 Request lock job pending

<span id="page-33-0"></span>**8.2.8 MemAcc\_LengthType**

*Name* MemAcc\_LengthType

*Description* Job length type.

*Available via* MemAcc\_GeneralTypes.h

<span id="page-33-1"></span>**8.2.9 MemAcc\_MemoryInfoType**

*Name* MemAcc\_MemoryInfoType

*Kind* Structure

*Upstream requirements:* [SRS\\_MemHwAb\\_14054](#page-15-5)

<span id="page-33-5"></span>LogicalStartAddress

PhysicalStartAddress

MaxOffset

EraseSectorSize

MinReadSize

EraseSectorBurstSize

*Type* uint32

*Type* uint32

*Type* uint32

*Kind* Type

*Derived from*

d

c

d

*Elements*

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-15-3)

<span id="page-33-2"></span>**[SWS\_MemAcc\_10007] Definition of datatype MemAcc\_LengthType**

<span id="page-33-3"></span>**[SWS\_MemAcc\_10012] Definition of datatype MemAcc\_MemoryInfoType**

*Type* [MemAcc\\_AddressType](#page-30-6)

*Type* [MemAcc\\_AddressType](#page-30-6)

*Type* [MemAcc\\_LengthType](#page-33-4)

*Comment* Size of a sector in bytes

*Comment* Logical start address of sub address area

*Comment* Physical start address of sub address area

*Comment* Size of a sector burst in bytes. Equals SectorSize in case burst is

*Comment* Size of sub address area in bytes -1

disabled

5

34 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-33-4"></span>*Basetype Variation*

uint32 –

uint64 –

4

*Comment* Size of a page burst in bytes. Equals WritePageSize in case burst is

*Comment* Smallest readable unit in bytes

*Comment* Write size of a page in bytes

*Comment* Largest readable unit in bytes

disabled

*Comment* Referenced memory driver hardware identifier *Description* This structure contains information of Mem device characteristics. It can be accessed via the

*Type* [MemAcc\\_HwIdType](#page-35-2)

<span id="page-34-1"></span>**[SWS\_MemAcc\_10013] Definition of datatype MemAcc\_JobInfoType**

*Type* [MemAcc\\_AddressType](#page-30-6)

*Type* [MemAcc\\_LengthType](#page-33-4)

*Type* [MemAcc\\_HwIdType](#page-35-2)

*Type* uint32

*Type* uint32

*Comment* Address of currently active address area request

*Comment* Length of the currently active address area request

*Comment* Referenced memory driver hardware identifier

*Comment* Instance ID of the current memory request

5

35 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

WritePageSize

MaxReadSize

HwId

*Available via* MemAcc\_GeneralTypes.h

<span id="page-34-0"></span>**8.2.10 MemAcc\_JobInfoType**

*Name* MemAcc\_JobInfoType

*Kind* Structure

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

<span id="page-34-2"></span>LogicalAddress

MemInstanceId

MemAddress

Length

HwId

c

d

*Elements*

WritePageBurstSize

*Type* uint32

*Type* uint32

*Type* uint32

MemAcc\_GetMemoryInfo() service.

4

*Comment* Length of memory driver request

*Comment* Currently active MemAcc job

*Type* [MemAcc\\_MemJobResultType](#page-39-4) *Comment* Current or last Mem driver result *Description* This structure contains information the current processing state of the MemAcc module.

MemLength

CurrentJob

MemResult

*Upstream requirements:* [SRS\\_MemHwAb\\_14042](#page-14-5)

<span id="page-35-2"></span>requests.

*Available via* MemAcc\_GeneralTypes.h

*Available via* MemAcc\_GeneralTypes.h

<span id="page-35-0"></span>**8.2.11 MemAcc\_HwIdType**

*Name* MemAcc\_HwIdType

*Kind* Type *Derived from* uint32

c

d

c

*Type* uint32

*Type* [MemAcc\\_JobType](#page-32-4)

<span id="page-35-1"></span>**[SWS\_MemAcc\_10010] Definition of datatype MemAcc\_HwIdType**

*Range* 0 - 4294967295 – The name of each enum

*Description* Type for the unique numeric identifiers of all Mem hardware instances used for hardware specific

36 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Comment* Physical address of the current memory driver request

AUTOSAR CP R24-11

parameter is constructed from the Mem module name and the Mem

instance name

<span id="page-36-0"></span>**8.2.12 MemAcc\_MemBinaryHeaderType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemBinaryHeaderType

UniqueId

Flags

Header

Delimiter

InitFunc

DeinitFunc

MainFunc

ReadFunc

WriteFunc

EraseFunc

PropagateErrorFunc

GetJobResultFunc

*Type* uint64 *Comment* Unique ID

*Type* uint64 *Comment* Header flags

*Type* uint64

*Type* uint64

*Kind* Structure

d

*Elements*

<span id="page-36-1"></span>**[SWS\_MemAcc\_10014] Definition of datatype MemAcc\_MemBinaryHeaderType**

*Comment* Address of Mem driver header structure

*Comment* Address of Mem driver delimiter field

*Type* [MemAcc\\_MemInitFuncType](#page-40-4) *Comment* Mem\_Init function pointer

*Type* [MemAcc\\_MemDeInitFuncType](#page-41-4) *Comment* Mem\_Deinit function pointer

*Type* [MemAcc\\_MemMainFuncType](#page-47-3) *Comment* Mem\_Main function pointer

*Type* [MemAcc\\_MemReadFuncType](#page-43-4) *Comment* Mem\_Read function pointer

*Type* [MemAcc\\_MemWriteFuncType](#page-44-2) *Comment* Mem\_Write function pointer

*Type* [MemAcc\\_MemEraseFuncType](#page-45-4) *Comment* Mem\_Erase function pointer

*Type* [MemAcc\\_MemPropagateErrorFuncType](#page-43-5) 5

37 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Type* [MemAcc\\_MemGetJobResultFuncType](#page-41-5) *Comment* Mem\_GetJobResult function pointer

4 *Comment* Mem\_PropagateError function pointer

*Type* [MemAcc\\_MemBlankCheckFuncType](#page-45-5) *Comment* Mem\_BlankCheck function pointer

*Type* [MemAcc\\_MemSuspendFuncType](#page-42-4) *Comment* Mem\_Suspend function pointer

*Type* [MemAcc\\_MemResumeFuncType](#page-42-5) *Comment* Mem\_Resume function pointer

<span id="page-37-1"></span>**[SWS\_MemAcc\_91013] Definition of datatype MemAcc\_MemAddressType**

38 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Type* [MemAcc\\_MemHwSpecificServiceFuncType](#page-46-2) *Comment* Hardware specific service function pointer *Description* This structure contains elements for accessing the Mem driver service functions and consistency

BlankCheckFunc

SuspendFunc

ResumeFunc

information.

*Available via* MemAcc\_MemApi.h

<span id="page-37-0"></span>**8.2.13 MemAcc\_MemAddressType**

<span id="page-37-2"></span>*Name* MemAcc\_MemAddressType

*Derived from* [MemAcc\\_AddressType](#page-30-6)

*Available via* MemAcc\_MemApi.h

*Kind* Type

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-15-3)

*Description* Physical memory device address type

c

d

c

HwSpecificServiceFunc

<span id="page-38-0"></span>**8.2.14 MemAcc\_MemConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-13-8)

<span id="page-38-6"></span>*Name* MemAcc\_MemConfigType

*Available via* MemAcc\_MemApi.h

<span id="page-38-1"></span>**8.2.15 MemAcc\_MemDataType**

<span id="page-38-8"></span>*Name* MemAcc\_MemDataType

<span id="page-38-2"></span>**8.2.16 MemAcc\_MemInstanceIdType**

<span id="page-38-7"></span>*Name* MemAcc\_MemInstanceIdType

*Description* Memory driver instance ID type

*Available via* MemAcc\_MemApi.h

*Kind* Type *Derived from* uint32

*Upstream requirements:* [SRS\\_MemHwAb\\_14043](#page-14-6)

*Description* General data type *Available via* MemAcc\_MemApi.h

*Kind* Type *Derived from* uint8

*Description* Memory driver configuration structure type

*Upstream requirements:* [SRS\\_MemHwAb\\_14051](#page-15-4)

*Kind* Structure

d

c

d

c

d

c

<span id="page-38-3"></span>**[SWS\_MemAcc\_91012] Definition of datatype MemAcc\_MemConfigType**

<span id="page-38-5"></span>**[SWS\_MemAcc\_91020] Definition of datatype MemAcc\_MemDataType**

<span id="page-38-4"></span>**[SWS\_MemAcc\_91011] Definition of datatype MemAcc\_MemInstanceIdType**

39 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-39-0"></span>**8.2.17 MemAcc\_MemJobResultType**

*Name* MemAcc\_MemJobResultType

*Kind* Enumeration

d

c

d

c

*Range*

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

MEM\_ECC\_ UNCORRECTED

*Description* Asynchronous job result type *Available via* MemAcc\_GeneralTypes.h

<span id="page-39-1"></span>**8.2.18 MemAcc\_MemLengthType**

<span id="page-39-5"></span>*Name* MemAcc\_MemLengthType

*Available via* MemAcc\_MemApi.h

*Kind* Type *Derived from* uint32

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-15-3)

*Description* Physical memory device length type

<span id="page-39-2"></span>**[SWS\_MemAcc\_91016] Definition of datatype MemAcc\_MemJobResultType**

<span id="page-39-3"></span>**[SWS\_MemAcc\_91014] Definition of datatype MemAcc\_MemLengthType**

40 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MEM\_JOB\_OK 0x00 The last job has been finished successfully

MEM\_ECC\_CORRECTED 0x05 Correctable ECC errors occurred during

<span id="page-39-4"></span>0x04 Uncorrectable ECC errors occurred during memory access

memory access

MEM\_JOB\_PENDING 0x01 A job is currently being processed MEM\_JOB\_FAILED 0x02 Job failed for some unspecific reason MEM\_INCONSISTENT 0x03 The checked page is not blank

<span id="page-40-0"></span>**8.2.19 MemAcc\_MemHwServiceIdType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14056](#page-15-2)

*Description* Index type for Mem driver hardware specific service table.

<span id="page-40-5"></span>*Name* MemAcc\_MemHwServiceIdType

*Available via* MemAcc\_MemApi.h

<span id="page-40-1"></span>**8.2.20 MemAcc\_MemInitFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Syntax* void (\*MemAcc\_MemInitFuncType) (

pointer interface.

*Name* MemAcc\_MemInitFuncType

)

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Kind* Type *Derived from* uint32

d

c

d

c

<span id="page-40-3"></span>**[SWS\_MemAcc\_10008] Definition of datatype MemAcc\_MemHwServiceIdType**

<span id="page-40-2"></span>**[SWS\_MemAcc\_91000] Definition of datatype MemAcc\_MemInitFuncType**

<span id="page-40-4"></span>[MemAcc\\_MemConfigType\\*](#page-38-6) configPtr

*Parameters (in)* configPtr Pointer to the Mem driver configuration data structure.

*Description* Function pointer for the Mem\_Init service for the invocation of the Mem driver API via function

41 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-41-0"></span>**8.2.21 MemAcc\_MemDeInitFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemDeInitFuncType

*Syntax* void (\*MemAcc\_MemDeInitFuncType) ( void )

<span id="page-41-4"></span>function pointer interface.

<span id="page-41-1"></span>**8.2.22 MemAcc\_MemGetJobResultFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemGetJobResultFuncType

)

*Return value* [MemAcc\\_MemJobResult](#page-39-4) [Type](#page-39-4)

*Available via* MemAcc\_MemApi.h

*Kind* Function Pointer

*Parameters (inout)* None *Parameters (out)* None

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

d

c

**Type**

d

c

<span id="page-41-3"></span>**[SWS\_MemAcc\_91018] Definition of datatype MemAcc\_MemDeInitFuncType**

*Description* Function pointer for the Mem\_DeInit service for the invocation of the Mem driver API via

<span id="page-41-2"></span>**[SWS\_MemAcc\_91002] Definition of datatype MemAcc\_MemGetJobResultFunc**

<span id="page-41-5"></span>Most recent job result.

*Description* Function pointer for the Mem\_JobResultType service for the invocation of the Mem driver API

42 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Syntax* [MemAcc\\_MemJobResultType](#page-39-4) (\*MemAcc\_MemGetJobResultFuncType) ( [MemAcc\\_MemInstanceIdType](#page-38-7) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

via function pointer interface.

<span id="page-42-4"></span>E\_NOT\_OK:The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

E\_NOT\_OK:The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

<span id="page-42-0"></span>**8.2.23 MemAcc\_MemSuspendFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemSuspendFuncType

)

*Syntax* Std\_ReturnType (\*MemAcc\_MemSuspendFuncType) (

function pointer interface.

*Parameters (in)* instanceId ID of the related memory driver instance.

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

<span id="page-42-1"></span>**8.2.24 MemAcc\_MemResumeFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemResumeFuncType

)

*Syntax* Std\_ReturnType (\*MemAcc\_MemResumeFuncType) (

function pointer interface.

*Parameters (in)* instanceId ID of the related memory driver instance.

*Kind* Function Pointer

*Parameters (inout)* None *Parameters (out)* None

*Parameters (inout)* None *Parameters (out)* None

d

c

d

<span id="page-42-2"></span>**[SWS\_MemAcc\_91008] Definition of datatype MemAcc\_MemSuspendFuncType**

[MemAcc\\_MemInstanceIdType](#page-38-7) instanceId

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Function pointer for the Mem\_Suspend service for the invocation of the Mem driver API via

<span id="page-42-3"></span>**[SWS\_MemAcc\_91009] Definition of datatype MemAcc\_MemResumeFuncType**

<span id="page-42-5"></span>[MemAcc\\_MemInstanceIdType](#page-38-7) instanceId

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Function pointer for the Mem\_Resume service for the invocation of the Mem driver API via

5

43 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

module.

service function is not available.

module.

service function is not available.

4

<span id="page-43-3"></span>**[SWS\_MemAcc\_91006] Definition of datatype MemAcc\_MemPropagateError**

<span id="page-43-5"></span>[MemAcc\\_MemInstanceIdType](#page-38-7) instanceId

*Description* Function pointer for the Mem\_PropagateError service for the invocation of the Mem driver API

<span id="page-43-2"></span>**[SWS\_MemAcc\_91003] Definition of datatype MemAcc\_MemReadFuncType**

[MemAcc\\_MemInstanceIdType](#page-38-7) instanceId, [MemAcc\\_MemAddressType](#page-37-2) sourceAddress, [MemAcc\\_MemDataType\\*](#page-38-8) destinationDataPtr,

<span id="page-43-4"></span>5

44 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_MemLengthType](#page-39-5) length

*Parameters (in)* instanceId ID of the related memory driver instance.

*Parameters (in)* instanceId ID of the related memory driver instance.

*Available via* MemAcc\_MemApi.h

<span id="page-43-0"></span>**8.2.25 MemAcc\_MemPropagateErrorFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

)

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

<span id="page-43-1"></span>**8.2.26 MemAcc\_MemReadFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemReadFuncType

)

*Kind* Function Pointer

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Name* MemAcc\_MemPropagateErrorFuncType

*Syntax* void (\*MemAcc\_MemPropagateErrorFuncType) (

via function pointer interface.

*Syntax* Std\_ReturnType (\*MemAcc\_MemReadFuncType) (

c

d

c

d

**FuncType**

E\_NOT\_OK: The requested job has not been accepted by the

E\_NOT\_OK: The requested job has not been accepted by the

4 sourceAddress Physical address to read data from.

length Read length in bytes.

*Parameters (out)* destinationDataPtr Destination memory pointer to store the read data.

function pointer interface.

*Syntax* Std\_ReturnType (\*MemAcc\_MemWriteFuncType) (

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Function pointer for the Mem\_Read service for the invocation of the Mem driver API via

<span id="page-44-1"></span>**[SWS\_MemAcc\_91004] Definition of datatype MemAcc\_MemWriteFuncType**

<span id="page-44-2"></span>[MemAcc\\_MemInstanceIdType](#page-38-7) instanceId, [MemAcc\\_MemAddressType](#page-37-2) targetAddress, [const MemAcc\\_MemDataType\\*](#page-38-8) sourceDataPtr,

instanceId ID of the related memory driver instance. targetAddress Physical write address (aligned to page size). sourceDataPtr Source data pointer (aligned to page size).

length Write length in bytes (aligned to page size).

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Function pointer for the Mem\_Write service for the invocation of the Mem driver API via function

45 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_MemLengthType](#page-39-5) length

module.

*Parameters (inout)* None

c

d

c

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc\_MemApi.h

*Available via* MemAcc\_MemApi.h

<span id="page-44-0"></span>**8.2.27 MemAcc\_MemWriteFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemWriteFuncType

)

pointer interface.

*Kind* Function Pointer

<span id="page-45-0"></span>**8.2.28 MemAcc\_MemEraseFuncType**

d

c

**Type**

*Parameters (in)*

d

*Parameters (in)*

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemEraseFuncType

)

*Syntax* Std\_ReturnType (\*MemAcc\_MemEraseFuncType) (

function pointer interface.

*Kind* Function Pointer

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc\_MemApi.h

<span id="page-45-1"></span>**8.2.29 MemAcc\_MemBlankCheckFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemBlankCheckFuncType

)

*Syntax* Std\_ReturnType (\*MemAcc\_MemBlankCheckFuncType) (

[MemAcc\\_MemLengthType](#page-39-5) length

[MemAcc\\_MemInstanceIdType](#page-38-7) instanceId, [MemAcc\\_MemAddressType](#page-37-2) targetAddress,

targetAddress Physical blank check address.

<span id="page-45-5"></span>5

46 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

length Blank check length.

instanceId ID of the related memory driver instance.

*Kind* Function Pointer

<span id="page-45-2"></span>**[SWS\_MemAcc\_91005] Definition of datatype MemAcc\_MemEraseFuncType**

<span id="page-45-4"></span>[MemAcc\\_MemInstanceIdType](#page-38-7) instanceId, [MemAcc\\_MemAddressType](#page-37-2) targetAddress,

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Function pointer for the Mem\_Erase service for the invocation of the Mem driver API via

module.

<span id="page-45-3"></span>**[SWS\_MemAcc\_91007] Definition of datatype MemAcc\_MemBlankCheckFunc**

instanceId ID of the related memory driver instance. targetAddress Physical erase address (aligned to sector size).

length Erase length in bytes (aligned to sector size).

E\_NOT\_OK: The requested job has not been accepted by the

[MemAcc\\_MemLengthType](#page-39-5) length

E\_NOT\_OK: The requested job has not been accepted by the

4

module.

*Description* Function pointer for the Mem\_BlankCheck service for the invocation of the Mem driver API via

<span id="page-46-1"></span>**[SWS\_MemAcc\_91010] Definition of datatype MemAcc\_MemHwSpecificService**

instanceId ID of the related memory driver instance.

<span id="page-46-2"></span>request.

module.

*Description* Function pointer for the Mem\_HwSpecificService function for the invocation of the Mem driver

47 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

lengthPtr Size pointer of the passed data.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

hwServiceId Hardware specific service request identifier for dispatching the

E\_NOT\_OK: The requested job has not been accepted by the

*Syntax* Std\_ReturnType (\*MemAcc\_MemHwSpecificServiceFuncType) ( [MemAcc\\_MemInstanceIdType](#page-38-7) instanceId, [MemAcc\\_MemHwServiceIdType](#page-40-5) hwServiceId,

> [MemAcc\\_MemDataType\\*](#page-38-8) dataPtr, [MemAcc\\_MemLengthType\\*](#page-39-5) lengthPtr

*Parameters (inout)* dataPtr Request specific data pointer.

API via function pointer interface.

function pointer interface.

<span id="page-46-0"></span>**8.2.30 MemAcc\_MemHwSpecificServiceFuncType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

)

*Kind* Function Pointer

*Name* MemAcc\_MemHwSpecificServiceFuncType

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Parameters (inout)* None *Parameters (out)* None

c

d

c

**FuncType**

*Parameters (in)*

*Parameters (out)* None

*Available via* MemAcc\_MemApi.h

*Available via* MemAcc\_MemApi.h

<span id="page-47-0"></span>**8.2.31 MemAcc\_MemMainFuncType**

d

c

c

**tionType** d

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-14-4)

*Name* MemAcc\_MemMainFuncType

*Syntax* void (\*MemAcc\_MemMainFuncType) ( void )

<span id="page-47-3"></span>function pointer interface.

<span id="page-47-1"></span>**8.2.32 MemAcc\_ApplicationLockNotificationType**

*Name* MemAcc\_ApplicationLockNotificationType

<span id="page-47-4"></span>void )

*Syntax* void (\*MemAcc\_ApplicationLockNotificationType) (

area lock was successfully acquired.

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

*Kind* Function Pointer

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-47-2"></span>**[SWS\_MemAcc\_91001] Definition of datatype MemAcc\_MemMainFuncType**

*Description* Function pointer for the Mem\_MainFunction service for the invocation of the Mem driver API via

<span id="page-47-5"></span>**[SWS\_MemAcc\_91021] Definition of datatype MemAcc\_ApplicationLockNotifica-**

*Description* Type of the function pointer to register an application callback to be notified once the address

48 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

0x03 The underlying Mem driver

<span id="page-48-0"></span>**8.2.33 Extension of Std\_ReturnType**

*Range* E\_MEM\_SERVICE\_NOT\_ AVAIL

*Available via* MemAcc\_MemApi.h

<span id="page-48-1"></span>**8.3 Function Definitions**

<span id="page-48-2"></span>**8.3.1 Synchronous Functions**

*Service Name* MemAcc\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

<span id="page-48-5"></span>**[SWS\_MemAcc\_00025]**

*Syntax* void MemAcc\_Init (

)

<span id="page-48-3"></span>**8.3.1.1 MemAcc\_Init**

*Description* Overlayed return value of Std\_ReturnType for Mem driver API

<span id="page-48-4"></span>**[SWS\_MemAcc\_10015] Definition of API function MemAcc\_Init** *Upstream requirements:* [SRS\\_MemHwAb\\_14035,](#page-14-7) [SRS\\_MemHwAb\\_14037](#page-14-8)

<span id="page-48-6"></span>[const MemAcc\\_ConfigType\\*](#page-30-7) configPtr

*Description* Initialization function - initializes all variables and sets the module state to initialized.

dThe service [MemAcc\\_Init](#page-48-6) shall initialize the MemAcc module internal states. If MemInvocation (see [ECUC\_Mem\_00025]) is set to INDIRECT\_DYNAMIC or INDI-RECT\_STATIC, [MemAcc\\_Init](#page-48-6) shall also initialize all available Mem drivers by calling

49 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Parameters (in)* configPtr Pointer to selected configuration structure.

*Upstream requirements:* [SRS\\_MemHwAb\\_14037,](#page-14-8) [SRS\\_MemHwAb\\_14047](#page-15-6)

the Mem driver's individual initialization functions.c

**Acc** d

c

d

c

<span id="page-48-7"></span>**[SWS\_MemAcc\_91022] Definition of Std\_ReturnType-extension for module Mem**

AUTOSAR CP R24-11

service function is not available.

<span id="page-49-0"></span>**8.3.1.2 MemAcc\_DeInit**

*Service Name* MemAcc\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x13

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

<span id="page-49-4"></span>**[SWS\_MemAcc\_00111]**

*Syntax* void MemAcc\_DeInit (

d

c

d

*Upstream requirements:* [SRS\\_MemHwAb\\_14037](#page-14-8)

<span id="page-49-6"></span>void )

*Upstream requirements:* [SRS\\_MemHwAb\\_14047](#page-15-6)

<span id="page-49-1"></span>**8.3.1.3 MemAcc\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00003](#page-13-9)

*Service Name* MemAcc\_GetVersionInfo

*Service ID [hex]* 0x02

*Syntax* void MemAcc\_GetVersionInfo (

)

by calling the Mem driver's individual de-initialization functions.c

<span id="page-49-3"></span>**[SWS\_MemAcc\_10041] Definition of API function MemAcc\_DeInit**

*Description* Deinitialize module. If there are still access jobs pending, they are immediately terminated and

dThe service [MemAcc\\_DeInit](#page-49-6) shall de-initialize the MemAcc module internal states. If MemInvocation (see [ECUC\_Mem\_00025]) is set to INDIRECT\_DYNAMIC or IN-DIRECT\_STATIC, [MemAcc\\_DeInit](#page-49-6) shall also de-initialize all available Mem drivers

<span id="page-49-2"></span>**[SWS\_MemAcc\_10016] Definition of API function MemAcc\_GetVersionInfo**

Std\_VersionInfoType\* versionInfoPtr

<span id="page-49-5"></span>5

50 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

accept any new job requests after this service is processed.

the module state is set to unitialized. Therefore, MemAcc must be re-initialized before it will

4

*Parameters (out)* versionInfoPtr Pointer to where to store the version information of this module.

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetVersionInfo](#page-49-5) shall raise the development error

<span id="page-50-2"></span>**[SWS\_MemAcc\_10019] Definition of API function MemAcc\_GetJobResult**

<span id="page-50-3"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId

*Return value* [MemAcc\\_JobResultType](#page-31-2) Most recent job result of the referenced address area. *Description* Returns the consolidated job result of the address area referenced by addressAreaId.

51 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Description* Service to return the version information of the MemAcc module.

MEMACC\_E\_PARAM\_POINTER if the argument is a NULL pointer.c

*Syntax* [MemAcc\\_JobResultType](#page-31-2) MemAcc\_GetJobResult (

*Parameters (in)* addressAreaId Numeric identifier of address area.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

<span id="page-50-1"></span>**[SWS\_MemAcc\_00027]**

c

d

c

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

<span id="page-50-0"></span>**8.3.1.4 MemAcc\_GetJobResult**

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Service Name* MemAcc\_GetJobResult

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-50-4"></span>)

<span id="page-51-3"></span>**[SWS\_MemAcc\_00092]**

<span id="page-51-2"></span>**[SWS\_MemAcc\_00033]**

MEMACC\_E\_UNINIT.c

<span id="page-51-1"></span>**[SWS\_MemAcc\_00034]**

MemAcc job.c

*job.*

d

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

<span id="page-51-0"></span>**8.3.1.5 MemAcc\_GetJobStatus**

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Service Name* MemAcc\_GetJobStatus

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-51-6"></span>)

development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

*Syntax* [MemAcc\\_JobStatusType](#page-32-5) MemAcc\_GetJobStatus (

*Parameters (in)* addressAreaId Numeric identifier of address area.

*Description* Returns the status of the MemAcc job referenced by addressAreaId.

dThe service [MemAcc\\_GetJobResult](#page-50-3) shall return the consolidated result of the last

*Note: If a MemAcc job is still pending, the API returns the result of the last MemAcc*

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetJobResult](#page-50-3) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetJobResult](#page-50-3) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetJobResult](#page-50-3) shall check that the provided [addressAreaId](#page-50-4) is consistent with the configuration. If this check fails, [MemAcc\\_GetJobResult](#page-50-3) shall raise the

<span id="page-51-4"></span>**[SWS\_MemAcc\_10040] Definition of API function MemAcc\_GetJobStatus**

<span id="page-51-5"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId

*Return value* [MemAcc\\_JobStatusType](#page-32-5) Most recent job result of the referenced address area.

5

52 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

4

dThe service [MemAcc\\_GetJobStatus](#page-51-5) shall return MEMACC\_JOB\_IDLE for the refer-

dThe service [MemAcc\\_GetJobStatus](#page-51-5) shall return MEMACC\_JOB\_PENDING for the

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetJobStatus](#page-51-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetJobStatus](#page-51-5) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetJobStatus](#page-51-5) shall check that the provided [addressAreaId](#page-51-6) is consistent with the configuration. If this check fails, [MemAcc\\_GetJobStatus](#page-51-5) shall raise the

53 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

referenced [addressAreaId](#page-51-6) if MemAcc is currently processing a job request.c

enced [addressAreaId](#page-51-6) if MemAcc is not processing a job request.c

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-52-2"></span>**[SWS\_MemAcc\_00118]**

<span id="page-52-3"></span>**[SWS\_MemAcc\_00119]**

<span id="page-52-1"></span>**[SWS\_MemAcc\_00117]**

MEMACC\_E\_UNINIT.c

<span id="page-52-0"></span>**[SWS\_MemAcc\_00124]**

c

<span id="page-53-0"></span>**8.3.1.6 MemAcc\_GetMemoryInfo**

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14054](#page-15-5)

*Syntax* Std\_ReturnType MemAcc\_GetMemoryInfo (

*Service Name* MemAcc\_GetMemoryInfo

)

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-53-2"></span>**[SWS\_MemAcc\_00035]**

MEMACC\_E\_UNINIT.c

<span id="page-53-1"></span>**[SWS\_MemAcc\_00036]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-53-3"></span>**[SWS\_MemAcc\_10020] Definition of API function MemAcc\_GetMemoryInfo**

<span id="page-53-4"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId,

<span id="page-53-5"></span>address Address in logical address space from which corresponding

area. It can be used by an upper layer to get all necessary information to align the start address

memory device information shall be retrieved.

E\_NOT\_OK: The requested addressAreaId and address are

[MemAcc\\_MemoryInfoType\\*](#page-33-5) memoryInfoPtr

*Parameters (out)* memoryInfoPtr Destination memory pointer to store the memory device

*Return value* Std\_ReturnType E\_OK: The requested addressAreaId and address are valid.

<span id="page-53-6"></span>information.

invalid. *Description* This service function retrieves the physical memory device information of a specific address

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetMemoryInfo](#page-53-4) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetMemoryInfo](#page-53-4) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetMemoryInfo](#page-53-4) shall check that the provided [addressAreaId](#page-53-5) is consistent with the configuration. If this check fails, [MemAcc\\_GetMemoryInfo](#page-53-4) shall raise the

54 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_AddressType](#page-30-6) address,

*Parameters (in)* addressAreaId Numeric identifier of address area.

and trim the length for erase/write jobs.

<span id="page-54-1"></span>**[SWS\_MemAcc\_00037]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

<span id="page-54-0"></span>**8.3.1.7 MemAcc\_GetProcessedLength**

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Service Name* MemAcc\_GetProcessedLength

<span id="page-54-6"></span>)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

ment error MEMACC\_E\_UNINIT.c

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

<span id="page-54-3"></span>**[SWS\_MemAcc\_00120]**

<span id="page-54-2"></span>**[SWS\_MemAcc\_00038]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [MemAcc\\_LengthType](#page-33-4) MemAcc\_GetProcessedLength (

*Parameters (in)* addressAreaId Numeric identifier of address area.

*Return value* [MemAcc\\_LengthType](#page-33-4) Processed length of current job (in bytes).

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetMemoryInfo](#page-53-4) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the [memoryInfoPtr](#page-53-6) argument is a NULL pointer.c

<span id="page-54-4"></span>**[SWS\_MemAcc\_10021] Definition of API function MemAcc\_GetProcessedLength**

<span id="page-54-5"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId

*Description* Returns the accumulated number of bytes that have already been processed in the current job.

dThe service [MemAcc\\_GetProcessedLength](#page-54-5) shall return the processed length of the current MemAcc job referenced by [addressAreaId](#page-54-6). The processed length information shall only be updated if the underlying Mem job was successfully completed.c

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetProcessedLength](#page-54-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetProcessedLength](#page-54-5) shall raise the develop-

55 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-55-1"></span>**[SWS\_MemAcc\_00039]**

<span id="page-55-0"></span>**8.3.1.8 MemAcc\_GetJobInfo**

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

*Syntax* void MemAcc\_GetJobInfo (

)

*Service Name* MemAcc\_GetJobInfo

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Return value* None

<span id="page-55-3"></span>**[SWS\_MemAcc\_00040]**

MEMACC\_E\_UNINIT.c

<span id="page-55-2"></span>**[SWS\_MemAcc\_00041]**

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetProcessedLength](#page-54-5) shall check that the provided [addressAreaId](#page-54-6) is consistent with the configuration. If this check fails, [MemAcc\\_GetProcessedLength](#page-54-5)

shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-55-4"></span>**[SWS\_MemAcc\_10022] Definition of API function MemAcc\_GetJobInfo**

<span id="page-55-5"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId,

*Parameters (out)* jobInfoPtr Structure pointer to return the detailed processing information of

*Description* Returns detailed information about the current memory job like memory device ID, job type, job,

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetJobInfo](#page-55-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetJobInfo](#page-55-5) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_GetJobInfo](#page-55-5) shall check that the provided [addressAreaId](#page-55-6) is consistent

56 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-55-6"></span>the current job.

<span id="page-55-7"></span>processing state or job result, address area as well as address and length. In case no job is pending on the referenced address area, the function returns the information of the last job.

[MemAcc\\_JobInfoType\\*](#page-34-2) jobInfoPtr

*Parameters (in)* addressAreaId Numeric identifier of address area.

with the configuration. If this check fails, [MemAcc\\_GetJobInfo](#page-55-5) shall raise the devel-

dIf development error detection is enabled by [MemAccDevErrorDe](#page-86-0)[tect](#page-86-0), the service [MemAcc\\_GetJobInfo](#page-55-5) shall raise the development error

MEMACC\_E\_PARAM\_POINTER if the [jobInfoPtr](#page-55-7) argument is a NULL pointer.c

<span id="page-56-3"></span>**[SWS\_MemAcc\_10033] Definition of API function MemAcc\_ActivateMem**

<span id="page-56-4"></span>[MemAcc\\_AddressType](#page-30-6) headerAddress,

*Parameters (in)* headerAddress Physical start address of Mem driver header structure.

*Return value* Std\_ReturnType E\_OK: Mem driver activation successful.

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047](#page-15-6)

[headerAddress](#page-56-6) and update the internal driver activation state.c

<span id="page-56-6"></span><span id="page-56-5"></span>hwId Unique numeric memory driver identifier.

*Description* Dynamic activation and initialization of a Mem driver referenced by hwId and headerAddress.

dIf MemInvocation (see [ECUC\_Mem\_00025]) is set to INDIRECT\_DYNAMIC, the service [MemAcc\\_ActivateMem](#page-56-4) shall initialize the Mem driver referenced by [hwId](#page-56-5) and

57 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

E\_NOT\_OK: Mem driver activation failed.

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047](#page-15-6)

[MemAcc\\_HwIdType](#page-35-2) hwId

*Syntax* Std\_ReturnType MemAcc\_ActivateMem (

opment error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-56-1"></span>**[SWS\_MemAcc\_00042]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

<span id="page-56-0"></span>**8.3.1.9 MemAcc\_ActivateMem**

*Service Name* MemAcc\_ActivateMem

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

<span id="page-56-2"></span>**[SWS\_MemAcc\_00121]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

d

c

<span id="page-57-1"></span>**[SWS\_MemAcc\_00088]**

MEMACC\_E\_UNINIT.c

<span id="page-57-2"></span>**[SWS\_MemAcc\_00089]**

in the following sequence:

2. Unique ID validity

d

MEMACC\_E\_MEM\_INIT\_FAILED.c

<span id="page-57-0"></span>**8.3.1.10 MemAcc\_DeactivateMem**

*Service Name* MemAcc\_DeactivateMem

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_ActivateMem](#page-56-4) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_ActivateMem](#page-56-4) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_ActivateMem](#page-56-4) shall ensure the validity of the Mem driver binary by checks

1. Comparing the header address field with the start address of the Mem driver

If any of these checks fails [MemAcc\\_ActivateMem](#page-56-4) shall raise the development error

<span id="page-57-3"></span>**[SWS\_MemAcc\_10034] Definition of API function MemAcc\_DeactivateMem**

<span id="page-57-4"></span>[MemAcc\\_AddressType](#page-30-6) headerAddress,

*Parameters (in)* headerAddress Physical start address of Mem driver header structure.

*Return value* Std\_ReturnType E\_OK: Mem driver deactivation successful.

<span id="page-57-6"></span><span id="page-57-5"></span>hwId Unique numeric memory driver identifier.

5

58 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

E\_NOT\_OK: Mem driver deactivation failed.

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047](#page-15-6)

[MemAcc\\_HwIdType](#page-35-2) hwId

*Syntax* Std\_ReturnType MemAcc\_DeactivateMem (

binary (if the Mem driver was not compiled as a relocatable binary)

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14049](#page-15-7)

3. Availability and consistency of the delimiter field

4

dIf MemInvocation (see [ECUC\_Mem\_00025]) is set to INDIRECT\_DYNAMIC, the service [MemAcc\\_DeactivateMem](#page-57-4) shall de-initialize the Mem driver referenced by

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_DeactivateMem](#page-57-4) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_DeactivateMem](#page-57-4) shall raise the development error

dIn case a MemAcc job is still pending, the service [MemAcc\\_DeactivateMem](#page-57-4) shall

*Note: After calling the MemAcc\_DeactivateMem service, the integration code shall also clear the memory area where the corresponding Mem driver is stored to prevent*

<span id="page-58-4"></span>**[SWS\_MemAcc\_10031] Definition of API function MemAcc\_ReleaseLock**

[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId,

<span id="page-58-5"></span>5

59 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_AddressType](#page-30-6) address, [MemAcc\\_LengthType](#page-33-4) length

*Description* Dynamic deactivation of a Mem driver referenced by hwId and headerAddress.

[hwId](#page-57-5) and [headerAddress](#page-57-6) and update the internal driver activation state.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047](#page-15-6)

*Available via* MemAcc.h

<span id="page-58-3"></span>**[SWS\_MemAcc\_00122]**

<span id="page-58-1"></span>**[SWS\_MemAcc\_00090]**

MEMACC\_E\_UNINIT.c

<span id="page-58-2"></span>**[SWS\_MemAcc\_00123]**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-14-9)

return E\_NOT\_OK without any further action.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14055](#page-15-8)

*Syntax* Std\_ReturnType MemAcc\_ReleaseLock (

*accidental execution of a Mem driver.*

<span id="page-58-0"></span>**8.3.1.11 MemAcc\_ReleaseLock**

*Service Name* MemAcc\_ReleaseLock

)

c

d

E\_NOT\_OK: The requested job has been rejected by the module.

4

<span id="page-59-4"></span><span id="page-59-3"></span>addressAreaId Numeric identifier of address area. address Logical start address to identify lock area.

<span id="page-59-5"></span>length Length to identify lock area.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_ReleaseLock](#page-58-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_ReleaseLock](#page-58-5) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_ReleaseLock](#page-58-5) shall check that the provided [addressAreaId](#page-59-3) is consistent with the configuration. If this check fails, [MemAcc\\_ReleaseLock](#page-58-5) shall raise the devel-

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_ReleaseLock](#page-58-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [address](#page-59-4) and

60 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Description* Release access lock of provided address area.

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-13-10) [SRS\\_MemHwAb\\_14038](#page-14-10)

opment error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

[length](#page-59-5) is invalid, i.e. not mapped to a specific Mem driver.c

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

<span id="page-59-2"></span>**[SWS\_MemAcc\_00076]**

MEMACC\_E\_UNINIT.c

<span id="page-59-1"></span>**[SWS\_MemAcc\_00093]**

<span id="page-59-0"></span>**[SWS\_MemAcc\_00077]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-60-0"></span>**8.3.2 Asynchronous Functions**

*Service Name* MemAcc\_Cancel

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

<span id="page-60-3"></span>**[SWS\_MemAcc\_00028]**

current MemAcc job.c

<span id="page-60-2"></span>**[SWS\_MemAcc\_00029]**

*Syntax* void MemAcc\_Cancel (

<span id="page-60-6"></span>)

ignored.

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-14-9)

<span id="page-60-4"></span>**[SWS\_MemAcc\_10018] Definition of API function MemAcc\_Cancel**

<span id="page-60-5"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId

*Description* Triggers a cancel operation of the pending job for the address area referenced by the address

dWhen the [MemAcc\\_Cancel](#page-60-5) service is called by an upper layer, the MemAcc module shall wait for the completion of a pending Mem job and stop further processing of the

*Note: Not all memory devices support a cancel operation in hardware. To keep the behavior consistent, the cancel operation is only applied on the physical segmentation.*

dIn case no MemAcc job is pending, the [MemAcc\\_Cancel](#page-60-5) service shall just return without any further action, i.e., the result of the last MemAcc job shall not be affected.c

61 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

AreaId. Cancelling affects only jobs in pending state. For any other states, the request will be

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039](#page-14-11)

*Parameters (in)* addressAreaId Numeric identifier of address area.

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14044](#page-14-0)

<span id="page-60-1"></span>**8.3.2.1 MemAcc\_Cancel**

d

c

<span id="page-61-2"></span>**[SWS\_MemAcc\_00030]**

<span id="page-61-1"></span>**[SWS\_MemAcc\_00031]**

<span id="page-61-0"></span>**8.3.2.2 MemAcc\_Read**

*Service Name* MemAcc\_Read

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* MemAcc.h

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType MemAcc\_Read (

ECC error.

)

d

c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Cancel](#page-60-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_Cancel](#page-60-5) shall raise the development error MEMACC\_E\_UNINIT.c

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Cancel](#page-60-5) shall check that the provided [addressAreaId](#page-60-6) is consistent with the configuration. If this check fails, [MemAcc\\_Cancel](#page-60-5) shall raise the development error

<span id="page-61-3"></span>**[SWS\_MemAcc\_10023] Definition of API function MemAcc\_Read** *Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039](#page-14-11)

[MemAcc\\_LengthType](#page-33-4) length

<span id="page-61-4"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId, [MemAcc\\_AddressType](#page-30-6) sourceAddress, [MemAcc\\_DataType\\*](#page-30-8) destinationDataPtr,

<span id="page-61-7"></span><span id="page-61-5"></span>addressAreaId Numeric identifier of address area. sourceAddress Read address in logical address space.

*Parameters (out)* destinationDataPtr Destination memory pointer to store the read data.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a read job to copy data from the source address into the referenced destination data

62 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-61-8"></span>length Read length in bytes (aligned to MemMinReadSize)

buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_OK. If the read operation failed, the result of the job is either MEMACC\_FAILED in case of a general error or MEMACC\_ ECC\_CORRECTED/MEMACC\_ECC\_UNCORRECTED in case of a correctable/uncorrectable

<span id="page-61-6"></span>E\_NOT\_OK: The requested job has not been accepted by the

<span id="page-62-4"></span>**[SWS\_MemAcc\_00043]**

<span id="page-62-0"></span>**[SWS\_MemAcc\_00044]**

<span id="page-62-1"></span>**[SWS\_MemAcc\_00045]**

<span id="page-62-2"></span>**[SWS\_MemAcc\_00046]**

<span id="page-62-3"></span>**[SWS\_MemAcc\_00047]**

configured area.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

[destinationDataPtr](#page-61-6) argument is a NULL pointer.c

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Read](#page-61-4) shall check that the MemAcc module has been initialized. If this check

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Read](#page-61-4) shall check that the provided [addressAreaId](#page-61-5) is consistent with the configuration. If this check fails, [MemAcc\\_Read](#page-61-4) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Read](#page-61-4) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the

dIf development error detection is enabled by [MemAccDevErrorDe](#page-86-0)[tect](#page-86-0), the service [MemAcc\\_Read](#page-61-4) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [sourceAd](#page-61-7)[dress](#page-61-7) and [length](#page-61-8) is invalid, i.e. not aligned to MemMinReadSize or exceeds the

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Read](#page-61-4) shall raise the development error MEMACC\_E\_BUSY if a previous

63 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAcc job for the same addressAreaId is still being processed.c

fails, [MemAcc\\_Read](#page-61-4) shall raise the development error MEMACC\_E\_UNINIT.c

<span id="page-63-0"></span>**8.3.2.3 MemAcc\_Write**

*Service Name* MemAcc\_Write

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-63-2"></span>**[SWS\_MemAcc\_00048]**

<span id="page-63-1"></span>**[SWS\_MemAcc\_00049]**

*Parameters (in)*

*Syntax* Std\_ReturnType MemAcc\_Write (

)

d

c

<span id="page-63-3"></span>**[SWS\_MemAcc\_10024] Definition of API function MemAcc\_Write** *Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039](#page-14-11)

[MemAcc\\_LengthType](#page-33-4) length

<span id="page-63-4"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId, [MemAcc\\_AddressType](#page-30-6) targetAddress, [const MemAcc\\_DataType\\*](#page-30-8) sourceDataPtr,

<span id="page-63-7"></span><span id="page-63-5"></span>addressAreaId Numeric identifier of address area. targetAddress Write address in logical address space.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a write job to store the passed data to the provided address area with given address

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Write](#page-63-4) shall check that the MemAcc module has been initialized. If this check

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Write](#page-63-4) shall check that the provided [addressAreaId](#page-63-5) is consistent with the configuration. If this check fails, [MemAcc\\_Write](#page-63-4) shall raise the development error

64 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

fails, [MemAcc\\_Write](#page-63-4) shall raise the development error MEMACC\_E\_UNINIT.c

the data, the result is MEMACC\_FAILED.

<span id="page-63-8"></span>length Write length in bytes (aligned to page size).

<span id="page-63-6"></span>sourceDataPtr Source data pointer (aligned to MemAccBufferAlignmentValue).

and length. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_OK. If there was an issue writing

E\_NOT\_OK: The requested job has not been accepted by the

<span id="page-64-1"></span>**[SWS\_MemAcc\_00050]**

<span id="page-64-2"></span>**[SWS\_MemAcc\_00051]**

the configured area.c

<span id="page-64-3"></span>**[SWS\_MemAcc\_00052]**

<span id="page-64-0"></span>**8.3.2.4 MemAcc\_Erase**

*Service Name* MemAcc\_Erase

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Syntax* Std\_ReturnType MemAcc\_Erase (

)

d

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

[sourceDataPtr](#page-63-6) argument is a NULL pointer.c

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Write](#page-63-4) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the

dIf development error detection is enabled by [MemAccDevErrorDe](#page-86-0)[tect](#page-86-0), the service [MemAcc\\_Write](#page-63-4) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [targe](#page-63-7)[tAddress](#page-63-7) and [length](#page-63-8) is invalid, i.e. not aligned to MemWritePageSize or exceeds

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Write](#page-63-4) shall raise the development error MEMACC\_E\_BUSY if a previous

MemAcc job for the same addressAreaId is still being processed.c

<span id="page-64-4"></span>**[SWS\_MemAcc\_10025] Definition of API function MemAcc\_Erase** *Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039](#page-14-11)

[MemAcc\\_LengthType](#page-33-4) length

<span id="page-64-5"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId, [MemAcc\\_AddressType](#page-30-6) targetAddress,

addressAreaId Numeric identifier of address area.

5

65 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-64-7"></span>length Erase length in bytes (aligned to sector size).

<span id="page-64-6"></span>targetAddress Erase address in logical address space (aligned to sector size).

E\_NOT\_OK: The requested job has not been accepted by the

4 *Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

hardware issue, the result of the job is MEM\_JOB\_FAILED.

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Erase](#page-64-5) shall check that the MemAcc module has been initialized. If this check

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Erase](#page-64-5) shall check that the provided addressAreaId is consistent with the configuration. If this check fails, [MemAcc\\_Erase](#page-64-5) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDe](#page-86-0)[tect](#page-86-0), the service [MemAcc\\_Erase](#page-64-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [targe](#page-64-6)[tAddress](#page-64-6) and [length](#page-64-7) is invalid, i.e. not aligned to MemEraseSectorSize or

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Erase](#page-64-5) shall raise the development error MEMACC\_E\_BUSY if a previous

66 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAcc job for the same addressAreaId is still being processed.c

fails, [MemAcc\\_Erase](#page-64-5) shall raise the development error MEMACC\_E\_UNINIT.c

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a

*Description* Triggers an erase job of the given area.

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

<span id="page-65-3"></span>**[SWS\_MemAcc\_00053]**

<span id="page-65-0"></span>**[SWS\_MemAcc\_00054]**

<span id="page-65-1"></span>**[SWS\_MemAcc\_00055]**

exceeds the configured area.c

<span id="page-65-2"></span>**[SWS\_MemAcc\_00056]**

c

<span id="page-66-0"></span>**8.3.2.5 MemAcc\_Compare**

*Service Name* MemAcc\_Compare

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-66-2"></span>**[SWS\_MemAcc\_00057]**

<span id="page-66-1"></span>**[SWS\_MemAcc\_00058]**

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType MemAcc\_Compare (

)

d

c

<span id="page-66-3"></span>**[SWS\_MemAcc\_10026] Definition of API function MemAcc\_Compare**

<span id="page-66-4"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId, [MemAcc\\_AddressType](#page-30-6) sourceAddress, [const MemAcc\\_DataType\\*](#page-30-8) dataPtr, [MemAcc\\_LengthType](#page-33-4) length

<span id="page-66-5"></span>addressAreaId Numeric identifier of address area.

<span id="page-66-7"></span>length Compare length in bytes.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

a mismatch, the result code is MEMACC\_INCONSISTENT.

module.

*Description* Triggers a job to compare the passed data to the memory content of the provided address area.

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Compare](#page-66-4) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_Compare](#page-66-4) shall raise the development error MEMACC\_E\_UNINIT.c

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Compare](#page-66-4) shall check that the provided [addressAreaId](#page-66-5) is consistent with the configuration. If this check fails, [MemAcc\\_Compare](#page-66-4) shall raise the development

67 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-66-6"></span>sourceAddress Compare address in logical address space.

dataPtr Pointer to user data which shall be compared to data in memory.

The job terminates, if all bytes matched or a difference was detected. The result of this service can be retrieved using the MemAcc\_GetJobResult() API. If the compare operation determined

E\_NOT\_OK: The requested job has not been accepted by the

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039](#page-14-11)

<span id="page-67-1"></span>**[SWS\_MemAcc\_00059]**

<span id="page-67-2"></span>**[SWS\_MemAcc\_00060]**

<span id="page-67-3"></span>**[SWS\_MemAcc\_00061]**

<span id="page-67-5"></span>**[SWS\_MemAcc\_00114]**

<span id="page-67-0"></span>**8.3.2.6 MemAcc\_BlankCheck**

*Service Name* MemAcc\_BlankCheck

*Service ID [hex]* 0x0d

*Sync/Async* Asynchronous

)

d

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

the dataPtr argument is a NULL pointer.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-14-3)

[MemAcc\\_GetJobResult](#page-50-3) shall return MEMACC\_OK.c

*Syntax* Std\_ReturnType MemAcc\_BlankCheck (

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Compare](#page-66-4) shall raise the development error MEMACC\_E\_PARAM\_POINTER if

dIf development error detection is enabled by [MemAccDevErrorDe](#page-86-0)[tect](#page-86-0), the service [MemAcc\\_Compare](#page-66-4) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [sourceAd-](#page-66-6)

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_Compare](#page-66-4) shall raise the development error MEMACC\_E\_BUSY if a previous

dIf the compare operation determined a mismatch, the result code returned by the [MemAcc\\_GetJobResult](#page-50-3) service shall be set to MEMACC\_INCONSISTENT, otherwise

<span id="page-67-4"></span>**[SWS\_MemAcc\_10027] Definition of API function MemAcc\_BlankCheck**

<span id="page-67-6"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId, [MemAcc\\_AddressType](#page-30-6) targetAddress,

5

68 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039](#page-14-11)

[MemAcc\\_LengthType](#page-33-4) length

[dress](#page-66-6) and [length](#page-66-7) is invalid, i.e. not aligned to MemMinReadSize.c

MemAcc job for the same addressAreaId is still being processed.c

E\_NOT\_OK: The requested job has been rejected by the module.

4

<span id="page-68-4"></span>addressAreaId Numeric identifier of address area.

length Blank check length in bytes.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Checks if the passed address space is blank, i.e. erased and writeable. The result of this

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_BlankCheck](#page-67-6) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_BlankCheck](#page-67-6) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_BlankCheck](#page-67-6) shall check that the provided [addressAreaId](#page-68-4) is consistent with the configuration. If this check fails, [MemAcc\\_BlankCheck](#page-67-6) shall raise the devel-

dIf development error detection is enabled by [MemAccDevErrorDe](#page-86-0)[tect](#page-86-0), the service [MemAcc\\_BlankCheck](#page-67-6) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by sourceAd-

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_BlankCheck](#page-67-6) shall raise the development error MEMACC\_E\_BUSY if a previ-

69 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

dress and length is invalid, i.e. not aligned to MemWritePageSize.c

ous MemAcc job for the same addressAreaId is still being processed.c

MEMACC\_INCONSISTENT.

targetAddress Blank check address in logical address space.

service can be retrieved using the MemAcc\_GetJobResult API. If the address area defined by targetAddress and length is blank, the result is MEMACC\_OK, otherwise the result is

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

opment error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-68-3"></span>**[SWS\_MemAcc\_00062]**

MEMACC\_E\_UNINIT.c

<span id="page-68-0"></span>**[SWS\_MemAcc\_00063]**

<span id="page-68-1"></span>**[SWS\_MemAcc\_00064]**

<span id="page-68-2"></span>**[SWS\_MemAcc\_00065]**

*Parameters (in)*

c

<span id="page-69-0"></span>**8.3.2.7 MemAcc\_HwSpecificService**

*Service Name* MemAcc\_HwSpecificService

)

*Service ID [hex]* 0xe

*Parameters (out)* None

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

<span id="page-69-1"></span>**[SWS\_MemAcc\_00066]**

error MEMACC\_E\_UNINIT.c

*Parameters (in)*

*Parameters (inout)*

c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

d

[14056](#page-15-2)

*Syntax* Std\_ReturnType MemAcc\_HwSpecificService (

[MemAcc\\_HwIdType](#page-35-2) hwId,

be passed/retrieved by dataPtr.

[MemAcc\\_DataType\\*](#page-30-8) dataPtr, [MemAcc\\_MemLengthType\\*](#page-39-5) lengthPtr

<span id="page-69-2"></span>**[SWS\_MemAcc\_10028] Definition of API function MemAcc\_HwSpecificService** *Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039,](#page-14-11) [SRS\\_MemHwAb\\_-](#page-15-2)

<span id="page-69-3"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId,

[MemAcc\\_MemHwServiceIdType](#page-40-5) hwServiceId,

<span id="page-69-6"></span><span id="page-69-5"></span>addressAreaId Numeric identifier of address area. hwId Unique numeric memory driver identifier.

request.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a hardware specific job request referenced by hwServiceId. Service specific data can

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_HwSpecificService](#page-69-3) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_HwSpecificService](#page-69-3) shall raise the development

70 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-69-4"></span>hwServiceId Hardware specific service request identifier for dispatching the

dataPtr Data pointer pointing to the job buffer. Value can be NULL\_PTR,

lengthPtr Size pointer of the data passed by dataPtr. Can be NULL\_PTR if dataPtr is also NULL\_PTR.

The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the hardware specific operation was successful, the result of the job is MEMACC\_OK. If the

hardware specific operation failed, the result of the job is MEMACC\_FAILED.

the pointer must be valid until the job completed.

if not needed. If dataPtr is used by the hardware specific service,

E\_NOT\_OK: The requested job has not been accepted by the

<span id="page-70-1"></span>**[SWS\_MemAcc\_00067]**

<span id="page-70-2"></span>**[SWS\_MemAcc\_00068]**

<span id="page-70-3"></span>**[SWS\_MemAcc\_00070]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

<span id="page-70-0"></span>**8.3.2.8 MemAcc\_RequestLock**

*Service Name* MemAcc\_RequestLock

*Service ID [hex]* 0x11

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

d

[14055](#page-15-8)

*Syntax* Std\_ReturnType MemAcc\_RequestLock (

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_HwSpecificService](#page-69-3) shall check that the provided [addressAreaId](#page-69-5) is consistent with the configuration. If this check fails, [MemAcc\\_HwSpecificService](#page-69-3)

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_HwSpecificService](#page-69-3) shall raise the development error MEMACC\_E\_PARAM\_HW\_ID if the Mem driver hardware identification given by

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_HwSpecificService](#page-69-3) shall raise the development error MEMACC\_E\_BUSY if

a previous MemAcc job for the same addressAreaId is still being processed.c

<span id="page-70-4"></span>**[SWS\_MemAcc\_10030] Definition of API function MemAcc\_RequestLock**

<span id="page-70-5"></span>[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId,

<span id="page-70-6"></span>addressAreaId Numeric identifier of address area.

locked. 5

71 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_ApplicationLockNotificationType](#page-47-4) lockNotificationFctPtr

<span id="page-70-7"></span>address Logical start address of the address area to identify the Mem

<span id="page-70-8"></span>length Length of the address area to identify the Mem driver to be

driver to be locked.

[MemAcc\\_AddressType](#page-30-6) address, [MemAcc\\_LengthType](#page-33-4) length,

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039,](#page-14-11) [SRS\\_MemHwAb\\_-](#page-15-8)

shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

[hwId](#page-69-6) is invalid or not assigned to the passed addressAreaId.c

E\_NOT\_OK: The requested job has been rejected by the module

<span id="page-71-4"></span>4

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

lock notification function is called by MemAcc.

*Description* Request lock of an address area for exclusive access. Once the lock is granted, the referenced

d[MemAcc\\_RequestLock](#page-70-5) shall lock all memory accesses of the Mem driver referenced

If an upper layer calls a MemAcc service function for an address area which is locked for direct memory access, MemAcc shall still accept the memory access request for the address area but shall not forward the access request to the corresponding Mem

dMemAcc shall wait until the address area referenced by [addressAreaId](#page-70-6) is idle before it calls the lock notification function referenced by [lockNotificationFctPtr](#page-71-4) to notify the upper layer module that the lock of the address area was successfully

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_RequestLock](#page-70-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_RequestLock](#page-70-5) shall raise the development error

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_RequestLock](#page-70-5) shall check that the provided [addressAreaId](#page-70-6) is consistent with the configuration. If this check fails, [MemAcc\\_RequestLock](#page-70-5) shall raise the devel-

72 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

driver until the lock request is released by the [MemAcc\\_ReleaseLock](#page-58-5) service.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*Upstream requirements:* [SRS\\_MemHwAb\\_14038](#page-14-10)

*Upstream requirements:* [SRS\\_MemHwAb\\_14055](#page-15-8)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

opment error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

by the [addressAreaId](#page-70-6), [address](#page-70-7) and [length](#page-70-8) parameter.

<span id="page-71-2"></span>**[SWS\_MemAcc\_00115]**

<span id="page-71-3"></span>**[SWS\_MemAcc\_00116]**

<span id="page-71-1"></span>**[SWS\_MemAcc\_00099]**

MEMACC\_E\_UNINIT.c

<span id="page-71-0"></span>**[SWS\_MemAcc\_00071]**

acquired.c

c

lockNotificationFctPtr Pointer to the callback function to be notified once the address area lock was successfully acquired.

<span id="page-72-3"></span>**[SWS\_MemAcc\_00072]**

<span id="page-72-4"></span>**[SWS\_MemAcc\_00073]**

NULL pointer.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-1)

<span id="page-72-0"></span>**8.4 Callback Notifications**

<span id="page-72-1"></span>**8.5 Scheduled Functions**

<span id="page-72-2"></span>**8.5.1 MemAcc\_MainFunction**

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14047](#page-15-6)

*Syntax* void MemAcc\_MainFunction ( void )

<span id="page-72-6"></span>*Service Name* MemAcc\_MainFunction

*Available via* SchM\_MemAcc.h

*Service ID [hex]* 0x03

[length](#page-70-8) is invalid, i.e. not mapped to a specific Mem driver.c

MemAcc does not provide any call-back notification functions.

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_RequestLock](#page-70-5) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the [lockNotificationFctPtr](#page-71-4) argument is a

dIf development error detection is enabled by [MemAccDevErrorDetect](#page-86-0), the service [MemAcc\\_RequestLock](#page-70-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [address](#page-70-7) and

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-72-5"></span>**[SWS\_MemAcc\_10017] Definition of scheduled function MemAcc\_MainFunction**

*Description* Service to handle the requested jobs and the internal management operations. Depending on the configuration MemAcc will call the Mem driver main functions.

73 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

which is referenced by targetAddress. The result of this service can be retrieved using the Mem\_GetJob Result API. If the checked page is blank, the result of the job is MEM\_JOB\_OK. Otherwise, if the page is not blank, the result is MEM\_INCONSISTENT.

pending, it is immediately terminated (using hardware cancel operation) and the Mem driver module state is set to unitialized. Therefore, Mem must be re-initialized before it will accept any new job requests after this service is processed.

batch defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue, the result of the job is MEM\_JOB\_FAILED.

<span id="page-73-3"></span>**[SWS\_MemAcc\_00084]**

[Function](#page-72-6).

the module.

**MemAcc**

d

*Upstream requirements:* [SRS\\_MemHwAb\\_14047](#page-15-6)

pending for the corresponding Mem driver.c

<span id="page-73-0"></span>**8.6 Expected Interfaces**

<span id="page-73-1"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-13-11)

*API Function Header File Description*

dIf MemInvocation (see [ECUC\_Mem\_00025]) is set to INDIRECT\_DYNAMIC or IN-DIRECT\_STATIC, MemAcc shall call all Mem main functions within [MemAcc\\_Main-](#page-72-6)

[MemAcc\\_MainFunction](#page-72-6) shall only call the Mem main function if there is a job request

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-73-2"></span>**[SWS\_MemAcc\_10036] Definition of mandatory interfaces required by module**

Mem\_BlankCheck Mem.h Triggers a job to check the erased state of the page

Mem\_DeInit Mem.h De-initialize module. If there is still an access job

Mem\_Erase Mem.h Triggers an erase job of the given sector/sector

Mem\_GetJobResult Mem.h Service to return results of the most recent job. 5

74 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

In this chapter all interfaces required from other modules are listed.

dataPtr can be used to pass and return data to/from this service. This service is just a dispatcher to the hardware specific service implementation referenced by hwServiceId. The result of this service can be retrieved using the Mem\_GetJob Result API. If the hardware specific operation was successful, the result of the job is MEM\_JOB\_OK. If the hardware specific operation failed, the result of

in case the Mem driver cannot provide the access error information - typically for ECC faults. It is called by the system ECC handler to propagate an

address into the referenced destination data buffer. The result of this service can be retrieved using the Mem\_GetJobResult API. If the read operation was successful, the result of the job is MEM\_JOB\_OK. If the read operation failed, the result of the job is either MEM\_JOB\_FAILED in case of a general error or MEM\_ECC\_CORRECTED/MEM\_ECC\_ UNCORRECTED in case of a correctable/

provided address area with given address and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the write operation was successful, the job result is MEM\_ JOB\_OK. If there was an issue writing the data, the

the job is MEM\_JOB\_FAILED.

sets the module state to initialized.

internal management operations.

uncorrectable ECC error.

hardware mechanism.

result is MEM\_FAILED.

mechanism.

ECC error to the memory upper layers..

4

Mem\_HwSpecificService Mem.h Triggers a hardware specific memory driver job.

Mem\_Init Mem.h Initialization function - initializes all variables and

Mem\_PropagateError Mem.h This service can be used to report an access error

Mem\_Read Mem.h Triggers a read job to copy the from the source

Mem\_Resume Mem.h Resume suspended memory operation using

c

<span id="page-74-0"></span>**8.6.2 Optional Interfaces**

of the module.

Mem\_Suspend Mem.h Suspend active memory operation using hardware

Mem\_Write Mem.h Triggers a write job to store the passed data to the

This section defines all interfaces, which are required to fulfill an optional functionality

75 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Mem\_MainFunction SchM\_Mem.h Service to handle the requested jobs and the

*API Function Header File Description*

<span id="page-75-2"></span>**[SWS\_MemAcc\_10035] Definition of optional interfaces requested by module**

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-75-3"></span>**[SWS\_MemAcc\_10029] Definition of configurable interface <AddressAreaJob**

[MemAcc\\_AddressAreaIdType](#page-29-6) addressAreaId,

*Description* MemAcc application job end notification callback. The function name is configurable.

jobResult Result of the last MemAcc operation.

76 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_JobResultType](#page-31-2) jobResult

*Parameters (in)* addressAreaId Numeric identifier of address area.

Det\_ReportError Det.h Service to report development errors.

**MemAcc**

d

c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-13-11)

<span id="page-75-0"></span>**8.6.3 Configurable Interfaces**

**EndNotification>**

are not fixed because they are configurable.

<span id="page-75-1"></span>**8.6.3.1 <AddressAreaJobEndNotification>**

*Upstream requirements:* [SRS\\_MemHwAb\\_14041](#page-14-2)

*Service Name* <AddressAreaJobEndNotification>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

*Syntax* void <AddressAreaJobEndNotification> (

*API Function Header File Description*

<span id="page-76-0"></span>**8.7 Service Interfaces**

The MemAcc module does not provide any service interfaces.

77 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

«module» :Mem

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

Mem\_GetJobResult()

<span id="page-77-0"></span>**9 Sequence Diagrams**

Upper Layer

loop Result Polling

<span id="page-77-1"></span>**9.1 Job Handling with Result Polling**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

**Figure 9.1: Job Handling with Result Polling**

78 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

loop Sector

MemAcc\_GetJobStatus()

MemAcc\_GetJobStatus()

MemAcc\_GetJobResult()

MemAcc\_GetJobResult()

«module» :MemAcc

«module» :Mem

Mem\_GetJobResult()

Mem\_30\_PFls\_Init()

Mem\_30\_PFls\_Init()

Mem\_30\_DFls\_Init() Mem\_30\_DFls\_Init() «module» :Mem

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

<span id="page-78-0"></span>**9.2 Job Handling with Job End Notification**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

loop Sector

<UpperLayer>\_JobEndNotification() <UpperLayer>\_JobEndNotification()

<span id="page-78-2"></span>MemAcc\_Init()

MemAcc\_Init()

<span id="page-78-1"></span>**9.3 Mem Driver Initialization by MemAcc**

«module» :EcuM

MemAcc\_MainFunction()

MemAcc\_MainFunction()

**Figure 9.2: Job Handling with Job End Notification**

«module» :MemAcc

**Figure 9.3: Mem Driver Initialization by MemAcc**

79 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

«module» :MemAcc

Upper Layer

«module» :Mem

<span id="page-79-0"></span>**9.4 Mem Driver Initialization by EcuM**

MemAcc\_Init()

<span id="page-79-1"></span>MemAcc\_Init()

«module» :EcuM

«module» :MemAcc

Mem\_30\_PFls\_Init()

Mem\_30\_PFls\_Init()

Mem\_30\_DFls\_Init()

**Figure 9.4: Mem Driver initialization by EcuM**

80 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Mem\_30\_DFls\_Init()

«module» :Mem

<span id="page-80-0"></span>**9.5 Mem Driver Scheduling by MemAcc**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

«module» :MemAcc

loop Sector

MemAcc\_MainFunction()

MemAcc\_MainFunction()

<span id="page-80-1"></span>**Figure 9.5: Mem Driver Scheduling by MemAcc**

81 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAcc\_GetJobStatus() MemAcc\_GetJobStatus() Mem\_GetJobResult()

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Erase() Mem\_Erase()

Upper Layer

loop Result Polling

«module» :Mem

<span id="page-81-0"></span>**9.6 Mem Driver Scheduling by SchM**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

loop Sector

MemAcc\_MainFunction()

MemAcc\_MainFunction()

<span id="page-81-1"></span>**Figure 9.6: Mem Driver Scheduling by SchM**

82 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_GetJobStatus()

MemAcc\_GetJobStatus()

«module» :MemAcc

Mem\_MainFunction()

Mem\_Erase() Mem\_Erase()

Mem\_GetJobResult()

Mem\_GetJobResult()

Mem\_MainFunction()

Upper Layer

loop Result Polling

«module» :MemAcc

Read()

**Figure 9.7: Example Lock/Unlock Sequence**

83 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Read()

<span id="page-82-0"></span>**9.7 Generic Lock Sequence**

MemAcc\_RequestLock()

<ApplicationLockNotification>()

MemAcc\_ReleasetLock()

<span id="page-82-1"></span>MemAcc\_ReleasetLock()

Upper Layer

AUTOSAR CP R24-11

Memory

<span id="page-83-0"></span>**10 Configuration Specification**

<span id="page-83-1"></span>**10.1 How to Read this Chapter**

MemAcc.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-83-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-83-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

84 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

intend to leave chapter [10.1](#page-83-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-96-0) specifies published information of the module MemAcc.

<span id="page-83-2"></span>**10.2 Containers and Configuration Parameters**

of the parameters describe chapter [7](#page-16-0) and chapter [8.](#page-29-0)

<span id="page-84-0"></span>**10.2.1 MemAcc**

MemAcc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

MemAccGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

MemAccSynchronizationGroupConfiguration: EcucParamConfContainerDef

<span id="page-84-2"></span>**[ECUC\_MemAcc\_00001] Definition of EcucModuleDef MemAcc** d

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

lowerMultiplicity = 0 upperMultiplicity = 1

+container

**Module Name** MemAcc

**Post-Build Variant Support** false

+container

MemAccDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+subContainer +container

**Figure 10.1: MemAcc**

**Description** The MemAcc module shall only coordinate conflicting resource accesses. The

to prevent any performance impact.

85 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAccPublicCddHeaderFile: EcucStringParamDef maxLength = 32 minLength = 1 lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R24-11

MemAccMainFunctionPeriod: EcucFloatParamDef min = 0.0001 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

> MemAccCompareApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

MemAcc64BitSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

MemAccSubAddressAreaConfiguration: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 65536

+destination

MemAccMSynchronizationSubAddressAreaRef: EcucReferenceDef

> MemAccMSynchronizationGroupId: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-84-1"></span>access dependencies shall be configured based on MemAccSynchronization GroupConfiguration. Note: Only relevant resource conflicts shall be coordinated

+reference

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 65535

**Included Containers**

[MemAccSynchronizationGroup](#page-95-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**port** d

**Container Name** MemAccGeneral **Parent Container** [MemAcc](#page-84-1)

**Parameter Name** MemAcc64BitSupport **Parent Container** [MemAccGeneral](#page-85-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

[Configuration](#page-95-1)

**General** d

c

**Container Name Multiplicity Scope / Dependency**

**Description** General configuration parameters of the MemAcc.

**Parameter Name Multiplicity ECUC ID**

[MemAcc64BitSupport](#page-85-1) 1 [\[ECUC\\_MemAcc\\_00024\]](#page-85-2) [MemAccCompareApi](#page-86-1) 1 [\[ECUC\\_MemAcc\\_00006\]](#page-86-2) [MemAccDevErrorDetect](#page-86-0) 1 [\[ECUC\\_MemAcc\\_00005\]](#page-86-3) [MemAccMainFunctionPeriod](#page-87-0) 1 [\[ECUC\\_MemAcc\\_00004\]](#page-87-1) [MemAccPublicCddHeaderFile](#page-87-2) 0..\* [\[ECUC\\_MemAcc\\_00028\]](#page-87-3)

<span id="page-85-2"></span>**[ECUC\_MemAcc\_00024] Definition of EcucBooleanParamDef MemAcc64BitSup-**

<span id="page-85-1"></span>5

86 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Description** If this option is selected, the address type shall be implemented in 64Bit.

**Value Configuration Class Pre-compile time** X All Variants

[MemAccAddressAreaConfiguration](#page-89-0) 1..65535 This container includes the configuration of AddressArea specific

batch).

**[ECUC\_MemAcc\_00002] Definition of EcucParamConfContainerDef MemAcc**

[MemAccGeneral](#page-85-0) 1 General configuration parameters of the MemAcc.

parameters for the MemAcc module.

0..1 This container represents one synchronization group. This

<span id="page-85-0"></span>synchronization affiliation.

container references sub address areas with same

An AddressArea is a logical area of memory. Upper layers only use logical addresses to access the address area. It is the job of MemAcc to map between logical and physical addresses. An AddressArea contains SubAddressAreas and each SubAddress Area is part of a physically continuous memory area (sector

4

<span id="page-86-2"></span>**[ECUC\_MemAcc\_00006] Definition of EcucBooleanParamDef MemAccCompare**

**Pre-compile time** X All Variants

<span id="page-86-1"></span>This function allows to compare data stored in a buffer with data stored in memory.

**Link time** – **Post-build time** –

**Description** This parameter enables/disables the function MemAcc\_Compare().

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

**Link time** –

**Post-build time** –

87 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-86-3"></span>**[ECUC\_MemAcc\_00005] Definition of EcucBooleanParamDef MemAccDevError**

<span id="page-86-0"></span>**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** MemAccCompareApi **Parent Container** [MemAccGeneral](#page-85-0)

**Type** EcucBooleanParamDef

**Parameter Name** MemAccDevErrorDetect **Parent Container** [MemAccGeneral](#page-85-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**Detect** d

**Api** d

<span id="page-87-1"></span>**[ECUC\_MemAcc\_00004] Definition of EcucFloatParamDef MemAccMainFunction**

triggered directly by MemAcc at this fixed call cycle.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-87-3"></span>**[ECUC\_MemAcc\_00028] Definition of EcucStringParamDef MemAccPublicCdd**

**Description** Defines header files for callback functions which shall be included in case of CDDs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

88 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-87-2"></span>Range of characters is 1.. 32.

<span id="page-87-0"></span>Additionally, if a job is ongoing on a Mem, the underlying Mem\_MainFunction will be

MemAcc does not depend on a fixed cycle time; in can be triggered at arbitrary rates.

**Description** This value specifies the fixed call cycle for MemAcc\_MainFunction().

**Period** d

**Parameter Name** MemAccMainFunctionPeriod

**Parent Container** [MemAccGeneral](#page-85-0)

**Type** EcucFloatParamDef **Range** [1E-4 .. INF]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MemAccPublicCddHeaderFile

**Parent Container** [MemAccGeneral](#page-85-0)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

c

**HeaderFile** d

MemAccLogicalStartAddress: EcucIntegerParamDef

max = 18446744073709551615

min = 0

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

MemAccNumberOfEraseRetries: EcucIntegerParamDef

MemAccUseWriteBurst: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1 MemAccNumberOfWriteRetries: EcucIntegerParamDef

> min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+destination

MemSectorBatch: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Mem)

MemAccAddressAreaPriority: EcucIntegerParamDef

MemAccBufferAlignmentValue: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-88-0"></span>**10.2.2 MemAccAddressAreaConfiguration**

+parameter

+parameter

MemAccAddressAreaId: EcucIntegerParamDef

> MemAccNumberOfSectors: EcucIntegerParamDef

MemAccSectorOffset: EcucIntegerParamDef

MemAccUseEraseBurst: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

MemAccSectorBatchRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.2: MemAccAddressAreaConfiguration**

**[ECUC\_MemAcc\_00010] Definition of EcucParamConfContainerDef MemAccAd-**

89 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

min = 1 max = 4294967295 defaultValue = 1 lowerMultiplicity = 1 upperMultiplicity = 1

MemAccJobEndNotificationName: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

MemAcc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+container

MemAccSubAddressAreaConfiguration: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 65536

**dressAreaConfiguration** d

+subContainer

**Container Name** MemAccAddressAreaConfiguration

<span id="page-89-0"></span>MemAcc module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** MemAccAddressAreaId

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [MemAccAddressAreaConfiguration](#page-89-0)

**Description** This container includes the configuration of AddressArea specific parameters for the

**Link time** –

[MemAccAddressAreaId](#page-89-1) 1 [\[ECUC\\_MemAcc\\_00011\]](#page-89-2) [MemAccAddressAreaPriority](#page-90-0) 1 [\[ECUC\\_MemAcc\\_00012\]](#page-90-2) [MemAccBufferAlignmentValue](#page-90-1) 1 [\[ECUC\\_MemAcc\\_00025\]](#page-90-3) [MemAccJobEndNotificationName](#page-91-1) 1 [\[ECUC\\_MemAcc\\_00027\]](#page-91-2)

<span id="page-89-2"></span>**[ECUC\_MemAcc\_00011] Definition of EcucIntegerParamDef MemAccAddress**

**Description** This value specifies a unique identifier which is used to reference to an AddressArea.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

90 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

several AddressAreas with the same logical addresses.

**Pre-compile time** X All Variants

An AddressArea is a logical area of memory. Upper layers only use logical addresses to access the address area. It is the job of MemAcc to map between logical and physical addresses. An AddressArea contains SubAddressAreas and each Sub AddressArea is part of a physically continuous memory area (sector batch).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

1..65536 This container includes the configuration parameters for a physically continuous area of memory.

<span id="page-89-1"></span>This identifier is used as parameter for MemAcc jobs in order to distinguish between

**Parent Container** [MemAcc](#page-84-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Configuration](#page-91-3)

**AreaId** d

c

c

[MemAccSubAddressArea](#page-91-3)

<span id="page-90-2"></span>**[ECUC\_MemAcc\_00012] Definition of EcucIntegerParamDef MemAccAddress**

**Description** This value specifies the priority of an AddressArea compared to other AddressAreas (0 = lowest priority, 65535 = highest priority).

**Link time** –

<span id="page-90-3"></span>**[ECUC\_MemAcc\_00025] Definition of EcucIntegerParamDef MemAccBuffer**

**Description** Buffer alignment value inherited by MemAcc upper layer modules. The value must be a

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

91 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-90-1"></span>multiple of MinReadSize.

<span id="page-90-0"></span>For each AddressArea only one job can be processed at a time. MemAcc processes the jobs priority based. In case a job with a higher priority is requested by an upper layer, the lower priority jobs are suspended until the higher priority job is completed.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**AreaPriority** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Value Configuration Class**

**AlignmentValue** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** MemAccBufferAlignmentValue **Parent Container** [MemAccAddressAreaConfiguration](#page-89-0)

**Type** EcucIntegerParamDef

**Parameter Name** MemAccAddressAreaPriority **Parent Container** [MemAccAddressAreaConfiguration](#page-89-0)

**Type** EcucIntegerParamDef

<span id="page-91-2"></span>**[ECUC\_MemAcc\_00027] Definition of EcucFunctionNameDef MemAccJobEnd**

**Description** Job end notification function which is called after MemAcc job completion. If this

**Link time** –

**Post-build time** –

**[ECUC\_MemAcc\_00013] Definition of EcucParamConfContainerDef MemAccSub**

**Description** This container includes the configuration parameters for a physically continuous area of

**Link time** –

[MemAccLogicalStartAddress](#page-92-1) 1 [\[ECUC\\_MemAcc\\_00015\]](#page-92-2) [MemAccNumberOfEraseRetries](#page-92-0) 1 [\[ECUC\\_MemAcc\\_00021\]](#page-92-3) [MemAccNumberOfSectors](#page-93-1) 1 [\[ECUC\\_MemAcc\\_00014\]](#page-93-2) [MemAccNumberOfWriteRetries](#page-93-0) 1 [\[ECUC\\_MemAcc\\_00020\]](#page-93-3) [MemAccSectorOffset](#page-94-2) 1 [\[ECUC\\_MemAcc\\_00016\]](#page-94-3) [MemAccUseEraseBurst](#page-94-0) 1 [\[ECUC\\_MemAcc\\_00018\]](#page-94-4) [MemAccUseWriteBurst](#page-94-1) 1 [\[ECUC\\_MemAcc\\_00019\]](#page-94-5) [MemAccSectorBatchRef](#page-95-2) 1 [\[ECUC\\_MemAcc\\_00023\]](#page-95-3)

92 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

needs to poll the job results.

<span id="page-91-1"></span>parameter is left empty, no job end notification is triggered and the upper layer module

**NotificationName** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**AddressAreaConfiguration** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Value Configuration Class**

**Scope / Dependency**

c

**Parameter Name** MemAccJobEndNotificationName **Parent Container** [MemAccAddressAreaConfiguration](#page-89-0)

<span id="page-91-0"></span>**10.2.3 MemAccSubAddressAreaConfiguration**

**Container Name** MemAccSubAddressAreaConfiguration **Parent Container** [MemAccAddressAreaConfiguration](#page-89-0)

<span id="page-91-3"></span>memory.

**Parameter Name Multiplicity ECUC ID**

**Type** EcucFunctionNameDef

<span id="page-92-2"></span>**[ECUC\_MemAcc\_00015] Definition of EcucIntegerParamDef MemAccLogical**

<span id="page-92-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This value specifies the logical start address of the SubAddressArea.

**Link time** –

**Description** This value specifies the number of retries of a failed erase job.

<span id="page-92-3"></span>**[ECUC\_MemAcc\_00021] Definition of EcucIntegerParamDef MemAccNumberOf**

<span id="page-92-0"></span>0: No retry, a failed job will be aborted immediately > 0: Retry the number of times before aborting the job.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

93 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

c

c

**StartAddress** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**EraseRetries** d

**Parameter Name** MemAccLogicalStartAddress

**Parameter Name** MemAccNumberOfEraseRetries **Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

<span id="page-93-2"></span>**[ECUC\_MemAcc\_00014] Definition of EcucIntegerParamDef MemAccNumberOf**

<span id="page-93-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This value specifies the number of physical sectors of the SubAddressArea.

**Link time** –

<span id="page-93-3"></span>**[ECUC\_MemAcc\_00020] Definition of EcucIntegerParamDef MemAccNumberOf**

<span id="page-93-0"></span>0: No retry, a failed job will be aborted immediately > 0: Retry the number of times before aborting the job.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

94 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Sectors** d

c

**Parameter Name** MemAccNumberOfSectors

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** true

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** MemAccNumberOfWriteRetries **Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

**Type** EcucIntegerParamDef

**Description** This value specifies the number of retries of a failed write job.

**Value Configuration Class**

**WriteRetries** d

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

<span id="page-94-3"></span>**[ECUC\_MemAcc\_00016] Definition of EcucIntegerParamDef MemAccSectorOff-**

**Description** This value specifies the sector offset of the SubAddressArea in case the SubAddress

**Link time** –

**Description** This parameter enables erase bursting for the related sub address area.

**Link time** –

**Description** This parameter enables write bursting for the related sub address area.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-94-1"></span>5

95 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-94-5"></span>**[ECUC\_MemAcc\_00019] Definition of EcucBooleanParamDef MemAccUseWrite**

<span id="page-94-4"></span>**[ECUC\_MemAcc\_00018] Definition of EcucBooleanParamDef MemAccUseErase**

<span id="page-94-2"></span>Area should not start with the first sector of the referenced MemSectorBatch.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-94-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**set** d

c

c

**Burst** d

**Burst** d

**Parameter Name** MemAccSectorOffset

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** MemAccUseEraseBurst

**Type** EcucBooleanParamDef

**Parameter Name** MemAccUseWriteBurst

**Type** EcucBooleanParamDef

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

**Value Configuration Class**

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

4

<span id="page-95-3"></span>**[ECUC\_MemAcc\_00023] Definition of EcucReferenceDef MemAccSectorBatch**

**Post-build time** X VARIANT-POST-BUILD

<span id="page-95-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-95-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SynchronizationGroupConfiguration** d

**Parent Container** [MemAcc](#page-84-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

**Parameter Name** MemAccSectorBatchRef

**Type** Reference to MemSectorBatch

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-91-3)

<span id="page-95-0"></span>**10.2.4 MemAccSynchronizationGroupConfiguration**

**Container Name** MemAccSynchronizationGroupConfiguration

**Description** Reference to MemSectorBatch mapped to the SubAddressArea.

**Link time** –

<span id="page-95-4"></span>**[ECUC\_MemAcc\_00029] Definition of EcucParamConfContainerDef MemAcc**

**Description** This container represents one synchronization group. This container references sub address areas with same synchronization affiliation.

**Link time** –

[MemAccMSynchronizationGroupId](#page-96-1) 1 [\[ECUC\\_MemAcc\\_00030\]](#page-96-2) [MemAccMSynchronizationSubAddressAreaRef](#page-96-3) 1..65535 [\[ECUC\\_MemAcc\\_00031\]](#page-96-4)

96 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Parameter Name Multiplicity ECUC ID**

c

c

**Ref** d

<span id="page-96-2"></span>**[ECUC\_MemAcc\_00030] Definition of EcucIntegerParamDef MemAccMSynchro-**

**Description** This value specifies an unique identifier which is used to reference to a synchronization group. The value is used within MemAcc internally.

**Link time** –

**Description** References to all SubAddressAreas relevant for this synchronization group.

**Link time** –

**Link time** –

For details, refer to the section 10.3 "Published Information" in [\[2,](#page-10-4) SWS BSW General].

97 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-96-4"></span>**[ECUC\_MemAcc\_00031] Definition of EcucReferenceDef MemAccMSynchroniza-**

<span id="page-96-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-96-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**nizationGroupId** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**tionSubAddressAreaRef** d

**Multiplicity** 1..65535

**Scope / Dependency** scope: local

<span id="page-96-0"></span>**10.3 Published Information**

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** MemAccMSynchronizationGroupId

**Type** EcucIntegerParamDef

**Parent Container** [MemAccSynchronizationGroupConfiguration](#page-95-1)

**Parameter Name** MemAccMSynchronizationSubAddressAreaRef **Parent Container** [MemAccSynchronizationGroupConfiguration](#page-95-1)

**Type** Reference to [MemAccSubAddressAreaConfiguration](#page-91-3)

<span id="page-97-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-97-2"></span>**A.1.1 Added Specification Items in R24-11**

Ref

<span id="page-97-3"></span>**A.1.2 Changed Specification Items in R24-11**

Configuration

**Number Heading**

**Number Heading**

[\[ECUC\\_MemAcc\\_-](#page-95-4)

[\[ECUC\\_MemAcc\\_-](#page-96-2)

[\[ECUC\\_MemAcc\\_-](#page-96-4)

[\[SWS\\_MemAcc\\_-](#page-47-5)

[\[SWS\\_MemAcc\\_-](#page-48-7)

[\[ECUC\\_MemAcc\\_-](#page-84-2)

[\[ECUC\\_MemAcc\\_-](#page-87-1)

[\[ECUC\\_MemAcc\\_-](#page-93-3)

[\[ECUC\\_MemAcc\\_-](#page-92-3)

[\[SWS\\_MemAcc\\_-](#page-18-2)

[\[SWS\\_MemAcc\\_-](#page-48-5)

[\[SWS\\_MemAcc\\_-](#page-68-1)

[\[SWS\\_MemAcc\\_-](#page-73-3)

[\[SWS\\_MemAcc\\_-](#page-23-4)

[00029\]](#page-95-4)

[00030\]](#page-96-2)

[00031\]](#page-96-4)

[91021\]](#page-47-5)

[91022\]](#page-48-7)

[00001\]](#page-84-2)

[00004\]](#page-87-1)

[00020\]](#page-93-3)

[00021\]](#page-92-3)

[00007\]](#page-18-2)

[00025\]](#page-48-5)

[00064\]](#page-68-1)

[00084\]](#page-73-3)

[00085\]](#page-23-4)

<span id="page-97-1"></span>**A.1 Traceable item history of this document according to**

Definition of EcucParamConfContainerDef MemAccSynchronizationGroup

Definition of EcucReferenceDef MemAccMSynchronizationSubAddressArea

Definition of EcucIntegerParamDef MemAccMSynchronizationGroupId

Definition of datatype MemAcc\_ApplicationLockNotificationType

Definition of Std\_ReturnType-extension for module MemAcc

Definition of EcucFloatParamDef MemAccMainFunctionPeriod

5

98 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Definition of EcucIntegerParamDef MemAccNumberOfWriteRetries

Definition of EcucIntegerParamDef MemAccNumberOfEraseRetries

**Table A.1: Added Specification Items in R24-11**

Definition of EcucModuleDef MemAcc

4

Definition of datatype MemAcc\_ConfigType

Definition of datatype MemAcc\_HwIdType

Definition of API function MemAcc\_Read

Definition of API function MemAcc\_Write

Definition of API function MemAcc\_Erase

Definition of API function MemAcc\_Compare

Definition of API function MemAcc\_BlankCheck

Definition of API function MemAcc\_RequestLock

Definition of API function MemAcc\_ReleaseLock

Definition of datatype MemAcc\_JobResultType

Definition of datatype MemAcc\_MemReadFuncType

Definition of datatype MemAcc\_MemWriteFuncType 5

99 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Definition of API function MemAcc\_DeactivateMem

Definition of mandatory interfaces required by module MemAcc

Definition of API function MemAcc\_HwSpecificService

Definition of configurable interface <AddressAreaJobEndNotification>

Definition of datatype MemAcc\_MemoryInfoType

Definition of datatype MemAcc\_MemBinaryHeaderType

Definition of scheduled function MemAcc\_MainFunction

**Number Heading**

[\[SWS\\_MemAcc\\_-](#page-49-4)

[\[SWS\\_MemAcc\\_-](#page-56-2)

[\[SWS\\_MemAcc\\_-](#page-58-3)

[\[SWS\\_MemAcc\\_-](#page-30-3)

[\[SWS\\_MemAcc\\_-](#page-35-1)

[\[SWS\\_MemAcc\\_-](#page-33-3)

[\[SWS\\_MemAcc\\_-](#page-36-1)

[\[SWS\\_MemAcc\\_-](#page-72-5)

[\[SWS\\_MemAcc\\_-](#page-61-3)

[\[SWS\\_MemAcc\\_-](#page-63-3)

[\[SWS\\_MemAcc\\_-](#page-64-4)

[\[SWS\\_MemAcc\\_-](#page-66-3)

[\[SWS\\_MemAcc\\_-](#page-67-4)

[\[SWS\\_MemAcc\\_-](#page-69-2)

[\[SWS\\_MemAcc\\_-](#page-75-3)

[\[SWS\\_MemAcc\\_-](#page-70-4)

[\[SWS\\_MemAcc\\_-](#page-58-4)

[\[SWS\\_MemAcc\\_-](#page-57-3)

[\[SWS\\_MemAcc\\_-](#page-73-2)

[\[SWS\\_MemAcc\\_-](#page-31-1)

[\[SWS\\_MemAcc\\_-](#page-43-2)

[\[SWS\\_MemAcc\\_-](#page-44-1)

[00111\]](#page-49-4)

[00121\]](#page-56-2)

[00122\]](#page-58-3)

[10002\]](#page-30-3)

[10010\]](#page-35-1)

[10012\]](#page-33-3)

[10014\]](#page-36-1)

[10017\]](#page-72-5)

[10023\]](#page-61-3)

[10024\]](#page-63-3)

[10025\]](#page-64-4)

[10026\]](#page-66-3)

[10027\]](#page-67-4)

[10028\]](#page-69-2)

[10029\]](#page-75-3)

[10030\]](#page-70-4)

[10031\]](#page-58-4)

[10034\]](#page-57-3)

[10036\]](#page-73-2)

[10039\]](#page-31-1)

[91003\]](#page-43-2)

[91004\]](#page-44-1)

4

Definition of datatype MemAcc\_MemEraseFuncType

Definition of datatype MemAcc\_MemBlankCheckFuncType

Definition of datatype MemAcc\_MemSuspendFuncType

Definition of datatype MemAcc\_MemResumeFuncType

**Table A.2: Changed Specification Items in R24-11**

00007] Definition of EcucBooleanParamDef MemAccUseMemFuncPtrTable

00026] Definition of EcucEnumerationParamDef MemAccMemInvocation

10032] Definition of configurable interface <ApplicationLockNotification>

[\[SWS\\_MemAcc\\_00125\]](#page-26-2) [\[SWS\\_MemAcc\\_00126\]](#page-26-3) [\[SWS\\_MemAcc\\_00127\]](#page-26-4)

**Table A.3: Deleted Specification Items in R24-11**

<span id="page-99-1"></span>**A.2 Traceable item history of this document according to**

[\[SWS\\_MemAcc\\_00003\]](#page-26-0) [\[SWS\\_MemAcc\\_00004\]](#page-26-1) [\[SWS\\_MemAcc\\_00021\]](#page-21-0) [\[SWS\\_-](#page-54-1) [MemAcc\\_00037\]](#page-54-1) [\[SWS\\_MemAcc\\_00042\]](#page-56-1) [\[SWS\\_MemAcc\\_00046\]](#page-62-2) [\[SWS\\_MemAcc\\_-](#page-67-2) [00060\]](#page-67-2) [\[SWS\\_MemAcc\\_00064\]](#page-68-1) [\[SWS\\_MemAcc\\_00101\]](#page-22-3) [\[SWS\\_MemAcc\\_00105\]](#page-21-1)

100 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

00017] Definition of EcucStringParamDef MemAccMemNamePrefix

Definition of datatype MemAcc\_MemHwSpecificServiceFuncType

**Number Heading**

**Number Heading**

<span id="page-99-0"></span>**A.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-99-2"></span>**A.2.1 Added Specification Items in R23-11**

<span id="page-99-3"></span>**A.2.2 Changed Specification Items in R23-11**

[\[SWS\\_MemAcc\\_-](#page-45-2)

[\[SWS\\_MemAcc\\_-](#page-45-3)

[\[SWS\\_MemAcc\\_-](#page-42-2)

[\[SWS\\_MemAcc\\_-](#page-42-3)

[\[SWS\\_MemAcc\\_-](#page-46-1)

[ECUC\_MemAcc\_-

[ECUC\_MemAcc\_-

[ECUC\_MemAcc\_-

[SWS\_MemAcc\_-

[91005\]](#page-45-2)

[91007\]](#page-45-3)

[91008\]](#page-42-2)

[91009\]](#page-42-3)

[91010\]](#page-46-1)

[\[SWS\\_MemAcc\\_00106\]](#page-21-2) [\[SWS\\_MemAcc\\_00107\]](#page-21-3) [\[SWS\\_MemAcc\\_00108\]](#page-21-4) [\[SWS\\_-](#page-21-5) [MemAcc\\_00109\]](#page-21-5) [\[SWS\\_MemAcc\\_00112\]](#page-21-6) [\[SWS\\_MemAcc\\_00114\]](#page-67-5) [\[SWS\\_MemAcc\\_-](#page-54-3) [00120\]](#page-54-3) [\[SWS\\_MemAcc\\_10012\]](#page-33-3) [\[SWS\\_MemAcc\\_10013\]](#page-34-1) [\[SWS\\_MemAcc\\_10022\]](#page-55-4) [\[SWS\\_MemAcc\\_10023\]](#page-61-3) [\[SWS\\_MemAcc\\_10024\]](#page-63-3) [\[SWS\\_MemAcc\\_10026\]](#page-66-3) [\[SWS\\_-](#page-67-4) [MemAcc\\_10027\]](#page-67-4) [\[SWS\\_MemAcc\\_10028\]](#page-69-2) [\[SWS\\_MemAcc\\_10037\]](#page-29-4) [\[SWS\\_MemAcc\\_-](#page-31-1)

101 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[10039\]](#page-31-1) [\[SWS\\_MemAcc\\_91016\]](#page-39-2)

none

<span id="page-100-0"></span>**A.2.3 Deleted Specification Items in R23-11**

<span id="page-101-0"></span>**B Not applicable requirements**

102 of 102 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

No content.