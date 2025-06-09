• Renamed MEM\_JOB\_PENDING into MEM\_E\_JOB\_PENDING for DET

• Additional DET checks added • Minor corrections and bugfixes

**Document Title** Specification of Memory Driver

**Document Change History**

1 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

errors

• Editorial changes

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1018

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related Documentation](#page-9-0) 10

[4 Constraints and Assumptions](#page-10-0) 11

[5 Dependencies to Other Modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional Specification](#page-17-0) 18

3 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

[7.1 Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Key Aspects](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Functional Elements](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Job Management](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1.1 Job Status/Job Results](#page-18-0) . . . . . . . . . . . . . . . . . 19 [7.2.1.2 Job Suspend/Resume](#page-19-0) . . . . . . . . . . . . . . . . . 20 [7.2.2 Hardware Specific Services](#page-19-1) . . . . . . . . . . . . . . . . . . . 20 [7.2.3 Multi Memory Device Instance Support](#page-19-2) . . . . . . . . . . . . 20 [7.2.4 Dynamic Driver Activation](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.2.5 Service Invocation](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.5.1 Direct Invocation](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.2.5.2 Indirect Invocation](#page-21-1) . . . . . . . . . . . . . . . . . . . 22 [7.2.6 Binary Image Format](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.6.1 Header](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.6.2 Service Function Pointer Table](#page-23-0) . . . . . . . . . . . . 24 [7.2.6.3 Delimiter](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.7 Optional Services](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3 Module Handling](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.1 Initialization](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.2 Scheduling](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.3 ECC Handling](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4 General Design Rules](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.1 Address Alignment](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27

[5.1 SPI Driver](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Physical Segmentation](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input Documents & Related Standards and Norms](#page-9-1) . . . . . . . . . . . 10 [3.2 Related Specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 General Limitations](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Implementation Limitations](#page-10-3) . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Memory Test Capabilities](#page-10-4) . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to Car Domains](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.4.2 64-Bit Support](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5 Error Classification](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.1 Development Errors](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.2 Runtime Errors](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.3 Transient Faults](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.4 Production Errors](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.5 Extended Production Errors](#page-27-3) . . . . . . . . . . . . . . . . . . . 28

[8 API Specification](#page-28-0) 29

[8.1 Imported Types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Type Definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.1 Mem\\_AddressType](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.2 Mem\\_ConfigType](#page-28-4) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.3 Mem\\_DataType](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.4 Mem\\_InstanceIdType](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.5 Mem\\_JobResultType](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.6 Mem\\_LengthType](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.7 Mem\\_HwServiceIdType](#page-30-1) . . . . . . . . . . . . . . . . . . . . . 31 [8.3 Function Definitions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1 Synchronous Functions](#page-30-3) . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1.1 Mem\\_Init](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1.2 Mem\\_DeInit](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.1.3 Mem\\_GetVersionInfo](#page-32-0) . . . . . . . . . . . . . . . . . . 33 [8.3.1.4 Mem\\_GetJobResult](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [8.3.1.5 Mem\\_Suspend](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.1.6 Mem\\_Resume](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.3.1.7 Mem\\_PropagateError](#page-35-0) . . . . . . . . . . . . . . . . . 36 [8.3.2 Asynchronous Functions](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [8.3.2.1 Mem\\_Read](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.2.2 Mem\\_Write](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.2.3 Mem\\_Erase](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.2.4 Mem\\_BlankCheck](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [8.3.2.5 Mem\\_HwSpecificService](#page-41-0) . . . . . . . . . . . . . . . 42

[8.4 Callback Notifications](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5 Scheduled Functions](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5.1 Mem\\_MainFunction](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6 Expected Interfaces](#page-42-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.1 Mandatory Interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.2 Optional Interfaces](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.3 Configurable Interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . . . 44

[9 Sequence Diagrams](#page-44-0) 45

[10 Configuration Specification](#page-46-0) 47

4 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

[9.1 Hardware Specific Error Handling](#page-44-1) . . . . . . . . . . . . . . . . . . . . . 45 [9.2 ECC Handling Example Sequence](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46

[10.1 How to Read this Chapter](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47

[10.2 Containers and Configuration Parameters](#page-46-2) . . . . . . . . . . . . . . . . 47 [10.2.1 Mem](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.2 MemInstance](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.3 Published Information](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

5 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Known Limitations**

6 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-6-0"></span>**1 Introduction and Functional Overview**

EEPROM, phase change memory (PCM) and ferro electric RAM.

ground OTA software update which require code memory access.

NVM

FEE EA

AUTOSAR Basic Software module Memory Driver (Mem).

devices like reading, writing, erasing and blank checking.

e.g. via a serial peripheral interface.

upper layers:

This specification describes the functionality, API and the configuration for the

The Memory Driver provides the basic services for accessing different kinds of memory

Although flash memory is still the most common non-volatile memory technology, the Memory Driver specification considers all relevant memory device technologies like

To harmonize the memory access for the upper layers, the Memory Driver specification also covers access of RAM. Aside from microcontroller internal memory devices, the Memory Device specification can also be applied to external memory devices attached,

In contrast to the Flash and EEPROM Driver specification, the Memory Driver specification explicitly covers also code memory access to support new use cases like back-

Figure [1.1](#page-6-1) shows an example architectural overview with different Memory Drivers and

MEMACC

MEM\_DFLS MEM\_EEP MEM\_PFLS MEM\_EXFLS

<span id="page-6-1"></span>**Figure 1.1: MemAcc Architecture Example**

7 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

MEMIF BNDM OTA Client

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

ECC Error Correction Code

ABI Application Binary Interface BndM Bulk Non-Volatile Data Manager

**Abbreviation / Acronym Description**

**Terms Description**

Memory Device Group of banks

Bank Group of sector batches

area.

Sector Smallest erasable memory unit (in bytes)

Sector Batch Aggregation of sectors with uniform size

The glossary below includes acronyms and abbreviations relevant to the Mem driver

FOTA Firmware Over The Air - remote firmware update using wireless

SOTA Software Over The Air - remote software update using wireless

Job Request Memory access request by an upper layer module for an address

Page Burst Aggregated access of memory pages for improved performance

Read Page Smallest readable unit of a memory device (in bytes)

Sector Burst Aggregation of sectors for improved erase performance

8 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

read operation in one memory bank while at the same time a

Typically multiple physical memory sectors are combined to one

In case a memory technology is segmented in sectors, a bank is an instance of a sector batch group in which no read-while-write operation is permitted. In case of a flash memory device, this

In case a memory device technology has a physical segmentation, some memory devices provide an optimized access method to read or write multiple pages at a time. Page burst denotes the aggregation of memory pages used for the access optimization.

Some memory device technologies must be accessed considering a physical segmentation. Hence a byte-wise access is not possible for all memory device technologies. This term defines

Some memory device technologies require an explicit physical erase operation before the memory can be written. A sector defines the minimum size of such an erase unit. Depending on the memory device, sectors can be either uniform- or variable-sized.

Logical aggregation of contiguous sectors with the same size.

by erasing an aggregation of sectors in one step.

In case a memory technology needs a physical erase operation, some devices provide an erase performance optimization

the minimum size that needs to be read in one access.

write/erase operation takes place in another bank

typically maps to an individual flash controller.

communication

communication

Address Area Contiguous memory area in the logical address space

logical address area.

HSM Hardware Security Module - dedicated security MCU core OTA Over The Air - general term for wireless communication between OEM backend and vehicle RWW Read While Write - capability of a memory device to perform a

Sector Burst

**Terms Description**

<span id="page-8-0"></span>**2.1 Physical Segmentation**

terms:

Byte/Word

Page

Sub Address Area Contiguous memory area in the logical address space mapped

Figure [2.1](#page-8-1) gives an overview of the physical segmentation and the according technical

**Figure 2.1: Overview of Physical Segmentation**

9 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Page Burst

Write Page Smallest writeable unit of a memory device (in bytes)

to a sector batch of one memory device.

Some memory device technologies must be accessed considering a physical segmentation. Hence a byte-wise access is not possible for all memory device technologies. This term defines

the minimum size that needs to be written in one access.

<span id="page-8-1"></span>Sector Bank Device

Sector Batch

<span id="page-9-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-9-2"></span>**3.2 Related Specification**

quired specification for Mem driver.

AUTOSAR\_SWS\_BSWGeneral

<span id="page-9-6"></span>[4] Requirements on AUTOSAR Features

AUTOSAR\_SRS\_BSWGeneral

General], which is also valid for Mem driver.

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

<span id="page-9-5"></span>[3] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_SRS\_MemoryHWAbstractionLayer

<span id="page-9-7"></span>[5] General Requirements on Basic Software Modules

<span id="page-10-0"></span>**4 Constraints and Assumptions**

The following constraints apply for the Mem driver:

sectors/sector bursts for flash memory.

i.e. pages and sectors for flash memory.

Access Module.

cation.

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-2"></span>**4.1.1 General Limitations**

<span id="page-10-3"></span>**4.1.2 Implementation Limitations**

not use any internal buffers.

<span id="page-10-4"></span>**4.1.3 Memory Test Capabilities**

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

11 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

The following implementation limitations apply for the Mem driver:

<span id="page-11-0"></span>**4.2 Applicability to Car Domains**

either store data or perform a software update.

The Mem driver can be used in any domain application that needs memory access to

12 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-12-0"></span>**5 Dependencies to Other Modules**

Mem driver uses an existing MCAL SPI handler/driver.

Typically, external memory devices are connected via a serial bus like SPI (serial peripheral interface). To access such devices, a driver for the SPI peripheral in the microcontroller is needed to access the external memory device. Depending on the implementation of the Mem driver, the SPI driver might be part of the Mem driver or the

13 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-12-1"></span>**5.1 SPI Driver**

[\[SWS\\_Mem\\_00088\]](#page-25-5)

[\[SWS\\_Mem\\_10009\]](#page-32-2)

[\[SWS\\_Mem\\_00033\]](#page-25-6)

[\[SWS\\_Mem\\_00033\]](#page-25-6)

[\[SWS\\_Mem\\_00066\]](#page-18-1)

[\[SWS\\_Mem\\_00002\]](#page-32-3) [\[SWS\\_Mem\\_00004\]](#page-36-2) [\[SWS\\_Mem\\_00005\]](#page-36-3) [\[SWS\\_Mem\\_00006\]](#page-37-1) [\[SWS\\_Mem\\_00007\]](#page-37-2) [\[SWS\\_Mem\\_00009\]](#page-38-1) [\[SWS\\_Mem\\_00010\]](#page-38-2) [\[SWS\\_Mem\\_00011\]](#page-38-3) [\[SWS\\_Mem\\_00012\]](#page-38-4) [\[SWS\\_Mem\\_00013\]](#page-38-5) [\[SWS\\_Mem\\_00015\]](#page-39-0) [\[SWS\\_Mem\\_00016\]](#page-39-1) [\[SWS\\_Mem\\_00017\]](#page-39-2) [\[SWS\\_Mem\\_00018\]](#page-39-3) [\[SWS\\_Mem\\_00020\]](#page-35-1) [\[SWS\\_Mem\\_00022\]](#page-40-1) [\[SWS\\_Mem\\_00023\]](#page-40-2) [\[SWS\\_Mem\\_00024\]](#page-40-3) [\[SWS\\_Mem\\_00025\]](#page-41-1) [\[SWS\\_Mem\\_00026\]](#page-42-4) [\[SWS\\_Mem\\_00027\]](#page-42-5) [\[SWS\\_Mem\\_00033\]](#page-25-6) [\[SWS\\_Mem\\_00072\]](#page-37-3) [\[SWS\\_Mem\\_00090\]](#page-32-4) [\[SWS\\_Mem\\_00091\]](#page-33-1) [\[SWS\\_Mem\\_00092\]](#page-34-1)

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-5"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall

<span id="page-13-6"></span>**[SRS\_BSW\_00003]** All software modules shall

<span id="page-13-4"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall

<span id="page-13-3"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

<span id="page-13-1"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-13-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

The following tables reference the requirements specified in [\[3\]](#page-9-5), [\[4\]](#page-9-6), [\[5\]](#page-9-7) and [\[2\]](#page-9-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

dependent layer

information

include files

Modules shall provide configuration rules and

organize the BSW in a hardware independent and a hardware

provide version and identification

perform a pre-processor check of the versions of all imported

constraints to enable plausibility

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall check passed API

14 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

parameters for validity

[\[SWS\\_Mem\\_00003\]](#page-36-4) [\[SWS\\_Mem\\_00008\]](#page-38-6) [\[SWS\\_Mem\\_00014\]](#page-39-4) [\[SWS\\_Mem\\_00019\]](#page-35-2) [\[SWS\\_Mem\\_00021\]](#page-40-4) [\[SWS\\_Mem\\_00068\]](#page-41-2) [\[SWS\\_Mem\\_00085\]](#page-33-2) [\[SWS\\_Mem\\_00086\]](#page-34-2)

[\[SWS\\_Mem\\_10000\]](#page-28-5)

[\[SWS\\_Mem\\_10020\]](#page-28-6) [\[SWS\\_Mem\\_10021\]](#page-43-3) [\[SWS\\_Mem\\_10022\]](#page-43-4)

[\[SWS\\_Mem\\_00079\]](#page-31-1) [\[SWS\\_Mem\\_00080\]](#page-33-3) [\[SWS\\_Mem\\_00081\]](#page-34-3) [\[SWS\\_Mem\\_00082\]](#page-19-3) [\[SWS\\_Mem\\_00083\]](#page-33-4) [\[SWS\\_Mem\\_00084\]](#page-34-4)

[\[SWS\\_Mem\\_10024\]](#page-33-5) [\[SWS\\_Mem\\_10025\]](#page-34-5)

[\[SWS\\_Mem\\_00035\]](#page-26-5)

[\[SWS\\_Mem\\_00001\]](#page-31-2) [\[SWS\\_Mem\\_10008\]](#page-30-5) [\[SWS\\_Mem\\_10018\]](#page-31-3)

[\[SWS\\_Mem\\_10010\]](#page-42-6) [\[SWS\\_Mem\\_10012\]](#page-36-5) [\[SWS\\_Mem\\_10013\]](#page-37-4) [\[SWS\\_Mem\\_10014\]](#page-38-7) [\[SWS\\_Mem\\_10016\]](#page-40-5) [\[SWS\\_Mem\\_10017\]](#page-41-3)

[\[SWS\\_Mem\\_00070\]](#page-24-2) [\[SWS\\_Mem\\_10012\]](#page-36-5) [\[SWS\\_Mem\\_10013\]](#page-37-4) [\[SWS\\_Mem\\_10014\]](#page-38-7) [\[SWS\\_Mem\\_10016\]](#page-40-5) [\[SWS\\_Mem\\_10017\]](#page-41-3)

[\[SWS\\_Mem\\_00029\]](#page-18-2) [\[SWS\\_Mem\\_00030\]](#page-18-3) [\[SWS\\_Mem\\_00031\]](#page-18-4) [\[SWS\\_Mem\\_00063\]](#page-18-5) [\[SWS\\_Mem\\_00067\]](#page-18-6) [\[SWS\\_Mem\\_00076\]](#page-18-7) [\[SWS\\_Mem\\_00077\]](#page-18-8) [\[SWS\\_Mem\\_00078\]](#page-19-4) [\[SWS\\_Mem\\_10011\]](#page-32-5) [\[SWS\\_Mem\\_10019\]](#page-29-3)

**Requirement Description Satisfied by**

<span id="page-14-10"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-14-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

configurable

for initialization

functions

services

driver shall provide

<span id="page-14-6"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-14-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-0"></span>**[SRS\_MemHwAb\_-**

**14031]**

**14034]**

**14036]**

**14037]**

**14038]**

**14039]**

**14040]**

module is called

single parameter

<span id="page-14-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Mem\\_00052\]](#page-26-4)

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

to a configuration structure as

exclusively for one module shall be separated into a dedicated

<span id="page-14-5"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Mem\\_00065\]](#page-27-4)

The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous operation

MemAcc module shall allow the configuration of the priority for different logical address areas

Mem driver shall be statically

MemAcc module and Mem driver shall provide an interface

MemAcc module and Mem

MemAcc module and Mem driver shall support optional

MemAcc module and Mem driver shall provide a synchronous status function

15 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

asynchronous memory access

[\[SWS\\_Mem\\_10026\]](#page-30-6)

[\[SWS\\_Mem\\_00060\]](#page-19-5) [\[SWS\\_Mem\\_10004\]](#page-29-4)

[\[SWS\\_Mem\\_00038\]](#page-20-2) [\[SWS\\_Mem\\_00039\]](#page-20-3) [\[SWS\\_Mem\\_00040\]](#page-22-1) [\[SWS\\_Mem\\_00041\]](#page-22-2) [\[SWS\\_Mem\\_00042\]](#page-22-3) [\[SWS\\_Mem\\_00043\]](#page-22-4) [\[SWS\\_Mem\\_00044\]](#page-23-1) [\[SWS\\_Mem\\_00045\]](#page-23-2) [\[SWS\\_Mem\\_00046\]](#page-23-3) [\[SWS\\_Mem\\_00048\]](#page-24-3) [\[SWS\\_Mem\\_00051\]](#page-24-4) [\[SWS\\_Mem\\_00073\]](#page-23-4)

[\[SWS\\_Mem\\_00036\]](#page-26-6) [\[SWS\\_Mem\\_00037\]](#page-26-7) [\[SWS\\_Mem\\_10002\]](#page-28-7) [\[SWS\\_Mem\\_10007\]](#page-30-7)

[\[SWS\\_Mem\\_00001\]](#page-31-2)

[\[SWS\\_Mem\\_00038\]](#page-20-2) [\[SWS\\_Mem\\_00041\]](#page-22-2) [\[SWS\\_Mem\\_00042\]](#page-22-3) [\[SWS\\_Mem\\_00043\]](#page-22-4) [\[SWS\\_Mem\\_00044\]](#page-23-1) [\[SWS\\_Mem\\_00045\]](#page-23-2) [\[SWS\\_Mem\\_00046\]](#page-23-3) [\[SWS\\_Mem\\_00048\]](#page-24-3) [\[SWS\\_Mem\\_00051\]](#page-24-4) [\[SWS\\_Mem\\_00073\]](#page-23-4)

[\[SWS\\_Mem\\_00057\]](#page-17-5) [\[SWS\\_Mem\\_00059\]](#page-17-6)

[\[SWS\\_Mem\\_00061\]](#page-35-3) [\[SWS\\_Mem\\_10015\]](#page-35-4)

[\[SWS\\_Mem\\_00053\]](#page-19-6) [\[SWS\\_Mem\\_10017\]](#page-41-3)

[\[SWS\\_Mem\\_00087\]](#page-31-4)

**Requirement Description Satisfied by**

types of memory

memory device

MemAcc module shall support multiple Mem drivers for different

Mem driver and shall support multiple instances of the same

MemAcc module and Mem driver shall provide measures for

dynamic driver activation

MemAcc module and Mem driver shall provide support for

MemAcc module shall provide optional support for the initialization and main function triggering of memory drivers

Mem driver shall use a standard binary format for dynamic driver

Mem driver shall handle only

Mem driver shall provide a function to a system ECC handle

to propagate ECC errors

specific functionalities

*Initialization functions*

MemAcc module and Mem driver shall provide a generic function to access the hardware

Check parameters passed to

Mem driver shall not buffer data [\[SWS\\_Mem\\_10003\]](#page-29-5)

Module abbreviation [\[SWS\\_Mem\\_00074\]](#page-28-8)

Module implementation prefix [\[SWS\\_Mem\\_00074\]](#page-28-8)

16 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

one job at one time

64-Bit address range

activation

<span id="page-15-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-10"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-0"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-12"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-15-11"></span>**[SWS\_BSW\_-**

<span id="page-15-6"></span>**[SWS\_BSW\_-**

<span id="page-15-7"></span>**[SWS\_BSW\_-**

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

**00050]**

**00101]**

**00102]**

**Requirement Description Satisfied by**

General file naming convention [\[SWS\\_Mem\\_00074\]](#page-28-8)

File names are non-ambiguous [\[SWS\\_Mem\\_00074\]](#page-28-8)

17 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-16-0"></span>**[SWS\_BSW\_-**

<span id="page-16-1"></span>**[SWS\_BSW\_-**

**00103]**

**00171]**

<span id="page-17-0"></span>**7 Functional Specification**

<span id="page-17-1"></span>**7.1 Overview**

possible.

<span id="page-17-2"></span>**7.1.1 Key Aspects**

• Support of code memories

• Dynamic activation of Mem drivers

• Support of optional memory services

• Multi instance support

• 64-Bit device support

<span id="page-17-3"></span>**7.2 Functional Elements**

<span id="page-17-4"></span>**7.2.1 Job Management**

*[\(SRS\\_MemHwAb\\_14050\)](#page-15-0)*

This chapter defines the behavior of the Mem driver.

tation of the underlying memory device technology.

The API of the module is defined in chapter [8,](#page-28-0) while the configuration is defined in [10.](#page-46-0)

The Mem driver's task is the low level memory access based on the physical segmen-

The API of the Mem driver is memory device technology independent and thus provides

All high level functionality like cross-segment operations are handled by the Memory Access Module to keep the complexity and the footprint of the Mem drivers as small as

a memory device agnostic interface to the Memory Access Module upper layer.

• Harmonized, memory device agnostic upper layer interface

• Generic interface for providing memory device specific services

*layer, there is no need to implement a job queue in the Mem driver.*

<span id="page-17-5"></span>**[SWS\_Mem\_00057]** dA Mem driver instance shall allow only one job request at a time.c

*Note: Since the MemAcc module takes care about the job management of the upper*

<span id="page-17-6"></span>**[SWS\_Mem\_00059]** dIf the Mem driver is not able to process a job request, e.g. due to a pending request or due to an invalid parameter, the job request shall be rejected

18 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

by an E\_NOT\_OK return code.c*[\(SRS\\_MemHwAb\\_14050\)](#page-15-0)*

result of the last processed job.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

be set to MEM\_JOB\_PENDING.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

status shall be set to MEM\_JOB\_OK.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

be set to MEM\_ECC\_CORRECTED.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

*[14040\)](#page-14-0)*

<span id="page-18-0"></span>**7.2.1.1 Job Status/Job Results**

*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

<span id="page-18-1"></span>**[SWS\_Mem\_00066]** dAll job requests triggered by asynchronous Mem driver services

<span id="page-18-5"></span>**[SWS\_Mem\_00063]** dIf the memory hardware provides ECC information, the Mem driver shall check for uncorrectable ECC errors and set the job result code to MEM\_ECC\_UNCORRECTED and abort the current job processing.c*[\(SRS\\_MemHwAb\\_-](#page-14-0)*

The Mem driver provides the [Mem\\_GetJobResult](#page-32-6) service to retrieve the current job processing status as well as the result of the last processed job. Once a new job is processed, the result of the last processed job gets overwritten by the current status/result.

<span id="page-18-2"></span>**[SWS\_Mem\_00029]** dThe Mem driver shall keep track of the job processing and the

<span id="page-18-3"></span>**[SWS\_Mem\_00030]** dOnce a job request is accepted, the job processing status shall

<span id="page-18-6"></span>**[SWS\_Mem\_00067]** dAfter a job was successfully processed, the job processing

<span id="page-18-4"></span>**[SWS\_Mem\_00031]** dIn case a pending job was not able to complete, the job

<span id="page-18-7"></span>**[SWS\_Mem\_00076]** dIn case the job processing was completed but the results of the last Mem job didn't meet the expected result, e.g. a blank check operation was applied on a non-blank memory area, the job result shall be set to MEM\_INCONSISTENT.c

<span id="page-18-8"></span>**[SWS\_Mem\_00077]** dIf the memory hardware supplies ECC information, the Mem driver shall check for correctable ECC errors and, in the case of correctable ECC errors, continue with the job processing. After completion of the job, the job result shall

19 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

processing status shall be set to MEM\_JOB\_FAILED.c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

shall be executed within the [Mem\\_MainFunction](#page-42-7).c*[\(SRS\\_BSW\\_00172\)](#page-13-1)*

<span id="page-19-4"></span>**[SWS\_Mem\_00078]** dIn case the last memory operation didn't complete due to an uncorrectable ECC error, the job result shall be set to MEM\_ECC\_UNCORRECTED.c*[\(SRS\\_-](#page-14-0)*

To reduce delays for prioritizing memory accesses, the Mem driver provides services

<span id="page-19-3"></span>**[SWS\_Mem\_00082]** dIn case a memory device provides a hardware-based suspend/resume mechanism, the Mem driver shall utilize the hardware capabilities to implement the [Mem\\_Suspend](#page-33-6) and [Mem\\_Resume](#page-34-6) services. If no hardware suspend/resume support is available, the [Mem\\_Suspend](#page-33-6) and [Mem\\_Resume](#page-34-6) services shall return

*Note: For the hardware-based suspend/resume operation, it is expected, that the suspend/resume operation is completely handled by the memory hardware (no persistance of any state information needed in software, etc.) and there is no restriction regarding the intermediate operation that is issued while the device is in suspend state. If the hardware does not provide such features, prioritization is only possible based on*

To support memory device specific services, Mem driver implementations can provide

Figure [9.1](#page-44-2) shows a typical use case for using a hardware specific service to implement

<span id="page-19-6"></span>**[SWS\_Mem\_00053]** dAll hardware specific routines shall be accessed by the

<span id="page-19-5"></span>**[SWS\_Mem\_00060]** dThe Mem driver implementation shall support multiple instances

*Note: For the OTA software update use case, multiple memory devices of the same*

20 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Mem\_HwSpecificService() service.c*[\(SRS\\_MemHwAb\\_14056\)](#page-15-1)*

*[MemHwAb\\_14040\)](#page-14-0)*

<span id="page-19-0"></span>**7.2.1.2 Job Suspend/Resume**

*the physical memory segmentation.*

<span id="page-19-1"></span>**7.2.2 Hardware Specific Services**

a hardware specific error handling.

<span id="page-19-2"></span>**7.2.3 Multi Memory Device Instance Support**

*type are used to expand the memory resources.*

of the same memory device.c*[\(SRS\\_MemHwAb\\_14043\)](#page-15-2)*

hardware specific services.

for suspending/resuming memory operations.

E\_MEM\_SERVICE\_NOT\_AVAIL.c*[\(SRS\\_MemHwAb\\_14031\)](#page-14-1)*

<span id="page-20-0"></span>**7.2.4 Dynamic Driver Activation**

There are two options to support this use case:

image format is defined in chapter [7.2.6.](#page-21-2)

*[MemHwAb\\_14045\)](#page-15-3)*

<span id="page-20-1"></span>**7.2.5 Service Invocation**

• Direct service invocation

*binary.*

invocation:

To support use cases where the Mem driver shall not be permanently available, i.e. to prevent accidental overwriting of memory areas, the Mem driver shall provide mea-

Both options require that the Mem driver is compiled as a separate binary. In case the Mem driver binary is part of the application image, the Mem driver binary image should to be encrypted, e.g. by a XOR operation and only be decrypted in RAM if the Mem driver shall be activated. The download or decryption operation of the Mem driver must

To provide interoperability of different Mem driver implementations, the Mem drivers need to build according to standardized binary image format. The Mem driver binary

<span id="page-20-3"></span>**[SWS\_Mem\_00039]** dIf built as a separate image, the Mem driver shall be completely self contained, i.e. it must not call any library or any other external functions.c*[\(SRS\\_-](#page-15-3)*

*Note: Since the Mem driver is running in a different context than it was built, it must not depend on any external functions or libraries. Therefore, the development error detection mechanisms is not available in case the Mem driver is built as a separate*

<span id="page-20-2"></span>**[SWS\_Mem\_00038]** dThe Mem driver shall provide two ways for the service function

*Note: Some use cases like OTA background software update might require dynamic Mem driver activation using the indirect service invocation while simple use cases like*

21 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

• Indirect service invocation by a function pointer table

c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

*NVM data storage want to use direct service invocation.*

sures that allow dynamic activation or download of Mem drivers.

• Copy/decrypt a Mem driver ROM binary image into RAM

be implemented as a CDD and is not covered by this specification.

• Download of a Mem driver binary image into RAM

<span id="page-21-0"></span>**7.2.5.1 Direct Invocation**

by the MemAcc module.

scribed in chapter [7.2.4.](#page-20-0)

is split into five parts:

• Delimiter

Delimiter Delimiter Pattern

Header Unique ID Header Address Flags Delimiter Address

<span id="page-21-1"></span>**7.2.5.2 Indirect Invocation**

<span id="page-21-2"></span>**7.2.6 Binary Image Format**

• Service function pointer table

• Service function implementation

• Header, containing management information

Figure [7.1](#page-21-3) shows an overview of the Mem driver binary image:

In case the Mem driver service functions are directly invoked, the Mem driver is linked with the application software and the Mem driver service functions are directly called

The indirect service invocation is needed for the dynamic driver activation feature de-

This chapter specifies the Mem driver binary image format. The binary image format

Header

Service Function Pointer Table

Service Implementation

<span id="page-21-3"></span>Delimiter

**Figure 7.1: Binary Image Format Overview**

22 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Binary Image

AUTOSAR CP R22-11

Service Function Pointer Table Mem\_Init Service Function Ptr Mem\_MainFunction Service Function Ptr Mem\_GetJobResult Service Function Ptr Mem\_Read Service Function Ptr ... Mem\_HwSpecificService Function Ptr

<span id="page-22-1"></span>**[SWS\_Mem\_00040]** dSince Mem drivers are always hardware/CPU specific, the byte order of data fields and address information within the Mem driver binary shall follow

<span id="page-22-2"></span>**[SWS\_Mem\_00041]** dThe header part of the Mem driver binary shall follow the structure defined in table [7.1.](#page-22-5) The size of the address information depends on the configured MemAcc\_AddressType (4 or 8 bytes).c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_-](#page-15-4)*

0 8 Unique ID Mem driver unique identifier - used to validate Mem driver version information, etc.

16 4/8 Header address Start address of Mem driver image header - used to verify consistency of

20/24 4/8 Delimiter address Address of Mem driver binary image delimiter pattern - used to validate if the binary is complete.

**Table 7.1: Header Binary Format**

<span id="page-22-3"></span>**[SWS\_Mem\_00042]** dThe unique identifier is used for unique identification of Mem drivers. The format of the unique identifier shall follow the structure defined in table

0 2 ABI version BCD-encoded Mem driver binary interface version. Any change of the

**Table 7.2: Unique ID Format**

<span id="page-22-4"></span>**[SWS\_Mem\_00043]** dThe ABI version of a Mem driver following this specification shall

23 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Mem driver RAM buffer/ROM image location.

interface version will also require an update of the MemAcc module.

8 8 Flags Flags used for additional development error detection.

the standard CPU byte order.c*[\(SRS\\_MemHwAb\\_14045\)](#page-15-3)*

<span id="page-22-0"></span>**7.2.6.1 Header**

*Size [bytes]*

<span id="page-22-7"></span>**7.2.6.1.1 Unique ID**

*Size [bytes]*

*[14049\)](#page-15-4)*

<span id="page-22-5"></span>*Offset [bytes]*

<span id="page-22-6"></span>*Offset [bytes]*

*Note: Avoid unnecessary address/data format conversions.*

*Name Description*

[7.2.](#page-22-6)c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

*Name Description*

2 2 Vendor ID Standard AUTOSAR vendor identification. 4 4 Driver ID Vendor specific driver identification.

be 0001.c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

**7.2.6.1.2 Header Address**

**7.2.6.1.3 Flags**

*Size [bits]*

**7.2.6.1.4 Delimiter Address**

<span id="page-23-0"></span>**7.2.6.2 Service Function Pointer Table**

reference the Mem driver service functions.

*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

<span id="page-23-5"></span>*Offset [bits]*

<span id="page-23-1"></span>**[SWS\_Mem\_00044]** dThe header address is used for development error checks to verify the consistency of the linked Mem driver binary image with the location of the

In case of a relocatable/position independent Mem driver binary, the header address shall be set to zero, otherwise, the header address shall hold the physical start address

<span id="page-23-2"></span>**[SWS\_Mem\_00045]** dThe flag part of the Mem driver header is a bit-field which holds

The format of the flag bit-field shall follow the structure defined in table [7.3.](#page-23-5)c*[\(SRS\\_-](#page-15-3)*

consistency checks can be done.

**Table 7.3: Flag Format**

<span id="page-23-3"></span>**[SWS\_Mem\_00046]** dThe delimiter address part of the Mem driver header is used for development error checks to verify that the Mem driver binary is complete by checking

In case of a relocatable/position independent Mem driver binary, the delimiter address shall be set to zero, otherwise, the delimiter address shall hold the physical address of

<span id="page-23-4"></span>**[SWS\_Mem\_00073]** dThe function pointer table is a standardized structure used to

The format of function pointer table shall follow the structure defined in table [7.4.](#page-24-5)c

24 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

0 1 Relocatable binary If this bit is set, the Mem driver binary is relocatable and no address

of the Mem driver binary.c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

RAM buffer which is used for execution of the Mem driver.

additional information for develop error checks.

*[MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

32 32 Vendor specific Vendor specific flags.

*Name Description*

1 31 Reserved Reserved by this specification - shall be 0.

the delimiter pattern linked to the end of the Mem driver binary.

the delimiter pattern.c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

<span id="page-24-5"></span>*Entry Name Description*

*Mem driver and the MemAcc module.*

<span id="page-24-0"></span>**7.2.6.3 Delimiter**

<span id="page-24-1"></span>**7.2.7 Optional Services**

as defined in chapter [8.3.](#page-30-2)

*[MemHwAb\\_14039\)](#page-14-2)*

are available.

 Init service pointer Function pointer to Mem driver Init service. DeInit service pointer Function pointer to Mem driver DeInit service. MainFunction service pointer Function pointer to Mem driver MainFunction service. GetJobResult service pointer Function pointer to Mem driver GetJobResult service.

5 Read service pointer Function pointer to Mem driver Read service. 6 Write service pointer Function pointer to Mem driver Write service. 7 Erase service pointer Function pointer to Mem driver Erase service.

chine/CPU specific.c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

 PropagateError service pointer Function pointer to Mem driver PropagateError service. BlankCheck service pointer Function pointer to Mem driver BlankCheck service. Suspend service pointer Function pointer to Mem driver Suspend service. Resume service pointer Function pointer to Mem driver Resume service.

12 HwSpecificService service pointer Function pointer to Mem driver HwSpecificService service. **Table 7.4: Function Pointer Table**

<span id="page-24-3"></span>**[SWS\_Mem\_00048]** dThe size of the Mem driver function pointers shall be ma-

*Note: The system integrator has to ensure to use the same memory model for the*

The delimiter field marks the end of the Mem driver binary image. The format of the

<span id="page-24-4"></span>**[SWS\_Mem\_00051]** dThe value of the delimiter field shall be the ones' complement of

Since not all Mem driver services are relevant for all memory device technologies, the Mem driver provides mechanisms to indicate to the MemAcc module which services

Independent, if a service is relevant, the Mem driver shall provide all standard services

<span id="page-24-2"></span>**[SWS\_Mem\_00070]** dIn case a service is not relevant for a specific memory device technology, the service shall always return E\_MEM\_SERVICE\_NOT\_AVAIL.c*[\(SRS\\_-](#page-14-2)*

25 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

delimiter field shall follow the unique identifier defined in paragraph [7.2.6.1.1.](#page-22-7)

the unique identifier value.c*[\(SRS\\_MemHwAb\\_14045,](#page-15-3) [SRS\\_MemHwAb\\_14049\)](#page-15-4)*

<span id="page-25-0"></span>**7.3 Module Handling**

The Mem driver is initialized via [Mem\\_Init](#page-30-8). Except for [Mem\\_GetVersionInfo](#page-32-7), [Mem\\_MainFunction](#page-42-7) and [Mem\\_Init](#page-30-8), the API functions of the Mem driver may only

Since most of the Mem driver services are asynchronous services, the [Mem\\_Main-](#page-42-7)[Function](#page-42-7) needs to be cyclically triggered. Since Mem driver don't need to measure times or do any timing supervision, there is no need to call the [Mem\\_MainFunction](#page-42-7)

Handling ECC errors is very hardware specific but typically a non-maskable interrupt is triggered by the ECC circuit. Dealing with ECC errors has to be done on a system

To propagate memory ECC errors to the upper layer, the Mem driver provides the [Mem\\_PropagateError](#page-35-5) API which can be called by the system ECC error handler to

Figure [9.2](#page-45-1) shows an example ECC handling sequence to illustrate the usage of the

<span id="page-25-6"></span>**[SWS\_Mem\_00033]** dThe Mem driver shall check static configuration parameters statically (at the latest during compile time) for correctness.c*[\(SRS\\_BSW\\_00323,](#page-13-2)*

<span id="page-25-5"></span>**[SWS\_Mem\_00088]** dThe Mem driver shall not verify the result of a write or erase

*Note: Consistency checks shall be implemented by the upper layers, e.g., by reading*

26 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

level as the error reaction needs to be handled on system level as well.

be called after the module has been properly initialized.

<span id="page-25-1"></span>**7.3.1 Initialization**

<span id="page-25-2"></span>**7.3.2 Scheduling**

with a fixed cycle.

<span id="page-25-3"></span>**7.3.3 ECC Handling**

forward ECC errors.

[Mem\\_PropagateError](#page-35-5) API.

operation.c*[\(RS\\_BRF\\_01000\)](#page-13-5)*

<span id="page-25-4"></span>**7.4 General Design Rules**

*[SRS\\_BSW\\_00167,](#page-13-3) [SRS\\_BSW\\_00004\)](#page-13-4)*

*back the data or performing an explicit blank check.*

<span id="page-26-0"></span>**7.4.1 Address Alignment**

ory.c*[\(SRS\\_MemHwAb\\_14036\)](#page-14-3)*

<span id="page-26-1"></span>**7.4.2 64-Bit Support**

*size is less than 4GBytes.*

<span id="page-26-2"></span>**7.5 Error Classification**

<span id="page-26-3"></span>**7.5.1 Development Errors**

API service called without module

API service called with an invalid driver

API service called while a job request is

initialization

instance ID

still in progress

*[wAb\\_14046\)](#page-15-5)*

*according to the configure physical segmentation.*

32-Bit address type.c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-5)*

*Note: Avoid resource overhead on 32-Bit microcontroller.*

for Mem are listed in table [Table](#page-26-8) [7.5.](#page-26-8)c*[\(SRS\\_BSW\\_00385\)](#page-14-4)*

<span id="page-26-5"></span>**[SWS\_Mem\_00035]** dThe Mem driver shall not perform any sort of address or length alignment in case physical segmentation needs to be considered, e.g. for flash mem-

*Note: The MemAcc module takes care about alignment/splitting Mem service requests*

<span id="page-26-6"></span>**[SWS\_Mem\_00036]** dThe Mem driver shall inherit the size of Mem\_AddressType from MemAcc\_AddressType to support memories larger than 4GBytes.c*[\(SRS\\_MemH-](#page-15-5)*

*Note: This requirement applies for all Mem drivers, independent if the physical memory*

<span id="page-26-7"></span>**[SWS\_Mem\_00037]** dIf the maximum physical memory size of a device does not exceed 4GBytes, the Mem driver shall perform an explicit cast and work internally with a

<span id="page-26-4"></span>**[SWS\_Mem\_00052] Development Error Types** dThe development error types defined

MEM\_E\_UNINIT 0x01

MEM\_E\_PARAM\_INSTANCE\_ID 0x05

MEM\_E\_JOB\_PENDING 0x06

<span id="page-26-8"></span>*Type of error Related error code Value*

API service called with NULL pointer MEM\_E\_PARAM\_POINTER 0x02 API service called with an invalid address MEM\_E\_PARAM\_ADDRESS 0x03 API service called with an invalid length MEM\_E\_PARAM\_LENGTH 0x04

**Table 7.5: Development Error Types for MEM**

27 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

AUTOSAR CP R22-11

*[hex]*

<span id="page-27-0"></span>**7.5.2 Runtime Errors**

<span id="page-27-1"></span>**7.5.3 Transient Faults**

<span id="page-27-2"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-27-3"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

There are no runtime errors.

<span id="page-27-4"></span>**[SWS\_Mem\_00065]**{DRAFT} dThe Mem driver does not use transient faults. In case the memory device supports extended error checks, the Mem driver shall indicate them

28 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

to the upper layer using the normal fault handling.c*[\(SRS\\_BSW\\_00452\)](#page-14-5)*

*Note: Simplify system design by just having one fault handling mechanism.*

<span id="page-28-0"></span>**8 API Specification**

*[BSW\\_00103,](#page-16-0) [SWS\\_BSW\\_00171\)](#page-16-1)*

<span id="page-28-1"></span>**8.1 Imported Types**

<span id="page-28-6"></span>**[SWS\_Mem\_10020]** d

c*[\(SRS\\_BSW\\_00415\)](#page-14-6)*

<span id="page-28-2"></span>**8.2 Type Definitions**

<span id="page-28-3"></span>**8.2.1 Mem\_AddressType**

<span id="page-28-10"></span>*Name* Mem\_AddressType

*Derived from* MemAcc\_AddressType

*Description* Physical memory device address type

*Description* Postbuild configuration structure type

<span id="page-28-7"></span>**[SWS\_Mem\_10002]** d

*Kind* Type

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-5)*

<span id="page-28-4"></span>**8.2.2 Mem\_ConfigType**

*Kind* Structure

*Available via* Mem.h

c*[\(SRS\\_BSW\\_00414\)](#page-14-7)*

<span id="page-28-9"></span>*Name* Mem\_ConfigType

<span id="page-28-5"></span>**[SWS\_Mem\_10000]** d

<span id="page-28-8"></span>**[SWS\_Mem\_00074]** dThe Mem driver API names, type definitions and file naming scheme shall follow the standard AUTOSAR BSW Module implementation prefix with vendorId and vendorApiInfix.c*[\(SWS\\_BSW\\_00101,](#page-15-6) [SWS\\_BSW\\_00102,](#page-15-7) [SWS\\_-](#page-16-0)*

In this chapter all types included from the following files are listed.

Std\_Types.h Std\_VersionInfoType

29 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*Module Header File Imported Type* MemAcc MemAcc\_GeneralTypes.h MemAcc\_AddressType Std Std\_Types.h Std\_ReturnType

<span id="page-29-0"></span>**8.2.3 Mem\_DataType**

<span id="page-29-5"></span>**[SWS\_Mem\_10003]** d

*Kind* Type *Derived from* uint8

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14051\)](#page-15-8)*

<span id="page-29-1"></span>**8.2.4 Mem\_InstanceIdType**

*Name* Mem\_InstanceIdType

<span id="page-29-7"></span>notification.

MEM\_ECC\_ UNCORRECTED

*Description* Asynchronous job result type

*Description* Job end notification function called by Mem in case the job processing is configured for job end

<span id="page-29-6"></span>MEM\_JOB\_OK 0x00 The last job has been finished successfully

MEM\_ECC\_CORRECTED 0x05 Correctable ECC errors occurred during

30 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

0x04 Uncorrectable ECC errors occurred during memory access

memory access

MEM\_JOB\_PENDING 0x01 A job is currently being processed MEM\_JOB\_FAILED 0x02 Job failed for some unspecific reason MEM\_INCONSISTENT 0x03 The checked page is not blank

<span id="page-29-4"></span>**[SWS\_Mem\_10004]** d

*Kind* Type *Derived from* uint32

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14043\)](#page-15-2)*

<span id="page-29-2"></span>**8.2.5 Mem\_JobResultType**

*Kind* Enumeration

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

*Name* Mem\_JobResultType

<span id="page-29-3"></span>**[SWS\_Mem\_10019]** d

*Range*

<span id="page-29-8"></span>*Name* Mem\_DataType

*Description* Read data user buffer type

<span id="page-30-0"></span>**8.2.6 Mem\_LengthType**

<span id="page-30-10"></span>*Name* Mem\_LengthType

*Description* Physical memory device length type

<span id="page-30-7"></span>**[SWS\_Mem\_10007]** d

*Kind* Type *Derived from* uint32

*Available via* Mem.h

<span id="page-30-6"></span>**[SWS\_Mem\_10026]** d

*Kind* Type *Derived from* uint32

*Available via* Mem.h

<span id="page-30-4"></span>**8.3.1.1 Mem\_Init**

<span id="page-30-5"></span>**[SWS\_Mem\_10008]** d

*Service Name* Mem\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Mem\_Init (

<span id="page-30-9"></span>)

c*[\(SRS\\_MemHwAb\\_14042\)](#page-15-9)*

<span id="page-30-2"></span>**8.3 Function Definitions**

<span id="page-30-3"></span>**8.3.1 Synchronous Functions**

c*[\(SRS\\_MemHwAb\\_14046\)](#page-15-5)*

<span id="page-30-1"></span>**8.2.7 Mem\_HwServiceIdType**

<span id="page-30-11"></span>*Name* Mem\_HwServiceIdType

*Description* Hardware specific service request identifier type

<span id="page-30-8"></span>[const Mem\\_ConfigType\\*](#page-28-9) configPtr

*Parameters (in)* configPtr Pointer to the configuration data structure - since Mem driver is a

31 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*Description* Initialization function - initializes all variables and sets the module state to initialized.

precompile module this parameter is typically not used.

c*[\(SRS\\_MemHwAb\\_14037\)](#page-14-8)*

*[BSW\\_00050\)](#page-15-11)*

*[wAb\\_14037,](#page-14-8) [SRS\\_MemHwAb\\_14047\)](#page-15-10)*

*be set to a NULL pointer value.*

*Service Name* Mem\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0b

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14037\)](#page-14-8)*

*[wAb\\_14031\)](#page-14-1)*

*Syntax* void Mem\_DeInit (

<span id="page-31-5"></span>void )

processed.

<span id="page-31-0"></span>**8.3.1.2 Mem\_DeInit**

<span id="page-31-3"></span>**[SWS\_Mem\_10018]** d

<span id="page-31-2"></span>**[SWS\_Mem\_00001]** dThe service [Mem\\_Init](#page-30-8) shall initialize the Mem driver internal states and set the Mem driver job processing state to MEM\_JOB\_OK.c*[\(SRS\\_MemH-](#page-14-8)*

<span id="page-31-4"></span>**[SWS\_Mem\_00087]** dIf development error detection is enabled by [MemDe](#page-47-0)[vErrorDetect](#page-47-0), the service [Mem\\_Init](#page-30-8) shall raise the development error MEM\_E\_PARAM\_POINTER if the [configPtr](#page-30-9) argument is not a NULL pointer.c*[\(SWS\\_-](#page-15-11)*

*Note: The configuration pointer* [configPtr](#page-30-9) *is currently not used and shall therefore*

*Description* De-initialize module. If there is still an access job pending, it is immediately terminated (using

<span id="page-31-1"></span>**[SWS\_Mem\_00079]** dThe service [Mem\\_DeInit](#page-31-5) shall cancel any ongoing flash operations in the hardware and de-initialize the Mem driver internal states.c*[\(SRS\\_MemH-](#page-14-1)*

32 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

hardware cancel operation) and the Mem driver module state is set to unitialized. Therefore, Mem must be re-initialized before it will accept any new job requests after this service is

<span id="page-32-0"></span>**8.3.1.3 Mem\_GetVersionInfo**

*Service Name* Mem\_GetVersionInfo

*Syntax* void Mem\_GetVersionInfo (

<span id="page-32-8"></span>)

<span id="page-32-7"></span>Std\_VersionInfoType\* versionInfoPtr

*Parameters (out)* versionInfoPtr Pointer to standard version information structure.

<span id="page-32-3"></span>**[SWS\_Mem\_00002]** dIf development error detection is enabled by [MemDevEr](#page-47-0)[rorDetect](#page-47-0), the service [Mem\\_GetVersionInfo](#page-32-7) shall raise the development error MEM\_E\_PARAM\_POINTER if the [versionInfoPtr](#page-32-8) argument is a NULL pointer.c

*Description* Service to return the version information of the Mem module.

<span id="page-32-2"></span>**[SWS\_Mem\_10009]** d

*Service ID [hex]* 0x02

*Return value* None

*Available via* Mem.h

c*[\(SRS\\_BSW\\_00003\)](#page-13-6)*

*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

<span id="page-32-5"></span>**[SWS\_Mem\_10011]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-14-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-32-1"></span>**8.3.1.4 Mem\_GetJobResult**

*Service Name* Mem\_GetJobResult

<span id="page-32-9"></span>)

*Syntax* [Mem\\_JobResultType](#page-29-6) Mem\_GetJobResult (

*Return value* [Mem\\_JobResultType](#page-29-6) Most recent job result. *Description* Service to return results of the most recent job.

<span id="page-32-6"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

<span id="page-32-4"></span>**[SWS\_Mem\_00090]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_GetJobResult](#page-32-6) shall check that the provided [instanceId](#page-32-9) is consistent with the configuration. If this check fails, [Mem\\_GetJobResult](#page-32-6) shall raise

33 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

the development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-33-0"></span>**8.3.1.5 Mem\_Suspend**

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14034\)](#page-14-9)*

*[\(SRS\\_MemHwAb\\_14031\)](#page-14-1)*

*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

<span id="page-33-5"></span>**[SWS\_Mem\_10024]**{DRAFT} d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Mem\_Suspend (draft) *Syntax* void Mem\_Suspend (

<span id="page-33-7"></span>)

<span id="page-33-6"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

<span id="page-33-3"></span>**[SWS\_Mem\_00080]** dThe service [Mem\\_Suspend](#page-33-6) shall suspend any ongoing flash

<span id="page-33-4"></span>**[SWS\_Mem\_00083]** dIn case a suspend operation is already in pending, [Mem\\_-](#page-33-6) [Suspend](#page-33-6) shall reject the request by returning E\_NOT\_OK without further actions.c

<span id="page-33-2"></span>**[SWS\_Mem\_00085]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Suspend](#page-33-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Suspend](#page-33-6) shall raise the development error MEM\_E\_UNINIT.c

<span id="page-33-1"></span>**[SWS\_Mem\_00091]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Suspend](#page-33-6) shall check that the provided [instanceId](#page-33-7) is consistent with the configuration. If this check fails, [Mem\\_Suspend](#page-33-6) shall raise the develop-

34 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

ment error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

operations using an according hardware mechanism.c*[\(SRS\\_MemHwAb\\_14031\)](#page-14-1)*

*Description* Suspend active memory operation using hardware mechanism.

**Tags:** atp.Status=draft

<span id="page-34-0"></span>**8.3.1.6 Mem\_Resume**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14034\)](#page-14-9)*

*[14031\)](#page-14-1)*

*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-34-5"></span>**[SWS\_Mem\_10025]**{DRAFT} d

*Service Name* Mem\_Resume (draft) *Syntax* void Mem\_Resume (

<span id="page-34-7"></span>)

<span id="page-34-6"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

*Description* Resume suspended memory operation using hardware mechanism.

<span id="page-34-3"></span>**[SWS\_Mem\_00081]** dThe service [Mem\\_Resume](#page-34-6) shall resume a flash operations that

<span id="page-34-4"></span>**[SWS\_Mem\_00084]** dIn case no suspend operation is pending, [Mem\\_Resume](#page-34-6) shall reject the request by returning E\_NOT\_OK without further actions.c*[\(SRS\\_MemHwAb\\_-](#page-14-1)*

<span id="page-34-2"></span>**[SWS\_Mem\_00086]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Resume](#page-34-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Resume](#page-34-6) shall raise the development error MEM\_E\_UNINIT.c

<span id="page-34-1"></span>**[SWS\_Mem\_00092]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Resume](#page-34-6) shall check that the provided [instanceId](#page-34-7) is consistent with the configuration. If this check fails, [Mem\\_Resume](#page-34-6) shall raise the development

35 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

was suspended by the service [Mem\\_Suspend](#page-33-6).c*[\(SRS\\_MemHwAb\\_14031\)](#page-14-1)*

**Tags:** atp.Status=draft

error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

<span id="page-35-0"></span>**8.3.1.7 Mem\_PropagateError**

*Service Name* Mem\_PropagateError

*Syntax* void Mem\_PropagateError (

<span id="page-35-6"></span>)

<span id="page-35-5"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

*Description* This service can be used to report an access error in case the Mem driver cannot provide the

<span id="page-35-2"></span>**[SWS\_Mem\_00019]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_PropagateError](#page-35-5) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_PropagateError](#page-35-5) shall raise the development error

<span id="page-35-1"></span>**[SWS\_Mem\_00020]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_PropagateError](#page-35-5) shall check that the provided [instanceId](#page-35-6) is consistent with the configuration. If this check fails, [Mem\\_PropagateError](#page-35-5) shall raise the development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

<span id="page-35-3"></span>**[SWS\_Mem\_00061]** dIf the [Mem\\_PropagateError](#page-35-5) service is called, the Mem driver shall set the job result code to MEM\_ECC\_UNCORRECTED and cancel the current job

36 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

propagate an ECC error to the memory upper layers..

access error information - typically for ECC faults. It is called by the system ECC handler to

<span id="page-35-4"></span>**[SWS\_Mem\_10015]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14053\)](#page-15-12)*

MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

processing.c*[\(SRS\\_MemHwAb\\_14053\)](#page-15-12)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-36-0"></span>**8.3.2 Asynchronous Functions**

<span id="page-36-1"></span>**8.3.2.1 Mem\_Read**

<span id="page-36-5"></span>**[SWS\_Mem\_10012]** d

*Service Name* Mem\_Read

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* Mem.h

*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

pointer.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-11) [SRS\\_MemHwAb\\_14039\)](#page-14-2)*

MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Mem\_Read (

)

<span id="page-36-6"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId, [Mem\\_AddressType](#page-28-10) sourceAddress, [Mem\\_DataType\\*](#page-29-8) destinationDataPtr,

<span id="page-36-10"></span>length Read length in bytes.

*Parameters (out)* destinationDataPtr Destination memory pointer to store the read data.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Triggers a read job to copy the from the source address into the referenced destination data

<span id="page-36-4"></span>**[SWS\_Mem\_00003]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Read](#page-36-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Read](#page-36-6) shall raise the development error MEM\_E\_UNINIT.c

<span id="page-36-2"></span>**[SWS\_Mem\_00004]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Read](#page-36-6) shall check that the provided [instanceId](#page-36-7) is consistent with the configuration. If this check fails, [Mem\\_Read](#page-36-6) shall raise the development error

<span id="page-36-3"></span>**[SWS\_Mem\_00005]** dIf development error detection is enabled by [MemDe](#page-47-0)[vErrorDetect](#page-47-0), the service [Mem\\_Read](#page-36-6) shall raise the development error MEM\_E\_PARAM\_POINTER if the [destinationDataPtr](#page-36-8) argument is a NULL

37 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

module.

implemented.

buffer. The result of this service can be retrieved using the Mem\_GetJobResult API. If the read operation was successful, the result of the job is MEM\_JOB\_OK. If the read operation failed, the result of the job is either MEM\_JOB\_FAILED in case of a general error or MEM\_ECC\_ CORRECTED/MEM\_ECC\_UNCORRECTED in case of a correctable/uncorrectable ECC error.

<span id="page-36-9"></span><span id="page-36-7"></span>instanceId ID of the related memory driver instance. sourceAddress Physical address to read data from.

<span id="page-36-8"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

[Mem\\_LengthType](#page-30-10) length

<span id="page-37-1"></span>**[SWS\_Mem\_00006]** dIf development error detection is enabled by [MemDe](#page-47-0)[vErrorDetect](#page-47-0), the service [Mem\\_Read](#page-36-6) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [sourceAddress](#page-36-9) is invalid.c

<span id="page-37-3"></span>**[SWS\_Mem\_00072]** dIf development error detection is enabled by [MemDe](#page-47-0)[vErrorDetect](#page-47-0), the service [Mem\\_Read](#page-36-6) shall raise the development error MEM\_E\_PARAM\_LENGTH if the read length defined by [length](#page-36-10) is invalid.c*[\(SRS\\_-](#page-13-2)*

<span id="page-37-2"></span>**[SWS\_Mem\_00007]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Read](#page-36-6) shall raise the development error MEM\_E\_JOB\_PENDING

> <span id="page-37-8"></span><span id="page-37-6"></span>instanceId ID of the related memory driver instance. targetAddress Physical write address (aligned to page size). sourceDataPtr Source data pointer (aligned to page size).

<span id="page-37-9"></span><span id="page-37-7"></span>length Write length in bytes (aligned to page size).

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Triggers a write job to store the passed data to the provided address area with given address

38 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

module.

implemented.

and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the write operation was successful, the job result is MEM\_JOB\_OK. If there was an issue writing

if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

<span id="page-37-5"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId, [Mem\\_AddressType](#page-28-10) targetAddress, [const Mem\\_DataType\\*](#page-29-8) sourceDataPtr,

[Mem\\_LengthType](#page-30-10) length

the data, the result is MEM\_FAILED.

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-11) [SRS\\_MemHwAb\\_14039\)](#page-14-2)*

*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

<span id="page-37-0"></span>**8.3.2.2 Mem\_Write**

<span id="page-37-4"></span>**[SWS\_Mem\_10013]** d

*Service Name* Mem\_Write

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Mem\_Write (

)

*[BSW\\_00323\)](#page-13-2)*

<span id="page-38-6"></span>**[SWS\_Mem\_00008]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Write](#page-37-5) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Write](#page-37-5) shall raise the development error MEM\_E\_UNINIT.c

<span id="page-38-1"></span>**[SWS\_Mem\_00009]** dIf development error detection is enabled by [MemDevEr](#page-47-0)[rorDetect](#page-47-0), the service [Mem\\_Write](#page-37-5) shall check that the provided [instanceId](#page-37-6) is consistent with the configuration. If this check fails, [Mem\\_Write](#page-37-5) shall raise the

<span id="page-38-2"></span>**[SWS\_Mem\_00010]** dIf development error detection is enabled by [MemDev-](#page-47-0)[ErrorDetect](#page-47-0), the service [Mem\\_Write](#page-37-5) shall raise the development error MEM\_E\_PARAM\_POINTER if the [sourceDataPtr](#page-37-7) argument is a NULL pointer.c

<span id="page-38-3"></span>**[SWS\_Mem\_00011]** dIf development error detection is enabled by [MemDev-](#page-47-0)[ErrorDetect](#page-47-0), the service [Mem\\_Write](#page-37-5) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [targetAddress](#page-37-8) is invalid.c

<span id="page-38-4"></span>**[SWS\_Mem\_00012]** dIf development error detection is enabled by [MemDev-](#page-47-0)[ErrorDetect](#page-47-0), the service [Mem\\_Write](#page-37-5) shall raise the development error MEM\_E\_PARAM\_LENGTH if the write length defined by [length](#page-37-9) is invalid.c*[\(SRS\\_-](#page-13-2)*

<span id="page-38-5"></span>**[SWS\_Mem\_00013]** dIf development error detection is enabled by [MemDe](#page-47-0)[vErrorDetect](#page-47-0), the service [Mem\\_Write](#page-37-5) shall raise the development error MEM\_E\_JOB\_PENDING if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_-](#page-13-2)*

5

39 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-38-8"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId, [Mem\\_AddressType](#page-28-10) targetAddress,

[Mem\\_LengthType](#page-30-10) length

development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

<span id="page-38-0"></span>**8.3.2.3 Mem\_Erase**

<span id="page-38-7"></span>**[SWS\_Mem\_10014]** d

*Service Name* Mem\_Erase

*Sync/Async* Asynchronous

*Service ID [hex]* 0x07

*Syntax* Std\_ReturnType Mem\_Erase (

)

*[BSW\\_00323\)](#page-13-2)*

*[00323\)](#page-13-2)*

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

4

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

a hardware issue, the result of the job is MEM\_JOB\_FAILED.

<span id="page-39-4"></span>**[SWS\_Mem\_00014]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_Erase](#page-38-8) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Erase](#page-38-8) shall raise the development error MEM\_E\_UNINIT.c

<span id="page-39-0"></span>**[SWS\_Mem\_00015]** dIf development error detection is enabled by [MemDevEr](#page-47-0)[rorDetect](#page-47-0), the service [Mem\\_Erase](#page-38-8) shall check that the provided [instanceId](#page-39-5) is consistent with the configuration. If this check fails, [Mem\\_Erase](#page-38-8) shall raise the

<span id="page-39-1"></span>**[SWS\_Mem\_00016]** dIf development error detection is enabled by [MemDev-](#page-47-0)[ErrorDetect](#page-47-0), the service [Mem\\_Erase](#page-38-8) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [targetAddress](#page-39-6) is invalid.c

<span id="page-39-2"></span>**[SWS\_Mem\_00017]** dIf development error detection is enabled by [MemDev-](#page-47-0)[ErrorDetect](#page-47-0), the service [Mem\\_Erase](#page-38-8) shall raise the development error MEM\_E\_PARAM\_LENGTH if the read length defined by [length](#page-39-7) is invalid.c*[\(SRS\\_-](#page-13-2)*

<span id="page-39-3"></span>**[SWS\_Mem\_00018]** dIf development error detection is enabled by [MemDe](#page-47-0)[vErrorDetect](#page-47-0), the service [Mem\\_Erase](#page-38-8) shall raise the development error MEM\_E\_JOB\_PENDING if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_-](#page-13-2)*

40 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

module.

implemented. *Description* Triggers an erase job of the given sector/sector batch defined by targetAddress and length. The

> result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to

<span id="page-39-6"></span><span id="page-39-5"></span>instanceId ID of the related memory driver instance. targetAddress Physical erase address (aligned to sector size).

<span id="page-39-7"></span>length Erase length in bytes (aligned to sector size).

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

*[BSW\\_00323\)](#page-13-2)*

*[00323\)](#page-13-2)*

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-11) [SRS\\_MemHwAb\\_14039\)](#page-14-2)*

*Parameters (in)*

<span id="page-40-0"></span>**8.3.2.4 Mem\_BlankCheck**

*Service Name* Mem\_BlankCheck

*Syntax* Std\_ReturnType Mem\_BlankCheck (

)

<span id="page-40-6"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId, [Mem\\_AddressType](#page-28-10) targetAddress,

<span id="page-40-7"></span>instanceId ID of the related memory driver instance.

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

<span id="page-40-8"></span>targetAddress Physical blank check address.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a job to check the erased state of the page which is referenced by targetAddress. The

<span id="page-40-4"></span>**[SWS\_Mem\_00021]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_BlankCheck](#page-40-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_BlankCheck](#page-40-6) shall raise the development error

<span id="page-40-1"></span>**[SWS\_Mem\_00022]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_BlankCheck](#page-40-6) shall check that the provided [instanceId](#page-40-7) is consistent with the configuration. If this check fails, [Mem\\_BlankCheck](#page-40-6) shall raise the

<span id="page-40-2"></span>**[SWS\_Mem\_00023]** dIf development error detection is enabled by [MemDevEr](#page-47-0)[rorDetect](#page-47-0), the service [Mem\\_BlankCheck](#page-40-6) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [targetAddress](#page-40-8) is invalid.c

<span id="page-40-3"></span>**[SWS\_Mem\_00024]** dIf development error detection is enabled by [MemDevEr](#page-47-0)[rorDetect](#page-47-0), the service [Mem\\_BlankCheck](#page-40-6) shall raise the development error

41 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

implemented.

result of this service can be retrieved using the Mem\_GetJobResult API. If the checked page is blank, the result of the job is MEM\_JOB\_OK. Otherwise, if the page is not blank, the result is

<span id="page-40-9"></span>length Blank check length.

[Mem\\_LengthType](#page-30-10) length

MEM\_INCONSISTENT.

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-11) [SRS\\_MemHwAb\\_14039\)](#page-14-2)*

<span id="page-40-5"></span>**[SWS\_Mem\_10016]** d

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

MEM\_E\_PARAM\_LENGTH if the read length defined by [length](#page-40-9) is invalid.c*[\(SRS\\_BSW\\_-](#page-13-2)*

<span id="page-41-1"></span>**[SWS\_Mem\_00025]** dIf development error detection is enabled by [MemDevEr](#page-47-0)[rorDetect](#page-47-0), the service [Mem\\_BlankCheck](#page-40-6) shall raise the development error MEM\_E\_JOB\_PENDING if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_-](#page-13-2)*

<span id="page-41-5"></span>instanceId ID of the related memory driver instance.

<span id="page-41-7"></span>lengthPtr Size pointer of the data passed by dataPtr.

request.

<span id="page-41-6"></span>dataPtr Request specific data pointer.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

c*[\(SRS\\_MemHwAb\\_14038,](#page-14-11) [SRS\\_MemHwAb\\_14039,](#page-14-2) [SRS\\_MemHwAb\\_14056\)](#page-15-1)*

<span id="page-41-2"></span>**[SWS\_Mem\_00068]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_HwSpecificService](#page-41-4) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_HwSpecificService](#page-41-4) shall raise the

42 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

module.

implemented. *Description* Triggers a hardware specific memory driver job. dataPtr can be used to pass and return data to/

from this service. This service is just a dispatcher to the hardware specific service

implementation referenced by hwServiceId. The result of this service can be retrieved using the Mem\_GetJobResult API. If the hardware specific operation was successful, the result of the job is MEM\_JOB\_OK. If the hardware specific operation failed, the result of the job is MEM\_JOB\_

hwServiceId Hardware specific service request identifier for dispatching the

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

*[00323\)](#page-13-2)*

*[00323\)](#page-13-2)*

<span id="page-41-0"></span>**8.3.2.5 Mem\_HwSpecificService**

*Service Name* Mem\_HwSpecificService (draft)

)

FAILED.

**Tags:** atp.Status=draft

development error MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-14-10)*

*Syntax* Std\_ReturnType Mem\_HwSpecificService (

<span id="page-41-4"></span>[Mem\\_InstanceIdType](#page-29-7) instanceId, [Mem\\_HwServiceIdType](#page-30-11) hwServiceId,

[Mem\\_DataType\\*](#page-29-8) dataPtr, [Mem\\_LengthType\\*](#page-30-10) lengthPtr

<span id="page-41-3"></span>**[SWS\_Mem\_10017]**{DRAFT} d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-42-4"></span>**[SWS\_Mem\_00026]** dIf development error detection is enabled by [MemDevErrorDe](#page-47-0)[tect](#page-47-0), the service [Mem\\_HwSpecificService](#page-41-4) shall check that the provided [instan](#page-41-5)[ceId](#page-41-5) is consistent with the configuration. If this check fails, [Mem\\_HwSpecificSer](#page-41-4)[vice](#page-41-4) shall raise the development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_-](#page-13-2)*

<span id="page-42-5"></span>**[SWS\_Mem\_00027]** dIf development error detection is enabled by [MemDevEr](#page-47-0)[rorDetect](#page-47-0), the service [Mem\\_HwSpecificService](#page-41-4) shall raise the development error MEM\_E\_PARAM\_POINTER if the [dataPtr](#page-41-6) or [lengthPtr](#page-41-7) argument is a NULL

There are no callback functions to lower layer modules provided by the Mem driver

*Description* Service to handle the requested jobs and the internal management operations.

In this chapter all interfaces required from other modules are listed.

43 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*[00323\)](#page-13-2)*

pointer.c*[\(SRS\\_BSW\\_00323\)](#page-13-2)*

<span id="page-42-0"></span>**8.4 Callback Notifications**

<span id="page-42-1"></span>**8.5 Scheduled Functions**

<span id="page-42-7"></span>*Service Name* Mem\_MainFunction

*Syntax* void Mem\_MainFunction ( void )

<span id="page-42-2"></span>**8.5.1 Mem\_MainFunction**

<span id="page-42-6"></span>**[SWS\_Mem\_10010]** d

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14038\)](#page-14-11)*

<span id="page-42-3"></span>**8.6 Expected Interfaces**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

since this module is at the lowest (software) layer.

<span id="page-43-0"></span>**8.6.1 Mandatory Interfaces**

the module.

<span id="page-43-4"></span>**[SWS\_Mem\_10022]** d

c*[\(SRS\\_BSW\\_00415\)](#page-14-6)*

<span id="page-43-3"></span>**[SWS\_Mem\_10021]** d

c*[\(SRS\\_BSW\\_00415\)](#page-14-6)*

<span id="page-43-2"></span>**8.6.3 Configurable Interfaces**

of the module.

There are no mandatory interfaces.

<span id="page-43-1"></span>**8.6.2 Optional Interfaces**

This section defines all interfaces, which are required to fulfill the core functionality of

This section defines all interfaces, which are required to fulfill an optional functionality

44 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

The Mem driver does not have any configurable interfaces.

<span id="page-44-0"></span>**9 Sequence Diagrams**

Upper Layer

loop Result Polling

<span id="page-44-1"></span>**9.1 Hardware Specific Error Handling**

«module» :SchM

MemAcc\_Erase()

MemAcc\_Erase()

loop Sector

MemAcc\_GetMemoryInfo()

MemAcc\_GetMemoryInfo()

MemAcc\_HwSpecificService()

MemAcc\_HwSpecificService()

MemAcc\_GetProcessedLength()

MemAcc\_GetProcessedLength()

MemAcc\_GetJobResult(): MEMACC\_MEM\_FAILED

MemAcc\_GetJobResult()

MemAcc\_GetJobStatus(): MEMACC\_JOB\_IDLE

MemAcc\_GetJobStatus()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

«module» :MemAcc

AUTOSAR CP R22-11

«module» :Mem

Mem\_HwSpecificReq()

Mem\_HwSpecificReq()

<span id="page-44-2"></span>**Figure 9.1: Hardware Specific Error Handling**

45 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Mem\_GetJobResult(): MEM\_JOB\_FAILED

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

Mem\_Read()

Mem\_Read()

Mem\_GetJobResult(): MEM\_ECC\_UNCORRECTED

Mem\_GetJobResult()

«module» :MemAcc

<span id="page-45-0"></span>**9.2 ECC Handling Example Sequence**

«module» :Fee

MemAcc\_GetJobStatus()

MemAcc\_GetJobResult()

MemAcc\_GetJobStatus(): MEMACCM\_JOB\_IDLE

<span id="page-45-1"></span>MemAcc\_GetJobResult(): MEMACC\_MEM\_ECC\_UNCORRECTED

**Figure 9.2: ECC Handling Example Sequence**

46 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

MemAcc\_Read()

MemAcc\_Read()

MemAcc\_GetJobStatus()

MemAcc\_GetJobStatus(): MEMACC\_JOB\_PENDING

MemAcc\_GetJobInfo()

MemAcc\_GetJobInfo()

Mem\_PropagateError()

Mem\_PropagateError()

System ECC Handler

loop

Issue ECC Erro()

ECC Circuit

AUTOSAR CP R22-11

«module» :Mem

MemDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> MemIndex: EcucIntegerParamDef

MemErasedValue: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

<span id="page-46-0"></span>**10 Configuration Specification**

<span id="page-46-1"></span>**10.1 How to Read this Chapter**

MEM.

SWS\_BSWGeneral.

<span id="page-46-3"></span>**10.2.1 Mem**

Mem: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-46-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-46-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

MemGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MemInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

**Figure 10.1: Mem**

47 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

MemPublishedInformation: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container +parameter

intend to leave chapter [10.1](#page-46-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-54-0) specifies published information of the module MEM.

<span id="page-46-2"></span>**10.2 Containers and Configuration Parameters**

+container

+container

of the parameters describe chapter [7](#page-17-0) and chapter [8.](#page-28-0)

**SWS Item [ECUC\_Mem\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**SWS Item [ECUC\_Mem\_00002]**

**SWS Item [ECUC\_Mem\_00004] Parameter Name** MemDevErrorDetect **Parent Container** [MemGeneral](#page-47-1)

**Type** EcucBooleanParamDef

**Container Name** MemGeneral **Parent Container** [Mem](#page-47-2)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MemIndex **Parent Container** [MemGeneral](#page-47-1)

**Multiplicity** 1

**SWS Item [ECUC\_Mem\_00023]**

have the Id 0.

**Value Configuration Class**

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Mem driver (internal or external memory driver) module.

container for each Mem driver.

[MemGeneral](#page-47-1) 1 Container for general configuration parameters of the Mem

instance.

[MemInstance](#page-50-0) 1..65535 This container includes the Mem driver instance specific

[MemPublishedInformation](#page-54-1) 1 Additional published parameters not covered by Common

**Description** Container for general configuration parameters of the Mem driver. These parameters

**Pre-compile time** X All Variants

<span id="page-47-0"></span>are always pre-compile.

**Description** Switches the development error detection and notification on or off.

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

5

48 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-47-2"></span>Its multiplicity describes the actual number of Mem drivers. There will be one

driver. These parameters are always pre-compile.

Its multiplicity describes the number of Mem driver instances of this Mem driver. There will be one container for each Mem driver

Note that these parameters do not have any configuration class

configuration parameters.

PublishedInformation container.

<span id="page-47-1"></span>setting, since they are published information.

**Module Name** Mem

**Post-Build Variant Support** false

**Included Containers**

4

49 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

<span id="page-49-0"></span>**10.2.2 MemInstance**

MemInstanceId: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

MemNumberOfSectors: EcucIntegerParamDef min = 1 max = 4294967295 defaultValue = 1 lowerMultiplicity = 1

MemWritePageSize: EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1

EcucIntegerParamDef

MemBurstSettings: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MemSpecifiedEraseCycles: EcucIntegerParamDef

**Figure 10.2: MemInstance**

50 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

max = 18446744073709551615 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0

upperMultiplicity = 1 MemReadPageSize:

+parameter

upperMultiplicity = 1 MemEraseSectorSize:

+parameter

upperMultiplicity = 1 MemStartAddress:

+parameter

+parameter

EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1

> MemEraseBurstSize: EcucIntegerParamDef

EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

upperMultiplicity = 1 MemWriteBurstSize:

+parameter

MemReadBurstSize: upperMultiplicity = 1

EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1

MemInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+container

+subContainer

MemSectorBatch: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Mem: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

**SWS Item [ECUC\_Mem\_00003]**

**SWS Item [ECUC\_Mem\_00007] Parameter Name** MemInstanceId **Parent Container** [MemInstance](#page-50-0)

**Type** EcucIntegerParamDef

**Description** This container includes the Mem driver instance specific configuration parameters.

**Link time** –

**Post-build time** –

**Description** This value specifies the unique numeric identifier which is used to reference a Mem

Instance container short name.

**Link time** –

**Post-build time** –

[MemSectorBatch](#page-50-1) 1..\* Configuration description of a programmable sector or sector

**Description** Configuration description of a programmable sector or sector batch. Sector batch

**Link time** –

**Post-build time** –

51 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

will be one container for each Mem driver instance.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-50-1"></span>possible together.

**Pre-compile time** X All Variants

<span id="page-50-0"></span>Its multiplicity describes the number of Mem driver instances of this Mem driver. There

driver instance in case multiple devices of the same type shall be addressed by one Mem driver. This value will be assigned to the symbolic name derived of the Mem

> batch. Sector batch means that homogenous and coherent sectors can be configured as one MemSector element. It is recommended to group as many identical sectors as

means that homogenous and coherent sectors can be configured as one MemSector

It is recommended to group as many identical sectors as possible together.

**Container Name** MemInstance **Parent Container** [Mem](#page-47-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mem\_00009] Container Name** MemSectorBatch **Parent Container** [MemInstance](#page-50-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

element.

**Configuration Parameters**

**SWS Item [ECUC\_Mem\_00013] Parameter Name** MemEraseSectorSize **Parent Container** [MemSectorBatch](#page-50-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mem\_00011] Parameter Name** MemReadPageSize **Parent Container** [MemSectorBatch](#page-50-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mem\_00010] Parameter Name** MemNumberOfSectors **Parent Container** [MemSectorBatch](#page-50-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

Size.

batch.

**Description** Size of a read page of this sector in bytes.

**Value Configuration Class**

**Description** Size of this sector in bytes.

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

A sector is the smallest erasable unit.

**Link time** –

**Post-build time** –

**Description** Number of contiguous sectors with identical values for MemSectorSize and MemPage

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

A read page is the smallest readable unit.

**Link time** –

**Post-build time** –

52 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

If this parameter is configured to be greater than 1, the sectors are grouped in a sector

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Mem\_00022] Parameter Name** MemSpecifiedEraseCycles

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

data sheet).

**Description** Number of erase cycles specified for the memory device (usually given in the device

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

A write page is the smallest writeable unit.

**Link time** –

**Post-build time** –

53 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

In case of a sector batch, the physical start address is the address of the first sector. The physical start address of the other sectors can be calculated by the MemSector

**Parent Container** [MemSectorBatch](#page-50-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mem\_00012] Parameter Name** MemWritePageSize **Parent Container** [MemSectorBatch](#page-50-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** Size of a write page of this sector in bytes.

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mem\_00014] Parameter Name** MemStartAddress **Parent Container** [MemSectorBatch](#page-50-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Physical start address of the sector (batch).

Size parameter.

**Value Configuration Class**

<span id="page-53-0"></span>A sector burst can be used for improved performance.

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Mem\_00015] Container Name** MemBurstSettings **Parent Container** [MemSectorBatch](#page-50-1)

**SWS Item [ECUC\_Mem\_00016] Parameter Name** MemEraseBurstSize **Parent Container** [MemBurstSettings](#page-53-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Mem\_00018] Parameter Name** MemReadBurstSize **Parent Container** [MemBurstSettings](#page-53-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Value Configuration Class**

**Configuration Parameters**

[MemBurstSettings](#page-53-0) 0..1 Container for burst setting configuration parameters of the Mem driver.

A sector burst can be used for improved performance.

**Pre-compile time** X All Variants

performance and is typically (a subset of) a sector batch.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

batch must be aligned to the sector erase burst size.

To make use of the sector erase burst feature, the physical start address of the sector

**Description** Container for burst setting configuration parameters of the Mem driver.

**Link time** –

**Post-build time** –

**Description** Size of sector erase burst in bytes. A sector burst can be used for improved

**Link time** –

**Post-build time** –

**Description** This value specifies the maximum number of bytes the MemAcc module requests

**Link time** –

**Post-build time** –

54 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

within one Mem read request.

**SWS Item [ECUC\_Mem\_00017] Parameter Name** MemWriteBurstSize **Parent Container** [MemBurstSettings](#page-53-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-54-0"></span>**10.3 Published Information**

**Parent Container** [Mem](#page-47-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Mem\_00020] Container Name** MemPublishedInformation

**SWS Item [ECUC\_Mem\_00021] Parameter Name** MemErasedValue **Parent Container** [MemPublishedInformation](#page-54-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-54-1"></span>container.

**Description** The contents of an erased memory cell.

published information.

**Value Configuration Class**

**No Included Containers**

**Description** Size of page write/program burst in bytes. A sector burst can be used for improved

**Link time** –

**Post-build time** –

**Description** Additional published parameters not covered by CommonPublishedInformation

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

55 of 55 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

the write burst size.

performance and is typically (a subset of) a sector batch.

**Pre-compile time** X All Variants

To make use of the write burst feature, the physical start address must be aligned to

Note that these parameters do not have any configuration class setting, since they are