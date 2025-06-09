**Document Title** Specification of Memory Access

**Document Change History**

1 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

• Fixed inconsistencies

• Corrected Service IDs

• Editorial changes

• Initial release

• Renamed MemAcc\_MemApiType in MemAcc\_MemBinaryHeaderType

• Updated Configurable Interface chapter

• Additional DET checks added

• Minor corrections and bugfixes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1017

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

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

[7.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Key Aspects](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3 Functional Elements](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.1 Memory Address Translation](#page-16-4) . . . . . . . . . . . . . . . . . . . 17 [7.3.1.1 Memory Mapping Constraints](#page-17-0) . . . . . . . . . . . . . . 18 [7.3.2 Memory Access Coordination](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [7.3.3 Job Management](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.4 Job Processing](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.4.1 Job Status](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.4.2 Job Result](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.5 Hardware Specific Services](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.3.6 Performance Optimization](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [7.3.7 Generic Locking Mechanism](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [7.3.8 Dynamic Memory Driver Handling](#page-21-1) . . . . . . . . . . . . . . . . 22 [7.3.8.1 Dynamic Memory Driver Activation](#page-22-0) . . . . . . . . . . . 23 [7.3.8.2 Service Invocation](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23

[7.4 Module Handling](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.1 Initialization](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.2 Scheduling](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 General Design Rules](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.1 Retry Mechanism](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.2 Address Alignment](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.3 64-Bit Support](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6 Error Classification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

3 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[1.1 Supported Use-Cases](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Physical Segmentation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input Documents & Related Standards and Norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related Specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.1 General Limitations](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.2 Memory Mapped Access](#page-11-3) . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to Car Domains](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.6.1 Development Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.2 Runtime Errors](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.3 Transient Faults](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.4 Production Errors](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.5 Extended Production Errors](#page-25-5) . . . . . . . . . . . . . . . . . . . . 26

[8 API Specification](#page-26-0) 27

4 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[8.1 Imported Types](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2 Type Definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.1 MemAcc\\_AddressAreaIdType](#page-26-3) . . . . . . . . . . . . . . . . . . 27 [8.2.2 MemAcc\\_AddressType](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.3 MemAcc\\_ConfigType](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.4 MemAcc\\_DataType](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.5 MemAcc\\_JobResultType](#page-27-2) . . . . . . . . . . . . . . . . . . . . . 28 [8.2.6 MemAcc\\_JobStatusType](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.2.7 MemAcc\\_JobType](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.8 MemAcc\\_LengthType](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.9 MemAcc\\_MemoryInfoType](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [8.2.10 MemAcc\\_JobInfoType](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.11 MemAcc\\_HwIdType](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.12 MemAcc\\_MemBinaryHeaderType](#page-31-1) . . . . . . . . . . . . . . . . 32 [8.2.13 MemAcc\\_MemAddressType](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [8.2.14 MemAcc\\_MemConfigType](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [8.2.15 MemAcc\\_MemDataType](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.2.16 MemAcc\\_MemInstanceIdType](#page-33-2) . . . . . . . . . . . . . . . . . . 34 [8.2.17 MemAcc\\_MemJobResultType](#page-34-0) . . . . . . . . . . . . . . . . . . 35 [8.2.18 MemAcc\\_MemLengthType](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [8.2.19 MemAcc\\_MemHwServiceIdType](#page-34-2) . . . . . . . . . . . . . . . . . 35 [8.2.20 MemAcc\\_MemInitFuncType](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [8.2.21 MemAcc\\_MemDeInitFuncType](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [8.2.22 MemAcc\\_MemGetJobResultFuncType](#page-36-0) . . . . . . . . . . . . . 37 [8.2.23 MemAcc\\_MemSuspendFuncType](#page-36-1) . . . . . . . . . . . . . . . . 37 [8.2.24 MemAcc\\_MemResumeFuncType](#page-37-0) . . . . . . . . . . . . . . . . 38 [8.2.25 MemAcc\\_MemPropagateErrorFuncType](#page-37-1) . . . . . . . . . . . . 38 [8.2.26 MemAcc\\_MemReadFuncType](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [8.2.27 MemAcc\\_MemWriteFuncType](#page-38-1) . . . . . . . . . . . . . . . . . . 39 [8.2.28 MemAcc\\_MemEraseFuncType](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [8.2.29 MemAcc\\_MemBlankCheckFuncType](#page-40-0) . . . . . . . . . . . . . . 41 [8.2.30 MemAcc\\_MemHwSpecificServiceFuncType](#page-40-1) . . . . . . . . . . . 41 [8.2.31 MemAcc\\_MemMainFuncType](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [8.3 Function Definitions](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1 Synchronous Functions](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1.1 MemAcc\\_Init](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1.2 MemAcc\\_DeInit](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.1.3 MemAcc\\_GetVersionInfo](#page-43-0) . . . . . . . . . . . . . . . . . 44 [8.3.1.4 MemAcc\\_GetJobResult](#page-43-1) . . . . . . . . . . . . . . . . . 44

[8.3.1.5 MemAcc\\_GetJobStatus](#page-44-0) . . . . . . . . . . . . . . . . . 45 [8.3.1.6 MemAcc\\_GetMemoryInfo](#page-45-0) . . . . . . . . . . . . . . . . 46 [8.3.1.7 MemAcc\\_GetProcessedLength](#page-46-0) . . . . . . . . . . . . . 47 [8.3.1.8 MemAcc\\_GetJobInfo](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [8.3.1.9 MemAcc\\_ActivateMem](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [8.3.1.10 MemAcc\\_DeactivateMem](#page-49-0) . . . . . . . . . . . . . . . . 50 [8.3.2 Asynchronous Functions](#page-50-0) . . . . . . . . . . . . . . . . . . . . . 51 [8.3.2.1 MemAcc\\_Cancel](#page-50-1) . . . . . . . . . . . . . . . . . . . . . 51 [8.3.2.2 MemAcc\\_Read](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.2.3 MemAcc\\_Write](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.2.4 MemAcc\\_Erase](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.2.5 MemAcc\\_Compare](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [8.3.2.6 MemAcc\\_BlankCheck](#page-56-0) . . . . . . . . . . . . . . . . . . 57 [8.3.2.7 MemAcc\\_HwSpecificService](#page-57-0) . . . . . . . . . . . . . . 58 [8.3.2.8 MemAcc\\_RequestLock](#page-58-0) . . . . . . . . . . . . . . . . . . 59 [8.3.2.9 MemAcc\\_ReleaseLock](#page-60-0) . . . . . . . . . . . . . . . . . . 61

[8.4 Callback Notifications](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.5 Scheduled Functions](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.5.1 MemAcc\\_MainFunction](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . 62 [8.6 Expected Interfaces](#page-61-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.6.1 Mandatory Interfaces](#page-61-4) . . . . . . . . . . . . . . . . . . . . . . . 62 [8.6.2 Optional Interfaces](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.6.3 Configurable Interfaces](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . 64 [8.6.3.1 <AddressAreaJobEndNotification>](#page-63-2) . . . . . . . . . . . 64 [8.6.3.2 <ApplicationLockNotification>](#page-64-0) . . . . . . . . . . . . . . 65

[8.7 Service Interfaces](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[9.1 Job Handling with Result Polling](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . 66 [9.2 Job Handling with Job End Notification](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [9.3 Mem Driver Initialization by MemAcc](#page-66-1) . . . . . . . . . . . . . . . . . . . . 67 [9.4 Mem Driver Initialization by EcuM](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [9.5 Mem Driver Scheduling by MemAcc](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69 [9.6 Mem Driver Scheduling by SchM](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [9.7 Generic Lock Sequence](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[9 Sequence Diagrams](#page-65-0) 66

[10 Configuration Specification](#page-71-0) 72

[A Change history of AUTOSAR traceable items](#page-83-0) 84

5 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[lease R23-11](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-83-1)

[10.1 How to Read this Chapter](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2 Containers and Configuration Parameters](#page-71-2) . . . . . . . . . . . . . . . . . 72 [10.2.1 MemAcc](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.2.2 MemAccAddressAreaConfiguration](#page-76-0) . . . . . . . . . . . . . . . 77 [10.2.3 MemAccSubAddressAreaConfiguration](#page-78-0) . . . . . . . . . . . . . 79 [10.3 Published Information](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83

[A.1.1 Added Specification Items in R23-11](#page-83-2) . . . . . . . . . . . . . . . 84 [A.1.2 Changed Specification Items in R23-11](#page-83-3) . . . . . . . . . . . . . 84 [A.1.3 Deleted Specification Items in R23-11](#page-84-0) . . . . . . . . . . . . . . 85

[lease R22-11](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [A.2.1 Added Specification Items in R22-11](#page-85-1) . . . . . . . . . . . . . . . 86 [A.2.2 Changed Specification Items in R22-11](#page-85-2) . . . . . . . . . . . . . 86 [A.2.3 Deleted Specification Items in R22-11](#page-85-3) . . . . . . . . . . . . . . 86

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-85-0)

[B Not applicable requirements](#page-86-0) 87

6 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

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

7 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MEMIF BNDM OTA Client

<span id="page-7-0"></span>**1.1 Supported Use-Cases**

• OTA software update

Combinations of these use cases are also supported.

Ea

The combination of MemAcc module and Mem driver supports the following use cases:

• Block based non-volatile memory access for data storage using NvM and Fee or

• General address-based memory access, e.g. for BndM or flash bootloader usage

Since MemAcc module and Mem driver also cover the Fls and Eep use cases

8 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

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

9 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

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

Sector Burst

Some memory device technologies must be accessed considering a physical segmentation. Hence a byte-wise access is not possible for all memory device technologies. This term defines

the minimum size that needs to be written in one access.

<span id="page-9-1"></span>Sector Bank Device

Sector Batch

**Terms Description**

<span id="page-9-0"></span>**2.1 Physical Segmentation**

terms:

Byte/Word

Page

Write Page Smallest writeable unit of a memory device (in bytes)

Figure [2.1](#page-9-1) gives an overview of the physical segmentation and the according technical

**Figure 2.1: Overview of Physical Segmentation**

10 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Page Burst

<span id="page-10-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-10-7"></span>[5] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-10-2"></span>**3.2 Related Specification**

quired specification for MemAcc.

General], which is also valid for MemAcc.

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

<span id="page-10-5"></span>[3] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

<span id="page-10-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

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

12 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

bad block management are out of scope of this specification.

also affects hardware-based flash EEPROM emulations.

<span id="page-12-0"></span>**5 Dependencies to Other Modules**

The MemAcc module includes header files of DET and MemMap.

Complex Device Drivers (CDD).

The MemAcc module has interfaces towards the Flash EEPROM Emulation (Fee), the EEPROM Abstraction (Ea), Bulk Nv Data Manager (BndM), Memory Drivers (Mem), the Default Error Tracer (DET) and, in case of a OTA software update client, also to

13 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-9"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-13-2"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-13-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-6"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-13-3"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

plausibility checks

parameters for validity

The following tables reference the requirements specified in [\[3\]](#page-10-5), [\[4\]](#page-10-6) and [\[5\]](#page-10-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_MemAcc\\_10016\]](#page-43-2)

[\[SWS\\_MemAcc\\_00002\]](#page-23-3)

[\[SWS\\_MemAcc\\_00002\]](#page-23-3)

[\[SWS\\_MemAcc\\_10038\]](#page-25-6)

[\[SWS\\_MemAcc\\_00100\]](#page-23-4)

[\[SWS\\_MemAcc\\_00002\]](#page-23-3) [\[SWS\\_MemAcc\\_00027\]](#page-43-3) [\[SWS\\_MemAcc\\_00031\]](#page-50-2) [\[SWS\\_MemAcc\\_00034\]](#page-44-1) [\[SWS\\_MemAcc\\_00036\]](#page-45-1) [\[SWS\\_MemAcc\\_00037\]](#page-46-1) [\[SWS\\_MemAcc\\_00039\]](#page-46-2) [\[SWS\\_MemAcc\\_00041\]](#page-47-1) [\[SWS\\_MemAcc\\_00042\]](#page-47-2) [\[SWS\\_MemAcc\\_00044\]](#page-51-1) [\[SWS\\_MemAcc\\_00045\]](#page-51-2) [\[SWS\\_MemAcc\\_00046\]](#page-52-1) [\[SWS\\_MemAcc\\_00047\]](#page-52-2) [\[SWS\\_MemAcc\\_00049\]](#page-53-1) [\[SWS\\_MemAcc\\_00050\]](#page-53-2) [\[SWS\\_MemAcc\\_00051\]](#page-53-3) [\[SWS\\_MemAcc\\_00052\]](#page-53-4) [\[SWS\\_MemAcc\\_00054\]](#page-54-1) [\[SWS\\_MemAcc\\_00055\]](#page-54-2) [\[SWS\\_MemAcc\\_00056\]](#page-54-3) [\[SWS\\_MemAcc\\_00058\]](#page-55-0) [\[SWS\\_MemAcc\\_00059\]](#page-55-1) [\[SWS\\_MemAcc\\_00060\]](#page-55-2) [\[SWS\\_MemAcc\\_00061\]](#page-55-3) [\[SWS\\_MemAcc\\_00063\]](#page-56-1) [\[SWS\\_MemAcc\\_00064\]](#page-57-1) [\[SWS\\_MemAcc\\_00065\]](#page-57-2) [\[SWS\\_MemAcc\\_00067\]](#page-58-1) [\[SWS\\_MemAcc\\_00068\]](#page-58-2) [\[SWS\\_MemAcc\\_00070\]](#page-58-3) [\[SWS\\_MemAcc\\_00071\]](#page-59-0) [\[SWS\\_MemAcc\\_00072\]](#page-59-1) [\[SWS\\_MemAcc\\_00073\]](#page-59-2) [\[SWS\\_MemAcc\\_00077\]](#page-60-1) [\[SWS\\_MemAcc\\_00093\]](#page-60-2) [\[SWS\\_MemAcc\\_00124\]](#page-45-2)

[\[SWS\\_MemAcc\\_00030\]](#page-50-3) [\[SWS\\_MemAcc\\_00033\]](#page-44-2) [\[SWS\\_MemAcc\\_00035\]](#page-45-3) [\[SWS\\_MemAcc\\_00038\]](#page-46-3) [\[SWS\\_MemAcc\\_00040\]](#page-47-3) [\[SWS\\_MemAcc\\_00043\]](#page-51-3) [\[SWS\\_MemAcc\\_00048\]](#page-52-3) [\[SWS\\_MemAcc\\_00053\]](#page-54-4) [\[SWS\\_MemAcc\\_00057\]](#page-55-4) [\[SWS\\_MemAcc\\_00062\]](#page-56-2) [\[SWS\\_MemAcc\\_00066\]](#page-58-4) [\[SWS\\_MemAcc\\_00076\]](#page-60-3) [\[SWS\\_MemAcc\\_00088\]](#page-48-1) [\[SWS\\_MemAcc\\_00090\]](#page-49-1) [\[SWS\\_MemAcc\\_00099\]](#page-59-3) [\[SWS\\_MemAcc\\_00117\]](#page-44-3)

[\[SWS\\_MemAcc\\_10002\]](#page-27-3) [\[SWS\\_MemAcc\\_91012\]](#page-33-3)

[\[SWS\\_MemAcc\\_10035\]](#page-63-3) [\[SWS\\_MemAcc\\_10036\]](#page-62-0)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

version and identification information

pre-processor check of the versions of all imported include files

Modules shall provide configuration rules and constraints to enable

Modules shall check passed API

<span id="page-13-7"></span><span id="page-13-5"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_MemAcc\\_10038\]](#page-25-6) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_MemAcc\\_10038\]](#page-25-6)

configuration and conditions for

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

The FEE and EA modules shall allow the configuration of a required number of write cycles for each

5

14 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

detecting an error

<span id="page-13-10"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-13-8"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

logical block

<span id="page-13-11"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-13-4"></span>**[SRS\_MemHwAb\_-**

**14002]**

[\[SWS\\_MemAcc\\_00029\]](#page-50-4) [\[SWS\\_MemAcc\\_00123\]](#page-49-2)

[\[SWS\\_MemAcc\\_00014\]](#page-18-2) [\[SWS\\_MemAcc\\_00017\]](#page-19-3)

[\[SWS\\_MemAcc\\_00025\]](#page-42-1) [\[SWS\\_MemAcc\\_10015\]](#page-41-4)

[\[SWS\\_MemAcc\\_00028\]](#page-50-5) [\[SWS\\_MemAcc\\_00076\]](#page-60-3) [\[SWS\\_MemAcc\\_00115\]](#page-59-4) [\[SWS\\_MemAcc\\_10018\]](#page-50-6) [\[SWS\\_MemAcc\\_10023\]](#page-51-4) [\[SWS\\_MemAcc\\_10024\]](#page-52-4) [\[SWS\\_MemAcc\\_10025\]](#page-53-5) [\[SWS\\_MemAcc\\_10026\]](#page-54-5) [\[SWS\\_MemAcc\\_10027\]](#page-56-3) [\[SWS\\_MemAcc\\_10028\]](#page-57-3)

[\[SWS\\_MemAcc\\_10018\]](#page-50-6) [\[SWS\\_MemAcc\\_10023\]](#page-51-4) [\[SWS\\_MemAcc\\_10024\]](#page-52-4) [\[SWS\\_MemAcc\\_10025\]](#page-53-5) [\[SWS\\_MemAcc\\_10026\]](#page-54-5) [\[SWS\\_MemAcc\\_10027\]](#page-56-3) [\[SWS\\_MemAcc\\_10028\]](#page-57-3) [\[SWS\\_MemAcc\\_10030\]](#page-58-5)

[\[SWS\\_MemAcc\\_00020\]](#page-19-5) [\[SWS\\_MemAcc\\_00021\]](#page-20-2) [\[SWS\\_MemAcc\\_00092\]](#page-43-4) [\[SWS\\_MemAcc\\_00104\]](#page-19-6) [\[SWS\\_MemAcc\\_00105\]](#page-20-3) [\[SWS\\_MemAcc\\_00106\]](#page-20-4) [\[SWS\\_MemAcc\\_00107\]](#page-20-5) [\[SWS\\_MemAcc\\_00108\]](#page-20-6) [\[SWS\\_MemAcc\\_00109\]](#page-20-7) [\[SWS\\_MemAcc\\_00112\]](#page-20-8) [\[SWS\\_MemAcc\\_00113\]](#page-19-7) [\[SWS\\_MemAcc\\_00114\]](#page-56-4) [\[SWS\\_MemAcc\\_00118\]](#page-44-4) [\[SWS\\_MemAcc\\_00119\]](#page-44-5) [\[SWS\\_MemAcc\\_00120\]](#page-46-4) [\[SWS\\_MemAcc\\_10009\]](#page-28-2) [\[SWS\\_MemAcc\\_10011\]](#page-28-3) [\[SWS\\_MemAcc\\_10013\]](#page-30-1) [\[SWS\\_MemAcc\\_10019\]](#page-43-5) [\[SWS\\_MemAcc\\_10021\]](#page-46-5) [\[SWS\\_MemAcc\\_10022\]](#page-47-4) [\[SWS\\_MemAcc\\_10037\]](#page-26-5) [\[SWS\\_MemAcc\\_10039\]](#page-27-4) [\[SWS\\_MemAcc\\_10040\]](#page-44-6)

[\[SWS\\_MemAcc\\_00015\]](#page-19-8) [\[SWS\\_MemAcc\\_10029\]](#page-63-4)

[\[SWS\\_MemAcc\\_00098\]](#page-23-5) [\[SWS\\_MemAcc\\_10010\]](#page-31-2)

[\[SWS\\_MemAcc\\_00006\]](#page-18-3) [\[SWS\\_MemAcc\\_00007\]](#page-18-4) [\[SWS\\_MemAcc\\_00008\]](#page-18-5) [\[SWS\\_MemAcc\\_00028\]](#page-50-5)

[\[SWS\\_MemAcc\\_00085\]](#page-22-5) [\[SWS\\_MemAcc\\_00089\]](#page-48-2) [\[SWS\\_MemAcc\\_00121\]](#page-48-3) [\[SWS\\_MemAcc\\_00122\]](#page-49-3) [\[SWS\\_MemAcc\\_10014\]](#page-31-3) [\[SWS\\_MemAcc\\_10033\]](#page-48-4) [\[SWS\\_MemAcc\\_10034\]](#page-49-4) [\[SWS\\_MemAcc\\_91000\]](#page-35-2) [\[SWS\\_MemAcc\\_91001\]](#page-41-5) [\[SWS\\_MemAcc\\_91002\]](#page-36-2) [\[SWS\\_MemAcc\\_91003\]](#page-38-2) [\[SWS\\_MemAcc\\_91004\]](#page-38-3) [\[SWS\\_MemAcc\\_91005\]](#page-39-1) [\[SWS\\_MemAcc\\_91006\]](#page-37-2) [\[SWS\\_MemAcc\\_91007\]](#page-40-2) [\[SWS\\_MemAcc\\_91008\]](#page-36-3) [\[SWS\\_MemAcc\\_91009\]](#page-37-3) [\[SWS\\_MemAcc\\_91010\]](#page-40-3)

[\[SWS\\_MemAcc\\_00024\]](#page-19-4)

[\[SWS\\_MemAcc\\_10015\]](#page-41-4)

[\[SWS\\_MemAcc\\_10041\]](#page-42-2)

[\[SWS\\_MemAcc\\_10030\]](#page-58-5)

[\[SWS\\_MemAcc\\_91016\]](#page-34-3)

[\[SWS\\_MemAcc\\_91011\]](#page-33-4)

[\[SWS\\_MemAcc\\_91018\]](#page-35-3)

5

15 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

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

[\[SWS\\_MemAcc\\_00081\]](#page-24-1) [\[SWS\\_MemAcc\\_00082\]](#page-24-2) [\[SWS\\_MemAcc\\_10001\]](#page-26-6) [\[SWS\\_MemAcc\\_10007\]](#page-29-2) [\[SWS\\_MemAcc\\_91013\]](#page-32-1) [\[SWS\\_MemAcc\\_91014\]](#page-34-4)

[\[SWS\\_MemAcc\\_00025\]](#page-42-1) [\[SWS\\_MemAcc\\_00084\]](#page-61-5) [\[SWS\\_MemAcc\\_00111\]](#page-42-3) [\[SWS\\_MemAcc\\_00121\]](#page-48-3) [\[SWS\\_MemAcc\\_00122\]](#page-49-3) [\[SWS\\_MemAcc\\_10017\]](#page-61-6) [\[SWS\\_MemAcc\\_10033\]](#page-48-4) [\[SWS\\_MemAcc\\_10034\]](#page-49-4)

[\[SWS\\_MemAcc\\_00003\]](#page-23-6) [\[SWS\\_MemAcc\\_00004\]](#page-24-3) [\[SWS\\_MemAcc\\_00087\]](#page-21-2) [\[SWS\\_MemAcc\\_00101\]](#page-21-3) [\[SWS\\_MemAcc\\_00102\]](#page-21-4) [\[SWS\\_MemAcc\\_00125\]](#page-24-4) [\[SWS\\_MemAcc\\_00126\]](#page-24-5) [\[SWS\\_MemAcc\\_00127\]](#page-24-6)

[\[SWS\\_MemAcc\\_10012\]](#page-29-3) [\[SWS\\_MemAcc\\_10020\]](#page-45-4)

[\[SWS\\_MemAcc\\_00116\]](#page-59-5) [\[SWS\\_MemAcc\\_10030\]](#page-58-5) [\[SWS\\_MemAcc\\_10031\]](#page-60-4) [\[SWS\\_MemAcc\\_10032\]](#page-64-2)

[\[SWS\\_MemAcc\\_00083\]](#page-23-7) [\[SWS\\_MemAcc\\_10008\]](#page-34-5)

[\[SWS\\_MemAcc\\_00012\]](#page-17-1) [\[SWS\\_MemAcc\\_00018\]](#page-18-6) [\[SWS\\_MemAcc\\_00078\]](#page-17-2) [\[SWS\\_MemAcc\\_00079\]](#page-17-3) [\[SWS\\_MemAcc\\_00080\]](#page-17-4) [\[SWS\\_MemAcc\\_10000\]](#page-26-7)

[\[SWS\\_MemAcc\\_00089\]](#page-48-2)

[\[SWS\\_MemAcc\\_10028\]](#page-57-3)

Mem driver shall not buffer data [\[SWS\\_MemAcc\\_10004\]](#page-27-5) [\[SWS\\_MemAcc\\_91020\]](#page-33-5)

4

**Table 6.1: RequirementsTracing**

16 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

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

The API of the module is defined in chapter [8,](#page-26-0) while the configuration is defined in [10.](#page-71-0)

The MemAcc module provides a memory device agnostic address-based memory access for different upper layers modules. It implements all high level functionality like job management, access coordination and allocation of Memory Driver access requests according to the physical segmentation as the Memory Drivers expect all memory ac-

• Access coordination of different upper layers like Fee, Ea and OTA software up-

• Memory technology device agnostic API supporting all kinds of memories includ-

• Virtualization of memory areas to support mapping of non-contiguous areas as

• Splitting of Memory Driver access requests according to physical segments like

The MemAcc module abstracts the physical memory addressing scheme of the Mem

Figure [7.1](#page-17-5) provides an overview of the memory address translation/mapping scheme:

17 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Sub Address

Sub Address

Sub Address

Area

Area

Area

Logical

<span id="page-17-5"></span>**Figure 7.1: Overview Memory Address Translation Scheme**

<span id="page-17-1"></span>**[SWS\_MemAcc\_00012]** dAll MemAcc services, i.e. erase, read and write, shall support access requests which cross memory device boundaries based on the logical/-

<span id="page-17-2"></span>**[SWS\_MemAcc\_00078]** dAn address area shall only be assigned to one upper layer

*Note: Since only one memory job is allowed per address area, there's a 1:1 relation*

<span id="page-17-3"></span>**[SWS\_MemAcc\_00079]** dWithin a sub-address area, only a uniform sector size is

<span id="page-17-4"></span>**[SWS\_MemAcc\_00080]** dStart address and length of address areas shall be aligned

*Note: Start address and length of memory accesses have to be aligned to the physical*

18 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

physical memory mapping.c*[\(SRS\\_MemHwAb\\_14057\)](#page-15-0)*

<span id="page-17-0"></span>**7.3.1.1 Memory Mapping Constraints**

module.c*[\(SRS\\_MemHwAb\\_14057\)](#page-15-0)*

allowed.c*[\(SRS\\_MemHwAb\\_14057\)](#page-15-0)*

*segmentation.*

*Note: A sub-address area maps to a sector batch.*

to the physical sectors.c*[\(SRS\\_MemHwAb\\_14057\)](#page-15-0)*

*between address area and upper layer.*

Physical

Sector Batch

Sector Batch

AUTOSAR CP R23-11

Address Area

<span id="page-18-0"></span>**7.3.2 Memory Access Coordination**

*MemAcc needs to coordinate these accesses.*

uration tool.c*[\(SRS\\_MemHwAb\\_14044\)](#page-14-0)*

*nisms as this would affect every upper layer.*

address area.c*[\(SRS\\_MemHwAb\\_14057\)](#page-15-0)*

the queued jobs happen in the [MemAcc\\_MainFunction](#page-61-7).

<span id="page-18-1"></span>**7.3.3 Job Management**

*[MemHwAb\\_14034\)](#page-14-1)*

*update tasks.*

*impact.*

accesses by multiple upper layers.c*[\(SRS\\_MemHwAb\\_14044\)](#page-14-0)*

<span id="page-18-3"></span>**[SWS\_MemAcc\_00006]** dThe MemAcc module shall coordinate conflicting memory

*Note: Typically, code- and data flash share the same flash controller and therefore it's not possible to perform a write access at the same time. Since code- and data flash write access might happen at the same time for the software update use case,*

<span id="page-18-4"></span>**[SWS\_MemAcc\_00007]**{DRAFT} dThe MemAcc module shall only coordinate conflicting resource accesses. The access dependencies shall be configurable in the config-

*Note: Only relevant resource conflicts shall be coordinated to prevent any performance*

<span id="page-18-5"></span>**[SWS\_MemAcc\_00008]** dThe MemAcc module shall support multiple memory access requests from different upper layers for distinct memory areas at the same time. In case there is a hardware resource conflict, the memory stack shall still accept the access request and process it once the resource is free.c*[\(SRS\\_MemHwAb\\_14044\)](#page-14-0)*

*Note: The AUTOSAR BSW upper layers shall not have to deal with any retry mecha-*

In general, all MemAcc services that need a significant amount of time to process an operation are defined as asynchronous services. Therefore, MemAcc job requests get only queued by the asynchronous services like [MemAcc\\_Read](#page-51-5) and the processing of

<span id="page-18-6"></span>**[SWS\_MemAcc\_00018]** dThe MemAcc module shall allow only one job request per

*Note: Simplification of job management since one address area can only have one upper layer and job request are typically requested sequentially from the upper layer.*

<span id="page-18-2"></span>**[SWS\_MemAcc\_00014]** dBased on [MemAccAddressAreaPriority](#page-77-0), MemAcc shall prioritize memory access requests from AUTOSAR BSW upper layer modules.c*[\(SRS\\_-](#page-14-1)*

*Note: Writing crash non-volatile data shall have priority over background software*

19 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-19-4"></span>**[SWS\_MemAcc\_00024]** dThe prioritization of memory operations shall use the Mem\_Suspend and Mem\_Resume service if the memory hardware supports this func-

If the memory hardware does not support a suspend/resume functionality, the prioritization shall be implemented on a page/page burst, respectively sector/sector burst

<span id="page-19-8"></span>**[SWS\_MemAcc\_00015]** dIf a job end notification function is configured by [MemAc](#page-78-1)[cJobEndNotificationName](#page-78-1), MemAcc shall notify the upper layer BSW module by

*Note: In case no notification function is configured, the upper layer BSW module has*

<span id="page-19-3"></span>**[SWS\_MemAcc\_00017]** dIf the MemAcc module is not able to process a job request, e.g. due to a pending request on the same address area or due to an invalid parameter, the job request shall be rejected by an E\_NOT\_OK return code.c*[\(SRS\\_MemHwAb\\_-](#page-14-1)*

The MemAcc module provides the current job processing status information via the

<span id="page-19-7"></span>**[SWS\_MemAcc\_00113]** dAfter initialization via the [MemAcc\\_Init](#page-41-6) service, the job precessing status shall be set to MEMACC\_JOB\_IDLE.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-19-6"></span>**[SWS\_MemAcc\_00104]** dIn case the job processing was completed or no job is currently pending, the job processing status shall be set to MEMACC\_JOB\_IDLE.c

<span id="page-19-5"></span>**[SWS\_MemAcc\_00020]** dOnce a job request was accepted, the job processing status

The results of the last MemAcc job is provided by the [MemAcc\\_GetJobResult](#page-43-6) service. It can be used by upper layer modules to retrieve detailed information for fine-

20 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

shall be set to MEMACC\_JOB\_PENDING.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

calling the configured notification function.c*[\(SRS\\_MemHwAb\\_14041\)](#page-14-2)*

tionality.

*[14034\)](#page-14-1)*

<span id="page-19-1"></span>**7.3.4.1 Job Status**

[MemAcc\\_GetJobStatus](#page-44-7) service.

*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-19-2"></span>**7.3.4.2 Job Result**

tuned fault handling.

basis.c*[\(SRS\\_MemHwAb\\_14034\)](#page-14-1)*

<span id="page-19-0"></span>**7.3.4 Job Processing**

*to poll the MemAcc job status.*

<span id="page-20-8"></span>**[SWS\_MemAcc\_00112]** dAfter initialization via the [MemAcc\\_Init](#page-41-6) service, the job

<span id="page-20-3"></span>**[SWS\_MemAcc\_00105]** dIn case the job processing was completed successfully, the

<span id="page-20-4"></span>**[SWS\_MemAcc\_00106]** dIn case the job processing was completed but the results of the last MemAcc job didn't meet the expected result, e.g. a blank check operation was applied on a non-blank memory area, the job result shall be set to

<span id="page-20-5"></span>**[SWS\_MemAcc\_00107]** dIn case the last memory operation was completed but the ECC circuit corrected an ECC error, the job result shall be set to

<span id="page-20-6"></span>**[SWS\_MemAcc\_00108]** dIn case the last memory operation didn't complete due to an uncorrectable ECC error, the job result shall be set to MEMACC\_ECC\_UNCORRECTED.c

<span id="page-20-2"></span>**[SWS\_MemAcc\_00021]** dIn case the last memory operation was canceled, the job

<span id="page-20-7"></span>**[SWS\_MemAcc\_00109]** dIn case the memory operation was not successfully completed for any other reason, the job result shall be set to MEMACC\_FAILED.c*[\(SRS\\_-](#page-14-3)*

To support memory device specific services, the MemAcc module provides a generic API to call hardware specific Mem driver services - see [MemAcc\\_HwSpecificSer-](#page-57-4)

Each Mem driver can have multiple hardware specific services which are selected by

*Note: By providing a generic API for hardware specific services, the MemAcc module*

Some Mem drivers provide burst capabilities, i.e. instead of writing/erasing one smallest possible unit, several of these units are written/erased at once to increase the

21 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

result shall be set to MEMACC\_CANCELED.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

result shall be set to MEMACC\_OK.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

job result shall be set to MEMACC\_OK.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

MEMACC\_INCONSISTENT.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

MEMACC\_ECC\_CORRECTED.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

*[MemHwAb\\_14040\)](#page-14-3)*

[vice](#page-57-4).

<span id="page-20-0"></span>**7.3.5 Hardware Specific Services**

the [hwServiceId](#page-57-5) parameter.

*can be kept hardware independent.*

<span id="page-20-1"></span>**7.3.6 Performance Optimization**

write/erase throughput. Depending on the hardware capabilities, a Mem driver might

<span id="page-21-2"></span>**[SWS\_MemAcc\_00087]** dIf enabled by [MemAccUseEraseBurst](#page-81-0), MemAcc shall align and split the Mem driver erase requests according to the erase burst size of the

<span id="page-21-3"></span>**[SWS\_MemAcc\_00101]** dMemAcc shall split the Mem driver read requests according to the maximum read length defined by MemMaxRead if the length of the MemAcc read request is larger than the MemMaxRead value of the respective Mem driver.c

<span id="page-21-4"></span>**[SWS\_MemAcc\_00102]** dIf enabled by [MemAccUseWriteBurst](#page-82-1), MemAcc shall align and split the Mem driver write requests according to the write burst size of the Mem

*Note: Enabling burst mode also increases the latency when a job shall be processed with a higher priority. Therefore, system integrators have to consider the maximum*

To support upper layers like the BndM, the MemAcc module provides a generic lock API which can be used to restrict the memory access by a certain Mem driver, e.g., if

*Note: The application or upper layer module has to maintain the lock state and release the lock once the direct memory access was completed. For the sake of simplicity,*

For some safety-relevant use cases, it is not desirable for the Mem driver to be permanently available in an executable form, e.g. to prevent accidental overwriting of memory areas. For these use cases, the Mem driver is compiled as a separate binary which contains a function pointer table to expose the Mem driver service functions to the MemAcc module and the MemAcc module calls the Mem driver service functions

22 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

offer two burst modes:

• Erase multiple sectors

Mem driver.c*[\(SRS\\_MemHwAb\\_14048\)](#page-15-1)*

• Write multiple pages

*[\(SRS\\_MemHwAb\\_14048\)](#page-15-1)*

driver.c*[\(SRS\\_MemHwAb\\_14048\)](#page-15-1)*

*latency when configuring the burst modes.*

an upper layer wants to do a direct memory mapped access.

Figure [9.7](#page-70-1) shows an example lock/unlock sequence.

indirectly using the Mem driver function pointer table.

<span id="page-21-0"></span>**7.3.7 Generic Locking Mechanism**

*nested locks are not supported.*

<span id="page-21-1"></span>**7.3.8 Dynamic Memory Driver Handling**

<span id="page-22-0"></span>**7.3.8.1 Dynamic Memory Driver Activation**

called after the module has been properly initialized.

Mem driver's individual initialization functions.

[MainFunction](#page-61-7) needs to be cyclically triggered.

functions within [MemAcc\\_MainFunction](#page-61-7).

the Mem main function triggering via SchM.

Mem driver initialization via EcuM.

<span id="page-22-1"></span>**7.3.8.2 Service Invocation**

<span id="page-22-2"></span>**7.4 Module Handling**

*[MemHwAb\\_14045\)](#page-14-4)*

<span id="page-22-3"></span>**7.4.1 Initialization**

<span id="page-22-4"></span>**7.4.2 Scheduling**

*state.*

For the dynamic memory driver activation, the upper layer module has to ensure that the Mem driver binary is available for execution, e.g. downloaded to RAM and initialized

<span id="page-22-5"></span>**[SWS\_MemAcc\_00085]** dIf enabled by [MemAccUseMemFuncPtrTable](#page-74-0), MemAcc shall call the Mem driver service functions via the Mem driver function pointer table. Otherwise the MemAcc shall directly call the Mem driver service functions.c*[\(SRS\\_-](#page-14-4)*

The MemAcc module is initialized via [MemAcc\\_Init](#page-41-6). Except for [MemAcc\\_GetVer](#page-43-7)[sionInfo](#page-43-7) and [MemAcc\\_Init](#page-41-6), the API functions of the MemAcc module may only be

Depending on the [MemAccMemInvocation](#page-79-0) attribute, MemAcc can also initialize the

Figure [9.3](#page-66-2) shows the Mem driver initialization via MemAcc while figure [9.4](#page-67-1) shows the

Since most of the MemAcc module services are asynchronous services, the [MemAcc\\_-](#page-61-7)

Depending on the [MemAccMemInvocation](#page-79-0) attribute, MemAcc can call all Mem main

*Note: In case Mem drivers shall be dynamically activated, the scheduling of the Mem driver main functions cannot be done via the SchM. Therefore, the MemAcc module has to take care of the main function triggering depending on the individual Mem driver*

Figure [9.5](#page-68-1) shows the Mem main function triggering via MemAcc while figure [9.6](#page-69-1) shows

23 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

before any MemAcc job is requested for the according address area.

<span id="page-23-0"></span>**7.5 General Design Rules**

*independent.*

*[14002\)](#page-13-4)*

requirements.

dependent.c*[\(SRS\\_MemHwAb\\_14056\)](#page-15-2)*

Mem drivers.c*[\(SRS\\_MemHwAb\\_14042\)](#page-14-5)*

*[SRS\\_BSW\\_00167,](#page-13-2) [SRS\\_BSW\\_00004\)](#page-13-3)*

<span id="page-23-1"></span>**7.5.1 Retry Mechanism**

<span id="page-23-2"></span>**7.5.2 Address Alignment**

<span id="page-23-7"></span>**[SWS\_MemAcc\_00083]** dThe MemAcc module implementation shall be hardware in-

*Note: The MemAcc module will be used with different kinds of Mem drivers, e.g., for internal and external memory devices. Thus, MemAcc has to be completely hardware*

<span id="page-23-5"></span>**[SWS\_MemAcc\_00098]** dThe MemAcc module implementation shall support multiple

<span id="page-23-3"></span>**[SWS\_MemAcc\_00002]** dThe MemAcc module shall check static configuration parameters statically (at the latest during compile time) for correctness.c*[\(SRS\\_BSW\\_00323,](#page-13-1)*

<span id="page-23-8"></span>**[SWS\_MemAcc\_00005]** dIf [MemAccNumberOfEraseRetries](#page-80-0) is set to a value > 0, MemAcc shall retry the Mem driver erase operation according to the configured value

<span id="page-23-4"></span>**[SWS\_MemAcc\_00100]** dIf [MemAccNumberOfWriteRetries](#page-81-1) is set to a value > 0, MemAcc shall retry the Mem driver write operation according to the configured value if the Mem driver write operation resulted in MEM\_JOB\_FAILED.c*[\(SRS\\_MemHwAb\\_-](#page-13-4)*

*Note: Upper layers shall not have to deal with transient memory write/erase issues. The retry mechanism strongly depends on the underlying memory technology/devices*

The MemAcc module does not perform any kind of buffer alignment. Therefore, the buffers provided by the upper layers need to consider already the alignment

[MemAccBufferAlignmentValue](#page-78-2) must be configured to the least common multiple value needed by the underlying Mem drivers. The same applies to the write page

<span id="page-23-6"></span>**[SWS\_MemAcc\_00003]** dThe MemAcc module shall split memory write access requests for the Mem driver layer according to page/page burst size defined by

24 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

requirements defined by the [MemAccBufferAlignmentValue](#page-78-2) attribute.

MemWritePageSize/MemWriteBurstSize.c*[\(SRS\\_MemHwAb\\_14048\)](#page-15-1)*

if the Mem driver erase operation resulted in MEM\_JOB\_FAILED.c*()*

*types. Not all memory devices support a write retry.*

*Note: Mem driver expects request aligned to the physical write segmentation.*

*Note: Memory requests must be aligned to the physical memory segmentation.*

*[MemHwAb\\_14048\)](#page-15-1)*

*[\(SRS\\_MemHwAb\\_14048\)](#page-15-1)*

<span id="page-24-0"></span>**7.5.3 64-Bit Support**

*[MemHwAb\\_14046\)](#page-15-3)*

exceeds 4GBytes.c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-3)*

*Note: Avoid unnecessary overhead due to 64-Bit types.*

*[14048\)](#page-15-1)*

<span id="page-24-3"></span>**[SWS\_MemAcc\_00004]** dIf the start address or the length of a memory write request does not match the physical write segmentation of the device defined by MemWritePageSize, [MemAcc\\_Write](#page-52-5) shall reject such job requests with E\_NOT\_OK.c*[\(SRS\\_-](#page-15-1)*

<span id="page-24-4"></span>**[SWS\_MemAcc\_00125]** dIf the start address or the length of a memory read request does not match the minimum read size of the device defined by MemMinReadSize, [MemAcc\\_Read](#page-51-5) shall reject such job requests with E\_NOT\_OK.c*[\(SRS\\_MemHwAb\\_-](#page-15-1)*

<span id="page-24-5"></span>**[SWS\_MemAcc\_00126]** dIf the start address or the length of a memory erase request does not match the physical erase segmentation of the device defined by MemEraseSectorSize, [MemAcc\\_Erase](#page-53-6) shall reject such job requests with E\_NOT\_OK.c

<span id="page-24-6"></span>**[SWS\_MemAcc\_00127]** dThe MemAcc module shall split memory erase access requests for the Mem driver layer according to sector/sector burst sizes defined by

<span id="page-24-1"></span>**[SWS\_MemAcc\_00081]** dThe MemAcc module shall support address areas larger than 4GBytes, thus [MemAcc\\_AddressType](#page-26-8) and [MemAcc\\_LengthType](#page-29-4) shall be defined as a 64-Bit types in case the address area configuration of one address area

<span id="page-24-2"></span>**[SWS\_MemAcc\_00082]** dIf all address areas don't exceed 4GBytes, [MemAcc\\_Ad](#page-26-8)[dressType](#page-26-8) and [MemAcc\\_LengthType](#page-29-4) shall be defined as a 32-Bit types.c*[\(SRS\\_-](#page-15-3)*

25 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemEraseSectorSize/MemEraseBurstSize.c*[\(SRS\\_MemHwAb\\_14048\)](#page-15-1)*

*Note: Mem driver expects request aligned to the physical erase segmentation.*

<span id="page-25-0"></span>**7.6 Error Classification**

API service called with address and length not belonging to the passed address area ID

API service called for an address area ID with a

c*[\(SRS\\_BSW\\_00337,](#page-13-5) [SRS\\_BSW\\_00386,](#page-13-6) [SRS\\_BSW\\_00327\)](#page-13-7)*

Dynamic MEM driver activation failed due to

API service called with a hardware ID not belonging to the passed address area ID

pending job request

inconsistent MEM driver binary

<span id="page-25-2"></span>**7.6.2 Runtime Errors**

<span id="page-25-3"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-25-4"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-25-5"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

<span id="page-25-6"></span>**[SWS\_MemAcc\_10038] Definiton of development errors in module MemAcc** d

*Type of error Related error code Error value* API service called without module initialization MEMACC\_E\_UNINIT 0x01 API service called with NULL pointer argument MEMACC\_E\_PARAM\_POINTER 0x02 API service called with wrong address area ID MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID 0x03

26 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MEMACC\_E\_PARAM\_ADDRESS\_LENGTH 0x04

MEMACC\_E\_PARAM\_HW\_ID 0x05

MEMACC\_E\_BUSY 0x06

MEMACC\_E\_MEM\_INIT\_FAILED 0x07

<span id="page-25-1"></span>**7.6.1 Development Errors**

<span id="page-26-0"></span>**8 API Specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-26-5"></span>**[SWS\_MemAcc\_10037] Definition of imported datatypes of module MemAcc** d

Mem.h Mem\_AddressType Mem.h Mem\_ConfigType Mem.h Mem\_DataType

Mem.h Mem\_HwServiceIdType Mem.h Mem\_InstanceIdType

Mem.h Mem\_LengthType

<span id="page-26-9"></span>Std\_Types.h Std\_VersionInfoType

<span id="page-26-7"></span>**[SWS\_MemAcc\_10000] Definition of datatype MemAcc\_AddressAreaIdType** d

<span id="page-26-6"></span>**[SWS\_MemAcc\_10001] Definition of datatype MemAcc\_AddressType** d

<span id="page-26-8"></span>5

27 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Basetype Variation*

uint32 –

uint64 –

<span id="page-26-1"></span>**8.1 Imported Types**

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-26-2"></span>**8.2 Type Definitions**

*Kind* Type *Derived from* uint16

c*[\(SRS\\_MemHwAb\\_14057\)](#page-15-0)*

*Kind* Type

*Derived from*

<span id="page-26-4"></span>**8.2.2 MemAcc\_AddressType**

*Name* MemAcc\_AddressType

<span id="page-26-3"></span>**8.2.1 MemAcc\_AddressAreaIdType**

*Name* MemAcc\_AddressAreaIdType

*Description* Unique address area ID type. *Available via* MemAcc\_GeneralTypes.h

Mem

<span id="page-27-6"></span>4

<span id="page-27-3"></span>**[SWS\_MemAcc\_10002] Definition of datatype MemAcc\_ConfigType** d

<span id="page-27-5"></span>**[SWS\_MemAcc\_10004] Definition of datatype MemAcc\_DataType** d

<span id="page-27-4"></span>**[SWS\_MemAcc\_10039] Definition of datatype MemAcc\_JobResultType** d

<span id="page-27-7"></span>MEMACC\_OK 0x00 The last MemAcc job was finished

MEMACC\_FAILED 0x01 The last MemAcc job resulted in an unspecific

MEMACC\_INCONSISTENT 0x02 The results of the last MemAcc job didn't

MEMACC\_CANCELED 0x03 The last MemAcc job was canceled

5

28 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

successfully

memory area

failure and the job was not completed

meet the expected result, e.g. a blank check operation was applied on a non-blank

*Description* Logical memory address type. *Available via* MemAcc\_GeneralTypes.h

c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-3)*

<span id="page-27-0"></span>**8.2.3 MemAcc\_ConfigType**

*Kind* Structure

<span id="page-27-1"></span>**8.2.4 MemAcc\_DataType**

*Kind* Type *Derived from* uint8

<span id="page-27-8"></span>*Name* MemAcc\_DataType

*Description* General data type. *Available via* MemAcc\_GeneralTypes.h

<span id="page-27-2"></span>**8.2.5 MemAcc\_JobResultType**

*Name* MemAcc\_JobResultType

*Kind* Enumeration

*Range*

c*[\(SRS\\_MemHwAb\\_14051\)](#page-15-4)*

c*[\(SRS\\_BSW\\_00414\)](#page-13-8)*

*Name* MemAcc\_ConfigType

*Available via* MemAcc\_GeneralTypes.h

*Description* Postbuild configuration structure type.

0x04 The last memory operation returned an uncorrectable ECC error

0x05 The last memory operation returned a correctable ECC error

currently pending

0x05 Hardware specific job pending

0x06 Blank check job pending

0x07 Request lock job pending

4

<span id="page-28-2"></span>**[SWS\_MemAcc\_10009] Definition of datatype MemAcc\_JobStatusType** d

<span id="page-28-3"></span>**[SWS\_MemAcc\_10011] Definition of datatype MemAcc\_JobType** d

<span id="page-28-5"></span>MEMACC\_JOB\_IDLE 0x00 Job processing was completed or no job

MEMACC\_JOB\_PENDING 0x01 A job is currently being processed

<span id="page-28-4"></span>MEMACC\_NO\_JOB 0x00 No job currently pending MEMACC\_WRITE\_JOB 0x01 Write job pending MEMACC\_READ\_JOB 0x02 Read job pending MEMACC\_COMPARE\_JOB 0x03 Compare job pending MEMACC\_ERASE\_JOB 0x04 Erase job pending

29 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MEMACC\_ECC\_ UNCORRECTED

MEMACC\_ECC\_ CORRECTED

*Description* Asynchronous job result type. *Available via* MemAcc\_GeneralTypes.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-28-0"></span>**8.2.6 MemAcc\_JobStatusType**

*Name* MemAcc\_JobStatusType

*Description* Asynchronous job status type. *Available via* MemAcc\_GeneralTypes.h

*Kind* Enumeration

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-28-1"></span>**8.2.7 MemAcc\_JobType**

*Name* MemAcc\_JobType *Kind* Enumeration

MEMACC\_

MEMACC\_

JOB

*Description* Type for asynchronous jobs. *Available via* MemAcc\_GeneralTypes.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

MEMHWSPECIFIC\_JOB

REQUESTLOCK\_JOB

MEMACC\_BLANKCHECK\_

*Range*

*Range*

<span id="page-29-0"></span>**8.2.8 MemAcc\_LengthType**

*Name* MemAcc\_LengthType

*Description* Job length type.

c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-3)*

*Kind* Structure

*Available via* MemAcc\_GeneralTypes.h

<span id="page-29-1"></span>**8.2.9 MemAcc\_MemoryInfoType**

*Name* MemAcc\_MemoryInfoType (draft)

<span id="page-29-5"></span>LogicalStartAddress

PhysicalStartAddress

MaxOffset

EraseSectorSize

MinReadSize

WritePageSize

MaxReadSize

EraseSectorBurstSize

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Kind* Type

*Derived from*

**Type** d

*Elements*

<span id="page-29-2"></span>**[SWS\_MemAcc\_10007] Definition of datatype MemAcc\_LengthType** d

<span id="page-29-3"></span>**[SWS\_MemAcc\_10012]**{DRAFT} **Definition of datatype MemAcc\_MemoryInfo**

*Comment* Logical start address of sub address area

*Comment* Physical start address of sub address area

*Comment* Size of a sector burst in bytes. Equals SectorSize in case burst is

*Comment* Size of sub address area in bytes -1

disabled

*Comment* Smallest readable unit in bytes

*Comment* Write size of a page in bytes

5

30 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Type* [MemAcc\\_AddressType](#page-26-8)

*Type* [MemAcc\\_AddressType](#page-26-8)

*Type* [MemAcc\\_LengthType](#page-29-4)

*Comment* Size of a sector in bytes

<span id="page-29-4"></span>*Basetype Variation*

uint32 –

uint64 –

4

*Comment* Referenced memory driver hardware identifier *Description* This structure contains information of Mem device characteristics. It can be accessed via the

*Comment* Size of a page burst in bytes. Equals WritePageSize in case burst is

*Comment* Largest readable unit in bytes

disabled

<span id="page-30-1"></span>**[SWS\_MemAcc\_10013] Definition of datatype MemAcc\_JobInfoType** d

*Type* [MemAcc\\_AddressType](#page-26-8)

*Type* [MemAcc\\_LengthType](#page-29-4)

*Type* [MemAcc\\_HwIdType](#page-31-4)

*Type* uint32

*Type* uint32

*Type* uint32

*Type* [MemAcc\\_JobType](#page-28-4)

*Comment* Address of currently active address area request

*Comment* Length of the currently active address area request

*Comment* Referenced memory driver hardware identifier

*Comment* Instance ID of the current memory request

*Comment* Length of memory driver request

*Comment* Currently active MemAcc job

*Type* [MemAcc\\_MemJobResultType](#page-34-6)

5

31 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Comment* Physical address of the current memory driver request

WritePageBurstSize

HwId

*Available via* MemAcc\_GeneralTypes.h

c*[\(SRS\\_MemHwAb\\_14054\)](#page-15-5)*

*Kind* Structure

*Elements*

<span id="page-30-0"></span>**8.2.10 MemAcc\_JobInfoType**

*Name* MemAcc\_JobInfoType

<span id="page-30-2"></span>LogicalAddress

MemInstanceId

MemAddress

MemLength

CurrentJob

MemResult

Length

HwId

*Type* uint32

*Type* uint32

MemAcc\_GetMemoryInfo() service.

**Tags:** atp.Status=draft

constructed from the Mem module name and

the Mem instance name

4

*Comment* Current or last Mem driver result *Description* This structure contains information the current processing state of the MemAcc module.

<span id="page-31-2"></span>**[SWS\_MemAcc\_10010] Definition of datatype MemAcc\_HwIdType** d

*Range* 0 - 4294967295 – The name of each enum parameter is

*Description* Type for the unique numeric identifiers of all Mem hardware instances used for hardware specific

<span id="page-31-3"></span>**[SWS\_MemAcc\_10014]**{DRAFT} **Definition of datatype MemAcc\_MemBinary**

*Comment* Address of Mem driver header structure

*Comment* Address of Mem driver delimiter field

5

32 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Type* [MemAcc\\_MemInitFuncType\\*](#page-35-4) *Comment* Mem\_Init function pointer

*Available via* MemAcc\_GeneralTypes.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-31-0"></span>**8.2.11 MemAcc\_HwIdType**

*Name* MemAcc\_HwIdType *Kind* Enumeration

<span id="page-31-4"></span>requests.

<span id="page-31-1"></span>**8.2.12 MemAcc\_MemBinaryHeaderType**

*Name* MemAcc\_MemBinaryHeaderType (draft)

*Type* uint64 *Comment* Unique ID

*Type* uint64 *Comment* Header flags

*Type* uint64

*Type* uint64

UniqueId

Flags

Header

Delimiter

InitFunc

MainFunc

*Available via* MemAcc\_GeneralTypes.h

c*[\(SRS\\_MemHwAb\\_14042\)](#page-14-5)*

*Kind* Structure

**HeaderType** d

*Elements*

4

*Type* [MemAcc\\_MemGetJobResultFuncType\\*](#page-36-4) *Comment* Mem\_GetJobResult function pointer

*Type* [MemAcc\\_MemMainFuncType\\*](#page-41-7) *Comment* Mem\_Main function pointer

*Type* [MemAcc\\_MemReadFuncType\\*](#page-38-4) *Comment* Mem\_Read function pointer

*Type* [MemAcc\\_MemWriteFuncType\\*](#page-38-5) *Comment* Mem\_Write function pointer

*Type* [MemAcc\\_MemEraseFuncType\\*](#page-39-2) *Comment* Mem\_Erase function pointer

*Type* [MemAcc\\_MemPropagateErrorFuncType\\*](#page-37-4) *Comment* Mem\_PropagateError function pointer

*Type* [MemAcc\\_MemBlankCheckFuncType\\*](#page-40-4) *Comment* Mem\_BlankCheck function pointer

*Type* [MemAcc\\_MemSuspendFuncType\\*](#page-36-5) *Comment* Mem\_Suspend function pointer

*Type* [MemAcc\\_MemResumeFuncType\\*](#page-37-5) *Comment* Mem\_Resume function pointer

<span id="page-32-1"></span>**[SWS\_MemAcc\_91013] Definition of datatype MemAcc\_MemAddressType** d

<span id="page-32-2"></span>5

33 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Type* [MemAcc\\_MemHwSpecificServiceFuncType\\*](#page-40-5) *Comment* Hardware specific service function pointer *Description* This structure contains elements for accessing the Mem driver service functions and consistency

GetJobResultFunc

ReadFunc

WriteFunc

EraseFunc

PropagateErrorFunc

BlankCheckFunc

SuspendFunc

ResumeFunc

information.

*Available via* MemAcc\_MemApi.h

<span id="page-32-0"></span>**8.2.13 MemAcc\_MemAddressType**

*Name* MemAcc\_MemAddressType

*Derived from* [MemAcc\\_AddressType](#page-26-8)

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

*Kind* Type

HwSpecificServiceFunc

**Tags:** atp.Status=draft

<span id="page-33-6"></span>4

<span id="page-33-3"></span>**[SWS\_MemAcc\_91012] Definition of datatype MemAcc\_MemConfigType** d

<span id="page-33-5"></span>**[SWS\_MemAcc\_91020] Definition of datatype MemAcc\_MemDataType** d

<span id="page-33-4"></span>**[SWS\_MemAcc\_91011] Definition of datatype MemAcc\_MemInstanceIdType** d

34 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Description* Physical memory device address type

*Available via* MemAcc\_MemApi.h

<span id="page-33-0"></span>**8.2.14 MemAcc\_MemConfigType**

*Name* MemAcc\_MemConfigType

*Available via* MemAcc\_MemApi.h

<span id="page-33-1"></span>**8.2.15 MemAcc\_MemDataType**

<span id="page-33-8"></span>*Name* MemAcc\_MemDataType

<span id="page-33-2"></span>**8.2.16 MemAcc\_MemInstanceIdType**

<span id="page-33-7"></span>*Name* MemAcc\_MemInstanceIdType

*Description* Memory driver instance ID type

*Available via* MemAcc\_MemApi.h

c*[\(SRS\\_MemHwAb\\_14043\)](#page-14-6)*

*Description* General data type *Available via* MemAcc\_MemApi.h

c*[\(SRS\\_MemHwAb\\_14051\)](#page-15-4)*

*Kind* Type *Derived from* uint32

*Description* Memory driver configuration structure type

c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-3)*

*Kind* Structure

c*[\(SRS\\_BSW\\_00414\)](#page-13-8)*

*Kind* Type *Derived from* uint8

<span id="page-34-0"></span>**8.2.17 MemAcc\_MemJobResultType**

*Name* MemAcc\_MemJobResultType

MEM\_ECC\_ UNCORRECTED

*Description* Asynchronous job result type *Available via* MemAcc\_GeneralTypes.h

<span id="page-34-1"></span>**8.2.18 MemAcc\_MemLengthType**

*Name* MemAcc\_MemLengthType

*Available via* MemAcc\_MemApi.h

c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-3)*

*Kind* Type *Derived from* uint32

*Description* Physical memory device length type

<span id="page-34-2"></span>**8.2.19 MemAcc\_MemHwServiceIdType**

<span id="page-34-8"></span>*Name* MemAcc\_MemHwServiceIdType

*Available via* MemAcc\_MemApi.h

c*[\(SRS\\_MemHwAb\\_14056\)](#page-15-2)*

*Description* Index type for Mem driver hardware specific service table.

*Kind* Enumeration

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

*Kind* Type *Derived from* uint32

*Range*

<span id="page-34-3"></span>**[SWS\_MemAcc\_91016] Definition of datatype MemAcc\_MemJobResultType** d

<span id="page-34-4"></span>**[SWS\_MemAcc\_91014] Definition of datatype MemAcc\_MemLengthType** d

<span id="page-34-5"></span>**[SWS\_MemAcc\_10008] Definition of datatype MemAcc\_MemHwServiceIdType** d

35 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MEM\_JOB\_OK 0x00 The last job has been finished successfully

MEM\_ECC\_CORRECTED 0x05 Correctable ECC errors occurred during

<span id="page-34-6"></span>0x04 Uncorrectable ECC errors occurred during memory access

<span id="page-34-7"></span>memory access

MEM\_JOB\_PENDING 0x01 A job is currently being processed MEM\_JOB\_FAILED 0x02 Job failed for some unspecific reason MEM\_INCONSISTENT 0x03 The checked page is not blank

<span id="page-35-0"></span>**8.2.20 MemAcc\_MemInitFuncType**

*Name* MemAcc\_MemInitFuncType

)

*Syntax* void (\*MemAcc\_MemInitFuncType) (

pointer interface.

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

<span id="page-35-1"></span>**8.2.21 MemAcc\_MemDeInitFuncType**

*Name* MemAcc\_MemDeInitFuncType

*Syntax* void (\*MemAcc\_MemDeInitFuncType) ( void )

function pointer interface.

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

<span id="page-35-2"></span>**[SWS\_MemAcc\_91000] Definition of datatype MemAcc\_MemInitFuncType** d

<span id="page-35-4"></span>[MemAcc\\_MemConfigType\\*](#page-33-6) configPtr

*Parameters (in)* configPtr Pointer to the Mem driver configuration data structure.

*Description* Function pointer for the Mem\_Init service for the invocation of the Mem driver API via function

<span id="page-35-3"></span>**[SWS\_MemAcc\_91018] Definition of datatype MemAcc\_MemDeInitFuncType** d

*Description* Function pointer for the Mem\_DeInit service for the invocation of the Mem driver API via

36 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-36-0"></span>**8.2.22 MemAcc\_MemGetJobResultFuncType**

*Name* MemAcc\_MemGetJobResultFuncType

)

*Return value* [MemAcc\\_MemJobResult](#page-34-6) [Type](#page-34-6)

*Available via* MemAcc\_MemApi.h

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

<span id="page-36-1"></span>**8.2.23 MemAcc\_MemSuspendFuncType**

*Name* MemAcc\_MemSuspendFuncType (draft)

)

*Syntax* void (\*MemAcc\_MemSuspendFuncType) (

function pointer interface. **Tags:** atp.Status=draft

*Kind* Function Pointer

*Parameters (inout)* None *Parameters (out)* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

**FuncType** d

**Type** d

<span id="page-36-2"></span>**[SWS\_MemAcc\_91002] Definition of datatype MemAcc\_MemGetJobResultFunc**

*Description* Function pointer for the Mem\_JobResultType service for the invocation of the Mem driver API

<span id="page-36-3"></span>**[SWS\_MemAcc\_91008]**{DRAFT} **Definition of datatype MemAcc\_MemSuspend**

<span id="page-36-5"></span>[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId

*Description* Function pointer for the Mem\_Suspend service for the invocation of the Mem driver API via

37 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Parameters (in)* instanceId ID of the related memory driver instance.

<span id="page-36-4"></span>Most recent job result.

*Syntax* [MemAcc\\_MemJobResultType](#page-34-6) (\*MemAcc\_MemGetJobResultFuncType) ( [MemAcc\\_MemInstanceIdType](#page-33-7) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

via function pointer interface.

<span id="page-37-0"></span>**8.2.24 MemAcc\_MemResumeFuncType**

)

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

**FuncType** d

*Name* MemAcc\_MemResumeFuncType (draft)

*Syntax* void (\*MemAcc\_MemResumeFuncType) (

function pointer interface. **Tags:** atp.Status=draft

<span id="page-37-1"></span>**8.2.25 MemAcc\_MemPropagateErrorFuncType**

*Name* MemAcc\_MemPropagateErrorFuncType

)

*Syntax* void (\*MemAcc\_MemPropagateErrorFuncType) (

via function pointer interface.

**FuncType** d

<span id="page-37-3"></span>**[SWS\_MemAcc\_91009]**{DRAFT} **Definition of datatype MemAcc\_MemResume**

<span id="page-37-5"></span>[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId

*Description* Function pointer for the Mem\_Resume service for the invocation of the Mem driver API via

<span id="page-37-2"></span>**[SWS\_MemAcc\_91006] Definition of datatype MemAcc\_MemPropagateError**

*Description* Function pointer for the Mem\_PropagateError service for the invocation of the Mem driver API

38 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-37-4"></span>[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

*Parameters (in)* instanceId ID of the related memory driver instance.

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

<span id="page-38-0"></span>**8.2.26 MemAcc\_MemReadFuncType**

*Kind* Function Pointer

*Name* MemAcc\_MemReadFuncType (draft)

)

*Syntax* Std\_ReturnType (\*MemAcc\_MemReadFuncType) (

function pointer interface. **Tags:** atp.Status=draft

**Type** d

*Parameters (in)*

*Parameters (inout)* None

*Available via* MemAcc\_MemApi.h

<span id="page-38-1"></span>**8.2.27 MemAcc\_MemWriteFuncType**

*Kind* Function Pointer

*Name* MemAcc\_MemWriteFuncType (draft)

)

*Syntax* void (\*MemAcc\_MemWriteFuncType) (

Std\_ReturnType return,

[MemAcc\\_MemLengthType](#page-34-7) length

[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId, [MemAcc\\_MemAddressType](#page-32-2) targetAddress, [const MemAcc\\_MemDataType\\*](#page-33-8) sourceDataPtr,

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

**Type** d

*Parameters (in)*

<span id="page-38-2"></span>**[SWS\_MemAcc\_91003]**{DRAFT} **Definition of datatype MemAcc\_MemReadFunc**

<span id="page-38-4"></span>[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId, [MemAcc\\_MemAddressType](#page-32-2) sourceAddress,

[MemAcc\\_MemDataType\\*](#page-33-8) destinationDataPtr

length Read length in bytes.

*Parameters (out)* destinationDataPtr Destination memory pointer to store the read data.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Function pointer for the Mem\_Read service for the invocation of the Mem driver API via

module.

<span id="page-38-3"></span>**[SWS\_MemAcc\_91004]**{DRAFT} **Definition of datatype MemAcc\_MemWriteFunc**

module.

5

39 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

implemented. instanceId ID of the related memory driver instance.

targetAddress Physical write address (aligned to page size).

return E\_OK: The requested job has been accepted by the module.

<span id="page-38-5"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

implemented.

instanceId ID of the related memory driver instance. sourceAddress Physical address to read data from.

[MemAcc\\_MemLengthType](#page-34-7) length,

4

*Description* Function pointer for the Mem\_Write service for the invocation of the Mem driver API via function

<span id="page-39-1"></span>**[SWS\_MemAcc\_91005]**{DRAFT} **Definition of datatype MemAcc\_MemEraseFunc**

module.

*Description* Function pointer for the Mem\_Erase service for the invocation of the Mem driver API via

40 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

implemented. instanceId ID of the related memory driver instance. targetAddress Physical erase address (aligned to sector size).

length Erase length in bytes (aligned to sector size).

return E\_OK: The requested job has been accepted by the module.

<span id="page-39-2"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

**Type** d

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

*Available via* MemAcc\_MemApi.h

*Available via* MemAcc\_MemApi.h

<span id="page-39-0"></span>**8.2.28 MemAcc\_MemEraseFuncType**

*Kind* Function Pointer

*Name* MemAcc\_MemEraseFuncType (draft)

)

*Syntax* void (\*MemAcc\_MemEraseFuncType) (

Std\_ReturnType return,

function pointer interface. **Tags:** atp.Status=draft

[MemAcc\\_MemLengthType](#page-34-7) length

[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId, [MemAcc\\_MemAddressType](#page-32-2) targetAddress,

pointer interface. **Tags:** atp.Status=draft

sourceDataPtr Source data pointer (aligned to page size). length Write length in bytes (aligned to page size).

<span id="page-40-0"></span>**8.2.29 MemAcc\_MemBlankCheckFuncType**

*Name* MemAcc\_MemBlankCheckFuncType (draft)

)

*Syntax* void (\*MemAcc\_MemBlankCheckFuncType) (

function pointer interface. **Tags:** atp.Status=draft

<span id="page-40-1"></span>**8.2.30 MemAcc\_MemHwSpecificServiceFuncType**

*Name* MemAcc\_MemHwSpecificServiceFuncType (draft)

*Syntax* void (\*MemAcc\_MemHwSpecificServiceFuncType) ( Std\_ReturnType return,

Std\_ReturnType return,

[MemAcc\\_MemLengthType](#page-34-7) length

[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId, [MemAcc\\_MemAddressType](#page-32-2) targetAddress,

**CheckFuncType** d

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

**ServiceFuncType** d

*Parameters (in)*

*Available via* MemAcc\_MemApi.h

*Kind* Function Pointer

)

*Kind* Function Pointer

<span id="page-40-2"></span>**[SWS\_MemAcc\_91007]**{DRAFT} **Definition of datatype MemAcc\_MemBlank**

module.

targetAddress Physical blank check address.

*Description* Function pointer for the Mem\_BlankCheck service for the invocation of the Mem driver API via

<span id="page-40-3"></span>**[SWS\_MemAcc\_91010]**{DRAFT} **Definition of datatype MemAcc\_MemHwSpecific**

module.

implemented.

instanceId ID of the related memory driver instance. 5

41 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

return E\_OK: The requested job has been accepted by the module.

<span id="page-40-5"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

[MemAcc\\_MemInstanceIdType](#page-33-7) instanceId, [MemAcc\\_MemHwServiceIdType](#page-34-8) hwServiceId,

[MemAcc\\_MemDataType\\*](#page-33-8) dataPtr, [MemAcc\\_MemLengthType\\*](#page-34-7) lengthPtr

length Blank check length.

implemented. instanceId ID of the related memory driver instance.

return E\_OK: The requested job has been accepted by the module.

<span id="page-40-4"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

4

request. lengthPtr Size pointer of the passed data.

*Description* Function pointer for the Mem\_HwSpecificService function for the invocation of the Mem driver

<span id="page-41-5"></span>**[SWS\_MemAcc\_91001] Definition of datatype MemAcc\_MemMainFuncType** d

*Description* Function pointer for the Mem\_MainFunction service for the invocation of the Mem driver API via

*Parameters (inout)* dataPtr Request specific data pointer.

API via function pointer interface.

**Tags:** atp.Status=draft

*Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

*Available via* MemAcc\_MemApi.h

<span id="page-41-0"></span>**8.2.31 MemAcc\_MemMainFuncType**

*Name* MemAcc\_MemMainFuncType

*Syntax* void (\*MemAcc\_MemMainFuncType) ( void )

<span id="page-41-7"></span>function pointer interface.

<span id="page-41-4"></span>**[SWS\_MemAcc\_10015] Definition of API function MemAcc\_Init** d

<span id="page-41-6"></span>[const MemAcc\\_ConfigType\\*](#page-27-6) configPtr

5

42 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Kind* Function Pointer

*Available via* MemAcc\_MemApi.h

<span id="page-41-1"></span>**8.3 Function Definitions**

<span id="page-41-2"></span>**8.3.1 Synchronous Functions**

*Service Name* MemAcc\_Init

*Syntax* void MemAcc\_Init (

)

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_MemHwAb\\_14045\)](#page-14-4)*

<span id="page-41-3"></span>**8.3.1.1 MemAcc\_Init**

hwServiceId Hardware specific service request identifier for dispatching the

4

*Parameters (in)* configPtr Pointer to selected configuration structure.

<span id="page-42-2"></span>**[SWS\_MemAcc\_10041] Definition of API function MemAcc\_DeInit** d

c*[\(SRS\\_MemHwAb\\_14035,](#page-14-7) [SRS\\_MemHwAb\\_14037\)](#page-14-8)*

*Description* Initialization function - initializes all variables and sets the module state to initialized.

<span id="page-42-1"></span>**[SWS\_MemAcc\_00025]** dThe service [MemAcc\\_Init](#page-41-6) shall initialize the MemAcc module internal states. If [MemAccMemInvocation](#page-79-0) is set to INDIRECT\_DYNAMIC or INDIRECT\_STATIC, [MemAcc\\_Init](#page-41-6) shall also initialize all available Mem drivers by calling the Mem driver's individual initialization functions.c*[\(SRS\\_MemHwAb\\_14037,](#page-14-8)*

*Description* Deinitialize module. If there are still access jobs pending, they are immediately terminated and

<span id="page-42-3"></span>**[SWS\_MemAcc\_00111]** dThe service [MemAcc\\_DeInit](#page-42-4) shall de-initialize the MemAcc module internal states. If [MemAccMemInvocation](#page-79-0) is set to INDIRECT\_DYNAMIC or INDIRECT\_STATIC, [MemAcc\\_DeInit](#page-42-4) shall also de-initialize all available Mem drivers by calling the Mem driver's individual de-initialization functions.c*[\(SRS\\_MemHwAb\\_-](#page-15-6)*

43 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

accept any new job requests after this service is processed.

the module state is set to unitialized. Therefore, MemAcc must be re-initialized before it will

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

*[SRS\\_MemHwAb\\_14047\)](#page-15-6)*

<span id="page-42-0"></span>**8.3.1.2 MemAcc\_DeInit**

*Service ID [hex]* 0x13

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

c*[\(SRS\\_MemHwAb\\_14037\)](#page-14-8)*

*[14047\)](#page-15-6)*

*Service Name* MemAcc\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void MemAcc\_DeInit (

<span id="page-42-4"></span>void )

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-43-0"></span>**8.3.1.3 MemAcc\_GetVersionInfo**

*Service Name* MemAcc\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

c*[\(SRS\\_BSW\\_00003\)](#page-13-9)*

*[00323\)](#page-13-1)*

*Available via* MemAcc.h

<span id="page-43-1"></span>**8.3.1.4 MemAcc\_GetJobResult**

*Service Name* MemAcc\_GetJobResult

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-43-8"></span>)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void MemAcc\_GetVersionInfo (

)

<span id="page-43-2"></span>**[SWS\_MemAcc\_10016] Definition of API function MemAcc\_GetVersionInfo** d

*Parameters (out)* versionInfoPtr Pointer to where to store the version information of this module.

<span id="page-43-3"></span>**[SWS\_MemAcc\_00027]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_GetVersionInfo](#page-43-7) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the argument is a NULL pointer.c*[\(SRS\\_BSW\\_-](#page-13-1)*

<span id="page-43-5"></span>**[SWS\_MemAcc\_10019] Definition of API function MemAcc\_GetJobResult** d

<span id="page-43-6"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId

*Return value* [MemAcc\\_JobResultType](#page-27-7) Most recent job result of the referenced address area. *Description* Returns the consolidated job result of the address area referenced by addressAreaId.

<span id="page-43-4"></span>**[SWS\_MemAcc\_00092]** dThe service [MemAcc\\_GetJobResult](#page-43-6) shall return the con-

44 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

*Description* Service to return the version information of the MemAcc module.

*Syntax* [MemAcc\\_JobResultType](#page-27-7) MemAcc\_GetJobResult (

*Parameters (in)* addressAreaId Numeric identifier of address area.

solidated result of the last MemAcc job.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-43-7"></span>Std\_VersionInfoType\* versionInfoPtr

*Note: If a MemAcc job is still pending, the API returns the result of the last MemAcc job.*

<span id="page-44-2"></span>**[SWS\_MemAcc\_00033]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_GetJobResult](#page-43-6) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetJobResult](#page-43-6) shall raise

<span id="page-44-1"></span>**[SWS\_MemAcc\_00034]** dIf development error detection is enabled by [MemAccDevErrorDetect](#page-73-0), the service [MemAcc\\_GetJobResult](#page-43-6) shall check that the provided [addressAreaId](#page-43-8) is consistent with the configuration. If this check fails, [MemAcc\\_GetJobResult](#page-43-6) shall raise the development error

<span id="page-44-6"></span>**[SWS\_MemAcc\_10040] Definition of API function MemAcc\_GetJobStatus** d

<span id="page-44-7"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId

*Return value* [MemAcc\\_JobStatusType](#page-28-5) Most recent job result of the referenced address area.

<span id="page-44-4"></span>**[SWS\_MemAcc\_00118]** dThe service [MemAcc\\_GetJobStatus](#page-44-7) shall return MEMACC\_JOB\_IDLE for the referenced [addressAreaId](#page-44-8) if MemAcc is not pro-

<span id="page-44-5"></span>**[SWS\_MemAcc\_00119]** dThe service [MemAcc\\_GetJobStatus](#page-44-7) shall return MEMACC\_JOB\_PENDING for the referenced [addressAreaId](#page-44-8) if MemAcc is cur-

<span id="page-44-3"></span>**[SWS\_MemAcc\_00117]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_GetJobStatus](#page-44-7) shall check that the MemAcc

45 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

the development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Syntax* [MemAcc\\_JobStatusType](#page-28-5) MemAcc\_GetJobStatus (

*Parameters (in)* addressAreaId Numeric identifier of address area.

*Description* Returns the status of the MemAcc job referenced by addressAreaId.

<span id="page-44-0"></span>**8.3.1.5 MemAcc\_GetJobStatus**

*Service Name* MemAcc\_GetJobStatus

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-44-8"></span>)

cessing a job request.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

rently processing a job request.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

module has been initialized. If this check fails, [MemAcc\\_GetJobStatus](#page-44-7) shall raise

<span id="page-45-2"></span>**[SWS\_MemAcc\_00124]** dIf development error detection is enabled by [MemAccDevErrorDetect](#page-73-0), the service [MemAcc\\_GetJobStatus](#page-44-7) shall check that the provided [addressAreaId](#page-44-8) is consistent with the configuration. If this check fails, [MemAcc\\_GetJobStatus](#page-44-7) shall raise the development error

<span id="page-45-4"></span>**[SWS\_MemAcc\_10020] Definition of API function MemAcc\_GetMemoryInfo** d

<span id="page-45-5"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId,

<span id="page-45-6"></span>address Address in logical address space from which corresponding

area. It can be used by an upper layer to get all necessary information to align the start address

memory device information shall be retrieved.

E\_NOT\_OK: The requested addressAreaId and address are

[MemAcc\\_MemoryInfoType\\*](#page-29-5) memoryInfoPtr

*Parameters (out)* memoryInfoPtr Destination memory pointer to store the memory device

*Return value* Std\_ReturnType E\_OK: The requested addressAreaId and address are valid.

information.

invalid. *Description* This service function retrieves the physical memory device information of a specific address

<span id="page-45-3"></span>**[SWS\_MemAcc\_00035]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_GetMemoryInfo](#page-45-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetMemoryInfo](#page-45-5) shall raise

<span id="page-45-1"></span>**[SWS\_MemAcc\_00036]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_GetMemoryInfo](#page-45-5) shall check that the provided [addressAreaId](#page-45-6) is consistent with the configuration. If this check fails, [MemAcc\\_GetMemoryInfo](#page-45-5) shall raise the development error

46 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_AddressType](#page-26-8) address,

*Parameters (in)* addressAreaId Numeric identifier of address area.

and trim the length for erase/write jobs.

the development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

the development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Syntax* Std\_ReturnType MemAcc\_GetMemoryInfo (

<span id="page-45-0"></span>**8.3.1.6 MemAcc\_GetMemoryInfo**

*Service Name* MemAcc\_GetMemoryInfo

)

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* MemAcc.h

c*[\(SRS\\_MemHwAb\\_14054\)](#page-15-5)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-46-1"></span>**[SWS\_MemAcc\_00037]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_GetMemoryInfo](#page-45-5) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the jobInfoPtr argument is a NULL pointer.c

<span id="page-46-5"></span>**[SWS\_MemAcc\_10021] Definition of API function MemAcc\_GetProcessedLength**

*Description* Returns the accumulated number of bytes that have already been processed in the current job.

<span id="page-46-4"></span>**[SWS\_MemAcc\_00120]** dThe service [MemAcc\\_GetProcessedLength](#page-46-6) shall return the processed length of the current MemAcc job referenced by [addressAreaId](#page-46-7). The processed length information shall only be updated if the underlying Mem job was

<span id="page-46-3"></span>**[SWS\_MemAcc\_00038]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_GetProcessedLength](#page-46-6) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetProcess](#page-46-6)[edLength](#page-46-6) shall raise the development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_-](#page-13-10)*

<span id="page-46-2"></span>**[SWS\_MemAcc\_00039]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_GetProcessedLength](#page-46-6) shall check that the provided [addressAreaId](#page-46-7) is consistent with the configuration. If this check fails, [MemAcc\\_GetProcessedLength](#page-46-6) shall raise the development error

47 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-46-6"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

*[00406\)](#page-13-10)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

<span id="page-46-0"></span>**8.3.1.7 MemAcc\_GetProcessedLength**

*Service Name* MemAcc\_GetProcessedLength

<span id="page-46-7"></span>)

successfully completed.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Syntax* [MemAcc\\_LengthType](#page-29-4) MemAcc\_GetProcessedLength (

*Parameters (in)* addressAreaId Numeric identifier of address area.

*Return value* [MemAcc\\_LengthType](#page-29-4) Processed length of current job (in bytes).

<span id="page-47-0"></span>**8.3.1.8 MemAcc\_GetJobInfo**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Return value* None

*Available via* MemAcc.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* MemAcc\_GetJobInfo

*Syntax* void MemAcc\_GetJobInfo (

)

<span id="page-47-4"></span>**[SWS\_MemAcc\_10022] Definition of API function MemAcc\_GetJobInfo** d

[MemAcc\\_JobInfoType\\*](#page-30-2) jobInfoPtr

*Parameters (in)* addressAreaId Numeric identifier of address area.

development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

<span id="page-47-5"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId,

*Parameters (out)* jobInfoPtr Structure pointer to return the detailed processing information of

*Description* Returns detailed information about the current memory job like memory device ID, job type, job,

<span id="page-47-3"></span>**[SWS\_MemAcc\_00040]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_GetJobInfo](#page-47-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_GetJobInfo](#page-47-5) shall raise the

<span id="page-47-1"></span>**[SWS\_MemAcc\_00041]** dIf development error detection is enabled by [MemAccDevErrorDetect](#page-73-0), the service [MemAcc\\_GetJobInfo](#page-47-5) shall check that the provided [addressAreaId](#page-47-6) is consistent with the configuration. If this check fails, [MemAcc\\_GetJobInfo](#page-47-5) shall raise the development error

<span id="page-47-2"></span>**[SWS\_MemAcc\_00042]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_GetJobInfo](#page-47-5) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the [jobInfoPtr](#page-47-7) argument is a NULL pointer.c

48 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-47-6"></span>the current job.

<span id="page-47-7"></span>processing state or job result, address area as well as address and length. In case no job is pending on the referenced address area, the function returns the information of the last job.

<span id="page-48-0"></span>**8.3.1.9 MemAcc\_ActivateMem**

*Service Name* MemAcc\_ActivateMem

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

2. Unique ID validity

*[14049\)](#page-15-7)*

*[wAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047\)](#page-15-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType MemAcc\_ActivateMem (

c*[\(SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047\)](#page-15-6)*

development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

Mem driver binary by checks in the following sequence:

3. Availability and consistency of the delimiter field

[MemAcc\\_HwIdType](#page-31-4) hwId

<span id="page-48-4"></span>**[SWS\_MemAcc\_10033] Definition of API function MemAcc\_ActivateMem** d

<span id="page-48-5"></span>[MemAcc\\_AddressType](#page-26-8) headerAddress,

*Parameters (in)* headerAddress Physical start address of Mem driver header structure.

*Return value* Std\_ReturnType E\_OK: Mem driver activation successful.

<span id="page-48-7"></span><span id="page-48-6"></span>hwId Unique numeric memory driver identifier.

*Description* Dynamic activation and initialization of a Mem driver referenced by hwId and headerAddress.

<span id="page-48-3"></span>**[SWS\_MemAcc\_00121]** dIf [MemAccMemInvocation](#page-79-0) is set to INDIRECT\_DYNAMIC, the service [MemAcc\\_ActivateMem](#page-48-5) shall initialize the Mem driver referenced by [hwId](#page-48-6) and [headerAddress](#page-48-7) and update the internal driver activation state.c*[\(SRS\\_MemH-](#page-14-4)*

<span id="page-48-1"></span>**[SWS\_MemAcc\_00088]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_ActivateMem](#page-48-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_ActivateMem](#page-48-5) shall raise the

<span id="page-48-2"></span>**[SWS\_MemAcc\_00089]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_ActivateMem](#page-48-5) shall ensure the validity of the

1. Comparing the header address field with the start address of the Mem driver

If any of these checks fails [MemAcc\\_ActivateMem](#page-48-5) shall raise the development error MEMACC\_E\_MEM\_INIT\_FAILED.c*[\(SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_-](#page-15-7)*

49 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

binary (if the Mem driver was not compiled as a relocatable binary)

E\_NOT\_OK: Mem driver activation failed.

<span id="page-49-0"></span>**8.3.1.10 MemAcc\_DeactivateMem**

*Service Name* MemAcc\_DeactivateMem

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*[MemHwAb\\_14031\)](#page-14-9)*

*accidental execution of a Mem driver.*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType MemAcc\_DeactivateMem (

c*[\(SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047\)](#page-15-6)*

*[\(SRS\\_MemHwAb\\_14045,](#page-14-4) [SRS\\_MemHwAb\\_14047\)](#page-15-6)*

the development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

<span id="page-49-5"></span>[MemAcc\\_HwIdType](#page-31-4) hwId,

*Parameters (in)* hwId Unique numeric memory driver identifier.

*Return value* Std\_ReturnType E\_OK: Mem driver deactivation successful.

*Description* Dynamic deactivation of a Mem driver referenced by hwId and headerAddress.

<span id="page-49-3"></span>**[SWS\_MemAcc\_00122]** dIf [MemAccMemInvocation](#page-79-0) is set to INDIRECT\_DYNAMIC, the service [MemAcc\\_DeactivateMem](#page-49-5) shall de-initialize the Mem driver referenced by [hwId](#page-49-6) and [headerAddress](#page-49-7) and update the internal driver activation state.c

<span id="page-49-1"></span>**[SWS\_MemAcc\_00090]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_DeactivateMem](#page-49-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_DeactivateMem](#page-49-5) shall raise

<span id="page-49-2"></span>**[SWS\_MemAcc\_00123]** dIn case a MemAcc job is still pending, the service [MemAcc\\_DeactivateMem](#page-49-5) shall return E\_NOT\_OK without any further action.c*[\(SRS\\_-](#page-14-9)*

*Note: After calling the MemAcc\_DeactivateMem service, the integration code shall also clear the memory area where the corresponding Mem driver is stored to prevent*

50 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_AddressType](#page-26-8) headerAddress

<span id="page-49-4"></span>**[SWS\_MemAcc\_10034] Definition of API function MemAcc\_DeactivateMem** d

<span id="page-49-7"></span><span id="page-49-6"></span>headerAddress Physical start address of Mem driver header structure.

E\_NOT\_OK: Mem driver deactivation failed.

<span id="page-50-0"></span>**8.3.2 Asynchronous Functions**

*Service Name* MemAcc\_Cancel

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void MemAcc\_Cancel (

<span id="page-50-8"></span>)

ignored.

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039\)](#page-14-11)*

job shall not be affected.c*[\(SRS\\_MemHwAb\\_14031\)](#page-14-9)*

error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

<span id="page-50-6"></span>**[SWS\_MemAcc\_10018] Definition of API function MemAcc\_Cancel** d

*Parameters (in)* addressAreaId Numeric identifier of address area.

<span id="page-50-7"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId

*Description* Triggers a cancel operation of the pending job for the address area referenced by the address

<span id="page-50-5"></span>**[SWS\_MemAcc\_00028]** dWhen the [MemAcc\\_Cancel](#page-50-7) service is called by an upper layer, the MemAcc module shall wait for the completion of a pending Mem job and stop further processing of the current MemAcc job.c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_-](#page-14-0)*

*Note: Not all memory devices support a cancel operation in hardware. To keep the behavior consistent, the cancel operation is only applied on the physical segmentation.*

<span id="page-50-4"></span>**[SWS\_MemAcc\_00029]** dIn case no MemAcc job is pending, the [MemAcc\\_Cancel](#page-50-7) service shall just return without any further action, i.e., the result of the last MemAcc

<span id="page-50-3"></span>**[SWS\_MemAcc\_00030]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_Cancel](#page-50-7) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_Cancel](#page-50-7) shall raise the development

<span id="page-50-2"></span>**[SWS\_MemAcc\_00031]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_Cancel](#page-50-7) shall check that the provided [addres](#page-50-8)[sAreaId](#page-50-8) is consistent with the configuration. If this check fails, [MemAcc\\_Cancel](#page-50-7) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_-](#page-13-1)*

51 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

AreaId. Cancelling affects only jobs in pending state. For any other states, the request will be

<span id="page-50-1"></span>**8.3.2.1 MemAcc\_Cancel**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

*[MemHwAb\\_14044\)](#page-14-0)*

*[00323\)](#page-13-1)*

<span id="page-51-0"></span>**8.3.2.2 MemAcc\_Read**

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* MemAcc.h

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

pointer.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* MemAcc\_Read

*Syntax* Std\_ReturnType MemAcc\_Read (

ECC error.

MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039\)](#page-14-11)*

)

<span id="page-51-4"></span>**[SWS\_MemAcc\_10023] Definition of API function MemAcc\_Read** d

[MemAcc\\_LengthType](#page-29-4) length

<span id="page-51-5"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId, [MemAcc\\_AddressType](#page-26-8) sourceAddress, [MemAcc\\_DataType\\*](#page-27-8) destinationDataPtr,

<span id="page-51-8"></span><span id="page-51-6"></span>addressAreaId Numeric identifier of address area. sourceAddress Read address in logical address space.

*Parameters (out)* destinationDataPtr Destination memory pointer to store the read data.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a read job to copy data from the source address into the referenced destination data

<span id="page-51-3"></span>**[SWS\_MemAcc\_00043]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_Read](#page-51-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_Read](#page-51-5) shall raise the development error

<span id="page-51-1"></span>**[SWS\_MemAcc\_00044]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Read](#page-51-5) shall check that the provided [addressAreaId](#page-51-6) is consistent with the configuration. If this check fails, [MemAcc\\_-](#page-51-5) [Read](#page-51-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-51-2"></span>**[SWS\_MemAcc\_00045]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Read](#page-51-5) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the [destinationDataPtr](#page-51-7) argument is a NULL

52 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-51-9"></span>length Read length in bytes (aligned to MemMinReadSize)

service function is not available.

buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_OK. If the read operation failed, the result of the job is either MEMACC\_FAILED in case of a general error or MEMACC\_ ECC\_CORRECTED/MEMACC\_ECC\_UNCORRECTED in case of a correctable/uncorrectable

<span id="page-51-7"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

<span id="page-52-1"></span>**[SWS\_MemAcc\_00046]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Read](#page-51-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [sourceAd](#page-51-8)[dress](#page-51-8) and [length](#page-51-9) is invalid, i.e. not aligned to MemMinReadSize or exceeds the

<span id="page-52-2"></span>**[SWS\_MemAcc\_00047]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Read](#page-51-5) shall raise the development error MEMACC\_E\_BUSY if a previous MemAcc job for the same addressAreaId is still being

<span id="page-52-4"></span>**[SWS\_MemAcc\_10024] Definition of API function MemAcc\_Write** d

[MemAcc\\_LengthType](#page-29-4) length

<span id="page-52-5"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId, [MemAcc\\_AddressType](#page-26-8) targetAddress, [const MemAcc\\_DataType\\*](#page-27-8) sourceDataPtr,

<span id="page-52-8"></span><span id="page-52-6"></span>addressAreaId Numeric identifier of address area. targetAddress Write address in logical address space.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a write job to store the passed data to the provided address area with given address

<span id="page-52-3"></span>**[SWS\_MemAcc\_00048]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_Write](#page-52-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_Write](#page-52-5) shall raise the development error

53 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

the data, the result is MEMACC\_FAILED.

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039\)](#page-14-11)*

MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

<span id="page-52-9"></span>length Write length in bytes (aligned to page size).

<span id="page-52-7"></span>sourceDataPtr Source data pointer (aligned to MemAccBufferAlignmentValue).

service function is not available.

and length. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_OK. If there was an issue writing

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

configured area.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

processed.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Service Name* MemAcc\_Write

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType MemAcc\_Write (

)

<span id="page-52-0"></span>**8.3.2.3 MemAcc\_Write**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*Parameters (in)*

<span id="page-53-1"></span>**[SWS\_MemAcc\_00049]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Write](#page-52-5) shall check that the provided [addressAreaId](#page-52-6) is consistent with the configuration. If this check fails, [MemAcc\\_-](#page-52-5) [Write](#page-52-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-53-2"></span>**[SWS\_MemAcc\_00050]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Write](#page-52-5) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the [sourceDataPtr](#page-52-7) argument is a NULL pointer.c

<span id="page-53-3"></span>**[SWS\_MemAcc\_00051]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Write](#page-52-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [targetAd](#page-52-8)[dress](#page-52-8) and [length](#page-52-9) is invalid, i.e. not aligned to MemWritePageSize or exceeds the

<span id="page-53-4"></span>**[SWS\_MemAcc\_00052]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_Write](#page-52-5) shall raise the development error MEMACC\_E\_BUSY if a previous MemAcc job for the same addressAreaId is still being

<span id="page-53-5"></span>**[SWS\_MemAcc\_10025] Definition of API function MemAcc\_Erase** d

[MemAcc\\_LengthType](#page-29-4) length

<span id="page-53-6"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId, [MemAcc\\_AddressType](#page-26-8) targetAddress,

addressAreaId Numeric identifier of address area.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

5

54 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-53-8"></span>length Erase length in bytes (aligned to sector size).

<span id="page-53-7"></span>targetAddress Erase address in logical address space (aligned to sector size).

service function is not available.

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

configured area.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

processed.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Service Name* MemAcc\_Erase

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType MemAcc\_Erase (

)

<span id="page-53-0"></span>**8.3.2.4 MemAcc\_Erase**

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

4

hardware issue, the result of the job is MEM\_JOB\_FAILED.

<span id="page-54-4"></span>**[SWS\_MemAcc\_00053]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_Erase](#page-53-6) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_Erase](#page-53-6) shall raise the development error

<span id="page-54-1"></span>**[SWS\_MemAcc\_00054]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Erase](#page-53-6) shall check that the provided addressAreaId is consistent with the configuration. If this check fails, [MemAcc\\_-](#page-53-6) [Erase](#page-53-6) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-54-2"></span>**[SWS\_MemAcc\_00055]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Erase](#page-53-6) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [targetAd](#page-53-7)[dress](#page-53-7) and [length](#page-53-8) is invalid, i.e. not aligned to MemEraseSectorSize or exceeds

<span id="page-54-3"></span>**[SWS\_MemAcc\_00056]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_Erase](#page-53-6) shall raise the development error MEMACC\_E\_BUSY if a previous MemAcc job for the same addressAreaId is still being

<span id="page-54-5"></span>**[SWS\_MemAcc\_10026]**{DRAFT} **Definition of API function MemAcc\_Compare** d

<span id="page-54-6"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId, [MemAcc\\_AddressType](#page-26-8) sourceAddress, [const MemAcc\\_DataType\\*](#page-27-8) dataPtr, [MemAcc\\_LengthType](#page-29-4) length

5

55 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a

*Description* Triggers an erase job of the given area.

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039\)](#page-14-11)*

MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

the configured area.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

processed.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

<span id="page-54-0"></span>**8.3.2.5 MemAcc\_Compare**

*Service ID [hex]* 0x0c

*Service Name* MemAcc\_Compare (draft)

)

*Syntax* Std\_ReturnType MemAcc\_Compare (

*Available via* MemAcc.h

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

4

<span id="page-55-5"></span>addressAreaId Numeric identifier of address area.

<span id="page-55-7"></span>length Compare length in bytes.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a job to compare the passed data to the memory content of the provided address area.

<span id="page-55-4"></span>**[SWS\_MemAcc\_00057]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_Compare](#page-54-6) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_Compare](#page-54-6) shall raise the development

<span id="page-55-0"></span>**[SWS\_MemAcc\_00058]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Compare](#page-54-6) shall check that the provided [addressAreaId](#page-55-5) is consistent with the configuration. If this check fails, [MemAcc\\_-](#page-54-6) [Compare](#page-54-6) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c

<span id="page-55-1"></span>**[SWS\_MemAcc\_00059]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_Compare](#page-54-6) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the dataPtr argument is a NULL pointer.c*[\(SRS\\_-](#page-13-1)*

<span id="page-55-2"></span>**[SWS\_MemAcc\_00060]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_Compare](#page-54-6) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [sourceAddress](#page-55-6) and [length](#page-55-7) is invalid, i.e. not aligned to MemMinReadSize.c

<span id="page-55-3"></span>**[SWS\_MemAcc\_00061]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_Compare](#page-54-6) shall raise the development error

56 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

a mismatch, the result code is MEMACC\_INCONSISTENT.

**Tags:** atp.Status=draft

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039\)](#page-14-11)*

error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

<span id="page-55-6"></span>sourceAddress Compare address in logical address space.

dataPtr Pointer to user data which shall be compared to data in memory.

service function is not available.

The job terminates, if all bytes matched or a difference was detected. The result of this service can be retrieved using the MemAcc\_GetJobResult() API. If the compare operation determined

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*[BSW\\_00323\)](#page-13-1)*

*Parameters (in)*

MEMACC\_E\_BUSY if a previous MemAcc job for the same addressAreaId is still

<span id="page-56-4"></span>**[SWS\_MemAcc\_00114]** dIf the compare operation determined a mismatch, the result code returned by the [MemAcc\\_GetJobResult](#page-43-6) service shall be set to MEMACC\_INCONSISTENT, otherwise [MemAcc\\_GetJobResult](#page-43-6) shall return

<span id="page-56-3"></span>**[SWS\_MemAcc\_10027] Definition of API function MemAcc\_BlankCheck** d

<span id="page-56-5"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId, [MemAcc\\_AddressType](#page-26-8) targetAddress,

<span id="page-56-6"></span>addressAreaId Numeric identifier of address area.

length Blank check length in bytes.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Checks if the passed address space is blank, i.e. erased and writeable. The result of this

<span id="page-56-2"></span>**[SWS\_MemAcc\_00062]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_BlankCheck](#page-56-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_BlankCheck](#page-56-5) shall raise the

<span id="page-56-1"></span>**[SWS\_MemAcc\_00063]** dIf development error detection is enabled by [MemAccDevErrorDetect](#page-73-0), the service [MemAcc\\_BlankCheck](#page-56-5) shall check that the provided [addressAreaId](#page-56-6) is consistent with the configuration. If this check fails, [MemAcc\\_BlankCheck](#page-56-5) shall raise the development error

57 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

targetAddress Blank check address in logical address space.

service can be retrieved using the MemAcc\_GetJobResult API. If the address area defined by targetAddress and length is blank, the result is MEMACC\_OK, otherwise the result is

E\_NOT\_OK: The requested job has been rejected by the module. E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver service function is not available and no job was started.

[MemAcc\\_LengthType](#page-29-4) length

MEMACC\_INCONSISTENT.

development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039\)](#page-14-11)*

being processed.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

MEMACC\_OK.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-3)*

<span id="page-56-0"></span>**8.3.2.6 MemAcc\_BlankCheck**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* MemAcc\_BlankCheck

)

*Syntax* Std\_ReturnType MemAcc\_BlankCheck (

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

processed.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

<span id="page-57-0"></span>**8.3.2.7 MemAcc\_HwSpecificService**

*Service Name* MemAcc\_HwSpecificService

)

*Service ID [hex]* 0xe

*Parameters (out)* None

*Available via* MemAcc.h

*Parameters (in)*

*Parameters (inout)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType MemAcc\_HwSpecificService (

[MemAcc\\_HwIdType](#page-31-4) hwId,

be passed/retrieved by dataPtr.

[MemAcc\\_DataType\\*](#page-27-8) dataPtr, [MemAcc\\_LengthType\\*](#page-29-4) lengthPtr

<span id="page-57-1"></span>**[SWS\_MemAcc\_00064]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_BlankCheck](#page-56-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by sourceAddress and length is invalid, i.e. not aligned to MemMinReadSize.c

<span id="page-57-2"></span>**[SWS\_MemAcc\_00065]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_BlankCheck](#page-56-5) shall raise the development error MEMACC\_E\_BUSY if a previous MemAcc job for the same addressAreaId is still being

<span id="page-57-3"></span>**[SWS\_MemAcc\_10028] Definition of API function MemAcc\_HwSpecificService** d

<span id="page-57-4"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId,

[MemAcc\\_MemHwServiceIdType](#page-34-8) hwServiceId,

<span id="page-57-7"></span><span id="page-57-6"></span>addressAreaId Numeric identifier of address area. hwId Unique numeric memory driver identifier.

request.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a hardware specific job request referenced by hwServiceId. Service specific data can

58 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-57-5"></span>hwServiceId Hardware specific service request identifier for dispatching the

dataPtr Data pointer pointing to the job buffer. Value can be NULL\_PTR,

lengthPtr Size pointer of the data passed by dataPtr. Can be NULL\_PTR if dataPtr is also NULL\_PTR.

service function is not available.

The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the hardware specific operation was successful, the result of the job is MEMACC\_OK. If the

hardware specific operation failed, the result of the job is MEMACC\_FAILED.

the pointer must be valid until the job completed.

if not needed. If dataPtr is used by the hardware specific service,

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039,](#page-14-11) [SRS\\_MemHwAb\\_14056\)](#page-15-2)*

<span id="page-58-4"></span>**[SWS\_MemAcc\_00066]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_HwSpecificService](#page-57-4) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_HwSpecificSer](#page-57-4)[vice](#page-57-4) shall raise the development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

<span id="page-58-1"></span>**[SWS\_MemAcc\_00067]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_HwSpecificService](#page-57-4) shall check that the provided [addressAreaId](#page-57-6) is consistent with the configuration. If this check fails, [MemAcc\\_HwSpecificService](#page-57-4) shall raise the development error

<span id="page-58-2"></span>**[SWS\_MemAcc\_00068]** dIf development error detection is enabled by [MemAc](#page-73-0)[cDevErrorDetect](#page-73-0), the service [MemAcc\\_HwSpecificService](#page-57-4) shall raise the development error MEMACC\_E\_PARAM\_HW\_ID if the Mem driver hardware identification given by [hwId](#page-57-7) is invalid or not assigned to the passed addressAreaId.c

<span id="page-58-3"></span>**[SWS\_MemAcc\_00070]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_HwSpecificService](#page-57-4) shall raise the development error MEMACC\_E\_BUSY if a previous MemAcc job for the same addressAreaId

<span id="page-58-5"></span>**[SWS\_MemAcc\_10030] Definition of API function MemAcc\_RequestLock** d

<span id="page-58-6"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId,

<span id="page-58-7"></span>addressAreaId Numeric identifier of address area.

<span id="page-58-10"></span>locked.

5

59 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-58-8"></span>address Logical start address of the address area to identify the Mem

<span id="page-58-9"></span>length Length of the address area to identify the Mem driver to be

lockNotificationFctPtr Pointer to address area lock notification callback function.

driver to be locked.

[MemAcc\\_AddressType](#page-26-8) address, [MemAcc\\_AddressType](#page-26-8) length, void\* lockNotificationFctPtr

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

is still being processed.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

<span id="page-58-0"></span>**8.3.2.8 MemAcc\_RequestLock**

*Service Name* MemAcc\_RequestLock

*Service ID [hex]* 0x11

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType MemAcc\_RequestLock (

E\_NOT\_OK: The requested job has been rejected by the module

4

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

lock notification function is called by MemAcc.

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-10) [SRS\\_MemHwAb\\_14039,](#page-14-11) [SRS\\_MemHwAb\\_14055\)](#page-15-8)*

*Description* Request lock of an address area for exclusive access. Once the lock is granted, the referenced

<span id="page-59-4"></span>**[SWS\_MemAcc\_00115]** d[MemAcc\\_RequestLock](#page-58-6) shall lock all memory accesses of the Mem driver referenced by the [addressAreaId](#page-58-7), [address](#page-58-8) and [length](#page-58-9) parameter. If an upper layer calls a MemAcc service function for an address area which is locked for direct memory access, MemAcc shall still accept the memory access request for the address area but shall not forward the access request to the corresponding Mem driver until the lock request is released by the [MemAcc\\_ReleaseLock](#page-60-5) service.c

<span id="page-59-5"></span>**[SWS\_MemAcc\_00116]** dMemAcc shall wait until the address area referenced by [addressAreaId](#page-58-7) is idle before it calls the lock notification function referenced by [lockNotificationFctPtr](#page-58-10) to notify the upper layer module that the lock of the

<span id="page-59-3"></span>**[SWS\_MemAcc\_00099]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_RequestLock](#page-58-6) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_RequestLock](#page-58-6) shall raise the

<span id="page-59-0"></span>**[SWS\_MemAcc\_00071]** dIf development error detection is enabled by [MemAccDevErrorDetect](#page-73-0), the service [MemAcc\\_RequestLock](#page-58-6) shall check that the provided [addressAreaId](#page-58-7) is consistent with the configuration. If this check fails, [MemAcc\\_RequestLock](#page-58-6) shall raise the development error

<span id="page-59-1"></span>**[SWS\_MemAcc\_00072]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_RequestLock](#page-58-6) shall raise the development error MEMACC\_E\_PARAM\_POINTER if the [lockNotificationFctPtr](#page-58-10) argument is a

<span id="page-59-2"></span>**[SWS\_MemAcc\_00073]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_RequestLock](#page-58-6) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [address](#page-58-8) and

60 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[length](#page-58-9) is invalid, i.e. not mapped to a specific Mem driver.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

address area was successfully acquired.c*[\(SRS\\_MemHwAb\\_14055\)](#page-15-8)*

development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-13-10)*

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

NULL pointer.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

*[\(SRS\\_MemHwAb\\_14038\)](#page-14-10)*

E\_NOT\_OK: The requested job has been rejected by the module.

<span id="page-60-0"></span>**8.3.2.9 MemAcc\_ReleaseLock**

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* MemAcc.h

c*[\(SRS\\_MemHwAb\\_14055\)](#page-15-8)*

*Parameters (in)*

*[14038\)](#page-14-10)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* MemAcc\_ReleaseLock (draft)

)

*Syntax* Std\_ReturnType MemAcc\_ReleaseLock (

*Description* Release access lock of provided address area. **Tags:** atp.Status=draft

d

<span id="page-60-4"></span>**[SWS\_MemAcc\_10031]**{DRAFT} **Definition of API function MemAcc\_ReleaseLock**

<span id="page-60-5"></span>[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId,

<span id="page-60-6"></span>addressAreaId Numeric identifier of address area. address Logical start address to identify lock area.

length Length to identify lock area.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

<span id="page-60-3"></span>**[SWS\_MemAcc\_00076]** dIf development error detection is enabled by [MemAccDe](#page-73-0)[vErrorDetect](#page-73-0), the service [MemAcc\\_ReleaseLock](#page-60-5) shall check that the MemAcc module has been initialized. If this check fails, [MemAcc\\_ReleaseLock](#page-60-5) shall raise the development error MEMACC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406,](#page-13-10) [SRS\\_MemHwAb\\_-](#page-14-10)*

<span id="page-60-2"></span>**[SWS\_MemAcc\_00093]** dIf development error detection is enabled by [MemAccDevErrorDetect](#page-73-0), the service [MemAcc\\_ReleaseLock](#page-60-5) shall check that the provided [addressAreaId](#page-60-6) is consistent with the configuration. If this check fails, [MemAcc\\_ReleaseLock](#page-60-5) shall raise the development error

<span id="page-60-1"></span>**[SWS\_MemAcc\_00077]** dIf development error detection is enabled by [MemAccDev-](#page-73-0)[ErrorDetect](#page-73-0), the service [MemAcc\\_ReleaseLock](#page-60-5) shall raise the development error MEMACC\_E\_PARAM\_ADDRESS\_LENGTH if the address range defined by [address](#page-58-8) and

61 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[length](#page-58-9) is invalid, i.e. not mapped to a specific Mem driver.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

MEMACC\_E\_PARAM\_ADDRESS\_AREA\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-1)*

[MemAcc\\_AddressType](#page-26-8) address, [MemAcc\\_LengthType](#page-29-4) length

<span id="page-61-0"></span>**8.4 Callback Notifications**

<span id="page-61-1"></span>**8.5 Scheduled Functions**

<span id="page-61-2"></span>**8.5.1 MemAcc\_MainFunction**

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* MemAcc.h

<span id="page-61-3"></span>**8.6 Expected Interfaces**

<span id="page-61-4"></span>**8.6.1 Mandatory Interfaces**

c*[\(SRS\\_MemHwAb\\_14047\)](#page-15-6)*

[MainFunction](#page-61-7).

the module.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-61-7"></span>*Service Name* MemAcc\_MainFunction

*Syntax* void MemAcc\_MainFunction ( void )

MemAcc does not provide any call-back notification functions.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-61-6"></span>**[SWS\_MemAcc\_10017] Definition of API function MemAcc\_MainFunction** d

*Description* Service to handle the requested jobs and the internal management operations. Depending on the configuration MemAcc will call the Mem driver main functions.

<span id="page-61-5"></span>**[SWS\_MemAcc\_00084]** dIf [MemAccMemInvocation](#page-79-0) is set to INDIRECT\_DYNAMIC or INDIRECT\_STATIC, MemAcc shall call all Mem main functions within [MemAcc\\_-](#page-61-7)

[MemAcc\\_MainFunction](#page-61-7) shall only call the Mem main function if there is a job request

This section defines all interfaces, which are required to fulfill the core functionality of

62 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

pending for the corresponding Mem driver.c*[\(SRS\\_MemHwAb\\_14047\)](#page-15-6)*

In this chapter all interfaces required from other modules are listed.

which is referenced by targetAddress. The result of this service can be retrieved using the Mem\_GetJob Result API. If the checked page is blank, the result of the job is MEM\_JOB\_OK. Otherwise, if the page is not blank, the result is MEM\_INCONSISTENT.

batch defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue, the result of the job is MEM\_JOB\_FAILED.

dataPtr can be used to pass and return data to/from this service. This service is just a dispatcher to the hardware specific service implementation referenced by hwServiceId. The result of this service can be retrieved using the Mem\_GetJob Result API. If the hardware specific operation was successful, the result of the job is MEM\_JOB\_OK. If the hardware specific operation failed, the result of

the job is MEM\_JOB\_FAILED. **Tags:** atp.Status=draft

sets the module state to initialized.

internal management operations.

uncorrectable ECC error.

result is MEM\_FAILED.

ECC error to the memory upper layers..

in case the Mem driver cannot provide the access error information - typically for ECC faults. It is called by the system ECC handler to propagate an

address into the referenced destination data buffer. The result of this service can be retrieved using the Mem\_GetJobResult API. If the read operation was successful, the result of the job is MEM\_JOB\_OK. If the read operation failed, the result of the job is either MEM\_JOB\_FAILED in case of a general error or MEM\_ECC\_CORRECTED/MEM\_ECC\_ UNCORRECTED in case of a correctable/

provided address area with given address and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the write operation was successful, the job result is MEM\_ JOB\_OK. If there was an issue writing the data, the

<span id="page-62-0"></span>**[SWS\_MemAcc\_10036] Definition of mandatory interfaces in module MemAcc** d

Mem\_BlankCheck Mem.h Triggers a job to check the erased state of the page

Mem\_Erase Mem.h Triggers an erase job of the given sector/sector

Mem\_GetJobResult Mem.h Service to return results of the most recent job. Mem\_HwSpecificService (draft) Mem.h Triggers a hardware specific memory driver job.

Mem\_Init Mem.h Initialization function - initializes all variables and

Mem\_PropagateError Mem.h This service can be used to report an access error

Mem\_Read Mem.h Triggers a read job to copy the from the source

Mem\_Write Mem.h Triggers a write job to store the passed data to the

63 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

c*[\(SRS\\_BSW\\_00415\)](#page-13-11)*

Mem\_MainFunction Mem.h Service to handle the requested jobs and the

*API Function Header File Description*

This section defines all interfaces, which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-63-4"></span>**[SWS\_MemAcc\_10029]**{DRAFT} **Definition of configurable interface <Address**

jobResult Result of the last MemAcc operation.

64 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAcc\\_AddressAreaIdType](#page-26-9) addressAreaId,

*Description* MemAcc application job end notification callback. The function name is configurable.

[MemAcc\\_JobResultType](#page-27-7) jobResult

*Parameters (in)* addressAreaId Numeric identifier of address area.

<span id="page-63-3"></span>**[SWS\_MemAcc\_10035] Definition of optional interfaces in module MemAcc** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-63-0"></span>**8.6.2 Optional Interfaces**

of the module.

c*[\(SRS\\_BSW\\_00415\)](#page-13-11)*

<span id="page-63-1"></span>**8.6.3 Configurable Interfaces**

**AreaJobEndNotification>** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

c*[\(SRS\\_MemHwAb\\_14041\)](#page-14-2)*

are not fixed because they are configurable.

<span id="page-63-2"></span>**8.6.3.1 <AddressAreaJobEndNotification>**

*Service Name* <AddressAreaJobEndNotification> (draft)

)

*Syntax* void <AddressAreaJobEndNotification> (

**Tags:** atp.Status=draft

<span id="page-64-0"></span>**8.6.3.2 <ApplicationLockNotification>**

*Service Name* <ApplicationLockNotification> (draft)

*Syntax* void <ApplicationLockNotification> ( void )

**Tags:** atp.Status=draft

The MemAcc module does not provide any service interfaces.

*Description* Address area lock application callback. The function name is configurable.

**LockNotification>** d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

<span id="page-64-1"></span>**8.7 Service Interfaces**

c*[\(SRS\\_MemHwAb\\_14055\)](#page-15-8)*

<span id="page-64-2"></span>**[SWS\_MemAcc\_10032]**{DRAFT} **Definition of configurable interface <Application**

65 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-65-0"></span>**9 Sequence Diagrams**

Upper Layer

loop Result Polling

<span id="page-65-1"></span>**9.1 Job Handling with Result Polling**

loop Sector

MemAcc\_GetJobStatus()

MemAcc\_GetJobStatus()

MemAcc\_MainFunction()

**Figure 9.1: Job Handling with Result Polling**

66 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAcc\_MainFunction()

MemAcc\_GetJobResult()

MemAcc\_GetJobResult()

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

«module» :MemAcc

AUTOSAR CP R23-11

«module» :Mem

Mem\_GetJobResult()

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_GetJobResult()

Mem\_30\_DFls\_Init()

Mem\_30\_DFls\_Init()

Mem\_30\_PFls\_Init()

Mem\_30\_PFls\_Init()

Mem\_GetJobResult()

<span id="page-66-0"></span>**9.2 Job Handling with Job End Notification**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

loop Sector

<UpperLayer>\_JobEndNotification()

<span id="page-66-1"></span>**9.3 Mem Driver Initialization by MemAcc**

MemAcc\_Init()

<span id="page-66-2"></span>MemAcc\_Init()

«module» :EcuM

<UpperLayer>\_JobEndNotification()

MemAcc\_MainFunction()

**Figure 9.2: Job Handling with Job End Notification**

«module» :MemAcc

**Figure 9.3: Mem Driver Initialization by MemAcc**

67 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAcc\_MainFunction()

«module» :MemAcc

Upper Layer

AUTOSAR CP R23-11

«module» :Mem

<span id="page-67-0"></span>**9.4 Mem Driver Initialization by EcuM**

<span id="page-67-1"></span>MemAcc\_Init()

MemAcc\_Init()

«module» :EcuM

«module» :MemAcc

Mem\_30\_PFls\_Init()

Mem\_30\_PFls\_Init()

Mem\_30\_DFls\_Init()

**Figure 9.4: Mem Driver initialization by EcuM**

68 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Mem\_30\_DFls\_Init()

AUTOSAR CP R23-11

<span id="page-68-0"></span>**9.5 Mem Driver Scheduling by MemAcc**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

MemAcc\_GetJobStatus()

MemAcc\_GetJobStatus()

«module» :MemAcc

loop Sector

MemAcc\_MainFunction()

MemAcc\_MainFunction()

<span id="page-68-1"></span>**Figure 9.5: Mem Driver Scheduling by MemAcc**

69 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Mem\_MainFunction()

Mem\_GetJobResult()

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

Upper Layer

loop Result Polling

AUTOSAR CP R23-11

<span id="page-69-0"></span>**9.6 Mem Driver Scheduling by SchM**

loop Sector

MemAcc\_GetJobStatus()

MemAcc\_GetJobStatus()

MemAcc\_MainFunction()

<span id="page-69-1"></span>**Figure 9.6: Mem Driver Scheduling by SchM**

70 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

«module» :MemAcc

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

Mem\_GetJobResult()

Mem\_GetJobResult()

Upper Layer

loop Result Polling

AUTOSAR CP R23-11

«module» :MemAcc

Read()

Read()

<span id="page-70-1"></span>**Figure 9.7: Example Lock/Unlock Sequence**

71 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-70-0"></span>**9.7 Generic Lock Sequence**

MemAcc\_ReleasetLock()

MemAcc\_ReleasetLock()

<ApplicationLockNotification>()

MemAcc\_RequestLock()

Upper Layer

AUTOSAR CP R23-11

Memory

<span id="page-71-0"></span>**10 Configuration Specification**

<span id="page-71-1"></span>**10.1 How to Read this Chapter**

MemAcc.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-71-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-71-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

72 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

intend to leave chapter [10.1](#page-71-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-82-0) specifies published information of the module MemAcc.

<span id="page-71-2"></span>**10.2 Containers and Configuration Parameters**

of the parameters describe chapter [7](#page-16-0) and chapter [8.](#page-26-0)

upperMultiplicity = 1 MemAccUseMemFuncPtrTable:

+parameter

+parameter

+parameter

MemAccDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

MemAccPublicCddHeaderFile: EcucStringParamDef maxLength = 32 minLength = 1 lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-72-1"></span>multiple users in order to avoid conflicts with this shared memory resource. The module abstracts from the memory device specific addressing scheme and

parameters for the MemAcc module.

An AddressArea is a logical area of memory. Upper layers only use logical addresses to access the address area. It is the job of MemAcc to map between logical and physical addresses. An AddressArea contains SubAddressAreas and each SubAddress Area is part of a physically continuous memory area (sector

provides a logical addressing scheme to the upper layer.

<span id="page-72-0"></span>**10.2.1 MemAcc**

MemAcc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

MemAccGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

+parameter

**Figure 10.1: MemAcc**

**Description** The MemAcc (Memory Access module) coordinates the memory access by

[MemAccAddressAreaConfiguration](#page-77-1) 1..65535 This container includes the configuration of AddressArea specific

batch).

73 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

[MemAccGeneral](#page-73-1) 1 General configuration parameters of the MemAcc.

+parameter

+parameter

+container

**Module Name** MemAcc

**Post-Build Variant Support** false

**Included Containers**

**SWS Item [ECUC\_MemAcc\_00001]**

+container

AUTOSAR CP R23-11

MemAccMainFunctionPeriod: EcucFloatParamDef min = 0.0001 max = 1.0 defaultValue = 0.005 lowerMultiplicity = 1 upperMultiplicity = 1

> MemAccCompareApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1

MemAcc64BitSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item [ECUC\_MemAcc\_00002]**

**SWS Item [ECUC\_MemAcc\_00024] Parameter Name** MemAcc64BitSupport **Parent Container** [MemAccGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_MemAcc\_00006] Parameter Name** MemAccCompareApi **Parent Container** [MemAccGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_MemAcc\_00005] Parameter Name** MemAccDevErrorDetect **Parent Container** [MemAccGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**Description** General configuration parameters of the MemAcc.

**Description** If this option is selected, the address type shall be implemented in 64Bit.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-73-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

74 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Description** Switches the development error detection and notification on or off.

**Description** This parameter enables/disables the function MemAcc\_Compare().

<span id="page-73-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This function allows to compare data stored in a buffer with data stored in memory.

**Container Name** MemAccGeneral **Parent Container** [MemAcc](#page-72-1)

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_MemAcc\_00004] Parameter Name** MemAccMainFunctionPeriod

**Description** This value specifies the fixed call cycle for MemAcc\_MainFunction().

**Tags:** atp.Status=draft

triggered directly by MemAcc at this fixed call cycle.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines if the Mem driver functions are called using the Mem function

5

75 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

<span id="page-74-0"></span>pointer table API. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Description** Defines header files for callback functions which shall be included in case of CDDs.

Range of characters is 1.. 32.

Additionally, if a job is ongoing on a Mem, the underlying Mem\_MainFunction will be

MemAcc does not depend on a fixed cycle time; in can be triggered at arbitrary rates.

**Parent Container** [MemAccGeneral](#page-73-1)

**Type** EcucFloatParamDef

**Range** [1E-4 .. 1] **Default value** 0.005 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [MemAccGeneral](#page-73-1)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [MemAccGeneral](#page-73-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**SWS Item [ECUC\_MemAcc\_00007] Parameter Name** MemAccUseMemFuncPtrTable

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_MemAcc\_00028] Parameter Name** MemAccPublicCddHeaderFile

**Multiplicity** 1

**Value Configuration Class**

4

76 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Link time** –

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**Pre-compile time** X All Variants

MemAccAddressAreaPriority: EcucIntegerParamDef

MemAccBufferAlignmentValue: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+destination

+literal

+literal

+literal

+parameter

upperMultiplicity = 1 MemAccUseWriteBurst:

<span id="page-76-0"></span>**10.2.2 MemAccAddressAreaConfiguration**

+parameter

+parameter

MemAccAddressAreaId: EcucIntegerParamDef

> MemAccNumberOfSectors: EcucIntegerParamDef

MemAccSectorOffset: EcucIntegerParamDef

MemAccMemNamePrefix: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

MemAccSectorBatchRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> MemAccMemInvocation: EcucEnumerationParamDef defaultValue = DIRECT\_STATIC lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.2: MemAccAddressAreaConfiguration**

77 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

min = 1 max = 4294967295 defaultValue = 1 lowerMultiplicity = 1 upperMultiplicity = 1

MemAccJobEndNotificationName: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

MemAccUseEraseBurst: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

MemAcc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+container

MemAccSubAddressAreaConfiguration: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 65536

+subContainer

AUTOSAR CP R23-11

MemAccLogicalStartAddress: EcucIntegerParamDef

max = 18446744073709551615

min = 0

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

MemAccNumberOfEraseRetries: EcucIntegerParamDef

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1 MemAccNumberOfWriteRetries: EcucIntegerParamDef

MemSectorBatch: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Mem)

DIRECT\_STATIC: EcucEnumerationLiteralDef

INDIRECT\_STATIC: EcucEnumerationLiteralDef

INDIRECT\_DYNAMIC: EcucEnumerationLiteralDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_MemAcc\_00010]**

**SWS Item [ECUC\_MemAcc\_00011] Parameter Name** MemAccAddressAreaId

**Parent Container** [MemAccAddressAreaConfiguration](#page-77-1)

**Parent Container** [MemAcc](#page-72-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_MemAcc\_00012] Parameter Name** MemAccAddressAreaPriority **Parent Container** [MemAccAddressAreaConfiguration](#page-77-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** MemAccAddressAreaConfiguration

<span id="page-77-1"></span>MemAcc module.

**Description** This container includes the configuration of AddressArea specific parameters for the

**Link time** –

**Description** This value specifies a unique identifier which is used to reference to an AddressArea.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-77-0"></span>**Post-build time** –

**Link time** –

78 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Description** This value specifies the priority of an AddressArea compared to other AddressAreas (0 = lowest priority, 65535 = highest priority).

several AddressAreas with the same logical addresses.

**Pre-compile time** X All Variants

An AddressArea is a logical area of memory. Upper layers only use logical addresses to access the address area. It is the job of MemAcc to map between logical and physical addresses. An AddressArea contains SubAddressAreas and each Sub AddressArea is part of a physically continuous memory area (sector batch).

This identifier is used as parameter for MemAcc jobs in order to distinguish between

For each AddressArea only one job can be processed at a time. MemAcc processes the jobs priority based. In case a job with a higher priority is requested by an upper layer, the lower priority jobs are suspended until the higher priority job is completed.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_MemAcc\_00025] Parameter Name** MemAccBufferAlignmentValue **Parent Container** [MemAccAddressAreaConfiguration](#page-77-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

[Configuration](#page-78-3)

[MemAccSubAddressArea](#page-78-3)

**SWS Item [ECUC\_MemAcc\_00027] Parameter Name** MemAccJobEndNotificationName **Parent Container** [MemAccAddressAreaConfiguration](#page-77-1)

**Type** EcucFunctionNameDef

**Container Name Multiplicity Scope / Dependency**

<span id="page-78-0"></span>**10.2.3 MemAccSubAddressAreaConfiguration**

**Container Name** MemAccSubAddressAreaConfiguration **Parent Container** [MemAccAddressAreaConfiguration](#page-77-1)

memory.

**SWS Item [ECUC\_MemAcc\_00013]**

**Post-Build Variant Multiplicity** true

**Description** Buffer alignment value inherited by MemAcc upper layer modules. The value must be a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-78-1"></span>parameter is left empty, no job end notification is triggered and the upper layer module

1..65536 This container includes the configuration parameters for a physically continuous area of memory.

**Link time** –

**Post-build time** –

**Description** Job end notification function which is called after MemAcc job completion. If this

**Link time** –

**Post-build time** –

**Description** This container includes the configuration parameters for a physically continuous area of

<span id="page-78-3"></span>5

79 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

needs to poll the job results.

<span id="page-78-2"></span>multiple of MinReadSize.

4

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-79-0"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-79-1"></span>DIRECT\_STATIC Mem driver is linked with application. Mem

INDIRECT\_DYNAMIC Mem driver is linked as a separate binary and is

INDIRECT\_STATIC Mem driver is linked with application. MemAcc

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

80 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

service functions are directly called by MemAcc. Mem\_Init is called by EcuM and Mem\_Main

dynamically activated. MemAcc will use Mem driver header table to invoke Mem service functions. Call of Mem\_Init and Mem\_Main

will use Mem driver header table to invoke Mem service functions. Call of Mem\_Init and Mem\_ MainFunction is handled by MemAcc.

Function is triggered by SchM.

Function is handled by MemAcc.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Description** This value specifies the logical start address of the SubAddressArea.

**Link time** –

**Description** Defines how the Mem driver services are accessed and how the Mem driver is scheduled and activated/initialized.

**Tags:** atp.Status=draft

**Configuration Parameters**

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_MemAcc\_00026] Parameter Name** MemAccMemInvocation

**Type** EcucEnumerationParamDef

**Default value** [DIRECT\\_STATIC](#page-79-1)

**Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**Value Configuration Class**

**SWS Item [ECUC\_MemAcc\_00015] Parameter Name** MemAccLogicalStartAddress

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**SWS Item [ECUC\_MemAcc\_00017] Parameter Name** MemAccMemNamePrefix

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** true

**SWS Item [ECUC\_MemAcc\_00014] Parameter Name** MemAccNumberOfSectors

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**SWS Item [ECUC\_MemAcc\_00021] Parameter Name** MemAccNumberOfEraseRetries **Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**Description** Depending on the MemAccUseMemFuncPtrTable configuration, this prefix is either

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-80-0"></span>0: No retry, a failed job will be aborted immediately > 0: Retry the number of times before aborting the job.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

**Description** This value specifies the number of physical sectors of the SubAddressArea.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

81 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Tags:** atp.Status=draft

**Description** This value specifies the number of retries of a failed erase job.

**Tags:** atp.Status=draft

used to reference the Mem driver header structure or the according Mem API function.

<span id="page-81-1"></span>4

0: No retry, a failed job will be aborted immediately > 0: Retry the number of times before aborting the job.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Area should not start with the first sector of the referenced MemSectorBatch.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

**Description** This value specifies the sector offset of the SubAddressArea in case the SubAddress

**Link time** –

**Description** This parameter enables erase bursting for the related sub address area.

<span id="page-81-0"></span>5

82 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Description** This value specifies the number of retries of a failed write job.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_MemAcc\_00018] Parameter Name** MemAccUseEraseBurst

**Type** EcucBooleanParamDef

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**Value Configuration Class**

**SWS Item [ECUC\_MemAcc\_00016] Parameter Name** MemAccSectorOffset

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**SWS Item [ECUC\_MemAcc\_00020] Parameter Name** MemAccNumberOfWriteRetries **Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**Type** EcucIntegerParamDef

4

**Link time** –

**Description** This parameter enables write bursting for the related sub address area.

**Link time** –

**Link time** –

For details, refer to the section 10.3 "Published Information" in [\[2,](#page-10-4) SWS BSW General].

83 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**Description** Reference to MemSectorBatch mapped to the SubAddressArea.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-82-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-82-0"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_MemAcc\_00019] Parameter Name** MemAccUseWriteBurst

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_MemAcc\_00023] Parameter Name** MemAccSectorBatchRef

**Type** Reference to MemSectorBatch

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**Parent Container** [MemAccSubAddressAreaConfiguration](#page-78-3)

**Value Configuration Class**

<span id="page-83-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

<span id="page-83-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-83-3"></span>**A.1.2 Changed Specification Items in R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_MemAcc\\_-](#page-24-4)

[\[SWS\\_MemAcc\\_-](#page-24-5)

[\[SWS\\_MemAcc\\_-](#page-24-6)

[\[SWS\\_MemAcc\\_-](#page-23-6)

[\[SWS\\_MemAcc\\_-](#page-24-3)

[\[SWS\\_MemAcc\\_-](#page-20-2)

[\[SWS\\_MemAcc\\_-](#page-46-1)

[\[SWS\\_MemAcc\\_-](#page-47-2)

[\[SWS\\_MemAcc\\_-](#page-52-1)

[\[SWS\\_MemAcc\\_-](#page-55-2)

[\[SWS\\_MemAcc\\_-](#page-57-1)

[\[SWS\\_MemAcc\\_-](#page-21-3)

[\[SWS\\_MemAcc\\_-](#page-20-3)

[\[SWS\\_MemAcc\\_-](#page-20-4)

[00003\]](#page-23-6)

[00004\]](#page-24-3)

[00021\]](#page-20-2)

[00037\]](#page-46-1)

[00042\]](#page-47-2)

[00046\]](#page-52-1)

[00060\]](#page-55-2)

[00064\]](#page-57-1)

[00101\]](#page-21-3)

[00105\]](#page-20-3)

[00106\]](#page-20-4)

[00125\]](#page-24-4)

[00126\]](#page-24-5)

[00127\]](#page-24-6)

<span id="page-83-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Specification Items in R23-11**

5

84 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

4

Definition of datatype MemAcc\_MemoryInfoType

Definition of datatype MemAcc\_JobInfoType

Definition of API function MemAcc\_GetJobInfo

Definition of API function MemAcc\_Read

Definition of API function MemAcc\_Write

Definition of API function MemAcc\_Compare

Definition of API function MemAcc\_BlankCheck

Definition of API function MemAcc\_HwSpecificService

Definition of imported datatypes of module MemAcc

Definition of datatype MemAcc\_MemJobResultType

**Table A.2: Changed Specification Items in R23-11**

85 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

Definition of datatype MemAcc\_JobResultType

**Number Heading**

[\[SWS\\_MemAcc\\_-](#page-20-5)

[\[SWS\\_MemAcc\\_-](#page-20-6)

[\[SWS\\_MemAcc\\_-](#page-20-7)

[\[SWS\\_MemAcc\\_-](#page-20-8)

[\[SWS\\_MemAcc\\_-](#page-56-4)

[\[SWS\\_MemAcc\\_-](#page-46-4)

[\[SWS\\_MemAcc\\_-](#page-29-3)

[\[SWS\\_MemAcc\\_-](#page-30-1)

[\[SWS\\_MemAcc\\_-](#page-47-4)

[\[SWS\\_MemAcc\\_-](#page-51-4)

[\[SWS\\_MemAcc\\_-](#page-52-4)

[\[SWS\\_MemAcc\\_-](#page-54-5)

[\[SWS\\_MemAcc\\_-](#page-56-3)

[\[SWS\\_MemAcc\\_-](#page-57-3)

[\[SWS\\_MemAcc\\_-](#page-26-5)

[\[SWS\\_MemAcc\\_-](#page-27-4)

[\[SWS\\_MemAcc\\_-](#page-34-3)

<span id="page-84-0"></span>**A.1.3 Deleted Specification Items in R23-11**

[00107\]](#page-20-5)

[00108\]](#page-20-6)

[00109\]](#page-20-7)

[00112\]](#page-20-8)

[00114\]](#page-56-4)

[00120\]](#page-46-4)

[10012\]](#page-29-3)

[10013\]](#page-30-1)

[10022\]](#page-47-4)

[10023\]](#page-51-4)

[10024\]](#page-52-4)

[10026\]](#page-54-5)

[10027\]](#page-56-3)

[10028\]](#page-57-3)

[10037\]](#page-26-5)

[10039\]](#page-27-4)

[91016\]](#page-34-3)

none

<span id="page-85-0"></span>**A.2 Traceable item history of this document according to**

[\[SWS\\_MemAcc\\_00005\]](#page-23-8) [\[SWS\\_MemAcc\\_00046\]](#page-52-1) [\[SWS\\_MemAcc\\_00051\]](#page-53-3) [\[SWS\\_-](#page-54-2) [MemAcc\\_00055\]](#page-54-2) [\[SWS\\_MemAcc\\_00100\]](#page-23-4) [\[SWS\\_MemAcc\\_10000\]](#page-26-7) [\[SWS\\_MemAcc\\_-](#page-26-6) [10001\]](#page-26-6) [\[SWS\\_MemAcc\\_10002\]](#page-27-3) [\[SWS\\_MemAcc\\_10004\]](#page-27-5) [\[SWS\\_MemAcc\\_10007\]](#page-29-2) [\[SWS\\_MemAcc\\_10008\]](#page-34-5) [\[SWS\\_MemAcc\\_10009\]](#page-28-2) [\[SWS\\_MemAcc\\_10010\]](#page-31-2) [\[SWS\\_-](#page-28-3) [MemAcc\\_10011\]](#page-28-3) [\[SWS\\_MemAcc\\_10012\]](#page-29-3) [\[SWS\\_MemAcc\\_10013\]](#page-30-1) [\[SWS\\_MemAcc\\_-](#page-31-3) [10014\]](#page-31-3) [\[SWS\\_MemAcc\\_10028\]](#page-57-3) [\[SWS\\_MemAcc\\_10029\]](#page-63-4) [\[SWS\\_MemAcc\\_10032\]](#page-64-2) [\[SWS\\_MemAcc\\_10038\]](#page-25-6) [\[SWS\\_MemAcc\\_10039\]](#page-27-4) [\[SWS\\_MemAcc\\_10040\]](#page-44-6) [\[SWS\\_-](#page-42-2) [MemAcc\\_10041\]](#page-42-2) [\[SWS\\_MemAcc\\_91000\]](#page-35-2) [\[SWS\\_MemAcc\\_91001\]](#page-41-5) [\[SWS\\_MemAcc\\_-](#page-36-2) [91002\]](#page-36-2) [\[SWS\\_MemAcc\\_91003\]](#page-38-2) [\[SWS\\_MemAcc\\_91004\]](#page-38-3) [\[SWS\\_MemAcc\\_91005\]](#page-39-1) [\[SWS\\_MemAcc\\_91006\]](#page-37-2) [\[SWS\\_MemAcc\\_91007\]](#page-40-2) [\[SWS\\_MemAcc\\_91008\]](#page-36-3) [\[SWS\\_-](#page-37-3) [MemAcc\\_91009\]](#page-37-3) [\[SWS\\_MemAcc\\_91010\]](#page-40-3) [\[SWS\\_MemAcc\\_91011\]](#page-33-4) [\[SWS\\_MemAcc\\_-](#page-33-3) [91012\]](#page-33-3) [\[SWS\\_MemAcc\\_91013\]](#page-32-1) [\[SWS\\_MemAcc\\_91014\]](#page-34-4) [\[SWS\\_MemAcc\\_91016\]](#page-34-3)

86 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

**AUTOSAR Release R22-11**

<span id="page-85-1"></span>**A.2.1 Added Specification Items in R22-11**

<span id="page-85-2"></span>**A.2.2 Changed Specification Items in R22-11**

[\[SWS\\_MemAcc\\_91018\]](#page-35-3) [\[SWS\\_MemAcc\\_91020\]](#page-33-5)

<span id="page-85-3"></span>**A.2.3 Deleted Specification Items in R22-11**

[\[SWS\\_MemAcc\\_00124\]](#page-45-2)

none

<span id="page-86-0"></span>**B Not applicable requirements**

87 of 87 Document ID 1017: AUTOSAR\_CP\_SWS\_MemoryAccess

No content.