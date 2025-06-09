**Document Title** Specification of Memory Driver

**Document Change History**

1 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1018

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction and Functional Overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related Documentation](#page-7-1) 8

[4 Constraints and Assumptions](#page-8-1) 9

[5 Dependencies to Other Modules](#page-9-2) 10

[6 Requirements Tracing](#page-9-4) 10

[7 Functional Specification](#page-12-0) 13

3 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

[7.1 Overview](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Key Aspects](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Functional Elements](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.1 Job Management](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.1.1 Job Status/Job Results](#page-14-0) . . . . . . . . . . . . . . . . . 15 [7.2.1.2 Job Suspend/Resume](#page-14-1) . . . . . . . . . . . . . . . . . 15 [7.2.2 Hardware Specific Services](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [7.2.3 Multi Memory Device Instance Support](#page-15-1) . . . . . . . . . . . . 16 [7.2.4 Dynamic Driver Activation](#page-15-2) . . . . . . . . . . . . . . . . . . . . 16 [7.2.5 Service Invocation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.5.1 Direct Invocation](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [7.2.5.2 Indirect Invocation](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [7.2.6 Binary Image Format](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.6.1 Header](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.6.2 Service Function Pointer Table](#page-19-0) . . . . . . . . . . . . 20 [7.2.6.3 Delimiter](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.7 Optional Services](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 Module Handling](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 Initialization](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.2 Scheduling](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.3 ECC Handling](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 General Design Rules](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.1 Address Alignment](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22

[5.1 SPI Driver](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Physical Segmentation](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Input Documents & Related Standards and Norms](#page-7-2) . . . . . . . . . . . 8 [3.2 Related Specification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1 General Limitations](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.2 Implementation Limitations](#page-8-4) . . . . . . . . . . . . . . . . . . . 9 [4.1.3 Memory Test Capabilities](#page-9-0) . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to Car Domains](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10

[7.4.2 64-Bit Support](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5 Error Classification](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1 Development Errors](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.2 Runtime Errors](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.3 Transient Faults](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.4 Production Errors](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.5 Extended Production Errors](#page-23-0) . . . . . . . . . . . . . . . . . . . 24

[8 API Specification](#page-23-1) 24

[8.1 Imported Types](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2 Type Definitions](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.1 Mem\\_AddressType](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.2 Mem\\_ConfigType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.3 Mem\\_DataType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.4 Mem\\_InstanceIdType](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.5 Mem\\_JobResultType](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.6 Mem\\_LengthType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.7 Mem\\_HwServiceIdType](#page-25-1) . . . . . . . . . . . . . . . . . . . . . 26 [8.3 Function Definitions](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1 Synchronous Functions](#page-26-1) . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1.1 Mem\\_Init](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1.2 Mem\\_DeInit](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1.3 Mem\\_GetVersionInfo](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [8.3.1.4 Mem\\_GetJobResult](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [8.3.1.5 Mem\\_Suspend](#page-28-1) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1.6 Mem\\_Resume](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [8.3.1.7 Mem\\_PropagateError](#page-30-0) . . . . . . . . . . . . . . . . . 31 [8.3.2 Asynchronous Functions](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [8.3.2.1 Mem\\_Read](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.2.2 Mem\\_Write](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2.3 Mem\\_Erase](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.2.4 Mem\\_BlankCheck](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [8.3.2.5 Mem\\_HwSpecificService](#page-36-0) . . . . . . . . . . . . . . . 37

[8.4 Callback Notifications](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5 Scheduled Functions](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5.1 Mem\\_MainFunction](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6 Expected Interfaces](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.1 Mandatory Interfaces](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.2 Optional Interfaces](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.3 Configurable Interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40

[9 Sequence Diagrams](#page-40-0) 41

[10 Configuration Specification](#page-41-1) 42

4 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

[9.1 Hardware Specific Error Handling](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [9.2 ECC Handling Example Sequence](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

[10.1 How to Read this Chapter](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43

[10.2 Containers and Configuration Parameters](#page-42-1) . . . . . . . . . . . . . . . . 43 [10.2.1 Mem](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.2 MemInstance](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.3 Published Information](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

5 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Known Limitations**

*This document is in draft mode.*

e.g. via a serial peripheral interface.

upper layers:

<span id="page-5-0"></span>**1 Introduction and Functional Overview**

EEPROM, phase change memory (PCM) and ferro electric RAM.

ground OTA software update which require code memory access.

NVM

FEE EA

AUTOSAR Basic Software module Memory Driver (Mem).

devices like reading, writing, erasing and blank checking.

This specification describes the functionality, API and the configuration for the

The Memory Driver provides the basic services for accessing different kinds of memory

Although flash memory is still the most common non-volatile memory technology, the Memory Driver specification considers all relevant memory device technologies like

To harmonize the memory access for the upper layers, the Memory Driver specification also covers access of RAM. Aside from microcontroller internal memory devices, the Memory Device specification can also be applied to external memory devices attached,

In contrast to the Flash and EEPROM Driver specification, the Memory Driver specification explicitly covers also code memory access to support new use cases like back-

Figure [1.1](#page-5-1) shows an example architectural overview with different Memory Drivers and

MEMACC

MEM\_DFLS MEM\_EEP MEM\_PFLS MEM\_EXFLS

<span id="page-5-1"></span>**Figure 1.1: MemAcc Architecture Example**

6 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

MEMIF BNDM OTA Client

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-7-3) AUTOSAR glossary].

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

7 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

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

<span id="page-7-0"></span>**2.1 Physical Segmentation**

<span id="page-7-1"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

AUTOSAR\_SWS\_BSWGeneral

<span id="page-7-7"></span>[4] Requirements on AUTOSAR Features

AUTOSAR\_SRS\_BSWGeneral

terms:

Byte/Word

Page

<span id="page-7-3"></span>[1] Glossary

Sub Address Area Contiguous memory area in the logical address space mapped

Figure [2.1](#page-7-4) gives an overview of the physical segmentation and the according technical

**Figure 2.1: Overview of Physical Segmentation**

8 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Page Burst

<span id="page-7-2"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-7-5"></span>[2] General Specification of Basic Software Modules

<span id="page-7-6"></span>[3] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_SRS\_MemoryHWAbstractionLayer

<span id="page-7-8"></span>[5] General Requirements on Basic Software Modules

Write Page Smallest writeable unit of a memory device (in bytes)

to a sector batch of one memory device.

Some memory device technologies must be accessed considering a physical segmentation. Hence a byte-wise access is not possible for all memory device technologies. This term defines

the minimum size that needs to be written in one access.

<span id="page-7-4"></span>Sector Bank Device

Sector Batch

<span id="page-8-0"></span>**3.2 Related Specification**

quired specification for Mem driver.

Access Module.

cation.

<span id="page-8-2"></span>**4.1 Limitations**

<span id="page-8-3"></span>**4.1.1 General Limitations**

<span id="page-8-4"></span>**4.1.2 Implementation Limitations**

not use any internal buffers.

checksums, redundant storage, etc.).

overhead for 32-Bit microcontroller.

General], which is also valid for Mem driver.

<span id="page-8-1"></span>**4 Constraints and Assumptions**

The following constraints apply for the Mem driver:

sectors/sector bursts for flash memory.

i.e. pages and sectors for flash memory.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-7-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

• The Mem driver only works on physical segments, i.e. pages/page bursts and

• The Mem driver expects any requests to be aligned to the physical segmentation,

Due to this constraints, Mem drivers can only be used in combination with the Memory

Block based memory devices like NAND flash devices are out of scope of this specifi-

• The Mem driver does not provide any strategy for write accesses smaller than the physical segmentation, i.e. pages and sectors for flash memory since it does

• The Mem driver does not provide mechanisms for providing data integrity (e.g.

• The size of Mem driver service requests is limited to 32-Bits to avoid a resource

9 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

The following implementation limitations apply for the Mem driver:

<span id="page-9-0"></span>**4.1.3 Memory Test Capabilities**

<span id="page-9-3"></span>**5.1 SPI Driver**

<span id="page-9-1"></span>**4.2 Applicability to Car Domains**

either store data or perform a software update.

<span id="page-9-2"></span>**5 Dependencies to Other Modules**

Mem driver uses an existing MCAL SPI handler/driver.

**Requirement Description Satisfied by**

dependent layer

information

include files

Modules shall provide configuration rules and

organize the BSW in a hardware independent and a hardware

provide version and identification

perform a pre-processor check of the versions of all imported

constraints to enable plausibility

10 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-9-4"></span>**6 Requirements Tracing**

<span id="page-9-7"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall

<span id="page-9-8"></span>**[SRS\_BSW\_00003]** All software modules shall

<span id="page-9-6"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall

<span id="page-9-5"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

The Mem driver does not provide any general APIs for performing background memory tests since the memory test capabilities are very hardware dependent. To implement memory tests, the Mem driver's hardware specific request service API can be used.

The Mem driver can be used in any domain application that needs memory access to

Typically, external memory devices are connected via a serial bus like SPI (serial peripheral interface). To access such devices, a driver for the SPI peripheral in the microcontroller is needed to access the external memory device. Depending on the implementation of the Mem driver, the SPI driver might be part of the Mem driver or the

The following tables reference the requirements specified in [\[3\]](#page-7-6), [\[4\]](#page-7-7), [\[5\]](#page-7-8) and [\[2\]](#page-7-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_Mem\\_00088\]](#page-21-4)

[\[SWS\\_Mem\\_10009\]](#page-27-1)

[\[SWS\\_Mem\\_00033\]](#page-21-5)

[\[SWS\\_Mem\\_00033\]](#page-21-5)

[\[SWS\\_Mem\\_00066\]](#page-13-3)

[\[SWS\\_Mem\\_00002\]](#page-28-2) [\[SWS\\_Mem\\_00004\]](#page-31-2) [\[SWS\\_Mem\\_00005\]](#page-32-1) [\[SWS\\_Mem\\_00006\]](#page-32-2) [\[SWS\\_Mem\\_00007\]](#page-32-3) [\[SWS\\_Mem\\_00009\]](#page-33-0) [\[SWS\\_Mem\\_00010\]](#page-33-1) [\[SWS\\_Mem\\_00011\]](#page-33-2) [\[SWS\\_Mem\\_00012\]](#page-33-3) [\[SWS\\_Mem\\_00013\]](#page-33-4) [\[SWS\\_Mem\\_00015\]](#page-34-1) [\[SWS\\_Mem\\_00016\]](#page-34-2) [\[SWS\\_Mem\\_00017\]](#page-35-1) [\[SWS\\_Mem\\_00018\]](#page-35-2) [\[SWS\\_Mem\\_00020\]](#page-30-1) [\[SWS\\_Mem\\_00022\]](#page-36-1) [\[SWS\\_Mem\\_00023\]](#page-36-2) [\[SWS\\_Mem\\_00024\]](#page-36-3) [\[SWS\\_Mem\\_00025\]](#page-36-4) [\[SWS\\_Mem\\_00026\]](#page-37-3) [\[SWS\\_Mem\\_00027\]](#page-37-4) [\[SWS\\_Mem\\_00033\]](#page-21-5) [\[SWS\\_Mem\\_00072\]](#page-32-4)

[\[SWS\\_Mem\\_00003\]](#page-31-3) [\[SWS\\_Mem\\_00008\]](#page-33-5) [\[SWS\\_Mem\\_00014\]](#page-34-3) [\[SWS\\_Mem\\_00019\]](#page-30-2) [\[SWS\\_Mem\\_00021\]](#page-35-3) [\[SWS\\_Mem\\_00068\]](#page-37-5) [\[SWS\\_Mem\\_00085\]](#page-29-1) [\[SWS\\_Mem\\_00086\]](#page-30-3)

[\[SWS\\_Mem\\_10000\]](#page-24-4)

[\[SWS\\_Mem\\_10020\]](#page-23-5) [\[SWS\\_Mem\\_10021\]](#page-38-3) [\[SWS\\_Mem\\_10022\]](#page-38-4)

[\[SWS\\_Mem\\_00079\]](#page-27-2) [\[SWS\\_Mem\\_00080\]](#page-29-2) [\[SWS\\_Mem\\_00081\]](#page-29-3) [\[SWS\\_Mem\\_00082\]](#page-14-2) [\[SWS\\_Mem\\_00083\]](#page-29-4) [\[SWS\\_Mem\\_00084\]](#page-30-4)

[\[SWS\\_Mem\\_10024\]](#page-28-3) [\[SWS\\_Mem\\_10025\]](#page-29-5)

**Requirement Description Satisfied by**

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall check passed API

<span id="page-10-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Mem\\_00052\]](#page-22-5)

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

to a configuration structure as

exclusively for one module shall be separated into a dedicated

<span id="page-10-4"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Mem\\_00065\]](#page-22-6)

The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous operation

MemAcc module shall allow the configuration of the priority for different logical address areas

11 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-10-8"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-10-6"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-10-5"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-10-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-10-7"></span>**[SRS\_MemHwAb\_-**

**14031]**

**14034]**

module is called

single parameter

parameters for validity

<span id="page-10-0"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-10-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

[\[SWS\\_Mem\\_00035\]](#page-21-6)

[\[SWS\\_Mem\\_00001\]](#page-26-4) [\[SWS\\_Mem\\_10008\]](#page-26-5) [\[SWS\\_Mem\\_10018\]](#page-26-6)

[\[SWS\\_Mem\\_10010\]](#page-37-6) [\[SWS\\_Mem\\_10012\]](#page-31-4) [\[SWS\\_Mem\\_10013\]](#page-32-5) [\[SWS\\_Mem\\_10014\]](#page-34-4) [\[SWS\\_Mem\\_10016\]](#page-35-4) [\[SWS\\_Mem\\_10017\]](#page-36-5)

[\[SWS\\_Mem\\_00070\]](#page-20-5) [\[SWS\\_Mem\\_10012\]](#page-31-4) [\[SWS\\_Mem\\_10013\]](#page-32-5) [\[SWS\\_Mem\\_10014\]](#page-34-4) [\[SWS\\_Mem\\_10016\]](#page-35-4) [\[SWS\\_Mem\\_10017\]](#page-36-5)

[\[SWS\\_Mem\\_00029\]](#page-14-3) [\[SWS\\_Mem\\_00030\]](#page-14-4) [\[SWS\\_Mem\\_00031\]](#page-14-5) [\[SWS\\_Mem\\_00062\]](#page-13-4) [\[SWS\\_Mem\\_00063\]](#page-13-5) [\[SWS\\_Mem\\_00067\]](#page-14-6) [\[SWS\\_Mem\\_00076\]](#page-14-7) [\[SWS\\_Mem\\_00077\]](#page-14-8) [\[SWS\\_Mem\\_00078\]](#page-14-9) [\[SWS\\_Mem\\_10011\]](#page-28-4) [\[SWS\\_Mem\\_10019\]](#page-24-5)

[\[SWS\\_Mem\\_10026\]](#page-25-2)

[\[SWS\\_Mem\\_00060\]](#page-15-3) [\[SWS\\_Mem\\_10004\]](#page-24-6)

[\[SWS\\_Mem\\_00038\]](#page-16-4) [\[SWS\\_Mem\\_00039\]](#page-16-5) [\[SWS\\_Mem\\_00040\]](#page-17-1) [\[SWS\\_Mem\\_00041\]](#page-17-2) [\[SWS\\_Mem\\_00042\]](#page-18-0) [\[SWS\\_Mem\\_00043\]](#page-18-1) [\[SWS\\_Mem\\_00044\]](#page-18-2) [\[SWS\\_Mem\\_00045\]](#page-18-3) [\[SWS\\_Mem\\_00046\]](#page-19-1) [\[SWS\\_Mem\\_00048\]](#page-19-2) [\[SWS\\_Mem\\_00051\]](#page-20-6) [\[SWS\\_Mem\\_00073\]](#page-19-3)

[\[SWS\\_Mem\\_00036\]](#page-21-7) [\[SWS\\_Mem\\_00037\]](#page-22-7) [\[SWS\\_Mem\\_10002\]](#page-23-6) [\[SWS\\_Mem\\_10007\]](#page-25-3)

[\[SWS\\_Mem\\_00001\]](#page-26-4)

**Requirement Description Satisfied by**

configurable

for initialization

functions

services

driver shall provide

Mem driver shall be statically

MemAcc module and Mem driver shall provide an interface

MemAcc module and Mem

MemAcc module and Mem driver shall support optional

MemAcc module and Mem driver shall provide a synchronous status function

MemAcc module shall support multiple Mem drivers for different

Mem driver and shall support multiple instances of the same

MemAcc module and Mem driver shall provide measures for

dynamic driver activation

MemAcc module and Mem driver shall provide support for

MemAcc module shall provide optional support for the initialization and main function triggering of memory drivers

12 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

64-Bit address range

types of memory

memory device

asynchronous memory access

<span id="page-11-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-0"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-8"></span>**[SRS\_MemHwAb\_-**

**14036]**

**14037]**

**14038]**

**14039]**

**14040]**

**14042]**

**14043]**

**14045]**

**14046]**

**14047]**

[\[SWS\\_Mem\\_00038\]](#page-16-4) [\[SWS\\_Mem\\_00041\]](#page-17-2) [\[SWS\\_Mem\\_00042\]](#page-18-0) [\[SWS\\_Mem\\_00043\]](#page-18-1) [\[SWS\\_Mem\\_00044\]](#page-18-2) [\[SWS\\_Mem\\_00045\]](#page-18-3) [\[SWS\\_Mem\\_00046\]](#page-19-1) [\[SWS\\_Mem\\_00048\]](#page-19-2) [\[SWS\\_Mem\\_00051\]](#page-20-6) [\[SWS\\_Mem\\_00073\]](#page-19-3)

[\[SWS\\_Mem\\_00057\]](#page-13-6) [\[SWS\\_Mem\\_00059\]](#page-13-7)

[\[SWS\\_Mem\\_00061\]](#page-31-5) [\[SWS\\_Mem\\_10015\]](#page-30-5)

[\[SWS\\_Mem\\_00053\]](#page-15-4) [\[SWS\\_Mem\\_10017\]](#page-36-5)

[\[SWS\\_Mem\\_00087\]](#page-26-7)

**Requirement Description Satisfied by**

activation

Mem driver shall use a standard binary format for dynamic driver

Mem driver shall handle only

Mem driver shall provide a function to a system ECC handle

to propagate ECC errors

specific functionalities

*Initialization functions*

<span id="page-12-0"></span>**7 Functional Specification**

This chapter defines the behavior of the Mem driver.

tation of the underlying memory device technology.

MemAcc module and Mem driver shall provide a generic function to access the hardware

Check parameters passed to

Mem driver shall not buffer data [\[SWS\\_Mem\\_10003\]](#page-24-7)

Module abbreviation [\[SWS\\_Mem\\_00074\]](#page-23-7)

Module implementation prefix [\[SWS\\_Mem\\_00074\]](#page-23-7)

General file naming convention [\[SWS\\_Mem\\_00074\]](#page-23-7)

File names are non-ambiguous [\[SWS\\_Mem\\_00074\]](#page-23-7)

The API of the module is defined in chapter [8,](#page-23-1) while the configuration is defined in [10.](#page-41-1)

The Mem driver's task is the low level memory access based on the physical segmen-

The API of the Mem driver is memory device technology independent and thus provides

All high level functionality like cross-segment operations are handled by the Memory Access Module to keep the complexity and the footprint of the Mem drivers as small as

13 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

a memory device agnostic interface to the Memory Access Module upper layer.

one job at one time

<span id="page-12-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-10"></span>**[SWS\_BSW\_-**

<span id="page-12-5"></span>**[SWS\_BSW\_-**

<span id="page-12-6"></span>**[SWS\_BSW\_-**

<span id="page-12-7"></span>**[SWS\_BSW\_-**

<span id="page-12-8"></span>**[SWS\_BSW\_-**

<span id="page-12-1"></span>**7.1 Overview**

possible.

**14049]**

**14050]**

**14051]**

**14053]**

**14056]**

**00050]**

**00101]**

**00102]**

**00103]**

**00171]**

<span id="page-13-0"></span>**7.1.1 Key Aspects**

• Support of code memories

• Dynamic activation of Mem drivers

• Support of optional memory services

• Multi instance support

• 64-Bit device support

<span id="page-13-1"></span>**7.2 Functional Elements**

at a time.c*[\(SRS\\_MemHwAb\\_14050\)](#page-12-2)*

<span id="page-13-2"></span>**7.2.1 Job Management**

*[wAb\\_14040\)](#page-11-0)*

*[14040\)](#page-11-0)*

• Harmonized, memory device agnostic upper layer interface

• Generic interface for providing memory device specific services

*layer, there is no need to implement a job queue in the Mem driver.*

rejected by an E\_NOT\_OK return code.c*[\(SRS\\_MemHwAb\\_14050\)](#page-12-2)*

<span id="page-13-6"></span>**[SWS\_Mem\_00057]**{DRAFT} dA Mem driver instance shall allow only one job request

*Note: Since the MemAcc module takes care about the job management of the upper*

<span id="page-13-7"></span>**[SWS\_Mem\_00059]**{DRAFT} dIf the Mem driver is not able to process a job request, e.g. due to a pending request or due to an invalid parameter, the job request shall be

<span id="page-13-3"></span>**[SWS\_Mem\_00066]**{DRAFT} dAll job requests triggered by asynchronous Mem driver services shall be executed within the [Mem\\_MainFunction](#page-38-5).c*[\(SRS\\_BSW\\_00172\)](#page-10-0)*

<span id="page-13-4"></span>**[SWS\_Mem\_00062]**{DRAFT} dIf the memory hardware provides ECC information, the Mem driver shall check for correctable ECC errors and set the job result code to MEM\_ECC\_CORRECTED and proceed with the current job processing.c*[\(SRS\\_MemH-](#page-11-0)*

<span id="page-13-5"></span>**[SWS\_Mem\_00063]**{DRAFT} dIf the memory hardware provides ECC information, the Mem driver shall check for uncorrectable ECC errors and set the job result code to MEM\_ECC\_UNCORRECTED and abort the current job processing.c*[\(SRS\\_MemHwAb\\_-](#page-11-0)*

14 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-14-0"></span>**7.2.1.1 Job Status/Job Results**

The Mem driver provides the [Mem\\_GetJobResult](#page-28-5) service to retrieve the current job processing status as well as the result of the last processed job. Once a new job is processed, the result of the last processed job gets overwritten by the current status/result.

<span id="page-14-3"></span>**[SWS\_Mem\_00029]**{DRAFT} dThe Mem driver shall keep track of the job processing

<span id="page-14-4"></span>**[SWS\_Mem\_00030]**{DRAFT} dOnce a job request is accepted, the job processing

<span id="page-14-6"></span>**[SWS\_Mem\_00067]**{DRAFT} dAfter a job was successfully processed, the job

<span id="page-14-5"></span>**[SWS\_Mem\_00031]**{DRAFT} dIn case a pending job was not able to complete, the job processing status shall be set to MEM\_JOB\_FAILED.c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

<span id="page-14-7"></span>**[SWS\_Mem\_00076]**{DRAFT} dIn case the job processing was completed but the results of the last Mem job didn't meet the expected result, e.g. a blank check operation was applied on a non-blank memory area, the job result shall be set to

<span id="page-14-8"></span>**[SWS\_Mem\_00077]**{DRAFT} dIn case the last memory operation was completed but the ECC circuit corrected an ECC error, the job result shall be set to

<span id="page-14-9"></span>**[SWS\_Mem\_00078]**{DRAFT} dIn case the last memory operation didn't complete due to an uncorrectable ECC error, the job result shall be set to MEM\_ECC\_UNCORRECTED.c

To reduce delays for prioritizing memory accesses, the Mem driver provides services

<span id="page-14-2"></span>**[SWS\_Mem\_00082]**{DRAFT} dIn case a memory device provides a hardware-based suspend/resume mechanism, the Mem driver shall utilize the hardware capabilities to implement the [Mem\\_Suspend](#page-28-6) and [Mem\\_Resume](#page-29-6) services. If no hardware suspend/resume support is available, the [Mem\\_Suspend](#page-28-6) and [Mem\\_Resume](#page-29-6) services shall return

15 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

and the result of the last processed job.c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

status shall be set to MEM\_JOB\_PENDING.c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

MEM\_INCONSISTENT.c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

MEM\_ECC\_CORRECTED.c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

<span id="page-14-1"></span>**7.2.1.2 Job Suspend/Resume**

for suspending/resuming memory operations.

MEM\_E\_SERVICE\_NOT\_AVAIL.c*[\(SRS\\_MemHwAb\\_14031\)](#page-10-1)*

processing status shall be set to MEM\_JOB\_OK.c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

*Note: If no hardware-based suspend/resume operation is available, prioritization is*

To support memory device specific services, Mem driver implementations can provide

Figure [9.1](#page-40-2) shows a typical use case for using a hardware specific service to implement

<span id="page-15-4"></span>**[SWS\_Mem\_00053]**{DRAFT} dAll hardware specific routines shall be accessed by the

<span id="page-15-3"></span>**[SWS\_Mem\_00060]**{DRAFT} dThe Mem driver implementation shall support multiple

*Note: For the OTA software update use case, multiple memory devices of the same*

To support use cases where the Mem driver shall not be permanently available, i.e. to prevent accidental overwriting of memory areas, the Mem driver shall provide mea-

Both options require that the Mem driver is compiled as a separate binary. In case the Mem driver binary is part of the application image, the Mem driver binary image should to be encrypted, e.g. by a XOR operation and only be decrypted in RAM if the Mem driver shall be activated. The download or decryption operation of the Mem driver must

To provide interoperability of different Mem driver implementations, the Mem drivers need to build according to standardized binary image format. The Mem driver binary

16 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*only possible based on the physical memory segmentation.*

Mem\_HwSpecificService() service.c*[\(SRS\\_MemHwAb\\_14056\)](#page-12-3)*

instances of the same memory device.c*[\(SRS\\_MemHwAb\\_14043\)](#page-11-1)*

sures that allow dynamic activation or download of Mem drivers.

• Copy/decrypt a Mem driver ROM binary image into RAM

be implemented as a CDD and is not covered by this specification.

• Download of a Mem driver binary image into RAM

<span id="page-15-0"></span>**7.2.2 Hardware Specific Services**

a hardware specific error handling.

<span id="page-15-1"></span>**7.2.3 Multi Memory Device Instance Support**

*type are used to expand the memory resources.*

There are two options to support this use case:

image format is defined in chapter [7.2.6.](#page-16-3)

<span id="page-15-2"></span>**7.2.4 Dynamic Driver Activation**

hardware specific services.

<span id="page-16-5"></span>**[SWS\_Mem\_00039]**{DRAFT} dIf built as a separate image, the Mem driver shall be completely self contained, i.e. it must not call any library or any other external func-

*Note: Since the Mem driver is running in a different context than it was built, it must not depend on any external functions or libraries. Therefore, the development error detection mechanisms is not available in case the Mem driver is built as a separate*

<span id="page-16-4"></span>**[SWS\_Mem\_00038]**{DRAFT} dThe Mem driver shall provide two ways for the service

*Note: Some use cases like OTA background software update might require dynamic Mem driver activation using the indirect service invocation while simple use cases like*

In case the Mem driver service functions are directly invoked, the Mem driver is linked with the application software and the Mem driver service functions are directly called

The indirect service invocation is needed for the dynamic driver activation feature de-

This chapter specifies the Mem driver binary image format. The binary image format

17 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

• Indirect service invocation by a function pointer table

c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

*NVM data storage want to use direct service invocation.*

• Header, containing management information

tions.c*[\(SRS\\_MemHwAb\\_14045\)](#page-11-2)*

<span id="page-16-0"></span>**7.2.5 Service Invocation**

<span id="page-16-1"></span>**7.2.5.1 Direct Invocation**

by the MemAcc module.

scribed in chapter [7.2.4.](#page-15-2)

is split into five parts:

<span id="page-16-2"></span>**7.2.5.2 Indirect Invocation**

<span id="page-16-3"></span>**7.2.6 Binary Image Format**

• Service function pointer table

• Service function implementation

• Direct service invocation

function invocation:

*binary.*

• Delimiter

Delimiter Delimiter Pattern

<span id="page-17-0"></span>**7.2.6.1 Header**

*[MemHwAb\\_14049\)](#page-12-4)*

*Size [bytes]*

<span id="page-17-4"></span>*Offset [bytes]*

Header Unique ID Header Address Flags Delimiter Address

Figure [7.1](#page-17-3) shows an overview of the Mem driver binary image:

Header

Service Function Pointer Table

Service Implementation

<span id="page-17-3"></span>Delimiter

**Figure 7.1: Binary Image Format Overview**

<span id="page-17-1"></span>**[SWS\_Mem\_00040]**{DRAFT} dSince Mem drivers are always hardware/CPU specific, the byte order of data fields and address information within the Mem driver binary shall

<span id="page-17-2"></span>**[SWS\_Mem\_00041]**{DRAFT} dThe header part of the Mem driver binary shall follow the structure defined in table [7.1.](#page-17-4) The size of the address information depends on the configured MemAcc\_AddressType (4 or 8 bytes).c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_-](#page-12-4)*

0 8 Unique ID Mem driver unique identifier - used to validate Mem driver version information, etc.

16 4/8 Header address Start address of Mem driver image header - used to verify consistency of

5

18 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Mem driver RAM buffer/ROM image location.

8 8 Flags Flags used for additional development error detection.

follow the standard CPU byte order.c*[\(SRS\\_MemHwAb\\_14045\)](#page-11-2)*

*Note: Avoid unnecessary address/data format conversions.*

*Name Description*

Binary Image

AUTOSAR CP R21-11

Service Function Pointer Table Mem\_Init Service Function Ptr Mem\_MainFunction Service Function Ptr Mem\_GetJobResult Service Function Ptr Mem\_Read Service Function Ptr ... Mem\_HwSpecificService Function Ptr

4 20/24 4/8 Delimiter address Address of Mem driver binary image delimiter pattern - used to validate if the binary is complete.

**Table 7.1: Header Binary Format**

<span id="page-18-0"></span>**[SWS\_Mem\_00042]**{DRAFT} dThe unique identifier is used for unique identification of Mem drivers. The format of the unique identifier shall follow the structure defined in

0 2 ABI version BCD-encoded Mem driver binary interface version. Any change of the

**Table 7.2: Unique ID Format**

<span id="page-18-1"></span>**[SWS\_Mem\_00043]**{DRAFT} dThe ABI version of a Mem driver following this specifi-

<span id="page-18-2"></span>**[SWS\_Mem\_00044]**{DRAFT} dThe header address is used for development error checks to verify the consistency of the linked Mem driver binary image with the lo-

In case of a relocatable/position independent Mem driver binary, the header address shall be set to zero, otherwise, the header address shall hold the physical start address

<span id="page-18-3"></span>**[SWS\_Mem\_00045]**{DRAFT} dThe flag part of the Mem driver header is a bit-field

The format of the flag bit-field shall follow the structure defined in table [7.3.](#page-19-4)c*[\(SRS\\_-](#page-11-2)*

19 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

cation shall be 0001.c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

cation of the RAM buffer which is used for execution of the Mem driver.

which holds additional information for develop error checks.

*[MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

of the Mem driver binary.c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

interface version will also require an update of the MemAcc module.

table [7.2.](#page-18-4)c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

*Name Description*

2 2 Vendor ID Standard AUTOSAR vendor identification. 4 4 Driver ID Vendor specific driver identification.

<span id="page-18-5"></span>**7.2.6.1.1 Unique ID**

*Size [bytes]*

**7.2.6.1.2 Header Address**

**7.2.6.1.3 Flags**

<span id="page-18-4"></span>*Offset [bytes]*

<span id="page-19-4"></span>*Offset [bits]*

*Size [bits]*

**7.2.6.1.4 Delimiter Address**

<span id="page-19-0"></span>**7.2.6.2 Service Function Pointer Table**

used to reference the Mem driver service functions.

*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

<span id="page-19-5"></span>*Entry Name Description*

*Name Description*

1 31 Reserved Reserved by this specification - shall be 0.

32 32 Vendor specific Vendor specific flags.

0 1 Relocatable binary If this bit is set, the Mem driver binary is relocatable and no address

consistency checks can be done.

**Table 7.3: Flag Format**

<span id="page-19-1"></span>**[SWS\_Mem\_00046]**{DRAFT} dThe delimiter address part of the Mem driver header is used for development error checks to verify that the Mem driver binary is complete

In case of a relocatable/position independent Mem driver binary, the delimiter address shall be set to zero, otherwise, the delimiter address shall hold the physical address of

<span id="page-19-3"></span>**[SWS\_Mem\_00073]**{DRAFT} dThe function pointer table is a standardized structure

The format of function pointer table shall follow the structure defined in table [7.4.](#page-19-5)c

by checking the delimiter pattern linked to the end of the Mem driver binary.

the delimiter pattern.c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

 Init service pointer Function pointer to Mem driver Init service. DeInit service pointer Function pointer to Mem driver DeInit service. MainFunction service pointer Function pointer to Mem driver MainFunction service. GetJobResult service pointer Function pointer to Mem driver GetJobResult service.

5 Read service pointer Function pointer to Mem driver Read service. 6 Write service pointer Function pointer to Mem driver Write service. 7 Erase service pointer Function pointer to Mem driver Erase service.

 PropagateError service pointer Function pointer to Mem driver PropagateError service. BlankCheck service pointer Function pointer to Mem driver BlankCheck service. Suspend service pointer Function pointer to Mem driver Suspend service. Resume service pointer Function pointer to Mem driver Resume service.

12 HwSpecificService service pointer Function pointer to Mem driver HwSpecificService service. **Table 7.4: Function Pointer Table**

<span id="page-19-2"></span>**[SWS\_Mem\_00048]**{DRAFT} dThe size of the Mem driver function pointers shall be

20 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

machine/CPU specific.c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_14049\)](#page-12-4)*

*Note: The system integrator has to ensure to use the same memory model for the*

The delimiter field marks the end of the Mem driver binary image. The format of the

<span id="page-20-6"></span>**[SWS\_Mem\_00051]**{DRAFT} dThe value of the delimiter field shall be the ones' complement of the unique identifier value.c*[\(SRS\\_MemHwAb\\_14045,](#page-11-2) [SRS\\_MemHwAb\\_-](#page-12-4)*

Since not all Mem driver services are relevant for all memory device technologies, the Mem driver provides mechanisms to indicate to the MemAcc module which services

Independent, if a service is relevant, the Mem driver shall provide all standard services

<span id="page-20-5"></span>**[SWS\_Mem\_00070]**{DRAFT} dIn case a service is not relevant for a specific memory device technology, the service shall always return MEM\_E\_SERVICE\_NOT\_AVAIL.c

The Mem driver is initialized via [Mem\\_Init](#page-26-8). Except for [Mem\\_GetVersionInfo](#page-27-3), [Mem\\_MainFunction](#page-38-5) and [Mem\\_Init](#page-26-8), the API functions of the Mem driver may only

Since most of the Mem driver services are asynchronous services, the [Mem\\_Main-](#page-38-5)[Function](#page-38-5) needs to be cyclically triggered. Since Mem driver don't need to measure times or do any timing supervision, there is no need to call the [Mem\\_MainFunction](#page-38-5)

21 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

be called after the module has been properly initialized.

delimiter field shall follow the unique identifier defined in paragraph [7.2.6.1.1.](#page-18-5)

*Mem driver and the MemAcc module.*

<span id="page-20-0"></span>**7.2.6.3 Delimiter**

<span id="page-20-1"></span>**7.2.7 Optional Services**

as defined in chapter [8.3.](#page-26-0)

*[\(SRS\\_MemHwAb\\_14039\)](#page-11-3)*

<span id="page-20-2"></span>**7.3 Module Handling**

<span id="page-20-3"></span>**7.3.1 Initialization**

<span id="page-20-4"></span>**7.3.2 Scheduling**

with a fixed cycle.

*[14049\)](#page-12-4)*

are available.

Handling ECC errors is very hardware specific but typically a non-maskable interrupt is triggered by the ECC circuit. Dealing with ECC errors has to be done on a system

To propagate memory ECC errors to the upper layer, the Mem driver provides the [Mem\\_PropagateError](#page-30-6) API which can be called by the system ECC error handler to

Figure [9.2](#page-41-2) shows an example ECC handling sequence to illustrate the usage of the

<span id="page-21-5"></span>**[SWS\_Mem\_00033]**{DRAFT} dThe Mem driver shall check static configuration parameters statically (at the latest during compile time) for correctness.c*[\(SRS\\_BSW\\_-](#page-10-2)*

<span id="page-21-4"></span>**[SWS\_Mem\_00088]**{DRAFT} dThe Mem driver shall not verify the result of a write or

*Note: Consistency checks shall be implemented by the upper layers, e.g., by reading*

<span id="page-21-6"></span>**[SWS\_Mem\_00035]**{DRAFT} dThe Mem driver shall not perform any sort of address or length alignment in case physical segmentation needs to be considered, e.g. for

*Note: The MemAcc module takes care about alignment/splitting Mem service requests*

<span id="page-21-7"></span>**[SWS\_Mem\_00036]**{DRAFT} dThe Mem driver shall inherit the size of Mem\_AddressType from MemAcc\_AddressType to support memories larger

*Note: This requirement applies for all Mem drivers, independent if the physical memory*

22 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

level as the error reaction needs to be handled on system level as well.

<span id="page-21-0"></span>**7.3.3 ECC Handling**

forward ECC errors.

[Mem\\_PropagateError](#page-30-6) API.

<span id="page-21-1"></span>**7.4 General Design Rules**

erase operation.c*[\(RS\\_BRF\\_01000\)](#page-9-7)*

flash memory.c*[\(SRS\\_MemHwAb\\_14036\)](#page-11-4)*

than 4GBytes.c*[\(SRS\\_MemHwAb\\_14046\)](#page-11-5)*

*according to the configure physical segmentation.*

<span id="page-21-2"></span>**7.4.1 Address Alignment**

<span id="page-21-3"></span>**7.4.2 64-Bit Support**

*size is less than 4GBytes.*

*[00323,](#page-10-2) [SRS\\_BSW\\_00167,](#page-9-5) [SRS\\_BSW\\_00004\)](#page-9-6)*

*back the data or performing an explicit blank check.*

<span id="page-22-7"></span>**[SWS\_Mem\_00037]**{DRAFT} dIf the maximum physical memory size of a device does not exceed 4GBytes, the Mem driver shall perform an explicit cast and work internally

<span id="page-22-5"></span>**[SWS\_Mem\_00052]**{DRAFT} **Development Error Types** dThe development error

MEM\_E\_UNINIT 0x01

MEM\_E\_PARAM\_INSTANCE\_ID 0x05

MEM\_E\_JOB\_PENDING 0x06

<span id="page-22-8"></span>*Type of error Related error code Value*

API service called with NULL pointer MEM\_E\_PARAM\_POINTER 0x02 API service called with an invalid address MEM\_E\_PARAM\_ADDRESS 0x03 API service called with an invalid length MEM\_E\_PARAM\_LENGTH 0x04

**Table 7.5: Development Error Types for MEM**

<span id="page-22-6"></span>**[SWS\_Mem\_00065]**{DRAFT} dThe Mem driver does not use transient faults. In case the memory device supports extended error checks, the Mem driver shall indicate them

23 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

to the upper layer using the normal fault handling.c*[\(SRS\\_BSW\\_00452\)](#page-10-4)*

*Note: Simplify system design by just having one fault handling mechanism.*

types defined for Mem are listed in table [Table](#page-22-8) [7.5.](#page-22-8)c*[\(SRS\\_BSW\\_00385\)](#page-10-3)*

with a 32-Bit address type.c*[\(SRS\\_MemHwAb\\_14046\)](#page-11-5)*

<span id="page-22-0"></span>**7.5 Error Classification**

<span id="page-22-1"></span>**7.5.1 Development Errors**

API service called without module

API service called with an invalid driver

API service called while a job request is

<span id="page-22-2"></span>**7.5.2 Runtime Errors**

<span id="page-22-3"></span>**7.5.3 Transient Faults**

<span id="page-22-4"></span>**7.5.4 Production Errors**

There are no production errors.

There are no runtime errors.

initialization

instance ID

still in progress

*Note: Avoid resource overhead on 32-Bit microcontroller.*

AUTOSAR CP R21-11

*[hex]*

<span id="page-23-0"></span>**7.5.5 Extended Production Errors**

<span id="page-23-1"></span>**8 API Specification**

<span id="page-23-2"></span>**8.1 Imported Types**

<span id="page-23-5"></span>**[SWS\_Mem\_10020]** d

c*[\(SRS\\_BSW\\_00415\)](#page-10-5)*

<span id="page-23-3"></span>**8.2 Type Definitions**

<span id="page-23-4"></span>**8.2.1 Mem\_AddressType**

*Kind* Type

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14046\)](#page-11-5)*

<span id="page-23-6"></span>**[SWS\_Mem\_10002]**{DRAFT} d

*Name* Mem\_AddressType (draft)

*Derived from* MemAcc\_AddressType

*Description* Physical memory device address type

**Tags:** atp.Status=draft

There are no extended production errors.

*[SWS\\_BSW\\_00103,](#page-12-7) [SWS\\_BSW\\_00171\)](#page-12-8)*

<span id="page-23-7"></span>**[SWS\_Mem\_00074]**{DRAFT} dThe Mem driver API names, type definitions and file naming scheme shall follow the standard AUTOSAR BSW Module implementation prefix with vendorId and vendorApiInfix.c*[\(SWS\\_BSW\\_00101,](#page-12-5) [SWS\\_BSW\\_00102,](#page-12-6)*

In this chapter all types included from the following files are listed.

MemAcc MemAcc.h MemAcc\_AddressType (draft)

Std\_Types.h Std\_VersionInfoType

24 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-24-0"></span>**8.2.2 Mem\_ConfigType**

*Kind* Structure

*Available via* Mem.h

c*[\(SRS\\_BSW\\_00414\)](#page-10-6)*

<span id="page-24-1"></span>**8.2.3 Mem\_DataType**

*Kind* Type *Derived from* uint8

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14051\)](#page-12-9)*

<span id="page-24-2"></span>**8.2.4 Mem\_InstanceIdType**

<span id="page-24-6"></span>**[SWS\_Mem\_10004]**{DRAFT} d

*Kind* Type *Derived from* uint32

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14043\)](#page-11-1)*

<span id="page-24-3"></span>**8.2.5 Mem\_JobResultType**

<span id="page-24-5"></span>**[SWS\_Mem\_10019]**{DRAFT} d

*Name* Mem\_InstanceIdType (draft)

notification.

**Tags:** atp.Status=draft

<span id="page-24-7"></span>**[SWS\_Mem\_10003]**{DRAFT} d

*Name* Mem\_DataType (draft)

*Description* Read data user buffer type

**Tags:** atp.Status=draft

*Description* Job end notification function called by Mem in case the job processing is configured for job end

25 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-24-4"></span>**[SWS\_Mem\_10000]**{DRAFT} d

*Name* Mem\_ConfigType (draft)

*Description* Postbuild configuration structure type

**Tags:** atp.Status=draft

MEM\_JOB\_OK 0x00 The last job has been finished successfully

MEM\_ECC\_CORRECTED 0x05 Correctable ECC errors occurred during

<span id="page-25-4"></span>0x04 Uncorrectable ECC errors occurred during memory access

memory access

MEM\_JOB\_PENDING 0x01 A job is currently being processed MEM\_JOB\_FAILED 0x02 Job failed for some unspecific reason MEM\_INCONSISTENT 0x03 The checked page is not blank

*Name* Mem\_JobResultType (draft)

MEM\_ECC\_ UNCORRECTED

**Tags:** atp.Status=draft

*Description* Asynchronous job result type

*Kind* Enumeration

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

<span id="page-25-0"></span>**8.2.6 Mem\_LengthType**

*Kind* Type *Derived from* uint32

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14046\)](#page-11-5)*

<span id="page-25-1"></span>**8.2.7 Mem\_HwServiceIdType**

<span id="page-25-2"></span>**[SWS\_Mem\_10026]**{DRAFT} d

*Kind* Type *Derived from* uint32

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14042\)](#page-11-6)*

*Name* Mem\_HwServiceIdType (draft)

*Description* Hardware specific service request identifier type **Tags:** atp.Status=draft

26 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-25-3"></span>**[SWS\_Mem\_10007]**{DRAFT} d

*Name* Mem\_LengthType (draft)

*Description* Physical memory device length type

**Tags:** atp.Status=draft

*Range*

<span id="page-26-0"></span>**8.3 Function Definitions**

<span id="page-26-1"></span>**8.3.1 Synchronous Functions**

<span id="page-26-5"></span>**[SWS\_Mem\_10008]**{DRAFT} d

*Service Name* Mem\_Init (draft) *Syntax* void Mem\_Init **(**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14037\)](#page-11-7)*

*be set to a NULL pointer value.*

<span id="page-26-6"></span>**[SWS\_Mem\_10018]**{DRAFT} d

<span id="page-26-3"></span>**8.3.1.2 Mem\_DeInit**

*[BSW\\_00050\)](#page-12-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-26-9"></span>**)**

<span id="page-26-8"></span>const Mem\_ConfigType**\*** configPtr

*Parameters (in)* configPtr Pointer to the configuration data structure - since Mem driver is a

<span id="page-26-4"></span>**[SWS\_Mem\_00001]**{DRAFT} dThe service [Mem\\_Init](#page-26-8) shall initialize the Mem driver internal states and set the Mem driver job processing state to MEM\_JOB\_OK.c*[\(SRS\\_-](#page-11-7)*

<span id="page-26-7"></span>**[SWS\_Mem\_00087]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Init](#page-26-8) shall raise the development error MEM\_E\_PARAM\_POINTER if the [configPtr](#page-26-9) argument is not a NULL pointer.c*[\(SWS\\_-](#page-12-10)*

*Note: The configuration pointer* [configPtr](#page-26-9) *is currently not used and shall therefore*

27 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*Description* Initialization function - initializes all variables and sets the module state to initialized.

**Tags:** atp.Status=draft

*[MemHwAb\\_14037,](#page-11-7) [SRS\\_MemHwAb\\_14047\)](#page-11-8)*

precompile module this parameter is typically not used.

<span id="page-26-2"></span>**8.3.1.1 Mem\_Init**

*Service Name* Mem\_DeInit (draft) *Syntax* void Mem\_DeInit **(**

*Service ID [hex]* 0x0b

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14037\)](#page-11-7)*

*[\(SRS\\_MemHwAb\\_14031\)](#page-10-1)*

*Service ID [hex]* 0x02

*Return value* None

*Available via* Mem.h

c*[\(SRS\\_BSW\\_00003\)](#page-9-8)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-27-0"></span>**8.3.1.3 Mem\_GetVersionInfo**

<span id="page-27-1"></span>**[SWS\_Mem\_10009]**{DRAFT} d

*Service Name* Mem\_GetVersionInfo (draft) *Syntax* void Mem\_GetVersionInfo **(**

**)**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-27-4"></span>void **)**

processed.

**Tags:** atp.Status=draft

*Description* De-initialize module. If there is still an access job pending, it is immediately terminated (using

<span id="page-27-2"></span>**[SWS\_Mem\_00079]**{DRAFT} dThe service [Mem\\_DeInit](#page-27-4) shall cancel any ongoing flash operations in the hardware and de-initialize the Mem driver internal states.c

<span id="page-27-3"></span>Std\_VersionInfoType**\*** versionInfoPtr

*Parameters (out)* versionInfoPtr Pointer to standard version information structure.

28 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*Description* Service to return the version information of the Mem module.

<span id="page-27-5"></span>**Tags:** atp.Status=draft

hardware cancel operation) and the Mem driver module state is set to unitialized. Therefore, Mem must be re-initialized before it will accept any new job requests after this service is

<span id="page-28-2"></span>**[SWS\_Mem\_00002]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_GetVersionInfo](#page-27-3) shall raise the development error MEM\_E\_PARAM\_POINTER if the [versionInfoPtr](#page-27-5) argument is a NULL pointer.c

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

<span id="page-28-0"></span>**8.3.1.4 Mem\_GetJobResult**

<span id="page-28-4"></span>**[SWS\_Mem\_10011]**{DRAFT} d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14040\)](#page-11-0)*

<span id="page-28-1"></span>**8.3.1.5 Mem\_Suspend**

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-28-3"></span>**[SWS\_Mem\_10024]**{DRAFT} d

*Service Name* Mem\_Suspend (draft) *Syntax* void Mem\_Suspend **(**

**)**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Mem\_GetJobResult (draft)

**)**

*Syntax* Mem\_JobResultType Mem\_GetJobResult **(**

*Return value* [Mem\\_JobResultType](#page-25-4) Most recent job result. *Description* Service to return results of the most recent job. **Tags:** atp.Status=draft

<span id="page-28-5"></span>Mem\_InstanceIdType instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

<span id="page-28-6"></span>Mem\_InstanceIdType instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

5

29 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

*Description* Suspend active memory operation using hardware mechanism.

**Tags:** atp.Status=draft

4

<span id="page-29-2"></span>**[SWS\_Mem\_00080]**{DRAFT} dThe service [Mem\\_Suspend](#page-28-6) shall suspend any ongoing flash operations using an according hardware mechanism.c*[\(SRS\\_MemHwAb\\_14031\)](#page-10-1)*

<span id="page-29-4"></span>**[SWS\_Mem\_00083]**{DRAFT} dIn case a suspend operation is already in pending, [Mem\\_Suspend](#page-28-6) shall reject the request by returning E\_NOT\_OK without further actions.c

<span id="page-29-1"></span>**[SWS\_Mem\_00085]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_Suspend](#page-28-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Suspend](#page-28-6) shall raise the development error

<span id="page-29-6"></span>Mem\_InstanceIdType instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

*Description* Resume suspended memory operation using hardware mechanism.

<span id="page-29-3"></span>**[SWS\_Mem\_00081]**{DRAFT} dThe service [Mem\\_Resume](#page-29-6) shall resume a flash operations that was suspended by the service [Mem\\_Suspend](#page-28-6).c*[\(SRS\\_MemHwAb\\_14031\)](#page-10-1)*

30 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Tags:** atp.Status=draft

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14034\)](#page-10-7)*

*[\(SRS\\_MemHwAb\\_14031\)](#page-10-1)*

<span id="page-29-0"></span>**8.3.1.6 Mem\_Resume**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14034\)](#page-10-7)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-29-5"></span>**[SWS\_Mem\_10025]**{DRAFT} d

*Service Name* Mem\_Resume (draft) *Syntax* void Mem\_Resume **(**

**)**

MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

<span id="page-30-4"></span>**[SWS\_Mem\_00084]**{DRAFT} dIn case no suspend operation is pending, [Mem\\_-](#page-29-6) [Resume](#page-29-6) shall reject the request by returning E\_NOT\_OK without further actions.c

<span id="page-30-3"></span>**[SWS\_Mem\_00086]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_Resume](#page-29-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Resume](#page-29-6) shall raise the development error

<span id="page-30-6"></span>Mem\_InstanceIdType instanceId

*Parameters (in)* instanceId ID of the related memory driver instance.

**Tags:** atp.Status=draft

development error MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

*Description* This service can be used to report an access error in case the Mem driver cannot provide the

<span id="page-30-2"></span>**[SWS\_Mem\_00019]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_PropagateError](#page-30-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_PropagateError](#page-30-6) shall raise the

<span id="page-30-1"></span>**[SWS\_Mem\_00020]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_PropagateError](#page-30-6) shall check that the provided [instanceId](#page-30-7) is consistent with the configuration. If this check fails, [Mem\\_Prop](#page-30-6)[agateError](#page-30-6) shall raise the development error MEM\_E\_PARAM\_INSTANCE\_ID.c

31 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

propagate an ECC error to the memory upper layers..

access error information - typically for ECC faults. It is called by the system ECC handler to

*[\(SRS\\_MemHwAb\\_14031\)](#page-10-1)*

MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

*Service Name* Mem\_PropagateError (draft) *Syntax* void Mem\_PropagateError **(**

<span id="page-30-7"></span>**)**

<span id="page-30-0"></span>**8.3.1.7 Mem\_PropagateError**

<span id="page-30-5"></span>**[SWS\_Mem\_10015]**{DRAFT} d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14053\)](#page-12-11)*

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-31-5"></span>**[SWS\_Mem\_00061]**{DRAFT} dIf the [Mem\\_PropagateError](#page-30-6) service is called, the Mem driver shall set the job result code to MEM\_ECC\_UNCORRECTED and cancel the

> <span id="page-31-6"></span>Mem\_InstanceIdType instanceId, Mem\_AddressType sourceAddress, Mem\_DataType**\*** destinationDataPtr,

<span id="page-31-10"></span>length Read length in bytes.

*Parameters (out)* destinationDataPtr Destination memory pointer to store the read data.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Triggers a read job to copy the from the source address into the referenced destination data

<span id="page-31-3"></span>**[SWS\_Mem\_00003]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Read](#page-31-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Read](#page-31-6) shall raise the development error

<span id="page-31-2"></span>**[SWS\_Mem\_00004]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_Read](#page-31-6) shall check that the provided [instanceId](#page-31-7) is consistent with the configuration. If this check fails, [Mem\\_Read](#page-31-6) shall raise the

32 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

module.

implemented.

buffer. The result of this service can be retrieved using the Mem\_GetJobResult API. If the read operation was successful, the result of the job is MEM\_JOB\_OK. If the read operation failed, the result of the job is either MEM\_JOB\_FAILED in case of a general error or MEM\_ECC\_ CORRECTED/MEM\_ECC\_UNCORRECTED in case of a correctable/uncorrectable ECC error.

<span id="page-31-9"></span><span id="page-31-7"></span>instanceId ID of the related memory driver instance. sourceAddress Physical address to read data from.

<span id="page-31-8"></span>E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

Mem\_LengthType length

**Tags:** atp.Status=draft

c*[\(SRS\\_MemHwAb\\_14038,](#page-11-9) [SRS\\_MemHwAb\\_14039\)](#page-11-3)*

current job processing.c*[\(SRS\\_MemHwAb\\_14053\)](#page-12-11)*

<span id="page-31-0"></span>**8.3.2 Asynchronous Functions**

<span id="page-31-4"></span>**[SWS\_Mem\_10012]**{DRAFT} d

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* Mem.h

MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* Mem\_Read (draft)

*Syntax* Std\_ReturnType Mem\_Read **(**

**)**

<span id="page-31-1"></span>**8.3.2.1 Mem\_Read**

development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

<span id="page-32-0"></span>**8.3.2.2 Mem\_Write**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-32-5"></span>**[SWS\_Mem\_10013]**{DRAFT} d

*Service Name* Mem\_Write (draft)

*Syntax* Std\_ReturnType Mem\_Write **(**

**)**

*[00323\)](#page-10-2)*

*[00323\)](#page-10-2)*

<span id="page-32-1"></span>**[SWS\_Mem\_00005]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Read](#page-31-6) shall raise the development error MEM\_E\_PARAM\_POINTER if the [destinationDataPtr](#page-31-8) argument is a NULL pointer.c

<span id="page-32-2"></span>**[SWS\_Mem\_00006]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Read](#page-31-6) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [sourceAddress](#page-31-9) is invalid.c

<span id="page-32-4"></span>**[SWS\_Mem\_00072]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Read](#page-31-6) shall raise the development error MEM\_E\_PARAM\_LENGTH if the read length defined by [length](#page-31-10) is invalid.c*[\(SRS\\_BSW\\_-](#page-10-2)*

<span id="page-32-3"></span>**[SWS\_Mem\_00007]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Read](#page-31-6) shall raise the development error MEM\_JOB\_PENDING if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_-](#page-10-2)*

> <span id="page-32-6"></span>Mem\_InstanceIdType instanceId, Mem\_AddressType targetAddress, const Mem\_DataType**\*** sourceDataPtr,

<span id="page-32-9"></span><span id="page-32-7"></span>instanceId ID of the related memory driver instance. targetAddress Physical write address (aligned to page size). sourceDataPtr Source data pointer (aligned to page size).

<span id="page-32-10"></span><span id="page-32-8"></span>length Write length in bytes (aligned to page size).

5

33 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Mem\_LengthType length

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

4

module.

implemented.

and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the write operation was successful, the job result is MEM\_JOB\_OK. If there was an issue writing

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Triggers a write job to store the passed data to the provided address area with given address

<span id="page-33-5"></span>**[SWS\_Mem\_00008]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_Write](#page-32-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Write](#page-32-6) shall raise the development error

<span id="page-33-0"></span>**[SWS\_Mem\_00009]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_Write](#page-32-6) shall check that the provided [instanceId](#page-32-7) is consistent with the configuration. If this check fails, [Mem\\_Write](#page-32-6) shall raise the

<span id="page-33-1"></span>**[SWS\_Mem\_00010]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Write](#page-32-6) shall raise the development error MEM\_E\_PARAM\_POINTER if the [sourceDataPtr](#page-32-8) argument is a NULL pointer.c

<span id="page-33-2"></span>**[SWS\_Mem\_00011]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Write](#page-32-6) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [targetAddress](#page-32-9) is invalid.c

<span id="page-33-3"></span>**[SWS\_Mem\_00012]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Write](#page-32-6) shall raise the development error MEM\_E\_PARAM\_LENGTH if the write length defined by [length](#page-32-10) is invalid.c*[\(SRS\\_-](#page-10-2)*

<span id="page-33-4"></span>**[SWS\_Mem\_00013]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Write](#page-32-6) shall raise the development error MEM\_JOB\_PENDING if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_-](#page-10-2)*

34 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

the data, the result is MEM\_FAILED.

**Tags:** atp.Status=draft

c*[\(SRS\\_MemHwAb\\_14038,](#page-11-9) [SRS\\_MemHwAb\\_14039\)](#page-11-3)*

*Parameters (out)* None

*Available via* Mem.h

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

*[BSW\\_00323\)](#page-10-2)*

*[00323\)](#page-10-2)*

MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

<span id="page-34-0"></span>**8.3.2.3 Mem\_Erase**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-34-4"></span>**[SWS\_Mem\_10014]**{DRAFT} d

*Service Name* Mem\_Erase (draft)

*Syntax* Std\_ReturnType Mem\_Erase **(**

**)**

<span id="page-34-5"></span>Mem\_InstanceIdType instanceId, Mem\_AddressType targetAddress,

<span id="page-34-7"></span><span id="page-34-6"></span>instanceId ID of the related memory driver instance. targetAddress Physical erase address (aligned to sector size).

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

a hardware issue, the result of the job is MEM\_JOB\_FAILED.

<span id="page-34-3"></span>**[SWS\_Mem\_00014]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_Erase](#page-34-5) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_Erase](#page-34-5) shall raise the development error

<span id="page-34-1"></span>**[SWS\_Mem\_00015]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_Erase](#page-34-5) shall check that the provided [instanceId](#page-34-6) is consistent with the configuration. If this check fails, [Mem\\_Erase](#page-34-5) shall raise the

<span id="page-34-2"></span>**[SWS\_Mem\_00016]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Erase](#page-34-5) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [targetAddress](#page-34-7) is invalid.c

35 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

module.

implemented. *Description* Triggers an erase job of the given sector/sector batch defined by targetAddress and length. The

> result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to

<span id="page-34-8"></span>length Erase length in bytes (aligned to sector size).

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

Mem\_LengthType length

**Tags:** atp.Status=draft

c*[\(SRS\\_MemHwAb\\_14038,](#page-11-9) [SRS\\_MemHwAb\\_14039\)](#page-11-3)*

<span id="page-35-1"></span>**[SWS\_Mem\_00017]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Erase](#page-34-5) shall raise the development error MEM\_E\_PARAM\_LENGTH if the read length defined by [length](#page-34-8) is invalid.c*[\(SRS\\_BSW\\_-](#page-10-2)*

<span id="page-35-2"></span>**[SWS\_Mem\_00018]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_Erase](#page-34-5) shall raise the development error MEM\_JOB\_PENDING if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_-](#page-10-2)*

*[00323\)](#page-10-2)*

*[00323\)](#page-10-2)*

<span id="page-35-0"></span>**8.3.2.4 Mem\_BlankCheck**

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mem.h

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-35-4"></span>**[SWS\_Mem\_10016]**{DRAFT} d

*Service Name* Mem\_BlankCheck (draft)

**)**

*Syntax* Std\_ReturnType Mem\_BlankCheck **(**

<span id="page-35-5"></span>Mem\_InstanceIdType instanceId, Mem\_AddressType targetAddress,

<span id="page-35-6"></span>instanceId ID of the related memory driver instance.

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

<span id="page-35-7"></span>targetAddress Physical blank check address.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Description* Triggers a job to check the erased state of the page which is referenced by targetAddress. The

<span id="page-35-3"></span>**[SWS\_Mem\_00021]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_BlankCheck](#page-35-5) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_BlankCheck](#page-35-5) shall raise the development

36 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

implemented.

result of this service can be retrieved using the Mem\_GetJobResult API. If the checked page is blank, the result of the job is MEM\_JOB\_OK. Otherwise, if the page is not blank, the result is

<span id="page-35-8"></span>length Blank check length.

Mem\_LengthType length

MEM\_INCONSISTENT. **Tags:** atp.Status=draft

c*[\(SRS\\_MemHwAb\\_14038,](#page-11-9) [SRS\\_MemHwAb\\_14039\)](#page-11-3)*

error MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

<span id="page-36-1"></span>**[SWS\_Mem\_00022]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_BlankCheck](#page-35-5) shall check that the provided [instanceId](#page-35-6) is consistent with the configuration. If this check fails, [Mem\\_BlankCheck](#page-35-5) shall raise the development error MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

<span id="page-36-2"></span>**[SWS\_Mem\_00023]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_BlankCheck](#page-35-5) shall raise the development error MEM\_E\_PARAM\_ADDRESS if the address defined by [targetAddress](#page-35-7) is invalid.c

<span id="page-36-3"></span>**[SWS\_Mem\_00024]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_BlankCheck](#page-35-5) shall raise the development error MEM\_E\_PARAM\_LENGTH if the read length defined by [length](#page-35-8) is invalid.c*[\(SRS\\_BSW\\_-](#page-10-2)*

<span id="page-36-4"></span>**[SWS\_Mem\_00025]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_BlankCheck](#page-35-5) shall raise the development error MEM\_JOB\_PENDING if a previous Mem job is still being processed.c*[\(SRS\\_BSW\\_-](#page-10-2)*

<span id="page-36-7"></span>instanceId ID of the related memory driver instance.

<span id="page-36-9"></span>lengthPtr Size pointer of the data passed by dataPtr.

request.

5

37 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-36-8"></span>dataPtr Request specific data pointer.

hwServiceId Hardware specific service request identifier for dispatching the

*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

<span id="page-36-0"></span>**8.3.2.5 Mem\_HwSpecificService**

*Service Name* Mem\_HwSpecificService (draft)

**)**

*Syntax* Std\_ReturnType Mem\_HwSpecificService **(**

<span id="page-36-6"></span>Mem\_InstanceIdType instanceId, Mem\_HwServiceIdType hwServiceId,

Mem\_DataType**\*** dataPtr, Mem\_LengthType**\*** lengthPtr

<span id="page-36-5"></span>**[SWS\_Mem\_10017]**{DRAFT} d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*[00323\)](#page-10-2)*

*[00323\)](#page-10-2)*

E\_NOT\_OK: The requested job has not been accepted by the

E\_MEM\_SERVICE\_NOT\_AVAIL: The service function is not

4 *Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

c*[\(SRS\\_MemHwAb\\_14038,](#page-11-9) [SRS\\_MemHwAb\\_14039,](#page-11-3) [SRS\\_MemHwAb\\_14056\)](#page-12-3)*

<span id="page-37-5"></span>**[SWS\_Mem\_00068]**{DRAFT} dIf development error detection is enabled by [MemDe](#page-43-0)[vErrorDetect](#page-43-0), the service [Mem\\_HwSpecificService](#page-36-6) shall check that the Mem driver has been initialized. If this check fails, [Mem\\_HwSpecificService](#page-36-6) shall raise

<span id="page-37-3"></span>**[SWS\_Mem\_00026]**{DRAFT} dIf development error detection is enabled by [MemDevErrorDetect](#page-43-0), the service [Mem\\_HwSpecificService](#page-36-6) shall check that the provided [instanceId](#page-36-7) is consistent with the configuration. If this check fails, [Mem\\_HwSpecificService](#page-36-6) shall raise the development error

<span id="page-37-4"></span>**[SWS\_Mem\_00027]**{DRAFT} dIf development error detection is enabled by [MemDev-](#page-43-0)[ErrorDetect](#page-43-0), the service [Mem\\_HwSpecificService](#page-36-6) shall raise the development error MEM\_E\_PARAM\_POINTER if the [dataPtr](#page-36-8) or [lengthPtr](#page-36-9) argument is a NULL

There are no callback functions to lower layer modules provided by the Mem driver

38 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

FAILED.

*Available via* Mem.h

pointer.c*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

<span id="page-37-0"></span>**8.4 Callback Notifications**

<span id="page-37-1"></span>**8.5 Scheduled Functions**

<span id="page-37-2"></span>**8.5.1 Mem\_MainFunction**

<span id="page-37-6"></span>**[SWS\_Mem\_10010]**{DRAFT} d

**Tags:** atp.Status=draft

the development error MEM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-10-8)*

MEM\_E\_PARAM\_INSTANCE\_ID.c*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

since this module is at the lowest (software) layer.

implemented. *Description* Triggers a hardware specific memory driver job. dataPtr can be used to pass and return data to/

from this service. This service is just a dispatcher to the hardware specific service

implementation referenced by hwServiceId. The result of this service can be retrieved using the Mem\_GetJobResult API. If the hardware specific operation was successful, the result of the job is MEM\_JOB\_OK. If the hardware specific operation failed, the result of the job is MEM\_JOB\_

*Service Name* Mem\_MainFunction (draft) *Syntax* void Mem\_MainFunction **(** void **)**

*Description* Service to handle the requested jobs and the internal management operations.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

This section defines all interfaces, which are required to fulfill the core functionality of

This section defines all interfaces, which are required to fulfill an optional functionality

39 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-38-5"></span>**Tags:** atp.Status=draft

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mem.h

c*[\(SRS\\_MemHwAb\\_14038\)](#page-11-9)*

<span id="page-38-0"></span>**8.6 Expected Interfaces**

<span id="page-38-1"></span>**8.6.1 Mandatory Interfaces**

the module.

<span id="page-38-4"></span>**[SWS\_Mem\_10022]** d

c*[\(SRS\\_BSW\\_00415\)](#page-10-5)*

<span id="page-38-3"></span>**[SWS\_Mem\_10021]** d

of the module.

There are no mandatory interfaces.

<span id="page-38-2"></span>**8.6.2 Optional Interfaces**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*API Function Header File Description*

The Mem driver does not have any configurable interfaces.

c*[\(SRS\\_BSW\\_00415\)](#page-10-5)*

<span id="page-39-0"></span>**8.6.3 Configurable Interfaces**

Det\_ReportError Det.h Service to report development errors.

40 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

<span id="page-40-0"></span>**9 Sequence Diagrams**

Upper Layer

loop Result Polling

<span id="page-40-1"></span>**9.1 Hardware Specific Error Handling**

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

AUTOSAR CP R21-11

«module» :Mem

Mem\_HwSpecificReq()

Mem\_HwSpecificReq()

<span id="page-40-2"></span>**Figure 9.1: Hardware Specific Error Handling**

41 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

Mem\_GetJobResult(): MEM\_JOB\_FAILED

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Erase()

Mem\_Erase()

Mem\_Read()

Mem\_Read()

Mem\_GetJobResult()

Mem\_GetJobResult(): MEM\_UNCORRECTED\_ERRORS

«module» :MemAcc

Mem\_PropagateError()

Mem\_PropagateError()

MemAcc\_GetJobStatus(): MEMACCM\_JOB\_IDLE

MemAcc\_GetJobStatus()

<span id="page-41-2"></span>MemAcc\_GetJobResult(): MEMACC\_MEM\_ECC\_UNCORRECTED

**Figure 9.2: ECC Handling Example Sequence**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-42-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-42-1) specifies the structure (containers) and the parameters of the module

42 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

intend to leave chapter [10.1](#page-42-0) in the specification to guarantee comprehension.

Chapter [10.3](#page-51-0) specifies published information of the module MEM.

MemAcc\_GetJobResult()

<span id="page-41-0"></span>**9.2 ECC Handling Example Sequence**

<span id="page-41-1"></span>**10 Configuration Specification**

«module» :Fee

MemAcc\_GetJobInfo()

MemAcc\_GetJobInfo()

MemAcc\_GetJobStatus(): MEMACC\_JOB\_PENDING

MemAcc\_Read()

MemAcc\_GetJobStatus()

MemAcc\_Read()

System ECC Handler

loop

Issue ECC Erro()

ECC Circuit

MEM.

AUTOSAR CP R21-11

«module» :Mem

MemDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

Its multiplicity describes the actual number of Mem drivers. There

Mem driver. These parameters are always

MemErasedValue: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-42-0"></span>**10.1 How to Read this Chapter**

Mem: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-42-1"></span>**10.2 Containers and Configuration Parameters**

+container

<span id="page-42-3"></span>module.

false

**Container Name Multiplicity Scope / Dependency**

**Module SWS Item** ECUC\_Mem\_00001

**Module Name** Mem

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

+container

+container

of the parameters describe chapter [7](#page-12-0) and chapter [8.](#page-23-1)

SWS\_BSWGeneral.

<span id="page-42-2"></span>**10.2.1 Mem**

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

MemGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MemPublishedInformation: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MemInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

**Figure 10.1: Mem**

**Module Description** Configuration of the Mem driver (internal or external memory driver)

[MemGeneral](#page-43-1) 1 Container for general configuration parameters of the

**Tags:**

43 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

pre-compile.

atp.Status=draft

VARIANT-PRE-COMPILE

will be one container for each Mem driver.

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Mem\_00002]

**Tags:**

**Tags:**

false

**Type** EcucBooleanParamDef

<span id="page-43-0"></span>atp.Status=draft

**Name** MemDevErrorDetect [ECUC\_Mem\_00004]

atp.Status=draft

**Container Name** MemGeneral

**Parent Container** [MemGeneral](#page-43-1)

**Scope / Dependency** scope: local

**Parent Container** [Mem](#page-42-3)

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

[MemInstance](#page-45-0) 1..65535 This container includes the Mem driver instance

**Tags:**

[MemPublishedInformation](#page-51-1) 1 Additional published parameters not covered by

atp.Status=draft

information.

<span id="page-43-1"></span>atp.Status=draft

**Tags:**

**Description** Container for general configuration parameters of the Mem driver. These parameters are always pre-compile.

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X All Variants

44 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** – **Post-build time** –

specific configuration parameters.

CommonPublishedInformation container.

Note that these parameters do not have any

configuration class setting, since they are published

Its multiplicity describes the number of Mem driver instances of this Mem driver. There will be one container for each Mem driver instance.

<span id="page-44-0"></span>**10.2.2 MemInstance**

MemInstanceId: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

MemNumberOfSectors: EcucIntegerParamDef min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

MemWritePageSize: EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 1

EcucIntegerParamDef

MemBurstSettings: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MemSpecifiedEraseCycles: EcucIntegerParamDef

**Figure 10.2: MemInstance**

45 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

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

MemSectorBatch: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

Mem: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

**SWS Item** [ECUC\_Mem\_00003]

<span id="page-45-0"></span>parameters.

atp.Status=draft

**Tags:**

false

**Name** MemInstanceId [ECUC\_Mem\_00007]

name.

**Tags:**

false

**Type** EcucIntegerParamDef

atp.Status=draft

**Description** This container includes the Mem driver instance specific configuration

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This value specifies the unique numeric identifier which is used to

**Pre-compile time** X All Variants

46 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** – **Post-build time** –

Its multiplicity describes the number of Mem driver instances of this Mem driver. There will be one container for each Mem driver instance.

reference a Mem driver instance in case multiple devices of the same type shall be addressed by one Mem driver. This value will be assigned to the symbolic name derived of the MemInstance container short

**Container Name** MemInstance

**Parent Container** [Mem](#page-42-3)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** 0

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [MemInstance](#page-45-0)

**Multiplicity**

**Multiplicity**

sector batch. Sector batch means that homogenous and coherent sectors can be configured as one MemSector

It is recommended to group as many identical sectors as

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MemSectorBatch](#page-46-0)

**Description** Size of this sector in bytes.

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**Tags:**

false

**Multiplicity**

**Multiplicity**

**Container Name Multiplicity Scope / Dependency**

together.

atp.Status=draft

**Name** MemEraseSectorSize [ECUC\_Mem\_00013]

atp.Status=draft

**Tags:**

false

**SWS Item** [ECUC\_Mem\_00009] **Container Name** MemSectorBatch **Parent Container** [MemInstance](#page-45-0)

[MemSectorBatch](#page-46-0) 1..\* Configuration description of a programmable sector or

element.

**Tags:**

**Description** Configuration description of a programmable sector or sector batch.

configured as one MemSector element.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

A sector is the smallest erasable unit.

**Pre-compile time** X All Variants

47 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** – **Post-build time** –

Sector batch means that homogenous and coherent sectors can be

It is recommended to group as many identical sectors as possible

possible together.

<span id="page-46-0"></span>atp.Status=draft

**Name** MemNumberOfSectors [ECUC\_Mem\_00010]

and MemPageSize.

atp.Status=draft

**Name** MemReadPageSize [ECUC\_Mem\_00011]

**Description** Size of a read page of this sector in bytes.

atp.Status=draft

**Tags:**

false

**Tags:**

false

**Type** EcucIntegerParamDef

grouped in a sector batch.

**Description** Number of contiguous sectors with identical values for MemSectorSize

**Pre-compile time** X All Variants

A read page is the smallest readable unit.

**Pre-compile time** X All Variants

48 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

If this parameter is configured to be greater than 1, the sectors are

**Parent Container** [MemSectorBatch](#page-46-0)

**Multiplicity** 1

**Default Value** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [MemSectorBatch](#page-46-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**Name** MemSpecifiedEraseCycles [ECUC\_Mem\_00022]

**Tags:**

false

**Name** MemStartAddress [ECUC\_Mem\_00014]

**Tags:**

false

**Type** EcucIntegerParamDef

**Description** Physical start address of the sector (batch).

atp.Status=draft

18446744073709551615

**Link time** – **Post-build time** –

atp.Status=draft

in the device data sheet).

**Description** Number of erase cycles specified for the memory device (usually given

**Pre-compile time** X All Variants

calculated by the MemSectorSize parameter.

**Pre-compile time** X All Variants

49 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

In case of a sector batch, the physical start address is the address of the first sector. The physical start address of the other sectors can be

**Link time** – **Post-build time** –

**Parent Container** [MemSectorBatch](#page-46-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 ..

**Scope / Dependency** scope: local

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MemSectorBatch](#page-46-0)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** MemWritePageSize [ECUC\_Mem\_00012]

**Description** Size of a write page of this sector in bytes.

atp.Status=draft

**Tags:**

false

**Container Name Multiplicity Scope / Dependency**

A write page is the smallest writeable unit.

**Pre-compile time** X All Variants

[MemBurstSettings](#page-49-0) 0..1 Container for burst setting configuration parameters of the Mem driver.

**Tags:**

<span id="page-49-0"></span>atp.Status=draft

**Description** Container for burst setting configuration parameters of the Mem driver.

**Pre-compile time** X All Variants

50 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** – **Post-build time** –

A sector burst can be used for improved performance.

A sector burst can be used for improved performance.

**Link time** – **Post-build time** –

**Parent Container** [MemSectorBatch](#page-46-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mem\_00015] **Container Name** MemBurstSettings **Parent Container** [MemSectorBatch](#page-46-0)

**Tags:**

false

atp.Status=draft

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** MemEraseBurstSize [ECUC\_Mem\_00016]

size.

**Tags:**

false

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MemBurstSettings](#page-49-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Scope / Dependency** scope: local

atp.Status=draft

**Name** MemReadBurstSize [ECUC\_Mem\_00018]

atp.Status=draft

**Tags:**

false

**Description** Size of sector erase burst in bytes. A sector burst can be used for

**Pre-compile time** X All Variants

module requests within one Mem read request.

**Pre-compile time** X All Variants

51 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This value specifies the maximum number of bytes the MemAcc

improved performance and is typically (a subset of) a sector batch.

To make use of the sector erase burst feature, the physical start address of the sector batch must be aligned to the sector erase burst

**Parent Container** [MemBurstSettings](#page-49-0)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** MemWriteBurstSize [ECUC\_Mem\_00017]

**Tags:**

false

atp.Status=draft

**Description** Size of page write/program burst in bytes. A sector burst can be used

**Pre-compile time** X All Variants

be aligned to the write burst size.

**Link time** – **Post-build time** –

**Description** Additional published parameters not covered by

atp.Status=draft

**Name** MemErasedValue [ECUC\_Mem\_00021]

**Description** The contents of an erased memory cell.

atp.Status=draft

**Tags:**

**Tags:**

**Parent Container** [MemPublishedInformation](#page-51-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-51-1"></span>CommonPublishedInformation container.

52 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

since they are published information.

Note that these parameters do not have any configuration class setting,

for improved performance and is typically (a subset of) a sector batch.

To make use of the write burst feature, the physical start address must

**Parent Container** [MemBurstSettings](#page-49-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Scope / Dependency** scope: local

<span id="page-51-0"></span>**10.3 Published Information**

**Parent Container** [Mem](#page-42-3)

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**SWS Item** [ECUC\_Mem\_00020] **Container Name** MemPublishedInformation

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

false

**Pre-compile time** X All Variants

53 of 53 Document ID 1018: AUTOSAR\_SWS\_MemoryDriver

**Link time** – **Post-build time** –

**Value**

**Class**