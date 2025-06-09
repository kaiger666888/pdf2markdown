• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Changed Document Status from

• Improved the structure of the 'error

• Changed Document Status from

• Introduction of a new CRC-16 with

• Introduction of a new CRC-64 for

• Corrected the magic check for the

CRC32 and CRC32P4

editorial changes

editorial changes

Final to published

• No content changes

Final to published

• Editorial changes

• Editorial changes

E2E Profile 7 • Editorial changes

the polynomial 0x8005

sections'

**Document Title** Specification of CRC Routines

**Document Change History**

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

2016-11-30 4.3.0

2015-07-31 4.2.2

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

1 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

**Document Identification No** 16

• Introduction of a new CRC-32 with the polynomial 0xF4ACFB13

• CRC32 IEEE 802.3 check values

• Removed chapter(s) on change

• Removal of debugging concept

• The GetVersionInfo API is always

• New parameter added to APIs in or-der to chain CRC computations • CRC check values corrected and checked values better explained

• Introduction of a new CRC-8 with the

• CRC-8 is now compliant to SAE

• Separated CRC requirements from Memory Services Requirements

• Separated CRC requirements from Memory Services Requirements

• CRC magic check added

• Legal disclaimer revised

• CRC8 management added

• CRC8 management added

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

polynomial 2Fh

J1850

extended

• New examples on how to use CRC routines and clarifications concerning

• Editorial changes

• Editorial changes

• Editorial changes

documentation

CCITT standard

available

corrected

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

• Crc\_CalculateCRC16 and Crc\_CalculateCRC32 APIs, Crc\_DataPtr parameter : void pointer changed to uint8 pointer

• Document structure adapted to

• Requirements traceability update • Reentrancy at calculating CRC with

common Release 2.0 SWS Template

• Legal disclaimer revised

• UML model introduction

hardware support

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration • Initial Release

3 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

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

[7 Functional specification](#page-18-0) 19

[7.1 Basic Concepts of CRC Codes](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 Mathematical Description](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [7.1.2 Euclidian Algorithm for Binary Polynomials and Bit-Sequences](#page-20-0) 21 [7.1.3 CRC calculation, Variations and Parameter](#page-21-0) . . . . . . . . . . 22 [7.2 Standard parameters](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 8-bit CRC calculation](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1.1 8-bit SAE J1850 CRC Calculation](#page-23-1) . . . . . . . . . . . 24 [7.2.1.2 8-bit 0x2F polynomial CRC Calculation](#page-24-0) . . . . . . . . 25 [7.2.2 16-bit CRC calculation](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.2.1 16-bit CCITT-FALSE CRC16](#page-25-1) . . . . . . . . . . . . . . 26 [7.2.2.2 16-bit 0x8005 polynomial CRC calculation](#page-26-0) . . . . . . 27 [7.2.3 32-bit CRC calculation](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.3.1 32-bit Ethernet CRC Calculation](#page-26-2) . . . . . . . . . . . 27 [7.2.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation](#page-27-0) . . 28 [7.2.4 64-bit CRC calculation](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.4.1 64-bit ECMA polynomial CRC calculation](#page-28-1) . . . . . . 29

[7.3 General behavior](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4 Version check](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5 Debugging concept](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6 Error Classification](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6.1 Development Errors](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6.2 Runtime Errors](#page-30-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6.3 Transient Faults](#page-30-6) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6.4 Production Errors](#page-30-7) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6.5 Extended Production Errors](#page-31-0) . . . . . . . . . . . . . . . . . . . 32

[8 API specification](#page-32-0) 33

5 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

[8.1 Imported types](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.2 Type definitions](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3 Function definitions](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 8-bit CRC Calculation](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.1.1 8-bit SAE J1850 CRC Calculation](#page-36-1) . . . . . . . . . . . 37 [8.3.1.2 8-bit 0x2F polynomial CRC Calculation](#page-37-0) . . . . . . . . 38 [8.3.2 16-bit CRC Calculation](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [8.3.2.1 16-bit CCITT-FALSE CRC16](#page-38-1) . . . . . . . . . . . . . . 39 [8.3.2.2 16-bit 0x8005 polynomial CRC calculation](#page-39-0) . . . . . . 40 [8.3.3 32-bit CRC Calculation](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [8.3.3.1 32-bit Ethernet CRC Calculation](#page-40-1) . . . . . . . . . . . 41 [8.3.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation](#page-41-0) . . 42 [8.3.4 64-bit CRC Calculation](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [8.3.4.1 64-bit 0x42F0E1EBA9EA3693 polynomial CRC cal-](#page-42-1)

[culation](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . 43

[8.3.5 Crc\\_GetVersionInfo](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.4 Callback notifications](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.5 Scheduled functions](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6 Expected interfaces](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.1 Mandatory interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.2 Optional interfaces](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.3 Configurable interfaces](#page-44-2) . . . . . . . . . . . . . . . . . . . . . 45 [8.7 Service Interfaces](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[9 Sequence diagrams](#page-45-0) 46

[10 Configuration specification](#page-49-0) 50

[A Not applicable requirements](#page-57-0) 58

[B History of Constraints and Specification Items](#page-58-0) 59

6 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

[B.1 Differences between R22-11 and R21-11](#page-58-1) . . . . . . . . . . . . . . . . 59 [B.1.1 Added Traceables in R22-11](#page-58-2) . . . . . . . . . . . . . . . . . . 59 [B.1.2 Changed Traceables in R22-11](#page-58-3) . . . . . . . . . . . . . . . . . 59 [B.1.3 Deleted Traceables in R22-11](#page-58-4) . . . . . . . . . . . . . . . . . 59

[10.1 How to read this chapter](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.1.1 Configuration and configuration parameters](#page-49-2) . . . . . . . . . . 50 [10.1.2 Containers](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2 Containers and configuration parameters](#page-51-0) . . . . . . . . . . . . . . . . . 52 [10.2.1 Crc](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.3 Published Information](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[9.1 Crc\\_CalculateCRC8\(\)](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.2 Crc\\_CalculateCRC8H2F\(\)](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.3 Crc\\_CalculateCRC16\(\)](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.4 Crc\\_CalculateCRC16ARC\(\)](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.5 Crc\\_CalculateCRC32\(\)](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.6 Crc\\_CalculateCRC32P4\(\)](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.7 Crc\\_CalculateCRC64\(\)](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49

<span id="page-6-0"></span>**1 Introduction and functional overview**

The CRC library contains the following routines for CRC calculation:

Basic Software module CRC.

• CRC8: SAEJ1850

• CRC64: CRC-64-ECMA

lowing calculation methods are possible:

• CRC16

• CRC32

time

• CRC8H2F: CRC8 0x2F polynomial

• CRC32P4: CRC32 0xF4ACFB13 polynomial

This specification specifies the functionality, API and the configuration of the AUTOSAR

For all routines (CRC8, CRC8H2F, CRC16, CRC32, CRC32P4 and CRC64), the fol-

• Table based calculation: Fast execution, but larger code size (ROM table)

• Runtime calculation: Slower execution, but small code size (no ROM table)

• Hardware supported CRC calculation (device specific): Fast execution, less CPU

All routines are re-entrant and can be used by multiple applications at the same time. Hardware supported CRC calculation may be supported by some devices in the future.

7 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

Abbreviation / Acronym: Description:

CRC Cyclic Redundancy Check ALU Arithmetic Logic Unit

The glossary below includes acronyms and abbreviations relevant to the CRC module

8 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-8-6"></span>[4] Requirements on Libraries AUTOSAR\_SRS\_Libraries

[E&type=items](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-7"></span>[5] ITU-T Recommendation X.25: Interface between Data Terminal Equipment (DTE) and Data Circuit-terminating Equipment (DCE) for terminals operating in the

[http://www.itu.int/rec/dologin\\_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

packet mode and connected to public data networks by dedicated circuit

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

<span id="page-8-5"></span>[3] General Requirements on Basic Software Modules

<span id="page-8-9"></span><span id="page-8-8"></span>[6] 32-bit cyclic redundancy codes for Internet applications

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

[https://en.wikipedia.org/wiki/Cyclic\\_redundancy\\_check](https://en.wikipedia.org/wiki/Cyclic_redundancy_check)

[7] Listing of CRCs, including CRC-64-ECMA

<span id="page-8-10"></span>[8] Layered Software Architecture

<span id="page-8-12"></span>[10] List of Basic Software Modules

<span id="page-8-2"></span>**3.2 Related specification**

General], which is also valid for CRC.

quired specification for AUTOSAR CRC Library.

<span id="page-8-11"></span>[9] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_TR\_BSWModuleList

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-9-1"></span>**4.1 Limitations**

No known limitations.

No restrictions.

<span id="page-10-0"></span>**5 Dependencies to other modules**

11 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

There are no dependencies to other modules.

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

<span id="page-11-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[3\]](#page-8-5) and [\[4\]](#page-8-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

modules above the µC

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

hardware in a separate initialization function

Basic SW module shall be readable for human beings

shall provide a hardware

by a function defined in a common API in the Basis-SW

service routines shall be done by the Operating System, complex drivers or modules

shall provide information about their dependency from faults, signal qualities, driver demands

12 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

abstraction layer

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

common standard.

<span id="page-11-6"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-11-10"></span>**[SRS\_BSW\_00006]** The source code of software

dependent.

<span id="page-11-9"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-11-11"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

<span id="page-11-12"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-11-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-11-8"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-11-4"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-11-5"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-11-7"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-11-3"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-11-1"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

**Requirement Description Satisfied by**

Modules shall only export information needed by other

Modules shall use only

native C data types

platform independent

AUTOSAR data types instead of

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

<span id="page-12-8"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

parameters for validity

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime

Modules shall check passed API

routines and functions that are running in interrupt context shall

<span id="page-12-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

13 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-12-2"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

built inside the Basic Software Modules shall be compatible with the strategy used in the

<span id="page-12-14"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-12-6"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

modules

<span id="page-12-9"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-12-10"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-12-3"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-12-11"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software

convention

the C file

keyword

<span id="page-12-5"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-12-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-1"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-12-7"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-12-13"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

be kept short

<span id="page-12-15"></span>**[SRS\_BSW\_00321]** The version numbers of

<span id="page-12-12"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

**Requirement Description Satisfied by**

strictly separate error and status

shall be specified if it is called from interrupt context or not

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

Modules shall allow the enabling/disabling of detection and reporting of development

target and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be

14 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-13-12"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

<span id="page-13-15"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

the meta data

convention

<span id="page-13-1"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-13-2"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-13-14"></span>**[SRS\_BSW\_00341]** Module documentation shall

<span id="page-13-4"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-13-5"></span>**[SRS\_BSW\_00343]** The unit of time for specification

<span id="page-13-0"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-13-6"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

header file

<span id="page-13-9"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

<span id="page-13-8"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

header

void

<span id="page-13-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-13-10"></span>**[SRS\_BSW\_00353]** All integer type definitions of

code, even mixed

physical time unit

link-time configuration

<span id="page-13-3"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-13-13"></span>**[SRS\_BSW\_00333]** For each callback function it

<span id="page-13-7"></span>**[SRS\_BSW\_00335]** Status values naming

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

**Requirement Description Satisfied by**

Modules callback functions shall avoid return types other than

Modules callback functions are allowed to have parameters

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software

Module shall be named according the defined

report wake-up reasons

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

<span id="page-14-10"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

configuration and conditions for

group configuration parameters that are defined for the same

specifications shall list all configuration parameter

<span id="page-14-3"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

15 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

be loaded after the code

least in the description

detecting an error

<span id="page-14-14"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

<span id="page-14-15"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software

<span id="page-14-9"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-14-12"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

boolean type

<span id="page-14-8"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-14-13"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-14-0"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-14-1"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-14-11"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-14-2"></span>**[SRS\_BSW\_00388]** Containers shall be used to

object

<span id="page-14-4"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-14-5"></span>**[SRS\_BSW\_00398]** The link-time configuration is

dependencies

before linking

<span id="page-14-6"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-14-7"></span>**[SRS\_BSW\_00400]** Parameter shall be selected

started

void if possible

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_00011\]](#page-43-4) [\[SWS\\_Crc\\_00017\]](#page-43-5)

[\[SWS\\_Crc\\_00011\]](#page-43-4) [\[SWS\\_Crc\\_00017\]](#page-43-5)

[\[SWS\\_Crc\\_00050\]](#page-55-1)

**Requirement Description Satisfied by**

instances of configuration parameters shall be available

version information

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from

Modules shall apply a naming rule for enabling/disabling the

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

16 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-15-5"></span>**[SRS\_BSW\_00401]** Documentation of multiple

<span id="page-15-2"></span>**[SRS\_BSW\_00402]** Each module shall provide

<span id="page-15-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-15-4"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-15-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-15-0"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-15-12"></span>**[SRS\_BSW\_00409]** All production code error ID

<span id="page-15-14"></span>**[SRS\_BSW\_00410]** Compiler switches shall have

<span id="page-15-1"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-15-15"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-15-6"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-15-11"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-15-10"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

Dem

<span id="page-15-8"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

enter a wait state

<span id="page-15-9"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-15-13"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

module is called

Dem configuration

existence of the API

single parameter

defined values

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_00019\]](#page-38-2) [\[SWS\\_Crc\\_00020\]](#page-40-2) [\[SWS\\_Crc\\_00021\]](#page-43-6) [\[SWS\\_Crc\\_00031\]](#page-36-2) [\[SWS\\_Crc\\_00043\]](#page-37-1) [\[SWS\\_Crc\\_00058\]](#page-41-1) [\[SWS\\_Crc\\_00061\]](#page-42-2) [\[SWS\\_Crc\\_00071\]](#page-39-1)

[\[SWS\\_Crc\\_00019\]](#page-38-2) [\[SWS\\_Crc\\_00020\]](#page-40-2) [\[SWS\\_Crc\\_00021\]](#page-43-6) [\[SWS\\_Crc\\_00031\]](#page-36-2) [\[SWS\\_Crc\\_00043\]](#page-37-1) [\[SWS\\_Crc\\_00058\]](#page-41-1) [\[SWS\\_Crc\\_00061\]](#page-42-2) [\[SWS\\_Crc\\_00071\]](#page-39-1)

[\[SWS\\_Crc\\_00019\]](#page-38-2) [\[SWS\\_Crc\\_00020\]](#page-40-2) [\[SWS\\_Crc\\_00021\]](#page-43-6) [\[SWS\\_Crc\\_00031\]](#page-36-2) [\[SWS\\_Crc\\_00043\]](#page-37-1) [\[SWS\\_Crc\\_00058\]](#page-41-1) [\[SWS\\_Crc\\_00061\]](#page-42-2) [\[SWS\\_Crc\\_00071\]](#page-39-1)

**Requirement Description Satisfied by**

template shall provide means to model the defined trigger conditions of schedulable

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

library functions shall not be

before all BSW modules and

<span id="page-16-6"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

<span id="page-16-3"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-16-4"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined

<span id="page-16-5"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its

<span id="page-16-7"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

BSW Scheduler

application SW-Cs

until the shutdown

through a port interface

header file with its public

name, the behavior and the parameters shall not evolve once it is a part of an AUTOSAR

specific types in the library header file if and only if they are not yet defined by AUTOSAR

names shall start with "Library

17 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-16-8"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-16-9"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

<span id="page-16-10"></span>**[SRS\_LIBS\_00002]** A library shall be operational

<span id="page-16-11"></span>**[SRS\_LIBS\_00003]** A library shall be operational

<span id="page-16-12"></span>**[SRS\_LIBS\_00004]** Using libraries shall not pass

<span id="page-16-0"></span>**[SRS\_LIBS\_00005]** Each library shall provide one

<span id="page-16-13"></span>**[SRS\_LIBS\_00007]** Using a library should be

interface

<span id="page-16-14"></span>**[SRS\_LIBS\_00008]** For a given function prototype

<span id="page-16-1"></span>**[SRS\_LIBS\_00009]** All library functions shall be re-entrant

<span id="page-16-15"></span>**[SRS\_LIBS\_00010]** A library shall define its own

<span id="page-16-2"></span>**[SRS\_LIBS\_00011]** All function names and type

short name\_"

documented

final release

configurable

order or sequence

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[\[SWS\\_Crc\\_00009\]](#page-38-3) [\[SWS\\_Crc\\_00010\]](#page-40-3) [\[SWS\\_Crc\\_00033\]](#page-36-3) [\[SWS\\_Crc\\_00045\]](#page-37-2) [\[SWS\\_Crc\\_00060\]](#page-41-2) [\[SWS\\_Crc\\_00065\]](#page-42-3)

[\[SWS\\_Crc\\_00019\]](#page-38-2) [\[SWS\\_Crc\\_00020\]](#page-40-2) [\[SWS\\_Crc\\_00031\]](#page-36-2) [\[SWS\\_Crc\\_00043\]](#page-37-1) [\[SWS\\_Crc\\_00058\]](#page-41-1) [\[SWS\\_Crc\\_00061\]](#page-42-2)

[\[SWS\\_Crc\\_00002\]](#page-25-2) [\[SWS\\_Crc\\_00003\]](#page-26-3) [\[SWS\\_Crc\\_00015\]](#page-38-4) [\[SWS\\_Crc\\_00016\]](#page-40-4) [\[SWS\\_Crc\\_00030\]](#page-23-2) [\[SWS\\_Crc\\_00032\]](#page-36-4) [\[SWS\\_Crc\\_00042\]](#page-24-1) [\[SWS\\_Crc\\_00044\]](#page-37-3) [\[SWS\\_Crc\\_00052\]](#page-23-3) [\[SWS\\_Crc\\_00053\]](#page-24-2) [\[SWS\\_Crc\\_00054\]](#page-25-3) [\[SWS\\_Crc\\_00055\]](#page-27-1) [\[SWS\\_Crc\\_00056\]](#page-27-2) [\[SWS\\_Crc\\_00057\]](#page-28-2) [\[SWS\\_Crc\\_00059\]](#page-41-3) [\[SWS\\_Crc\\_00062\]](#page-28-3) [\[SWS\\_Crc\\_00063\]](#page-29-0) [\[SWS\\_Crc\\_00064\]](#page-42-4) [\[SWS\\_Crc\\_00067\]](#page-26-4) [\[SWS\\_Crc\\_00068\]](#page-26-5)

[\[SWS\\_Crc\\_00009\]](#page-38-3) [\[SWS\\_Crc\\_00010\]](#page-40-3) [\[SWS\\_Crc\\_00033\]](#page-36-3) [\[SWS\\_Crc\\_00045\]](#page-37-2) [\[SWS\\_Crc\\_00060\]](#page-41-2) [\[SWS\\_Crc\\_00065\]](#page-42-3)

[\[SWS\\_Crc\\_00072\]](#page-32-4)

[\[SWS\\_Crc\\_00070\]](#page-39-2)

[\[SWS\\_Crc\\_00071\]](#page-39-1)

[\[SWS\\_Crc\\_00069\]](#page-39-3)

[\[SWS\\_Crc\\_00070\]](#page-39-2)

**Requirement Description Satisfied by**

structure shall be allowed

check at runtime of the value of input parameters, shall be listed

the microcontroller so that the library code is shared between

non-AUTOSAR library available

different calculation methods, optimizing either performance or

step-by-step-wise calculation of

<span id="page-17-5"></span>**[SRS\_LIBS\_00012]** Passing parameters with

<span id="page-17-6"></span>**[SRS\_LIBS\_00013]** The error cases, resulting in the

in SWS

<span id="page-17-7"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure

all callers

<span id="page-17-9"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided

<span id="page-17-1"></span>**[SRS\_LIBS\_00018]** A library function may only call

<span id="page-17-3"></span>**[SRS\_LIBS\_08518]** The CRC Library shall provide

<span id="page-17-2"></span>**[SRS\_LIBS\_08521]** All CRC routines shall allow

<span id="page-17-0"></span>**[SRS\_LIBS\_08525]** The CRC library shall support

<span id="page-17-4"></span>**[SRS\_LIBS\_08526]** The CRC Library shall support

calculation

polynomials

on the market

library functions

memory usage

a large data block

the standard generator

current standards of CRC

18 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-17-8"></span>**[SRS\_LIBS\_00016]** A SW-C may use a

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-2"></span>**7.1.1 Mathematical Description**

n as a multiple of 16 respectively 32).

For simplicity, we will write ab instead of a ∗ b

*ments* and give the simplified notation of it.

*(ex. 1)* p1(X) = 1bX<sup>3</sup> + 0bX<sup>2</sup> + 1bX<sup>1</sup> + 0bX<sup>0</sup> = X<sup>3</sup> + X

*(ex. 2)* p2(X) = 1bX<sup>2</sup> + 1bX<sup>1</sup> + 1bX<sup>0</sup> = X<sup>2</sup> + X<sup>1</sup> + 1b

able in the ALU of any CPU.

bit as

the bits i.e.

. . . r1X + r<sup>0</sup>

C(X) = X<sup>k</sup>

. . . + r1X + r<sup>0</sup>

C(X) = X<sup>k</sup>D(X) ⊕ R(X)

This mapping is one-to-one.

<span id="page-18-1"></span>**7.1 Basic Concepts of CRC Codes**

Let D be a bitwise representation of data with a total number of n bit, i.e.

D = (dn−1, dn−2, dn−3, . . . , d1, d0),

with d0, d1, . . . = 0b, 1b. The corresponding Redundant Code C is represented by n + k

C = (D, R) = (dn−1, dn−2, dn−3, . . . , d2, d1, d0, rk−1, . . . , r2, r1, r0)

with r0, r1, . . . = 0b, 1b and R = (rk−1, . . . , r2, r1, r0). The code is simply a concatenation of the data and the redundant part. (For our application, we will chose k = 16, 32 and

CRC-Algorithms are related to *polynomials* with coefficients in the finite *field of two*

The ⊕ operation is identified as the binary operation *exclusive-or*, that is usually avail-

⊕ 0b 1b ∗ 0b 1b 0b 0b 1b 0b 0b 0b 1b 1b 0b 1b 0b 1b

We introduce some examples for *polynomials* with coefficients in the *field of two ele-*

Any code word, represented by n + k bit can be mapped to a polynomial of order

n + k − 1 with coefficients in the field of two elements. We use the intuitive mapping of

C(X) = dn−1X<sup>k</sup>+n−<sup>1</sup>+dn−2X<sup>k</sup>+n−<sup>2</sup>+. . . +d2X<sup>k</sup>+2+d1X<sup>k</sup>+1+d0X<sup>k</sup>+rk−1X<sup>k</sup>−<sup>1</sup>+rk−2X<sup>k</sup>−<sup>2</sup>+

19 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

(dn−1X<sup>n</sup>−<sup>1</sup> + dn−2X<sup>n</sup>−<sup>2</sup> + . . . + d2X<sup>2</sup> + d1X<sup>1</sup> + d0) + rk−1X<sup>k</sup>−<sup>1</sup> + rk−2X<sup>k</sup>−<sup>2</sup> +

*element*, using arithmetic operations ⊕ and ∗ according to the following tables.

A certain space CRC<sup>G</sup> of *Cyclic Redundant Code Polynomials* is defined to be a multiple of a given *Generator Polynomial* G(X) = X<sup>k</sup> + gk−1X<sup>k</sup>−<sup>1</sup> + gk−2X<sup>k</sup>−<sup>2</sup> + . . . + g2X<sup>2</sup> + g1X + g0. By definition, for any code polynomial C(X) in CRC<sup>G</sup> there is a polynomial

C(X) = G(X)M(X)

For a fixed irreducible (i.e. prime-) polynomial G(X), the mapping M(X) → C(X) is one-to-one. Now, how are data of a given codeword verified? This is basically a division of polynomials, using the *Euclidian Algorithm*. In practice, we are not interested in M(X), but in the *remainder* of the division, C(X) mod G(X). For a correct code word *C*, this remainder has to be *zero*, C(X) mod G(X) = 0. If this is not the case - there is an error in the codeword. Given G(X) has some additional algebraic properties, one

Calculating the code word from the data can also be done with the *Euclidian Algorithm*. For a given data polynomial D(x) = dn−1X<sup>n</sup>−<sup>1</sup> + dn−2X<sup>n</sup>−<sup>2</sup> + . . . + d1X<sup>1</sup> + d<sup>0</sup> and the

We denote that the order of the Polynomial R(X) is less than the order of G(X), so the

R(X) mod G(X) = R(X)

For polynomial R(X) with coefficients in the finite field with two elements we have the remarkable property R(X) + R(X) = 0. If we add R(X) on both sides of equation [7.1](#page-19-0)

The important implication is that the redundant part of the requested code can be determined by using the Euclidian Algorithm for polynomials. At present, any CRC calculation method is a more or less sophisticated variation of this basic algorithm.

1. The construction principle of CRC Codes is based on polynomials with coefficients in the finite field of two elements. The ⊕ operation of this field is identical

20 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

Up to this point, the propositions on CRC Codes are summarized as follows:

<sup>k</sup>D(X) mod G(X)

<sup>k</sup>D(X) ⊕ R(X) = M(X)G(X)

<sup>k</sup>D(X)] mod G(X) ⊕ R(X) mod G(X) (7.1)

can determine the error-location and correct the codeword.

C(X) = X

Performing the operation modG(X) on both sides, one obtains

R(X) = X

to the binary operation "XOR" (exclusive or)

corresponding code polynomial C(X) we have

<span id="page-19-0"></span>0 = C(X) mod G(X) = [X

modulo division gives zero with remainder R(X):

M(X) with

we obtain

2. There is a natural mapping of bit-sequences into this space of polynomials.

modulo a given generator polynomial.

**Euclidian Algorithm - Recursive**

Let Pn+1(X) be of maximum order n + 1.

If n < k, then choose Rn(X) = Pn(X) and M<sup>n</sup> = 0.

Choose Rn+1(X) = Pn+1(X) mod Q(X) and Mn+1(X) so that

With Pn+1(X) − Pn(X) = pn+1Q(X)X<sup>n</sup>−k+1 we obtain:

Rn+1(X) − Rn(X) = Q(X)[pn+1X

Rn+1(X) − Rn(X) = pn+1Q(X)X

(Termination of recursion)

(Recursion n + 1 → n)

maximum order n. Then

**Proof of recursion**

achieve error-detection and eventually error-correction.

<span id="page-20-0"></span>**7.1.2 Euclidian Algorithm for Binary Polynomials and Bit-Sequences**

3. Both calculation and verification of the CRC code polynomial is based on division

4. This generator polynomial has to have certain algebraic properties in order to

Given a Polynomial Pn(X) = pnX<sup>n</sup> +pn−1X<sup>n</sup>−<sup>1</sup> +. . . +p2X<sup>2</sup> +p1X +p<sup>0</sup> with coefficients in the finite field of two elements. Let Q(X) = X<sup>k</sup> +qk−1X<sup>k</sup>−<sup>1</sup> +qk−2X<sup>k</sup>−<sup>2</sup> +. . . +q2X<sup>2</sup> + q1X + q<sup>0</sup> be another polynomial of exact order k > 0. Let Rn(X) be the remainder of the polynomial division of maximum order k − 1 and Mn(X) corresponding so that

Rn(X) ⊕ Mn(X)Q(X) = Pn(X)

If n + 1 >= k calculate Pn(X) = Pn+1(X) − pn+1Q(X)X<sup>n</sup>−k+1. This polynomial is of

Pn+1(X) mod Q(X) = Pn(X) mod Q(X)

Rn+1(X) ⊕ Mn+1(X)Q(X) = Pn+1(X)

21 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<sup>n</sup>−k+1 + Mn(X)Q(X) − Mn+1(X)Q(X)

<sup>n</sup>−k+1 + Mn(X) − Mn+1(X)]

Then Rn+1(X) − Rn(X) = Pn+1(X) − Mn+1(X)Q(X) − Pn(X) ⊕ Mn(X)Q(X).

<sup>n</sup>−k+1 (7.3)

Rn+1(X) = Rn(X) (7.2)

On the left side, there is a polynomial of maximum order k−1. On the right side Q(X) is of exact order k. This implies that both sides are trivial and equal to zero. One obtains

Mn+1(X) = Mn(X) + pn+1X

(X) = X<sup>4</sup> + X<sup>2</sup> + X + 1b; Q(X) = X<sup>2</sup> + X + 1b; n = 4; k = 2

Based on the Euclidian Algorithm, some variations have been developed in order to improve the calculation performance. All these variations do not improve the capability to detect or correct errors - the so-called Hamming Distance of the resulting code is determined only by the generator polynomial. Variations simply optimize for different

1. Rule for Mapping of Data to a bit sequence (dn−1, dn−2, dn−3, . . . , d1, d0) and the

5. Rule for mapping the resulting CRC-remainder R(X) to codeword. (Standard or

• Perform Euclidian Algorithm on X<sup>k</sup> D(X) + X<sup>n</sup>−k−<sup>1</sup>S(X) + A(X) and determine

22 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

corresponding data polynomial D(X) (standard or reflected data).

4. Appendix A(X), also called XOR-value for modifying the final result.

P3(X) = X<sup>4</sup> + X<sup>2</sup> + X + 1b − 1b(X<sup>2</sup> + X + 1b)X<sup>2</sup> = X<sup>3</sup> + X + 1b

P2(X) = X<sup>3</sup> + X + 1b − 1bX(X<sup>2</sup> + X + 1b) = X<sup>2</sup> + 1b

<span id="page-21-0"></span>**7.1.3 CRC calculation, Variations and Parameter**

CRC-Calculation methods are characterized as follows:

3. Start value and corresponding Polynomial S(X)

The calculation itself is organized in the following steps

R(X) = [X<sup>k</sup>D(X) + X<sup>n</sup>−k−<sup>1</sup>S(X) + A(X)] mod G(X)

R(X) = P(X) mod Q(X) = R1(X) = P1(X) = X

P1(X) = X<sup>2</sup> + 1 − 1b(X<sup>2</sup> + X + 1) = X

2. Generator polynomial G(X)

reflected data)

• Map Data to D(X)

• Map D(X), R(X) to codeword

(end of proof)

**Example 7.1**

4

implementing ALUs.

P(X) = P

<span id="page-22-0"></span>**7.2 Standard parameters**

rithm.

CRC32.

**Example 7.2**

used for 8-bit, 16-bit and 32-bit CRC calculation.

returned as the official checksum.

This section gives a rough overview on the standard parameters that are commonly

• Polynomial: Defines the generator polynomial which is used for the CRC algo-

• Input data reflected: Defines whether the bits of each input byte are reflected

• Result data reflected: Similar to "Input data reflected" this parameter defines whether the bits of the CRC result are reflected (see definition below). The result is reflected over 8-bit for a CRC8, over 16-bit for a CRC16 and over 32-bit for a

• XOR value: This Value is XORed to the final register value before the value is

• Check: This field is a check value that can be used as a weak validator of implementations of the algorithm. The field contains the checksum obtained when the ASCII values '1' '2' '3' '4' '5' '6' '7' '8' '9' corresponding to values 31h 32h 33h 34h

• Magic check: The CRC checking process calculates the CRC over the entire data block, including the CRC result. An error-free data block will always result in the unique constant polynomial (magic check) - representing the CRC-result XORed

Magic check calculation of SAE-J1850 CRC8 (see detailed parameters in

**–** Magic check = CRC-result XORed with 'XOR value': C4h = 3Bh xor FFh

*Data reflection*: It is a reflection on a bit basis where data bits are written in the reverse

nX−1 i=0

23 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

x<sup>i</sup> × 2

n−i−1

• CRC result width: Defines the result data width of the CRC calculation.

• Initial value: Defines the start condition for the CRC algorithm.

35h 36h 37h 38h 39h is fed through the specified algorithm.

• CRC generation: CRC over 00h 00h 00h 00h, start value FFh:

• CRC check: CRC over 00h 00h 00h 00h 59h, start value FFh:

reflectn(x) =

with 'XOR value'- regardless of the data block content.

[\[SWS\\_Crc\\_00030\]](#page-23-2)) over data bytes 00h 00h 00h 00h:

**–** CRC-result = 59h

**–** CRC-result = 3Bh

order. The formula is:

before being processed (see definition below).

where x is the data and n the number of data bits.

10002).

<span id="page-23-0"></span>**7.2.1 8-bit CRC calculation**

See Table [7.1.](#page-23-4)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-23-5"></span>See Table [7.2.](#page-23-5)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-23-4"></span>CRC result width: 8 bits Polynomial: 1Dh Initial value: FFh Input data reflected: No Result data reflected: No XOR value: FFh Check: 4Bh Magic check: C4h **Table 7.1: SAE-J1850 CRC8 Polynomial**

following table:

<span id="page-23-1"></span>**7.2.1.1 8-bit SAE J1850 CRC Calculation**

E.g. The reflection<sup>16</sup> of 2D<sup>16</sup> (n = 8) (001011012) is B4<sup>16</sup> (101101002)

is 1E6A2C48<sup>16</sup> (0001 1110 0110 1010 0010 1100 0100 10002).

The reflection<sup>16</sup> of 12345678<sup>16</sup> (n = 16) (0001 0010 0011 0100 0101 0110 0111 10002)

The reflection<sup>32</sup> of 123456789ABCDEF0 (n = 32) (0001 0010 0011 0100 0101 0110 0111 1000 1001 1010 1011 1100 1101 1110 1111 00002) is 0F7B3D591E6A2C48<sup>16</sup> (0000 1111 0111 1011 0011 1101 0101 1001 0001 1110 0110 1010 0010 1100 0100

The reflection<sup>8</sup> of 123456789ABCDEF0 (n = 8) (0001 0010 0011 0100 0101 0110 0111 1000 1001 1010 1011 1100 1101 1110 1111 00002) is 84C2A6E195D3B7F0<sup>16</sup> (1000 0100 1100 0010 1010 0110 1110 0001 1001 0101 1101 0011 1011 0111 1111 00002).

<span id="page-23-2"></span>**[SWS\_Crc\_00030]** dThe [Crc\\_CalculateCRC8](#page-36-5) function of the CRC module shall implement the CRC8 routine based on the SAE-J1850 CRC8 Standard, according to the

<span id="page-23-3"></span>**[SWS\_Crc\_00052]** dThe [Crc\\_CalculateCRC8](#page-36-5) function of the CRC module shall pro-

00 00 00 00 59 F2 01 83 37 0F AA 00 55 79 00 FF 55 11 B8 5

24 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

**Data bytes (hexadecimal) CRC**

vide the following CRC results, according to the following table:

4

33 22 55 AA BB CC DD EE FF CB 92 6B 55 8C FF FF FF FF 74 **Table 7.2: Crc\_CalculateCRC8 results**

<span id="page-24-1"></span>**[SWS\_Crc\_00042]** dThe [Crc\\_CalculateCRC8H2F](#page-37-4) function of the CRC module shall implement the CRC8 routine based on the generator polynomial 0x2F, according to the

<span id="page-24-2"></span>**[SWS\_Crc\_00053]** dThe [Crc\\_CalculateCRC8H2F](#page-37-4) function of the CRC module shall

00 00 00 00 12 F2 01 83 C2 0F AA 00 55 C6 00 FF 55 11 77 33 22 55 AA BB CC DD EE FF 11 92 6B 55 33 FF FF FF FF 6C **Table 7.4: Crc\_CalculateCRC8H2F results**

25 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

**Data bytes (hexadecimal) CRC**

provide the following CRC results, according to the following table:

<span id="page-24-0"></span>**7.2.1.2 8-bit 0x2F polynomial CRC Calculation**

See Table [7.3.](#page-24-3)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-24-4"></span>See Table [7.4.](#page-24-4)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-24-3"></span>CRC result width: 8 bits Polynomial: 2Fh Initial value: FFh Input data reflected: No Result data reflected: No XOR value: FFh Check: DFh Magic check: 42h **Table 7.3: CRC8 Polynomial**

following table:

**Data bytes (hexadecimal) CRC**

<span id="page-25-0"></span>**7.2.2 16-bit CRC calculation**

<span id="page-25-1"></span>**7.2.2.1 16-bit CCITT-FALSE CRC16**

See Table [7.5.](#page-25-4)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

plement of the CCITT-FALSE CRC16).

and the resulting value is always 1D0Fh.

<span id="page-25-4"></span>CRC result width: 16 bits Polynomial: 1021h Initial value: FFFFh Input data reflected: No Result data reflected: No XOR value: 0000h Check: 29B1h Magic check: 0000h **Table 7.5: CCITT-FALSE CRC16 Polynomial**

<span id="page-25-5"></span>See Table [7.6.](#page-25-5)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

FALSE magic check.

Note concerning the standard document [\[5\]](#page-8-7):

<span id="page-25-2"></span>**[SWS\_Crc\_00002]** dThe CRC module shall implement the CRC16 routine based on

The computed FCS is equal to CRC16 XOR FFFFh when the frame is built (first com-

For the verification, the CRC16 (CCITT-FALSE) is computed on the same data + FCS,

Note that, if during the verification, the check would have been done on data + CRC16 (i.e. FCS XOR FFFFh) the resulting value would have been 0000h that is the CCITT-

<span id="page-25-3"></span>**[SWS\_Crc\_00054]** dThe [Crc\\_CalculateCRC16](#page-38-5) function of the CRC module shall

00 00 00 00 84C0 F2 01 83 D374 0F AA 00 55 2023 00 FF 55 11 B8F9 33 22 55 AA BB CC DD EE FF F53F 92 6B 55 0745 FF FF FF FF 1D0F **Table 7.6: Crc\_CalculateCRC16 results**

26 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

**Data bytes (hexadecimal) CRC**

provide the following CRC results, according to the following table:

the CCITT-FALSE CRC16 Standard, according to the following table:

<span id="page-26-0"></span>**7.2.2.2 16-bit 0x8005 polynomial CRC calculation**

16/ARC Standard, according to the following table:

CRC result width: 16 bits Polynomial: 8005h Initial value: 0000h Input data reflected: Yes Result data reflected: Yes XOR value: 0000h Check: BB3Dh Magic check: 0000h

**Table 7.7: CRC-16/ARC Polynomial**

<span id="page-26-7"></span>See Table [7.8.](#page-26-7)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-26-1"></span>**7.2.3 32-bit CRC calculation**

<span id="page-26-8"></span>See Table [7.9.](#page-26-8)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-26-2"></span>**7.2.3.1 32-bit Ethernet CRC Calculation**

CRC result width: 32 bits Polynomial: 04C11DB7h Initial value: FFFFFFFFh Input data reflected: Yes 5

<span id="page-26-6"></span>See Table [7.7.](#page-26-6)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-26-4"></span>**[SWS\_Crc\_00067]** dThe CRC module shall implement the CRC16 based on the CRC-

<span id="page-26-5"></span>**[SWS\_Crc\_00068]** dThe [Crc\\_CalculateCRC16ARC](#page-39-4) function of the CRC module

00 00 00 00 0000 F2 01 83 C2E1 0F AA 00 55 0BE3 00 FF 55 11 6CCF 33 22 55 AA BB CC DD EE FF AE98 92 6B 55 E24E FF FF FF FF 9401 **Table 7.8: Crc\_CalculateCRC16ARC results**

<span id="page-26-3"></span>**[SWS\_Crc\_00003]** dThe CRC module shall implement the CRC32 routine based on

27 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

the IEEE-802.3 CRC32 Ethernet Standard, according to the following table:

**Data bytes (hexadecimal) CRC**

shall provide the following CRC results, according to the following table:

4 Result data reflected: Yes

and the result.

<span id="page-27-3"></span>See Table [7.10.](#page-27-3)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-27-4"></span>See Table [7.11.](#page-27-4)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

XOR value: FFFFFFFFh Check: CBF43926h Magic check\*: DEBB20E3h **Table 7.9: IEEE-802.3 CRC32 Ethernet Polynomial**

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the input

<span id="page-27-1"></span>**[SWS\_Crc\_00055]** dThe [Crc\\_CalculateCRC32](#page-40-5) function of the CRC module shall

00 00 00 00 2144DF1C F2 01 83 24AB9D77 0F AA 00 55 B6C9B287 00 FF 55 11 32A06212 33 22 55 AA BB CC DD EE FF B0AE863D 92 6B 55 9CDEA29B FF FF FF FF FFFFFFFF **Table 7.10: Crc\_CalculateCRC32 results**

This 32-bit CRC function is described in [\[6\]](#page-8-8). It has an advantage with respect to the

<span id="page-27-2"></span>**[SWS\_Crc\_00056]** dThe CRC module shall implement the CRC32 routine using the

28 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

**Data bytes (hexadecimal) CRC**

provide the following CRC results, according to the following table:

<span id="page-27-0"></span>**7.2.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation**

Ethernet CRC - it has a Hamming Distance of 6 up to 4kB.

0xF4'AC'FB'13 polynomial, according to the following table:

CRC result width: 32 bits Polynomial: F4'AC'FB'13h Initial value: FFFFFFFFh Input data reflected: Yes Result data reflected: Yes

XOR value: FFFFFFFFh Check: 16'97'D0'6Ah Magic check\*: 90'4C'DD'BFh Hamming distance: 6, up to 4096 bytes (including CRC)

**Table 7.11: 0xF4'AC'FB'13 Polynomial**

FA'56'7D'89h

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the input

There are three notations for encoding the polynomial, so to clarify, all three notations

1 Polynomial as binary 0001'1111'0100'1010'1100'1111'1011'0001'0011

1. Normal representation with high bit = hex representation of polynomial as binary

<span id="page-28-2"></span>**[SWS\_Crc\_00057]** dThe [Crc\\_CalculateCRC32P4](#page-41-4) function of the CRC module shall

00 00 00 00 6FB32240h F2 01 83 4F721A25h 0F AA 00 55 20662DF8h 00 FF 55 11 9BD7996Eh 33 22 55 AA BB CC DD EE FF A65A343Dh 92 6B 55 EE688A78h FF FF FF FF FFFFFFFFh **Table 7.12: Crc\_CalculateCRC32P4 results**

This 64-bit CRC function is described in [\[7\]](#page-8-9). It has a good hamming distance of 4, for

<span id="page-28-3"></span>**[SWS\_Crc\_00062]** dThe CRC module shall implement the CRC64 routine using the

29 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

0x42'F0'E1'EB'A9'EA'36'93 polynomial, according to the following table:

**Data bytes (hexadecimal) CRC**

2 Normal representation with high bit 01'F4'AC'FB'13h 3 Normal representation F4'AC'FB'13h

2. Normal representation with high bit = Koopman representation \* 2 + 1

provide the following CRC results, according to the following table:

4 Reversed reciprocal representation (=Koopman

<span id="page-28-4"></span>See Table [7.12.](#page-28-4)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-28-0"></span>**7.2.4 64-bit CRC calculation**

See Table [7.13.](#page-29-1)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

long data (see below).

<span id="page-28-1"></span>**7.2.4.1 64-bit ECMA polynomial CRC calculation**

representation)

and the result.

are shown:

Notes:

<span id="page-29-1"></span>CRC result width: 64 bits

Input data reflected: Yes Result data reflected: Yes

4 Reversed reciprocal representation (=Koopman representation)

See Table [7.14.](#page-29-2)c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

and the result.

are shown:

Notes:

Polynomial: 42'F0'E1'EB'A9'EA'36'93h Initial value: FFFFFFFFFFFFFFFFh

XOR value: FFFFFFFFFFFFFFFFh Check: 99'5D'C9'BB'DF'19'39'FAh Magic check\*: 49'95'8C'9A'BD'7D'35'3Fh Hamming distance: 4, up to almost 8 GB

**Table 7.13: 0x42'F0'E1'EB'A9'EA'36'93 Polynomial**

2 Normal representation with high bit 01'42'F0'E1'EB'A9'EA'36'93h 3 Normal representation 42'F0'E1'EB'A9'EA'36'93h

provide the following CRC results, according to the following table:

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the input

There are three notations for encoding the polynomial, so to clarify, all three notations

1 Polynomial as binary 0001'0100'0010'1111'0000'1110'0001'1110'1011'1010'1001'

1. Normal representation with high bit = hex representation of polynomial as binary

<span id="page-29-0"></span>**[SWS\_Crc\_00063]** dThe [Crc\\_CalculateCRC64](#page-42-5) function of the CRC module shall

<span id="page-29-2"></span>00 00 00 00 F4A586351E1B9F4Bh F2 01 83 319C27668164F1C6h 0F AA 00 55 54C5D0F7667C1575h 00 FF 55 11 A63822BE7E0704E6h 33 22 55 AA BB CC DD EE FF 701ECEB219A8E5D5h 92 6B 55 5FAA96A9B59F3E4Eh FF FF FF FF FFFFFFFF00000000h **Table 7.14: Crc\_CalculateCRC64 results**

30 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

2. Normal representation with high bit = Koopman representation \* 2 + 1

1110'1010'0011'0110'1001'0011

A1'78'70'F5'D4'F5'1B'49h

**Data bytes (hexadecimal) CRC**

<span id="page-30-0"></span>**7.3 General behavior**

<span id="page-30-1"></span>**7.4 Version check**

None

BSW modules.

<span id="page-30-2"></span>**7.5 Debugging concept**

<span id="page-30-3"></span>**7.6 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-30-4"></span>**7.6.1 Development Errors**

<span id="page-30-5"></span>**7.6.2 Runtime Errors**

<span id="page-30-6"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-30-7"></span>**7.6.4 Production Errors**

There are no production errors.

Data blocks are passed to the CRC routines using the parameters "start address",

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

31 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

For details, refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

"size" and "start value". The return value is the CRC result.

<span id="page-31-0"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

32 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-32-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

**[SWS\_Crc\_00013]** dIf CRC routines are to be used as a library, the CRC modules' implementer shall develop the CRC module in a way that only those parts of the CRC

<span id="page-32-4"></span>**[SWS\_Crc\_00072]** dThe CRC library functions shall not call any BSW modules func-

<span id="page-32-5"></span>**[SWS\_Crc\_00014]** dThe CRC function (with parameter *Crc\_IsFirstCall* = TRUE) shall

1. As 'Initial value' of the CRC computation, uses the attribute 'Initial value' of the

2. If the attribute 'Input data reflected' of the polynomial is TRUE, then reflects input data (byte per byte) obtained via parameters *Crc\_DataPtr* and *Crc\_Length*:

Crc = P olynomialInitV al

Data = reflect8(Data) (in the case 'Input data reflected' is TRUE)

Crc = f(Data, Crc, P olynomial)

Crc = Crc ⊕ P olynomialXORV al

3. Compute the CRC over the data, the last CRC and the CRC polynomial:

4. Execute the XOR operation between crc and 'XOR value' of the polynomial:

33 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

code that are used by other modules are linked into the final binary.c*()*

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

<span id="page-32-1"></span>**8.1 Imported types**

<span id="page-32-2"></span>**8.2 Type definitions**

<span id="page-32-3"></span>**8.3 Function definitions**

do the following operations:

polynomial:

tions (e.g. the DET).c*[\(SRS\\_LIBS\\_00018\)](#page-17-1)*

<span id="page-32-6"></span>**[SWS\_Crc\_00018]** d

c*()*

None.

5. If the attribute 'Result data reflected' of the polynomial is TRUE, then reflect the

Crc = reflectCrcsize(Crc) (in the case 'Result data reflected' is TRUE)

return Crc

**[SWS\_Crc\_00041]** dThe CRC function (with parameter *Crc\_IsFirstCall* = FALSE) shall

1. As 'Initial value' of the CRC computation, uses the parameter Crc\_StartValueX (where X is 8, 8H2F, 16, 32, P4 or 64) that should be the CRC result of the last call. The result is then XORed with 'XOR value' and reflected if 'Result data

Crc = Crc\_StartV alueX ⊕ P olynomialXORV al

Crc = reflectCrcsize(Crc) (in the case 'Result data reflected' is TRUE)

3. give the *Crc\_StartValueX* parameter a don't care value (the initialization value is

4. give the *Crc\_IsFirstCall* parameter the value TRUE to inform the library that it is

3. give the *Crc\_StartValueX* parameter (X is 8, 8H2F, 16, 32, P4 or 64) the *CRC*

4. give the *Crc\_IsFirstCall* parameter the value *FALSE* to inform the library that it is

34 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

CRC (over 8, 16 or 32 bits, depending on the CRC size):

Steps 2 and 3 are performed as long as data are availablec*()*

reflected' of the polynomial is TRUE:

Steps 2 to 6 are identical to [\[SWS\\_Crc\\_00014\]](#page-32-5).c*()*

1. give a pointer to the data (*Crc\_DataPtr*)

known by the chosen algorithm)

For the subsequent calls the user has to:

*result of the previous call*

not the first call

1. give a pointer to the data (*Crc\_DataPtr*)

2. give the number of bytes of data (*Crc\_Length*)

the first or unique call

5. call the CRC function

6. get the CRC

2. give the number of bytes of data (*Crc\_Length*)

For the first or the unique call the user of a CRC function shall:

6. The CRC is returned:

do the following operations:

Usage of CRC functions:

5. call the CRC function

• If done in one step:

resultSAE shall be equal to B8h

• If done in several steps:

resultSAE shall be also equal to B8h

• If done in one step:

value. \*/

• If done in several steps:

<sup>9</sup> resultRel3 = resultR3 ^ 0xFF;

compatible with AUTOSAR releases before R4.0:

<sup>1</sup> uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

<sup>1</sup> uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

resulting with start value equal to 0x00. \*/

Calculation of CRC8: calculation of CRC8 SAEJ1850, over one of test patterns defined

<sup>4</sup> uint8 resultSAE = Crc\_CalculateCRC8(&Array[0], 4, ignored\_val, TRUE);

<sup>4</sup> uint8 resultSAE = Crc\_CalculateCRC8(&Array[0], 2, ignored\_val, TRUE);

Calculation of CRC8: calculation of that is not compatible with SAE J1850, but it is

<sup>3</sup> /\* The first call also gets IsFirstCall set to FALSE, and 0xFF as start value, which is immediately XORed with 0xFF by CalculateCRC8,

<sup>5</sup> uint8 resultRel3 = Crc\_CalculateCRC8(&Array[0], 4, 0xFF, FALSE);

resultRel3 contains the same value as computed by AUTOSAR R3.2 CRC8.

<sup>7</sup> /\* The last XORing must be negated by the caller, to come to 0x00 XOR

35 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

by SAE J1850 specification (00h, FFh, 55h, 11h results with CRC B8h)

<sup>2</sup> uint8 ignored\_val = 0x00l; /\* any value, it is ignored \*/

<sup>2</sup> uint8 ignored\_val = 0x00l; /\* any value, it is ignored \*/

<sup>5</sup> resultSAE = Crc\_CalculateCRC8(&Array[2], 1, resultSAE, FALSE); <sup>6</sup> resultSAE = Crc\_CalculateCRC8(&Array[3], 1, resultSAE, FALSE);

<sup>1</sup> uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

<sup>1</sup> uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

6. get the CRC

**Example 8.1**

3

3

**Example 8.2**

2

4

6

8

2

<sup>3</sup> /\* The first call also gets IsFirstCall set to FALSE, and 0xFF as start value, which is immediately XORed with 0xFF by CalculateCRC8,

<sup>5</sup> uint8 resultRel3 = Crc\_CalculateCRC8(&Array[0], 2, 0xFF, FALSE); <sup>6</sup> resultRel3 = Crc\_CalculateCRC8(&Array[2], 1, resultRel3,FALSE); <sup>7</sup> resultRel3 = Crc\_CalculateCRC8(&Array[3], 1, resultRel3, FALSE);

resultRel3 contains also the same value as computed by AUTOSAR R3.2 CRC8.

[\[SWS\\_Crc\\_00003\]](#page-26-3)) over data bytes 01h 02h 03h 04h 05h 06h 07h 08h:

**–** CRC over 01h 02h 03h 04h, start value FFFFFFFFh:

**–** CRC-result = **3FCA88C5h** (final value)

Calculation of CRC32 Ethernet Standard (see detailed parameters in

∗ CRC-result of first call = B63CFBCDh (intermediate value)

The following C-code example shows that the caller modifies the start value by using the previous result (without any rework) and indicates that it is no more the first call:

<sup>1</sup> InterResult = Crc\_CalculateCRC32(&Array12345678[0], 4, 0xFFFFFFFF, TRUE

<sup>2</sup> result = Crc\_CalculateCRC32(&Array12345678[4], 4, InterResult, FALSE);

36 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

(FFFFFFFFh) = 49C30432h and after reflection: 4C20C392h

∗ CRC-result of final call = **3FCA88C5h** (final value)

**–** CRC over 05h 06h 07h 08h, start value: B63CFBCDh xor *XOR value*

• In one function call, CRC over 01h 02h 03h 04h 05h 06h 07h 08h, start value

<sup>9</sup> /\* The last XORing must be negated by the caller, to come to 0x00 XOR

resulting with start value equal to 0x00. \*/

4

8

10

**Example 8.3**

value. \*/

FFFFFFFFh:

);

• In two function calls:

<sup>11</sup> resultRel3 = resultR3 ^ 0xFF; }

<span id="page-36-0"></span>**8.3.1 8-bit CRC Calculation**

*Service Name* Crc\_CalculateCRC8

<span id="page-36-2"></span>**[SWS\_Crc\_00031]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crc.h

*[08518,](#page-17-3) [SRS\\_LIBS\\_08526\)](#page-17-4)*

defined in [Crc8Mode](#page-54-0).

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-36-1"></span>**8.3.1.1 8-bit SAE J1850 CRC Calculation**

*Syntax* uint8 Crc\_CalculateCRC8 (

)

<span id="page-36-5"></span>const uint8\* Crc\_DataPtr, uint32 Crc\_Length, uint8 Crc\_StartValue8, boolean Crc\_IsFirstCall

*Return value* uint8 8 bit result of CRC calculation.

<span id="page-36-7"></span><span id="page-36-6"></span>Crc\_DataPtr Pointer to start address of data block to be calculated. Crc\_Length Length of data block to be calculated in bytes.

Crc\_IsFirstCall TRUE: First call in a sequence or individual CRC calculation; start

return value of the previous function call.

<span id="page-36-8"></span>from initial value, ignore Crc\_StartValue8. FALSE: Subsequent call in a call sequence; Crc\_StartValue8 is interpreted to be the

Crc\_StartValue8 Start value when the algorithm starts.

*Description* This service makes a CRC8 calculation on Crc\_Length data bytes, with SAE J1850 parameters

<span id="page-36-4"></span>**[SWS\_Crc\_00032]** dThe function [Crc\\_CalculateCRC8](#page-36-5) shall perform a CRC8 calculation using polynomial 0x1D on [Crc\\_Length](#page-36-6) data bytes, pointed to by [Crc\\_Dat-](#page-36-7)

<span id="page-36-3"></span>**[SWS\_Crc\_00033]** dIf the CRC calculation within the function [Crc\\_CalculateCRC8](#page-36-5) is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mechanism.c*[\(SRS\\_LIBS\\_-](#page-17-3)*

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the

The function [Crc\\_CalculateCRC8](#page-36-5) requires specification of configuration parameters

37 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011,](#page-16-2) [SRS\\_LIBS\\_08521\)](#page-17-2)*

[aPtr](#page-36-7), with the starting value of [Crc\\_StartValue8](#page-36-8).c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

function [Crc\\_CalculateCRC8](#page-36-5) in order to decrease the calculation time.

<span id="page-37-0"></span>**8.3.1.2 8-bit 0x2F polynomial CRC Calculation**

*Syntax* uint8 Crc\_CalculateCRC8H2F (

)

<span id="page-37-4"></span>const uint8\* Crc\_DataPtr, uint32 Crc\_Length, uint8 Crc\_StartValue8H2F, boolean Crc\_IsFirstCall

*Return value* uint8 8 bit result of CRC calculation.

*Description* This service makes a CRC8 calculation with the Polynomial 0x2F on Crc\_Length

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011,](#page-16-2) [SRS\\_LIBS\\_08521\)](#page-17-2)*

<span id="page-37-3"></span>**[SWS\_Crc\_00044]** dThe function [Crc\\_CalculateCRC8H2F](#page-37-4) shall perform a CRC8 calculation with the polynomial 0x2F on [Crc\\_Length](#page-37-5) data bytes, pointed to by [Crc\\_-](#page-37-6) [DataPtr](#page-37-6), with the starting value of [Crc\\_StartValue8H2F](#page-37-7).c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-37-2"></span>**[SWS\_Crc\_00045]** dIf the CRC calculation within the function [Crc\\_Calculate-](#page-37-4)[CRC8H2F](#page-37-4) is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mechanism.c

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the

The function [Crc\\_CalculateCRC8H2F](#page-37-4) requires specification of configuration param-

38 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

function [Crc\\_CalculateCRC8H2F](#page-37-4) in order to decrease the calculation time.

<span id="page-37-6"></span><span id="page-37-5"></span>Crc\_DataPtr Pointer to start address of data block to be calculated. Crc\_Length Length of data block to be calculated in bytes.

Crc\_IsFirstCall TRUE: First call in a sequence or individual CRC calculation; start

<span id="page-37-7"></span>from initial value, ignore Crc\_StartValue8H2F. FALSE: Subsequent call in a call sequence; Crc\_StartValue8H2F is interpreted to be the return value of the previous function call.

Crc\_StartValue8H2F Start value when the algorithm starts.

*Service Name* Crc\_CalculateCRC8H2F

<span id="page-37-1"></span>**[SWS\_Crc\_00043]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crc.h

*[\(SRS\\_LIBS\\_08518,](#page-17-3) [SRS\\_LIBS\\_08526\)](#page-17-4)*

eters defined [Crc8H2FMode](#page-54-1).

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-38-0"></span>**8.3.2 16-bit CRC Calculation**

<span id="page-38-2"></span>**[SWS\_Crc\_00019]** d

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crc.h

*[08518,](#page-17-3) [SRS\\_LIBS\\_08526\)](#page-17-4)*

ters defined in [Crc16Mode](#page-52-1).

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-38-1"></span>**8.3.2.1 16-bit CCITT-FALSE CRC16**

*Service Name* Crc\_CalculateCRC16

*Syntax* uint16 Crc\_CalculateCRC16 (

)

<span id="page-38-5"></span>const uint8\* Crc\_DataPtr, uint32 Crc\_Length, uint16 Crc\_StartValue16, boolean Crc\_IsFirstCall

*Return value* uint16 16 bit result of CRC calculation. *Description* This service makes a CRC16 calculation on Crc\_Length data bytes.

<span id="page-38-7"></span><span id="page-38-6"></span>Crc\_DataPtr Pointer to start address of data block to be calculated. Crc\_Length Length of data block to be calculated in bytes.

Crc\_IsFirstCall TRUE: First call in a sequence or individual CRC calculation; start

return value of the previous function call.

<span id="page-38-8"></span>from initial value, ignore Crc\_StartValue16. FALSE: Subsequent call in a call sequence; Crc\_StartValue16 is interpreted to be the

Crc\_StartValue16 Start value when the algorithm starts.

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011,](#page-16-2) [SRS\\_LIBS\\_08521\)](#page-17-2)*

[DataPtr](#page-38-7), with the starting value of [Crc\\_StartValue16](#page-38-8).c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

function [Crc\\_CalculateCRC16](#page-38-5) in order to decrease the calculation time.

<span id="page-38-4"></span>**[SWS\_Crc\_00015]** dThe function [Crc\\_CalculateCRC16](#page-38-5) shall perform a CRC16 calculation using polynomial 0x1021 on [Crc\\_Length](#page-38-6) data bytes, pointed to by [Crc\\_-](#page-38-7)

<span id="page-38-3"></span>**[SWS\_Crc\_00009]** dIf the CRC calculation within the function [Crc\\_CalculateCRC16](#page-38-5) is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mechanism.c*[\(SRS\\_LIBS\\_-](#page-17-3)*

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the

The function [Crc\\_CalculateCRC16](#page-38-5) requires specification of configuration parame-

39 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-39-0"></span>**8.3.2.2 16-bit 0x8005 polynomial CRC calculation**

*Syntax* uint16 Crc\_CalculateCRC16ARC (

<span id="page-39-4"></span>const uint8\* Crc\_DataPtr, uint32 Crc\_Length, uint16 Crc\_StartValue16, boolean Crc\_IsFirstCall

*Return value* uint16 16 bit result of CRC calculation.

0x8005.

nism.c*[\(SRS\\_LIBS\\_08518,](#page-17-3) [SRS\\_LIBS\\_08526\)](#page-17-4)*

rameters defined in [Crc16ARCMode](#page-52-2).

<span id="page-39-6"></span><span id="page-39-5"></span>Crc\_DataPtr Pointer to start address of data block to be calculated. Crc\_Length Length of data block to be calculated in bytes.

Crc\_IsFirstCall TRUE: First call in a sequence or individual CRC calculation; start

return value of the previous function call.

<span id="page-39-7"></span>from initial value, ignore Crc\_StartValue16. FALSE: Subsequent call in a call sequence; Crc\_StartValue16 is interpreted to be the

Crc\_StartValue16 Start value when the algorithm starts.

*Description* This service makes a CRC16 calculation on Crc\_Length data bytes, using the polynomial

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011,](#page-16-2) [SRS\\_LIBS\\_08521\)](#page-17-2)*

[DataPtr](#page-39-6), with the starting value of [Crc\\_StartValue16](#page-39-7).c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

function [Crc\\_CalculateCRC16ARC](#page-39-4) in order to decrease the calculation time.

<span id="page-39-3"></span>**[SWS\_Crc\_00069]** dThe function [Crc\\_CalculateCRC16ARC](#page-39-4) shall perform a CRC16 calculation using polynomial 0x8005 on [Crc\\_Length](#page-39-5) data bytes, pointed to by [Crc\\_-](#page-39-6)

<span id="page-39-2"></span>**[SWS\_Crc\_00070]** dIf the CRC calculation within the function [Crc\\_Calculate-](#page-39-4)[CRC16ARC](#page-39-4) is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mecha-

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the

The function [Crc\\_CalculateCRC16ARC](#page-39-4) requires specification of configuration pa-

40 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

*Service Name* Crc\_CalculateCRC16ARC

)

<span id="page-39-1"></span>**[SWS\_Crc\_00071]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crc.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-40-0"></span>**8.3.3 32-bit CRC Calculation**

<span id="page-40-2"></span>**[SWS\_Crc\_00020]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crc.h

*[08518,](#page-17-3) [SRS\\_LIBS\\_08526\)](#page-17-4)*

ters defined in [Crc32Mode](#page-53-0).

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-40-1"></span>**8.3.3.1 32-bit Ethernet CRC Calculation**

*Syntax* uint32 Crc\_CalculateCRC32 (

)

<span id="page-40-5"></span>const uint8\* Crc\_DataPtr, uint32 Crc\_Length, uint32 Crc\_StartValue32, boolean Crc\_IsFirstCall

*Return value* uint32 32 bit result of CRC calculation. *Description* This service makes a CRC32 calculation on Crc\_Length data bytes.

<span id="page-40-7"></span><span id="page-40-6"></span>Crc\_DataPtr Pointer to start address of data block to be calculated. Crc\_Length Length of data block to be calculated in bytes.

Crc\_IsFirstCall TRUE: First call in a sequence or individual CRC calculation; start

return value of the previous function call.

<span id="page-40-8"></span>from initial value, ignore Crc\_StartValue32. FALSE: Subsequent call in a call sequence; Crc\_StartValue32 is interpreted to be the

Crc\_StartValue32 Start value when the algorithm starts.

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011,](#page-16-2) [SRS\\_LIBS\\_08521\)](#page-17-2)*

<span id="page-40-4"></span>**[SWS\_Crc\_00016]** dThe function [Crc\\_CalculateCRC32](#page-40-5) shall perform a CRC32 calculation using polynomial 0x04C11DB7 on [Crc\\_Length](#page-40-6) data bytes, pointed to by [Crc\\_DataPtr](#page-40-7), with the starting value of [Crc\\_StartValue32](#page-40-8).c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-40-3"></span>**[SWS\_Crc\_00010]** dIf the CRC calculation within the function [Crc\\_CalculateCRC32](#page-40-5) is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mechanism.c*[\(SRS\\_LIBS\\_-](#page-17-3)*

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the

The function [Crc\\_CalculateCRC32](#page-40-5) requires specification of configuration parame-

41 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

function [Crc\\_CalculateCRC32](#page-40-5) in order to decrease the calculation time.

*Service Name* Crc\_CalculateCRC32

<span id="page-41-0"></span>**8.3.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation**

<span id="page-41-4"></span>const uint8\* Crc\_DataPtr, uint32 Crc\_Length, uint32 Crc\_StartValue32, boolean Crc\_IsFirstCall

*Return value* uint32 32 bit result of CRC calculation.

This CRC routine is used by E2E Profile 4.

F4ACFB13.

*[\(SRS\\_LIBS\\_08518,](#page-17-3) [SRS\\_LIBS\\_08526\)](#page-17-4)*

in order to decrease the calculation time.

eters defined in [Crc32P4Mode](#page-53-1).

<span id="page-41-6"></span><span id="page-41-5"></span>Crc\_DataPtr Pointer to start address of data block to be calculated. Crc\_Length Length of data block to be calculated in bytes.

Crc\_IsFirstCall TRUE: First call in a sequence or individual CRC calculation; start

return value of the previous function call.

<span id="page-41-7"></span>from initial value, ignore Crc\_StartValue32. FALSE: Subsequent call in a call sequence; Crc\_StartValue32 is interpreted to be the

Crc\_StartValue32 Start value when the algorithm starts.

*Description* This service makes a CRC32 calculation on Crc\_Length data bytes, using the polynomial 0x

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011,](#page-16-2) [SRS\\_LIBS\\_08521\)](#page-17-2)*

<span id="page-41-3"></span>**[SWS\_Crc\_00059]** dThe function [Crc\\_CalculateCRC32P4](#page-41-4) shall perform a CRC32 calculation using polynomial 0xF4ACFB13 on [Crc\\_Length](#page-41-5) data bytes, pointed to by [Crc\\_DataPtr](#page-41-6), with the starting value of [Crc\\_StartValue32](#page-41-7).c*[\(SRS\\_LIBS\\_08525\)](#page-17-0)*

<span id="page-41-2"></span>**[SWS\_Crc\_00060]** dIf the CRC calculation within the function [Crc\\_Calculate-](#page-41-4)[CRC32P4](#page-41-4) is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mechanism.c

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the (1) hardware supported CRC calculation or (2) table based calculation method, should be configured for the function [Crc\\_CalculateCRC32P4](#page-41-4)

The function [Crc\\_CalculateCRC32P4](#page-41-4) requires specification of configuration param-

42 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-41-1"></span>**[SWS\_Crc\_00058]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crc.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Crc\_CalculateCRC32P4

)

*Syntax* uint32 Crc\_CalculateCRC32P4 (

<span id="page-42-0"></span>**8.3.4 64-bit CRC Calculation**

*Service Name* Crc\_CalculateCRC64

*Syntax* uint64 Crc\_CalculateCRC64 (

)

<span id="page-42-2"></span>**[SWS\_Crc\_00061]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crc.h

*[08518,](#page-17-3) [SRS\\_LIBS\\_08526\)](#page-17-4)*

ters defined in [Crc64Mode](#page-54-2).

order to decrease the calculation time.

*Parameters (in)*

*[LIBS\\_08525\)](#page-17-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-42-1"></span>**8.3.4.1 64-bit 0x42F0E1EBA9EA3693 polynomial CRC calculation**

<span id="page-42-5"></span>const uint8\* Crc\_DataPtr, uint32 Crc\_Length, uint64 Crc\_StartValue64, boolean Crc\_IsFirstCall

*Return value* uint64 64 bit result of CRC calculation.

This CRC routine is used by E2E Profile 7.

0x42F0E1EBA9EA3693.

<span id="page-42-7"></span><span id="page-42-6"></span>Crc\_DataPtr Pointer to start address of data block to be calculated. Crc\_Length Length of data block to be calculated in bytes.

Crc\_IsFirstCall TRUE: First call in a sequence or individual CRC calculation; start

return value of the previous function call.

<span id="page-42-8"></span>from initial value, ignore Crc\_StartValue64. FALSE: Subsequent call in a call sequence; Crc\_StartValue64 is interpreted to be the

Crc\_StartValue64 Start value when the algorithm starts.

*Description* This service makes a CRC64 calculation on Crc\_Length data bytes, using the polynomial

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011,](#page-16-2) [SRS\\_LIBS\\_08521\)](#page-17-2)*

<span id="page-42-4"></span>**[SWS\_Crc\_00064]** dThe function [Crc\\_CalculateCRC64](#page-42-5) shall perform a CRC64 calculation using polynomial 0x42F0E1EBA9EA3693 on [Crc\\_Length](#page-42-6) data bytes, pointed to by [Crc\\_DataPtr](#page-42-7), with the starting value of [Crc\\_StartValue64](#page-42-8).c*[\(SRS\\_-](#page-17-0)*

<span id="page-42-3"></span>**[SWS\_Crc\_00065]** dIf the CRC calculation within the function [Crc\\_CalculateCRC64](#page-42-5) is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mechanism.c*[\(SRS\\_LIBS\\_-](#page-17-3)*

Note: If large data blocks have to be calculated (>64 bytes, depending on performance of processor platform), the (1) hardware supported CRC calculation or (2) table based calculation method, should be configured for the function [Crc\\_CalculateCRC64](#page-42-5) in

The function [Crc\\_CalculateCRC64](#page-42-5) requires specification of configuration parame-

43 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-43-0"></span>**8.3.5 Crc\_GetVersionInfo**

*Service Name* Crc\_GetVersionInfo

*Syntax* void Crc\_GetVersionInfo (

)

c*[\(SRS\\_BSW\\_00407,](#page-15-0) [SRS\\_BSW\\_00411\)](#page-15-1)*

<span id="page-43-1"></span>**8.4 Callback notifications**

<span id="page-43-2"></span>**8.5 Scheduled functions**

<span id="page-43-3"></span>**8.6 Expected interfaces**

The Crc module does not have scheduled functions.

In this chapter, all interfaces required from other modules are listed.

44 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-43-7"></span>Std\_VersionInfoType\* Versioninfo

*Description* This service returns the version information of this module.

c*[\(SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-1) [SRS\\_LIBS\\_00011\)](#page-16-2)*

formation of the CRC module. The version information includes:

• Vendor specific version numbers (SRS\_BSW\_00407).

*Parameters (out)* Versioninfo Pointer to where to store the version information of this module.

<span id="page-43-4"></span>**[SWS\_Crc\_00011]** dThe function [Crc\\_GetVersionInfo](#page-43-7) shall return the version in-

<span id="page-43-5"></span>**[SWS\_Crc\_00017]** dIf source code for caller and callee of the function [Crc\\_GetVer](#page-43-7)[sionInfo](#page-43-7) is available, the CRC module should realize this function as a macro, de-

fined in the modules header file.c*[\(SRS\\_BSW\\_00407,](#page-15-0) [SRS\\_BSW\\_00411\)](#page-15-1)*

<span id="page-43-6"></span>**[SWS\_Crc\_00021]** d

*Service ID [hex]* 0x04

*Return value* None

*Available via* Crc.h

• Module Id

• Vendor Id

None.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-44-0"></span>**8.6.1 Mandatory interfaces**

<span id="page-44-1"></span>**8.6.2 Optional interfaces**

<span id="page-44-2"></span>**8.6.3 Configurable interfaces**

<span id="page-44-3"></span>**8.7 Service Interfaces**

45 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

None

None.

None.

None.

:Crc

:Crc

<span id="page-45-0"></span>**9 Sequence diagrams**

<span id="page-45-1"></span>**9.1 Crc\_CalculateCRC8()**

-

- -

[CRC8H2F](#page-37-4).

 


 -

<span id="page-45-2"></span>**9.2 Crc\_CalculateCRC8H2F()**

- 

- -


 -

 -

 -   -

 

**Figure 9.2: Crc\_CalculateCRC8H2F**

46 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

 -

 -

 -

-

 

 -

 

**Figure 9.1: Crc\_CalculateCRC8**

The following diagram shows the synchronous function call [Crc\\_Calculate-](#page-37-4)

:User «module»

Crc\_CalculateCRC8H2F(uint8, const uint8\*, uint32, uint8, boolean)

Crc\_CalculateCRC8H2F()

Crc\_CalculateCRC8()

Crc\_CalculateCRC8(uint8, const uint8\*, uint32, uint8, boolean)

 -

 -

The following diagram shows the synchronous function call [Crc\\_CalculateCRC8](#page-36-5).

:User «module»

«module» :Crc

«module» :Crc

<span id="page-46-0"></span>**9.3 Crc\_CalculateCRC16()**

- 

- -

- 

- -


-

-

 -

   -

Crc\_CalculateCRC16ARC()

Crc\_CalculateCRC16ARC(uint16, const uint8\*, uint32, uint16, boolean)

 

**Figure 9.4: Crc\_CalculateCRC16ARC**

47 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

 -

 -


-

<span id="page-46-1"></span>**9.4 Crc\_CalculateCRC16ARC()**

! -

 -

   -

Crc\_CalculateCRC16(uint16, const uint8\*, uint32, uint16, boolean)

Crc\_CalculateCRC16()

 

**Figure 9.3: Crc\_CalculateCRC16**

The following diagram shows the synchronous function call [Crc\\_Calculate-](#page-39-4)

 -

 -

:User

[CRC16ARC](#page-39-4).

:User

The following diagram shows the synchronous function call [Crc\\_CalculateCRC16](#page-38-5).

«module» :Crc

<span id="page-47-0"></span>**9.5 Crc\_CalculateCRC32()**

:User

-

- -

[CRC32P4](#page-41-4).

 

-

<span id="page-47-1"></span>**9.6 Crc\_CalculateCRC32P4()**

-

- -

 


 -

-

 -

   -

 

**Figure 9.6: Crc\_CalculateCRC32P4**

48 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

 -

 -

! -

 -

   -

 

**Figure 9.5: Crc\_CalculateCRC32**

The following diagram shows the synchronous function call [Crc\\_Calculate-](#page-41-4)

:User «module»

Crc\_CalculateCRC32P4(uint32, const uint8\*, uint32, uint32, boolean)

Crc\_CalculateCRC32P4()

Crc\_CalculateCRC32()

Crc\_CalculateCRC32(uint32, const uint8\*, uint32, uint32, boolean)

 -

 -

The following diagram shows the synchronous function call [Crc\\_CalculateCRC32](#page-40-5).

AUTOSAR CP R22-11

:Crc

<span id="page-48-0"></span>**9.7 Crc\_CalculateCRC64()**

-

- -

 


-

-

 -

 

 -

**Figure 9.7: Crc\_CalculateCRC64**

49 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

 

 -

 -

The following diagram shows the synchronous function call [Crc\\_CalculateCRC64](#page-42-5).

:User «module»

Crc\_CalculateCRC64(uint64, const uint8\*, uint32, uint64, boolean)

Crc\_CalculateCRC64()

AUTOSAR CP R22-11

:Crc

<span id="page-49-0"></span>**10 Configuration specification**

<span id="page-49-1"></span>**10.1 How to read this chapter**

• AUTOSAR Layered Architecture [\[8\]](#page-8-10)

uration Specification document.

• AUTOSAR ECU Configuration Specification [\[9\]](#page-8-11):

AUTOSAR configuration metamodel in detail.

<span id="page-49-2"></span>**10.1.1 Configuration and configuration parameters**

SWS\_BSWGeneral.

ECU configuration.

configuration point in time.

<span id="page-49-3"></span>**10.1.2 Containers**

CRC.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-49-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-51-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

This document describes the AUTOSAR configuration methodology and the

The following is only a short survey of the topic and it will not replace the ECU Config-

Configuration parameters define the variability of the generic part(s) of an implementation of a module. This means that only generic or configurable module implementation can be adapted to the environment (software/hardware) in use during system and/or

The configuration of parameters can be achieved at different times during the software process: before compile time, before link time or after build time. In the following, the term "configuration class" (of a parameter) shall be used in order to refer to a specific

50 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

Containers structure the set of configuration parameters. This means:

• all configuration parameters are kept in containers.

In addition to this section, it is highly recommended to read the documents:

intend to leave Chapter [10.1](#page-49-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-55-0) specifies published information of the module CRC.

• (sub-) containers can reference (sub-) containers. It is possible to assign a multiplicity to these references. The multiplicity then defines the possible number of

51 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

instances of the contained parameters.

CRC\_8\_TABLE: EcucEnumerationLiteralDef

CRC\_8\_HARDWARE: EcucEnumerationLiteralDef

CRC\_8\_RUNTIME: EcucEnumerationLiteralDef

CRC\_8H2F\_TABLE: EcucEnumerationLiteralDef

CRC\_8H2F\_HARDWARE: EcucEnumerationLiteralDef

CRC\_8H2F\_RUNTIME: EcucEnumerationLiteralDef

CRC\_16\_TABLE: EcucEnumerationLiteralDef CRC\_16\_RUNTIME: EcucEnumerationLiteralDef CRC\_16\_HARDWARE: EcucEnumerationLiteralDef

CRC\_16\_ARC\_HARDWARE: EcucEnumerationLiteralDef

CRC\_32\_TABLE: EcucEnumerationLiteralDef

CRC\_32\_RUNTIME: EcucEnumerationLiteralDef

CRC\_32\_HARDWARE: EcucEnumerationLiteralDef

CRC\_32P4\_HARDWARE: EcucEnumerationLiteralDef

CRC\_32P4\_RUNTIME: EcucEnumerationLiteralDef

CRC\_32P4\_TABLE: EcucEnumerationLiteralDef

CRC\_64\_TABLE: EcucEnumerationLiteralDef

CRC\_64\_RUNTIME: EcucEnumerationLiteralDef

CRC\_64\_HARDWARE: EcucEnumerationLiteralDef

CRC\_16\_ARC\_TABLE: EcucEnumerationLiteralDef CRC\_16\_ARC\_RUNTIME: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

<span id="page-51-0"></span>**10.2 Containers and configuration parameters**

CrcGeneral: EcucParamConfContainerDef

of the parameters are described in chapters [7](#page-18-0) and [8.](#page-32-0)

+container

Crc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

The following chapters summarize all configuration parameters. The detailed meanings

Crc16Mode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Crc16ARCMode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Crc8Mode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Crc8H2FMode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Crc32Mode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Crc32P4Mode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.1: CRC**

52 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

+parameter

+parameter

+parameter

+parameter

+parameter

Crc64Mode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-52-0"></span>**10.2.1 Crc**

**Included Containers**

**Configuration Parameters**

**Range**

**Range**

**SWS Item [ECUC\_Crc\_00033]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Description** Configuration of the Crc (Crc routines) module.

[CrcGeneral](#page-52-3) 1 General configuration of CRC module

**Description** Switch to select one of the available CRC-16/ARC (polynomial 8005) calculation

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-52-1"></span>**Post-build time** –

**Description** Switch to select one of the available CRC 16-bit (CCITT) calculation methods

5

53 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

CRC\_16\_ARC\_HARDWARE hardware based CRC16 calculation CRC\_16\_ARC\_RUNTIME runtime based CRC16 calculation

CRC\_16\_HARDWARE hardware based CRC16 calculation CRC\_16\_RUNTIME runtime based CRC16 calculation

CRC\_16\_TABLE table based CRC16 calculation (default selection)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRC\_16\_ARC\_TABLE table based CRC16 calculation (default selection)

**Container Name Multiplicity Scope / Dependency**

**Description** General configuration of CRC module

<span id="page-52-3"></span><span id="page-52-2"></span>methods

<span id="page-52-4"></span>**Module Name** Crc

**Post-Build Variant Support** false

**SWS Item [ECUC\_Crc\_00006]**

**SWS Item [ECUC\_Crc\_00035] Parameter Name** Crc16ARCMode **Parent Container** [CrcGeneral](#page-52-3)

**Type** EcucEnumerationParamDef

**Container Name** CrcGeneral **Parent Container** [Crc](#page-52-4)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** Crc16Mode **Parent Container** [CrcGeneral](#page-52-3)

**Multiplicity** 0..1

**SWS Item [ECUC\_Crc\_00025]**

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-53-0"></span>**Post-build time** –

**Description** Switch to select one of the available CRC 32-bit (IEEE-802.3 CRC32 Ethernet Standard) calculation methods

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-53-1"></span>**Post-build time** –

**Description** Switch to select one of the available CRC 32-bit E2E Profile 4 calculation methods.

**Link time** –

**Post-build time** –

**Link time** –

5

54 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRC\_32\_HARDWARE hardware based CRC32 calculation CRC\_32\_RUNTIME runtime based CRC32 calculation

CRC\_32P4\_HARDWARE hardware based CRC32P4 calculation CRC\_32P4\_RUNTIME runtime based CRC32P4 calculation

CRC\_32P4\_TABLE table based CRC32P4 calculation (default selection)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRC\_32\_TABLE table based CRC32 calculation (default selection)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** Crc32Mode **Parent Container** [CrcGeneral](#page-52-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Crc\_00032] Parameter Name** Crc32P4Mode **Parent Container** [CrcGeneral](#page-52-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Range**

**SWS Item [ECUC\_Crc\_00026]**

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4

CRC\_64\_HARDWARE hardware based CRC64 calculation CRC\_64\_RUNTIME runtime based CRC64 calculation

CRC\_8H2F\_HARDWARE hardware based CRC8H2F calculation CRC\_8H2F\_RUNTIME runtime based CRC8H2F calculation

CRC\_8H2F\_TABLE table based CRC8H2F calculation (default selection)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-54-1"></span>**Post-build time** –

**Description** Switch to select one of the available CRC 8-bit (2Fh polynomial) calculation methods

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-54-0"></span>**Post-build time** –

**Description** Switch to select one of the available CRC 8-bit (SAE J1850) calculation methods

5

55 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

CRC\_64\_TABLE table based CRC64 calculation (default selection)

<span id="page-54-2"></span>**Post-build time** –

**Description** Switch to select one of the available CRC 64-bit calculation methods.

**Scope / Dependency** scope: local

**Parameter Name** Crc64Mode **Parent Container** [CrcGeneral](#page-52-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** Crc8Mode **Parent Container** [CrcGeneral](#page-52-3)

**Multiplicity** 0..1

**SWS Item [ECUC\_Crc\_00030]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crc\_00031] Parameter Name** Crc8H2FMode **Parent Container** [CrcGeneral](#page-52-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Range**

**SWS Item [ECUC\_Crc\_00034]**

**Type** EcucEnumerationParamDef

**description**

implementation of this module according to the AUTOSAR vendor list

AUTOSAR release on which

implementation is based on.

AUTOSAR release on which

implementation is based on.

from Module List

the appropriate

the appropriate

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS BSWGeneral [\[2\]](#page-8-4).

<span id="page-55-1"></span>**[SWS\_Crc\_00050]** dThe standardized common published parameters as required by

SRS\_BSW\_00402 in the SRS General on Basic Software Modules [\[3\]](#page-8-5) shall be published within the header file of this module and need to be provided in the BSW ModuleDescription. The according module abbreviation can be found in the List of Basic

**Information elements Information element name Type / Range Information element**

CRC\_VENDOR\_ID #define/ uint16 Vendor ID of the dedicated

CRC\_MODULE\_ID #define/ uint16 Module ID of this module

CRC\_AR\_RELEASE\_MAJOR\_VERSION #define/ uint8 Major version number of

CRC\_AR\_RELEASE\_MINOR\_VERSION #define/ uint8 Minor version number of

5

56 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

Additional module-specific published parameters are listed below if applicable.

CRC\_8\_HARDWARE hardware based CRC8 calculation CRC\_8\_RUNTIME runtime based CRC8 calculation

CRC\_8\_TABLE table based CRC8 calculation (default selection)

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-55-0"></span>**10.3 Published Information**

Software Modules [\[10\]](#page-8-12).c*[\(SRS\\_BSW\\_00402\)](#page-15-2)*

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**[SWS\_Crc\_00048]** d

**Range**

the appropriate

vendor specific implementation of the module. The numbering is

vendor specific.

vendor specific implementation of the module. The numbering is

vendor specific.

vendor specific.

the vendor specific implementation of the module. The numbering is

4 CRC\_AR\_RELEASE\_REVISION\_VERSION #define/ uint8 Patch level version number of

CRC\_SW\_MAJOR\_VERSION #define/ uint8 Major version number of the

CRC\_SW\_MINOR\_VERSION #define/ uint8 Minor version number of the

CRC\_SW\_PATCH\_VERSION #define/ uint8 Patch level version number of

57 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

c*()*

AUTOSAR CP R22-11

AUTOSAR release on which

implementation is based on.

<span id="page-57-0"></span>**A Not applicable requirements**

*[LIBS\\_00016,](#page-17-8) [SRS\\_LIBS\\_00017\)](#page-17-9)*

<span id="page-57-1"></span>**[SWS\_Crc\_NA\_00051]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00344,](#page-13-0) [SRS\\_BSW\\_00404,](#page-15-3) [SRS\\_BSW\\_00405,](#page-15-4) [SRS\\_BSW\\_00170,](#page-11-1) [SRS\\_BSW\\_00383,](#page-14-0) [SRS\\_BSW\\_00384,](#page-14-1) [SRS\\_BSW\\_00388,](#page-14-2) [SRS\\_BSW\\_00389,](#page-14-3) [SRS\\_-](#page-14-4) [BSW\\_00395,](#page-14-4) [SRS\\_BSW\\_00398,](#page-14-5) [SRS\\_BSW\\_00399,](#page-14-6) [SRS\\_BSW\\_00400,](#page-14-7) [SRS\\_-](#page-15-5) [BSW\\_00401,](#page-15-5) [SRS\\_BSW\\_00375,](#page-14-8) [SRS\\_BSW\\_00101,](#page-11-2) [SRS\\_BSW\\_00416,](#page-15-6) [SRS\\_-](#page-15-7) [BSW\\_00406,](#page-15-7) [SRS\\_BSW\\_00168,](#page-11-3) [SRS\\_BSW\\_00423,](#page-15-8) [SRS\\_BSW\\_00424,](#page-15-9) [SRS\\_-](#page-16-3) [BSW\\_00425,](#page-16-3) [SRS\\_BSW\\_00427,](#page-16-4) [SRS\\_BSW\\_00428,](#page-16-5) [SRS\\_BSW\\_00429,](#page-16-6) [SRS\\_-](#page-16-7) [BSW\\_00432,](#page-16-7) [SRS\\_BSW\\_00433,](#page-16-8) [SRS\\_BSW\\_00336,](#page-13-1) [SRS\\_BSW\\_00337,](#page-13-2) [SRS\\_-](#page-14-9) [BSW\\_00369,](#page-14-9) [SRS\\_BSW\\_00339,](#page-13-3) [SRS\\_BSW\\_00422,](#page-15-10) [SRS\\_BSW\\_00417,](#page-15-11) [SRS\\_-](#page-12-0) [BSW\\_00323,](#page-12-0) [SRS\\_BSW\\_00409,](#page-15-12) [SRS\\_BSW\\_00385,](#page-14-10) [SRS\\_BSW\\_00386,](#page-14-11) [SRS\\_-](#page-11-4) [BSW\\_00161,](#page-11-4) [SRS\\_BSW\\_00162,](#page-11-5) [SRS\\_BSW\\_00005,](#page-11-6) [SRS\\_BSW\\_00415,](#page-15-13) [SRS\\_-](#page-11-7) [BSW\\_00164,](#page-11-7) [SRS\\_BSW\\_00325,](#page-12-1) [SRS\\_BSW\\_00342,](#page-13-4) [SRS\\_BSW\\_00343,](#page-13-5) [SRS\\_-](#page-11-8) [BSW\\_00160,](#page-11-8) [SRS\\_BSW\\_00007,](#page-11-9) [SRS\\_BSW\\_00347,](#page-13-6) [SRS\\_BSW\\_00305,](#page-12-2) [SRS\\_-](#page-12-3) [BSW\\_00307,](#page-12-3) [SRS\\_BSW\\_00373,](#page-14-12) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00335,](#page-13-7) [SRS\\_-](#page-13-8) [BSW\\_00350,](#page-13-8) [SRS\\_BSW\\_00410,](#page-15-14) [SRS\\_BSW\\_00314,](#page-12-5) [SRS\\_BSW\\_00348,](#page-13-9) [SRS\\_-](#page-13-10) [BSW\\_00353,](#page-13-10) [SRS\\_BSW\\_00302,](#page-12-6) [SRS\\_BSW\\_00328,](#page-12-7) [SRS\\_BSW\\_00312,](#page-12-8) [SRS\\_-](#page-11-10) [BSW\\_00006,](#page-11-10) [SRS\\_BSW\\_00304,](#page-12-9) [SRS\\_BSW\\_00378,](#page-14-13) [SRS\\_BSW\\_00306,](#page-12-10) [SRS\\_-](#page-12-11) [BSW\\_00308,](#page-12-11) [SRS\\_BSW\\_00309,](#page-12-12) [SRS\\_BSW\\_00358,](#page-13-11) [SRS\\_BSW\\_00414,](#page-15-15) [SRS\\_-](#page-14-14) [BSW\\_00359,](#page-14-14) [SRS\\_BSW\\_00360,](#page-14-15) [SRS\\_BSW\\_00330,](#page-12-13) [SRS\\_BSW\\_00331,](#page-13-12) [SRS\\_-](#page-11-11) [BSW\\_00009,](#page-11-11) [SRS\\_BSW\\_00172,](#page-12-14) [SRS\\_BSW\\_00010,](#page-11-12) [SRS\\_BSW\\_00333,](#page-13-13) [SRS\\_-](#page-12-15) [BSW\\_00321,](#page-12-15) [SRS\\_BSW\\_00341,](#page-13-14) [SRS\\_BSW\\_00334,](#page-13-15) [SRS\\_LIBS\\_00001,](#page-16-9) [SRS\\_LIBS\\_-](#page-16-10) [00002,](#page-16-10) [SRS\\_LIBS\\_00003,](#page-16-11) [SRS\\_LIBS\\_00004,](#page-16-12) [SRS\\_LIBS\\_00007,](#page-16-13) [SRS\\_LIBS\\_00008,](#page-16-14) [SRS\\_LIBS\\_00010,](#page-16-15) [SRS\\_LIBS\\_00012,](#page-17-5) [SRS\\_LIBS\\_00013,](#page-17-6) [SRS\\_LIBS\\_00015,](#page-17-7) [SRS\\_-](#page-17-8)*

58 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary

<span id="page-58-0"></span>**B History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

<span id="page-58-1"></span>**B.1 Differences between R22-11 and R21-11**

<span id="page-58-2"></span>**B.1.1 Added Traceables in R22-11**

<span id="page-58-3"></span>**B.1.2 Changed Traceables in R22-11**

<span id="page-58-4"></span>**B.1.3 Deleted Traceables in R22-11**

[\[SWS\\_Crc\\_NA\\_00051\]](#page-57-1)

[00068\]](#page-26-5) [\[SWS\\_Crc\\_00071\]](#page-39-1)

[SWS\_Crc\_00051]

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

[\[SWS\\_Crc\\_00002\]](#page-25-2) [\[SWS\\_Crc\\_00003\]](#page-26-3) [\[SWS\\_Crc\\_00018\]](#page-32-6) [\[SWS\\_Crc\\_00019\]](#page-38-2) [\[SWS\\_-](#page-40-2) [Crc\\_00020\]](#page-40-2) [\[SWS\\_Crc\\_00021\]](#page-43-6) [\[SWS\\_Crc\\_00030\]](#page-23-2) [\[SWS\\_Crc\\_00031\]](#page-36-2) [\[SWS\\_Crc\\_-](#page-24-1) [00042\]](#page-24-1) [\[SWS\\_Crc\\_00043\]](#page-37-1) [\[SWS\\_Crc\\_00052\]](#page-23-3) [\[SWS\\_Crc\\_00053\]](#page-24-2) [\[SWS\\_Crc\\_00054\]](#page-25-3) [\[SWS\\_Crc\\_00055\]](#page-27-1) [\[SWS\\_Crc\\_00056\]](#page-27-2) [\[SWS\\_Crc\\_00057\]](#page-28-2) [\[SWS\\_Crc\\_00058\]](#page-41-1) [\[SWS\\_-](#page-42-2) [Crc\\_00061\]](#page-42-2) [\[SWS\\_Crc\\_00062\]](#page-28-3) [\[SWS\\_Crc\\_00063\]](#page-29-0) [\[SWS\\_Crc\\_00067\]](#page-26-4) [\[SWS\\_Crc\\_-](#page-26-5)

59 of 59 Document ID 16: AUTOSAR\_SWS\_CRCLibrary