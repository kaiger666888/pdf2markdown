**Document Title** Specification of EEPROM Driver

**Document Change History**

• Proper implementation of TPS\_STDT\_00042

moved from

[EepGeneral](#page-48-0)

• Editorial Changes

Final to published

Final

1 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

• Removed [SWS\_Eep\_00047] • EepJobCallCycle renamed to [EepMainFunctionPeriod](#page-49-0) and

[EepInitConfiguration](#page-51-0) to

• MCAL Multicore Disctribution

concept is changed from draft to

• Changed Document Status from

• MCAL Multicore Distribution

error to Runtime error • Changed description of [\[ECUC\\_Eep\\_00189\]](#page-49-1)

• Changed [EEP\\_E\\_TIMEOUT](#page-19-0) and [EEP\\_E\\_BUSY](#page-19-1) from Development

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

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

**Document Identification No** 21

• Obsolete chapter "7.11 Support for Debugging" and sub chapter "10.2.1

• Byte-wise read/write/erase access

• Alignment of DataBuffers passed to

additional attributes for extended

• Removed redundant SWS IDs with respect to NULL\_PTR check for

• Corrected formatting of requirements

• Removed the 'Timing' row from the [Eep\\_MainFunction](#page-40-1) API table

• Added Extended Production Errors

• Min max values of FloatParamDef parameters added for EEP178 &

• Replaced Module short name by

• Version check section (section [7.10\)](#page-29-0)

[EEP\\_E\\_PARAM\\_POINTER](#page-19-2),

• Removed chapter(s) on change

• DET renaming and adaptation • Chapter 7 adaptation for error

• Added pass/fail criteria and

Variants" are removed

adaptation

functions

classification

production errors

[SWS\_Eep\_00102], [\[SWS\\_Eep\\_00068\]](#page-26-0) and [\[SWS\\_Eep\\_00137\]](#page-40-0)

[Eep\\_Init\(\)](#page-31-0)

• Editorial changes

documentation

EEP185

modified

2 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

• MemMap.h changed to Eep\_MemMap.h

module abbreviation

• Added DET errors

[EEP\\_E\\_TIMEOUT](#page-19-0)

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

• Made hidden text visible in [SWS\_Eep\_00003], [\[SWS\\_Eep\\_00030\]](#page-40-2), [\[SWS\\_Eep\\_00128\]](#page-24-0) • Clarified optional callback

configuration example

[Eep\\_Cancel\(\)](#page-37-0)

• Changed job result to

[Eep\\_Init\(\)](#page-31-0)

Administration • Legal disclaimer revised

check.

extended

3 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

• Reworked external SPI EEPROM

• Support VARIANT-POST-BUILD instead of VARIANT-LINK-TIME • Clarified synchronous behavior of

• Added support for debugging • Added DEM error codes for HW failure, removed SPI error

differing data compare job • Replaced Gpt\_Init() with

() a mandatory interface • Legal disclaimer revised

• Minor rewording of requirement

• Introduction of new requirements

[SWS\_Eep\_00162]) for NULL\_PTR

• Updates to [\[SWS\\_Eep\\_00028\]](#page-37-1) and Figure 4 to correct spelling of MEMIF\_JOB\_CANCELLED • Document meta information

• Small layout adaptations made

([SWS\_Eep\_00005]).

([SWS\_Eep\_00161] and

MEMIF\_BLOCK\_INCONSISTENT for

• Made Dem\_ReportErrorStatus

notifications

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Administration

Administration

• Constant name correction • Limitation of erase cycles

• Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

pointer check

specified

Template.

Administration • Initial Release

4 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

• Link-time configuration versus config

• Job result for compare jobs is not

• Document structure adapted to common Release 2.0 SWS

• adaptation to the new memory abstraction architecture

• deletion of two specifications elements that could lead to a misinterpretation of the described "write-cycle-reduction" functionality

• cancel function now asynchronous

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-18-0) 19

[7.1 General behavior](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Error Classification](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Development Errors](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Runtime Errors](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.3 Transient Faults](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.4 Production Errors](#page-19-6) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.5 Extended Production Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [7.2.5.1 EEP\\_E\\_ERASE\\_FAILED](#page-20-1) . . . . . . . . . . . . . . . 21 [7.2.5.2 EEP\\_E\\_WRITE\\_FAILED](#page-20-2) . . . . . . . . . . . . . . . . 21 [7.2.5.3 EEP\\_E\\_READ\\_FAILED](#page-21-0) . . . . . . . . . . . . . . . . 22 [7.2.5.4 EEP\\_E\\_COMPARE\\_FAILED](#page-22-0) . . . . . . . . . . . . . 23

[7.3 Error detection](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1 API parameter checking](#page-22-2) . . . . . . . . . . . . . . . . . . . . . 23 [7.3.2 EEPROM state checking](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [7.3.3 EEPROM job encounters Hardware Failure](#page-23-1) . . . . . . . . . . 24 [7.3.4 Timeout Supervision](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4 Error notification](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5 Processing of jobs - general requirements](#page-24-3) . . . . . . . . . . . . . . . . 25 [7.6 Processing of read jobs](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.7 Processing of write jobs](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8 Processing of erase jobs](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.9 Processing of compare jobs](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.10 Version check](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[8 API specification](#page-30-0) 31

6 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

[8.1 Imported types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to safety related environments](#page-11-3) . . . . . . . . . . . . . . . . 12

**Contents**

[8.2 Type definitions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.1 Eep\\_ConfigType](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.2 Eep\\_AddressType](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.3 Eep\\_LengthType](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3 Function definitions](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.1 Eep\\_Init](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.2 Eep\\_SetMode](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.3 Eep\\_Read](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.4 Eep\\_Write](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.5 Eep\\_Erase](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.6 Eep\\_Compare](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.7 Eep\\_Cancel](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.8 Eep\\_GetStatus](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.9 Eep\\_GetJobResult](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.10 Eep\\_GetVersionInfo](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.4 Callback notifications](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.5 Scheduled functions](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5.1 Eep\\_MainFunction](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6 Expected interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.1 Mandatory interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.2 Optional interfaces](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.3 Configurable interfaces](#page-42-3) . . . . . . . . . . . . . . . . . . . . . 43 [8.6.3.1 End Job Notification](#page-43-0) . . . . . . . . . . . . . . . . . . 44 [8.6.3.2 Error Job Notification](#page-43-1) . . . . . . . . . . . . . . . . . . 44

[9 Sequence diagrams](#page-45-0) 46

[10 Configuration specification](#page-48-1) 49

7 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

[10.1 How to read this chapter](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2 Containers and configuration parameters](#page-48-3) . . . . . . . . . . . . . . . . . 49 [10.2.1 Eep](#page-48-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.2 EepGeneral](#page-48-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.3 EepInitConfiguration](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.4 EepDemEventParameterRefs](#page-55-0) . . . . . . . . . . . . . . . . . 56 [10.2.5 EepExternalDriver](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.6 SPI specific extension](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . 58 [10.3 Published parameters](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.3.1 Basic subset](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.3.2 SPI specific extension](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . 59 [10.3.3 EepPublishedInformation](#page-58-3) . . . . . . . . . . . . . . . . . . . . 59 [10.4 Configuration example – external SPI EEPROM device](#page-61-0) . . . . . . . . . 62 [10.4.1 External SPI EEPROM device usage scenario](#page-62-0) . . . . . . . . 63 [10.4.2 Configuration of SPI parameters](#page-63-0) . . . . . . . . . . . . . . . . 64 [10.4.3 Generation of SPI configuration data](#page-64-0) . . . . . . . . . . . . . . 65

[9.1 Initialization](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.2 Read/write/erase/compare](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.3 Cancelation of a running job](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48

[10.4.4 SPI API usage](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[A Not applicable requirements](#page-66-0) 67

8 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-8-0"></span>**1 Introduction and functional overview**

block in the memory (e.g. RAM).

The behaviour of those services is asynchronous.

It is located in the ECU Abstraction Layer.

drivers. Hence the API is semantically identical.

This specification describes the functionality and API for an EEPROM driver. This

The EEPROM driver provides services for reading, writing, erasing to/from an EEP-ROM. It also provides a service for comparing a data block in the EEPROM with a data

A driver for an internal EEPROM accesses the microcontroller hardware directly and is located in the Microcontroller Abstraction Layer. A driver for an external EEPROM uses handlers (SPI in most cases) or drivers to access the external EEPROM device.

The functional requirements and the functional scope are the same for both types of

9 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

specification is applicable to drivers for both internal and external EEPROMs.

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

**Abbreviation: Description:**

Normal mode Burst mode

in the AUTOSAR glossary [\[1\]](#page-10-3) must appear in a local glossary.

Data blocks are passed with

Example 1: Motorola STAR12

Read/Write/Erase: 1 byte

• Length to the EEPROM driver.

Read: 1 byte Write: 2 bytes Erase: 4 bytes

• Address offset in EEPROM • Pointer to memory location

Example 2: external SPI EEPROM device

ASICs, external watchdogs etc.

reading/writing of data is required. EEPROM cell Smallest physical unit of an EEPROM device that holds the data. Usually 1 byte.

EEPROM Electrically Erasable and Programmable Read Only Memory

NVRAM Non Volatile Random Access Memory NvM Module name of NVRAM Manager [\[2\]](#page-10-4) EcuM Module name of ECU State Manager [\[3\]](#page-10-5) DEM Module name of Diagnostic Event Manager [\[4\]](#page-10-6) DET Module name of Default Error Tracer [\[5\]](#page-10-7)

**Table 2.1: Acronyms used in the scope of this Document**

**Table 2.2: Abbreviations used in the scope of this Document**

10 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Acronyms and abbreviations which have a local scope and therefore are not contained

Data block A data block may contain 1..n bytes and is used within the API of the EEPROM driver.

Data unit The smallest data entity in EEPROM. The entities may differ for read/write/erase operation.

Some external SPI EEPROM devices provide the possibility of different access modes:

• Normal mode: The data exchange with the EEPROM device via SPI is performed byte wise. This allows for cooperative SPI usage together with other SPI devices like I/O

• Burst mode: The data exchange with the EEPROM device via SPI is performed block wise. The block size depends on the EEPROM properties, an example is 64 bytes. Because large blocks are transferred, the SPI is blocked by the EEPROM access in burst mode. This mode is used during ECU start-up and shut-down phases where fast

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-10-4"></span>[2] Specification of NVRAM Manager

AUTOSAR\_SWS\_NVRAMManager

<span id="page-10-6"></span>[4] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-10-8"></span>[6] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-5"></span>[3] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

<span id="page-10-7"></span>[5] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

AUTOSAR\_SWS\_BSWGeneral

<span id="page-10-9"></span>[7] Layered Software Architecture

<span id="page-10-10"></span>[8] Specification of MCU Driver

AUTOSAR\_SWS\_MCUDriver

<span id="page-10-11"></span>[9] Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-10-13"></span>[11] Requirements on EEPROM Driver AUTOSAR\_SRS\_EEPROMDriver

AUTOSAR\_SRS\_BSWGeneral

General], which is also valid for EEPROM Driver.

quired specification for EEPROM Driver.

<span id="page-10-15"></span>[13] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-12"></span>[10] Specification of Memory Abstraction Interface

AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-10-14"></span>[12] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[6,](#page-10-8) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-10-3"></span>[1] Glossary

<span id="page-11-0"></span>**4 Constraints and assumptions**

The setting of the EEPROM write protection is not provided.

<span id="page-11-3"></span>**4.3 Applicability to safety related environments**

provides following mechanisms for safety related data:

function of the EEPROM driver can be used.

• Checking integrity before using data

The EEPROM driver does not provide mechanisms for providing data integrity (e.g.

This module can be used within safety relevant systems if the upper layer software

• Verification of data after it has been written to EEPROM. For this, the compare

12 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions.

checksums, redundant storage, etc.).

• Checksum protection

• Redundant storage

<span id="page-11-2"></span>**4.2 Applicability to car domains**

<span id="page-12-0"></span>**5 Dependencies to other modules**

2. EEPROM drivers for external EEPROM devices.

These are part of the ECU Abstraction Layer (see [\[7\]](#page-10-9)).

onboard communication handler (e.g. SPI Handler/Driver [\[9\]](#page-10-11)).

the interrupt service routines shall be placed in Eep\_Irq.c.c*()*

types depend on Memory Interface (MemIf) module [\[10\]](#page-10-12).

These are part of the Microcontroller Abstraction Layer (see [\[7\]](#page-10-9)).

**[SWS\_Eep\_00082]** dThe source code of external EEPROM drivers shall be indepen-

The internal EEPROM may depend on the system clock, prescaler(s) and PLL. Thus, changes of the system clock (e.g. PLL on – PLL off) may also affect the clock settings of the EEPROM hardware. Module EEPROM Driver do not take care of setting the registers which configure the clock, prescaler(s) and PLL in its init function. This has

A driver for an external EEPROM depends on the API and capabilities of the used

EEPROM driver is part of Memory Abstraction Architecture and for this reason some

**[SWS\_Eep\_00228]** dIf the module implementation uses custom interrupt processing,

13 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

There are two classes of EEPROM drivers:

dent of the microcontroller platform.c*()*

to be done by the MCU module [\[8\]](#page-10-10).

<span id="page-12-1"></span>**5.1 File structure**

1. EEPROM drivers for onchip EEPROM.

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00004\]](#page-32-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

<span id="page-13-0"></span>**6 Requirements Tracing**

Uptracing to requirements in [\[11\]](#page-10-13), [\[12\]](#page-10-14), [\[13\]](#page-10-15).

<span id="page-13-6"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-13-12"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-13-8"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-13-14"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

standard.

<span id="page-13-16"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-13-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-4"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-13-5"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-13-3"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-13-2"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-13-15"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-13-10"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-13-11"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-13-13"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

independent

the Basis-SW

used in the system

<span id="page-13-7"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

**Requirement Description Satisfied by**

horizontal interfaces

compiler dependent.

C 2012 Standard.

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

documented according to a common

SW Modules shall be documented for a defined configuration for all supported platforms.

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

inside the Basic Software Modules shall be compatible with the strategy

Modules shall only export information

<span id="page-13-9"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

5

14 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Modules shall only import the necessary information

needed by other modules

shall be compiler and platform

able to initialize variables and hardware in a separate initialization

4

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00018\]](#page-23-2)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00255\]](#page-20-4)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00016\]](#page-22-3) [\[SWS\\_Eep\\_00017\]](#page-22-4)

[\[SWS\\_Eep\\_00249\]](#page-21-2) [\[SWS\\_Eep\\_00250\]](#page-21-3) [\[SWS\\_Eep\\_00252\]](#page-21-4) [\[SWS\\_Eep\\_00253\]](#page-22-5) [\[SWS\\_Eep\\_00254\]](#page-22-6) [\[SWS\\_Eep\\_00255\]](#page-20-4)

[\[SWS\\_Eep\\_00244\]](#page-20-3) [\[SWS\\_Eep\\_00248\]](#page-21-1) [\[SWS\\_Eep\\_00249\]](#page-21-2) [\[SWS\\_Eep\\_00250\]](#page-21-3) [\[SWS\\_Eep\\_00252\]](#page-21-4) [\[SWS\\_Eep\\_00253\]](#page-22-5) [\[SWS\\_Eep\\_00254\]](#page-22-6) [\[SWS\\_Eep\\_00255\]](#page-20-4)

[\[SWS\\_Eep\\_00201\]](#page-23-4) [\[SWS\\_Eep\\_00202\]](#page-23-5) [\[SWS\\_Eep\\_00203\]](#page-23-6) [\[SWS\\_Eep\\_00244\]](#page-20-3) [\[SWS\\_Eep\\_00248\]](#page-21-1) [\[SWS\\_Eep\\_00249\]](#page-21-2) [\[SWS\\_Eep\\_00250\]](#page-21-3) [\[SWS\\_Eep\\_00252\]](#page-21-4) [\[SWS\\_Eep\\_00253\]](#page-22-5) [\[SWS\\_Eep\\_00254\]](#page-22-6)

**Requirement Description Satisfied by**

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

<span id="page-14-11"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

Modules shall check passed API

routines and functions that are running in interrupt context shall be

Modules shall avoid the duplication of

instead of functions where source code is used and runtime is critical

strictly separate error and status

provide an XML file that contains the

<span id="page-14-0"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Eep\\_00000\]](#page-19-7) [\[SWS\\_Eep\\_00200\]](#page-23-3)

<span id="page-14-4"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Eep\\_00138\]](#page-30-5)

<span id="page-14-1"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Eep\\_00244\]](#page-20-3) [\[SWS\\_Eep\\_00248\]](#page-21-1)

parameters for validity

<span id="page-14-12"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-14-13"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-14-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-6"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-14-10"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-14-14"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

<span id="page-14-2"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-14-16"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-14-5"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-14-15"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

<span id="page-14-8"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

unit

<span id="page-14-9"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-14-7"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be preferably in physical time

instances of BSW drivers shall be in

5

15 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

information

meta data

kept short

4

[\[SWS\\_Eep\\_00138\]](#page-30-5)

[\[SWS\\_Eep\\_00033\]](#page-23-7)

[\[SWS\\_Eep\\_00138\]](#page-30-5)

[\[SWS\\_Eep\\_00255\]](#page-20-4)

[\[SWS\\_Eep\\_00094\]](#page-57-2)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00095\]](#page-58-4)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00248\]](#page-21-1) [\[SWS\\_Eep\\_00249\]](#page-21-2) [\[SWS\\_Eep\\_00250\]](#page-21-3) [\[SWS\\_Eep\\_00252\]](#page-21-4) [\[SWS\\_Eep\\_00253\]](#page-22-5) [\[SWS\\_Eep\\_00254\]](#page-22-6)

[\[SWS\\_Eep\\_00094\]](#page-57-2) [\[SWS\\_Eep\\_00095\]](#page-58-4)

[\[SWS\\_Eep\\_00006\]](#page-32-2) [\[SWS\\_Eep\\_00033\]](#page-23-7)

**Requirement Description Satisfied by**

a module specific types

standard return type shall be defined

<span id="page-15-0"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Eep\\_00000\]](#page-19-7) [\[SWS\\_Eep\\_00244\]](#page-20-3)

Modules shall not return specific development error codes via the API

<span id="page-15-3"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-15-10"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-15-4"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-15-18"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-15-5"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique

linking

<span id="page-15-8"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a

<span id="page-15-9"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-15-19"></span>**[SRS\_BSW\_00401]** Documentation of multiple instances

available

<span id="page-15-7"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-15-1"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-15-17"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-15-11"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-15-16"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-15-15"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-15-12"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

<span id="page-15-13"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-15-14"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

a wait state

<span id="page-15-6"></span>**[SRS\_BSW\_00398]** The link-time configuration is

within the module

achieved on object code basis in the stage after compiling and before

multiple sets of parameters after code has been loaded and started

of configuration parameters shall be

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

instances of BSW modules shall be

SW-C shall report error events only after the Dem is fully operational.

information is done within the Dem

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to enter

consistency of data which is shared

5

16 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

between BSW modules

initialized shall be configurable

separate segment and shall be loaded after the code

<span id="page-15-2"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

4

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00256\]](#page-18-3)

[\[SWS\\_Eep\\_00256\]](#page-18-3)

[\[SWS\\_Eep\\_00216\]](#page-37-6)

[\[SWS\\_Eep\\_00029\]](#page-38-2)

[\[SWS\\_Eep\\_00088\]](#page-18-5)

[\[SWS\\_Eep\\_00073\]](#page-25-4)

[\[SWS\\_Eep\\_00256\]](#page-18-3)

[\[SWS\\_Eep\\_00009\]](#page-33-1) [\[SWS\\_Eep\\_00013\]](#page-33-2)

[\[SWS\\_Eep\\_00014\]](#page-34-1) [\[SWS\\_Eep\\_00015\]](#page-34-2) [\[SWS\\_Eep\\_00063\]](#page-27-0) [\[SWS\\_Eep\\_00090\]](#page-27-1)

[\[SWS\\_Eep\\_00019\]](#page-35-1) [\[SWS\\_Eep\\_00020\]](#page-35-2) [\[SWS\\_Eep\\_00070\]](#page-28-2) [\[SWS\\_Eep\\_00072\]](#page-28-3)

[\[SWS\\_Eep\\_00021\]](#page-37-3) [\[SWS\\_Eep\\_00027\]](#page-37-4) [\[SWS\\_Eep\\_00028\]](#page-37-1) [\[SWS\\_Eep\\_00215\]](#page-37-5)

[\[SWS\\_Eep\\_00060\]](#page-27-2) [\[SWS\\_Eep\\_00064\]](#page-27-3)

[\[SWS\\_Eep\\_00063\]](#page-27-0) [\[SWS\\_Eep\\_00070\]](#page-28-2) [\[SWS\\_Eep\\_00072\]](#page-28-3) [\[SWS\\_Eep\\_00090\]](#page-27-1)

[\[SWS\\_Eep\\_00033\]](#page-23-7) [\[SWS\\_Eep\\_00036\]](#page-18-4)

[\[SWS\\_Eep\\_00030\]](#page-40-2) [\[SWS\\_Eep\\_00032\]](#page-40-5)

[\[SWS\\_Eep\\_00051\]](#page-25-1) [\[SWS\\_Eep\\_00054\]](#page-25-2) [\[SWS\\_Eep\\_00057\]](#page-26-2) [\[SWS\\_Eep\\_00069\]](#page-28-4)

[\[SWS\\_Eep\\_00054\]](#page-25-2) [\[SWS\\_Eep\\_00055\]](#page-25-3)

[\[SWS\\_Eep\\_00025\]](#page-36-1) [\[SWS\\_Eep\\_00026\]](#page-36-2)

[\[SWS\\_Eep\\_00052\]](#page-24-4) [\[SWS\\_Eep\\_00053\]](#page-24-5) [\[SWS\\_Eep\\_00055\]](#page-25-3) [\[SWS\\_Eep\\_00073\]](#page-25-4)

**Requirement Description Satisfied by**

description template

documented in the BSW module

processing function(s) has to be executed in a specific order or

<span id="page-16-16"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

asynchronous read function

asynchronous write function

asynchronous erase function

synchronous cancel function

the job processing status

synchronous function which returns

data if at least one data value of the affected erasable block is different from the data value to be written

EEPROM memory segmentation

function that has to be called for job

EEPROM driver shall process only as much data as the EEPROM hardware

for an external and internal EEPROM

processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured

asynchronous compare function

SPI EEPROM device shall access the SPI depending on the current

5

17 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

only one job at the same time

<span id="page-16-14"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-16-15"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-16-17"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-16-18"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-16-2"></span>**[SRS\_Eep\_00087]** The EEPROM driver shall provide an

<span id="page-16-3"></span>**[SRS\_Eep\_00088]** The EEPROM driver shall provide an

<span id="page-16-10"></span>**[SRS\_Eep\_00089]** The EEPROM driver shall provide an

<span id="page-16-11"></span>**[SRS\_Eep\_00090]** The EEPROM driver shall provide a

<span id="page-16-12"></span>**[SRS\_Eep\_00091]** The EEPROM driver shall provide a

<span id="page-16-8"></span>**[SRS\_Eep\_00092]** The EEPROM driver shall only write

<span id="page-16-9"></span>**[SRS\_Eep\_00094]** The EEPROM driver shall handle the

<span id="page-16-1"></span>**[SRS\_Eep\_00095]** The EEPROM driver shall handle

<span id="page-16-13"></span>**[SRS\_Eep\_12047]** The EEPROM driver shall provide a

<span id="page-16-7"></span>**[SRS\_Eep\_12050]** The job processing function of the

processing

can handle

maximum block size

EEPROM mode

<span id="page-16-0"></span>**[SRS\_Eep\_12051]** The same requirements shall apply

driver

<span id="page-16-6"></span>**[SRS\_Eep\_12072]** In fast mode, one cycle of the job

<span id="page-16-4"></span>**[SRS\_Eep\_12091]** The EEPROM driver shall provide an

<span id="page-16-5"></span>**[SRS\_Eep\_12124]** The EEPROM driver for an external

[\[SWS\\_Eep\\_00042\]](#page-32-3) [\[SWS\\_Eep\\_00130\]](#page-25-5)

[\[SWS\\_Eep\\_00051\]](#page-25-1) [\[SWS\\_Eep\\_00052\]](#page-24-4)

[\[SWS\\_Eep\\_00024\]](#page-39-2) [\[SWS\\_Eep\\_00029\]](#page-38-2) [\[SWS\\_Eep\\_00045\]](#page-43-2) [\[SWS\\_Eep\\_00046\]](#page-43-3)

[\[SWS\\_Eep\\_00132\]](#page-25-6)

[\[SWS\\_Eep\\_00053\]](#page-24-5)

[\[SWS\\_Eep\\_00049\]](#page-42-4)

[\[SWS\\_Eep\\_00004\]](#page-32-1)

[\[SWS\\_Eep\\_00033\]](#page-23-7)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_NA\\_00241\]](#page-66-1)

[\[SWS\\_Eep\\_00016\]](#page-22-3) [\[SWS\\_Eep\\_00017\]](#page-22-4) [\[SWS\\_Eep\\_00018\]](#page-23-2) [\[SWS\\_Eep\\_00033\]](#page-23-7)

[\[SWS\\_Eep\\_00037\]](#page-18-6)

4

**Requirement Description Satisfied by**

synchronous selection function

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

if the change of the operation mode leads to degradation of running

wake-up conditions depending on the

initialized in a defined sequence

capabilities shall use application

that is most efficient in terms of memory and runtime resources

resetting the interrupt flags and calling the according notification

interface for de-initialization

MCAL drivers and/or the MCU driver

specific behavior after a development

**Table 6.1: RequirementsTracing**

18 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

from a wake-up interrupt shall report

processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured

<span id="page-17-4"></span>**[SRS\_Eep\_12156]** The EEPROM driver shall provide a

<span id="page-17-3"></span>**[SRS\_Eep\_12157]** In normal mode, one cycle of the job

<span id="page-17-6"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-17-7"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-17-5"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-17-12"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-17-2"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

<span id="page-17-14"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

<span id="page-17-10"></span>**[SRS\_SPAL\_12068]** The modules of the MCAL shall be

<span id="page-17-11"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-17-0"></span>**[SRS\_SPAL\_12075]** All drivers with random streaming

buffers

<span id="page-17-16"></span>**[SRS\_SPAL\_12078]** The drivers shall be coded in a way

<span id="page-17-17"></span>**[SRS\_SPAL\_12092]** The driver's API shall be accessed by

<span id="page-17-13"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

function

<span id="page-17-9"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-17-8"></span>**[SRS\_SPAL\_12267]** Wakeup sources shall be initialized by

error detection

<span id="page-17-18"></span>**[SRS\_SPAL\_12265]** Configuration data shall be kept constant

<span id="page-17-1"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

<span id="page-17-15"></span>**[SRS\_SPAL\_12077]** All drivers shall provide a non

default block size

drivers and handlers

interface for initialization

selected operation mode

the wake-up reason

blocking implementation

its handler or manager

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-5"></span>**[SWS\_Eep\_00088]** dThe Eep SWS shall be valid both for internal and external EEP-

The Eep SWS defines asynchronous services for EEPROM operations (read/write/

<span id="page-18-4"></span>**[SWS\_Eep\_00036]** dThe Eep module shall not buffer jobs. The Eep module shall accept only one job at a time. During job processing, the Eep module shall accept no

Note: when running in production mode it is assumed that the Eep user will never issue jobs concurrently; therefore error handling for this requirement is restricted to

<span id="page-18-6"></span>**[SWS\_Eep\_00037]** dThe Eep module shall not buffer data to be read or written. The Eep module shall use application data buffers that are referenced by a pointer passed

<span id="page-18-3"></span>**[SWS\_Eep\_00256]** dEep driver shall handle data buffer alignment internally. Instead of imposing any requirements on a RAM buffers' alignments (as they are uint8\*) it shall handle passed pointers as being just byte-aligned.c*[\(SRS\\_Eep\\_00087,](#page-16-2) [SRS\\_-](#page-16-3)*

This section describes how the Eep module has to manage the several error classes

The general requirements document of AUTOSAR [\[12\]](#page-10-14) specifies that all basic software

• Development errors: These errors should be detected and fixed during develop-

• Runtime errors: These errors are software exceptions that may occur in the pro-

• Production errors: These errors are hardware errors and software exceptions that cannot be avoided and are expected to occur in the production (i.e. series) code.

19 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

modules must distinguish (according to the product life cycle) 3 error types:

ment phase. In most cases, these errors are software errors.

duction (i.e. series) code, due to software real time

<span id="page-18-1"></span>**7.1 General behavior**

other job.c*[\(SRS\\_Eep\\_00095\)](#page-16-1)*

erase/compare).c*[\(SRS\\_Eep\\_12051\)](#page-16-0)*

development, see [\[SWS\\_Eep\\_00033\]](#page-23-7).

via the API.c*[\(SRS\\_SPAL\\_12075\)](#page-17-0)*

*[Eep\\_00088,](#page-16-3) [SRS\\_Eep\\_12091\)](#page-16-4)*

<span id="page-18-2"></span>**7.2 Error Classification**

that may occur during the life cycle of this basic software.

ROMs.

<span id="page-19-3"></span>**7.2.1 Development Errors**

<span id="page-19-2"></span>c*[\(SRS\\_BSW\\_00337,](#page-14-0) [SRS\\_BSW\\_00385\)](#page-15-0)*

<span id="page-19-11"></span><span id="page-19-10"></span><span id="page-19-9"></span><span id="page-19-8"></span>*Type of error Related error code Error value* Invalid configuration set selection EEP\_E\_INIT\_FAILED 0x10 Invalid configuration set selection EEP\_E\_PARAM\_ADDRESS 0x11 Invalid configuration set selection EEP\_E\_PARAM\_DATA 0x12 Invalid configuration set selection EEP\_E\_PARAM\_LENGTH 0x13 API service called without module initialization EEP\_E\_UNINIT 0x20 API service called with a NULL pointer EEP\_E\_PARAM\_POINTER 0x23

<span id="page-19-1"></span><span id="page-19-0"></span>*Type of error Related error code Error value* API service called while driver still busy EEP\_E\_BUSY 0x21 Timeout exceeded EEP\_E\_TIMEOUT 0x22

20 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-19-7"></span>**[SWS\_Eep\_00000]** d

<span id="page-19-4"></span>**7.2.2 Runtime Errors**

<span id="page-19-5"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-19-6"></span>**7.2.4 Production Errors**

There are no production errors.

**[SWS\_Eep\_00251]** d

c*()*

<span id="page-20-0"></span>**7.2.5 Extended Production Errors**

*Error Name:* EEP\_E\_ERASE\_FAILED *Short Description:* EEPROM erase failed (HW)

N/A

*[SRS\\_BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

*Monitor Frequency:* Implementation specific

*Error Name:* EEP\_E\_WRITE\_FAILED *Short Description:* EEPROM write failed (HW)

N/A

*Long Description:* The Eeprom module reports this error when EEPROM erase job

<span id="page-20-4"></span>**[SWS\_Eep\_00255]** dThe production error code [EEP\\_E\\_ERASE\\_FAILED](#page-20-5) shall be reported with FAILED when the Eeprom erase function failed.c*[\(SRS\\_BSW\\_00337,](#page-14-0)*

<span id="page-20-3"></span>**[SWS\_Eep\_00244]** dThe production error code [EEP\\_E\\_ERASE\\_FAILED](#page-20-5) shall be reported with PASSED when the Eeprom erase function was executed successfully.c

*Long Description:* The Eeprom module reports this error when EEPROM write job

5

21 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Fail EEPROM write job failed (see [\[SWS\\_Eep\\_00249\]](#page-21-2)).

<span id="page-20-6"></span>[\[SWS\\_Eep\\_00248\]](#page-21-1)).

Pass EEPROM write job finished successfully (see

fails due to a hardware error.

*[\(SRS\\_BSW\\_00337,](#page-14-0) [SRS\\_BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

Fail EEPROM erase job failed (see [\[SWS\\_Eep\\_00255\]](#page-20-4)).

<span id="page-20-5"></span>[\[SWS\\_Eep\\_00244\]](#page-20-3)).

Pass EEPROM erase job finished successfully (see

fails due to a hardware error.

<span id="page-20-1"></span>**7.2.5.1 EEP\_E\_ERASE\_FAILED**

**[SWS\_Eep\_00242]** d

*Detection Criteria:*

*Time Required:* N/A

<span id="page-20-2"></span>**7.2.5.2 EEP\_E\_WRITE\_FAILED**

**[SWS\_Eep\_00243]** d

*Detection Criteria:*

*Secondary Parameters:*

*Secondary Parameters:*

c*()*

4

<span id="page-21-2"></span>**[SWS\_Eep\_00249]** dThe production error code [EEP\\_E\\_WRITE\\_FAILED](#page-20-6) shall be reported with FAILED when the Eeprom write function failedc*[\(SRS\\_BSW\\_00337,](#page-14-0) [SRS\\_-](#page-15-0)*

<span id="page-21-1"></span>**[SWS\_Eep\_00248]** dThe production error code [EEP\\_E\\_WRITE\\_FAILED](#page-20-6) shall be reported with PASSED when the Eeprom write function was executed successfully.c

*Long Description:* The Eeprom module reports this error when EEPROM read job

<span id="page-21-3"></span>**[SWS\_Eep\_00250]** dThe production error code [EEP\\_E\\_READ\\_FAILED](#page-21-5) shall be reported with FAILED when the Eeprom read function failed.c*[\(SRS\\_BSW\\_00337,](#page-14-0) [SRS\\_-](#page-15-0)*

<span id="page-21-4"></span>**[SWS\_Eep\_00252]** dThe production error code [EEP\\_E\\_READ\\_FAILED](#page-21-5) shall be reported with PASSED when the Eeprom read function was executed successfully.c

22 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

*[\(SRS\\_BSW\\_00337,](#page-14-0) [SRS\\_BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

Fail EEPROM read job failed (see [\[SWS\\_Eep\\_00250\]](#page-21-3)).

<span id="page-21-5"></span>[\[SWS\\_Eep\\_00252\]](#page-21-4)).

Pass EEPROM read job finished successfully (see

fails due to a hardware error.

*[\(SRS\\_BSW\\_00337,](#page-14-0) [SRS\\_BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

*Time Required:* N/A

<span id="page-21-0"></span>**7.2.5.3 EEP\_E\_READ\_FAILED**

**[SWS\_Eep\_00244]** d

*Detection Criteria:*

*Time Required:* N/A

*Secondary Parameters:*

c*()*

c*()*

*Monitor Frequency:* Implementation specific

*[BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

*Error Name:* EEP\_E\_READ\_FAILED *Short Description:* EEPROM read failed (HW)

N/A

*Monitor Frequency:* Implementation specific

*[BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

<span id="page-22-0"></span>**7.2.5.4 EEP\_E\_COMPARE\_FAILED**

*Error Name:* EEP\_E\_COMPARE\_FAILED *Short Description:* EEPROM compare failed (HW)

N/A

*[SRS\\_BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

For details refer to the chapter 7.3 "Error Detection" in [\[6\]](#page-10-8).

*Monitor Frequency:* Implementation specific

*Long Description:* The Eeprom module reports this error when EEPROM compare job fails due to a hardware error.

<span id="page-22-5"></span>**[SWS\_Eep\_00253]** dThe production error code [EEP\\_E\\_COMPARE\\_FAILED](#page-22-7) shall be reported with FAILED when the Eeprom compare function failed.c*[\(SRS\\_BSW\\_00337,](#page-14-0)*

<span id="page-22-6"></span>**[SWS\_Eep\_00254]** dThe production error code [EEP\\_E\\_COMPARE\\_FAILED](#page-22-7) shall be reported with PASSED when the Eeprom compare function was executed successfully.c

<span id="page-22-3"></span>**[SWS\_Eep\_00016]** dIf development error detection for the module Eep is enabled: the functions [Eep\\_Read\(\)](#page-33-3), [Eep\\_Write\(\)](#page-34-3), [Eep\\_Compare\(\)](#page-36-3) and [Eep\\_Erase\(\)](#page-35-3) shall check that DataBufferPtr is not NULL. If DataBufferPtr is NULL, they shall raise development error [EEP\\_E\\_PARAM\\_DATA](#page-19-8), otherwise (if no development error detection is enabled) it shall return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_SPAL\\_12448\)](#page-17-1)*

<span id="page-22-4"></span>**[SWS\_Eep\_00017]** dIf development error detection for the module Eep is enabled: the functions [Eep\\_Read\(\)](#page-33-3), [Eep\\_Write\(\)](#page-34-3), [Eep\\_Compare\(\)](#page-36-3) and [Eep\\_Erase\(\)](#page-35-3) shall check that EepromAddress is valid. If EepromAddress is not within the valid EEP-ROM address range they shall raise development error [EEP\\_E\\_PARAM\\_ADDRESS](#page-19-9), otherwise (if no development error detection is enabled) it shall return with E\_NOT\_OK.c

23 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

*[\(SRS\\_BSW\\_00337,](#page-14-0) [SRS\\_BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331\)](#page-14-2)*

Fail EEPROM compare job failed (see [\[SWS\\_Eep\\_00253\]](#page-22-5)).

<span id="page-22-7"></span>[\[SWS\\_Eep\\_00254\]](#page-22-6)).

Pass EEPROM compare job finished successfully (see

**[SWS\_Eep\_00245]** d

*Detection Criteria:*

*Time Required:* N/A

<span id="page-22-1"></span>**7.3 Error detection**

<span id="page-22-2"></span>**7.3.1 API parameter checking**

*[\(SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_SPAL\\_12448\)](#page-17-1)*

*Secondary Parameters:*

c*()*

<span id="page-23-2"></span>**[SWS\_Eep\_00018]** dIf development error detection for the module Eep is enabled: the functions [Eep\\_Read\(\)](#page-33-3), [Eep\\_Write\(\)](#page-34-3), [Eep\\_Compare\(\)](#page-36-3) and [Eep\\_Erase\(\)](#page-35-3) shall check that the parameter Length is within the specified minimum and maximum val-

If the parameter Length is not within the specified minimum and maximum values, they shall raise development error [EEP\\_E\\_PARAM\\_LENGTH](#page-19-10), otherwise (if no development error detection is enabled) it shall return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_-](#page-17-1)*

<span id="page-23-7"></span>**[SWS\_Eep\_00033]** dThe functions [Eep\\_SetMode\(\)](#page-32-4), [Eep\\_Read\(\)](#page-33-3), [Eep\\_Write\(\)](#page-34-3) [,](#page-34-3) [Eep\\_Compare\(\)](#page-36-3) and [Eep\\_Erase\(\)](#page-35-3) shall check the EEPROM state for being MEMIF\_IDLE. If the EEPROM state is not MEMIF\_IDLE , the called function shall

• raise the development error [EEP\\_E\\_UNINIT](#page-19-11) if the module has not been initialized

• reject the service with E\_NOT\_OK (except [Eep\\_SetMode\(\)](#page-32-4) because this service

c*[\(SRS\\_BSW\\_00406,](#page-15-1) [SRS\\_BSW\\_00369,](#page-15-2) [SRS\\_SPAL\\_12064,](#page-17-2) [SRS\\_SPAL\\_12448,](#page-17-1)*

<span id="page-23-3"></span>**[SWS\_Eep\_00200]** dThe production error code [EEP\\_E\\_ERASE\\_FAILED](#page-20-5) shall be re-

<span id="page-23-4"></span>**[SWS\_Eep\_00201]** dThe production error code [EEP\\_E\\_WRITE\\_FAILED](#page-20-6) shall be re-

<span id="page-23-5"></span>**[SWS\_Eep\_00202]** dThe production error code [EEP\\_E\\_READ\\_FAILED](#page-21-5) shall be re-

<span id="page-23-6"></span>**[SWS\_Eep\_00203]** dThe production error code [EEP\\_E\\_COMPARE\\_FAILED](#page-22-7) shall be

24 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

ported when the EEPROM erase function failed.c*[\(SRS\\_BSW\\_00337\)](#page-14-0)*

ported when the EEPROM write function failed.c*[\(SRS\\_BSW\\_00337\)](#page-14-0)*

ported when the EEPROM read function failed.c*[\(SRS\\_BSW\\_00337\)](#page-14-0)*

reported when the EEPROM compare function failed.c*[\(SRS\\_BSW\\_00337\)](#page-14-0)*

yet and if development error detection for the module Eep is enabled

• raise the runtime error [EEP\\_E\\_BUSY](#page-19-1) according to the EEPROM state

ues:

• Min.: 1

*[SPAL\\_12448\)](#page-17-1)*

• Max.: [EepSize](#page-54-0) - EepromAddress

<span id="page-23-0"></span>**7.3.2 EEPROM state checking**

has no return value).

<span id="page-23-1"></span>**7.3.3 EEPROM job encounters Hardware Failure**

*[SRS\\_Eep\\_00095\)](#page-16-1)*

<span id="page-24-1"></span>**7.3.4 Timeout Supervision**

<span id="page-24-2"></span>**7.4 Error notification**

[\[ECUC\\_Eep\\_00163\]](#page-50-1)).c*()*

processing function.c*()*

Hint:

*()*

**[SWS\_Eep\_00234]** dThe runtime error code [EEP\\_E\\_TIMEOUT](#page-19-0) shall be reported when

<span id="page-24-0"></span>**[SWS\_Eep\_00128]** dThe Eep module shall allow to be configured for interrupt or polling controlled job processing (if this is supported by the EEP-ROM hardware) through the configuration parameter [EepUseInterrupts](#page-50-0) (see

**[SWS\_Eep\_00129]** dIf interrupt controlled job processing is supported and enabled, the external interrupt service routine located in Eep\_Irq.c shall call an additional job

The function [Eep\\_MainFunction](#page-40-1) is still required for processing of jobs without hardware interrupt support (e.g. for read and compare jobs) and for timeout supervision.

**[SWS\_Eep\_00246]** dIf the underlying EEPROM technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function [Eep\\_Main-](#page-40-1)[Function](#page-40-1) shall internally compensate for this missing alignment, that is the function [Eep\\_MainFunction](#page-40-1) shall provide byte-wise read access to the flash memory, regard-

**Additional general requirements only applicable for SPI EEPROM drivers:**

**[SWS\_Eep\_00056]** dFor an Eep module driving an external EEPROM through SPI: If the SPI access fails, the Eep module shall behave as specified in [\[SWS\\_Eep\\_00068\]](#page-26-0).c

<span id="page-24-4"></span>**[SWS\_Eep\_00052]** dFor an Eep module driving an external EEPROM through SPI: In normal EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels that are configured for normal access to the SPI EEPROM.c

<span id="page-24-5"></span>**[SWS\_Eep\_00053]** dFor an Eep module driving an external EEPROM through SPI: [T](#page-54-1)he Eep's configuration shall be such that the value of the configuration parameter

25 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

the timeout supervision of a read, write, erase or compare job failed.c*()*

For details refer to the chapter 7.2 "Error classification" in [\[6\]](#page-10-8).

<span id="page-24-3"></span>**7.5 Processing of jobs - general requirements**

less of any alignment restrictions imposed by the Hardware.c*()*

*[\(SRS\\_Eep\\_12157,](#page-17-3) [SRS\\_Eep\\_12124\)](#page-16-5)*

[EepNormalReadBlockSize](#page-54-1) fits to the number of bytes that are readable in normal

<span id="page-25-3"></span>**[SWS\_Eep\_00055]** dFor an Eep module driving an external EEPROM through SPI: In fast EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels that are configured for burst access to the SPI EEPROM.c*[\(SRS\\_Eep\\_-](#page-16-6)*

<span id="page-25-4"></span>**[SWS\_Eep\_00073]** dFor an Eep module driving an external EEPROM through SPI: The Eep's configuration shall be such that the value of the configuration parameter [EepFastReadBlockSize](#page-52-0) fits to the number of bytes that are readable in burst SPI

<span id="page-25-5"></span>**[SWS\_Eep\_00130]** dThe Eep module shall provide two different read modes:

<span id="page-25-6"></span>**[SWS\_Eep\_00132]** dFor an Eep module driving an external EEPROM: in case the external EEPROM does not support the burst mode, the Eep module shall accept a selection of fast read mode, but shall behave the same as in normal mode (don't care

<span id="page-25-1"></span>**[SWS\_Eep\_00051]** dIn normal EEPROM mode, the Eep module shall read within one job processing cycle a number of bytes specified by the parameter [EepNormalRead-](#page-54-1)

<span id="page-25-2"></span>**[SWS\_Eep\_00054]** dIn fast EEPROM mode, the Eep module shall read within one job processing cycle a number of bytes specified by the parameter [EepFastReadBlock-](#page-52-0)

26 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

SPI mode.c*[\(SRS\\_Eep\\_12157,](#page-17-3) [SRS\\_Eep\\_12124\)](#page-16-5)*

mode.c*[\(SRS\\_Eep\\_12072,](#page-16-6) [SRS\\_Eep\\_12124\)](#page-16-5)*

<span id="page-25-0"></span>**7.6 Processing of read jobs**

of mode parameter).c*[\(SRS\\_Eep\\_12156\)](#page-17-4)*

• [EepNormalReadBlockSize](#page-54-1) = 4

• Resulting read pattern: 4-4-4-4-4-1

[Size](#page-52-0).c*[\(SRS\\_Eep\\_12072,](#page-16-6) [SRS\\_Eep\\_12050\)](#page-16-7)*

• [EepFastReadBlockSize](#page-52-0) = 32

• Number of bytes to read: 110

• Number of bytes to read: 21

[BlockSize](#page-54-1).c*[\(SRS\\_Eep\\_12157,](#page-17-3) [SRS\\_Eep\\_12050\)](#page-16-7)*

• Required number of job processing cycles: 6

*[12072,](#page-16-6) [SRS\\_Eep\\_12124\)](#page-16-5)*

• normal mode

• fast mode

c*[\(SRS\\_Eep\\_12156\)](#page-17-4)*

Example:

Example:

• Required number of job processing cycles: 4

**[SWS\_Eep\_00058]** dWhen a read job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_- OK. If configured, the Eep module shall call the notification defined in the configuration

<span id="page-26-0"></span>**[SWS\_Eep\_00068]** dWhen an error is detected during read job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-53-1).c*()*

<span id="page-26-2"></span>**[SWS\_Eep\_00057]** dThe Eep module shall only write (and erase) as many bytes to the EEPROM as supported by the EEPROM hardware within one job processing cycle.

For internal EEPROMs, usually 1 data word can be written per time. Some external EEPROMs provide a RAM buffer (e.g. page buffer) that allows writing many bytes in

**[SWS\_Eep\_00134]** dFor the case of an Eep module driving an external EEPROM: if the external EEPROMs does not provide burst mode, the Eep module shall accept a selection of fast mode, but shall behave the same as in normal mode (don't care of

**[SWS\_Eep\_00097]** dIn normal EEPROM mode, the Eep module shall write (and erase) within one job processing cycle a number of bytes specified by the parameter [EepNor-](#page-54-2)

27 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

**[SWS\_Eep\_00133]** dThe Eep module shall provide two different write modes:

• Resulting read pattern: 32-32-32-14

parameter [EepJobEndNotification](#page-53-0).c*()*

<span id="page-26-1"></span>**7.7 Processing of write jobs**

one step.c*[\(SRS\\_Eep\\_12050\)](#page-16-7)*

• normal mode

• fast mode

mode parameter).c*()*

Example:

[malWriteBlockSize](#page-54-2).c*()*

• [EepNormalWriteBlockSize](#page-54-2) = 1

• Required number of job processing cycles: 4

• Number of bytes to write: 4

• Resulting write pattern: 1-1-1-1

c*()*

**[SWS\_Eep\_00098]** dIn fast EEPROM mode, the Eep module shall write (and erase) within one job processing cycle a number of bytes specified by the parameter [Eep-](#page-52-1)

<span id="page-27-2"></span>**[SWS\_Eep\_00060]** dIf the value to be written to an EEPROM cell is already contained in the EEPROM cell, the Eep module should[1](#page-27-4) skip the programming of that cell if it is configured to do so through the configuration parameter [EepWriteCycleReduc-](#page-50-2)

**[SWS\_Eep\_00059]** dThe Eep module shall erase an EEPROM cell before writing to it

<span id="page-27-0"></span>**[SWS\_Eep\_00063]** dThe Eep module shall preserve data of affected EEPROM cells by performing read – modify – write operations, if the number of bytes to be written are smaller than the erasable and/or writeable data units.c*[\(SRS\\_Eep\\_00088,](#page-16-3) [SRS\\_Eep\\_-](#page-16-9)*

<span id="page-27-1"></span>**[SWS\_Eep\_00090]** dThe Eep module shall preserve data of affected EEPROM cells by performing read – modify – write operations, if the given parameters (EepromAddress and Length) do not align with the erasable/writeable data units.c*[\(SRS\\_Eep\\_00088,](#page-16-3)*

<span id="page-27-3"></span>**[SWS\_Eep\_00064]** dThe Eep module shall keep the number of read – modify – write

**[SWS\_Eep\_00219]** dWhen a write job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_- OK. If configured, the Eep module shall call the notification defined in the configuration

**[SWS\_Eep\_00222]** dWhen an error is detected during write job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-53-1).c*()*

Note: The verification of data written to EEPROM is not done within the write job processing function. If this is required for a data block, the compare function has to be called after the write job has been finished. This optimizes write speed, because data verification (read back and comparing data after writing) is only done where required.

<span id="page-27-4"></span><sup>1</sup>This feature is not mandatory but it depends on the EEPROM hardware manufacturer specification.

28 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

operations during writing a data block as small as possible.c*[\(SRS\\_Eep\\_00092\)](#page-16-8)*

[FastWriteBlockSize](#page-52-1).c*()*

[tion](#page-50-2).c*[\(SRS\\_Eep\\_00092\)](#page-16-8)*

• [EepFastWriteBlockSize](#page-52-1) = 16

• Resulting write pattern: 16-16-16-7

parameter [EepJobEndNotification](#page-53-0).c*()*

• Required number of job processing cycles: 4

if this is not done automatically by the EEPROM hardware.c*()*

• Number of bytes to write: 55

Example:

*[00094\)](#page-16-9)*

*[SRS\\_Eep\\_00094\)](#page-16-9)*

<span id="page-28-0"></span>**7.8 Processing of erase jobs**

*[00089,](#page-16-10) [SRS\\_Eep\\_00094\)](#page-16-9)*

[\[SWS\\_Eep\\_00054\]](#page-25-2).

parameter [EepJobEndNotification](#page-53-0).c*()*

<span id="page-28-1"></span>**7.9 Processing of compare jobs**

uration parameter [EepJobEndNotification](#page-53-0).c*()*

Requirements only applicable for SPI EEPROM drivers:

*[12050\)](#page-16-7)*

<span id="page-28-4"></span>**[SWS\_Eep\_00069]** dThe Eep module shall erase only as many bytes to the EEPROM as supported by the EEPROM hardware within one job processing cycle.c*[\(SRS\\_Eep\\_-](#page-16-7)*

<span id="page-28-2"></span>**[SWS\_Eep\_00070]** dThe Eep module shall use block erase commands if supported by the EEPROM hardware and if the given parameters (EepromAddress and Length)

<span id="page-28-3"></span>**[SWS\_Eep\_00072]** dThe Eep module shall preserve the contents of affected EEP-ROM cells by using read – modify – write operations, if the given erase parameters (EepromAddress and Length) do not align with the erasable data units.c*[\(SRS\\_Eep\\_-](#page-16-10)*

**[SWS\_Eep\_00220]** dWhen an erase job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_- OK. If configured, the Eep module shall call the notification defined in the configuration

**[SWS\_Eep\_00223]** dWhen an error is detected during erase job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-53-1).c*()*

For processing of compare jobs, the following EEPROM mode related requirements are applicable: [\[SWS\\_Eep\\_00130\]](#page-25-5), [\[SWS\\_Eep\\_00132\]](#page-25-6), [\[SWS\\_Eep\\_00051\]](#page-25-1),

**[SWS\_Eep\_00221]** dWhen a compare job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_- JOB\_OK. If configured, the Eep module shall call the notification defined in the config-

**[SWS\_Eep\_00224]** dWhen an error is detected during compare job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-53-1).c*()*

**[SWS\_Eep\_00075]** dWhen it is detected during compare job processing that the compared data areas are not equal, the EEPROM driver shall abort the job, set the EEP-ROM state to MEMIF\_IDLE and the job result to MEMIF\_BLOCK\_INCONSISTENT. If configured, the callback function [Eep\\_JobErrorNotification](#page-44-0) shall be called.c*()*

29 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

are aligned to erasable blocks.c*[\(SRS\\_Eep\\_00089,](#page-16-10) [SRS\\_Eep\\_00094\)](#page-16-9)*

For processing of compare jobs, the following read job requirements are applicable: [\[SWS\\_Eep\\_00052\]](#page-24-4), [\[SWS\\_Eep\\_00053\]](#page-24-5), [\[SWS\\_Eep\\_00055\]](#page-25-3), [\[SWS\\_Eep\\_00073\]](#page-25-4).

30 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

For details refer to the chapter 5.1.8 "Version Check" in [\[6\]](#page-10-8).

<span id="page-29-0"></span>**7.10 Version check**

<span id="page-30-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventStatusType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

MemIf.h MemIf\_JobResultType (obsolete) MemIf.h MemIf\_ModeType (obsolete)

*Comment* The contents of the initialization data structure are EEPROM specific.

*Description* This is the type of the external data structure containing the initialization data for the EEPROM

<span id="page-30-6"></span>5

31 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-30-7"></span>Implementation Specific *Type* –

driver.

c*[\(SRS\\_BSW\\_00335,](#page-14-4) [SRS\\_BSW\\_00357,](#page-15-3) [SRS\\_BSW\\_00377\)](#page-15-4)*

<span id="page-30-1"></span>**8.1 Imported types**

<span id="page-30-2"></span>**8.2 Type definitions**

<span id="page-30-3"></span>**8.2.1 Eep\_ConfigType**

*Available via* Eep.h

<span id="page-30-4"></span>**8.2.2 Eep\_AddressType**

*Name* Eep\_AddressType

**[SWS\_Eep\_00226]** d

*Kind* Type *Derived from* uint

*Name* Eep\_ConfigType *Kind* Structure

**[SWS\_Eep\_00225]** d

*Elements*

c*()*

<span id="page-30-5"></span>**[SWS\_Eep\_00138]** d

MemIf

and EEPROM device.

Type because of arithmetic operations. Size depends on target platform and EEPROM

device.

4 *Range* 8 / 16 / 32 bits – Size depends on target platform

*Description* Used as address offset from the configured EEPROM base address to access a certain EEPROM

**[SWS\_Eep\_00113]** dThe type [Eep\\_AddressType](#page-30-6) shall have 0 as lower limit for each

**[SWS\_Eep\_00217]** dThe EEPROM module shall add a device specific base address

*Range* Same as Eep\_AddressType – Is the same type as Eep\_Address

memory area.

to the address type [Eep\\_AddressType](#page-30-6) if necessary.c*()*

*Description* Specifies the number of bytes to read/write/erase/compare.

<span id="page-31-0"></span>[const Eep\\_ConfigType\\*](#page-30-7) ConfigPtr

5

32 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

*Parameters (in)* ConfigPtr Pointer to configuration set.

*Available via* Eep.h

EEPROM device.c*()*

<span id="page-31-1"></span>**8.2.3 Eep\_LengthType**

<span id="page-31-5"></span>*Name* Eep\_LengthType

**[SWS\_Eep\_00227]** d

*Kind* Type *Derived from* uint

*Available via* Eep.h

<span id="page-31-3"></span>**8.3.1 Eep\_Init**

**[SWS\_Eep\_00143]** d

*Service Name* Eep\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Eep\_Init (

<span id="page-31-4"></span>)

<span id="page-31-2"></span>**8.3 Function definitions**

c*()*

c*()*

4

<span id="page-32-1"></span>**[SWS\_Eep\_00004]** dThe function [Eep\\_Init](#page-31-0) shall initialize all EEPROM relevant registers with the values of the structure referenced by the parameter [ConfigPtr](#page-31-4).c

<span id="page-32-2"></span>**[SWS\_Eep\_00006]** dAfter having finished the module initialization, the function [Eep\\_-](#page-31-0) [Init](#page-31-0) shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to

**[SWS\_Eep\_00044]** dThe function [Eep\\_Init](#page-31-0) shall set the EEPROM mode to the con-

**[SWS\_Eep\_00115]** dThe Eep's user shall not call the function [Eep\\_Init](#page-31-0) during a

*Parameters (in)* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access.

<span id="page-32-3"></span>**[SWS\_Eep\_00042]** dThe function [Eep\\_SetMode](#page-32-4) shall set the EEPROM operation

The function [Eep\\_SetMode](#page-32-4) checks the EEPROM state according to requirement

**[SWS\_Eep\_00116]** dThe Eep's user shall not call the function [Eep\\_SetMode](#page-32-4) during a

33 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

MEMIF\_MODE\_FAST: Fast read access / SPI burst access.

*Parameters (out)* None *Return value* None

*Available via* Eep.h

figured default mode.c*()*

running operation.c*()*

<span id="page-32-0"></span>**8.3.2 Eep\_SetMode**

<span id="page-32-6"></span>**[SWS\_Eep\_00144]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

running operation.c*()*

c*()*

*Service Name* Eep\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Sets the mode.

mode to the given [Mode](#page-32-5) parameter.

[\[SWS\\_Eep\\_00033\]](#page-23-7).c*[\(SRS\\_Eep\\_12156\)](#page-17-4)*

*Syntax* void Eep\_SetMode (

<span id="page-32-5"></span>)

<span id="page-32-4"></span>MemIf\_ModeType Mode

c*()*

*Description* Service for EEPROM initialization.

*[\(SRS\\_BSW\\_00101,](#page-13-1) [SRS\\_SPAL\\_12057\)](#page-17-5)*

MEMIF\_JOB\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-15-1)*

<span id="page-33-0"></span>**8.3.3 Eep\_Read**

**[SWS\_Eep\_00145]** d

*Service Name* Eep\_Read

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Available via* Eep.h

\*[DataBufferPtr](#page-33-6).

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Description* Reads from EEPROM.

JOB\_PENDING and return.c*[\(SRS\\_Eep\\_00087\)](#page-16-2)*

[\[SWS\\_Eep\\_00033\]](#page-23-7).c*[\(SRS\\_Eep\\_00087\)](#page-16-2)*

has been been initialized.c*()*

[\[SWS\\_Eep\\_00016\]](#page-22-3), [\[SWS\\_Eep\\_00017\]](#page-22-4), [\[SWS\\_Eep\\_00018\]](#page-23-2).

running Eep module job (read/write/erase/compare).c*()*

*Syntax* Std\_ReturnType Eep\_Read (

)

<span id="page-33-3"></span>[Eep\\_AddressType](#page-30-6) EepromAddress,

<span id="page-33-5"></span>EepromAddress Address offset in EEPROM (will be added to the EEPROM base address). Min.: 0 Max.: EEP\_SIZE - 1

E\_NOT\_OK: read command has not been accepted

<span id="page-33-6"></span><span id="page-33-4"></span>Length Number of bytes to read Min.: 1 Max.: EEP\_SIZE - Eeprom

Address

<span id="page-33-1"></span>**[SWS\_Eep\_00009]** dThe function [Eep\\_Read](#page-33-3) shall copy the given parameters, initiate a read job, set the EEPROM status to MEMIF\_BUSY, set the job result to MEMIF\_-

<span id="page-33-2"></span>**[SWS\_Eep\_00013]** dThe Eep module shall execute the read job asynchronously within the Eep module's job processing function. During job processing the Eep module shall read a data block of size [Length](#page-33-4) from [EepromAddress](#page-33-5) + EEPROM base address to

The function [Eep\\_Read](#page-33-3) checks the API parameters according to requirements

The function [Eep\\_Read](#page-33-3) checks the EEPROM state according to requirement

**[SWS\_Eep\_00117]** dThe Eep's user shall only call [Eep\\_Read](#page-33-3) after the Eep module

**[SWS\_Eep\_00118]** dThe Eep's user shall not call the function [Eep\\_Read](#page-33-3) during a

34 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

uint8\* DataBufferPtr, [Eep\\_LengthType](#page-31-5) Length

*Parameters (out)* DataBufferPtr Pointer to destination data buffer in RAM *Return value* Std\_ReturnType E\_OK: read command has been accepted

<span id="page-34-0"></span>**8.3.4 Eep\_Write**

**[SWS\_Eep\_00146]** d

*Service Name* Eep\_Write

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eep.h

ROM base address.

*Description* Writes to EEPROM.

JOB\_PENDING and return.c*[\(SRS\\_Eep\\_00088\)](#page-16-3)*

[\[SWS\\_Eep\\_00033\]](#page-23-7).c*[\(SRS\\_Eep\\_00088\)](#page-16-3)*

after the Eep module has been initialized.c*()*

[\[SWS\\_Eep\\_00016\]](#page-22-3), [\[SWS\\_Eep\\_00017\]](#page-22-4), [\[SWS\\_Eep\\_00018\]](#page-23-2).

during a running Eep module job (read/write/erase/compare).c*()*

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eep\_Write (

)

<span id="page-34-3"></span>[Eep\\_AddressType](#page-30-6) EepromAddress, const uint8\* DataBufferPtr, [Eep\\_LengthType](#page-31-5) Length

<span id="page-34-5"></span>DataBufferPtr Pointer to source data

*Return value* Std\_ReturnType E\_OK: write command has been accepted

Address

<span id="page-34-1"></span>**[SWS\_Eep\_00014]** dThe function [Eep\\_Write](#page-34-3) shall copy the given parameters, initiate a write job, set the EEPROM status to MEMIF\_BUSY, set the job result to MEMIF\_-

<span id="page-34-2"></span>**[SWS\_Eep\_00015]** dThe Eep module shall execute the write job asynchronously within the Eep module's job processing function. During job processing the Eep module shall write a data block of size [Length](#page-34-4) from \*[DataBufferPtr](#page-34-5) to [EepromAddress](#page-34-6) + EEP-

The function [Eep\\_Write](#page-34-3) checks the API parameters according to requirements

The function [Eep\\_Write](#page-34-3) checks the EEPROM state according to requirement

**[SWS\_Eep\_00119]** dThe Eep module's user shall only call the function [Eep\\_Write](#page-34-3)

**[SWS\_Eep\_00120]** dThe Eep module's user shall not call the function [Eep\\_Write](#page-34-3)

35 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-34-6"></span>EepromAddress Address offset in EEPROM (will be added to the EEPROM base address). Min.: 0 Max.: EEP\_SIZE - 1

<span id="page-34-4"></span>Length Number of bytes to write Min.: 1 Max.: EEP\_SIZE - Eeprom

This target address will be added to the EEPROM base address.

E\_NOT\_OK: write command has not been accepted

<span id="page-35-0"></span>**8.3.5 Eep\_Erase**

**[SWS\_Eep\_00147]** d

*Service Name* Eep\_Erase

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eep.h

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eep\_Erase (

*Description* Service for erasing EEPROM sections.

JOB\_PENDING and return.c*[\(SRS\\_Eep\\_00089\)](#page-16-10)*

[\[SWS\\_Eep\\_00033\]](#page-23-7).c*[\(SRS\\_Eep\\_00089\)](#page-16-10)*

after the Eep module has been initialized.c*()*

[\[SWS\\_Eep\\_00016\]](#page-22-3), [\[SWS\\_Eep\\_00017\]](#page-22-4), [\[SWS\\_Eep\\_00018\]](#page-23-2).

during a running Eep job (read/write/erase/compare).c*()*

)

<span id="page-35-3"></span>[Eep\\_AddressType](#page-30-6) EepromAddress,

*Return value* Std\_ReturnType E\_OK: erase command has been accepted

EepromAddress Start address in EEPROM Min.: 0 Max.: EEP\_SIZE - 1

Address

<span id="page-35-1"></span>**[SWS\_Eep\_00019]** dThe function [Eep\\_Erase](#page-35-3) shall copy the given parameters, initiate an erase job, set the EEPROM status to MEMIF\_BUSY, set the job result to MEMIF\_-

<span id="page-35-2"></span>**[SWS\_Eep\_00020]** dThe Eep module shall execute the erase job asynchronously within the Eep module's job processing function. The Eep module shall erase an EEP-ROM block starting from [EepromAddress](#page-35-4) + EEPROM base address of size [Length](#page-35-5).

The function [Eep\\_Erase](#page-35-3) checks the API parameters according to requirements

The function [Eep\\_Erase](#page-35-3) checks the EEPROM state according to requirement

**[SWS\_Eep\_00121]** dThe Eep module's user shall only call the function [Eep\\_Erase](#page-35-3)

**[SWS\_Eep\_00122]** dThe Eep module's user shall not call the function [Eep\\_Erase](#page-35-3)

36 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-35-5"></span>Length Number of bytes to erase Min.: 1 Max.: EEP\_SIZE - Eeprom

<span id="page-35-4"></span>This address will be added to the EEPROM base address.

E\_NOT\_OK: erase command has not been accepted

[Eep\\_LengthType](#page-31-5) Length

<span id="page-36-0"></span>**8.3.6 Eep\_Compare**

**[SWS\_Eep\_00148]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eep.h

*Parameters (in)*

c*()*

*Service Name* Eep\_Compare

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eep\_Compare (

)

<span id="page-36-3"></span>[Eep\\_AddressType](#page-30-6) EepromAddress, const uint8\* DataBufferPtr, [Eep\\_LengthType](#page-31-5) Length

*Return value* Std\_ReturnType E\_OK: compare command has been accepted

*Description* Compares a data block in EEPROM with an EEPROM block in the memory.

MEMIF\_JOB\_PENDING and return.c*[\(SRS\\_Eep\\_12091\)](#page-16-4)*

[\[SWS\\_Eep\\_00016\]](#page-22-3), [\[SWS\\_Eep\\_00017\]](#page-22-4), [\[SWS\\_Eep\\_00018\]](#page-23-2).

during a running Eep job (read/write/erase/compare).c*()*

[\[SWS\\_Eep\\_00033\]](#page-23-7).c*[\(SRS\\_Eep\\_12091\)](#page-16-4)*

after the Eep module has been initialized.c*()*

<span id="page-36-4"></span>EepromAddress Address offset in EEPROM (will be added to the EEPROM base address). Min.: 0 Max.: EEP\_SIZE - 1

<span id="page-36-5"></span>Length Number of bytes to compare Min.: 1 Max.: EEP\_SIZE - Eeprom

<span id="page-36-6"></span>DataBufferPtr Pointer to data buffer (compare data)

Address

<span id="page-36-1"></span>**[SWS\_Eep\_00025]** dThe function [Eep\\_Compare](#page-36-3) shall copy the given parameters, initiate a compare job, set the EEPROM status to MEMIF\_BUSY, set the job result to

<span id="page-36-2"></span>**[SWS\_Eep\_00026]** dThe Eep module shall execute the compare job asynchronously within the Eep module's job processing function. During job processing the Eep module shall compare the EEPROM data block at [EepromAddress](#page-36-4) + EEPROM base address

The service [Eep\\_Compare](#page-36-3) checks the API parameters according to requirements

The service [Eep\\_Compare](#page-36-3) checks the EEPROM state according to requirement

**[SWS\_Eep\_00123]** dThe Eep module's user shall only call the function [Eep\\_Compare](#page-36-3)

**[SWS\_Eep\_00124]** dThe Eep module's user shall not call the function [Eep\\_Compare](#page-36-3)

37 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

of size [Length](#page-36-5) with the data block at \*[DataBufferPtr](#page-36-6) of the same length.

This target address will be added to the EEPROM base address.

E\_NOT\_OK: compare command has not been accepted

<span id="page-37-2"></span>**8.3.7 Eep\_Cancel**

**[SWS\_Eep\_00149]** d

*Service Name* Eep\_Cancel

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

c*()*

*Syntax* void Eep\_Cancel (

*Description* Cancels a running job.

by the upper layer.c*[\(SRS\\_Eep\\_00090\)](#page-16-11)*

MEMIF\_IDLE.c*[\(SRS\\_Eep\\_00090\)](#page-16-11)*

cancelation of a job.c*[\(SRS\\_Eep\\_00090\)](#page-16-11)*

<span id="page-37-0"></span>void )

read, write, erase or compare job.c*[\(SRS\\_Eep\\_00090\)](#page-16-11)*

<span id="page-37-5"></span>**[SWS\_Eep\_00215]** dThe function [Eep\\_Cancel](#page-37-0) shall cancel an ongoing EEPROM

<span id="page-37-3"></span>**[SWS\_Eep\_00021]** dThe function [Eep\\_Cancel](#page-37-0) shall abort a running job synchronously so that directly after returning from this function a new job can be requested

Note: The function [Eep\\_Cancel](#page-37-0) is synchronous in its behavior but at the same time asynchronous w.r.t. the underlying hardware. The job of the [Eep\\_Cancel](#page-37-0) function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it is synchronous), but on the other hand e.g. an erase job might still be

<span id="page-37-4"></span>**[SWS\_Eep\_00027]** dThe function [Eep\\_Cancel](#page-37-0) shall set the EEP module state to

<span id="page-37-6"></span>**[SWS\_Eep\_00216]** dIf configured, [Eep\\_Cancel](#page-37-0) shall call the error notification function defined in [EepJobErrorNotification](#page-53-1) in order to inform the caller about the

<span id="page-37-1"></span>**[SWS\_Eep\_00028]** dThe function [Eep\\_Cancel](#page-37-0) shall set the job result to MEMIF\_- JOB\_CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Other-

<span id="page-37-7"></span>**[SWS\_Eep\_00136]** dThe Eep module's user shall not call the [Eep\\_Cancel\(\)](#page-37-0) function

[\[SWS\\_Eep\\_00136\]](#page-37-7) can be achieved by one of the following scheduling configurations:

38 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

• Possibility 1: the job functions of the NVRAM manager and the EEPROM driver

wise it shall leave the job result unchanged.c*[\(SRS\\_Eep\\_00090\)](#page-16-11)*

are synchronized (e.g. called sequentially within one task)

during a running [Eep\\_MainFunction\(\)](#page-40-1) function.

ongoing in the hardware device (hence it is asynchronous w.r.t. the hardware).

• Possibility 2: the task that calls the [Eep\\_MainFunction](#page-40-1) function cannot be pre-

Note: The states and data of the affected EEPROM cells will be undefined when can-

Canceling any job on-going with the service [Eep\\_Cancel](#page-37-0) in an external EEPROM

<span id="page-38-2"></span>**[SWS\_Eep\_00029]** dThe function [Eep\\_GetStatus](#page-38-3) shall return the EEPROM status

5

39 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

celing an ongoing write or erase job with the function [Eep\\_Cancel](#page-37-0).

Only the NVRAM Manager is authorized to use the function [Eep\\_Cancel](#page-37-0).

empted by another task.

device might set this one in a blocking state.

*Syntax* MemIf\_StatusType Eep\_GetStatus ( void )

*Return value* MemIf\_StatusType See document [3]

synchronously.c*[\(SRS\\_SPAL\\_00157,](#page-17-6) [SRS\\_Eep\\_00091\)](#page-16-12)*

*Syntax* MemIf\_JobResultType Eep\_GetJobResult (

<span id="page-38-4"></span>void )

*Description* Returns the EEPROM status.

<span id="page-38-0"></span>**8.3.8 Eep\_GetStatus**

*Service ID [hex]* 0x07

*Available via* Eep.h

<span id="page-38-1"></span>**8.3.9 Eep\_GetJobResult**

*Service ID [hex]* 0x08

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Eep\_GetJobResult

**[SWS\_Eep\_00151]** d

c*()*

<span id="page-38-3"></span>*Service Name* Eep\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

**[SWS\_Eep\_00150]** d

c*()*

4

<span id="page-39-2"></span>**[SWS\_Eep\_00024]** dThe function [Eep\\_GetJobResult](#page-38-4) shall synchronously return the result of the last job that has been accepted by the Eep module.c*[\(SRS\\_SPAL\\_00157\)](#page-17-6)*

The services read/write/compare/erase share the same job status. Only the result of the last accepted job can be queried. Every new job that has been accepted by the

EEPROM driver overwrites the job result with MEMIF\_JOB\_PENDING.

<span id="page-39-3"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Eep\_00239]** dIf development error detection for the module Eep is enabled, and if the function [Eep\\_GetVersionInfo](#page-39-3) is called with a NULL Pointer, the function [Eep\\_GetVersionInfo](#page-39-3) shall raise the development error [EEP\\_E\\_PARAM\\_POINTER](#page-19-2), otherwise (if no development error detection is enabled) it shall return without any

This chapter lists all functions provided by the Eep module to lower layer modules.

40 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Eep.h

<span id="page-39-0"></span>**8.3.10 Eep\_GetVersionInfo**

*Service Name* Eep\_GetVersionInfo

*Syntax* void Eep\_GetVersionInfo (

*Description* Service to get the version information of this module.

)

**[SWS\_Eep\_00152]** d

*Service ID [hex]* 0x0a

*Return value* None

*Available via* Eep.h

<span id="page-39-1"></span>**8.4 Callback notifications**

c*()*

action.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*()*

*Return value* MemIf\_JobResultType See document [3] *Description* This service returns the result of the last job.

The EEPROM Driver is specified for either an internal microcontroller peripheral or an SPI external device. In the first case, the module belongs to the lowest layer of AUTOSAR Software Architecture hence this module specification has not identified any callback functions. In the second case, the module belongs to the ECU abstraction layer of AUTOSAR Software Architecture hence this module should provide callback notifications according to the SPI Handler/Driver specification requirements but those can not be specified here because they depend on module detailed design. That means, they depend on number of SPI Jobs and SPI Sequences that will be used.

<span id="page-40-0"></span>**[SWS\_Eep\_00137]** dIn case the Eep module support an SPI external device, the Eep module shall provide additional callback notifications according to the SPI Handler/-

This chapter lists all functions provided by the Eep module and called directly by the

*Description* Service to perform the processing of the EEPROM jobs (read/write/erase/compare) .

of the EEPROM read, write, erase and compare jobs.c*[\(SRS\\_Eep\\_12047\)](#page-16-13)*

tion [Eep\\_MainFunction](#page-40-1) cyclically until the job is finished.c*()*

<span id="page-40-2"></span>**[SWS\_Eep\_00030]** dThe function [Eep\\_MainFunction](#page-40-1) shall perform the processing

**[SWS\_Eep\_00031]** dWhen a job has been initiated, the Eep's user shall call the func-

Note: The function [Eep\\_MainFunction](#page-40-1) may also be called cyclically if no job is cur-

**[SWS\_Eep\_00084]** dThe configuration parameter [EepMainFunctionPeriod](#page-49-0) (see [\[ECUC\\_Eep\\_00170\]](#page-49-2)) shall be used for internal timing of the EEPROM driver (deadline monitoring, write and erase timing etc.) if needed by the implementation and/or

<span id="page-40-5"></span>**[SWS\_Eep\_00032]** dThe function [Eep\\_MainFunction](#page-40-1) shall return without action if

41 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Driver specification requirements.c*()*

<span id="page-40-3"></span>**8.5 Scheduled functions**

Basic Software Module Scheduler.

<span id="page-40-1"></span>*Service Name* Eep\_MainFunction

*Syntax* void Eep\_MainFunction ( void )

<span id="page-40-4"></span>**8.5.1 Eep\_MainFunction**

*Service ID [hex]* 0x09

c*()*

rently pending.

the underlying hardware.c*()*

no job is pending.c*[\(SRS\\_Eep\\_12047\)](#page-16-13)*

*Available via* SchM\_Eep.h

**[SWS\_Eep\_00153]** d

**[SWS\_Eep\_00204]** dThe function [Eep\\_MainFunction](#page-40-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_ERASE\\_FAILED](#page-20-5) to the DEM if

**[SWS\_Eep\_00205]** dThe function [Eep\\_MainFunction](#page-40-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_WRITE\\_FAILED](#page-20-6) to the DEM if

**[SWS\_Eep\_00206]** dThe function [Eep\\_MainFunction](#page-40-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_READ\\_FAILED](#page-21-5) to the DEM

**[SWS\_Eep\_00207]** dThe function [Eep\\_MainFunction](#page-40-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_COMPARE\\_FAILED](#page-22-7) to the

**[SWS\_Eep\_00235]** dThe function [Eep\\_MainFunction](#page-40-1) shall provide a timeout monitoring for the currently running job. That is it shall supervise the deadline of the read /

**[SWS\_Eep\_00236]** dThe function [Eep\\_MainFunction](#page-40-1) shall check whether the configured maximum erase time (see [\[ECUC\\_Eep\\_00178\]](#page-59-0) [EepEraseTime](#page-59-1)) has been exceeded. If this is the case, the function [Eep\\_MainFunction](#page-40-1) shall raise the runtime

**[SWS\_Eep\_00237]** dThe function [Eep\\_MainFunction](#page-40-1) shall check whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function [Eep\\_MainFunction](#page-40-1) shall raise the runtime error [EEP\\_E\\_TIMEOUT](#page-19-0).c*()*

Note: The expected maximum write time depends on the current mode of the Eep module (see [\[SWS\\_Eep\\_00144\]](#page-32-6)), the configured number of bytes to write in this mode (see [\[ECUC\\_Eep\\_00174\]](#page-54-3) and [\[ECUC\\_Eep\\_00169\]](#page-52-2) respectively), the size of a EEP-ROM write data unit (see [\[ECUC\\_Eep\\_00186\]](#page-61-1)) and last the maximum time to write one data unit (see [\[ECUC\\_Eep\\_00185\]](#page-61-2)). The number of bytes to write divided by the size of one EEPROM data unit yields the number of data units to write in one cycle. This multiplied with the maximum write time for one EEPROM data unit gives the ex-

**[SWS\_Eep\_00238]** dThe function [Eep\\_MainFunction](#page-40-1) shall check whether the expected maximum read / compare time (see note below) has been exceeded. If this is the case, the function [Eep\\_MainFunction](#page-40-1) shall raise the runtime error [EEP\\_E\\_-](#page-19-0)

Note: There are currently no published parameters standardized for read / compare timings; these are difficult to standardize as they mostly depend on whether the EEP-ROM device is internal or external e.g. connected via SPI. Depending on the exact configuration being used, the implementation may use vendor-specific parameters similar as described for write jobs above. The configured number of bytes to read (and to compare) is coupled to the expected read / compare times which should be supervised

42 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

an EEPROM erase job fails due to a hardware error.c*()*

an EEPROM write job fails due to a hardware error.c*()*

if an EEPROM read job fails due to a hardware error.c*()*

compare / erase or write job.c*()*

error [EEP\\_E\\_TIMEOUT](#page-19-0).c*()*

pected maximum write time.

by the [Eep\\_MainFunction](#page-40-1).

[TIMEOUT](#page-19-0).c*()*

DEM if an EEPROM compare job fails due to a hardware error.c*()*

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

<span id="page-42-0"></span>**8.6 Expected interfaces**

<span id="page-42-1"></span>**8.6.1 Mandatory interfaces**

the module.

c*()*

c*()*

**[SWS\_Eep\_00154]** d

<span id="page-42-2"></span>**8.6.2 Optional interfaces**

of EEPROM Driver module.

<span id="page-42-3"></span>**8.6.3 Configurable interfaces**

fixed because they are configurable.

**[SWS\_Eep\_00155]** d

This chapter lists all functions the Eep module requires from other modules.

*API Function Header File Description*

*API Function Header File Description*

be no asynchronous notification.c*[\(SRS\\_SPAL\\_12056\)](#page-17-7)*

This chapter defines all interfaces which are required to fulfill the core functionality of

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of these interfaces is not

<span id="page-42-4"></span>**[SWS\_Eep\_00049]** dNotification callback functions are configurable through their corresponding configuration parameters. If no callback function is configured, there shall

Note: The EEP implementation needs to be able to cope with the use case that post build configuration does not specify a callback, in case no notification is required. This

43 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Det\_ReportError Det.h Service to report development errors.

may internally be realized by setting the callback function pointer in the initialization

<span id="page-43-2"></span>**[SWS\_Eep\_00045]** dThe Eep module shall call the callback function defined in the configuration parameter [EepJobEndNotification](#page-53-0) when a job has been completed

*Description* This callback function provided by the module user is called when a job has been completed

**[SWS\_Eep\_00126]** dThe callback function defined in the configuration parameter

<span id="page-43-3"></span>**[SWS\_Eep\_00046]** dThe Eep module shall call the callback function defined in the configuration parameter [EepJobErrorNotification](#page-53-1) when a job has been canceled

44 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

data structure to null.

with a positive result:

c*[\(SRS\\_SPAL\\_00157\)](#page-17-6)*

**[SWS\_Eep\_00157]** d

<span id="page-43-0"></span>**8.6.3.1 End Job Notification**

• Read finished & OK

• Write finished & OK

• Erase finished & OK

*Service Name* Eep\_JobEndNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

<span id="page-43-1"></span>**8.6.3.2 Error Job Notification**

or aborted with negative result:

• Write aborted or failed

• Erase aborted or failed

• Read aborted

c*()*

• Compare finished & data blocks are equal

*Syntax* void Eep\_JobEndNotification ( void )

with a positive result.

[EepJobEndNotification](#page-53-0) shall be callable on interrupt level.c*()*

• Compare aborted or data blocks are not equal.

*Syntax* void Eep\_JobErrorNotification ( void )

<span id="page-44-0"></span>finished with negative result.

[EepJobErrorNotification](#page-53-1) shall be callable on interrupt level.c*()*

*Description* This callback function provided by the module user is called when a job has been canceled or

**[SWS\_Eep\_00127]** dThe callback function defined in the configuration parameter

45 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

c*[\(SRS\\_SPAL\\_00157\)](#page-17-6)*

**[SWS\_Eep\_00158]** d

*Service Name* Eep\_JobErrorNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

c*()*

<span id="page-45-0"></span>**9 Sequence diagrams**

«module» EcuM

<span id="page-45-2"></span>**9.2 Read/write/erase/compare**

vary.

<span id="page-45-1"></span>**9.1 Initialization**

AUTOSAR CP R22-11

«module» Eep

Eep\_Init()

**Figure 9.1: Initialization**

The following sequence diagram shows the write function as an example. The sequence for read, compare and erase is the same, only the processed block sizes may

46 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Eep\_Init(const Eep\_ConfigType\*)

- 


-

-

-

- # -

\* 

(-

\*-

(-)

-- 

- 

-

-

 1&!-)

0

 ."--

2

 -!" #3 "" # \$ 1 

 -

 -!" #\$\$%

) -

> -,-

 !

 !"\*

 

 \* ! 

& 

& <sup>1</sup> ! 

 - 

 

 - 

& '(

 '-& <sup>+</sup>

\* +- ./ 

& 

'1

«module» Eep

«module» Ea

Eep\_Write()

Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*, Eep\_LengthType)

Ea\_JobEndNotification()

Ea\_JobEndNotification()

Eep\_MainFunction()

**Figure 9.2: Write job**

47 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Ea\_Write()

Ea\_Write(Std\_ReturnType, uint16, const

NvM\_JobEndNotification()

NvM\_JobEndNotification()

«module» NvM

uint8\*)

BSW Task (OS task or cyclic call)

«module» Eep

> -

> -

()-

()-

- 

Eep\_Write()

Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*,

Eep\_LengthType)

**Figure 9.3: Cancelation of a running job**

48 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Eep\_Cancel()

Eep\_Cancel()

 ---- -

\$ -

 

 -%

 -

) 0

\$ -

-

 -%-\*

 -+ -

 + -. -

-

<span id="page-47-0"></span>**9.3 Cancelation of a running job**

Ea\_Cancel()

Ea\_Write(Std\_ReturnType, uint16, const

Ea\_Cancel()

Ea\_Write()

«module» Ea

«module» NvM

uint8\*)

AUTOSAR CP R22-11

 

 , ) 

%/01 -

 - -

-

% \$ .&.-

 %,\*

 /-\*\*

!"#

% \$ &&'

<span id="page-48-1"></span>**10 Configuration specification**

<span id="page-48-3"></span>**10.2 Containers and configuration parameters**

tion specific parameters can be added if necessary.

**SWS Item [ECUC\_Eep\_00205]**

**Module Name** Eep

**Post-Build Variant Support** true

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[6\]](#page-10-8).

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-30-0) Further hardware / implementa-

**Description** Configuration of the Eep (internal or external EEPROM driver) module. Its

[EepGeneral](#page-48-0) 1 Container for general configuration parameters of the EEPROM

[EepInitConfiguration](#page-51-0) 1 Container for runtime configuration parameters of the EEPROM driver.

<span id="page-48-0"></span>5

49 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

[EepPublishedInformation](#page-58-5) 1 Additional published parameters not covered by Common

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

EEPROM driver is present then the multiplicity is 0.

<span id="page-48-6"></span>multiplicity describes the number of EEPROM drivers present, so there will be one container for each EEPROM driver in the ECUC template. When no

driver. These parameters are always pre-compile.

Note that these parameters do not have any configuration class

Implementation Type: Eep\_ConfigType.

setting, since they are published information.

PublishedInformation container.

<span id="page-48-2"></span>**10.1 How to read this chapter**

<span id="page-48-4"></span>**10.2.1 Eep**

**Included Containers**

<span id="page-48-5"></span>**10.2.2 EepGeneral**

**SWS Item [ECUC\_Eep\_00085]**

**Container Name** EepGeneral **Parent Container** [Eep](#page-48-6)

4

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-49-1"></span>**Post-build time** –

have the Id 0.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-49-2"></span><span id="page-49-0"></span>**Post-build time** –

**Description** Call cycle time of the EEPROM driver's main function. Unit: [s]

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

50 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

**Description** Container for general configuration parameters of the EEPROM driver. These parameters are always pre-compile.

**Description** Switches the development error detection and notification on or off.

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EepGeneral](#page-48-0)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Eep\_00170] Parameter Name** EepMainFunctionPeriod

**Type** EcucFloatParamDef

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00189] Parameter Name** EepDriverIndex **Parent Container** [EepGeneral](#page-48-0)

**SWS Item [ECUC\_Eep\_00188] Parameter Name** EepDevErrorDetect **Parent Container** [EepGeneral](#page-48-0)

**Type** EcucBooleanParamDef

4

**Link time** –

<span id="page-50-1"></span>**Post-build time** –

**Description** Switches to activate or deactivate interrupt controlled job processing.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

<span id="page-50-2"></span>**Post-build time** –

**Description** Switches to activate or deactivate write cycle reduction (EEPROM value is read and compared before being overwritten).

5

51 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

**Value Configuration Class Pre-compile time** X All Variants

processing disabled.

information.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EepGeneral](#page-48-0)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Eep\_00165] Parameter Name** EepWriteCycleReduction

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00164] Parameter Name** EepVersionInfoApi **Parent Container** [EepGeneral](#page-48-0)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Eep\_00163] Parameter Name** EepUseInterrupts **Parent Container** [EepGeneral](#page-48-0)

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

true: Write cycle reduction enabled. false: Write cycle reduction disabled.

<span id="page-50-0"></span>true: Interrupt controlled job processing enabled. false: Interrupt controlled job

dependency: Usually, this is only supported by some internal EEPROM peripherals.

4

**Description** Maps the EEP driver to zero or one ECUC partition to make the driver API available in

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-51-2"></span><span id="page-51-0"></span>**Post-build time** –

**Description** Container for runtime configuration parameters of the EEPROM driver. Implementation Type: Eep\_ConfigType.

Implementation Type: Eep\_AddressType.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

52 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

**Description** This parameter is the EEPROM device base address.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [EepGeneral](#page-48-0)

**Scope / Dependency** scope: ECU

<span id="page-51-1"></span>**10.2.3 EepInitConfiguration**

**Parent Container** [Eep](#page-48-6)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Configuration Parameters**

**SWS Item [ECUC\_Eep\_00039] Container Name** EepInitConfiguration

**SWS Item [ECUC\_Eep\_00166] Parameter Name** EepBaseAddress **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Eep\_00206] Parameter Name** EepEcucPartitionRef

**Type** Reference to EcucPartition

this partition.

4

**Description** This parameter is the default EEPROM device mode after initialization.

Implementation Type: MemIf\_ModeType.

**Link time** –

**Description** Number of bytes read within one job processing cycle in fast mode. If the hardware

Implementation Type: Eep\_LengthType.

**Link time** –

**Description** Number of bytes written within one job processing cycle in fast mode. If the hardware

5

53 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Implementation Type: Eep\_LengthType.

NormalReadBlockSize.

NormalWriteBlockSize.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00169] Parameter Name** EepFastWriteBlockSize **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00168] Parameter Name** EepFastReadBlockSize **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Eep\_00167] Parameter Name** EepDefaultMode **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucEnumerationParamDef

**Default value** [MEMIF\\_MODE\\_SLOW](#page-52-3)

**Post-build time** X VARIANT-POST-BUILD

MEMIF\_MODE\_FAST The driver is working in fast mode (fast read

<span id="page-52-0"></span>does not support burst mode this parameter shall be set to the same value as Eep

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-52-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-52-1"></span>does not support burst mode this parameter shall be set to the same value as Eep

MEMIF\_MODE\_SLOW The driver is working in slow mode.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-52-3"></span>access / SPI burst access).

4

**Link time** –

**Description** This parameter is a reference to a callback function for positive job result (see

**Link time** –

**Link time** –

**Description** This parameter is a reference to a callback function for negative job result (see

**Link time** –

**Link time** –

54 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-53-0"></span>EEP045).

<span id="page-53-1"></span>EEP046).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is optional and only available if the hardware allows writing several bytes in one step (e.g. external EEPROMs with burst mode capability).

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Eep\_00172] Parameter Name** EepJobErrorNotification **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**SWS Item [ECUC\_Eep\_00171] Parameter Name** EepJobEndNotification **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**SWS Item [ECUC\_Eep\_00173] Parameter Name** EepNormalReadBlockSize **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EepSize

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Eep\_00175]**

**Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00174] Parameter Name** EepNormalWriteBlockSize **Parent Container** [EepInitConfiguration](#page-51-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Description** Number of bytes read within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

**Link time** –

**Description** Number of bytes written within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

**Link time** –

Implementation Type: Eep\_LengthType.

**Link time** –

55 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-54-0"></span>configuration.

**Description** This parameter is the used size of EEPROM device in bytes.

<span id="page-54-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-54-3"></span><span id="page-54-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is optional and only available if the hardware allows

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-55-1"></span>Internal EEPROM drivers do not use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

can be extended by vendor-specific error references.

using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

<span id="page-55-0"></span>**10.2.4 EepDemEventParameterRefs**

**SWS Item [ECUC\_Eep\_00200]**

**Parent Container** [EepInitConfiguration](#page-51-0)

**SWS Item [ECUC\_Eep\_00204] Parameter Name** EEP\_E\_COMPARE\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-55-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Eep\_00201] Parameter Name** EEP\_E\_ERASE\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-55-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Container Name** EepDemEventParameterRefs

[EepDemEventParameterRefs](#page-55-1) 0..1 Container for the references to DemEventParameter elements

[EepExternalDriver](#page-57-3) 0..1 This container is present for external EEPROM drivers only.

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

vendor-specific error references.

compare failed (HW)" has occurred.

**Link time** –

**Link time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

5

56 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

erase failed (HW)" has occurred.

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

4

**Link time** –

**Link time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

read failed (HW)" has occurred.

**Link time** –

**Link time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

write failed (HW)" has occurred.

**Link time** –

**Link time** –

57 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Eep\_00202] Parameter Name** EEP\_E\_WRITE\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-55-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eep\_00203] Parameter Name** EEP\_E\_READ\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-55-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-57-0"></span>**10.2.5 EepExternalDriver**

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-57-1"></span>**10.2.6 SPI specific extension**

file (see [\[SWS\\_Eep\\_00095\]](#page-58-4)).

• All required SPI jobs

• All required SPI channels

• All required SPI sequences

c*[\(SRS\\_BSW\\_00390,](#page-15-5) [SRS\\_BSW\\_00398\)](#page-15-6)*

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Eep\_00190] Container Name** EepExternalDriver **Parent Container** [EepInitConfiguration](#page-51-0)

**SWS Item [ECUC\_Eep\_00176] Parameter Name** EepSpiReference **Parent Container** [EepExternalDriver](#page-57-3)

drivers.

**Type** Symbolic name reference to SpiSequence

**Description** This container is present for external EEPROM drivers only. Internal EEPROM drivers

**Description** Reference to SPI sequence (required for external EEPROM drivers).

**Link time** –

**Link time** –

<span id="page-57-2"></span>**[SWS\_Eep\_00094]** dIn case of an external SPI EEPROM device, the following parameters shall also be located or referenced (according to the configuration methodology) in the external data structure of type [Eep\\_ConfigType](#page-30-7) (see [\[ECUC\\_Eep\\_00039\]](#page-51-2)). They shall be used as API parameters for accessing the SPI Handler/Driver API services. The symbolic names for those parameters are published in the module's description

58 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-57-3"></span>do not use the parameter listed in this container, hence its multiplicity is 0 for internal

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-58-0"></span>**10.3 Published parameters**

<span id="page-58-2"></span>**10.3.2 SPI specific extension**

<span id="page-58-3"></span>**10.3.3 EepPublishedInformation**

**Parent Container** [Eep](#page-48-6)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**SWS Item [ECUC\_Eep\_00111] Container Name** EepPublishedInformation

**SWS Item [ECUC\_Eep\_00177] Parameter Name** EepAllowedWriteCycles **Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

For details refer to the chapter 10.3 "Published Information" in [\[6\]](#page-10-8).

Specification.c*[\(SRS\\_BSW\\_00390,](#page-15-5) [SRS\\_BSW\\_00402\)](#page-15-7)*

<span id="page-58-5"></span>container.

published information.

**Value Configuration Class Published Information** X All Variants

<span id="page-58-4"></span>**[SWS\_Eep\_00095]** dIn case of an external SPI EEPROM device, the following parameters shall be published additionally in the module's description file (see EEP038):

• All SPI channels that are required for EEPROM access (read, write, erase).

selected handling. This depends on the specific EEPROM device.

• Those channels shall be linked to construct SPI jobs that are linked with chip

• Those jobs shall be assigned to SPI sequences to be scheduled for SPI transfer.

A complete list of required parameters is specified in the SPI Handler/Driver Software

**Description** Additional published parameters not covered by CommonPublishedInformation

**Description** Specified maximum number of write cycles under worst case conditions of specific EEPROM hardware (e.g. +90Â◦C)

59 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

Note that these parameters do not have any configuration class setting, since they are

<span id="page-58-1"></span>**10.3.1 Basic subset**

<span id="page-59-1"></span><span id="page-59-0"></span>**SWS Item [ECUC\_Eep\_00178] Parameter Name** EepEraseTime

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Eep\_00179] Parameter Name** EepEraseUnitSize **Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00181] Parameter Name** EepMinimumAddressType **Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00180] Parameter Name** EepEraseValue

**Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef

**Description** Value of an erased EEPROM cell.

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EepPublishedInformation](#page-58-5)

**Description** Maximum time for erasing one EEPROM data unit.

**Value Configuration Class Published Information** X All Variants

**Description** Size of smallest erasable EEPROM data unit in bytes.

**Value Configuration Class Published Information** X All Variants

**Value Configuration Class Published Information** X All Variants

**Value Configuration Class Published Information** X All Variants

60 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

**Description** Minimum expected size of Eep\_AddressType.

**SWS Item [ECUC\_Eep\_00182] Parameter Name** EepMinimumLengthType **Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00184] Parameter Name** EepTotalSize

**Parent Container** [EepPublishedInformation](#page-58-5) **Description** Total size of EEPROM in bytes.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00187] Parameter Name** EepSpecifiedEraseCycles **Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00183] Parameter Name** EepReadUnitSize **Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Minimum expected size of Eep\_LengthType.

**Value Configuration Class Published Information** X All Variants

**Description** Size of smallest readable EEPROM data unit in bytes.

**Value Configuration Class Published Information** X All Variants

**Value Configuration Class Published Information** X All Variants

sheet).

**Description** Number of erase cycles specified for the EEP device (usually given in the device data

Implementation Type: Eep\_LengthType.

5

61 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-61-2"></span>4

**Value Configuration Class Published Information** X All Variants

**Description** Maximum time for writing one EEPROM data unit.

**Value Configuration Class Published Information** X All Variants

**Description** Size of smallest writeable EEPROM data unit in bytes.

**Value Configuration Class Published Information** X All Variants

<span id="page-61-0"></span>**10.4 Configuration example – external SPI EEPROM device**

The following chapter shall provide a better understanding of how and where configuration parameters are defined and used. For the following use case a detailed

• Implement and configure a driver for operating an external EEPROM device ac-

• Use the AUTOSAR SPI Handler/Driver, utilizing internal buffers (IB) for command

62 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

**Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

cessed over SPI.

**No Included Containers**

Use case

**Scope / Dependency** scope: local

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eep\_00185] Parameter Name** EepWriteTime

**Type** EcucFloatParamDef

<span id="page-61-1"></span>**SWS Item [ECUC\_Eep\_00186] Parameter Name** EepWriteUnitSize **Parent Container** [EepPublishedInformation](#page-58-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

implementation and configuration example is given:

communication and external buffers (EB) for data.

• Configure and perform an SPI read command.

**Parent Container** [EepPublishedInformation](#page-58-5)

The example assumes a certain fixed format and order of SPI commands to read from the external EEPROM device. The SPI API functions have been chosen for operating this exemplary device in order to demonstrate the basic principles of SPI bus interaction. When implementing a driver for a real-life device, the sequence of operation will most likely differ. The detailed selection of SPI API functions and parameters to be used and configured needs to be derived from studying the device's data sheet in

Be aware that the use of the SPI API functions is exemplary; their exact signatures and

The external EEPROM device is an SPI slave device, the EEPROM driver to be implemented uses the SPI handler/driver module for the SPI master. The external device is addressed by a dedicated Chip Select line which will be asserted by the SPI master

The external EEPROM uses serial op-code processing: After the device is selected with its Chip Select line going low, the first byte will be transmitted over the device's SI line. This byte contains an 8-bit Read-operation op-code (0x03), immediately followed by an 8-bit address byte. Upon completion, any data on the SI line will be ignored. The data (D7-D0) at the specified address is then shifted out onto the SO line. If only one byte is to be read, the CS line shall be driven high after the data comes out, otherwise the read sequence will be continued, with the address being automatically incremented

Whenever the EEPROM driver's user wants to read data, the EEPROM driver forwards the read request to the SPI handler/driver via a number of selected SPI API calls. In order to follow the request/response behavior described above, the SPI needs to be configured exactly to fit the expected communication protocol. Therefore, an important development task consists in correctly configuring the SPI driver for communication with the external EEPROM device. Based on this configuration, the actual implementation of the EEPROM driver uses the SPI API functions in combination with

The EEPROM driver implementation may use a combination of external and internal

Upon reception of an [Eep\\_Read\(\)](#page-33-3) request, the EEPROM driver writes the EEPROM source address in an SPI-channel internal buffer using Spi\_WriteIB(). Next, it sets up an SPI external buffer specifying the requested number of bytes to be read using Spi\_SetupEB(). It then calls Spi\_AsyncTransmit() in order to initiate an SPI sequence EepReadSequence configured to match exactly the hardware access protocol

63 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

the configured handle IDs for assigning jobs to the SPI handler/driver:

SPI buffers for achieving the communication with the SPI handler:

configuration may change. The valid reference is always the current SPI SWS.

combination with the SPI handler/driver specification [\[9\]](#page-10-11).

<span id="page-62-0"></span>**10.4.1 External SPI EEPROM device usage scenario**

whenever a job operating on the device is being executed.

The following scenario is assumed in this example:

and data shifted out on consecutive data.

outlined above.

Once the SPI read sequence has finished, the SPI handler/driver notifies the EEPROM driver by calling Spi\_SeqEndNotification. The driver can now safely access the EEPROM data through the assigned external buffer and in turn finish the EEPROM

In order to use the SPI handler/driver, the EEPROM driver implementer needs to create an SPI configuration, containing a complete set of SPI configuration containers such

Following a top-down view, an SpiSequence *EepReadSequence* configuration container handles one complete read sequence. *EepReadSequence* in turn uses an Spi-Job *EepReadJob* for handling the details of a read job. This includes a reference to an SpiExternalDevice representing the EEPROM device with its specified Chip Select line as well as logic level characteristics like e.g. Baud Rate, Polarity or DataShiftEdge.

*EepReadJob* is further broken down into an ordered list of SpiChannels which when executed in order will perform the required SPI bus communication with the external

1. *EepChCommand* is used for sending the ReadCommand byte, using a default

2. *EepChAddress* is used for sending the device read address utilizing an internal

3. *EepChReadData* is used for reading the requested EEPROM data into an exter-

Roughly, the work flow of configuring the SPI module for an EEPROM read command

1. In the EcuConfiguration for Spi, create a container *EepDriver* of type SpiDriver representing the external EEPROM driver. It will hold sub containers of type SpiExternalDevice, SpiChannel, SpiJob and SpiSequence to be created

2. Look up the external device's SPI characteristics in its data sheet and set up a container *EepDevice* of type SpiExternalDevice accordingly. Specify the

3. Look up the details of the SPI read command sequence in the device's data sheet.

4. Within *EepDriver*, define one SpiChannel each for transmitting the Read command opcode, the EEPROM source address and for receiving the data transmit-

64 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

read job.

device:

buffer.

<span id="page-63-0"></span>**10.4.2 Configuration of SPI parameters**

that the required functionality is configured.

data constant for the read op-code.

Chip Select line to be used in *EepDevice*.

ted by the device in response to the request, e.g.

nally (to SPI) provided buffer.

contains the following steps:

in the steps below.

• *EepChCommand*

• *EepChAddress*

*EepChReadData*.

description file according to SPI SWS.

<span id="page-64-0"></span>**10.4.3 Generation of SPI configuration data**

 #define Spi\_EepReadSequence 10 #define Spi\_EepReadJob 20 #define Spi\_EepChCommand 31 #define Spi\_EepChAddress 32 #define Spi\_EepChReadData 33

allocated to the *EepChAddress* channel:

<sup>1</sup> Spi\_WriteIB(Spi\_EepChAddress, &EepromAddress);

<sup>1</sup> Spi\_AsyncTransmit(Spi\_EepReadSequence);

Next, the external buffer is set up for reading the EEPROM device data to:

<sup>1</sup> Spi\_SetupEB(Spi\_EepChReadData, NULL, buf\_data, length);

Finally, the Read sequence is initiated by calling Spi\_AsyncTransmit:

<span id="page-64-1"></span>**10.4.4 SPI API usage**

file will be generated which publishes this information.

• *EepChReadData*

5. Define SPI Channel attributes for each channel based on the communication sequence described in the device data sheet. In particular, configure buffers, i.e *EepChAddress* to use an internal buffer and *EepChReadData* to use an external buffer. For the fixed read-command opcode, SpiDefaultData can be used.

6. Define the SpiJob *EepReadJob* and set it up to work on *EepDevice*. Specify the ordered list of SpiJobs to be executed for performing the read job. In this example, the job consists of the channel list *EepChCommand*, *EepChAddress*,

7. Define the SpiSequence *EepReadSequence* containing the list of SpiJobs required to perform the desired functionality. In this example, *EepReadSequence* contains only one job, *EepReadJob*. Fill in the callback function symbols to be

provided by the EEPROM driver, e.g. *Eep\_ReadSequenceEndNotification*.

As part of the SPI configuration described above, each SpiSequence, SpiJob and SpiChannel has been assigned a handle ID. Based on the XML file, an SPI include

Upon receiving an [Eep\\_Read\(\)](#page-33-3) request, the EEPROM driver first needs to transfer the necessary information for executing the read command to the SPI handler/driver. It uses the Spi\_WriteIB() function to set the device read address in the internal buffer

65 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

8. Publish all defined attributes for SPI usage in the EEPROM driver as an XML

After initiating the transfer, [Eep\\_Read\(\)](#page-33-3) returns.

[EEP\\_E\\_READ\\_FAILED](#page-21-5) production error to the DEM.

The rest of the transfer is autonomously handled by the SPI handler/driver. Once the SPI sequence has finished, the SPI handler will notify the EEPROM driver using the callback Spi\_SeqEndNotification. The EEPROM driver main function should ensure that either the sequence has finished successfully and in turn finish up the [Eep\\_Read\(\)](#page-33-3) request accordingly by signaling [EepJobEndNotification](#page-53-0); or upon reception of an error it should trigger an [EepJobErrorNotification](#page-53-1) and report an

66 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver

<span id="page-66-0"></span>**A Not applicable requirements**

<span id="page-66-1"></span>**[SWS\_Eep\_NA\_00241]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00170,](#page-13-2) [SRS\\_BSW\\_00399,](#page-15-8) [SRS\\_BSW\\_00400,](#page-15-9) [SRS\\_BSW\\_00375,](#page-15-10) [SRS\\_BSW\\_00416,](#page-15-11) [SRS\\_BSW\\_00168,](#page-13-3) [SRS\\_BSW\\_00423,](#page-15-12) [SRS\\_BSW\\_00424,](#page-15-13) [SRS\\_-](#page-15-14) [BSW\\_00426,](#page-15-14) [SRS\\_BSW\\_00427,](#page-16-14) [SRS\\_BSW\\_00428,](#page-16-15) [SRS\\_BSW\\_00429,](#page-16-16) [SRS\\_-](#page-16-17) [BSW\\_00432,](#page-16-17) [SRS\\_BSW\\_00433,](#page-16-18) [SRS\\_BSW\\_00336,](#page-14-5) [SRS\\_BSW\\_00422,](#page-15-15) [SRS\\_-](#page-15-16) [BSW\\_00417,](#page-15-16) [SRS\\_BSW\\_00161,](#page-13-4) [SRS\\_BSW\\_00162,](#page-13-5) [SRS\\_BSW\\_00005,](#page-13-6) [SRS\\_-](#page-13-7) [BSW\\_00164,](#page-13-7) [SRS\\_BSW\\_00325,](#page-14-6) [SRS\\_BSW\\_00342,](#page-14-7) [SRS\\_BSW\\_00343,](#page-14-8) [SRS\\_-](#page-13-8) [BSW\\_00007,](#page-13-8) [SRS\\_BSW\\_00413,](#page-15-17) [SRS\\_BSW\\_00347,](#page-14-9) [SRS\\_BSW\\_00307,](#page-13-9) [SRS\\_-](#page-13-10) [BSW\\_00301,](#page-13-10) [SRS\\_BSW\\_00302,](#page-13-11) [SRS\\_BSW\\_00328,](#page-14-10) [SRS\\_BSW\\_00312,](#page-14-11) [SRS\\_-](#page-13-12) [BSW\\_00006,](#page-13-12) [SRS\\_BSW\\_00378,](#page-15-18) [SRS\\_BSW\\_00306,](#page-13-13) [SRS\\_BSW\\_00308,](#page-14-12) [SRS\\_-](#page-14-13) [BSW\\_00309,](#page-14-13) [SRS\\_BSW\\_00330,](#page-14-14) [SRS\\_BSW\\_00331,](#page-14-2) [SRS\\_BSW\\_00009,](#page-13-14) [SRS\\_-](#page-15-19) [BSW\\_00401,](#page-15-19) [SRS\\_BSW\\_00172,](#page-13-15) [SRS\\_BSW\\_00010,](#page-13-16) [SRS\\_BSW\\_00341,](#page-14-15) [SRS\\_-](#page-14-16) [BSW\\_00334,](#page-14-16) [SRS\\_SPAL\\_12267,](#page-17-8) [SRS\\_SPAL\\_12163,](#page-17-9) [SRS\\_SPAL\\_12068,](#page-17-10) [SRS\\_-](#page-17-11) [SPAL\\_12069,](#page-17-11) [SRS\\_SPAL\\_12063,](#page-17-12) [SRS\\_SPAL\\_12129,](#page-17-13) [SRS\\_SPAL\\_12067,](#page-17-14) [SRS\\_-](#page-17-15)*

*[SPAL\\_12077,](#page-17-15) [SRS\\_SPAL\\_12078,](#page-17-16) [SRS\\_SPAL\\_12092,](#page-17-17) [SRS\\_SPAL\\_12265\)](#page-17-18)*

67 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver