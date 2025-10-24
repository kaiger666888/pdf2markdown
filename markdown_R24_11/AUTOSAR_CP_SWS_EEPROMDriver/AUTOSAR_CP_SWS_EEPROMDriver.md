• Marked the document as obsolete

• Assigned new ID [\[SWS\\_Eep\\_00247\]](#page-18-0) to

• Editorial Changes

[EepGeneral](#page-52-0)

published

5

1 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

• Editorial Changes

a duplicate ID under [EEP\\_E\\_ERASE\\_FAILED](#page-18-1)

• Proper implementation of TPS\_STDT\_00042

• Removed [SWS\_Eep\_00047]

changed from draft to Final

• MCAL Multicore Distribution

• EepJobCallCycle renamed to

[EepMainFunctionPeriod](#page-53-0) and moved from [EepInitConfiguration](#page-56-0) to

• MCAL Multicore Disctribution concept is

• Changed Document Status from Final to

**Document Title** Specification of EEPROM Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** obsolete

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 21

• Changed [EEP\\_E\\_TIMEOUT](#page-17-0) and

• Obsolete chapter "7.11 Support for Debugging" and sub chapter "10.2.1

• Byte-wise read/write/erase access

• Alignment of DataBuffers passed to

• Added pass/fail criteria and additional attributes for extended production errors

• Removed redundant SWS IDs with respect to NULL\_PTR check for

• Corrected formatting of requirements [SWS\_Eep\_00102], [\[SWS\\_Eep\\_00068\]](#page-26-0)

• Removed the 'Timing' row from the [Eep\\_MainFunction](#page-42-1) API table

• Removed chapter(s) on change

• MemMap.h changed to Eep\_MemMap.h

• Replaced Module short name by module

• Added Extended Production Errors

• Min max values of FloatParamDef parameters added for EEP178 &

• DET renaming and adaptation

• Chapter 7 adaptation for error

Runtime error

adaptation

functions

classification

[Eep\\_Init\(\)](#page-32-0)

• Editorial changes

documentation

EEP185

5

2 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

abbreviation

and [\[SWS\\_Eep\\_00137\]](#page-42-0)

• Changed description of [\[ECUC\\_Eep\\_00189\]](#page-53-1)

Variants" are removed

[EEP\\_E\\_BUSY](#page-17-1) from Development error to

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

4

• Added DET errors

[EEP\\_E\\_TIMEOUT](#page-17-0)

modified

[EEP\\_E\\_PARAM\\_POINTER](#page-17-2),

• Made hidden text visible in

[\[SWS\\_Eep\\_00128\]](#page-23-0)

configuration example

of VARIANT-LINK-TIME

[Eep\\_Cancel\(\)](#page-38-0)

removed SPI error

• Changed job result to

mandatory interface

• Legal disclaimer revised

• Legal disclaimer revised

[\(\)](#page-32-0)

5

3 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

• Version check section (section [7.10\)](#page-29-0)

[SWS\_Eep\_00003], [\[SWS\\_Eep\\_00030\]](#page-42-2),

• Clarified optional callback notifications

• Support VARIANT-POST-BUILD instead

• Added DEM error codes for HW failure,

MEMIF\_BLOCK\_INCONSISTENT for

• Replaced Gpt\_Init() with [Eep\\_Init](#page-32-0)

• Made Dem\_ReportErrorStatus() a

• Reworked external SPI EEPROM

• Clarified synchronous behavior of

• Added support for debugging

differing data compare job

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

• Minor rewording of requirement

• Introduction of new requirements

[SWS\_Eep\_00162]) for NULL\_PTR

• Updates to [\[SWS\\_Eep\\_00028\]](#page-39-0) and Figure 4 to correct spelling of MEMIF\_JOB\_CANCELED

• Document meta information extended

• Link-time configuration versus config

• Job result for compare jobs is not

• Small layout adaptations made

• Constant name correction

• Limitation of erase cycles

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template.

• adaptation to the new memory abstraction architecture

• cancel function now asynchronous

• deletion of two specifications elements that could lead to a misinterpretation of the described "write-cycle-reduction"

• Document structure adapted to common

• Release Notes added

pointer check

specified

functionality

Administration • Initial Release

4 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

([SWS\_Eep\_00005]).

check.

([SWS\_Eep\_00161] and

4

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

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

[7 Functional specification](#page-16-0) 17

[7.1 General behavior](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Error Classification](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Development Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Runtime Errors](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Production Errors](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.4 Extended Production Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [7.2.4.1 EEP\\_E\\_ERASE\\_FAILED](#page-18-3) . . . . . . . . . . . . . . . . 19 [7.2.4.2 EEP\\_E\\_WRITE\\_FAILED](#page-19-0) . . . . . . . . . . . . . . . . . 20 [7.2.4.3 EEP\\_E\\_READ\\_FAILED](#page-19-1) . . . . . . . . . . . . . . . . . 20 [7.2.4.4 EEP\\_E\\_COMPARE\\_FAILED](#page-20-0) . . . . . . . . . . . . . . 21

[7.3 Error detection](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 API parameter checking](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.2 EEPROM state checking](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [7.3.3 EEPROM job encounters Hardware Failure](#page-22-1) . . . . . . . . . . . 23 [7.3.4 Timeout Supervision](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4 Error notification](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5 Processing of jobs - general requirements](#page-23-3) . . . . . . . . . . . . . . . . . 24 [7.6 Processing of read jobs](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.7 Processing of write jobs](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8 Processing of erase jobs](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.9 Processing of compare jobs](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.10 Version check](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[8 API specification](#page-30-0) 31

6 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[8.1 Imported types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2 Type definitions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to safety related environments](#page-11-3) . . . . . . . . . . . . . . . . . 12

**Contents**

[8.2.1 Eep\\_ConfigType](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.2 Eep\\_AddressType](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.3 Eep\\_LengthType](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3 Function definitions](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 Eep\\_Init](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2 Eep\\_SetMode](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.3 Eep\\_Read](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.4 Eep\\_Write](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.5 Eep\\_Erase](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.6 Eep\\_Compare](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.7 Eep\\_Cancel](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.8 Eep\\_GetStatus](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.9 Eep\\_GetJobResult](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.10 Eep\\_GetVersionInfo](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.4 Callback notifications](#page-42-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5 Scheduled functions](#page-42-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5.1 Eep\\_MainFunction](#page-42-5) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6 Expected interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.1 Mandatory interfaces](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.2 Optional interfaces](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.3 Configurable interfaces](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.3.1 End Job Notification](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [8.6.3.2 Error Job Notification](#page-46-1) . . . . . . . . . . . . . . . . . . . 47

[9 Sequence diagrams](#page-48-0) 49

[10 Configuration specification](#page-51-0) 52

7 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[10.1 How to read this chapter](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2 Containers and configuration parameters](#page-51-2) . . . . . . . . . . . . . . . . . . 52 [10.2.1 Eep](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.2 EepGeneral](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.2.3 EepInitConfiguration](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.4 EepDemEventParameterRefs](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [10.2.5 EepExternalDriver](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.2.6 SPI specific extension](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . 66 [10.3 Published parameters](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.3.1 Basic subset](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.3.2 SPI specific extension](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . 67 [10.3.3 EepPublishedInformation](#page-66-3) . . . . . . . . . . . . . . . . . . . . . 67 [10.4 Configuration example – external SPI EEPROM device](#page-72-0) . . . . . . . . . . 73 [10.4.1 External SPI EEPROM device usage scenario](#page-73-0) . . . . . . . . . 74 [10.4.2 Configuration of SPI parameters](#page-74-0) . . . . . . . . . . . . . . . . . 75 [10.4.3 Generation of SPI configuration data](#page-75-0) . . . . . . . . . . . . . . . 76 [10.4.4 SPI API usage](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 76

[9.1 Initialization](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.2 Read/write/erase/compare](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.3 Cancelation of a running job](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51

[A Not applicable requirements](#page-77-0) 78

[B Change history of AUTOSAR traceable items](#page-78-0) 79

[lease R23-11](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [B.1.1 Added Specification Items in R23-11](#page-78-2) . . . . . . . . . . . . . . . 79 [B.1.2 Changed Specification Items in R23-11](#page-78-3) . . . . . . . . . . . . . 79 [B.1.3 Deleted Specification Items in R23-11](#page-78-4) . . . . . . . . . . . . . . 79

[lease R24-11](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [B.2.1 Added Specification Items in R24-11](#page-79-1) . . . . . . . . . . . . . . . 80 [B.2.2 Changed Specification Items in R24-11](#page-79-2) . . . . . . . . . . . . . 80 [B.2.3 Deleted Specification Items in R24-11](#page-79-3) . . . . . . . . . . . . . . 80

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-78-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-79-0)

8 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-8-0"></span>**1 Introduction and functional overview**

block in the memory (e.g. RAM).

The behaviour of those services is asynchronous.

It is located in the ECU Abstraction Layer.

drivers. Hence the API is semantically identical.

This specification describes the functionality and API for an EEPROM driver. This

The EEPROM driver provides services for reading, writing, erasing to/from an EEP-ROM. It also provides a service for comparing a data block in the EEPROM with a data

A driver for an internal EEPROM accesses the microcontroller hardware directly and is located in the Microcontroller Abstraction Layer. A driver for an external EEPROM uses handlers (SPI in most cases) or drivers to access the external EEPROM device.

The functional requirements and the functional scope are the same for both types of

9 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

specification is applicable to drivers for both internal and external EEPROMs.

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

**Abbreviation: Description:**

Normal mode Burst mode

in the AUTOSAR glossary [\[1\]](#page-10-3) must appear in a local glossary.

Data blocks are passed with • Address offset in EEPROM • Pointer to memory location

to the EEPROM driver.

Example 1: Motorola STAR12

Read/Write/Erase: 1 byte

EEPROM Electrically Erasable and Programmable Read Only Memory

NVRAM Non Volatile Random Access Memory NvM Module name of NVRAM Manager [\[2\]](#page-10-4) EcuM Module name of ECU State Manager [\[3\]](#page-10-5) DEM Module name of Diagnostic Event Manager [\[4\]](#page-10-6) DET Module name of Default Error Tracer [\[5\]](#page-10-7)

watchdogs etc.

Example 2: external SPI EEPROM device

EEPROM cell Smallest physical unit of an EEPROM device that holds the data. Usually 1 byte.

**Table 2.1: Acronyms used in the scope of this Document**

**Table 2.2: Abbreviations used in the scope of this Document**

10 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

• Length

Read: 1 byte Write: 2 bytes Erase: 4 bytes

Acronyms and abbreviations which have a local scope and therefore are not contained

Data block A data block may contain 1..n bytes and is used within the API of the EEPROM driver.

Data unit The smallest data entity in EEPROM. The entities may differ for read/write/erase operation.

Some external SPI EEPROM devices provide the possibility of different access modes:

• Normal mode: The data exchange with the EEPROM device via SPI is performed byte wise. This allows for cooperative SPI usage together with other SPI devices like I/O ASICs, external

• Burst mode: The data exchange with the EEPROM device via SPI is performed block wise. The block size depends on the EEPROM properties, an example is 64 bytes. Because large blocks are transferred, the SPI is blocked by the EEPROM access in burst mode. This mode is used during ECU start-up and shut-down phases where fast reading/writing of data is required.

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-4"></span>[2] Specification of NVRAM Manager

<span id="page-10-5"></span>[3] Specification of ECU State Manager

<span id="page-10-7"></span>[5] Specification of Default Error Tracer

<span id="page-10-9"></span>[7] Layered Software Architecture

<span id="page-10-10"></span>[8] Specification of MCU Driver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_MCUDriver

AUTOSAR\_CP\_SWS\_SPIHandlerDriver

<span id="page-10-12"></span>[10] Specification of Memory Abstraction Interface

AUTOSAR\_CP\_RS\_EEPROMDriver

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

General], which is also valid for EEPROM Driver.

quired specification for EEPROM Driver.

<span id="page-10-11"></span>[9] Specification of SPI Handler/Driver

<span id="page-10-13"></span>[11] Requirements on EEPROM Driver

<span id="page-10-15"></span>[13] General Requirements on SPAL

<span id="page-10-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-10-8"></span>[6] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

AUTOSAR provides a General Specification on Basic Software modules [\[6,](#page-10-8) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-10-14"></span>[12] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

<span id="page-10-6"></span>[4] Specification of Diagnostic Event Manager

<span id="page-10-1"></span>**3.1 Input documents**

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

12 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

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

the interrupt service routines shall be placed in Eep\_Irq.c.c

types depend on Memory Interface (MemIf) module [\[10\]](#page-10-12).

These are part of the Microcontroller Abstraction Layer (see [\[7\]](#page-10-9)).

**[SWS\_Eep\_00082]** dThe source code of external EEPROM drivers shall be indepen-

The internal EEPROM may depend on the system clock, prescaler(s) and PLL. Thus, changes of the system clock (e.g. PLL on – PLL off) may also affect the clock settings of the EEPROM hardware. Module EEPROM Driver do not take care of setting the registers which configure the clock, prescaler(s) and PLL in its init function. This has

A driver for an external EEPROM depends on the API and capabilities of the used

EEPROM driver is part of Memory Abstraction Architecture and for this reason some

**[SWS\_Eep\_00228]** dIf the module implementation uses custom interrupt processing,

13 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

There are two classes of EEPROM drivers:

dent of the microcontroller platform.c

to be done by the MCU module [\[8\]](#page-10-10).

<span id="page-12-1"></span>**5.1 File structure**

1. EEPROM drivers for onchip EEPROM.

[\[SWS\\_Eep\\_00004\]](#page-32-3)

[\[SWS\\_Eep\\_00018\]](#page-22-2)

[\[SWS\\_Eep\\_00255\]](#page-18-4)

[\[SWS\\_Eep\\_00138\]](#page-30-4)

[\[SWS\\_Eep\\_00033\]](#page-22-4)

[\[SWS\\_Eep\\_00138\]](#page-30-4)

[\[SWS\\_Eep\\_00255\]](#page-18-4)

[\[SWS\\_Eep\\_00094\]](#page-65-1)

[\[SWS\\_Eep\\_00095\]](#page-66-4)

[\[SWS\\_Eep\\_00256\]](#page-16-3)

[\[SWS\\_Eep\\_00256\]](#page-16-3)

[\[SWS\\_Eep\\_00016\]](#page-21-2) [\[SWS\\_Eep\\_00017\]](#page-21-3)

[\[SWS\\_Eep\\_00249\]](#page-19-3) [\[SWS\\_Eep\\_00250\]](#page-20-1) [\[SWS\\_Eep\\_00252\]](#page-20-2) [\[SWS\\_Eep\\_00253\]](#page-21-4) [\[SWS\\_Eep\\_00254\]](#page-21-5) [\[SWS\\_Eep\\_00255\]](#page-18-4)

[\[SWS\\_Eep\\_00247\]](#page-18-0) [\[SWS\\_Eep\\_00248\]](#page-19-2) [\[SWS\\_Eep\\_00249\]](#page-19-3) [\[SWS\\_Eep\\_00250\]](#page-20-1) [\[SWS\\_Eep\\_00252\]](#page-20-2) [\[SWS\\_Eep\\_00253\]](#page-21-4) [\[SWS\\_Eep\\_00254\]](#page-21-5) [\[SWS\\_Eep\\_00255\]](#page-18-4)

[\[SWS\\_Eep\\_00201\]](#page-23-4) [\[SWS\\_Eep\\_00202\]](#page-23-5) [\[SWS\\_Eep\\_00203\]](#page-23-6) [\[SWS\\_Eep\\_00247\]](#page-18-0) [\[SWS\\_Eep\\_00248\]](#page-19-2) [\[SWS\\_Eep\\_00249\]](#page-19-3) [\[SWS\\_Eep\\_00250\]](#page-20-1) [\[SWS\\_Eep\\_00252\]](#page-20-2) [\[SWS\\_Eep\\_00253\]](#page-21-4) [\[SWS\\_Eep\\_00254\]](#page-21-5)

[\[SWS\\_Eep\\_00248\]](#page-19-2) [\[SWS\\_Eep\\_00249\]](#page-19-3) [\[SWS\\_Eep\\_00250\]](#page-20-1) [\[SWS\\_Eep\\_00252\]](#page-20-2) [\[SWS\\_Eep\\_00253\]](#page-21-4) [\[SWS\\_Eep\\_00254\]](#page-21-5)

[\[SWS\\_Eep\\_00094\]](#page-65-1) [\[SWS\\_Eep\\_00095\]](#page-66-4)

[\[SWS\\_Eep\\_00009\]](#page-34-0) [\[SWS\\_Eep\\_00013\]](#page-34-1)

[\[SWS\\_Eep\\_00014\]](#page-35-1) [\[SWS\\_Eep\\_00015\]](#page-35-2) [\[SWS\\_Eep\\_00063\]](#page-27-0) [\[SWS\\_Eep\\_00090\]](#page-27-1)

[\[SWS\\_Eep\\_00019\]](#page-36-1) [\[SWS\\_Eep\\_00020\]](#page-36-2) [\[SWS\\_Eep\\_00070\]](#page-28-1) [\[SWS\\_Eep\\_00072\]](#page-28-2)

<span id="page-13-0"></span>**6 Requirements Tracing**

Uptracing to requirements in [\[11\]](#page-10-13), [\[12\]](#page-10-14), [\[13\]](#page-10-15).

<span id="page-13-14"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-6"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-13-12"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-13-13"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-13-15"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique

linking

<span id="page-13-17"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-13-1"></span>**[SRS\_Eep\_00087]** The EEPROM driver shall provide an

<span id="page-13-2"></span>**[SRS\_Eep\_00088]** The EEPROM driver shall provide an

<span id="page-13-10"></span>**[SRS\_Eep\_00089]** The EEPROM driver shall provide an

<span id="page-13-16"></span>**[SRS\_BSW\_00398]** The link-time configuration is

within the module

<span id="page-13-9"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

information

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

strictly separate error and status

<span id="page-13-11"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Eep\\_00138\]](#page-30-4)

standard return type shall be defined

achieved on object code basis in the stage after compiling and before

asynchronous read function

asynchronous write function

asynchronous erase function

Modules shall not return specific development error codes via the API

a module specific types

<span id="page-13-5"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Eep\\_00247\]](#page-18-0) [\[SWS\\_Eep\\_00248\]](#page-19-2)

<span id="page-13-3"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Eep\\_00000\]](#page-17-6) [\[SWS\\_Eep\\_00200\]](#page-22-3)

<span id="page-13-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Eep\\_00000\]](#page-17-6) [\[SWS\\_Eep\\_00247\]](#page-18-0)

<span id="page-13-8"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Eep\\_00006\]](#page-32-4) [\[SWS\\_Eep\\_00033\]](#page-22-4)

5

14 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

parameters for validity

[\[SWS\\_Eep\\_00021\]](#page-39-1) [\[SWS\\_Eep\\_00027\]](#page-39-2) [\[SWS\\_Eep\\_00028\]](#page-39-0) [\[SWS\\_Eep\\_00215\]](#page-38-2)

[\[SWS\\_Eep\\_00060\]](#page-27-2) [\[SWS\\_Eep\\_00064\]](#page-28-3)

[\[SWS\\_Eep\\_00063\]](#page-27-0) [\[SWS\\_Eep\\_00070\]](#page-28-1) [\[SWS\\_Eep\\_00072\]](#page-28-2) [\[SWS\\_Eep\\_00090\]](#page-27-1)

[\[SWS\\_Eep\\_00033\]](#page-22-4) [\[SWS\\_Eep\\_00036\]](#page-16-4)

[\[SWS\\_Eep\\_00030\]](#page-42-2) [\[SWS\\_Eep\\_00032\]](#page-43-0)

[\[SWS\\_Eep\\_00051\]](#page-25-1) [\[SWS\\_Eep\\_00054\]](#page-25-2) [\[SWS\\_Eep\\_00057\]](#page-26-2) [\[SWS\\_Eep\\_00069\]](#page-28-4)

[\[SWS\\_Eep\\_00054\]](#page-25-2) [\[SWS\\_Eep\\_00055\]](#page-24-0)

[\[SWS\\_Eep\\_00025\]](#page-37-1) [\[SWS\\_Eep\\_00026\]](#page-38-3)

[\[SWS\\_Eep\\_00052\]](#page-24-2) [\[SWS\\_Eep\\_00053\]](#page-24-3) [\[SWS\\_Eep\\_00055\]](#page-24-0) [\[SWS\\_Eep\\_00073\]](#page-24-1)

[\[SWS\\_Eep\\_00042\]](#page-33-2) [\[SWS\\_Eep\\_00130\]](#page-25-3)

[\[SWS\\_Eep\\_00051\]](#page-25-1) [\[SWS\\_Eep\\_00052\]](#page-24-2)

[\[SWS\\_Eep\\_00024\]](#page-41-1) [\[SWS\\_Eep\\_00029\]](#page-40-2) [\[SWS\\_Eep\\_00045\]](#page-46-2) [\[SWS\\_Eep\\_00046\]](#page-46-3)

[\[SWS\\_Eep\\_00216\]](#page-39-3)

[\[SWS\\_Eep\\_00029\]](#page-40-2)

[\[SWS\\_Eep\\_00088\]](#page-16-5)

[\[SWS\\_Eep\\_00073\]](#page-24-1)

[\[SWS\\_Eep\\_00256\]](#page-16-3)

[\[SWS\\_Eep\\_00132\]](#page-25-4)

[\[SWS\\_Eep\\_00053\]](#page-24-3)

[\[SWS\\_Eep\\_00049\]](#page-45-2)

[\[SWS\\_Eep\\_00004\]](#page-32-3)

[\[SWS\\_Eep\\_00033\]](#page-22-4)

4

**Requirement Description Satisfied by**

the job processing status

synchronous cancel function

synchronous function which returns

data if at least one data value of the affected erasable block is different from the data value to be written

EEPROM memory segmentation

function that has to be called for job

EEPROM driver shall process only as much data as the EEPROM hardware

for an external and internal EEPROM

processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured

asynchronous compare function

synchronous selection function

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

if the change of the operation mode leads to degradation of running

5

15 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured

SPI EEPROM device shall access the SPI depending on the current

only one job at the same time

<span id="page-14-12"></span>**[SRS\_Eep\_00090]** The EEPROM driver shall provide a

<span id="page-14-14"></span>**[SRS\_Eep\_00091]** The EEPROM driver shall provide a

<span id="page-14-9"></span>**[SRS\_Eep\_00092]** The EEPROM driver shall only write

<span id="page-14-10"></span>**[SRS\_Eep\_00094]** The EEPROM driver shall handle the

<span id="page-14-1"></span>**[SRS\_Eep\_00095]** The EEPROM driver shall handle

<span id="page-14-15"></span>**[SRS\_Eep\_12047]** The EEPROM driver shall provide a

<span id="page-14-8"></span>**[SRS\_Eep\_12050]** The job processing function of the

processing

can handle

maximum block size

EEPROM mode

default block size

drivers and handlers

interface for initialization

<span id="page-14-0"></span>**[SRS\_Eep\_12051]** The same requirements shall apply

driver

<span id="page-14-6"></span>**[SRS\_Eep\_12072]** In fast mode, one cycle of the job

<span id="page-14-2"></span>**[SRS\_Eep\_12091]** The EEPROM driver shall provide an

<span id="page-14-5"></span>**[SRS\_Eep\_12124]** The EEPROM driver for an external

<span id="page-14-7"></span>**[SRS\_Eep\_12156]** The EEPROM driver shall provide a

<span id="page-14-4"></span>**[SRS\_Eep\_12157]** In normal mode, one cycle of the job

<span id="page-14-13"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-14-16"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-14-11"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-14-3"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

4

**Table 6.1: Requirements Tracing**

16 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[\[SWS\\_Eep\\_00037\]](#page-16-6)

[\[SWS\\_Eep\\_00016\]](#page-21-2) [\[SWS\\_Eep\\_00017\]](#page-21-3) [\[SWS\\_Eep\\_00018\]](#page-22-2) [\[SWS\\_Eep\\_00033\]](#page-22-4)

**Requirement Description Satisfied by**

capabilities shall use application

specific behavior after a development

<span id="page-15-0"></span>**[SRS\_SPAL\_12075]** All drivers with random streaming

buffers

error detection

<span id="page-15-1"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

<span id="page-16-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_Eep\\_12051](#page-14-0)

*Upstream requirements:* [SRS\\_Eep\\_00095](#page-14-1)

development, see [\[SWS\\_Eep\\_00033\]](#page-22-4).

*Upstream requirements:* [SRS\\_SPAL\\_12075](#page-15-0)

pointers as being just byte-aligned.c

<span id="page-16-2"></span>**7.2 Error Classification**

dThe Eep SWS shall be valid both for internal and external EEPROMs.

time. During job processing, the Eep module shall accept no other job.c

The Eep SWS defines asynchronous services for EEPROM operations (read/write/

dThe Eep module shall not buffer jobs. The Eep module shall accept only one job at a

Note: when running in production mode it is assumed that the Eep user will never issue jobs concurrently; therefore error handling for this requirement is restricted to

dThe Eep module shall not buffer data to be read or written. The Eep module shall use

dEep driver shall handle data buffer alignment internally. Instead of imposing any requirements on a RAM buffers' alignments (as they are uint8\*) it shall handle passed

This section describes how the Eep module has to manage the several error classes

The general requirements document of AUTOSAR [\[12\]](#page-10-14) specifies that all basic software

17 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

modules must distinguish (according to the product life cycle) 3 error types:

application data buffers that are referenced by a pointer passed via the API.c

*Upstream requirements:* [SRS\\_Eep\\_00087,](#page-13-1) [SRS\\_Eep\\_00088,](#page-13-2) [SRS\\_Eep\\_12091](#page-14-2)

that may occur during the life cycle of this basic software.

<span id="page-16-1"></span>**7.1 General behavior**

<span id="page-16-5"></span>**[SWS\_Eep\_00088]**

erase/compare).c

<span id="page-16-4"></span>**[SWS\_Eep\_00036]**

<span id="page-16-6"></span>**[SWS\_Eep\_00037]**

<span id="page-16-3"></span>**[SWS\_Eep\_00256]**

• Development errors: These errors should be detected and fixed during develop-

• Runtime errors: These errors are software exceptions that may occur in the pro-

• Production errors: These errors are hardware errors and software exceptions that cannot be avoided and are expected to occur in the production (i.e. series) code.

ment phase. In most cases, these errors are software errors.

<span id="page-17-6"></span>**[SWS\_Eep\_00000] Definiton of development errors in module Eep**

**[SWS\_Eep\_00251] Definiton of runtime errors in module Eep** d

<span id="page-17-10"></span><span id="page-17-9"></span><span id="page-17-8"></span><span id="page-17-7"></span>*Type of error Related error code Error value* Invalid configuration set selection EEP\_E\_INIT\_FAILED 0x10 Invalid configuration set selection EEP\_E\_PARAM\_ADDRESS 0x11 Invalid configuration set selection EEP\_E\_PARAM\_DATA 0x12 Invalid configuration set selection EEP\_E\_PARAM\_LENGTH 0x13 API service called without module initialization EEP\_E\_UNINIT 0x20 API service called with a NULL pointer EEP\_E\_PARAM\_POINTER 0x23

<span id="page-17-1"></span><span id="page-17-0"></span>*Type of error Related error code Error value* API service called while driver still busy EEP\_E\_BUSY 0x21 Timeout exceeded EEP\_E\_TIMEOUT 0x22

18 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385](#page-13-4)

duction (i.e. series) code, due to software real time

<span id="page-17-3"></span>**7.2.1 Development Errors**

<span id="page-17-4"></span>**7.2.2 Runtime Errors**

<span id="page-17-5"></span>**7.2.3 Production Errors**

There are no production errors.

d

<span id="page-17-2"></span>c

c

<span id="page-18-2"></span>**7.2.4 Extended Production Errors**

*Error Name:* EEP\_E\_ERASE\_FAILED *Short Description:* EEPROM erase failed (HW)

N/A

*Monitor Frequency:* Implementation specific

[00331](#page-13-6)

[00331](#page-13-6)

when the Eeprom erase function was executed successfully.c

when the Eeprom erase function failed.c

*Long Description:* The Eeprom module reports this error when EEPROM erase job

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_ERASE\\_FAILED](#page-18-1) shall be reported with FAILED

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_ERASE\\_FAILED](#page-18-1) shall be reported with PASSED

19 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

Fail EEPROM erase job failed (see [\[SWS\\_Eep\\_00255\]](#page-18-4)).

<span id="page-18-1"></span>[\[SWS\\_Eep\\_00247\]](#page-18-0)).

Pass EEPROM erase job finished successfully (see

fails due to a hardware error.

<span id="page-18-3"></span>**7.2.4.1 EEP\_E\_ERASE\_FAILED**

<span id="page-18-5"></span>**[SWS\_Eep\_00242]** d

*Detection Criteria:*

<span id="page-18-4"></span>**[SWS\_Eep\_00255]**

<span id="page-18-0"></span>**[SWS\_Eep\_00247]**

*Time Required:* N/A

*Secondary Parameters:*

c

<span id="page-19-0"></span>**7.2.4.2 EEP\_E\_WRITE\_FAILED**

*Error Name:* EEP\_E\_WRITE\_FAILED *Short Description:* EEPROM write failed (HW)

N/A

*Monitor Frequency:* Implementation specific

[00331](#page-13-6)

[00331](#page-13-6)

*Error Name:* EEP\_E\_READ\_FAILED *Short Description:* EEPROM read failed (HW)

when the Eeprom write function was executed successfully.c

when the Eeprom write function failedc

<span id="page-19-1"></span>**7.2.4.3 EEP\_E\_READ\_FAILED**

*Long Description:* The Eeprom module reports this error when EEPROM write job

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_WRITE\\_FAILED](#page-19-4) shall be reported with FAILED

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_WRITE\\_FAILED](#page-19-4) shall be reported with PASSED

*Long Description:* The Eeprom module reports this error when EEPROM read job

<span id="page-19-5"></span>5

20 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

fails due to a hardware error.

Fail EEPROM write job failed (see [\[SWS\\_Eep\\_00249\]](#page-19-3)).

<span id="page-19-4"></span>[\[SWS\\_Eep\\_00248\]](#page-19-2)).

Pass EEPROM write job finished successfully (see

fails due to a hardware error.

**[SWS\_Eep\_00243]** d

*Detection Criteria:*

<span id="page-19-3"></span>**[SWS\_Eep\_00249]**

<span id="page-19-2"></span>**[SWS\_Eep\_00248]**

<span id="page-19-6"></span>**[SWS\_Eep\_00244]** d

*Time Required:* N/A

*Secondary Parameters:*

c

4

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_READ\\_FAILED](#page-19-5) shall be reported with FAILED

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_READ\\_FAILED](#page-19-5) shall be reported with PASSED

*Long Description:* The Eeprom module reports this error when EEPROM compare job fails due to a hardware error.

5

21 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

Fail EEPROM compare job failed (see [\[SWS\\_Eep\\_00253\]](#page-21-4)).

<span id="page-20-3"></span>[\[SWS\\_Eep\\_00254\]](#page-21-5)).

Pass EEPROM compare job finished successfully (see

N/A

*Monitor Frequency:* Implementation specific

[00331](#page-13-6)

[00331](#page-13-6)

*Error Name:* EEP\_E\_COMPARE\_FAILED *Short Description:* EEPROM compare failed (HW)

N/A

when the Eeprom read function was executed successfully.c

when the Eeprom read function failed.c

<span id="page-20-0"></span>**7.2.4.4 EEP\_E\_COMPARE\_FAILED**

*Detection Criteria:*

<span id="page-20-1"></span>**[SWS\_Eep\_00250]**

<span id="page-20-2"></span>**[SWS\_Eep\_00252]**

**[SWS\_Eep\_00245]** d

*Detection Criteria:*

*Time Required:* N/A

*Secondary Parameters:*

*Time Required:* N/A

*Secondary Parameters:*

c

Fail EEPROM read job failed (see [\[SWS\\_Eep\\_00250\]](#page-20-1)).

[\[SWS\\_Eep\\_00252\]](#page-20-2)).

Pass EEPROM read job finished successfully (see

4

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_COMPARE\\_FAILED](#page-20-3) shall be reported with FAILED

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-3) [SRS\\_BSW\\_00385,](#page-13-4) [SRS\\_BSW\\_00327,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6)

dThe production error code [EEP\\_E\\_COMPARE\\_FAILED](#page-20-3) shall be reported with PASSED

dIf development error detection for the module Eep is enabled: the functions [Eep\\_Read\(\)](#page-33-3), [Eep\\_Write\(\)](#page-35-3), [Eep\\_Compare\(\)](#page-37-2) and [Eep\\_Erase\(\)](#page-36-3) shall check that DataBufferPtr is not NULL. If DataBufferPtr is NULL, they shall raise development error [EEP\\_E\\_PARAM\\_DATA](#page-17-7), otherwise (if no development error detection is

dIf development error detection for the module Eep is enabled: the functions [Eep\\_Read](#page-33-3) [\(\)](#page-33-3), [Eep\\_Write\(\)](#page-35-3), [Eep\\_Compare\(\)](#page-37-2) and [Eep\\_Erase\(\)](#page-36-3) shall check that EepromAddress is valid. If EepromAddress is not within the valid EEPROM address range they shall raise development error [EEP\\_E\\_PARAM\\_ADDRESS](#page-17-8), otherwise (if no development

22 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

*Monitor Frequency:* Implementation specific

[00331](#page-13-6)

[00331](#page-13-6)

when the Eeprom compare function was executed successfully.c

For details refer to the chapter 7.3 "Error Detection" in [\[6\]](#page-10-8).

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-7) [SRS\\_SPAL\\_12448](#page-15-1)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-7) [SRS\\_SPAL\\_12448](#page-15-1)

error detection is enabled) it shall return with E\_NOT\_OK.c

when the Eeprom compare function failed.c

c

<span id="page-21-4"></span>**[SWS\_Eep\_00253]**

<span id="page-21-5"></span>**[SWS\_Eep\_00254]**

<span id="page-21-0"></span>**7.3 Error detection**

<span id="page-21-2"></span>**[SWS\_Eep\_00016]**

<span id="page-21-3"></span>**[SWS\_Eep\_00017]**

<span id="page-21-1"></span>**7.3.1 API parameter checking**

enabled) it shall return with E\_NOT\_OK.c

<span id="page-22-2"></span>**[SWS\_Eep\_00018]**

• Min.: 1

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-7) [SRS\\_SPAL\\_12448](#page-15-1)

error detection is enabled) it shall return with E\_NOT\_OK.c

[12448,](#page-15-1) [SRS\\_Eep\\_00095](#page-14-1)

EEPROM state is not MEMIF\_IDLE , the called function shall

<span id="page-22-1"></span>**7.3.3 EEPROM job encounters Hardware Failure**

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-3)

• Max.: [EepSize](#page-61-1) - EepromAddress

<span id="page-22-0"></span>**7.3.2 EEPROM state checking**

has no return value).

<span id="page-22-3"></span>**[SWS\_Eep\_00200]**

ROM erase function failed.c

c

<span id="page-22-4"></span>**[SWS\_Eep\_00033]**

dIf development error detection for the module Eep is enabled: the functions [Eep\\_-](#page-33-3) [Read\(\)](#page-33-3), [Eep\\_Write\(\)](#page-35-3), [Eep\\_Compare\(\)](#page-37-2) and [Eep\\_Erase\(\)](#page-36-3) shall check that the

If the parameter Length is not within the specified minimum and maximum values, they shall raise development error [EEP\\_E\\_PARAM\\_LENGTH](#page-17-9), otherwise (if no development

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-13-8) [SRS\\_BSW\\_00369,](#page-13-9) [SRS\\_SPAL\\_12064,](#page-14-3) [SRS\\_SPAL\\_-](#page-15-1)

dThe functions [Eep\\_SetMode\(\)](#page-33-4), [Eep\\_Read\(\)](#page-33-3), [Eep\\_Write\(\)](#page-35-3), [Eep\\_Compare\(\)](#page-37-2) and [Eep\\_Erase\(\)](#page-36-3) shall check the EEPROM state for being MEMIF\_IDLE. If the

• raise the development error [EEP\\_E\\_UNINIT](#page-17-10) if the module has not been initialized

• reject the service with E\_NOT\_OK (except [Eep\\_SetMode\(\)](#page-33-4) because this service

dThe production error code [EEP\\_E\\_ERASE\\_FAILED](#page-18-1) shall be reported when the EEP-

23 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

yet and if development error detection for the module Eep is enabled

• raise the runtime error [EEP\\_E\\_BUSY](#page-17-1) according to the EEPROM state

parameter Length is within the specified minimum and maximum values:

<span id="page-23-4"></span>**[SWS\_Eep\_00201]**

<span id="page-23-5"></span>**[SWS\_Eep\_00202]**

<span id="page-23-6"></span>**[SWS\_Eep\_00203]**

ROM write function failed.c

ROM read function failed.c

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-3)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-3)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-3)

EEPROM compare function failed.c

<span id="page-23-1"></span>**7.3.4 Timeout Supervision**

<span id="page-23-2"></span>**7.4 Error notification**

[\[ECUC\\_Eep\\_00163\]](#page-54-1)).c

processing function.c

Hint:

dThe production error code [EEP\\_E\\_WRITE\\_FAILED](#page-19-4) shall be reported when the EEP-

dThe production error code [EEP\\_E\\_READ\\_FAILED](#page-19-5) shall be reported when the EEP-

dThe production error code [EEP\\_E\\_COMPARE\\_FAILED](#page-20-3) shall be reported when the

**[SWS\_Eep\_00234]** dThe runtime error code [EEP\\_E\\_TIMEOUT](#page-17-0) shall be reported when

<span id="page-23-0"></span>**[SWS\_Eep\_00128]** dThe Eep module shall allow to be configured for interrupt or polling controlled job processing (if this is supported by the EEP-ROM hardware) through the configuration parameter [EepUseInterrupts](#page-54-0) (see

**[SWS\_Eep\_00129]** dIf interrupt controlled job processing is supported and enabled, the external interrupt service routine located in Eep\_Irq.c shall call an additional job

24 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

the timeout supervision of a read, write, erase or compare job failed.c

For details refer to the chapter 7.2 "Error classification" in [\[6\]](#page-10-8).

<span id="page-23-3"></span>**7.5 Processing of jobs - general requirements**

The function [Eep\\_MainFunction](#page-42-1) is still required for processing of jobs without hardware interrupt support (e.g. for read and compare jobs) and for timeout supervision.

**[SWS\_Eep\_00246]** dIf the underlying EEPROM technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function [Eep\\_Main-](#page-42-1)[Function](#page-42-1) shall internally compensate for this missing alignment, that is the function [Eep\\_MainFunction](#page-42-1) shall provide byte-wise read access to the flash memory, regard-

**Additional general requirements only applicable for SPI EEPROM drivers:**

**[SWS\_Eep\_00056]** dFor an Eep module driving an external EEPROM through SPI: If the SPI access fails, the Eep module shall behave as specified in [\[SWS\\_Eep\\_00068\]](#page-26-0).c

dFor an Eep module driving an external EEPROM through SPI: In normal EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels

dFor an Eep module driving an external EEPROM through SPI: The Eep's configuration shall be such that the value of the configuration parameter [EepNormalReadBlock-](#page-60-0)

dFor an Eep module driving an external EEPROM through SPI: In fast EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels that are

dFor an Eep module driving an external EEPROM through SPI: The Eep's configuration shall be such that the value of the configuration parameter [EepFastReadBlockSize](#page-58-0)

25 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[Size](#page-60-0) fits to the number of bytes that are readable in normal SPI mode.c

less of any alignment restrictions imposed by the Hardware.c

*Upstream requirements:* [SRS\\_Eep\\_12157,](#page-14-4) [SRS\\_Eep\\_12124](#page-14-5)

*Upstream requirements:* [SRS\\_Eep\\_12157,](#page-14-4) [SRS\\_Eep\\_12124](#page-14-5)

*Upstream requirements:* [SRS\\_Eep\\_12072,](#page-14-6) [SRS\\_Eep\\_12124](#page-14-5)

*Upstream requirements:* [SRS\\_Eep\\_12072,](#page-14-6) [SRS\\_Eep\\_12124](#page-14-5)

fits to the number of bytes that are readable in burst SPI mode.c

configured for burst access to the SPI EEPROM.c

that are configured for normal access to the SPI EEPROM.c

<span id="page-24-2"></span>**[SWS\_Eep\_00052]**

<span id="page-24-3"></span>**[SWS\_Eep\_00053]**

<span id="page-24-0"></span>**[SWS\_Eep\_00055]**

<span id="page-24-1"></span>**[SWS\_Eep\_00073]**

<span id="page-25-0"></span>**7.6 Processing of read jobs**

*Upstream requirements:* [SRS\\_Eep\\_12156](#page-14-7)

*Upstream requirements:* [SRS\\_Eep\\_12156](#page-14-7)

• [EepNormalReadBlockSize](#page-60-0) = 4

• Resulting read pattern: 4-4-4-4-4-1

• [EepFastReadBlockSize](#page-58-0) = 32

• Number of bytes to read: 110

• Number of bytes to read: 21

dThe Eep module shall provide two different read modes:

*Upstream requirements:* [SRS\\_Eep\\_12157,](#page-14-4) [SRS\\_Eep\\_12050](#page-14-8)

• Required number of job processing cycles: 6

*Upstream requirements:* [SRS\\_Eep\\_12072,](#page-14-6) [SRS\\_Eep\\_12050](#page-14-8)

• Required number of job processing cycles: 4

dFor an Eep module driving an external EEPROM: in case the external EEPROM does not support the burst mode, the Eep module shall accept a selection of fast read mode,

dIn normal EEPROM mode, the Eep module shall read within one job processing cycle

dIn fast EEPROM mode, the Eep module shall read within one job processing cycle a

26 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

number of bytes specified by the parameter [EepFastReadBlockSize](#page-58-0).c

but shall behave the same as in normal mode (don't care of mode parameter).c

a number of bytes specified by the parameter [EepNormalReadBlockSize](#page-60-0).c

<span id="page-25-3"></span>**[SWS\_Eep\_00130]**

• normal mode

• fast mode

<span id="page-25-4"></span>**[SWS\_Eep\_00132]**

<span id="page-25-1"></span>**[SWS\_Eep\_00051]**

<span id="page-25-2"></span>**[SWS\_Eep\_00054]**

Example:

Example:

c

• Resulting read pattern: 32-32-32-14

parameter [EepJobEndNotification](#page-59-0).c

<span id="page-26-1"></span>**7.7 Processing of write jobs**

*Upstream requirements:* [SRS\\_Eep\\_12050](#page-14-8)

<span id="page-26-2"></span>**[SWS\_Eep\_00057]**

• normal mode

• fast mode

mode parameter).c

Example:

ter [EepNormalWriteBlockSize](#page-60-1).c

• [EepNormalWriteBlockSize](#page-60-1) = 1

one step.c

c

**[SWS\_Eep\_00058]** dWhen a read job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_- OK. If configured, the Eep module shall call the notification defined in the configuration

<span id="page-26-0"></span>**[SWS\_Eep\_00068]** dWhen an error is detected during read job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-59-1).c

dThe Eep module shall only write (and erase) as many bytes to the EEPROM as sup-

For internal EEPROMs, usually 1 data word can be written per time. Some external EEPROMs provide a RAM buffer (e.g. page buffer) that allows writing many bytes in

**[SWS\_Eep\_00134]** dFor the case of an Eep module driving an external EEPROM: if the external EEPROMs does not provide burst mode, the Eep module shall accept a selection of fast mode, but shall behave the same as in normal mode (don't care of

**[SWS\_Eep\_00097]** dIn normal EEPROM mode, the Eep module shall write (and erase) within one job processing cycle a number of bytes specified by the parame-

27 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**[SWS\_Eep\_00133]** dThe Eep module shall provide two different write modes:

ported by the EEPROM hardware within one job processing cycle.

• Number of bytes to write: 4

[FastWriteBlockSize](#page-58-1).c

<span id="page-27-2"></span>**[SWS\_Eep\_00060]**

<span id="page-27-0"></span>**[SWS\_Eep\_00063]**

<span id="page-27-1"></span>**[SWS\_Eep\_00090]**

Example:

• Resulting write pattern: 1-1-1-1

• [EepFastWriteBlockSize](#page-58-1) = 16

• Resulting write pattern: 16-16-16-7

*Upstream requirements:* [SRS\\_Eep\\_00092](#page-14-9)

erasable and/or writeable data units.c

• Number of bytes to write: 55

• Required number of job processing cycles: 4

• Required number of job processing cycles: 4

**[SWS\_Eep\_00098]** dIn fast EEPROM mode, the Eep module shall write (and erase) within one job processing cycle a number of bytes specified by the parameter [Eep-](#page-58-1)

dIf the value to be written to an EEPROM cell is already contained in the EEPROM cell, the Eep module should[1](#page-27-3) skip the programming of that cell if it is configured to do

**[SWS\_Eep\_00059]** dThe Eep module shall erase an EEPROM cell before writing to it

dThe Eep module shall preserve data of affected EEPROM cells by performing read – modify – write operations, if the number of bytes to be written are smaller than the

dThe Eep module shall preserve data of affected EEPROM cells by performing read – modify – write operations, if the given parameters (EepromAddress and Length) do

<span id="page-27-3"></span><sup>1</sup>This feature is not mandatory but it depends on the EEPROM hardware manufacturer specification.

28 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

so through the configuration parameter [EepWriteCycleReduction](#page-55-0).c

if this is not done automatically by the EEPROM hardware.c

*Upstream requirements:* [SRS\\_Eep\\_00088,](#page-13-2) [SRS\\_Eep\\_00094](#page-14-10)

*Upstream requirements:* [SRS\\_Eep\\_00088,](#page-13-2) [SRS\\_Eep\\_00094](#page-14-10)

not align with the erasable/writeable data units.c

<span id="page-28-3"></span>**[SWS\_Eep\_00064]**

*Upstream requirements:* [SRS\\_Eep\\_00092](#page-14-9)

writing a data block as small as possible.c

parameter [EepJobEndNotification](#page-59-0).c

<span id="page-28-0"></span>**7.8 Processing of erase jobs**

*Upstream requirements:* [SRS\\_Eep\\_12050](#page-14-8)

EEPROM hardware within one job processing cycle.c

*Upstream requirements:* [SRS\\_Eep\\_00089,](#page-13-10) [SRS\\_Eep\\_00094](#page-14-10)

*Upstream requirements:* [SRS\\_Eep\\_00089,](#page-13-10) [SRS\\_Eep\\_00094](#page-14-10)

Length) do not align with the erasable data units.c

<span id="page-28-4"></span>**[SWS\_Eep\_00069]**

<span id="page-28-1"></span>**[SWS\_Eep\_00070]**

erasable blocks.c

<span id="page-28-2"></span>**[SWS\_Eep\_00072]**

dThe Eep module shall keep the number of read – modify – write operations during

**[SWS\_Eep\_00219]** dWhen a write job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_- OK. If configured, the Eep module shall call the notification defined in the configuration

**[SWS\_Eep\_00222]** dWhen an error is detected during write job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-59-1).c

Note: The verification of data written to EEPROM is not done within the write job processing function. If this is required for a data block, the compare function has to be called after the write job has been finished. This optimizes write speed, because data verification (read back and comparing data after writing) is only done where required.

dThe Eep module shall erase only as many bytes to the EEPROM as supported by the

dThe Eep module shall use block erase commands if supported by the EEPROM hardware and if the given parameters (EepromAddress and Length) are aligned to

dThe Eep module shall preserve the contents of affected EEPROM cells by using read – modify – write operations, if the given erase parameters (EepromAddress and

29 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**[SWS\_Eep\_00220]** dWhen an erase job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_- OK. If configured, the Eep module shall call the notification defined in the configuration

**[SWS\_Eep\_00223]** dWhen an error is detected during erase job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-59-1).c

For processing of compare jobs, the following EEPROM mode related requirements are applicable: [\[SWS\\_Eep\\_00130\]](#page-25-3), [\[SWS\\_Eep\\_00132\]](#page-25-4), [\[SWS\\_Eep\\_00051\]](#page-25-1),

**[SWS\_Eep\_00221]** dWhen a compare job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_- JOB\_OK. If configured, the Eep module shall call the notification defined in the config-

**[SWS\_Eep\_00224]** dWhen an error is detected during compare job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter [EepJobErrorNotification](#page-59-1).c

**[SWS\_Eep\_00075]** dWhen it is detected during compare job processing that the compared data areas are not equal, the EEPROM driver shall abort the job, set the EEP-ROM state to MEMIF\_IDLE and the job result to MEMIF\_BLOCK\_INCONSISTENT. If configured, the callback function [Eep\\_JobErrorNotification](#page-47-0) shall be called.c

For processing of compare jobs, the following read job requirements are applicable: [\[SWS\\_Eep\\_00052\]](#page-24-2), [\[SWS\\_Eep\\_00053\]](#page-24-3), [\[SWS\\_Eep\\_00055\]](#page-24-0), [\[SWS\\_Eep\\_00073\]](#page-24-1).

30 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

parameter [EepJobEndNotification](#page-59-0).c

<span id="page-29-1"></span>**7.9 Processing of compare jobs**

uration parameter [EepJobEndNotification](#page-59-0).c

Requirements only applicable for SPI EEPROM drivers:

For details refer to the chapter 5.1.8 "Version Check" in [\[6\]](#page-10-8).

[\[SWS\\_Eep\\_00054\]](#page-25-2).

<span id="page-29-0"></span>**7.10 Version check**

<span id="page-30-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

<span id="page-30-4"></span>**[SWS\_Eep\_00138] Definition of imported datatypes of module Eep** *Upstream requirements:* [SRS\\_BSW\\_00335,](#page-13-11) [SRS\\_BSW\\_00357,](#page-13-12) [SRS\\_BSW\\_00377](#page-13-13)

Rte\_Dem\_Type.h Dem\_EventStatusType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

*Comment* The contents of the initialization data structure are EEPROM specific.

*Description* This is the type of the external data structure containing the initialization data for the EEPROM

31 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

MemIf MemIf.h MemIf\_JobResultType

<span id="page-30-6"></span>**[SWS\_Eep\_00225] Definition of datatype Eep\_ConfigType** d

<span id="page-30-5"></span>Implementation Specific *Type* –

driver.

<span id="page-30-1"></span>**8.1 Imported types**

<span id="page-30-2"></span>**8.2 Type definitions**

<span id="page-30-3"></span>**8.2.1 Eep\_ConfigType**

*Available via* Eep.h

*Name* Eep\_ConfigType *Kind* Structure

d

c

*Elements*

c

and EEPROM device.

Type because of arithmetic operations. Size depends on target platform and EEPROM

device.

<span id="page-31-0"></span>**8.2.2 Eep\_AddressType**

*Kind* Type *Derived from* uint

*Available via* Eep.h

EEPROM device.c

<span id="page-31-1"></span>**8.2.3 Eep\_LengthType**

*Kind* Type *Derived from* uint

*Available via* Eep.h

c

<span id="page-31-3"></span>*Name* Eep\_LengthType

c

*Name* Eep\_AddressType

<span id="page-31-2"></span>memory area.

to the address type [Eep\\_AddressType](#page-31-2) if necessary.c

<span id="page-31-5"></span>**[SWS\_Eep\_00227] Definition of datatype Eep\_LengthType** d

*Description* Specifies the number of bytes to read/write/erase/compare.

<span id="page-31-4"></span>**[SWS\_Eep\_00226] Definition of datatype Eep\_AddressType** d

*Range* 8 / 16 / 32 bits – Size depends on target platform

*Description* Used as address offset from the configured EEPROM base address to access a certain EEPROM

**[SWS\_Eep\_00113]** dThe type [Eep\\_AddressType](#page-31-2) shall have 0 as lower limit for each

**[SWS\_Eep\_00217]** dThe EEPROM module shall add a device specific base address

*Range* Same as Eep\_AddressType – Is the same type as Eep\_Address

32 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-32-1"></span>**8.3 Function definitions**

*Service Name* Eep\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

<span id="page-32-3"></span>**[SWS\_Eep\_00004]**

<span id="page-32-4"></span>**[SWS\_Eep\_00006]**

figured default mode.c

running operation.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Eep\_Init (

<span id="page-32-5"></span>)

*Description* Service for EEPROM initialization.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-8)

**[SWS\_Eep\_00143] Definition of API function Eep\_Init** d

*Parameters (in)* ConfigPtr Pointer to configuration set.

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-13-14) [SRS\\_SPAL\\_12057](#page-14-11)

of the structure referenced by the parameter [ConfigPtr](#page-32-5).c

<span id="page-32-0"></span>[const Eep\\_ConfigType\\*](#page-30-5) ConfigPtr

dThe function [Eep\\_Init](#page-32-0) shall initialize all EEPROM relevant registers with the values

dAfter having finished the module initialization, the function [Eep\\_Init](#page-32-0) shall set the

**[SWS\_Eep\_00044]** dThe function [Eep\\_Init](#page-32-0) shall set the EEPROM mode to the con-

**[SWS\_Eep\_00115]** dThe Eep's user shall not call the function [Eep\\_Init](#page-32-0) during a

33 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_OK.c

<span id="page-32-2"></span>**8.3.1 Eep\_Init**

MEMIF\_MODE\_FAST: Fast read access / SPI burst access.

<span id="page-33-0"></span>**8.3.2 Eep\_SetMode**

*Service Name* Eep\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Sets the mode.

*Upstream requirements:* [SRS\\_Eep\\_12156](#page-14-7)

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

<span id="page-33-2"></span>**[SWS\_Eep\_00042]**

[\[SWS\\_Eep\\_00033\]](#page-22-4).c

running operation.c

<span id="page-33-1"></span>**8.3.3 Eep\_Read**

*Service Name* Eep\_Read

*Service ID [hex]* 0x02

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType Eep\_Read (

)

parameter.

c

*Syntax* void Eep\_SetMode (

<span id="page-33-5"></span>)

<span id="page-33-6"></span>**[SWS\_Eep\_00144] Definition of API function Eep\_SetMode** d

<span id="page-33-4"></span>MemIf\_ModeType Mode

*Parameters (in)* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access.

dThe function [Eep\\_SetMode](#page-33-4) shall set the EEPROM operation mode to the given [Mode](#page-33-5)

The function [Eep\\_SetMode](#page-33-4) checks the EEPROM state according to requirement

**[SWS\_Eep\_00116]** dThe Eep's user shall not call the function [Eep\\_SetMode](#page-33-4) during a

5

34 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-33-7"></span>**[SWS\_Eep\_00145] Definition of API function Eep\_Read** d

uint8\* DataBufferPtr, [Eep\\_LengthType](#page-31-3) Length

<span id="page-33-3"></span>[Eep\\_AddressType](#page-31-2) EepromAddress,

4

Address

dThe function [Eep\\_Read](#page-33-3) shall copy the given parameters, initiate a read job, set the EEPROM status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING and re-

dThe Eep module shall execute the read job asynchronously within the Eep module's job processing function. During job processing the Eep module shall read a data block of size [Length](#page-34-2) from [EepromAddress](#page-34-3) + EEPROM base address to [\\*](#page-34-4)

The function [Eep\\_Read](#page-33-3) checks the API parameters according to requirements

The function [Eep\\_Read](#page-33-3) checks the EEPROM state according to requirement

**[SWS\_Eep\_00117]** dThe Eep's user shall only call [Eep\\_Read](#page-33-3) after the Eep module

**[SWS\_Eep\_00118]** dThe Eep's user shall not call the function [Eep\\_Read](#page-33-3) during a

35 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[\[SWS\\_Eep\\_00016\]](#page-21-2), [\[SWS\\_Eep\\_00017\]](#page-21-3), [\[SWS\\_Eep\\_00018\]](#page-22-2).

running Eep module job (read/write/erase/compare).c

*Parameters (out)* DataBufferPtr Pointer to destination data buffer in RAM *Return value* Std\_ReturnType E\_OK: read command has been accepted

<span id="page-34-3"></span>EepromAddress Address offset in EEPROM (will be added to the EEPROM base address). Min.: 0 Max.: EEP\_SIZE - 1

E\_NOT\_OK: read command has not been accepted

<span id="page-34-4"></span><span id="page-34-2"></span>Length Number of bytes to read Min.: 1 Max.: EEP\_SIZE - Eeprom

*Reentrancy* Non Reentrant

*Description* Reads from EEPROM.

*Upstream requirements:* [SRS\\_Eep\\_00087](#page-13-1)

*Upstream requirements:* [SRS\\_Eep\\_00087](#page-13-1)

*Parameters (inout)* None

*Available via* Eep.h

<span id="page-34-0"></span>**[SWS\_Eep\_00009]**

<span id="page-34-1"></span>**[SWS\_Eep\_00013]**

[DataBufferPtr](#page-34-4).

[\[SWS\\_Eep\\_00033\]](#page-22-4).c

has been been initialized.c

*Parameters (in)*

c

turn.c

<span id="page-35-0"></span>**8.3.4 Eep\_Write**

*Service Name* Eep\_Write

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eep.h

<span id="page-35-1"></span>**[SWS\_Eep\_00014]**

<span id="page-35-2"></span>**[SWS\_Eep\_00015]**

[\[SWS\\_Eep\\_00033\]](#page-22-4).c

*Description* Writes to EEPROM.

*Upstream requirements:* [SRS\\_Eep\\_00088](#page-13-2)

*Upstream requirements:* [SRS\\_Eep\\_00088](#page-13-2)

*Parameters (in)*

c

return.c

address.

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eep\_Write (

)

<span id="page-35-7"></span>**[SWS\_Eep\_00146] Definition of API function Eep\_Write** d

<span id="page-35-3"></span>[Eep\\_AddressType](#page-31-2) EepromAddress, const uint8\* DataBufferPtr, [Eep\\_LengthType](#page-31-3) Length

<span id="page-35-5"></span>DataBufferPtr Pointer to source data

*Return value* Std\_ReturnType E\_OK: write command has been accepted

Address

dThe function [Eep\\_Write](#page-35-3) shall copy the given parameters, initiate a write job, set the EEPROM status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING and

dThe Eep module shall execute the write job asynchronously within the Eep module's job processing function. During job processing the Eep module shall write a data block of size [Length](#page-35-4) from \*[DataBufferPtr](#page-35-5) to [EepromAddress](#page-35-6) + EEPROM base

The function [Eep\\_Write](#page-35-3) checks the API parameters according to requirements

The function [Eep\\_Write](#page-35-3) checks the EEPROM state according to requirement

36 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[\[SWS\\_Eep\\_00016\]](#page-21-2), [\[SWS\\_Eep\\_00017\]](#page-21-3), [\[SWS\\_Eep\\_00018\]](#page-22-2).

<span id="page-35-6"></span>EepromAddress Address offset in EEPROM (will be added to the EEPROM base address). Min.: 0 Max.: EEP\_SIZE - 1

<span id="page-35-4"></span>Length Number of bytes to write Min.: 1 Max.: EEP\_SIZE - Eeprom

This target address will be added to the EEPROM base address.

E\_NOT\_OK: write command has not been accepted

**[SWS\_Eep\_00119]** dThe Eep module's user shall only call the function [Eep\\_Write](#page-35-3)

**[SWS\_Eep\_00120]** dThe Eep module's user shall not call the function [Eep\\_Write](#page-35-3)

EepromAddress Start address in EEPROM Min.: 0 Max.: EEP\_SIZE - 1

Address

dThe function [Eep\\_Erase](#page-36-3) shall copy the given parameters, initiate an erase job, set the EEPROM status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING and

dThe Eep module shall execute the erase job asynchronously within the Eep module's job processing function. The Eep module shall erase an EEPROM block starting from

37 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-36-5"></span>Length Number of bytes to erase Min.: 1 Max.: EEP\_SIZE - Eeprom

<span id="page-36-4"></span>This address will be added to the EEPROM base address.

E\_NOT\_OK: erase command has not been accepted

after the Eep module has been initialized.c

<span id="page-36-0"></span>**8.3.5 Eep\_Erase**

*Service Name* Eep\_Erase

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eep.h

<span id="page-36-1"></span>**[SWS\_Eep\_00019]**

<span id="page-36-2"></span>**[SWS\_Eep\_00020]**

*Parameters (in)*

c

return.c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eep\_Erase (

*Description* Service for erasing EEPROM sections.

*Upstream requirements:* [SRS\\_Eep\\_00089](#page-13-10)

*Upstream requirements:* [SRS\\_Eep\\_00089](#page-13-10)

[EepromAddress](#page-36-4) + EEPROM base address of size [Length](#page-36-5).

)

during a running Eep module job (read/write/erase/compare).c

<span id="page-36-6"></span>**[SWS\_Eep\_00147] Definition of API function Eep\_Erase** d

[Eep\\_LengthType](#page-31-3) Length

<span id="page-36-3"></span>[Eep\\_AddressType](#page-31-2) EepromAddress,

*Return value* Std\_ReturnType E\_OK: erase command has been accepted

The function [Eep\\_Erase](#page-36-3) checks the API parameters according to requirements

The function [Eep\\_Erase](#page-36-3) checks the EEPROM state according to requirement

**[SWS\_Eep\_00121]** dThe Eep module's user shall only call the function [Eep\\_Erase](#page-36-3)

**[SWS\_Eep\_00122]** dThe Eep module's user shall not call the function [Eep\\_Erase](#page-36-3)

<span id="page-37-3"></span>EepromAddress Address offset in EEPROM (will be added to the EEPROM base address). Min.: 0 Max.: EEP\_SIZE - 1

<span id="page-37-4"></span>Length Number of bytes to compare Min.: 1 Max.: EEP\_SIZE - Eeprom

<span id="page-37-5"></span>DataBufferPtr Pointer to data buffer (compare data)

Address

dThe function [Eep\\_Compare](#page-37-2) shall copy the given parameters, initiate a compare job, set the EEPROM status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING

38 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

This target address will be added to the EEPROM base address.

E\_NOT\_OK: compare command has not been accepted

[\[SWS\\_Eep\\_00016\]](#page-21-2), [\[SWS\\_Eep\\_00017\]](#page-21-3), [\[SWS\\_Eep\\_00018\]](#page-22-2).

after the Eep module has been initialized.c

during a running Eep job (read/write/erase/compare).c

<span id="page-37-6"></span>**[SWS\_Eep\_00148] Definition of API function Eep\_Compare** d

<span id="page-37-2"></span>[Eep\\_AddressType](#page-31-2) EepromAddress, const uint8\* DataBufferPtr, [Eep\\_LengthType](#page-31-3) Length

*Return value* Std\_ReturnType E\_OK: compare command has been accepted

*Description* Compares a data block in EEPROM with an EEPROM block in the memory.

[\[SWS\\_Eep\\_00033\]](#page-22-4).c

<span id="page-37-0"></span>**8.3.6 Eep\_Compare**

*Service Name* Eep\_Compare

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eep.h

*Upstream requirements:* [SRS\\_Eep\\_12091](#page-14-2)

<span id="page-37-1"></span>**[SWS\_Eep\_00025]**

and return.c

*Parameters (in)*

c

*Syntax* Std\_ReturnType Eep\_Compare (

)

<span id="page-38-3"></span>**[SWS\_Eep\_00026]**

[\[SWS\\_Eep\\_00033\]](#page-22-4).c

<span id="page-38-1"></span>**8.3.7 Eep\_Cancel**

*Service Name* Eep\_Cancel

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

<span id="page-38-2"></span>**[SWS\_Eep\_00215]**

compare job.c

c

*Syntax* void Eep\_Cancel (

*Description* Cancels a running job.

*Upstream requirements:* [SRS\\_Eep\\_00090](#page-14-12)

<span id="page-38-0"></span>void )

*Upstream requirements:* [SRS\\_Eep\\_12091](#page-14-2)

after the Eep module has been initialized.c

during a running Eep job (read/write/erase/compare).c

**[SWS\_Eep\_00149] Definition of API function Eep\_Cancel** d

with the data block at \*[DataBufferPtr](#page-37-5) of the same length.

[\[SWS\\_Eep\\_00016\]](#page-21-2), [\[SWS\\_Eep\\_00017\]](#page-21-3), [\[SWS\\_Eep\\_00018\]](#page-22-2).

dThe Eep module shall execute the compare job asynchronously within the Eep module's job processing function. During job processing the Eep module shall compare the EEPROM data block at [EepromAddress](#page-37-3) + EEPROM base address of size [Length](#page-37-4)

The service [Eep\\_Compare](#page-37-2) checks the API parameters according to requirements

The service [Eep\\_Compare](#page-37-2) checks the EEPROM state according to requirement

**[SWS\_Eep\_00123]** dThe Eep module's user shall only call the function [Eep\\_Compare](#page-37-2)

**[SWS\_Eep\_00124]** dThe Eep module's user shall not call the function [Eep\\_Compare](#page-37-2)

dThe function [Eep\\_Cancel](#page-38-0) shall cancel an ongoing EEPROM read, write, erase or

39 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-39-1"></span>**[SWS\_Eep\_00021]**

<span id="page-39-2"></span>**[SWS\_Eep\_00027]**

<span id="page-39-3"></span>**[SWS\_Eep\_00216]**

<span id="page-39-0"></span>**[SWS\_Eep\_00028]**

job result unchanged.c

c

*Upstream requirements:* [SRS\\_Eep\\_00090](#page-14-12)

*Upstream requirements:* [SRS\\_Eep\\_00090](#page-14-12)

*Upstream requirements:* [SRS\\_Eep\\_00090](#page-14-12)

*Upstream requirements:* [SRS\\_Eep\\_00090](#page-14-12)

empted by another task.

during a running [Eep\\_MainFunction\(\)](#page-42-1) function.

dThe function [Eep\\_Cancel](#page-38-0) shall abort a running job synchronously so that directly

Note: The function [Eep\\_Cancel](#page-38-0) is synchronous in its behavior but at the same time asynchronous w.r.t. the underlying hardware. The job of the [Eep\\_Cancel](#page-38-0) function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it is synchronous), but on the other hand e.g. an erase job might still be

after returning from this function a new job can be requested by the upper layer.c

ongoing in the hardware device (hence it is asynchronous w.r.t. the hardware).

dThe function [Eep\\_Cancel](#page-38-0) shall set the EEP module state to MEMIF\_IDLE.c

dIf configured, [Eep\\_Cancel](#page-38-0) shall call the error notification function defined in [Eep-](#page-59-1)[JobErrorNotification](#page-59-1) in order to inform the caller about the cancelation of a job.c

dThe function [Eep\\_Cancel](#page-38-0) shall set the job result to MEMIF\_JOB\_CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Otherwise it shall leave the

<span id="page-39-4"></span>**[SWS\_Eep\_00136]** dThe Eep module's user shall not call the [Eep\\_Cancel\(\)](#page-38-0) function

[\[SWS\\_Eep\\_00136\]](#page-39-4) can be achieved by one of the following scheduling configurations:

are synchronized (e.g. called sequentially within one task)

celing an ongoing write or erase job with the function [Eep\\_Cancel](#page-38-0).

Only the NVRAM Manager is authorized to use the function [Eep\\_Cancel](#page-38-0).

• Possibility 1: the job functions of the NVRAM manager and the EEPROM driver

• Possibility 2: the task that calls the [Eep\\_MainFunction](#page-42-1) function cannot be pre-

Note: The states and data of the affected EEPROM cells will be undefined when can-

40 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

Canceling any job on-going with the service [Eep\\_Cancel](#page-38-0) in an external EEPROM

<span id="page-40-5"></span>**[SWS\_Eep\_00150] Definition of API function Eep\_GetStatus** d

device might set this one in a blocking state.

*Syntax* MemIf\_StatusType Eep\_GetStatus ( void )

*Return value* MemIf\_StatusType See document [3]

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-14-13) [SRS\\_Eep\\_00091](#page-14-14)

*Syntax* MemIf\_JobResultType Eep\_GetJobResult (

<span id="page-40-4"></span>void )

dThe function [Eep\\_GetStatus](#page-40-3) shall return the EEPROM status synchronously.c

5

41 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-40-6"></span>**[SWS\_Eep\_00151] Definition of API function Eep\_GetJobResult** d

*Description* Returns the EEPROM status.

<span id="page-40-0"></span>**8.3.8 Eep\_GetStatus**

<span id="page-40-3"></span>*Service Name* Eep\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service ID [hex]* 0x07

*Available via* Eep.h

<span id="page-40-1"></span>**8.3.9 Eep\_GetJobResult**

*Service ID [hex]* 0x08

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service Name* Eep\_GetJobResult

<span id="page-40-2"></span>**[SWS\_Eep\_00029]**

c

4

dThe function [Eep\\_GetJobResult](#page-40-4) shall synchronously return the result of the last job

The services read/write/compare/erase share the same job status. Only the result of the last accepted job can be queried. Every new job that has been accepted by the

EEPROM driver overwrites the job result with MEMIF\_JOB\_PENDING.

**[SWS\_Eep\_00152] Definition of API function Eep\_GetVersionInfo** d

<span id="page-41-2"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Eep\_00239]** dIf development error detection for the module Eep is enabled, and if the function [Eep\\_GetVersionInfo](#page-41-2) is called with a NULL Pointer, the function [Eep\\_GetVersionInfo](#page-41-2) shall raise the development error [EEP\\_E\\_PARAM\\_POINTER](#page-17-2), otherwise (if no development error detection is enabled) it shall return without any

42 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

*Return value* MemIf\_JobResultType See document [3] *Description* This service returns the result of the last job.

*Available via* Eep.h

<span id="page-41-0"></span>**8.3.10 Eep\_GetVersionInfo**

*Service ID [hex]* 0x0a

*Return value* None

*Available via* Eep.h

c

action.c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Eep\_GetVersionInfo

*Syntax* void Eep\_GetVersionInfo (

*Description* Service to get the version information of this module.

)

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-14-13)

that has been accepted by the Eep module.c

<span id="page-41-1"></span>**[SWS\_Eep\_00024]**

c

<span id="page-42-3"></span>**8.4 Callback notifications**

Driver specification requirements.c

<span id="page-42-4"></span>**8.5 Scheduled functions**

Basic Software Module Scheduler.

<span id="page-42-1"></span>*Service Name* Eep\_MainFunction

*Syntax* void Eep\_MainFunction ( void )

*Upstream requirements:* [SRS\\_Eep\\_12047](#page-14-15)

read, write, erase and compare jobs.c

<span id="page-42-5"></span>**8.5.1 Eep\_MainFunction**

*Service ID [hex]* 0x09

<span id="page-42-2"></span>**[SWS\_Eep\_00030]**

c

*Available via* SchM\_Eep.h

This chapter lists all functions provided by the Eep module to lower layer modules.

The EEPROM Driver is specified for either an internal microcontroller peripheral or an SPI external device. In the first case, the module belongs to the lowest layer of AUTOSAR Software Architecture hence this module specification has not identified any callback functions. In the second case, the module belongs to the ECU abstraction layer of AUTOSAR Software Architecture hence this module should provide callback notifications according to the SPI Handler/Driver specification requirements but those can not be specified here because they depend on module detailed design. That means, they depend on number of SPI Jobs and SPI Sequences that will be used.

<span id="page-42-0"></span>**[SWS\_Eep\_00137]** dIn case the Eep module support an SPI external device, the Eep module shall provide additional callback notifications according to the SPI Handler/-

This chapter lists all functions provided by the Eep module and called directly by the

**[SWS\_Eep\_00153] Definition of scheduled function Eep\_MainFunction** d

*Description* Service to perform the processing of the EEPROM jobs (read/write/erase/compare) .

dThe function [Eep\\_MainFunction](#page-42-1) shall perform the processing of the EEPROM

43 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**[SWS\_Eep\_00031]** dWhen a job has been initiated, the Eep's user shall call the func-

Note: The function [Eep\\_MainFunction](#page-42-1) may also be called cyclically if no job is cur-

**[SWS\_Eep\_00084]** dThe configuration parameter [EepMainFunctionPeriod](#page-53-0) (see [\[ECUC\\_Eep\\_00170\]](#page-53-2)) shall be used for internal timing of the EEPROM driver (deadline monitoring, write and erase timing etc.) if needed by the implementation and/or

dThe function [Eep\\_MainFunction](#page-42-1) shall return without action if no job is pending.c

**[SWS\_Eep\_00204]** dThe function [Eep\\_MainFunction](#page-42-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_ERASE\\_FAILED](#page-18-1) to the DEM if

**[SWS\_Eep\_00205]** dThe function [Eep\\_MainFunction](#page-42-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_WRITE\\_FAILED](#page-19-4) to the DEM if

**[SWS\_Eep\_00206]** dThe function [Eep\\_MainFunction](#page-42-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_READ\\_FAILED](#page-19-5) to the DEM

**[SWS\_Eep\_00207]** dThe function [Eep\\_MainFunction](#page-42-1) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [EEP\\_E\\_COMPARE\\_FAILED](#page-20-3) to the

**[SWS\_Eep\_00235]** dThe function [Eep\\_MainFunction](#page-42-1) shall provide a timeout monitoring for the currently running job. That is it shall supervise the deadline of the read /

**[SWS\_Eep\_00236]** dThe function [Eep\\_MainFunction](#page-42-1) shall check whether the configured maximum erase time (see [\[ECUC\\_Eep\\_00178\]](#page-68-0) [EepEraseTime](#page-68-1)) has been exceeded. If this is the case, the function [Eep\\_MainFunction](#page-42-1) shall raise the runtime

44 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

tion [Eep\\_MainFunction](#page-42-1) cyclically until the job is finished.c

rently pending.

the underlying hardware.c

compare / erase or write job.c

error [EEP\\_E\\_TIMEOUT](#page-17-0).c

*Upstream requirements:* [SRS\\_Eep\\_12047](#page-14-15)

an EEPROM erase job fails due to a hardware error.c

an EEPROM write job fails due to a hardware error.c

if an EEPROM read job fails due to a hardware error.c

DEM if an EEPROM compare job fails due to a hardware error.c

<span id="page-43-0"></span>**[SWS\_Eep\_00032]**

**[SWS\_Eep\_00237]** dThe function [Eep\\_MainFunction](#page-42-1) shall check whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function [Eep\\_MainFunction](#page-42-1) shall raise the runtime error [EEP\\_E\\_TIMEOUT](#page-17-0).c

Note: The expected maximum write time depends on the current mode of the Eep module (see [\[SWS\\_Eep\\_00144\]](#page-33-6)), the configured number of bytes to write in this mode (see [\[ECUC\\_Eep\\_00174\]](#page-60-2) and [\[ECUC\\_Eep\\_00169\]](#page-58-2) respectively), the size of a EEP-ROM write data unit (see [\[ECUC\\_Eep\\_00186\]](#page-72-1)) and last the maximum time to write one data unit (see [\[ECUC\\_Eep\\_00185\]](#page-72-2)). The number of bytes to write divided by the size of one EEPROM data unit yields the number of data units to write in one cycle. This multiplied with the maximum write time for one EEPROM data unit gives the ex-

**[SWS\_Eep\_00238]** dThe function [Eep\\_MainFunction](#page-42-1) shall check whether the expected maximum read / compare time (see note below) has been exceeded. If this is the case, the function [Eep\\_MainFunction](#page-42-1) shall raise the runtime error [EEP\\_E\\_-](#page-17-0)

Note: There are currently no published parameters standardized for read / compare timings; these are difficult to standardize as they mostly depend on whether the EEP-ROM device is internal or external e.g. connected via SPI. Depending on the exact configuration being used, the implementation may use vendor-specific parameters similar as described for write jobs above. The configured number of bytes to read (and to compare) is coupled to the expected read / compare times which should be supervised

This chapter lists all functions the Eep module requires from other modules.

This chapter defines all interfaces which are required to fulfill the core functionality of

45 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

pected maximum write time.

by the [Eep\\_MainFunction](#page-42-1).

<span id="page-44-0"></span>**8.6 Expected interfaces**

<span id="page-44-1"></span>**8.6.1 Mandatory interfaces**

the module.

[TIMEOUT](#page-17-0).c

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

<span id="page-45-3"></span>**[SWS\_Eep\_00154] Definition of mandatory interfaces required by module Eep** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-45-4"></span>**[SWS\_Eep\_00155] Definition of optional interfaces requested by module Eep** d

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of these interfaces is not

dNotification callback functions are configurable through their corresponding configuration parameters. If no callback function is configured, there shall be no asynchronous

Note: The EEP implementation needs to be able to cope with the use case that post build configuration does not specify a callback, in case no notification is required. This may internally be realized by setting the callback function pointer in the initialization

46 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

c

c

<span id="page-45-0"></span>**8.6.2 Optional interfaces**

of EEPROM Driver module.

<span id="page-45-1"></span>**8.6.3 Configurable interfaces**

fixed because they are configurable.

*Upstream requirements:* [SRS\\_SPAL\\_12056](#page-14-16)

<span id="page-45-2"></span>**[SWS\_Eep\_00049]**

data structure to null.

notification.c

<span id="page-46-0"></span>**8.6.3.1 End Job Notification**

• Read finished & OK

• Write finished & OK

• Erase finished & OK

*Service Name* Eep\_JobEndNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

<span id="page-46-1"></span>**8.6.3.2 Error Job Notification**

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-14-13)

<span id="page-46-3"></span>**[SWS\_Eep\_00046]**

result:

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-14-13)

• Compare finished & data blocks are equal

*Syntax* void Eep\_JobEndNotification ( void )

with a positive result.

[EepJobEndNotification](#page-59-0) shall be callable on interrupt level.c

dThe Eep module shall call the callback function defined in the configuration parameter [EepJobEndNotification](#page-59-0) when a job has been completed with a positive result:

**[SWS\_Eep\_00157] Definition of configurable interface Eep\_JobEndNotification** d

*Description* This callback function provided by the module user is called when a job has been completed

**[SWS\_Eep\_00126]** dThe callback function defined in the configuration parameter

dThe Eep module shall call the callback function defined in the configuration parameter [EepJobErrorNotification](#page-59-1) when a job has been canceled or aborted with negative

47 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-46-2"></span>**[SWS\_Eep\_00045]**

c

c

• Read aborted

c

d

c

• Write aborted or failed

• Erase aborted or failed

*Service Name* Eep\_JobErrorNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eep.h

*Syntax* void Eep\_JobErrorNotification ( void )

<span id="page-47-0"></span>finished with negative result.

[EepJobErrorNotification](#page-59-1) shall be callable on interrupt level.c

• Compare aborted or data blocks are not equal.

**[SWS\_Eep\_00158] Definition of configurable interface Eep\_JobErrorNotification**

*Description* This callback function provided by the module user is called when a job has been canceled or

**[SWS\_Eep\_00127]** dThe callback function defined in the configuration parameter

48 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-48-0"></span>**9 Sequence diagrams**

«module» EcuM

<span id="page-48-2"></span>**9.2 Read/write/erase/compare**

vary.

<span id="page-48-1"></span>**9.1 Initialization**

AUTOSAR CP R24-11

«module» Eep

Eep\_Init(const Eep\_ConfigType\*)

Eep\_Init()

**Figure 9.1: Initialization**

The following sequence diagram shows the write function as an example. The sequence for read, compare and erase is the same, only the processed block sizes may

49 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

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

Ea\_JobEndNotification()

Ea\_JobEndNotification()

Eep\_Write()

Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*, Eep\_LengthType)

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

Eep\_MainFunction()

Eep\_MainFunction()

**Figure 9.2: Write job**

50 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

Eep\_MainFunction()

NvM\_JobEndNotification()

NvM\_JobEndNotification()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Ea\_Write()

Ea\_Write(Std\_ReturnType, uint16, const

«module» NvM

uint8\*)

BSW Task (OS task or cyclic call)

«module» Eep

> -

> -

()-

()- -%

- 

Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*,

Eep\_Cancel()

Eep\_Cancel()

Eep\_Write()

Eep\_LengthType)

**Figure 9.3: Cancelation of a running job**

51 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

 ---- -

\$ -

 

\$ -

 -

) 0

-

 -%-\*

 -+ -

 + -. -

-

<span id="page-50-0"></span>**9.3 Cancelation of a running job**

Ea\_Cancel()

Ea\_Write()

Ea\_Cancel()

Ea\_Write(Std\_ReturnType, uint16, const

«module» Ea

«module» NvM

uint8\*)

AUTOSAR CP R24-11

 

 , ) 

%/01 -

 - -

-

% \$ .&.-

 %,\*

 /-\*\*

!"#

% \$ &&'

<span id="page-51-0"></span>**10 Configuration specification**

<span id="page-51-2"></span>**10.2 Containers and configuration parameters**

tion specific parameters can be added if necessary.

**[ECUC\_Eep\_00205] Definition of EcucModuleDef Eep**

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[6\]](#page-10-8).

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapter [7](#page-16-0) and Chapter [8.](#page-30-0) Further hardware / implementa-

**Description** Configuration of the Eep (internal or external EEPROM driver) module. Its

[EepGeneral](#page-52-0) 1 Container for general configuration parameters of the EEPROM

[EepInitConfiguration](#page-56-0) 1 Container for runtime configuration parameters of the EEPROM driver.

52 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[EepPublishedInformation](#page-66-5) 1 Additional published parameters not covered by Common

EEPROM driver is present then the multiplicity is 0.

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

PublishedInformation container.

<span id="page-51-4"></span>multiplicity describes the number of EEPROM drivers present, so there will be one container for each EEPROM driver in the ECUC template. When no

driver. These parameters are always pre-compile.

Note that these parameters do not have any configuration class

Implementation Type: Eep\_ConfigType.

setting, since they are published information.

<span id="page-51-1"></span>**10.1 How to read this chapter**

<span id="page-51-3"></span>**10.2.1 Eep**

d

c

*Status:* OBSOLETE

**Included Containers**

**Module Name** Eep

**Post-Build Variant Support** true

<span id="page-52-1"></span>**10.2.2 EepGeneral**

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Parameter Name** EepDevErrorDetect **Parent Container** [EepGeneral](#page-52-0)

**Type** EcucBooleanParamDef

c

d

**Container Name** EepGeneral **Parent Container** [Eep](#page-51-4)

d

**[ECUC\_Eep\_00085] Definition of EcucParamConfContainerDef EepGeneral**

**Description** Container for general configuration parameters of the EEPROM driver. These parameters are always pre-compile.

<span id="page-52-0"></span>**Tags:** atp.Status=obsolete

[EepDevErrorDetect](#page-52-2) 1 [\[ECUC\\_Eep\\_00188\]](#page-52-3) [EepDriverIndex](#page-53-3) 1 [\[ECUC\\_Eep\\_00189\]](#page-53-1) [EepMainFunctionPeriod](#page-53-0) 0..1 [\[ECUC\\_Eep\\_00170\]](#page-53-2) [EepUseInterrupts](#page-54-0) 1 [\[ECUC\\_Eep\\_00163\]](#page-54-1) [EepVersionInfoApi](#page-54-2) 1 [\[ECUC\\_Eep\\_00164\]](#page-54-3) [EepWriteCycleReduction](#page-55-0) 1 [\[ECUC\\_Eep\\_00165\]](#page-55-1) [EepEcucPartitionRef](#page-55-2) 0..1 [\[ECUC\\_Eep\\_00206\]](#page-55-3)

<span id="page-52-3"></span>**[ECUC\_Eep\_00188] Definition of EcucBooleanParamDef EepDevErrorDetect**

<span id="page-52-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

53 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

4

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

5

54 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-53-1"></span>**[ECUC\_Eep\_00189] Definition of EcucIntegerParamDef EepDriverIndex**

<span id="page-53-3"></span>have the Id 0.

**Tags:** atp.Status=obsolete

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-53-0"></span>**Post-build time** –

<span id="page-53-2"></span>**[ECUC\_Eep\_00170] Definition of EcucFloatParamDef EepMainFunctionPeriod**

**Description** Call cycle time of the EEPROM driver's main function. Unit: [s] **Tags:** atp.Status=obsolete

**Scope / Dependency** scope: local

**Parameter Name** EepDriverIndex **Parent Container** [EepGeneral](#page-52-0)

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EepMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [EepGeneral](#page-52-0)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

*Status:* OBSOLETE

c

d

c

d

4

**Post-build time** –

<span id="page-54-1"></span>**[ECUC\_Eep\_00163] Definition of EcucBooleanParamDef EepUseInterrupts**

**Description** Switches to activate or deactivate interrupt controlled job processing.

processing disabled. **Tags:** atp.Status=obsolete

<span id="page-54-0"></span>true: Interrupt controlled job processing enabled. false: Interrupt controlled job

dependency: Usually, this is only supported by some internal EEPROM peripherals.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-54-3"></span>**[ECUC\_Eep\_00164] Definition of EcucBooleanParamDef EepVersionInfoApi**

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

5

55 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

<span id="page-54-2"></span>information.

**Tags:** atp.Status=obsolete

**Scope / Dependency** scope: local

**Parameter Name** EepUseInterrupts **Parent Container** [EepGeneral](#page-52-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EepVersionInfoApi **Parent Container** [EepGeneral](#page-52-0)

**Type** EcucBooleanParamDef

*Status:* OBSOLETE

c

d

c

d

4

<span id="page-55-1"></span>**[ECUC\_Eep\_00165] Definition of EcucBooleanParamDef EepWriteCycleReduc-**

**Description** Switches to activate or deactivate write cycle reduction (EEPROM value is read and compared before being overwritten).

**Link time** –

**Post-build time** –

<span id="page-55-3"></span>**[ECUC\_Eep\_00206] Definition of EcucReferenceDef EepEcucPartitionRef**

**Description** Maps the EEP driver to zero or one ECUC partition to make the driver API available in

**Link time** –

**Post-build time** –

**Link time** –

5

56 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**Pre-compile time** X All Variants

**Tags:** atp.Status=obsolete

<span id="page-55-0"></span>true: Write cycle reduction enabled. false: Write cycle reduction disabled.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** EepWriteCycleReduction

**Type** EcucBooleanParamDef

**Parent Container** [EepGeneral](#page-52-0)

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EepEcucPartitionRef

**Type** Reference to EcucPartition

<span id="page-55-2"></span>this partition.

**Tags:** atp.Status=obsolete

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [EepGeneral](#page-52-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

c

**tion**

d

c

d

*Status:* OBSOLETE

4

<span id="page-56-2"></span>**[ECUC\_Eep\_00039] Definition of EcucParamConfContainerDef EepInitConfigu-**

**Description** Container for runtime configuration parameters of the EEPROM driver. Implementation Type: Eep\_ConfigType.

<span id="page-56-0"></span>**Tags:** atp.Status=obsolete

[EepBaseAddress](#page-57-0) 1 [\[ECUC\\_Eep\\_00166\]](#page-57-1) [EepDefaultMode](#page-57-2) 1 [\[ECUC\\_Eep\\_00167\]](#page-57-3) [EepFastReadBlockSize](#page-58-0) 1 [\[ECUC\\_Eep\\_00168\]](#page-58-3) [EepFastWriteBlockSize](#page-58-1) 1 [\[ECUC\\_Eep\\_00169\]](#page-58-2) [EepJobEndNotification](#page-59-0) 0..1 [\[ECUC\\_Eep\\_00171\]](#page-59-2) [EepJobErrorNotification](#page-59-1) 0..1 [\[ECUC\\_Eep\\_00172\]](#page-59-3) [EepNormalReadBlockSize](#page-60-0) 1 [\[ECUC\\_Eep\\_00173\]](#page-60-3) [EepNormalWriteBlockSize](#page-60-1) 1 [\[ECUC\\_Eep\\_00174\]](#page-60-2) [EepSize](#page-61-1) 1 [\[ECUC\\_Eep\\_00175\]](#page-61-2)

[EepDemEventParameterRefs](#page-61-3) 0..1 Container for the references to DemEventParameter elements

[EepExternalDriver](#page-64-1) 0..1 This container is present for external EEPROM drivers only.

57 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

Internal EEPROM drivers do not use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

can be extended by vendor-specific error references.

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Post-build time** –

**Scope / Dependency** scope: ECU

<span id="page-56-1"></span>**10.2.3 EepInitConfiguration**

**Parent Container** [Eep](#page-51-4)

**Container Name** EepInitConfiguration

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**ration**

d

<span id="page-57-1"></span>**[ECUC\_Eep\_00166] Definition of EcucIntegerParamDef EepBaseAddress**

<span id="page-57-0"></span>Implementation Type: Eep\_AddressType.

**Link time** –

<span id="page-57-3"></span>**[ECUC\_Eep\_00167] Definition of EcucEnumerationParamDef EepDefaultMode**

**Description** This parameter is the default EEPROM device mode after initialization.

**Tags:** atp.Status=obsolete

<span id="page-57-2"></span>Implementation Type: MemIf\_ModeType.

**Link time** –

58 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

MEMIF\_MODE\_FAST The driver is working in fast mode (fast read

MEMIF\_MODE\_SLOW The driver is working in slow mode.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

access / SPI burst access). **Tags:** atp.Status=obsolete

<span id="page-57-4"></span>**Tags:** atp.Status=obsolete

**Description** This parameter is the EEPROM device base address.

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Parameter Name** EepBaseAddress **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EepDefaultMode **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucEnumerationParamDef

**Default value** [MEMIF\\_MODE\\_SLOW](#page-57-4)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

d

c

d

**Range**

c

<span id="page-58-3"></span>**[ECUC\_Eep\_00168] Definition of EcucIntegerParamDef EepFastReadBlockSize**

**Description** Number of bytes read within one job processing cycle in fast mode. If the hardware

Implementation Type: Eep\_LengthType.

**Link time** –

<span id="page-58-2"></span>**[ECUC\_Eep\_00169] Definition of EcucIntegerParamDef EepFastWriteBlockSize**

**Description** Number of bytes written within one job processing cycle in fast mode. If the hardware

Implementation Type: Eep\_LengthType.

**Link time** –

59 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

NormalWriteBlockSize.

**Tags:** atp.Status=obsolete

NormalReadBlockSize.

**Tags:** atp.Status=obsolete

<span id="page-58-0"></span>does not support burst mode this parameter shall be set to the same value as Eep

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-58-1"></span>does not support burst mode this parameter shall be set to the same value as Eep

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is optional and only available if the hardware allows writing several bytes in one step (e.g. external EEPROMs with burst mode capability).

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EepFastWriteBlockSize **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** EepFastReadBlockSize **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

d

c

d

c

<span id="page-59-2"></span>**[ECUC\_Eep\_00171] Definition of EcucFunctionNameDef EepJobEndNotification**

**Description** This parameter is a reference to a callback function for positive job result (see

**Link time** –

**Link time** –

<span id="page-59-3"></span>**[ECUC\_Eep\_00172] Definition of EcucFunctionNameDef EepJobErrorNotifica-**

**Description** This parameter is a reference to a callback function for negative job result (see

**Link time** –

5

60 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** EepJobErrorNotification **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucFunctionNameDef

<span id="page-59-1"></span>EEP046).

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parameter Name** EepJobEndNotification **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucFunctionNameDef

<span id="page-59-0"></span>EEP045).

d

c

**tion**

d

4

<span id="page-60-3"></span>**[ECUC\_Eep\_00173] Definition of EcucIntegerParamDef EepNormalReadBlock**

**Description** Number of bytes read within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

**Link time** –

**Description** Number of bytes written within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

61 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-60-1"></span>**Tags:** atp.Status=obsolete

<span id="page-60-2"></span>**[ECUC\_Eep\_00174] Definition of EcucIntegerParamDef EepNormalWriteBlock**

<span id="page-60-0"></span>**Tags:** atp.Status=obsolete

**Scope / Dependency** scope: local

**Parameter Name** EepNormalReadBlockSize **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

c

**Size**

d

c

**Size**

d

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EepNormalWriteBlockSize **Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

configuration.

<span id="page-61-2"></span>**[ECUC\_Eep\_00175] Definition of EcucIntegerParamDef EepSize**

**Description** This parameter is the used size of EEPROM device in bytes.

**Tags:** atp.Status=obsolete

<span id="page-61-1"></span>Implementation Type: Eep\_LengthType.

**Link time** –

**[ECUC\_Eep\_00200] Definition of EcucParamConfContainerDef EepDemEventPa-**

**Description** Container for the references to DemEventParameter elements which shall be invoked

62 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

vendor-specific error references. **Tags:** atp.Status=obsolete

<span id="page-61-3"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Scope / Dependency** scope: local

**Parameter Name** EepSize

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-61-0"></span>**10.2.4 EepDemEventParameterRefs**

**Container Name** EepDemEventParameterRefs

**Parent Container** [EepInitConfiguration](#page-56-0)

**Value Configuration Class**

**Parent Container** [EepInitConfiguration](#page-56-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

*Status:* OBSOLETE

c

d

c

d

**rameterRefs**

*Status:* OBSOLETE

**Configuration Parameters**

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is optional and only available if the hardware allows

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EEP\_E\_ERASE\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-61-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 0..1

**Parameter Name** EEP\_E\_COMPARE\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-61-3)

c

d

c

d

**Parameter Name Multiplicity ECUC ID**

[EEP\\_E\\_COMPARE\\_FAILED](#page-62-0) 0..1 [\[ECUC\\_Eep\\_00204\]](#page-62-1) [EEP\\_E\\_ERASE\\_FAILED](#page-62-2) 0..1 [\[ECUC\\_Eep\\_00201\]](#page-62-3) [EEP\\_E\\_READ\\_FAILED](#page-63-0) 0..1 [\[ECUC\\_Eep\\_00203\]](#page-63-1) [EEP\\_E\\_WRITE\\_FAILED](#page-63-2) 0..1 [\[ECUC\\_Eep\\_00202\]](#page-63-3)

<span id="page-62-1"></span>**[ECUC\_Eep\_00204] Definition of EcucReferenceDef EEP\_E\_COMPARE\_FAILED**

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-62-0"></span>compare failed (HW)" has occurred.

**Link time** –

**Link time** –

<span id="page-62-3"></span>**[ECUC\_Eep\_00201] Definition of EcucReferenceDef EEP\_E\_ERASE\_FAILED**

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

<span id="page-62-2"></span>5

63 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

erase failed (HW)" has occurred. **Tags:** atp.Status=obsolete

**Type** Symbolic name reference to DemEventParameter

**Tags:** atp.Status=obsolete

**Type** Symbolic name reference to DemEventParameter

4

**Link time** –

**Link time** –

<span id="page-63-1"></span>**[ECUC\_Eep\_00203] Definition of EcucReferenceDef EEP\_E\_READ\_FAILED**

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

<span id="page-63-0"></span>read failed (HW)" has occurred. **Tags:** atp.Status=obsolete

**Link time** –

**Link time** –

<span id="page-63-3"></span>**[ECUC\_Eep\_00202] Definition of EcucReferenceDef EEP\_E\_WRITE\_FAILED**

**Description** Reference to the DemEventParameter which shall be issued when the error "EEPROM

<span id="page-63-2"></span>5

64 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

write failed (HW)" has occurred. **Tags:** atp.Status=obsolete

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EEP\_E\_READ\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-61-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EEP\_E\_WRITE\_FAILED **Parent Container** [EepDemEventParameterRefs](#page-61-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

c

d

c

d

4

**Link time** –

**Link time** –

**[ECUC\_Eep\_00190] Definition of EcucParamConfContainerDef EepExternal**

**Description** This container is present for external EEPROM drivers only. Internal EEPROM drivers

65 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-64-1"></span>do not use the parameter listed in this container, hence its multiplicity is 0 for internal

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** EepExternalDriver **Parent Container** [EepInitConfiguration](#page-56-0)

drivers.

**Tags:** atp.Status=obsolete

[EepExternalContainerRef](#page-65-2) 0..1 [\[ECUC\\_Eep\\_00207\]](#page-65-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-64-0"></span>**10.2.5 EepExternalDriver**

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Driver**

d

c

<span id="page-65-3"></span>**[ECUC\_Eep\_00207] Definition of EcucChoiceReferenceDef EepExternalCon-**

• an SpiSequenceConfiguration container in case the EEP hardware is accessed via

• an I2CSequenceConfiguration container in case the EEPhardware is accessed via

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**tainerRef**

d

c

c

*Status:* DRAFT

**Parameter Name** EepExternalContainerRef **Parent Container** [EepExternalDriver](#page-64-1) **Description** Reference to either:

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-65-0"></span>**10.2.6 SPI specific extension**

• All required SPI channels

• All required SPI jobs

• All required SPI sequences

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-65-1"></span>**[SWS\_Eep\_00094]**

[\[SWS\\_Eep\\_00095\]](#page-66-4)).

<span id="page-65-2"></span>SPI

I2C

*Upstream requirements:* [SRS\\_BSW\\_00390,](#page-13-15) [SRS\\_BSW\\_00398](#page-13-16)

**Tags:** atp.Status=draft

**Type** Choice symbolic name reference to [ I2cSequence, SpiSequence ]

**Link time** –

**Link time** –

dependency: See SPI SWS resp. I2C SWS

dIn case of an external SPI EEPROM device, the following parameters shall also be located or referenced (according to the configuration methodology) in the external data structure of type [Eep\\_ConfigType](#page-30-5) (see [\[ECUC\\_Eep\\_00039\]](#page-56-2)). They shall be used as API parameters for accessing the SPI Handler/Driver API services. The symbolic names for those parameters are published in the module's description file (see

66 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-66-0"></span>**10.3 Published parameters**

<span id="page-66-2"></span>**10.3.2 SPI specific extension**

<span id="page-66-3"></span>**10.3.3 EepPublishedInformation**

**Container Name** EepPublishedInformation

<span id="page-66-5"></span>container.

published information. **Tags:** atp.Status=obsolete

For details refer to the chapter 10.3 "Published Information" in [\[6\]](#page-10-8).

dIn case of an external SPI EEPROM device, the following parameters shall be pub-

• All SPI channels that are required for EEPROM access (read, write, erase).

selected handling. This depends on the specific EEPROM device.

• Those channels shall be linked to construct SPI jobs that are linked with chip

• Those jobs shall be assigned to SPI sequences to be scheduled for SPI transfer.

A complete list of required parameters is specified in the SPI Handler/Driver Software

**[ECUC\_Eep\_00111] Definition of EcucParamConfContainerDef EepPublishedIn-**

**Description** Additional published parameters not covered by CommonPublishedInformation

67 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

Note that these parameters do not have any configuration class setting, since they are

*Upstream requirements:* [SRS\\_BSW\\_00390,](#page-13-15) [SRS\\_BSW\\_00402](#page-13-17)

lished additionally in the module's description file (see EEP038):

<span id="page-66-1"></span>**10.3.1 Basic subset**

<span id="page-66-4"></span>**[SWS\_Eep\_00095]**

Specification.c

**formation**

d

*Status:* OBSOLETE

**Configuration Parameters**

**Parent Container** [Eep](#page-51-4)

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EepAllowedWriteCycles **Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

c

d

c

**Parameter Name Multiplicity ECUC ID**

[EepAllowedWriteCycles](#page-67-0) 1 [\[ECUC\\_Eep\\_00177\]](#page-67-1) [EepEraseTime](#page-68-1) 1 [\[ECUC\\_Eep\\_00178\]](#page-68-0) [EepEraseUnitSize](#page-68-2) 1 [\[ECUC\\_Eep\\_00179\]](#page-68-3) [EepEraseValue](#page-69-0) 1 [\[ECUC\\_Eep\\_00180\]](#page-69-1) [EepMinimumAddressType](#page-69-2) 1 [\[ECUC\\_Eep\\_00181\]](#page-69-3) [EepMinimumLengthType](#page-70-0) 1 [\[ECUC\\_Eep\\_00182\]](#page-70-1) [EepReadUnitSize](#page-70-2) 1 [\[ECUC\\_Eep\\_00183\]](#page-70-3) [EepSpecifiedEraseCycles](#page-71-0) 1 [\[ECUC\\_Eep\\_00187\]](#page-71-1) [EepTotalSize](#page-71-2) 1 [\[ECUC\\_Eep\\_00184\]](#page-71-3) [EepWriteTime](#page-72-3) 1 [\[ECUC\\_Eep\\_00185\]](#page-72-2) [EepWriteUnitSize](#page-72-4) 1 [\[ECUC\\_Eep\\_00186\]](#page-72-1)

<span id="page-67-1"></span>**[ECUC\_Eep\_00177] Definition of EcucIntegerParamDef EepAllowedWriteCycles**

**Description** Specified maximum number of write cycles under worst case conditions of specific

68 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-67-0"></span>EEPROM hardware (e.g. +90◦C) **Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-68-0"></span>**[ECUC\_Eep\_00178] Definition of EcucFloatParamDef EepEraseTime**

<span id="page-68-1"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

**Description** Size of smallest erasable EEPROM data unit in bytes.

<span id="page-68-2"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

69 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-68-3"></span>**[ECUC\_Eep\_00179] Definition of EcucIntegerParamDef EepEraseUnitSize**

*Status:* OBSOLETE

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EepEraseTime

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EepEraseUnitSize **Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucFloatParamDef

**Description** Maximum time for erasing one EEPROM data unit.

d

c

d

c

<span id="page-69-1"></span>**[ECUC\_Eep\_00180] Definition of EcucIntegerParamDef EepEraseValue**

<span id="page-69-0"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-69-3"></span>**[ECUC\_Eep\_00181] Definition of EcucIntegerParamDef EepMinimumAddress**

70 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

*Status:* OBSOLETE

**Parameter Name** EepEraseValue

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef

**Parameter Name** EepMinimumAddressType **Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Minimum expected size of Eep\_AddressType.

<span id="page-69-2"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

**Description** Value of an erased EEPROM cell.

d

c

d

c

**Type**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-70-1"></span>**[ECUC\_Eep\_00182] Definition of EcucIntegerParamDef EepMinimumLengthType**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** EepReadUnitSize **Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** EepMinimumLengthType **Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Minimum expected size of Eep\_LengthType.

<span id="page-70-0"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

**Description** Size of smallest readable EEPROM data unit in bytes.

<span id="page-70-2"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

71 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-70-3"></span>**[ECUC\_Eep\_00183] Definition of EcucIntegerParamDef EepReadUnitSize**

d

c

d

c

<span id="page-71-1"></span>**[ECUC\_Eep\_00187] Definition of EcucIntegerParamDef EepSpecifiedEraseCy-**

**Description** Number of erase cycles specified for the EEP device (usually given in the device data

**cles**

d

c

d

c

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

*Status:* OBSOLETE

**Scope / Dependency** scope: local

**Parameter Name** EepTotalSize

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EepPublishedInformation](#page-66-5) **Description** Total size of EEPROM in bytes.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** EepSpecifiedEraseCycles **Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-71-0"></span>sheet).

**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-71-3"></span>**[ECUC\_Eep\_00184] Definition of EcucIntegerParamDef EepTotalSize**

<span id="page-71-2"></span>Implementation Type: Eep\_LengthType.

72 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-72-2"></span>**[ECUC\_Eep\_00185] Definition of EcucFloatParamDef EepWriteTime**

<span id="page-72-3"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

**Description** Size of smallest writeable EEPROM data unit in bytes.

**Value Configuration Class Published Information** X All Variants

<span id="page-72-0"></span>**10.4 Configuration example – external SPI EEPROM device**

The following chapter shall provide a better understanding of how and where configuration parameters are defined and used. For the following use case a detailed

• Implement and configure a driver for operating an external EEPROM device ac-

73 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-72-4"></span>**Tags:** atp.Status=obsolete

<span id="page-72-1"></span>**[ECUC\_Eep\_00186] Definition of EcucIntegerParamDef EepWriteUnitSize**

*Status:* OBSOLETE

*Status:* OBSOLETE

**Parameter Name** EepWriteTime

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EepWriteUnitSize **Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

implementation and configuration example is given:

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

cessed over SPI.

**Scope / Dependency** scope: local

**Parent Container** [EepPublishedInformation](#page-66-5)

**Type** EcucFloatParamDef

**Description** Maximum time for writing one EEPROM data unit.

d

c

d

c

Use case

• Use the AUTOSAR SPI Handler/Driver, utilizing internal buffers (IB) for command

The example assumes a certain fixed format and order of SPI commands to read from the external EEPROM device. The SPI API functions have been chosen for operating this exemplary device in order to demonstrate the basic principles of SPI bus interaction. When implementing a driver for a real-life device, the sequence of operation will most likely differ. The detailed selection of SPI API functions and parameters to be used and configured needs to be derived from studying the device's data sheet in

Be aware that the use of the SPI API functions is exemplary; their exact signatures and

The external EEPROM device is an SPI slave device, the EEPROM driver to be implemented uses the SPI handler/driver module for the SPI master. The external device is addressed by a dedicated Chip Select line which will be asserted by the SPI master

The external EEPROM uses serial op-code processing: After the device is selected with its Chip Select line going low, the first byte will be transmitted over the device's SI line. This byte contains an 8-bit Read-operation op-code (0x03), immediately followed by an 8-bit address byte. Upon completion, any data on the SI line will be ignored. The data (D7-D0) at the specified address is then shifted out onto the SO line. If only one byte is to be read, the CS line shall be driven high after the data comes out, otherwise the read sequence will be continued, with the address being automatically incremented

Whenever the EEPROM driver's user wants to read data, the EEPROM driver forwards the read request to the SPI handler/driver via a number of selected SPI API calls. In order to follow the request/response behavior described above, the SPI needs to be configured exactly to fit the expected communication protocol. Therefore, an important development task consists in correctly configuring the SPI driver for communication with the external EEPROM device. Based on this configuration, the actual implementation of the EEPROM driver uses the SPI API functions in combination with

The EEPROM driver implementation may use a combination of external and internal

Upon reception of an [Eep\\_Read\(\)](#page-33-3) request, the EEPROM driver writes the EEPROM source address in an SPI-channel internal buffer using Spi\_WriteIB(). Next, it sets up an SPI external buffer specifying the requested number of bytes to be read using

74 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

the configured handle IDs for assigning jobs to the SPI handler/driver:

SPI buffers for achieving the communication with the SPI handler:

configuration may change. The valid reference is always the current SPI SWS.

communication and external buffers (EB) for data.

• Configure and perform an SPI read command.

combination with the SPI handler/driver specification [\[9\]](#page-10-11).

<span id="page-73-0"></span>**10.4.1 External SPI EEPROM device usage scenario**

whenever a job operating on the device is being executed.

The following scenario is assumed in this example:

and data shifted out on consecutive data.

Spi\_SetupEB(). It then calls Spi\_AsyncTransmit() in order to initiate an SPI sequence EepReadSequence configured to match exactly the hardware access protocol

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

75 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

outlined above.

<span id="page-74-0"></span>**10.4.2 Configuration of SPI parameters**

that the required functionality is configured.

data constant for the read op-code.

Chip Select line to be used in *EepDevice*.

nally (to SPI) provided buffer.

contains the following steps:

in the steps below.

read job.

device:

buffer.

4. Within *EepDriver*, define one SpiChannel each for transmitting the Read command opcode, the EEPROM source address and for receiving the data transmit-

5. Define SPI Channel attributes for each channel based on the communication sequence described in the device data sheet. In particular, configure buffers, i.e *EepChAddress* to use an internal buffer and *EepChReadData* to use an external buffer. For the fixed read-command opcode, SpiDefaultData can be used.

6. Define the SpiJob *EepReadJob* and set it up to work on *EepDevice*. Specify the ordered list of SpiJobs to be executed for performing the read job. In this example, the job consists of the channel list *EepChCommand*, *EepChAddress*,

7. Define the SpiSequence *EepReadSequence* containing the list of SpiJobs required to perform the desired functionality. In this example, *EepReadSequence* contains only one job, *EepReadJob*. Fill in the callback function symbols to be

provided by the EEPROM driver, e.g. *Eep\_ReadSequenceEndNotification*.

As part of the SPI configuration described above, each SpiSequence, SpiJob and SpiChannel has been assigned a handle ID. Based on the XML file, an SPI include

Upon receiving an [Eep\\_Read\(\)](#page-33-3) request, the EEPROM driver first needs to transfer the necessary information for executing the read command to the SPI handler/driver. It uses the Spi\_WriteIB() function to set the device read address in the internal buffer

76 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

8. Publish all defined attributes for SPI usage in the EEPROM driver as an XML

ted by the device in response to the request, e.g.

• *EepChCommand*

• *EepChAddress*

*EepChReadData*.

description file according to SPI SWS.

<span id="page-75-0"></span>**10.4.3 Generation of SPI configuration data**

 #define Spi\_EepReadSequence 10 #define Spi\_EepReadJob 20 #define Spi\_EepChCommand 31 #define Spi\_EepChAddress 32 #define Spi\_EepChReadData 33

allocated to the *EepChAddress* channel:

<sup>1</sup> Spi\_WriteIB(Spi\_EepChAddress, &EepromAddress);

<span id="page-75-1"></span>**10.4.4 SPI API usage**

file will be generated which publishes this information.

• *EepChReadData*

Next, the external buffer is set up for reading the EEPROM device data to:

<sup>1</sup> Spi\_SetupEB(Spi\_EepChReadData, NULL, buf\_data, length);

Finally, the Read sequence is initiated by calling Spi\_AsyncTransmit:

The rest of the transfer is autonomously handled by the SPI handler/driver. Once the SPI sequence has finished, the SPI handler will notify the EEPROM driver using the callback Spi\_SeqEndNotification. The EEPROM driver main function should ensure that either the sequence has finished successfully and in turn finish up the [Eep\\_Read\(\)](#page-33-3) request accordingly by signaling [EepJobEndNotification](#page-59-0); or upon reception of an error it should trigger an [EepJobErrorNotification](#page-59-1) and report an

77 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<sup>1</sup> Spi\_AsyncTransmit(Spi\_EepReadSequence);

[EEP\\_E\\_READ\\_FAILED](#page-19-5) production error to the DEM.

After initiating the transfer, [Eep\\_Read\(\)](#page-33-3) returns.

<span id="page-77-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_-

SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265

78 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_- 00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_- 00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_- 00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_- 00312, SRS\_BSW\_00006, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330, [SRS\\_BSW\\_-](#page-13-6) [00331,](#page-13-6) SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_SPAL\_12267, SRS\_- SPAL\_12163, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_- 12063, SRS\_SPAL\_12129, SRS\_SPAL\_12067, SRS\_SPAL\_12077,

**[SWS\_Eep\_NA\_00241]**

<span id="page-78-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_Eep\\_00247\]](#page-18-0)

[\[SWS\\_Eep\\_00242\]](#page-18-5) [\[SWS\\_Eep\\_00244\]](#page-19-6)

none

<span id="page-78-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-78-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_Eep\\_00145\]](#page-33-7) Definition of API function Eep\_Read [\[SWS\\_Eep\\_00146\]](#page-35-7) Definition of API function Eep\_Write [\[SWS\\_Eep\\_00147\]](#page-36-6) Definition of API function Eep\_Erase [\[SWS\\_Eep\\_00148\]](#page-37-6) Definition of API function Eep\_Compare [\[SWS\\_Eep\\_00150\]](#page-40-5) Definition of API function Eep\_GetStatus [\[SWS\\_Eep\\_00151\]](#page-40-6) Definition of API function Eep\_GetJobResult [\[SWS\\_Eep\\_00154\]](#page-45-3) Definition of mandatory interfaces in module Eep [\[SWS\\_Eep\\_00155\]](#page-45-4) Definition of optional interfaces in module Eep

[\[SWS\\_Eep\\_00225\]](#page-30-6) Definition of datatype Eep\_ConfigType [\[SWS\\_Eep\\_00226\]](#page-31-4) Definition of datatype Eep\_AddressType [\[SWS\\_Eep\\_00227\]](#page-31-5) Definition of datatype Eep\_LengthType

<span id="page-78-4"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Eep\\_00138\]](#page-30-4) Definition of imported datatypes of module Eep

<span id="page-78-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Added Specification Items in R23-11**

**Table B.2: Changed Specification Items in R23-11**

79 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-79-0"></span>**B.2 Traceable item history of this document according to AU-**

**Table B.3: Added Specification Items in R24-11**

**Table B.4: Deleted Specification Items in R24-11**

80 of 80 Document ID 21: AUTOSAR\_CP\_SWS\_EEPROMDriver

[\[ECUC\\_Eep\\_00207\]](#page-65-3) Definition of EcucChoiceReferenceDef EepExternalContainerRef

**TOSAR Release R24-11**

**Number Heading**

**Number Heading**

none

<span id="page-79-1"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-79-2"></span>**B.2.2 Changed Specification Items in R24-11**

<span id="page-79-3"></span>**B.2.3 Deleted Specification Items in R24-11**

[ECUC\_Eep\_00176] Definition of EcucReferenceDef EepSpiReference