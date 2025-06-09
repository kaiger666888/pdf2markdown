• Chapter 7.6 "Error classification

• "VoidPtr" and "ConstVoidPtr" added • Document converted from Word to

• Wrong "Available via" references

• Changed Document Status from

• Support for 64 bit MCU's added.

appropriate binary interchange format of IEEE 754-2008.

• Float types shall follow the

**Document Title** Specification of Platform Types

**Document Change History**

added"

LaTeX

fixed.

• Editorial changes.

Final to published.

• Editorial changes. • Clarifications.

• Editorial changes.

• Editorial changes.

• Editorial changes.

1 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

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

**Document Identification No** 48

• Removed SWS\_Platform\_00063 as the influence of Post-build time configuration parameters on header

• Types [uint64](#page-26-0) and [sint64](#page-27-0) added.

• Removed chapter(s) on change

• Clarified use of operators for

• Implemented new traceability

across several releases. • Changed "Module Short Name" (MSN) to "Module Abbreviation" (MAB) for the use of API service

prefixes such as "CanIf".

• Restored PLATFORM012. • Clarified endian support.

width architectures. • Legal disclaimer revised.

Administration • Legal disclaimer revised.

2 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• Detailed published parameter names (module names) in chapter 10. The previous definition was ambigous

• Clarified support for variable register

[boolean](#page-24-0) variables.

mechanism.

files is already specified in

SWS\_BSWGeneral.

• Editorial changes.

• Editorial changes.

documentation.

Administration • Editorial changes.

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

• Chapter 8.2: "AUTOSAR supports for compiler and target implementation only 2 complement arithmetic". • Chapter 12.10: Changed the basic type for \*\_least types (optimized types) from int to long for SHx

[boolean](#page-24-0) in the precompile definition (#define) for macros TRUE and FALSE ("#define TRUE ( (boolean) 1)" has become

processors.

extended.

integer.

Administration • Second release.

Administration • First release.

3 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• Removal the explicit cast to

"#define TRUE 1"). • Document meta information

• Legal disclaimer revised. • Release Notes added. • "Advice for users" revised. • "Revision Information" added.

• Small layout adaptations made.

• [boolean](#page-24-0) type has been defined as an eight bit long unsigned

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-19-0) 20

[8 API specification](#page-24-1) 25

5 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

[8.1 Imported types](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2 Type definitions](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.1 boolean](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.2 uint8](#page-24-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.3 uint16](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.4 uint32](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.5 uint64](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.6 sint8](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.7 sint16](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[7.1 General issues](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 CPU Type](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Endianess](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Bit Ordering \(Register\)](#page-19-4) . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Byte Ordering \(Memory\)](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.4 Optimized integer data types](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Boolean data type](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6 Error classification](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.1 Development Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.2 Runtime Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.3 Transient Faults](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.4 Production Errors](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.5 Extended Production Errors](#page-23-5) . . . . . . . . . . . . . . . . . . . 24

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header file structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Applicability to safety related environments](#page-10-3) . . . . . . . . . . . . . . . . 11

[8.2.8 sint32](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.9 sint64](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.10 uint8\\_least](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.11 uint16\\_least](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.12 uint32\\_least](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.13 sint8\\_least](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.14 sint16\\_least](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.15 sint32\\_least](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.16 float32](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.17 float64](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.18 VoidPtr](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.19 ConstVoidPtr](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3 Symbol definitions](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.1 CPU\\_TYPE](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.2 CPU\\_BIT\\_ORDER](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.3 CPU\\_BYTE\\_ORDER](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.4 TRUE, FALSE](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4 Function definitions](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.5 Call-back notifications](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6 Scheduled functions](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.7 Expected Interfaces](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[9 Sequence diagrams](#page-34-0) 35

[10 Configuration specification](#page-35-0) 36

[A Annex](#page-36-0) 37

[B Not applicable requirements](#page-43-0) 44

6 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

[10.1 Published parameters](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[A.1 Type definitions - general](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [A.2 Type definitions - S12X](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [A.3 Type definitions - ST10](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [A.4 Type definitions - ST30](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [A.5 Type definitions - V850](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [A.6 Type definitions - MPC5554](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [A.7 Type definitions - TC1796/TC1766](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [A.8 Type definitions - MB91F](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [A.9 Type definitions - M16C/M32C](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [A.10 Type definitions - SHx](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [A.11 Type definitions - ARM Cortex A53](#page-41-1) . . . . . . . . . . . . . . . . . . . . 42

<span id="page-6-0"></span>**1 Introduction and functional overview**

come platform and compiler independent.

software module from platform A to B.

This document specifies the AUTOSAR platform types header file. It contains all platform dependent types and symbols. Those types must be abstracted in order to be-

It is required that all platform types files are unique within the AUTOSAR community to guarantee unique types per platform and to avoid type changes when moving a

7 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

glossary. These must appear in a local glossary.

SDU Service Data Unit (payload)

*Acronym Description*

*Abbreviation Description*

int Integer

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

• It is incremented by 1.

8 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• An unsigned char has the value of 255.

Rollover mechanism The following example sequence is called 'rollover':

• The result is 0.

<span id="page-8-0"></span>**3 Related documentation**

[2] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

Motorola HC12 Assembler, 2.6.2004

Motorola HC12 Compiler, 2.6.2004

Smart Linker, 2.4.2004

<span id="page-8-8"></span>[10] TASKING for ST10 V8.5

<span id="page-8-9"></span>[11] TASKING for ST10 V8.5

<span id="page-8-10"></span>[12] GreenHills MULTI for V850 V4.0.5

<span id="page-8-13"></span>[15] TASKING for TriCore TC1796 V2.1R1

<span id="page-8-14"></span>[16] ARM ADS compiler manual

V5.16

[3] ISO/IEC 9899:1990 <http://www.iso.org>

[1] Basic Software Module Description Template

<span id="page-8-2"></span>[4] General Specification of Basic Software Modules

<span id="page-8-3"></span>[5] General Requirements on Basic Software Modules

<span id="page-8-5"></span><span id="page-8-4"></span>[6] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12, V4.5

[7] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25)

<span id="page-8-6"></span>[8] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25)

<span id="page-8-7"></span>[9] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25)

C166/ST10 v8.5 C Cross-Assembler, Linker/Locator, Utilities User's Manual,

Wind River Compiler for Power PC - Getting Started, Edition 2, 8.5.2004

Wind River Compiler for Power PC - User's Guide,Edition 2, 11.5.2004

TriCore v2.0 C Cross-Compiler, Assembler, Linker User's Guide V1.2

9 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

C166/ST10 v8.5 C Cross-Compiler User's Manual, V5.16

Building Applications for Embedded V800, V4.0, 30.1.2004

<span id="page-8-11"></span>[13] Wind River (Diab Data) for PowerPC Version 5.2.1

<span id="page-8-12"></span>[14] Wind River (Diab Data) for PowerPC Version 5.2.1

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-0"></span>**3.2 Related specification**

cation for Platform Types.

AUTOSAR provides a General Specification on Basic Software modules (see [\[4\]](#page-8-2)), which is also valid for Platform Types. Thus, the specification "General Specification on Basic Software modules" [\[4\]](#page-8-2) shall be considered as additional and required specifi-

10 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-3"></span>**4.3 Applicability to safety related environments**

The AUTOSAR [boolean](#page-24-0) type may be used if the correct usage (see [\[SWS\\_Platform\\_00027\]](#page-22-2)) is proven by a formal code review or a static analysis by a

The optimized AUTOSAR integer data types (\*\_least) may be used if the correct usage (see chapter [7.4\)](#page-22-0) is proven by a formal code review or a static analysis by a

11 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

validated static analysis tool.

validated static analysis tool.

<span id="page-11-0"></span>**5 Dependencies to other modules**

Two header file structures are applicable. One is depending on communication related basic software modules and the second is depending on non-communication related

12 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

None.

None

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code file structure**

<span id="page-11-3"></span>**5.1.2 Header file structure**

basic software modules.

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

<span id="page-12-0"></span>**6 Requirements Tracing**

is not fulfilled by this document.

The following tables reference the requirements specified in General Requirements on Basic Software Modules [\[5\]](#page-8-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

Basic Software shall support a tool based configuration

Basic SW module shall be readable for human beings

shall provide a hardware

Modules shall provide configuration rules and

by a function defined in a common API in the Basis-SW

service routines shall be done by the Operating System, complex drivers or modules

constraints to enable plausibility

13 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

abstraction layer

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

<span id="page-12-11"></span>**[SRS\_BSW\_00158]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

hardware in a separate initialization function

common standard.

C language shall conform to the MISRA C 2012 Standard.

<span id="page-12-7"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-12-10"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-12-12"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

<span id="page-12-13"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-12-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-12-1"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR

<span id="page-12-9"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-12-5"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-12-6"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-12-8"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-12-2"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

<span id="page-12-4"></span>**[SRS\_BSW\_00168]** SW components shall be tested

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00013\]](#page-24-6) [\[SWS\\_Platform\\_00014\]](#page-25-3) [\[SWS\\_Platform\\_00015\]](#page-25-4) [\[SWS\\_Platform\\_00016\]](#page-26-4) [\[SWS\\_Platform\\_00017\]](#page-26-5) [\[SWS\\_Platform\\_00018\]](#page-26-6) [\[SWS\\_Platform\\_00020\]](#page-27-4) [\[SWS\\_Platform\\_00021\]](#page-27-5) [\[SWS\\_Platform\\_00022\]](#page-28-2) [\[SWS\\_Platform\\_00023\]](#page-28-3) [\[SWS\\_Platform\\_00024\]](#page-29-3) [\[SWS\\_Platform\\_00025\]](#page-29-4)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

**Requirement Description Satisfied by**

shall provide information about their dependency from faults, signal qualities, driver demands

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be identified by an

Modules shall only import the necessary information

Modules shall use the following data types instead of native C

<span id="page-13-4"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Platform\\_00063\]](#page-43-1)

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

<span id="page-13-9"></span><span id="page-13-6"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_Platform\\_00063\]](#page-43-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Platform\\_00063\]](#page-43-1)

14 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

platform independent

Modules shall only export information needed by other

unambiguous name

<span id="page-13-2"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-13-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a

<span id="page-13-13"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-13-3"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software

<span id="page-13-7"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-13-8"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

modules

data types

<span id="page-13-0"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-13-10"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-13-5"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-13-11"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software

convention

the C file

keyword

<span id="page-13-12"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

**Requirement Description Satisfied by**

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

parameters for validity

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime

Modules shall check passed API

routines and functions that are running in interrupt context shall

<span id="page-14-9"></span><span id="page-14-6"></span>**[SRS\_BSW\_00326]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1) **[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Platform\\_00063\]](#page-43-1)

<span id="page-14-13"></span>**[SRS\_BSW\_00329]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

strictly separate error and status

shall be specified if it is called from interrupt context or not

provide an XML file that contains

<span id="page-14-2"></span>**[SRS\_BSW\_00338]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

15 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-14-11"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-14-4"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-5"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-14-12"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-14-14"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

<span id="page-14-15"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

<span id="page-14-19"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

the meta data

convention

<span id="page-14-0"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-14-1"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-14-3"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-14-18"></span>**[SRS\_BSW\_00341]** Module documentation shall

<span id="page-14-7"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-14-8"></span>**[SRS\_BSW\_00343]** The unit of time for specification

code, even mixed

physical time unit

<span id="page-14-16"></span>**[SRS\_BSW\_00333]** For each callback function it

<span id="page-14-10"></span>**[SRS\_BSW\_00335]** Status values naming

be kept short

<span id="page-14-17"></span>**[SRS\_BSW\_00321]** The version numbers of

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

**Requirement Description Satisfied by**

pre-compile configuration

basic set of module files

Modules shall allow the enabling/disabling of detection and reporting of development

Modules shall provide at least a

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

<span id="page-15-11"></span>**[SRS\_BSW\_00355]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

a standard return type shall be

Modules callback functions shall avoid return types other than

Modules callback functions are allowed to have parameters

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

Modules shall not return specific development error codes via the

as API parameter is forbidden for all AUTOSAR Basic Software

each AUTOSAR Basic Software

16 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Module shall be named according the defined

<span id="page-15-7"></span>**[SRS\_BSW\_00370]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

implemented by AUTOSAR Basic Software Modules shall be

link-time configuration

<span id="page-15-0"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-15-1"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-15-6"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-15-3"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

header file

<span id="page-15-8"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

<span id="page-15-5"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-15-10"></span>**[SRS\_BSW\_00357]** For success/failure of an API call

defined

void

<span id="page-15-15"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software

<span id="page-15-9"></span>**[SRS\_BSW\_00361]** All mappings of not standardized

<span id="page-15-2"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-15-12"></span>**[SRS\_BSW\_00371]** The passing of function pointers

Modules

<span id="page-15-4"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

<span id="page-15-14"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

void if possible

<span id="page-15-13"></span>**[SRS\_BSW\_00358]** The return type of init() functions

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00026\]](#page-24-7) [\[SWS\\_Platform\\_00027\]](#page-22-2) [\[SWS\\_Platform\\_00034\]](#page-22-3)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

**Requirement Description Satisfied by**

provide a readable module vendor identification

report wake-up reasons

<span id="page-16-18"></span>**[SRS\_BSW\_00376]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

return a module specific types

provide a module identifier in the header file and in the module

<span id="page-16-1"></span>**[SRS\_BSW\_00381]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

<span id="page-16-19"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-16-14"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-16-17"></span>**[SRS\_BSW\_00377]** A Basic Software Module can

boolean type

XML description file.

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

configuration for detecting an

group configuration parameters that are defined for the same

unique within the module

<span id="page-16-15"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Platform\\_00063\]](#page-43-1)

<span id="page-16-4"></span>**[SRS\_BSW\_00387]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

<span id="page-16-6"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_Platform\\_00063\]](#page-43-1)

<span id="page-16-9"></span><span id="page-16-8"></span>**[SRS\_BSW\_00391]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1) **[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Platform\\_00063\]](#page-43-1) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_Platform\\_00063\]](#page-43-1)

> specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes

multiplicities for each parameter/

17 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

specifications shall list all configuration parameter

for changing values and

least in the description

<span id="page-16-0"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-16-20"></span>**[SRS\_BSW\_00379]** All software modules shall

<span id="page-16-2"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-16-3"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-16-16"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

error

<span id="page-16-5"></span>**[SRS\_BSW\_00388]** Containers shall be used to

object

<span id="page-16-7"></span>**[SRS\_BSW\_00390]** Parameter content shall be

<span id="page-16-11"></span><span id="page-16-10"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-16-12"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-16-13"></span>**[SRS\_BSW\_00396]** The Basic Software Module

container

parameters

dependencies

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

**Requirement Description Satisfied by**

pre-compile time are fixed before compilation starts

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

be loaded after the code

instances of configuration parameters shall be available

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from

Modules shall apply a naming rule for enabling/disabling the

<span id="page-17-2"></span>**[SRS\_BSW\_00412]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

18 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

instances of BSW modules shall

to a configuration structure as

<span id="page-17-3"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-17-4"></span>**[SRS\_BSW\_00398]** The link-time configuration is

before linking

<span id="page-17-5"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-17-6"></span>**[SRS\_BSW\_00400]** Parameter shall be selected

started

<span id="page-17-15"></span>**[SRS\_BSW\_00401]** Documentation of multiple

<span id="page-17-0"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-17-1"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-17-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-17-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-17-11"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software

rule

<span id="page-17-9"></span>**[SRS\_BSW\_00409]** All production code error ID

<span id="page-17-12"></span>**[SRS\_BSW\_00410]** Compiler switches shall have

<span id="page-17-13"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-17-10"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-17-14"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

single parameter

module is called

Modules configuration parameters shall be named according to a specific naming

Dem configuration

existence of the API

defined values

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

[\[SWS\\_Platform\\_00063\]](#page-43-1)

**Requirement Description Satisfied by**

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

configuration parameter is implemented as "const" it should be placed into a separate c-file

information is done within the

interfaces shall be describable with the means of the SW-C

main processing functions for read/receive and write/transmit

<span id="page-18-6"></span>**[SRS\_BSW\_00420]** No description [\[SWS\\_Platform\\_00063\]](#page-43-1)

<span id="page-18-3"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Platform\\_00063\]](#page-43-1)

19 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-18-8"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

header file

<span id="page-18-1"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-18-7"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-18-5"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

DEM

<span id="page-18-2"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

<span id="page-18-4"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

<span id="page-18-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time

<span id="page-19-0"></span>**7 Functional specification**

sion invalidates the AUTOSAR conformity.c*()*

be indicated by defining [CPU\\_TYPE](#page-31-4).c*()*

**[SWS\_Platform\_00002]** dIt is not allowed to add any extension to this file. Any exten-

**[SWS\_Platform\_00044]** dFor each platform the register width of the CPU used shall

**[SWS\_Platform\_00045]** dAccording to the register width of the CPU used, [CPU\\_TYPE](#page-31-4) shall be assigned to one of the symbols [CPU\\_TYPE\\_8](#page-31-5), [CPU\\_TYPE\\_16](#page-31-6), [CPU\\_TYPE\\_32](#page-31-7)

The pattern for bit, byte and word ordering in native types, such as integers, is called

**[SWS\_Platform\_00043]** dFor each platform the appropriate bit order on register level shall be indicated in the platform types header file using the symbol [CPU\\_BIT\\_ORDER](#page-31-9).c

**[SWS\_Platform\_00046]** dFor each platform the appropriate byte order on memory level shall be indicated in the platform types header file using the symbol [CPU\\_BYTE\\_-](#page-31-10)

**[SWS\_Platform\_00048]** dIn case of Big Endian bit ordering [CPU\\_BIT\\_ORDER](#page-31-9) shall be

**[SWS\_Platform\_00049]** dIn case of Little Endian bit ordering [CPU\\_BIT\\_ORDER](#page-31-9) shall

20 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

assigned to [MSB\\_FIRST](#page-31-11) in the platform types header file.c*()*

be assigned to [LSB\\_FIRST](#page-31-12) in the platform types header file.c*()*

<span id="page-19-1"></span>**7.1 General issues**

<span id="page-19-2"></span>**7.2 CPU Type**

or [CPU\\_TYPE\\_64](#page-31-8).c*()*

<span id="page-19-3"></span>**7.3 Endianess**

*endianess*.

[ORDER](#page-31-10).c*()*

<span id="page-19-4"></span>**7.3.1 Bit Ordering (Register)**

*()*

**Figure 7.1: Big Endian bit ordering versus Little Endian bit ordering**

The *naming* convention Bit0, Bit1, etc. and the bit's *significance* within a byte, word, etc. are different topics and shall not be mixed. The counting scheme of bits in Motorola[\[6\]](#page-8-4) µC-architecture's (Big Endian Bit Order) starts with Bit0 indicating the Most Significant Bit, whereas all other µC using Little Endian Bit Order assign Bit0 to be the Least

The MSB in an accumulator is always stored as the left-most bit regardless of the CPU type. Hence, Big and Little Endianess bit orders imply different bit-naming conventions.

**[SWS\_Platform\_00050]** dIn case of Big Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-31-10) shall

21 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

be assigned to [HIGH\\_BYTE\\_FIRST](#page-31-13) in the platform types header file.c*()*

**Important Note:**

Significant Bit!

<span id="page-20-0"></span>**7.3.2 Byte Ordering (Memory)**

[HIGH\\_BYTE\\_FIRST](#page-31-13))

**Figure 7.2: Big Endian ([HIGH\\_BYTE\\_FIRST](#page-31-13)) byte ordering**

n Byte1 Most Significant Byte [\(](#page-31-13)

n+1 Byte0 Least Significant Byte

shall be assigned to [LOW\\_BYTE\\_FIRST](#page-32-3) in the platform types header file.c*()*

**[SWS\_Platform\_00051]** dIn case of Little Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-31-10)

**Figure 7.3: Little Endian ([LOW\\_BYTE\\_FIRST](#page-32-3)) byte ordering**

22 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Address Data Order*

[LOW\\_BYTE\\_FIRST](#page-32-3))

*Address Data Order*

*Byte0*.

Examples of usage:

[least](#page-27-6)

<span id="page-22-1"></span>**7.5 Boolean data type**

<sup>1</sup> boolean var = TRUE;

<sup>1</sup> boolean var = FALSE;

<sup>2</sup> ...

<sup>2</sup> ...

<sup>3</sup> var = TRUE; <sup>4</sup> var = FALSE;

n Byte0 Least Significant Byte [\(](#page-32-3)

n+1 Byte1 Most Significant Byte

**Naming convention for illustration:** The Most Significant Byte within a 16 bit wide data is named *Byte1*. The Least Significant Byte within a 16 bit wide data is named

**Important Note:** The naming convention *Byte0* and *Byte1* is not unique and may be

For details refer to the chapter "AUTOSAR Integer Data Types" of the document "Gen-

• Switch case arguments (e.g. maximum number of states = 17 ⇒ use [uint8\\_-](#page-27-6)

<span id="page-22-2"></span>**[SWS\_Platform\_00027]** dThe standard AUTOSAR type [boolean](#page-24-0) shall be implemented as an unsigned integer with a bit length that is the shortest one natively

<span id="page-22-3"></span>**[SWS\_Platform\_00034]** dThe standard AUTOSAR type [boolean](#page-24-0) shall only be used in conjunction with the standard symbols [TRUE](#page-32-4) and [FALSE](#page-32-5). For value assignments of variables of type [boolean](#page-24-0) no arithmetic or logical operators (+, ++, -, --, \*, /, %, <<,

23 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

supported by the platform (in general 8 bits).c*[\(SRS\\_BSW\\_00378\)](#page-16-0)*

>>, ~, &) must be used. The only allowed forms of assignment are:

<sup>5</sup> var = (a < b) /\* same for ">", "<=", ">=" \*/

<sup>6</sup> var = (c && d) /\* same for "!", "||" \*/ <sup>7</sup> var = (e != f) /\* same for "==" \*/

The only allowed forms of comparison are:

• Loop counters (e.g. maximum loop count = 124 ⇒ use [uint8\\_least](#page-27-6)

different in the manufacturer's reference documentation for a particular µC.

<span id="page-22-0"></span>**7.4 Optimized integer data types**

eral Requirements on Basic Software Modules" [\[4\]](#page-8-2).

 if (var == TRUE) ... if (var == FALSE) ... if (var != TRUE) ... if (var != FALSE) ...

<span id="page-23-0"></span>**7.6 Error classification**

the respective subsections below.

There are no development errors.

<span id="page-23-1"></span>**7.6.1 Development Errors**

<span id="page-23-2"></span>**7.6.2 Runtime Errors**

<span id="page-23-3"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-23-4"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-23-5"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[4\]](#page-8-2) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

24 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<sup>7</sup> if (var) ... <sup>8</sup> if (!var) ...

c*[\(SRS\\_BSW\\_00378\)](#page-16-0)*

BSW modules.

<span id="page-24-1"></span>**8 API specification**

<span id="page-24-2"></span>**8.1 Imported types**

<span id="page-24-3"></span>**8.2 Type definitions**

<span id="page-24-7"></span>**[SWS\_Platform\_00026]** d

<span id="page-24-0"></span>*Name* boolean *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00378\)](#page-16-0)*

<span id="page-24-5"></span>**8.2.2 uint8**

<span id="page-24-6"></span>**[SWS\_Platform\_00013]** d

*Available via* Platform\_Types.h

but where no pointers can point to.c*()*

impacts the chosen ranges for these types.c*()*

*Range* FALSE 0 –

See [\[SWS\\_Platform\\_00027\]](#page-22-2) for implementation and usage.

**[SWS\_Platform\_00061]** dConcerning the signed integer types, AUTOSAR supports for compiler and target implementation only 2 complement arithmetic. This directly

TRUE 1 – *Description* This standard AUTOSAR type shall only be used together with the definitions TRUE and FALSE.

**[SWS\_Platform\_00060]** dThe [boolean](#page-24-0) type shall always be mapped to a platform specific type where pointers can be applied to in order to enable a passing of parameters via API.There are specific BIT types of some HW platforms which are very efficient

25 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Not applicable.

<span id="page-24-4"></span>**8.2.1 boolean**

*Name* uint8 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-25-3"></span>**[SWS\_Platform\_00014]** d

*Name* uint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-25-4"></span>**[SWS\_Platform\_00015]** d

*Name* uint32 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

**[SWS\_Platform\_00066]** d

<span id="page-25-2"></span>**8.2.5 uint64**

*Available via* Platform\_Types.h

<span id="page-25-1"></span>**8.2.4 uint32**

*Available via* Platform\_Types.h

<span id="page-25-0"></span>**8.2.3 uint16**

*Available via* Platform\_Types.h

*Range* 0..255 – 0x00..0xFF

*Range* 0..65535 – 0x0000..0xFFFF

*Range* 0..4294967295 – 0x00000000..0xFFFFFFFF

26 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall be of 8 bit unsigned.

*Description* This standard AUTOSAR type shall be of 16 bit unsigned.

*Description* This standard AUTOSAR type shall be 32 bit unsigned.

FFFFFFFFFFFFFFFF

<span id="page-26-0"></span>*Name* uint64 *Kind* Type

*Variation* –

c*()*

<span id="page-26-1"></span>**8.2.6 sint8**

*Available via* Platform\_Types.h

<span id="page-26-4"></span>**[SWS\_Platform\_00016]** d

*Name* sint8 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-26-5"></span>**[SWS\_Platform\_00017]** d

*Name* sint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-26-6"></span>**[SWS\_Platform\_00018]** d

<span id="page-26-3"></span>**8.2.8 sint32**

*Available via* Platform\_Types.h

<span id="page-26-2"></span>**8.2.7 sint16**

*Available via* Platform\_Types.h

*Range* 0..18446744073709551615 – 0x0000000000000000..0x

*Range* -128..+127 – 0x80..0x7F

*Range* -32768..+32767 – 0x8000..0x7FFF

27 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall be of 8 bit signed.

*Description* This standard AUTOSAR type shall be of 16 bit signed.

*Description* This standard AUTOSAR type shall be 64 bit unsigned.

– 0x8000000000000000 ..

0x7FFFFFFFFFFFFFFF

*Name* sint32 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

**[SWS\_Platform\_00067]** d

*Range* -9223372036854775808 ..

*Available via* Platform\_Types.h

<span id="page-27-0"></span>9223372036854775807

*Description* This standard AUTOSAR type shall be 64 bit signed.

*Range* At least 0..255 – 0x00..0xFF

28 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This optimized AUTOSAR type shall be at least 8 bit unsigned.

*Name* sint64 *Kind* Type

*Variation* –

<span id="page-27-2"></span>**8.2.10 uint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-27-3"></span>**8.2.11 uint16\_least**

<span id="page-27-5"></span>**[SWS\_Platform\_00021]** d

<span id="page-27-4"></span>**[SWS\_Platform\_00020]** d

<span id="page-27-6"></span>*Name* uint8\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

See chapter [7.4](#page-22-0) for implementation and usage.

c*()*

<span id="page-27-1"></span>**8.2.9 sint64**

*Available via* Platform\_Types.h

*Range* -2147483648..+2147483647 – 0x80000000..0x7FFFFFFF

*Description* This standard AUTOSAR type shall be 32 bit signed.

*Name* uint16\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

See chapter [7.4](#page-22-0) for implementation and usage.

See chapter [7.4](#page-22-0) for implementation and usage.

See chapter [7.4](#page-22-0) for implementation and usage.

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-28-0"></span>**8.2.12 uint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-28-1"></span>**8.2.13 sint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-28-3"></span>**[SWS\_Platform\_00023]** d

*Name* sint8\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

<span id="page-28-2"></span>**[SWS\_Platform\_00022]** d

*Name* uint32\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

*Range* At least 0..65535 – 0x0000..0xFFFF

*Range* At least 0..4294967295 – 0x00000000..0xFFFFFFFF

*Description* This optimized AUTOSAR type shall be at least 16 bit unsigned.

*Description* This optimized AUTOSAR type shall be at least 32 bit unsigned.

*Range* At least -128..+127 – 0x80..0x7F

29 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This optimized AUTOSAR type shall be at least 8 bit signed.

– 0x80000000..0x7FFFFFFF

– –

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary32".

*Description* This standard AUTOSAR type shall follow the 32-bit binary interchange format according to IEEE

30 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-29-0"></span>**8.2.14 sint16\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

<span id="page-29-1"></span>**8.2.15 sint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-13-0)*

**[SWS\_Platform\_00041]** d

*Name* float32 *Kind* Type

*Variation* –

c*()*

*Range* -3.4028235e+38 ..

*Available via* Platform\_Types.h

<span id="page-29-2"></span>**8.2.16 float32**

<span id="page-29-4"></span>**[SWS\_Platform\_00025]** d

*Name* sint32\_least *Kind* Type *Derived from* sint *Range* At least

*Available via* Platform\_Types.h

<span id="page-29-3"></span>**[SWS\_Platform\_00024]** d

*Name* sint16\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

*Range* At least -32768..+32767 – 0x8000..0x7FFF

*Description* This optimized AUTOSAR type shall be at least 16 bit signed.

See chapter [7.4](#page-22-0) for implementation and usage.

-2147483648..+2147483647

See chapter [7.4](#page-22-0) for implementation and usage.

+3.4028235e+38

*Description* This optimized AUTOSAR type shall be at least 32 bit signed.

– –

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary64".

Note: This type shall be used for buffers that contain data returned to the caller.

Note: This type shall be used for buffers that are passed to the callee.

31 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall follow the 64-bit binary interchange format according to IEEE

<span id="page-30-0"></span>**8.2.17 float64**

<span id="page-30-1"></span>**8.2.18 VoidPtr**

**[SWS\_Platform\_91001]** d

*Name* VoidPtr *Kind* Pointer *Type* void\*

*Variation* –

<span id="page-30-2"></span>**8.2.19 ConstVoidPtr**

*Variation* –

**[SWS\_Platform\_91002]** d

*Name* ConstVoidPtr *Kind* Const Pointer *Type* const void\*

*Available via* Platform\_Types.h

*Available via* Platform\_Types.h

c*()*

c*()*

c*()*

**[SWS\_Platform\_00042]** d

*Name* float64 *Kind* Type

*Range* -1.7976931348623157e+308 ..

*Available via* Platform\_Types.h

+1.7976931348623157e+308

*Description* This standard AUTOSAR type shall be a void pointer

*Description* This standard AUTOSAR type shall be a void pointer to const.

<span id="page-31-6"></span><span id="page-31-5"></span><span id="page-31-4"></span>CPU\_TYPE\_8 – Indicating a 8 bit processor CPU\_TYPE\_16 – Indicating a 16 bit processor CPU\_TYPE\_32 – Indicating a 32 bit processor

<span id="page-31-8"></span><span id="page-31-7"></span>CPU\_TYPE\_64 – Indicating a 64 bit processor

<span id="page-31-11"></span><span id="page-31-9"></span>MSB\_FIRST – The most significant bit is the first bit of the bit

<span id="page-31-12"></span>LSB\_FIRST – The least significant bit is the first bit of the bit

sequence.

sequence.

the low byte.

*Description* This symbol shall be defined as #define having one of the values CPU\_TYPE\_8, CPU\_TYPE\_16,

*Description* This symbol shall be defined as #define having one of the values MSB\_FIRST or LSB\_FIRST

*Range* HIGH\_BYTE\_FIRST – Within uint16, the high byte is located before

<span id="page-31-13"></span><span id="page-31-10"></span>5

32 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

CPU\_TYPE\_32 or CPU\_TYPE\_64 according to the platform.

<span id="page-31-0"></span>**8.3 Symbol definitions**

**[SWS\_Platform\_00064]** d

*Name* CPU\_TYPE *Kind* Enumeration

*Available via* Platform\_Types.h

<span id="page-31-2"></span>**8.3.2 CPU\_BIT\_ORDER**

**[SWS\_Platform\_00038]** d

*Name* CPU\_BIT\_ORDER *Kind* Enumeration

*Available via* Platform\_Types.h

<span id="page-31-3"></span>**8.3.3 CPU\_BYTE\_ORDER**

*Name* CPU\_BYTE\_ORDER

**[SWS\_Platform\_00039]** d

*Kind* Enumeration

according to the platform.

<span id="page-31-1"></span>**8.3.1 CPU\_TYPE**

*Range*

c*()*

*Range*

c*()*

<span id="page-32-3"></span>4

*Description* This symbol shall be defined as #define having one of the values HIGH\_BYTE\_FIRST or LOW\_

BYTE\_FIRST according to the platform.

*Range* FALSE 0x00 –

#ifndef TRUE #define TRUE 1 #endif

#ifndef FALSE #define FALSE 0

tions shall be avoided using a conditional check.c*()*

[boolean](#page-24-0) type defined in Platform\_Types.h.c*()*

#endif

*Available via* Platform\_Types.h

<span id="page-32-1"></span>**8.4 Function definitions**

<span id="page-32-2"></span>**8.5 Call-back notifications**

Not applicable.

Not applicable.

*Description* The symbols TRUE and FALSE shall be defined as follows:

<span id="page-32-5"></span><span id="page-32-4"></span>TRUE 0x01 –

**[SWS\_Platform\_00054]** dIn case of in-built compiler support of the symbols, redefini-

**[SWS\_Platform\_00055]** dThese symbols shall only be used in conjunction with the

33 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Available via* Platform\_Types.h

<span id="page-32-0"></span>**8.3.4 TRUE, FALSE**

**[SWS\_Platform\_00056]** d

*Name* TRUE\_FALSE *Kind* Enumeration

c*()*

c*()*

LOW\_BYTE\_FIRST – Within uint16, the low byte is located before

the high byte.

<span id="page-33-0"></span>**8.6 Scheduled functions**

<span id="page-33-1"></span>**8.7 Expected Interfaces**

34 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Not applicable.

Not applicable.

<span id="page-34-0"></span>**9 Sequence diagrams**

35 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Not applicable.

<span id="page-35-0"></span>**10 Configuration specification**

For details refer to the chapter 10.3 "Published Information" in [\[4\]](#page-8-2).

36 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-35-1"></span>**10.1 Published parameters**

<span id="page-36-0"></span>**A Annex**

ANSI C types:

Symbols:

Types:

<span id="page-36-1"></span>**A.1 Type definitions - general**

 #define CPU\_TYPE\_8 8 #define CPU\_TYPE\_16 16 #define CPU\_TYPE\_32 32 #define CPU\_TYPE\_64 64 #define MSB\_FIRST 0 #define LSB\_FIRST 1 #define HIGH\_BYTE\_FIRST 0 #define LOW\_BYTE\_FIRST 1

<span id="page-36-2"></span>**A.2 Type definitions - S12X**

 #define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef signed char sint8\_least; typedef unsigned char uint8\_least; typedef signed short sint16\_least; typedef unsigned short uint16\_least; typedef signed long sint32\_least; typedef unsigned long uint32\_least; typedef float float32; typedef double float64;

<span id="page-36-3"></span>**A.3 Type definitions - ST10**

ping to the ANSI C types:

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

The platform type files for all platforms could contain the following symbols:

The platform types for Freescale S12X[\[7\]](#page-8-5)[\[8\]](#page-8-6)[\[9\]](#page-8-7) could have the following mapping to the

The platform types for ST Microelectronics ST10[\[10\]](#page-8-8)[\[11\]](#page-8-9) could have the following map-

37 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Symbols:

Types:

 #define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned short uint8\_least; typedef unsigned short uint16\_least; typedef unsigned long uint32\_least; typedef signed short sint8\_least; typedef signed short sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-37-0"></span>**A.4 Type definitions - ST30**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

the ANSI C types:

Symbols:

Types:

The platform types for STMicroelectronics ST30 could have the following mapping to

38 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

 typedef float float32; typedef double float64;

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-38-1"></span>**A.6 Type definitions - MPC5554**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER MSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16;

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

to the ANSI C types:

Symbols:

Types:

The platform types for NEC V850[\[12\]](#page-8-10) could have the following mapping to the ANSI C

The platform types for Freescale MPC5554[\[13\]](#page-8-11)[\[14\]](#page-8-12) could have the following mapping

39 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-38-0"></span>**A.5 Type definitions - V850**

types:

Types:

Symbols:

 typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-39-0"></span>**A.7 Type definitions - TC1796/TC1766**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-39-1"></span>**A.8 Type definitions - MB91F**

to the ANSI C types:

Symbols:

Types:

types:

Symbols:

The platform types for Infineon TC1796/TC1766[\[15\]](#page-8-13) could have the following mapping

The platform types for Fujitsu MB91F could have the following mapping to the ANSI C

40 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-40-0"></span>**A.9 Type definitions - M16C/M32C**

 #define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned short uint8\_least; typedef unsigned short uint16\_least; typedef unsigned long uint32\_least; typedef signed short sint8\_least; typedef signed short sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

the ANSI C types:

Symbols:

Types:

The platform types for Renesas M16C and M32C could have the following mapping to

41 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Types:

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

<span id="page-41-0"></span>**A.10 Type definitions - SHx**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed int sint32; typedef signed long long sint64; typedef unsigned int uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-41-1"></span>**A.11 Type definitions - ARM Cortex A53**

 #define CPU\_TYPE CPU\_TYPE\_64 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef unsigned char uint8; typedef unsigned short uint16; typedef unsigned int uint32; typedef unsigned long long uint64; typedef signed char sint8; typedef signed short sint16; typedef signed int sint32; typedef signed long long sint64; typedef unsigned int uint8\_least;

mapping to the ANSI C types:

Symbols:

Types:

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

types:

Types:

Symbols:

The platform types for Renesas SHx could have the following mapping to the ANSI C

The platform types for ARM Cortex A53[\[16\]](#page-8-14) in Little Endian could have the following

42 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

 typedef unsigned int uint16\_least; typedef unsigned int uint32\_least; typedef signed int sint8\_least; typedef signed int sint16\_least; typedef signed int sint32\_least; typedef float float32; typedef double float64;

43 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-43-0"></span>**B Not applicable requirements**

*[BSW\\_00321,](#page-14-17) [SRS\\_BSW\\_00341,](#page-14-18) [SRS\\_BSW\\_00334\)](#page-14-19)*

<span id="page-43-1"></span>**[SWS\_Platform\_00063]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00344,](#page-15-0) [SRS\\_BSW\\_00404,](#page-17-0) [SRS\\_BSW\\_00405,](#page-17-1) [SRS\\_BSW\\_00345,](#page-15-1) [SRS\\_BSW\\_00159,](#page-12-1) [SRS\\_BSW\\_00167,](#page-12-2) [SRS\\_BSW\\_00171,](#page-13-1) [SRS\\_BSW\\_00170,](#page-13-2) [SRS\\_-](#page-18-0) [BSW\\_00419,](#page-18-0) [SRS\\_BSW\\_00381,](#page-16-1) [SRS\\_BSW\\_00412,](#page-17-2) [SRS\\_BSW\\_00383,](#page-16-2) [SRS\\_-](#page-16-3) [BSW\\_00384,](#page-16-3) [SRS\\_BSW\\_00387,](#page-16-4) [SRS\\_BSW\\_00388,](#page-16-5) [SRS\\_BSW\\_00389,](#page-16-6) [SRS\\_-](#page-16-7) [BSW\\_00390,](#page-16-7) [SRS\\_BSW\\_00391,](#page-16-8) [SRS\\_BSW\\_00392,](#page-16-9) [SRS\\_BSW\\_00393,](#page-16-10) [SRS\\_-](#page-16-11) [BSW\\_00394,](#page-16-11) [SRS\\_BSW\\_00395,](#page-16-12) [SRS\\_BSW\\_00396,](#page-16-13) [SRS\\_BSW\\_00397,](#page-17-3) [SRS\\_-](#page-17-4) [BSW\\_00398,](#page-17-4) [SRS\\_BSW\\_00399,](#page-17-5) [SRS\\_BSW\\_00400,](#page-17-6) [SRS\\_BSW\\_00375,](#page-16-14) [SRS\\_-](#page-12-3) [BSW\\_00101,](#page-12-3) [SRS\\_BSW\\_00416,](#page-18-1) [SRS\\_BSW\\_00406,](#page-17-7) [SRS\\_BSW\\_00168,](#page-12-4) [SRS\\_-](#page-17-8) [BSW\\_00407,](#page-17-8) [SRS\\_BSW\\_00423,](#page-18-2) [SRS\\_BSW\\_00429,](#page-18-3) [SRS\\_BSW\\_00432,](#page-18-4) [SRS\\_-](#page-14-0) [BSW\\_00336,](#page-14-0) [SRS\\_BSW\\_00337,](#page-14-1) [SRS\\_BSW\\_00338,](#page-14-2) [SRS\\_BSW\\_00369,](#page-15-2) [SRS\\_-](#page-14-3) [BSW\\_00339,](#page-14-3) [SRS\\_BSW\\_00422,](#page-18-5) [SRS\\_BSW\\_00420,](#page-18-6) [SRS\\_BSW\\_00417,](#page-18-7) [SRS\\_-](#page-14-4) [BSW\\_00323,](#page-14-4) [SRS\\_BSW\\_00409,](#page-17-9) [SRS\\_BSW\\_00385,](#page-16-15) [SRS\\_BSW\\_00386,](#page-16-16) [SRS\\_-](#page-12-5) [BSW\\_00161,](#page-12-5) [SRS\\_BSW\\_00162,](#page-12-6) [SRS\\_BSW\\_00005,](#page-12-7) [SRS\\_BSW\\_00415,](#page-18-8) [SRS\\_-](#page-12-8) [BSW\\_00164,](#page-12-8) [SRS\\_BSW\\_00325,](#page-14-5) [SRS\\_BSW\\_00326,](#page-14-6) [SRS\\_BSW\\_00342,](#page-14-7) [SRS\\_-](#page-14-8) [BSW\\_00343,](#page-14-8) [SRS\\_BSW\\_00160,](#page-12-9) [SRS\\_BSW\\_00007,](#page-12-10) [SRS\\_BSW\\_00300,](#page-13-3) [SRS\\_-](#page-17-10) [BSW\\_00413,](#page-17-10) [SRS\\_BSW\\_00347,](#page-15-3) [SRS\\_BSW\\_00305,](#page-13-4) [SRS\\_BSW\\_00307,](#page-13-5) [SRS\\_-](#page-13-6) [BSW\\_00310,](#page-13-6) [SRS\\_BSW\\_00373,](#page-15-4) [SRS\\_BSW\\_00327,](#page-14-9) [SRS\\_BSW\\_00335,](#page-14-10) [SRS\\_-](#page-15-5) [BSW\\_00350,](#page-15-5) [SRS\\_BSW\\_00408,](#page-17-11) [SRS\\_BSW\\_00410,](#page-17-12) [SRS\\_BSW\\_00411,](#page-17-13) [SRS\\_-](#page-15-6) [BSW\\_00346,](#page-15-6) [SRS\\_BSW\\_00158,](#page-12-11) [SRS\\_BSW\\_00314,](#page-14-11) [SRS\\_BSW\\_00370,](#page-15-7) [SRS\\_-](#page-15-8) [BSW\\_00348,](#page-15-8) [SRS\\_BSW\\_00361,](#page-15-9) [SRS\\_BSW\\_00301,](#page-13-7) [SRS\\_BSW\\_00302,](#page-13-8) [SRS\\_-](#page-14-12) [BSW\\_00328,](#page-14-12) [SRS\\_BSW\\_00312,](#page-13-9) [SRS\\_BSW\\_00357,](#page-15-10) [SRS\\_BSW\\_00377,](#page-16-17) [SRS\\_-](#page-15-11) [BSW\\_00355,](#page-15-11) [SRS\\_BSW\\_00306,](#page-13-10) [SRS\\_BSW\\_00308,](#page-13-11) [SRS\\_BSW\\_00309,](#page-13-12) [SRS\\_-](#page-15-12) [BSW\\_00371,](#page-15-12) [SRS\\_BSW\\_00358,](#page-15-13) [SRS\\_BSW\\_00414,](#page-17-14) [SRS\\_BSW\\_00376,](#page-16-18) [SRS\\_-](#page-15-14) [BSW\\_00359,](#page-15-14) [SRS\\_BSW\\_00360,](#page-15-15) [SRS\\_BSW\\_00329,](#page-14-13) [SRS\\_BSW\\_00330,](#page-14-14) [SRS\\_-](#page-14-15) [BSW\\_00331,](#page-14-15) [SRS\\_BSW\\_00009,](#page-12-12) [SRS\\_BSW\\_00401,](#page-17-15) [SRS\\_BSW\\_00172,](#page-13-13) [SRS\\_-](#page-12-13) [BSW\\_00010,](#page-12-13) [SRS\\_BSW\\_00333,](#page-14-16) [SRS\\_BSW\\_00374,](#page-16-19) [SRS\\_BSW\\_00379,](#page-16-20) [SRS\\_-](#page-14-17)*

44 of 44 Document ID 48: AUTOSAR\_SWS\_PlatformTypes