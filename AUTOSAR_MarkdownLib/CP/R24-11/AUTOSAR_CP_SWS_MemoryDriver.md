**Document Title** Specification of Memory Driver

**Document Change History**

• Removed all draft markings

• Added MemUseFuncPtrTable,

• Minor corrections and bugfixes

• Additional DET checks added

• Minor corrections and bugfixes

• Fixed inconsistencies

• Editorial changes

• Initial release

1 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

MemNamePrefix and MemInvocation

• Renamed MEM\_JOB\_PENDING into MEM\_E\_JOB\_PENDING for DET errors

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

**Document Identification No** 1018

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related Documentation](#page-8-0) 9

[4 Constraints and Assumptions](#page-9-0) 10

[5 Dependencies to Other Modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional Specification](#page-14-0) 15

3 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

[7.1 Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Key Aspects](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Functional Elements](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Job Management](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1.1 Job Status/Job Results](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [7.2.1.2 Job Suspend/Resume](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [7.2.2 Hardware Specific Services](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Multi Memory Device Instance Support](#page-17-1) . . . . . . . . . . . . . 18 [7.2.4 Dynamic Driver Activation](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [7.2.5 Service Invocation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.5.1 Direct Invocation](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [7.2.5.2 Indirect Invocation](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [7.2.6 Binary Image Format](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.6.1 Header](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.6.2 Service Function Pointer Table](#page-22-0) . . . . . . . . . . . . . 23 [7.2.6.3 Delimiter](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.7 Optional Services](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3 Module Handling](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1 Initialization](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2 Scheduling](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.3 ECC Handling](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4 General Design Rules](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.1 Address Alignment](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26

[5.1 SPI Driver](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Physical Segmentation](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Input Documents & Related Standards and Norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related Specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 General Limitations](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.2 Implementation Limitations](#page-9-3) . . . . . . . . . . . . . . . . . . . . 10 [4.1.3 Memory Test Capabilities](#page-9-4) . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to Car Domains](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.4.2 64-Bit Support](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5 Error Classification](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.1 Development Errors](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.2 Runtime Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.3 Production Errors](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.4 Extended Production Errors](#page-26-4) . . . . . . . . . . . . . . . . . . . . 27

[8 API Specification](#page-27-0) 28

[8.1 Imported Types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Type Definitions](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.1 Mem\\_AddressType](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.2 Mem\\_ConfigType](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.3 Mem\\_DataType](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.4 Mem\\_InstanceIdType](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.5 Mem\\_LengthType](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.6 Mem\\_HwServiceIdType](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . 30 [8.3 Function Definitions](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1 Synchronous Functions](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1.1 Mem\\_Init](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1.2 Mem\\_DeInit](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.1.3 Mem\\_GetVersionInfo](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [8.3.1.4 Mem\\_GetJobResult](#page-32-1) . . . . . . . . . . . . . . . . . . . 33 [8.3.1.5 Mem\\_Suspend](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.1.6 Mem\\_Resume](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.1.7 Mem\\_PropagateError](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [8.3.2 Asynchronous Functions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.3.2.1 Mem\\_Read](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.2.2 Mem\\_Write](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.2.3 Mem\\_Erase](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.2.4 Mem\\_BlankCheck](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [8.3.2.5 Mem\\_HwSpecificService](#page-42-0) . . . . . . . . . . . . . . . . 43

[8.4 Callback Notifications](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.5 Scheduled Functions](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.5.1 Mem\\_MainFunction](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6 Expected Interfaces](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.1 Mandatory Interfaces](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.2 Optional Interfaces](#page-44-4) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.3 Configurable Interfaces](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46

[9 Sequence Diagrams](#page-46-0) 47

[10 Configuration Specification](#page-48-0) 49

4 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

[9.1 Hardware Specific Error Handling](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . 47 [9.2 ECC Handling Example Sequence](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48

[10.1 How to Read this Chapter](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2 Containers and Configuration Parameters](#page-48-2) . . . . . . . . . . . . . . . . . 49 [10.2.1 Mem](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[10.2.2 MemInstance](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.3 Published Information](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[lease R24-11](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [A.1.1 Added Specification Items in R24-11](#page-63-2) . . . . . . . . . . . . . . . 64 [A.1.2 Changed Specification Items in R24-11](#page-63-3) . . . . . . . . . . . . . 64 [A.1.3 Deleted Specification Items in R24-11](#page-63-4) . . . . . . . . . . . . . . 64

[lease R23-11](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [A.2.1 Added Specification Items in R23-11](#page-64-1) . . . . . . . . . . . . . . . 65 [A.2.2 Changed Specification Items in R23-11](#page-64-2) . . . . . . . . . . . . . 65 [A.2.3 Deleted Specification Items in R23-11](#page-64-3) . . . . . . . . . . . . . . 65

[A Change history of AUTOSAR traceable items](#page-63-0) 64

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-63-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-64-0)

[B Not applicable requirements](#page-65-0) 66

5 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-5-0"></span>**1 Introduction and Functional Overview**

EEPROM, phase change memory (PCM) and ferro electric RAM.

ground OTA software update which require code memory access.

AUTOSAR Basic Software module Memory Driver (Mem).

devices like reading, writing, erasing and blank checking.

e.g. via a serial peripheral interface.

NVM

FEE EA

upper layers:

This specification describes the functionality, API and the configuration for the

The Memory Driver provides the basic services for accessing different kinds of memory

Although flash memory is still the most common non-volatile memory technology, the Memory Driver specification considers all relevant memory device technologies like

To harmonize the memory access for the upper layers, the Memory Driver specification also covers access of RAM. Aside from microcontroller internal memory devices, the Memory Device specification can also be applied to external memory devices attached,

In contrast to the Flash and EEPROM Driver specification, the Memory Driver specification explicitly covers also code memory access to support new use cases like back-

Figure [1.1](#page-5-1) shows an example architectural overview with different Memory Drivers and

MEMACC

MEM\_DFLS MEM\_EEP MEM\_PFLS MEM\_EXFLS

<span id="page-5-1"></span>**Figure 1.1: MemAcc Architecture Example**

6 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

MEMIF BNDM OTA Client

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

ECC Error Correction Code

ABI Application Binary Interface BndM Bulk Non-Volatile Data Manager

**Abbreviation / Acronym Description**

**Terms Description**

Memory Device Group of banks

Bank Group of sector batches

area.

Sector Smallest erasable memory unit (in bytes)

Sector Batch Aggregation of sectors with uniform size

Sector Burst Aggregation of sectors for improved erase performance

Sub Address Area Contiguous memory area in the logical address space mapped

7 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

The glossary below includes acronyms and abbreviations relevant to the Mem driver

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

<span id="page-7-1"></span>Sector Bank Device

Sector Batch

**Terms Description**

<span id="page-7-0"></span>**2.1 Physical Segmentation**

terms:

Byte/Word

Page

Write Page Smallest writeable unit of a memory device (in bytes)

Figure [2.1](#page-7-1) gives an overview of the physical segmentation and the according technical

**Figure 2.1: Overview of Physical Segmentation**

8 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

Page Burst

<span id="page-8-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-6"></span>[4] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_CP\_RS\_BSWGeneral

General], which is also valid for Mem driver.

<span id="page-8-2"></span>**3.2 Related Specification**

quired specification for Mem driver.

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

<span id="page-8-5"></span>[3] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_RS\_MemoryHWAbstractionLayer

<span id="page-8-7"></span>[5] General Requirements on Basic Software Modules

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-9-0"></span>**4 Constraints and Assumptions**

The following constraints apply for the Mem driver:

sectors/sector bursts for flash memory.

i.e. pages and sectors for flash memory.

Access Module.

cation.

<span id="page-9-1"></span>**4.1 Limitations**

<span id="page-9-2"></span>**4.1.1 General Limitations**

<span id="page-9-3"></span>**4.1.2 Implementation Limitations**

not use any internal buffers.

<span id="page-9-4"></span>**4.1.3 Memory Test Capabilities**

checksums, redundant storage, etc.).

overhead for 32-Bit microcontroller.

• The Mem driver only works on physical segments, i.e. pages/page bursts and

• The Mem driver expects any requests to be aligned to the physical segmentation,

Due to this constraints, Mem drivers can only be used in combination with the Memory

Block based memory devices like NAND flash devices are out of scope of this specifi-

• The Mem driver does not provide any strategy for write accesses smaller than the physical segmentation, i.e. pages and sectors for flash memory since it does

• The Mem driver does not provide mechanisms for providing data integrity (e.g.

• The size of Mem driver service requests is limited to 32-Bits to avoid a resource

The Mem driver does not provide any general APIs for performing background memory tests since the memory test capabilities are very hardware dependent. To implement memory tests, the Mem driver's hardware specific request service API can be used.

10 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

The following implementation limitations apply for the Mem driver:

<span id="page-10-0"></span>**4.2 Applicability to Car Domains**

either store data or perform a software update.

The Mem driver can be used in any domain application that needs memory access to

11 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-11-0"></span>**5 Dependencies to Other Modules**

Mem driver uses an existing MCAL SPI handler/driver.

Typically, external memory devices are connected via a serial bus like SPI (serial peripheral interface). To access such devices, a driver for the SPI peripheral in the microcontroller is needed to access the external memory device. Depending on the implementation of the Mem driver, the SPI driver might be part of the Mem driver or the

12 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-11-1"></span>**5.1 SPI Driver**

<span id="page-12-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

the BSW in a hardware independent and a hardware dependent layer

version and identification information

pre-processor check of the versions of all imported include files

Modules shall provide configuration rules and constraints to enable

inside the Basic Software Modules shall be compatible with the strategy

Modules shall check passed API

<span id="page-12-8"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Mem\\_00052\]](#page-26-5)

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous

MemAcc module shall allow the configuration of the priority for different logical address areas

Mem driver shall be statically

MemAcc module and Mem driver shall provide an interface for

5

13 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-12-6"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

<span id="page-12-12"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-12-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-12-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-1"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-12-10"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

operation

configurable

initialization

<span id="page-12-9"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-12-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-13"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-11"></span>**[SRS\_MemHwAb\_-**

**14031]**

**14034]**

**14036]**

**14037]**

<span id="page-12-5"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

plausibility checks

used in the system

parameters for validity

The following tables reference the requirements specified in [\[3\]](#page-8-5), [\[4\]](#page-8-6), [\[5\]](#page-8-7) and [\[2\]](#page-8-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_Mem\\_00088\]](#page-25-3)

[\[SWS\\_Mem\\_10009\]](#page-32-2)

[\[SWS\\_Mem\\_00033\]](#page-25-4)

[\[SWS\\_Mem\\_00033\]](#page-25-4)

[\[SWS\\_Mem\\_00066\]](#page-15-1)

[\[SWS\\_Mem\\_10000\]](#page-28-2)

[\[SWS\\_Mem\\_10022\]](#page-44-5)

[\[SWS\\_Mem\\_00035\]](#page-25-5)

[\[SWS\\_Mem\\_10018\]](#page-31-2)

[\[SWS\\_Mem\\_00002\]](#page-32-3) [\[SWS\\_Mem\\_00004\]](#page-37-0) [\[SWS\\_Mem\\_00005\]](#page-37-1) [\[SWS\\_Mem\\_00006\]](#page-37-2) [\[SWS\\_Mem\\_00007\]](#page-37-3) [\[SWS\\_Mem\\_00009\]](#page-38-1) [\[SWS\\_Mem\\_00010\]](#page-38-2) [\[SWS\\_Mem\\_00011\]](#page-39-1) [\[SWS\\_Mem\\_00012\]](#page-39-2) [\[SWS\\_Mem\\_00013\]](#page-39-3) [\[SWS\\_Mem\\_00015\]](#page-40-0) [\[SWS\\_Mem\\_00016\]](#page-40-1) [\[SWS\\_Mem\\_00017\]](#page-40-2) [\[SWS\\_Mem\\_00018\]](#page-40-3) [\[SWS\\_Mem\\_00020\]](#page-36-2) [\[SWS\\_Mem\\_00022\]](#page-41-1) [\[SWS\\_Mem\\_00023\]](#page-41-2) [\[SWS\\_Mem\\_00024\]](#page-42-1) [\[SWS\\_Mem\\_00025\]](#page-42-2) [\[SWS\\_Mem\\_00026\]](#page-43-1) [\[SWS\\_Mem\\_00027\]](#page-43-2) [\[SWS\\_Mem\\_00033\]](#page-25-4) [\[SWS\\_Mem\\_00072\]](#page-37-4) [\[SWS\\_Mem\\_00090\]](#page-33-1) [\[SWS\\_Mem\\_00091\]](#page-34-1) [\[SWS\\_Mem\\_00092\]](#page-35-1)

[\[SWS\\_Mem\\_10020\]](#page-27-4) [\[SWS\\_Mem\\_10021\]](#page-45-1)

[\[SWS\\_Mem\\_00079\]](#page-31-1) [\[SWS\\_Mem\\_00080\]](#page-34-2) [\[SWS\\_Mem\\_00081\]](#page-35-2) [\[SWS\\_Mem\\_00082\]](#page-16-1) [\[SWS\\_Mem\\_00083\]](#page-34-3) [\[SWS\\_Mem\\_00084\]](#page-35-3)

[\[SWS\\_Mem\\_10024\]](#page-33-2) [\[SWS\\_Mem\\_10025\]](#page-34-4)

[\[SWS\\_Mem\\_00001\]](#page-30-3) [\[SWS\\_Mem\\_10008\]](#page-30-4)

[\[SWS\\_Mem\\_10010\]](#page-44-6) [\[SWS\\_Mem\\_10012\]](#page-36-3) [\[SWS\\_Mem\\_10013\]](#page-38-3) [\[SWS\\_Mem\\_10014\]](#page-39-4) [\[SWS\\_Mem\\_10016\]](#page-41-3) [\[SWS\\_Mem\\_10017\]](#page-42-3)

[\[SWS\\_Mem\\_00070\]](#page-24-5) [\[SWS\\_Mem\\_10012\]](#page-36-3) [\[SWS\\_Mem\\_10013\]](#page-38-3) [\[SWS\\_Mem\\_10014\]](#page-39-4) [\[SWS\\_Mem\\_10016\]](#page-41-3) [\[SWS\\_Mem\\_10017\]](#page-42-3)

[\[SWS\\_Mem\\_00029\]](#page-15-2) [\[SWS\\_Mem\\_00030\]](#page-15-3) [\[SWS\\_Mem\\_00031\]](#page-16-2) [\[SWS\\_Mem\\_00063\]](#page-15-4) [\[SWS\\_Mem\\_00067\]](#page-15-5) [\[SWS\\_Mem\\_00076\]](#page-16-3) [\[SWS\\_Mem\\_00077\]](#page-16-4) [\[SWS\\_Mem\\_00078\]](#page-16-5)

[\[SWS\\_Mem\\_00060\]](#page-17-3) [\[SWS\\_Mem\\_10004\]](#page-29-4)

[\[SWS\\_Mem\\_00038\]](#page-18-2) [\[SWS\\_Mem\\_00039\]](#page-18-3) [\[SWS\\_Mem\\_00040\]](#page-19-2) [\[SWS\\_Mem\\_00041\]](#page-20-1) [\[SWS\\_Mem\\_00042\]](#page-20-2) [\[SWS\\_Mem\\_00043\]](#page-21-0) [\[SWS\\_Mem\\_00044\]](#page-21-1) [\[SWS\\_Mem\\_00045\]](#page-21-2) [\[SWS\\_Mem\\_00046\]](#page-22-1) [\[SWS\\_Mem\\_00048\]](#page-23-1) [\[SWS\\_Mem\\_00051\]](#page-23-2) [\[SWS\\_Mem\\_00073\]](#page-22-2) [\[SWS\\_Mem\\_00093\]](#page-20-3) [\[SWS\\_Mem\\_00094\]](#page-21-3) [\[SWS\\_Mem\\_00095\]](#page-22-3) [\[SWS\\_Mem\\_00096\]](#page-23-3)

[\[SWS\\_Mem\\_00036\]](#page-25-6) [\[SWS\\_Mem\\_00037\]](#page-26-6) [\[SWS\\_Mem\\_10002\]](#page-27-5) [\[SWS\\_Mem\\_10007\]](#page-29-5)

[\[SWS\\_Mem\\_00038\]](#page-18-2) [\[SWS\\_Mem\\_00041\]](#page-20-1) [\[SWS\\_Mem\\_00042\]](#page-20-2) [\[SWS\\_Mem\\_00043\]](#page-21-0) [\[SWS\\_Mem\\_00044\]](#page-21-1) [\[SWS\\_Mem\\_00045\]](#page-21-2) [\[SWS\\_Mem\\_00046\]](#page-22-1) [\[SWS\\_Mem\\_00048\]](#page-23-1) [\[SWS\\_Mem\\_00051\]](#page-23-2) [\[SWS\\_Mem\\_00073\]](#page-22-2) [\[SWS\\_Mem\\_00093\]](#page-20-3) [\[SWS\\_Mem\\_00094\]](#page-21-3) [\[SWS\\_Mem\\_00095\]](#page-22-3) [\[SWS\\_Mem\\_00096\]](#page-23-3)

[\[SWS\\_Mem\\_00057\]](#page-14-5) [\[SWS\\_Mem\\_00059\]](#page-15-6)

[\[SWS\\_Mem\\_00061\]](#page-36-4) [\[SWS\\_Mem\\_10015\]](#page-35-4)

[\[SWS\\_Mem\\_00053\]](#page-17-4) [\[SWS\\_Mem\\_10017\]](#page-42-3)

[\[SWS\\_Mem\\_00087\]](#page-30-5)

[\[SWS\\_Mem\\_10011\]](#page-32-4)

[\[SWS\\_Mem\\_10026\]](#page-29-3)

[\[SWS\\_Mem\\_00001\]](#page-30-3)

4

**Requirement Description Satisfied by**

access functions

types of memory

driver activation

address range

memory drivers

activation

at one time

ECC errors

functionalities

*Initialization functions*

<span id="page-13-15"></span>**[SWS\_BSW\_00050]** Check parameters passed to

function

MemAcc module and Mem driver shall provide asynchronous memory

MemAcc module and Mem driver shall support optional services

MemAcc module and Mem driver shall provide a synchronous status

MemAcc module shall support multiple Mem drivers for different

Mem driver and shall support multiple instances of the same memory device

MemAcc module and Mem driver shall provide measures for dynamic

MemAcc module and Mem driver shall provide support for 64-Bit

MemAcc module shall provide optional support for the initialization and main function triggering of

Mem driver shall use a standard binary format for dynamic driver

Mem driver shall handle only one job

Mem driver shall provide a function to a system ECC handle to propagate

MemAcc module and Mem driver shall provide a generic function to access the hardware specific

<span id="page-13-11"></span><span id="page-13-10"></span><span id="page-13-9"></span><span id="page-13-8"></span>**[SWS\_BSW\_00101]** Module abbreviation [\[SWS\\_Mem\\_00074\]](#page-27-6) **[SWS\_BSW\_00102]** Module implementation prefix [\[SWS\\_Mem\\_00074\]](#page-27-6) **[SWS\_BSW\_00103]** General file naming convention [\[SWS\\_Mem\\_00074\]](#page-27-6) **[SWS\_BSW\_00171]** File names are non-ambiguous [\[SWS\\_Mem\\_00074\]](#page-27-6)

Mem driver shall not buffer data [\[SWS\\_Mem\\_10003\]](#page-28-3)

**Table 6.1: Requirements Tracing**

14 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-13-17"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-13"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-14"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-0"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-12"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-16"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-2"></span>**[SRS\_MemHwAb\_-**

**14038]**

**14039]**

**14040]**

**14042]**

**14043]**

**14045]**

**14046]**

**14047]**

**14049]**

**14050]**

**14051]**

**14053]**

**14056]**

<span id="page-14-0"></span>**7 Functional Specification**

<span id="page-14-1"></span>**7.1 Overview**

possible.

<span id="page-14-2"></span>**7.1.1 Key Aspects**

• Support of code memories

• Dynamic activation of Mem drivers

• Support of optional memory services

*Upstream requirements:* [SRS\\_MemHwAb\\_14050](#page-13-0)

• Multi instance support

• 64-Bit device support

<span id="page-14-3"></span>**7.2 Functional Elements**

<span id="page-14-4"></span>**7.2.1 Job Management**

<span id="page-14-5"></span>**[SWS\_Mem\_00057]**

This chapter defines the behavior of the Mem driver.

tation of the underlying memory device technology.

The API of the module is defined in chapter [8,](#page-27-0) while the configuration is defined in [10.](#page-48-0)

The Mem driver's task is the low level memory access based on the physical segmen-

The API of the Mem driver is memory device technology independent and thus provides

All high level functionality like cross-segment operations are handled by the Memory Access Module to keep the complexity and the footprint of the Mem drivers as small as

a memory device agnostic interface to the Memory Access Module upper layer.

• Harmonized, memory device agnostic upper layer interface

• Generic interface for providing memory device specific services

dA Mem driver instance shall allow only one job request at a time.c

*layer, there is no need to implement a job queue in the Mem driver.*

*Note: Since the MemAcc module takes care about the job management of the upper*

15 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-15-6"></span>**[SWS\_Mem\_00059]**

<span id="page-15-1"></span>**[SWS\_Mem\_00066]**

<span id="page-15-4"></span>**[SWS\_Mem\_00063]**

<span id="page-15-2"></span>**[SWS\_Mem\_00029]**

<span id="page-15-3"></span>**[SWS\_Mem\_00030]**

MEM\_JOB\_PENDING.c

<span id="page-15-5"></span>**[SWS\_Mem\_00067]**

MEM\_JOB\_OK.c

cessed job.c

code.c

sult.

*Upstream requirements:* [SRS\\_MemHwAb\\_14050](#page-13-0)

*Upstream requirements:* [SRS\\_BSW\\_00172](#page-12-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

within the [Mem\\_MainFunction](#page-44-7).c

abort the current job processing.c

<span id="page-15-0"></span>**7.2.1.1 Job Status/Job Results**

dIf the Mem driver is not able to process a job request, e.g. due to a pending request or due to an invalid parameter, the job request shall be rejected by an E\_NOT\_OK return

dAll job requests triggered by asynchronous Mem driver services shall be executed

dIf the memory hardware provides ECC information, the Mem driver shall check for uncorrectable ECC errors and set the job result code to MEM\_ECC\_UNCORRECTED and

The Mem driver provides the [Mem\\_GetJobResult](#page-32-5) service to retrieve the current job processing status as well as the result of the last processed job. Once a new job is processed, the result of the last processed job gets overwritten by the current status/re-

dThe Mem driver shall keep track of the job processing and the result of the last pro-

dOnce a job request is accepted, the job processing status shall be set to

dAfter a job was successfully processed, the job processing status shall be set to

16 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-16-2"></span>**[SWS\_Mem\_00031]**

to MEM\_JOB\_FAILED.c

<span id="page-16-3"></span>**[SWS\_Mem\_00076]**

<span id="page-16-4"></span>**[SWS\_Mem\_00077]**

MEM\_ECC\_CORRECTED.c

<span id="page-16-0"></span>**7.2.1.2 Job Suspend/Resume**

E\_MEM\_SERVICE\_NOT\_AVAIL.c

<span id="page-16-5"></span>**[SWS\_Mem\_00078]**

<span id="page-16-1"></span>**[SWS\_Mem\_00082]**

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

for suspending/resuming memory operations.

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-12-2)

the job result shall be set to MEM\_ECC\_UNCORRECTED.c

dIn case a pending job was not able to complete, the job processing status shall be set

dIn case the job processing was completed but the results of the last Mem job didn't meet the expected result, e.g. a blank check operation was applied on a non-blank

dIf the memory hardware supplies ECC information, the Mem driver shall check for correctable ECC errors and, in the case of correctable ECC errors, continue with the job processing. After completion of the job, the job result shall be set to

dIn case the last memory operation didn't complete due to an uncorrectable ECC error,

To reduce delays for prioritizing memory accesses, the Mem driver provides services

dIn case a memory device provides a hardware-based suspend/resume mechanism, the Mem driver shall utilize the hardware capabilities to implement the [Mem\\_Suspend](#page-33-3) and [Mem\\_Resume](#page-34-5) services. If no hardware suspend/resume support is available, the [Mem\\_Suspend](#page-33-3) and [Mem\\_Resume](#page-34-5) services shall return

*Note: For the hardware-based suspend/resume operation, it is expected, that the suspend/resume operation is completely handled by the memory hardware (no persistance of any state information needed in software, etc.) and there is no restriction regarding the intermediate operation that is issued while the device is in suspend state.*

17 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

memory area, the job result shall be set to MEM\_INCONSISTENT.c

*If the hardware does not provide such features, prioritization is only possible based on*

To support memory device specific services, Mem driver implementations can provide

Figure [9.1](#page-46-2) shows a typical use case for using a hardware specific service to implement

dAll hardware specific routines shall be accessed by the

dThe Mem driver implementation shall support multiple instances of the same memory

*Note: For the OTA software update use case, multiple memory devices of the same*

To support use cases where the Mem driver shall not be permanently available, i.e. to prevent accidental overwriting of memory areas, the Mem driver shall provide mea-

Both options require that the Mem driver is compiled as a separate binary. In case the Mem driver binary is part of the application image, the Mem driver binary image should to be encrypted, e.g. by a XOR operation and only be decrypted in RAM if the Mem

18 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*the physical memory segmentation.*

<span id="page-17-0"></span>**7.2.2 Hardware Specific Services**

a hardware specific error handling.

*Upstream requirements:* [SRS\\_MemHwAb\\_14056](#page-13-2)

<span id="page-17-1"></span>**7.2.3 Multi Memory Device Instance Support**

*Upstream requirements:* [SRS\\_MemHwAb\\_14043](#page-13-3)

*type are used to expand the memory resources.*

There are two options to support this use case:

sures that allow dynamic activation or download of Mem drivers.

• Copy/decrypt a Mem driver ROM binary image into RAM

• Download of a Mem driver binary image into RAM

<span id="page-17-2"></span>**7.2.4 Dynamic Driver Activation**

Mem\_HwSpecificService() service.c

hardware specific services.

<span id="page-17-4"></span>**[SWS\_Mem\_00053]**

<span id="page-17-3"></span>**[SWS\_Mem\_00060]**

device.c

driver shall be activated. The download or decryption operation of the Mem driver must

To provide interoperability of different Mem driver implementations, the Mem drivers need to build according to standardized binary image format. The Mem driver binary

dIf built as a separate image, the Mem driver shall be completely self contained, i.e. it

*Note: Since the Mem driver is running in a different context than it was built, it must not depend on any external functions or libraries. Therefore, the development error detection mechanisms is not available in case the Mem driver is built as a separate*

be implemented as a CDD and is not covered by this specification.

image format is defined in chapter [7.2.6.](#page-19-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-13-4)

must not call any library or any other external functions.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

• Indirect service invocation by a function pointer table

*NVM data storage want to use direct service invocation.*

dThe Mem driver shall provide two ways for the service function invocation:

*Note: Some use cases like OTA background software update might require dynamic Mem driver activation using the indirect service invocation while simple use cases like*

In case the Mem driver service functions are directly invoked, the Mem driver is linked with the application software and the Mem driver service functions are directly called

19 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-18-3"></span>**[SWS\_Mem\_00039]**

<span id="page-18-0"></span>**7.2.5 Service Invocation**

• Direct service invocation

<span id="page-18-1"></span>**7.2.5.1 Direct Invocation**

by the MemAcc module.

<span id="page-18-2"></span>**[SWS\_Mem\_00038]**

*binary.*

c

<span id="page-19-0"></span>**7.2.5.2 Indirect Invocation**

<span id="page-19-1"></span>**7.2.6 Binary Image Format**

• Service function pointer table

• Service function implementation

• Header, containing management information

Figure [7.1](#page-19-3) shows an overview of the Mem driver binary image:

scribed in chapter [7.2.4.](#page-17-2)

is split into five parts:

• Delimiter

Delimiter Delimiter Pattern

<span id="page-19-2"></span>**[SWS\_Mem\_00040]**

byte order.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14045](#page-13-4)

Header Unique ID Header Address Flags Delimiter Address

The indirect service invocation is needed for the dynamic driver activation feature de-

This chapter specifies the Mem driver binary image format. The binary image format

Header

Service Function Pointer Table

Service Implementation

<span id="page-19-3"></span>Delimiter

**Figure 7.1: Binary Image Format Overview**

dSince Mem drivers are always hardware/CPU specific, the byte order of data fields and address information within the Mem driver binary shall follow the standard CPU

20 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

Binary Image

AUTOSAR CP R24-11

Service Function Pointer Table Mem\_Init Service Function Ptr Mem\_MainFunction Service Function Ptr Mem\_GetJobResult Service Function Ptr Mem\_Read Service Function Ptr ... Mem\_HwSpecificService Function Ptr

*Note: Avoid unnecessary address/data format conversions.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

MemAcc\_AddressType (see [SWS\_MemAcc\_10000] - 32 or 64 bit).c

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

0 8 Unique ID Mem driver unique identifier - used to validate Mem driver version information, etc.

16 4/8 Header address Start address of Mem driver image header - used to verify consistency of

20/24 4/8 Delimiter address Address of Mem driver binary image delimiter pattern - used to validate if the binary is complete.

Header Binary Format

dThe unique identifier is used for unique identification of Mem drivers. The format of

21 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

the unique identifier shall follow the structure defined in [\[SWS\\_Mem\\_00094\]](#page-21-3).c

Mem driver RAM buffer/ROM image location.

8 8 Flags Flags used for additional development error detection.

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

*Name Description*

dThe header part of the Mem driver binary shall follow the structure defined in [\[SWS\\_Mem\\_00093\]](#page-20-3). The size of the address information depends on the configured

<span id="page-20-0"></span>**7.2.6.1 Header**

<span id="page-20-1"></span>**[SWS\_Mem\_00041]**

<span id="page-20-3"></span>**[SWS\_Mem\_00093]**

*Size [bytes]*

<span id="page-20-4"></span>**7.2.6.1.1 Unique ID**

<span id="page-20-2"></span>**[SWS\_Mem\_00042]**

d

c

*Offset [bytes]*

<span id="page-21-3"></span>**[SWS\_Mem\_00094]**

*Size [bytes]*

<span id="page-21-0"></span>**[SWS\_Mem\_00043]**

<span id="page-21-1"></span>**[SWS\_Mem\_00044]**

**7.2.6.1.2 Header Address**

for execution of the Mem driver.

of the Mem driver binary.c

**7.2.6.1.3 Flags**

<span id="page-21-2"></span>**[SWS\_Mem\_00045]**

for develop error checks.

d

c

*Offset [bytes]*

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

0 2 ABI version BCD-encoded Mem driver binary interface version. Any change of the

Unique ID Format

dThe header address is used for development error checks to verify the consistency of the linked Mem driver binary image with the location of the RAM buffer which is used

In case of a relocatable/position independent Mem driver binary, the header address shall be set to zero, otherwise, the header address shall hold the physical start address

dThe flag part of the Mem driver header is a bit-field which holds additional information

The format of the flag bit-field shall follow the structure defined in [\[SWS\\_Mem\\_00095\]](#page-22-3).c

22 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

interface version will also require an update of the MemAcc module.

*Name Description*

2 2 Vendor ID Standard AUTOSAR vendor identification. 4 4 Driver ID Vendor specific driver identification.

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

dThe ABI version of a Mem driver following this specification shall be 0001.c

<span id="page-22-3"></span>**[SWS\_Mem\_00095]**

*Size [bits]*

**7.2.6.1.4 Delimiter Address**

linked to the end of the Mem driver binary.

<span id="page-22-0"></span>**7.2.6.2 Service Function Pointer Table**

<span id="page-22-1"></span>**[SWS\_Mem\_00046]**

the delimiter pattern.c

<span id="page-22-2"></span>**[SWS\_Mem\_00073]**

driver service functions.

[\[SWS\\_Mem\\_00096\]](#page-23-3).c

d

c

*Offset [bits]*

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

0 1 Relocatable binary If this bit is set, the Mem driver binary is relocatable and no address

consistency checks can be done.

Flag Format

dThe delimiter address part of the Mem driver header is used for development error checks to verify that the Mem driver binary is complete by checking the delimiter pattern

In case of a relocatable/position independent Mem driver binary, the delimiter address shall be set to zero, otherwise, the delimiter address shall hold the physical address of

dThe function pointer table is a standardized structure used to reference the Mem

The format of function pointer table shall follow the structure defined in

23 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*Name Description*

1 31 Reserved Reserved by this specification - shall be 0.

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

32 32 Vendor specific Vendor specific flags.

<span id="page-23-3"></span>**[SWS\_Mem\_00096]**

d

c

<span id="page-23-1"></span>**[SWS\_Mem\_00048]**

<span id="page-23-0"></span>**7.2.6.3 Delimiter**

<span id="page-23-2"></span>**[SWS\_Mem\_00051]**

value.c

*Mem driver and the MemAcc module.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

 Init service pointer Function pointer to Mem driver Init service. DeInit service pointer Function pointer to Mem driver DeInit service. MainFunction service pointer Function pointer to Mem driver MainFunction service. GetJobResult service pointer Function pointer to Mem driver GetJobResult service.

5 Read service pointer Function pointer to Mem driver Read service. 6 Write service pointer Function pointer to Mem driver Write service. 7 Erase service pointer Function pointer to Mem driver Erase service.

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

dThe size of the Mem driver function pointers shall be machine/CPU specific.c

*Note: The system integrator has to ensure to use the same memory model for the*

The delimiter field marks the end of the Mem driver binary image. The format of the

dThe value of the delimiter field shall be the ones' complement of the unique identifier

24 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

delimiter field shall follow the unique identifier defined in paragraph [7.2.6.1.1.](#page-20-4)

*Upstream requirements:* [SRS\\_MemHwAb\\_14045,](#page-13-4) [SRS\\_MemHwAb\\_14049](#page-13-5)

 PropagateError service pointer Function pointer to Mem driver PropagateError service. BlankCheck service pointer Function pointer to Mem driver BlankCheck service. Suspend service pointer Function pointer to Mem driver Suspend service. Resume service pointer Function pointer to Mem driver Resume service.

12 HwSpecificService service pointer Function pointer to Mem driver HwSpecificService service.

Function Pointer Table

*Entry Name Description*

Since not all Mem driver services are relevant for all memory device technologies, the Mem driver provides mechanisms to indicate to the MemAcc module which services

Independent, if a service is relevant, the Mem driver shall provide all standard services

dIn case a service is not relevant for a specific memory device technology, the service

The Mem driver is initialized via [Mem\\_Init](#page-30-6). Except for [Mem\\_GetVersionInfo](#page-32-6), [Mem\\_MainFunction](#page-44-7) and [Mem\\_Init](#page-30-6), the API functions of the Mem driver may only

Since most of the Mem driver services are asynchronous services, the [Mem\\_Main-](#page-44-7)[Function](#page-44-7) needs to be cyclically triggered. Since Mem driver don't need to measure times or do any timing supervision, there is no need to call the [Mem\\_MainFunction](#page-44-7)

Handling ECC errors is very hardware specific but typically a non-maskable interrupt is triggered by the ECC circuit. Dealing with ECC errors has to be done on a system

To propagate memory ECC errors to the upper layer, the Mem driver provides the [Mem\\_PropagateError](#page-35-5) API which can be called by the system ECC error handler to

Figure [9.2](#page-47-1) shows an example ECC handling sequence to illustrate the usage of the

25 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

level as the error reaction needs to be handled on system level as well.

<span id="page-24-0"></span>**7.2.7 Optional Services**

as defined in chapter [8.3.](#page-30-0)

<span id="page-24-1"></span>**7.3 Module Handling**

<span id="page-24-2"></span>**7.3.1 Initialization**

<span id="page-24-3"></span>**7.3.2 Scheduling**

with a fixed cycle.

<span id="page-24-4"></span>**7.3.3 ECC Handling**

forward ECC errors.

[Mem\\_PropagateError](#page-35-5) API.

*Upstream requirements:* [SRS\\_MemHwAb\\_14039](#page-13-6)

shall always return E\_MEM\_SERVICE\_NOT\_AVAIL.c

be called after the module has been properly initialized.

<span id="page-24-5"></span>**[SWS\_Mem\_00070]**

are available.

<span id="page-25-0"></span>**7.4 General Design Rules**

during compile time) for correctness.c

*Upstream requirements:* [RS\\_BRF\\_01000](#page-12-6)

*back the data or performing an explicit blank check.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14036](#page-12-7)

*according to the configure physical segmentation.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-13-7)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-3) [SRS\\_BSW\\_00167,](#page-12-4) [SRS\\_BSW\\_00004](#page-12-5)

dThe Mem driver shall not verify the result of a write or erase operation.c

physical segmentation needs to be considered, e.g. for flash memory.c

dThe Mem driver shall check static configuration parameters statically (at the latest

*Note: Consistency checks shall be implemented by the upper layers, e.g., by reading*

dThe Mem driver shall not perform any sort of address or length alignment in case

*Note: The MemAcc module takes care about alignment/splitting Mem service requests*

dThe Mem driver shall inherit the size of Mem\_AddressType from MemAcc\_AddressType (see [SWS\_MemAcc\_10000]) to support memories larger

*Note: This requirement applies for all Mem drivers, independent if the physical memory*

26 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-25-4"></span>**[SWS\_Mem\_00033]**

<span id="page-25-3"></span>**[SWS\_Mem\_00088]**

<span id="page-25-1"></span>**7.4.1 Address Alignment**

<span id="page-25-5"></span>**[SWS\_Mem\_00035]**

<span id="page-25-2"></span>**7.4.2 64-Bit Support**

<span id="page-25-6"></span>**[SWS\_Mem\_00036]**

*size is less than 4GBytes.*

than 4GBytes.c

<span id="page-26-6"></span>**[SWS\_Mem\_00037]**

<span id="page-26-0"></span>**7.5 Error Classification**

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-12-8)

API service called while a job request is still in

<span id="page-26-2"></span>**7.5.2 Runtime Errors**

There are no runtime errors.

<span id="page-26-3"></span>**7.5.3 Production Errors**

There are no production errors.

<span id="page-26-4"></span>**7.5.4 Extended Production Errors**

There are no extended production errors.

<span id="page-26-1"></span>**7.5.1 Development Errors**

d

progress

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-13-7)

*Note: Avoid resource overhead on 32-Bit microcontroller.*

<span id="page-26-5"></span>**[SWS\_Mem\_00052] Definiton of development errors in module Mem**

*Note: Simplify system design by just having one fault handling mechanism.*

27 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*Type of error Related error code Error value* API service called without module initialization MEM\_E\_UNINIT 0x01 API service called with NULL pointer MEM\_E\_PARAM\_POINTER 0x02 API service called with an invalid address MEM\_E\_PARAM\_ADDRESS 0x03 API service called with an invalid length MEM\_E\_PARAM\_LENGTH 0x04 API service called with an invalid driver instance ID MEM\_E\_PARAM\_INSTANCE\_ID 0x05

MEM\_E\_JOB\_PENDING 0x06

dIf the maximum physical memory size of a device does not exceed 4GBytes, the Mem driver shall perform an explicit cast and work internally with a 32-Bit address type.c

<span id="page-27-0"></span>**8 API Specification**

*Upstream requirements:* [SWS\\_BSW\\_00101,](#page-13-8) [SWS\\_BSW\\_00102,](#page-13-9) [SWS\\_BSW\\_00103,](#page-13-10) [SWS\\_-](#page-13-11)

dThe Mem driver API names, type definitions and file naming scheme shall follow the standard AUTOSAR BSW Module implementation prefix with vendorId and vendo-

[BSW\\_00171](#page-13-11)

In this chapter all types included from the following files are listed.

<span id="page-27-4"></span>**[SWS\_Mem\_10020] Definition of imported datatypes of module Mem**

MemAcc\_GeneralTypes.h MemAcc\_MemJobResultType

<span id="page-27-7"></span>5

28 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

Std\_Types.h Std\_VersionInfoType

<span id="page-27-5"></span>**[SWS\_Mem\_10002] Definition of datatype Mem\_AddressType**

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-13-7)

*Description* Physical memory device address type

<span id="page-27-6"></span>**[SWS\_Mem\_00074]**

<span id="page-27-1"></span>**8.1 Imported Types**

<span id="page-27-2"></span>**8.2 Type Definitions**

<span id="page-27-3"></span>**8.2.1 Mem\_AddressType**

*Name* Mem\_AddressType

*Derived from* MemAcc\_AddressType

*Kind* Type

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-12-9)

*Module Header File Imported Type* MemAcc MemAcc\_GeneralTypes.h MemAcc\_AddressType

Std Std\_Types.h Std\_ReturnType

rApiInfix.c

d

c

d

4

<span id="page-28-2"></span>**[SWS\_Mem\_10000] Definition of datatype Mem\_ConfigType**

<span id="page-28-3"></span>**[SWS\_Mem\_10003] Definition of datatype Mem\_DataType**

29 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*Available via* Mem.h

<span id="page-28-0"></span>**8.2.2 Mem\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-10)

*Description* Postbuild configuration structure type

*Upstream requirements:* [SRS\\_MemHwAb\\_14051](#page-13-12)

<span id="page-28-4"></span>*Name* Mem\_ConfigType

*Kind* Structure

*Available via* Mem.h

<span id="page-28-1"></span>**8.2.3 Mem\_DataType**

<span id="page-28-5"></span>*Name* Mem\_DataType

*Description* Read data user buffer type

*Kind* Type *Derived from* uint8

*Available via* Mem.h

c

d

c

d

c

<span id="page-29-0"></span>**8.2.4 Mem\_InstanceIdType**

<span id="page-29-6"></span>*Name* Mem\_InstanceIdType

*Description* Memory driver instance ID type

*Upstream requirements:* [SRS\\_MemHwAb\\_14046](#page-13-7)

*Description* Physical memory device length type

*Upstream requirements:* [SRS\\_MemHwAb\\_14042](#page-13-13)

*Description* Hardware specific service request identifier type

*Kind* Type *Derived from* uint32

*Available via* Mem.h

<span id="page-29-1"></span>**8.2.5 Mem\_LengthType**

<span id="page-29-7"></span>*Name* Mem\_LengthType

<span id="page-29-2"></span>**8.2.6 Mem\_HwServiceIdType**

*Name* Mem\_HwServiceIdType

*Kind* Type *Derived from* uint32

*Kind* Type *Derived from* uint32

*Available via* Mem.h

d

c

d

c

d

*Upstream requirements:* [SRS\\_MemHwAb\\_14043](#page-13-3)

<span id="page-29-4"></span>**[SWS\_Mem\_10004] Definition of datatype Mem\_InstanceIdType**

<span id="page-29-5"></span>**[SWS\_Mem\_10007] Definition of datatype Mem\_LengthType**

<span id="page-29-3"></span>**[SWS\_Mem\_10026] Definition of datatype Mem\_HwServiceIdType**

<span id="page-29-8"></span>5

30 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

4

*Available via* Mem.h

<span id="page-30-0"></span>**8.3 Function Definitions**

<span id="page-30-1"></span>**8.3.1 Synchronous Functions**

*Service Name* Mem\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

<span id="page-30-3"></span>**[SWS\_Mem\_00001]**

<span id="page-30-5"></span>**[SWS\_Mem\_00087]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Mem\_Init (

<span id="page-30-4"></span>**[SWS\_Mem\_10008] Definition of API function Mem\_Init**

<span id="page-30-6"></span>[const Mem\\_ConfigType\\*](#page-28-4) configPtr

*Parameters (in)* configPtr Pointer to the configuration data structure - since Mem driver is a

dThe service [Mem\\_Init](#page-30-6) shall initialize the Mem driver internal states and set the Mem

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Init](#page-30-6) shall raise the development error MEM\_E\_PARAM\_POINTER if the [config-](#page-30-7)

31 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*Description* Initialization function - initializes all variables and sets the module state to initialized.

*Upstream requirements:* [SRS\\_MemHwAb\\_14037,](#page-12-11) [SRS\\_MemHwAb\\_14047](#page-13-14)

precompile module this parameter is typically not used.

*Upstream requirements:* [SRS\\_MemHwAb\\_14037](#page-12-11)

<span id="page-30-7"></span>)

driver job processing state to MEM\_JOB\_OK.c

*Upstream requirements:* [SWS\\_BSW\\_00050](#page-13-15)

[Ptr](#page-30-7) argument is not a NULL pointer.c

<span id="page-30-2"></span>**8.3.1.1 Mem\_Init**

c

d

c

*Note: The configuration pointer* [configPtr](#page-30-7) *is currently not used and shall therefore*

*Description* De-initialize module. If there is still an access job pending, it is immediately terminated (using

dThe service [Mem\\_DeInit](#page-31-3) shall cancel any ongoing flash operations in the hardware

32 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

hardware cancel operation) and the Mem driver module state is set to unitialized. Therefore, Mem must be re-initialized before it will accept any new job requests after this service is

<span id="page-31-2"></span>**[SWS\_Mem\_10018] Definition of API function Mem\_DeInit**

*Upstream requirements:* [SRS\\_MemHwAb\\_14037](#page-12-11)

<span id="page-31-3"></span>void )

processed.

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-12-2)

and de-initialize the Mem driver internal states.c

*be set to a NULL pointer value.*

*Service Name* Mem\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0b

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

<span id="page-31-1"></span>**[SWS\_Mem\_00079]**

*Syntax* void Mem\_DeInit (

<span id="page-31-0"></span>**8.3.1.2 Mem\_DeInit**

d

c

<span id="page-32-0"></span>**8.3.1.3 Mem\_GetVersionInfo**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00003](#page-12-12)

*Syntax* void Mem\_GetVersionInfo (

<span id="page-32-7"></span>)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14040](#page-13-1)

<span id="page-32-8"></span>)

if the [versionInfoPtr](#page-32-7) argument is a NULL pointer.c

<span id="page-32-4"></span>**[SWS\_Mem\_10011] Definition of API function Mem\_GetJobResult**

<span id="page-32-5"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

5

33 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*Syntax* MemAcc\_MemJobResultType Mem\_GetJobResult (

*Service Name* Mem\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

*Available via* Mem.h

<span id="page-32-1"></span>**8.3.1.4 Mem\_GetJobResult**

*Service Name* Mem\_GetJobResult

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-32-3"></span>**[SWS\_Mem\_00002]**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-32-2"></span>**[SWS\_Mem\_10009] Definition of API function Mem\_GetVersionInfo**

<span id="page-32-6"></span>Std\_VersionInfoType\* versionInfoPtr

*Parameters (out)* versionInfoPtr Pointer to standard version information structure.

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_GetVersionInfo](#page-32-6) shall raise the development error MEM\_E\_PARAM\_POINTER

*Description* Service to return the version information of the Mem module.

4

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_GetJobResult](#page-32-5) shall check that the provided [instanceId](#page-32-8) is consistent with the configuration. If this check fails, [Mem\\_GetJobResult](#page-32-5) shall raise the development

Most recent job result.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

<span id="page-33-1"></span>**[SWS\_Mem\_00090]**

<span id="page-33-0"></span>**8.3.1.5 Mem\_Suspend**

*Service Name* Mem\_Suspend

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

c

d

c

*Return value* MemAcc\_MemJobResult Type

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

error MEM\_E\_PARAM\_INSTANCE\_ID.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14034](#page-12-13)

*Syntax* Std\_ReturnType Mem\_Suspend (

<span id="page-33-4"></span>)

*Description* Service to return results of the most recent job.

<span id="page-33-2"></span>**[SWS\_Mem\_10024] Definition of API function Mem\_Suspend**

<span id="page-33-3"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

*Description* Suspend active memory operation using hardware mechanism.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

34 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

service function is not available.

E\_NOT\_OK:The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

<span id="page-34-2"></span>**[SWS\_Mem\_00080]**

<span id="page-34-3"></span>**[SWS\_Mem\_00083]**

<span id="page-34-1"></span>**[SWS\_Mem\_00091]**

cording hardware mechanism.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-12-2)

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14034](#page-12-13)

*Syntax* Std\_ReturnType Mem\_Resume (

<span id="page-34-6"></span>)

MEM\_E\_PARAM\_INSTANCE\_ID.c

*Service Name* Mem\_Resume

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

<span id="page-34-0"></span>**8.3.1.6 Mem\_Resume**

d

c

request by returning E\_NOT\_OK without further actions.c

<span id="page-34-4"></span>**[SWS\_Mem\_10025] Definition of API function Mem\_Resume**

<span id="page-34-5"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

*Description* Resume suspended memory operation using hardware mechanism.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

35 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

service function is not available.

E\_NOT\_OK:The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The underlying Mem driver

dThe service [Mem\\_Suspend](#page-33-3) shall suspend any ongoing flash operations using an ac-

dIn case a suspend operation is already in pending, [Mem\\_Suspend](#page-33-3) shall reject the

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Suspend](#page-33-3) shall check that the provided [instanceId](#page-33-4) is consistent with the configuration. If this check fails, [Mem\\_Suspend](#page-33-3) shall raise the development error

<span id="page-35-2"></span>**[SWS\_Mem\_00081]**

<span id="page-35-3"></span>**[SWS\_Mem\_00084]**

<span id="page-35-1"></span>**[SWS\_Mem\_00092]**

d

c

service [Mem\\_Suspend](#page-33-3).c

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-12-2)

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-12-2)

returning E\_NOT\_OK without further actions.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

MEM\_E\_PARAM\_INSTANCE\_ID.c

<span id="page-35-0"></span>**8.3.1.7 Mem\_PropagateError**

*Upstream requirements:* [SRS\\_MemHwAb\\_14053](#page-13-16)

*Syntax* void Mem\_PropagateError (

<span id="page-35-6"></span>)

*Service Name* Mem\_PropagateError

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

dThe service [Mem\\_Resume](#page-34-5) shall resume a flash operations that was suspended by the

dIn case no suspend operation is pending, [Mem\\_Resume](#page-34-5) shall reject the request by

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Resume](#page-34-5) shall check that the provided [instanceId](#page-34-6) is consistent with the configuration. If this check fails, [Mem\\_Resume](#page-34-5) shall raise the development error

<span id="page-35-4"></span>**[SWS\_Mem\_10015] Definition of API function Mem\_PropagateError**

<span id="page-35-5"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

*Description* This service can be used to report an access error in case the Mem driver cannot provide the

36 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

propagate an ECC error to the memory upper layers..

access error information - typically for ECC faults. It is called by the system ECC handler to

<span id="page-36-2"></span>**[SWS\_Mem\_00020]**

<span id="page-36-4"></span>**[SWS\_Mem\_00061]**

<span id="page-36-1"></span>**8.3.2.1 Mem\_Read**

d

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

ment error MEM\_E\_PARAM\_INSTANCE\_ID.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14053](#page-13-16)

<span id="page-36-0"></span>**8.3.2 Asynchronous Functions**

*Service Name* Mem\_Read

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Mem\_Read (

)

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_PropagateError](#page-35-5) shall check that the provided [instanceId](#page-35-6) is consistent with the configuration. If this check fails, [Mem\\_PropagateError](#page-35-5) shall raise the develop-

dIf the [Mem\\_PropagateError](#page-35-5) service is called, the Mem driver shall set the job result

code to MEM\_ECC\_UNCORRECTED and cancel the current job processing.c

<span id="page-36-3"></span>**[SWS\_Mem\_10012] Definition of API function Mem\_Read**

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-13-17) [SRS\\_MemHwAb\\_14039](#page-13-6)

[Mem\\_LengthType](#page-29-7) length

<span id="page-36-5"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId, [Mem\\_AddressType](#page-27-7) sourceAddress, [Mem\\_DataType\\*](#page-28-5) destinationDataPtr,

<span id="page-36-9"></span>length Read length in bytes.

*Parameters (out)* destinationDataPtr Destination memory pointer to store the read data.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

37 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

implemented. 5

<span id="page-36-8"></span><span id="page-36-6"></span>instanceId ID of the related memory driver instance. sourceAddress Physical address to read data from.

<span id="page-36-7"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

4 *Description* Triggers a read job to copy the from the source address into the referenced destination data

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Read](#page-36-5) shall check that the provided [instanceId](#page-36-6) is consistent with the configuration. If this check fails, [Mem\\_Read](#page-36-5) shall raise the development error

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Read](#page-36-5) shall raise the development error MEM\_E\_PARAM\_POINTER if the [desti-](#page-36-7)

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Read](#page-36-5) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Read](#page-36-5) shall raise the development error MEM\_E\_PARAM\_LENGTH if the read length

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Read](#page-36-5) shall raise the development error MEM\_E\_JOB\_PENDING if a previous Mem

38 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*Available via* Mem.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

defined by [sourceAddress](#page-36-8) is invalid.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

defined by [length](#page-36-9) is invalid.c

job is still being processed.c

[nationDataPtr](#page-36-7) argument is a NULL pointer.c

MEM\_E\_PARAM\_INSTANCE\_ID.c

<span id="page-37-0"></span>**[SWS\_Mem\_00004]**

<span id="page-37-1"></span>**[SWS\_Mem\_00005]**

<span id="page-37-2"></span>**[SWS\_Mem\_00006]**

<span id="page-37-4"></span>**[SWS\_Mem\_00072]**

<span id="page-37-3"></span>**[SWS\_Mem\_00007]**

c

buffer. The result of this service can be retrieved using the Mem\_GetJobResult API. If the read operation was successful, the result of the job is MEM\_JOB\_OK. If the read operation failed, the result of the job is either MEM\_JOB\_FAILED in case of a general error or MEM\_ECC\_ CORRECTED/MEM\_ECC\_UNCORRECTED in case of a correctable/uncorrectable ECC error.

<span id="page-38-0"></span>**8.3.2.2 Mem\_Write**

*Service Name* Mem\_Write

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

[sourceDataPtr](#page-38-6) argument is a NULL pointer.c

MEM\_E\_PARAM\_INSTANCE\_ID.c

<span id="page-38-1"></span>**[SWS\_Mem\_00009]**

<span id="page-38-2"></span>**[SWS\_Mem\_00010]**

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Mem\_Write (

)

d

c

<span id="page-38-3"></span>**[SWS\_Mem\_10013] Definition of API function Mem\_Write**

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-13-17) [SRS\\_MemHwAb\\_14039](#page-13-6)

[Mem\\_LengthType](#page-29-7) length

the data, the result is MEM\_FAILED.

<span id="page-38-4"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId, [Mem\\_AddressType](#page-27-7) targetAddress, [const Mem\\_DataType\\*](#page-28-5) sourceDataPtr,

<span id="page-38-7"></span><span id="page-38-5"></span>instanceId ID of the related memory driver instance. targetAddress Physical write address (aligned to page size). sourceDataPtr Source data pointer (aligned to page size).

<span id="page-38-8"></span><span id="page-38-6"></span>length Write length in bytes (aligned to page size).

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a write job to store the passed data to the provided address area with given address

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Write](#page-38-4) shall check that the provided [instanceId](#page-38-5) is consistent with the configuration. If this check fails, [Mem\\_Write](#page-38-4) shall raise the development error

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Write](#page-38-4) shall raise the development error MEM\_E\_PARAM\_POINTER if the

39 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

implemented.

and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the write operation was successful, the job result is MEM\_JOB\_OK. If there was an issue writing

<span id="page-39-1"></span>**[SWS\_Mem\_00011]**

<span id="page-39-2"></span>**[SWS\_Mem\_00012]**

<span id="page-39-3"></span>**[SWS\_Mem\_00013]**

<span id="page-39-0"></span>**8.3.2.3 Mem\_Erase**

d

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

defined by [targetAddress](#page-38-7) is invalid.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

length defined by [length](#page-38-8) is invalid.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

<span id="page-39-4"></span>**[SWS\_Mem\_10014] Definition of API function Mem\_Erase**

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-13-17) [SRS\\_MemHwAb\\_14039](#page-13-6)

[Mem\\_LengthType](#page-29-7) length

<span id="page-39-5"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId, [Mem\\_AddressType](#page-27-7) targetAddress,

<span id="page-39-7"></span><span id="page-39-6"></span>instanceId ID of the related memory driver instance. targetAddress Physical erase address (aligned to sector size).

5

40 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-39-8"></span>length Erase length in bytes (aligned to sector size).

Mem job is still being processed.c

*Service Name* Mem\_Erase

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Mem\_Erase (

)

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Write](#page-38-4) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Write](#page-38-4) shall raise the development error MEM\_E\_PARAM\_LENGTH if the write

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Write](#page-38-4) shall raise the development error MEM\_E\_JOB\_PENDING if a previous

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

4 *Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

a hardware issue, the result of the job is MEM\_JOB\_FAILED.

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Erase](#page-39-5) shall check that the provided [instanceId](#page-39-6) is consistent with the configuration. If this check fails, [Mem\\_Erase](#page-39-5) shall raise the development error

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Erase](#page-39-5) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Erase](#page-39-5) shall raise the development error MEM\_E\_PARAM\_LENGTH if the read

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_Erase](#page-39-5) shall raise the development error MEM\_E\_JOB\_PENDING if a previous

41 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

*Available via* Mem.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

defined by [targetAddress](#page-39-7) is invalid.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

length defined by [length](#page-39-8) is invalid.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

Mem job is still being processed.c

MEM\_E\_PARAM\_INSTANCE\_ID.c

<span id="page-40-0"></span>**[SWS\_Mem\_00015]**

<span id="page-40-1"></span>**[SWS\_Mem\_00016]**

<span id="page-40-2"></span>**[SWS\_Mem\_00017]**

<span id="page-40-3"></span>**[SWS\_Mem\_00018]**

c

implemented. *Description* Triggers an erase job of the given sector/sector batch defined by targetAddress and length. The

> result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to

<span id="page-41-0"></span>**8.3.2.4 Mem\_BlankCheck**

*Service Name* Mem\_BlankCheck

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

address defined by [targetAddress](#page-41-6) is invalid.c

MEM\_E\_PARAM\_INSTANCE\_ID.c

<span id="page-41-1"></span>**[SWS\_Mem\_00022]**

<span id="page-41-2"></span>**[SWS\_Mem\_00023]**

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Mem\_BlankCheck (

)

d

c

<span id="page-41-3"></span>**[SWS\_Mem\_10016] Definition of API function Mem\_BlankCheck** *Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-13-17) [SRS\\_MemHwAb\\_14039](#page-13-6)

> <span id="page-41-4"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId, [Mem\\_AddressType](#page-27-7) targetAddress,

<span id="page-41-5"></span>instanceId ID of the related memory driver instance.

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

<span id="page-41-6"></span>targetAddress Physical blank check address.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a job to check the erased state of the page which is referenced by targetAddress. The

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_BlankCheck](#page-41-4) shall check that the provided [instanceId](#page-41-5) is consistent with the configuration. If this check fails, [Mem\\_BlankCheck](#page-41-4) shall raise the development error

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_BlankCheck](#page-41-4) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the

42 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

implemented.

result of this service can be retrieved using the Mem\_GetJobResult API. If the checked page is blank, the result of the job is MEM\_JOB\_OK. Otherwise, if the page is not blank, the result is

<span id="page-41-7"></span>length Blank check length.

[Mem\\_LengthType](#page-29-7) length

MEM\_INCONSISTENT.

<span id="page-42-1"></span>**[SWS\_Mem\_00024]**

<span id="page-42-2"></span>**[SWS\_Mem\_00025]**

d

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

read length defined by [length](#page-41-7) is invalid.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

ous Mem job is still being processed.c

<span id="page-42-0"></span>**8.3.2.5 Mem\_HwSpecificService**

*Service Name* Mem\_HwSpecificService

)

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

[14056](#page-13-2)

*Syntax* Std\_ReturnType Mem\_HwSpecificService (

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_BlankCheck](#page-41-4) shall raise the development error MEM\_E\_PARAM\_LENGTH if the

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_BlankCheck](#page-41-4) shall raise the development error MEM\_E\_JOB\_PENDING if a previ-

<span id="page-42-3"></span>**[SWS\_Mem\_10017] Definition of API function Mem\_HwSpecificService**

<span id="page-42-4"></span>[Mem\\_InstanceIdType](#page-29-6) instanceId, [Mem\\_HwServiceIdType](#page-29-8) hwServiceId,

[Mem\\_DataType\\*](#page-28-5) dataPtr, [Mem\\_LengthType\\*](#page-29-7) lengthPtr

*Upstream requirements:* [SRS\\_MemHwAb\\_14038,](#page-13-17) [SRS\\_MemHwAb\\_14039,](#page-13-6) [SRS\\_MemHwAb\\_-](#page-13-2)

<span id="page-42-5"></span>instanceId ID of the related memory driver instance.

<span id="page-42-7"></span>lengthPtr Size pointer of the data passed by dataPtr.

request.

<span id="page-42-6"></span>dataPtr Request specific data pointer.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

43 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

implemented. 5

hwServiceId Hardware specific service request identifier for dispatching the

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

4 *Description* Triggers a hardware specific memory driver job. dataPtr can be used to pass and return data to/

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_HwSpecificService](#page-42-4) shall check that the provided [instanceId](#page-42-5) is consistent with the configuration. If this check fails, [Mem\\_HwSpecificService](#page-42-4) shall raise the

dIf development error detection is enabled by [MemDevErrorDetect](#page-50-0), the service [Mem\\_HwSpecificService](#page-42-4) shall raise the development error MEM\_E\_PARAM\_POINTER if the [dataPtr](#page-42-6) or [lengthPtr](#page-42-7) argument is a NULL

There are no callback functions to lower layer modules provided by the Mem driver

44 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

FAILED.

development error MEM\_E\_PARAM\_INSTANCE\_ID.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-3)

<span id="page-43-0"></span>**8.4 Callback Notifications**

since this module is at the lowest (software) layer.

*Available via* Mem.h

<span id="page-43-1"></span>**[SWS\_Mem\_00026]**

<span id="page-43-2"></span>**[SWS\_Mem\_00027]**

pointer.c

c

from this service. This service is just a dispatcher to the hardware specific service

implementation referenced by hwServiceId. The result of this service can be retrieved using the Mem\_GetJobResult API. If the hardware specific operation was successful, the result of the job is MEM\_JOB\_OK. If the hardware specific operation failed, the result of the job is MEM\_JOB\_

<span id="page-44-0"></span>**8.5 Scheduled Functions**

<span id="page-44-7"></span>*Service Name* Mem\_MainFunction

*Service ID [hex]* 0x03

*Available via* SchM\_Mem.h

<span id="page-44-2"></span>**8.6 Expected Interfaces**

<span id="page-44-3"></span>**8.6.1 Mandatory Interfaces**

There are no mandatory interfaces.

<span id="page-44-4"></span>**8.6.2 Optional Interfaces**

of the module.

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-12-9)

the module.

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14038](#page-13-17)

*Syntax* void Mem\_MainFunction ( void )

<span id="page-44-6"></span>**[SWS\_Mem\_10010] Definition of scheduled function Mem\_MainFunction**

*Description* Service to handle the requested jobs and the internal management operations.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-44-5"></span>**[SWS\_Mem\_10022] Definition of mandatory interfaces required by module Mem**

This section defines all interfaces, which are required to fulfill an optional functionality

45 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

<span id="page-44-1"></span>**8.5.1 Mem\_MainFunction**

d

c

<span id="page-45-1"></span>**[SWS\_Mem\_10021] Definition of optional interfaces requested by module Mem**

46 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

Det\_ReportError Det.h Service to report development errors.

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-12-9)

<span id="page-45-0"></span>**8.6.3 Configurable Interfaces**

*API Function Header File Description*

The Mem driver does not have any configurable interfaces.

d

c

<span id="page-46-0"></span>**9 Sequence Diagrams**

Upper Layer

loop Result Polling

<span id="page-46-1"></span>**9.1 Hardware Specific Error Handling**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

loop Sector

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_HwSpecificService()

<span id="page-46-2"></span>**Figure 9.1: Hardware Specific Error Handling**

47 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

MemAcc\_HwSpecificService()

MemAcc\_GetMemoryInfo()

MemAcc\_GetMemoryInfo()

MemAcc\_GetJobResult()

MemAcc\_GetJobStatus(): MEMACC\_JOB\_IDLE

MemAcc\_GetJobStatus()

MemAcc\_GetJobResult(): MEMACC\_FAILED

MemAcc\_GetProcessedLength()

MemAcc\_GetProcessedLength()

«module» :MemAcc

AUTOSAR CP R24-11

«module» :Mem

Mem\_MainFunction()

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_GetJobResult(): MEM\_JOB\_FAILED

Mem\_Erase()

Mem\_Erase()

Mem\_HwSpecificReq()

Mem\_HwSpecificReq()

Mem\_Read()

Mem\_Read()

Mem\_GetJobResult(): MEM\_ECC\_UNCORRECTED

Mem\_GetJobResult()

«module» :MemAcc

MemAcc\_GetJobStatus()

Mem\_PropagateError() Mem\_PropagateError()

MemAcc\_GetJobStatus(): MEMACCM\_JOB\_IDLE

<span id="page-47-1"></span>MemAcc\_GetJobResult(): MEMACC\_ECC\_UNCORRECTED

**Figure 9.2: ECC Handling Example Sequence**

48 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

MemAcc\_GetJobResult()

MemAcc\_Read()

MemAcc\_GetJobStatus()

MemAcc\_GetJobStatus(): MEMACC\_JOB\_PENDING

MemAcc\_GetJobInfo()

MemAcc\_GetJobInfo()

MemAcc\_Read()

<span id="page-47-0"></span>**9.2 ECC Handling Example Sequence**

«module» :Fee

System ECC Handler

loop

Issue ECC Erro()

ECC Circuit

AUTOSAR CP R24-11

«module» :Mem

<span id="page-48-0"></span>**10 Configuration Specification**

<span id="page-48-1"></span>**10.1 How to Read this Chapter**

MEM.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-48-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-48-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

49 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

intend to leave chapter [10.1](#page-48-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-61-0) specifies published information of the module MEM.

<span id="page-48-2"></span>**10.2 Containers and Configuration Parameters**

of the parameters describe chapter [7](#page-14-0) and chapter [8.](#page-27-0)

MemDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> MemIndex: EcucIntegerParamDef

min = 0 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

MemNamePrefix: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

MemInvocation: EcucEnumerationParamDef defaultValue = DIRECT\_STATIC lowerMultiplicity = 1 upperMultiplicity = 1

MemErasedValue: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-49-1"></span>Its multiplicity describes the actual number of Mem drivers. There will be one

MemUseFuncPtrTable: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 MemEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

**Figure 10.1: Mem**

**Description** Configuration of the Mem driver (internal or external memory driver) module.

container for each Mem driver.

50 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

+reference

+parameter

+parameter

+parameter

+parameter

<span id="page-49-0"></span>**10.2.1 Mem**

Mem: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

MemGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+container

+container

**Module Name** Mem

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

MemInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

**[ECUC\_Mem\_00001] Definition of EcucModuleDef Mem** d

MemPublishedInformation: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R24-11

MemMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF defaultValue = 0.005 lowerMultiplicity = 1 upperMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

+destination

+literal

+literal

+literal

+parameter

INDIRECT\_DYNAMIC: EcucEnumerationLiteralDef

INDIRECT\_STATIC: EcucEnumerationLiteralDef

DIRECT\_STATIC: EcucEnumerationLiteralDef

driver. These parameters are always pre-compile.

Its multiplicity describes the number of Mem driver instances of this Mem driver. There will be one container for each Mem driver

Note that these parameters do not have any configuration class

configuration parameters.

PublishedInformation container.

setting, since they are published information.

**Included Containers**

**Container Name** MemGeneral **Parent Container** [Mem](#page-49-1)

**Parameter Name** MemDevErrorDetect **Parent Container** [MemGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

[MemGeneral](#page-50-1) 1 Container for general configuration parameters of the Mem

instance.

[MemInstance](#page-55-0) 1..65535 This container includes the Mem driver instance specific

[MemPublishedInformation](#page-61-1) 1 Additional published parameters not covered by Common

**[ECUC\_Mem\_00002] Definition of EcucParamConfContainerDef MemGeneral** d

**Description** Container for general configuration parameters of the Mem driver. These parameters

<span id="page-50-2"></span>**[ECUC\_Mem\_00004] Definition of EcucBooleanParamDef MemDevErrorDetect** d

<span id="page-50-0"></span>5

51 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**Description** Switches the development error detection and notification on or off.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-50-1"></span>are always pre-compile.

**Parameter Name Multiplicity ECUC ID**

[MemDevErrorDetect](#page-50-0) 1 [\[ECUC\\_Mem\\_00004\]](#page-50-2) [MemIndex](#page-51-0) 1 [\[ECUC\\_Mem\\_00023\]](#page-51-1) [MemInvocation](#page-51-2) 1 [\[ECUC\\_Mem\\_00025\]](#page-51-3) [MemMainFunctionPeriod](#page-52-0) 1 [\[ECUC\\_Mem\\_00029\]](#page-52-1) [MemNamePrefix](#page-52-2) 1 [\[ECUC\\_Mem\\_00024\]](#page-52-3) [MemUseFuncPtrTable](#page-52-4) 1 [\[ECUC\\_Mem\\_00026\]](#page-52-5) [MemEcucPartitionRef](#page-53-0) 0..\* [\[ECUC\\_Mem\\_00027\]](#page-53-1)

4

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

<span id="page-51-1"></span>**[ECUC\_Mem\_00023] Definition of EcucIntegerParamDef MemIndex** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-51-3"></span>**[ECUC\_Mem\_00025] Definition of EcucEnumerationParamDef MemInvocation** d

<span id="page-51-4"></span><span id="page-51-2"></span>DIRECT\_STATIC Mem driver is linked with application. Mem\_Init is

INDIRECT\_DYNAMIC Mem driver is linked as a separate binary and is

INDIRECT\_STATIC Mem driver is linked with application. Call of

anytime.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

52 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

triggered by SchM.

called by EcuM and Mem\_MainFunction is

dynamically activated. Call of Mem\_Init and Mem\_MainFunction is handled by MemAcc.

Mem\_Init and Mem\_MainFunction is handled by MemAcc. In contrast to INDIRECT\_DYNAMIC the Mem driver service functions can be called

**Description** Defines how the Mem driver services are accessed and how the Mem driver is scheduled and activated/initialized.

<span id="page-51-0"></span>have the Id 0.

**Scope / Dependency** scope: local

**Parameter Name** MemIndex **Parent Container** [MemGeneral](#page-50-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MemInvocation **Parent Container** [MemGeneral](#page-50-1)

**Default value** [DIRECT\\_STATIC](#page-51-4)

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucEnumerationParamDef

**Multiplicity** 1

c

c

**Range**

c

<span id="page-52-1"></span>**[ECUC\_Mem\_00029] Definition of EcucFloatParamDef MemMainFunctionPeriod**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_Mem\_00024] Definition of EcucStringParamDef MemNamePrefix** d

**Description** Depending on the UseMemFuncPtrTable configuration, this prefix is either used to

**Link time** –

**Post-build time** –

<span id="page-52-5"></span>**[ECUC\_Mem\_00026] Definition of EcucBooleanParamDef MemUseFuncPtrTable**

**Description** This parameter defines if the Mem driver functions are called using the Mem function

<span id="page-52-4"></span>5

53 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

pointer table API.

**Pre-compile time** X All Variants

<span id="page-52-0"></span>In case of indirect invocation the Mem\_MainFunction will be triggered directly by Mem

Mem does not depend on a fixed cycle time; it can be triggered at arbitrary rates. Allow to configure the time for the MainFunction (in seconds). Please note: This configuration value shall be equal to the value in the ScheduleManager module.

<span id="page-52-2"></span>reference the Mem driver header structure or the according Mem API function.

**Description** This value specifies the fixed call cycle for Mem\_MainFunction().

**Parameter Name** MemMainFunctionPeriod

**Type** EcucFloatParamDef

Acc.

**Parent Container** [MemGeneral](#page-50-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** 0.005 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MemNamePrefix **Parent Container** [MemGeneral](#page-50-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** MemUseFuncPtrTable

**Parent Container** [MemGeneral](#page-50-1)

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

d

c

c

d

4

**Link time** –

**Post-build time** –

<span id="page-53-1"></span>**[ECUC\_Mem\_00027] Definition of EcucReferenceDef MemEcucPartitionRef** d

**Description** Maps the Mem driver to zero or multiple ECUC partition(s) to make the driver API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

54 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-53-0"></span>available in these partition(s).

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** MemEcucPartitionRef **Parent Container** [MemGeneral](#page-50-1)

**Type** Reference to EcucPartition

**Value Configuration Class**

c

c

**Type** EcucBooleanParamDef

<span id="page-54-0"></span>**10.2.2 MemInstance**

MemInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+container

MemSectorBatch: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

MemInstanceId: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

MemNumberOfSectors: EcucIntegerParamDef min = 1 max = 4294967295 defaultValue = 1 lowerMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

MemWritePageSize: EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1

EcucIntegerParamDef

MemBurstSettings: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MemSpecifiedEraseCycles: EcucIntegerParamDef

MemSectorBatchEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: MemInstance**

**[ECUC\_Mem\_00003] Definition of EcucParamConfContainerDef MemInstance** d

55 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+subContainer

max = 18446744073709551615 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0

upperMultiplicity = 1 MemMinReadSize:

+parameter

upperMultiplicity = 1 MemEraseSectorSize:

+parameter

upperMultiplicity = 1 MemStartAddress:

+parameter

+parameter

EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1

> MemEraseBurstSize: EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1

EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+destination

upperMultiplicity = 1 MemWriteBurstSize:

+parameter

MemMaxReadSize: upperMultiplicity = 1

EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

Mem: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

**Container Name** MemInstance **Parent Container** [Mem](#page-49-1)

**Parameter Name** MemInstanceId **Parent Container** [MemInstance](#page-55-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Batch** d

**Description** This container includes the Mem driver instance specific configuration parameters.

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[MemInstanceId](#page-55-1) 1 [\[ECUC\\_Mem\\_00007\]](#page-55-2)

[MemSectorBatch](#page-56-0) 1..\* Configuration description of a programmable sector or sector

<span id="page-55-2"></span>**[ECUC\_Mem\_00007] Definition of EcucIntegerParamDef MemInstanceId** d

Instance container short name.

**Link time** –

**Post-build time** –

**[ECUC\_Mem\_00009] Definition of EcucParamConfContainerDef MemSector**

56 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**Description** This value specifies the unique numeric identifier which is used to reference a Mem

**Pre-compile time** X All Variants

possible together.

<span id="page-55-1"></span>driver instance in case multiple devices of the same type shall be addressed by one Mem driver. This value will be assigned to the symbolic name derived of the Mem

will be one container for each Mem driver instance.

**Pre-compile time** X All Variants

<span id="page-55-0"></span>Its multiplicity describes the number of Mem driver instances of this Mem driver. There

batch. Sector batch means that homogenous and coherent sectors can be configured as one MemSector element. It is recommended to group as many identical sectors as

**Container Name** MemSectorBatch **Parent Container** [MemInstance](#page-55-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

element.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** MemEraseSectorSize **Parent Container** [MemSectorBatch](#page-56-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Size of this sector in bytes.

[MemEraseSectorSize](#page-56-1) 1 [\[ECUC\\_Mem\\_00013\]](#page-56-2) [MemMinReadSize](#page-57-0) 1 [\[ECUC\\_Mem\\_00011\]](#page-57-1) [MemNumberOfSectors](#page-57-2) 1 [\[ECUC\\_Mem\\_00010\]](#page-57-3) [MemSpecifiedEraseCycles](#page-57-4) 1 [\[ECUC\\_Mem\\_00022\]](#page-57-5) [MemStartAddress](#page-58-0) 1 [\[ECUC\\_Mem\\_00014\]](#page-58-1) [MemWritePageSize](#page-58-2) 1 [\[ECUC\\_Mem\\_00012\]](#page-58-3) [MemSectorBatchEcucPartitionRef](#page-59-0) 0..1 [\[ECUC\\_Mem\\_00028\]](#page-59-1)

[MemBurstSettings](#page-59-2) 0..1 Container for burst setting configuration parameters of the Mem driver.

<span id="page-56-2"></span>**[ECUC\_Mem\_00013] Definition of EcucIntegerParamDef MemEraseSectorSize** d

**Pre-compile time** X All Variants

A sector is the smallest erasable unit.

**Link time** –

**Post-build time** –

57 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**Description** Configuration description of a programmable sector or sector batch. Sector batch

**Link time** –

**Post-build time** –

<span id="page-56-0"></span>means that homogenous and coherent sectors can be configured as one MemSector

<span id="page-56-1"></span>A sector burst can be used for improved performance.

It is recommended to group as many identical sectors as possible together.

**Pre-compile time** X All Variants

<span id="page-57-1"></span>**[ECUC\_Mem\_00011] Definition of EcucIntegerParamDef MemMinReadSize** d

**Link time** –

**Post-build time** –

<span id="page-57-3"></span>**[ECUC\_Mem\_00010] Definition of EcucIntegerParamDef MemNumberOfSectors**

**Description** Number of contiguous sectors with identical values for MemSectorSize and MemPage

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-57-5"></span>**[ECUC\_Mem\_00022] Definition of EcucIntegerParamDef MemSpecifiedEraseCy-**

**Description** Number of erase cycles specified for the memory device (usually given in the device

<span id="page-57-4"></span>5

58 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

If this parameter is configured to be greater than 1, the sectors are grouped in a sector

<span id="page-57-0"></span>**Pre-compile time** X All Variants

**Parameter Name** MemMinReadSize **Parent Container** [MemSectorBatch](#page-56-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MemSpecifiedEraseCycles

data sheet).

**Parent Container** [MemSectorBatch](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** MemNumberOfSectors **Parent Container** [MemSectorBatch](#page-56-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

<span id="page-57-2"></span>Size.

batch.

**Value Configuration Class**

c

d

c

**cles** d

**Description** Smallest readable unit in bytes.

4

**Link time** –

**Post-build time** –

<span id="page-58-1"></span>**[ECUC\_Mem\_00014] Definition of EcucIntegerParamDef MemStartAddress** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-58-3"></span>**[ECUC\_Mem\_00012] Definition of EcucIntegerParamDef MemWritePageSize** d

<span id="page-58-2"></span>A write page is the smallest writeable unit.

**Link time** –

**Post-build time** –

59 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**Pre-compile time** X All Variants

<span id="page-58-0"></span>In case of a sector batch, the physical start address is the address of the first sector. The physical start address of the other sectors can be calculated by the MemSector

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MemStartAddress **Parent Container** [MemSectorBatch](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** MemWritePageSize **Parent Container** [MemSectorBatch](#page-56-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** Size of a write page of this sector in bytes.

**Value Configuration Class**

**Description** Physical start address of the sector (batch).

Size parameter.

**Value Configuration Class**

c

c

c

<span id="page-59-1"></span>**[ECUC\_Mem\_00028] Definition of EcucReferenceDef MemSectorBatchEcucPar-**

**Description** Maps the memory area defined by the sector batch to zero or one ECUC partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Container for burst setting configuration parameters of the Mem driver.

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[MemEraseBurstSize](#page-60-0) 1 [\[ECUC\\_Mem\\_00016\]](#page-60-1) [MemMaxReadSize](#page-60-2) 1 [\[ECUC\\_Mem\\_00018\]](#page-60-3) [MemWriteBurstSize](#page-60-4) 1 [\[ECUC\\_Mem\\_00017\]](#page-60-5)

60 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**[ECUC\_Mem\_00015] Definition of EcucParamConfContainerDef MemBurstSet-**

<span id="page-59-2"></span>A sector burst can be used for improved performance.

**Pre-compile time** X All Variants

<span id="page-59-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** MemSectorBatchEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [MemSectorBatch](#page-56-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** MemBurstSettings **Parent Container** [MemSectorBatch](#page-56-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**tings** d

**titionRef** d

<span id="page-60-1"></span>**[ECUC\_Mem\_00016] Definition of EcucIntegerParamDef MemEraseBurstSize** d

<span id="page-60-0"></span>performance and is typically (a subset of) a sector batch.

**Pre-compile time** X All Variants

batch must be aligned to the sector erase burst size.

To make use of the sector erase burst feature, the physical start address of the sector

**Description** Size of sector erase burst in bytes. A sector burst can be used for improved

**Link time** –

**Post-build time** –

<span id="page-60-3"></span>**[ECUC\_Mem\_00018] Definition of EcucIntegerParamDef MemMaxReadSize** d

**Description** This value specifies the maximum number of bytes the MemAcc module requests

**Link time** –

**Post-build time** –

<span id="page-60-5"></span>**[ECUC\_Mem\_00017] Definition of EcucIntegerParamDef MemWriteBurstSize** d

**Description** Size of page write/program burst in bytes. A sector burst can be used for improved

5

61 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

the write burst size.

<span id="page-60-4"></span>performance and is typically (a subset of) a sector batch.

To make use of the write burst feature, the physical start address must be aligned to

**Pre-compile time** X All Variants

<span id="page-60-2"></span>within one Mem read request.

**Parameter Name** MemEraseBurstSize **Parent Container** [MemBurstSettings](#page-59-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** MemWriteBurstSize **Parent Container** [MemBurstSettings](#page-59-2)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** MemMaxReadSize **Parent Container** [MemBurstSettings](#page-59-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Value Configuration Class**

c

c

4

**[ECUC\_Mem\_00020] Definition of EcucParamConfContainerDef MemPublished**

Note that these parameters do not have any configuration class setting, since they are

**Description** Additional published parameters not covered by CommonPublishedInformation

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Range** 1 .. 4294967295

**Scope / Dependency** scope: local

<span id="page-61-0"></span>**10.3 Published Information**

**Parent Container** [Mem](#page-49-1)

**Container Name** MemPublishedInformation

**Parameter Name** MemErasedValue **Parent Container** [MemPublishedInformation](#page-61-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Description** The contents of an erased memory cell.

<span id="page-61-1"></span>container.

published information.

**Parameter Name Multiplicity ECUC ID**

**Value Configuration Class Pre-compile time** X All Variants

[MemErasedValue](#page-61-2) 1 [\[ECUC\\_Mem\\_00021\]](#page-61-3)

<span id="page-61-3"></span>**[ECUC\_Mem\_00021] Definition of EcucIntegerParamDef MemErasedValue** d

**Link time** –

<span id="page-61-2"></span>5

62 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Information** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

4

63 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**Post-build time** –

**Scope / Dependency** scope: local

c

<span id="page-63-0"></span>**A Change history of AUTOSAR traceable items**

[\[ECUC\\_Mem\\_00024\]](#page-52-3) Definition of EcucStringParamDef MemNamePrefix

[\[ECUC\\_Mem\\_00025\]](#page-51-3) Definition of EcucEnumerationParamDef MemInvocation [\[ECUC\\_Mem\\_00026\]](#page-52-5) Definition of EcucBooleanParamDef MemUseFuncPtrTable [\[ECUC\\_Mem\\_00027\]](#page-53-1) Definition of EcucReferenceDef MemEcucPartitionRef

[\[ECUC\\_Mem\\_00029\]](#page-52-1) Definition of EcucFloatParamDef MemMainFunctionPeriod

[\[SWS\\_Mem\\_10010\]](#page-44-6) Definition of scheduled function Mem\_MainFunction [\[SWS\\_Mem\\_10017\]](#page-42-3) Definition of API function Mem\_HwSpecificService

[\[SWS\\_Mem\\_10024\]](#page-33-2) Definition of API function Mem\_Suspend [\[SWS\\_Mem\\_10025\]](#page-34-4) Definition of API function Mem\_Resume

[\[ECUC\\_Mem\\_00028\]](#page-59-1) Definition of EcucReferenceDef MemSectorBatchEcucPartitionRef

**Table A.1: Added Specification Items in R24-11**

**Table A.2: Changed Specification Items in R24-11**

**Table A.3: Deleted Specification Items in R24-11**

64 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**AUTOSAR Release R24-11**

<span id="page-63-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-63-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-63-4"></span>**A.1.3 Deleted Specification Items in R24-11**

**Number Heading**

**Number Heading**

**Number Heading**

[SWS\_Mem\_00065]

<span id="page-63-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-64-0"></span>**A.2 Traceable item history of this document according to**

[\[SWS\\_Mem\\_00093\]](#page-20-3) [\[SWS\\_Mem\\_00094\]](#page-21-3) [\[SWS\\_Mem\\_00095\]](#page-22-3) [\[SWS\\_Mem\\_00096\]](#page-23-3)

[SWS\_Mem\_00003] [SWS\_Mem\_00008] [SWS\_Mem\_00014] [SWS\_Mem\_00019] [SWS\_Mem\_00021] [SWS\_Mem\_00068] [SWS\_Mem\_00085] [SWS\_Mem\_00086]

65 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

**AUTOSAR Release R23-11**

<span id="page-64-1"></span>**A.2.1 Added Specification Items in R23-11**

<span id="page-64-2"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-64-3"></span>**A.2.3 Deleted Specification Items in R23-11**

[SWS\_Mem\_10019]

[\[SWS\\_Mem\\_10004\]](#page-29-4) [\[SWS\\_Mem\\_10011\]](#page-32-4) [\[SWS\\_Mem\\_10020\]](#page-27-4)

<span id="page-65-0"></span>**B Not applicable requirements**

66 of 66 Document ID 1018: AUTOSAR\_CP\_SWS\_MemoryDriver

No content.