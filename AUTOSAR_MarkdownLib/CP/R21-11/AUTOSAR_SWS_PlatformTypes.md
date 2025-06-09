• Editorial changes and clarifications. • Requirements tracing improved.

• "VoidPtr" and "ConstVoidPtr" added • Document converted from Word to

• Wrong "Available via" references

• Changed Document Status from

• Support for 64 bit MCU's added.

appropriate binary interchange format of IEEE 754-2008.

• Float types shall follow the

• Chapter 7.6 "Error classification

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

1 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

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

**Document Identification No** 48

• Removed SWS\_Platform\_00063 as the influence of Post-build time configuration parameters on header

• Types [uint64](#page-21-0) and [sint64](#page-23-0) added.

• Removed chapter(s) on change

• Clarified use of operators for

• Implemented new traceability

across several releases. • Changed "Module Short Name" (MSN) to "Module Abbreviation" (MAB) for the use of API service

prefixes such as "CanIf".

• Restored PLATFORM012. • Clarified endian support.

width architectures. • Legal disclaimer revised.

Administration • Legal disclaimer revised.

2 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• Detailed published parameter names (module names) in chapter 10. The previous definition was ambigous

• Clarified support for variable register

[boolean](#page-20-0) variables.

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

[boolean](#page-20-0) in the precompile definition (#define) for macros TRUE and FALSE ("#define TRUE ( (boolean) 1)" has become

processors.

extended.

integer.

Administration • Second release.

Administration • First release.

3 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• Removal the explicit cast to

"#define TRUE 1"). • Document meta information

• Legal disclaimer revised. • Release Notes added. • "Advice for users" revised. • "Revision Information" added.

• Small layout adaptations made.

• [boolean](#page-20-0) type has been defined as an eight bit long unsigned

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

4 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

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

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-20-1) 21

5 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

[8.1 Imported types](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 boolean](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 uint8](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.3 uint16](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.4 uint32](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.5 uint64](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.6 sint8](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.7 sint16](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 General issues](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 CPU Type](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 Endianess](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.1 Bit Ordering \(Register\)](#page-15-4) . . . . . . . . . . . . . . . . . . . . . 16 [7.3.2 Byte Ordering \(Memory\)](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [7.4 Optimized integer data types](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 Boolean data type](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6 Error classification](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.1 Development Errors](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.2 Runtime Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.3 Transient Faults](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.4 Production Errors](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.5 Extended Production Errors](#page-19-5) . . . . . . . . . . . . . . . . . . . 20

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header file structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Applicability to safety related environments](#page-9-3) . . . . . . . . . . . . . . . . 10

[8.2.8 sint32](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.9 sint64](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.10 uint8\\_least](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.11 uint16\\_least](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.12 uint32\\_least](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.13 sint8\\_least](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.14 sint16\\_least](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.15 sint32\\_least](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.16 float32](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.17 float64](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.18 VoidPtr](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.19 ConstVoidPtr](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3 Symbol definitions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.1 CPU\\_TYPE](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.2 CPU\\_BIT\\_ORDER](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.3 CPU\\_BYTE\\_ORDER](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.4 TRUE, FALSE](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4 Function definitions](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.5 Call-back notifications](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6 Scheduled functions](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.7 Expected Interfaces](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[9 Sequence diagrams](#page-30-0) 31

[10 Configuration specification](#page-31-0) 32

[A Annex](#page-32-0) 33

[B Not applicable requirements](#page-39-0) 40

6 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

[10.1 Published parameters](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[A.1 Type definitions - general](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.2 Type definitions - S12X](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.3 Type definitions - ST10](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.4 Type definitions - ST30](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.5 Type definitions - V850](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [A.6 Type definitions - MPC5554](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35 [A.7 Type definitions - TC1796/TC1766](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [A.8 Type definitions - MB91F](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [A.9 Type definitions - M16C/M32C](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [A.10 Type definitions - SHx](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [A.11 Type definitions - ARM Cortex A53](#page-37-1) . . . . . . . . . . . . . . . . . . . . 38

<span id="page-6-0"></span>**1 Introduction and functional overview**

come platform and compiler independent.

software module from platform A to B.

This document specifies the AUTOSAR platform types header file. It contains all platform dependent types and symbols. Those types must be abstracted in order to be-

It is required that all platform types files are unique within the AUTOSAR community to guarantee unique types per platform and to avoid type changes when moving a

7 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

glossary. These must appear in a local glossary.

SDU Service Data Unit (payload)

*Acronym Description*

*Abbreviation Description*

int Integer

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

• It is incremented by 1.

8 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• An unsigned char has the value of 255.

Rollover mechanism The following example sequence is called 'rollover':

• The result is 0.

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

Motorola HC12 Assembler, 2.6.2004

Motorola HC12 Compiler, 2.6.2004

Smart Linker, 2.4.2004

<span id="page-8-9"></span>[7] TASKING for ST10 V8.5

<span id="page-8-10"></span>[8] TASKING for ST10 V8.5

<span id="page-8-11"></span>[9] GreenHills MULTI for V850 V4.0.5

<span id="page-8-14"></span>[12] TASKING for TriCore TC1796 V2.1R1

<span id="page-8-15"></span>[13] ARM ADS compiler manual

<span id="page-8-2"></span>**3.2 Related specification**

cation for Platform Types.

V5.16

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-6"></span><span id="page-8-5"></span>[3] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12, V4.5

[4] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25)

<span id="page-8-7"></span>[5] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25)

<span id="page-8-8"></span>[6] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25)

C166/ST10 v8.5 C Cross-Assembler, Linker/Locator, Utilities User's Manual,

Wind River Compiler for Power PC - Getting Started, Edition 2, 8.5.2004

Wind River Compiler for Power PC - User's Guide,Edition 2, 11.5.2004

TriCore v2.0 C Cross-Compiler, Assembler, Linker User's Guide V1.2

AUTOSAR provides a General Specification on Basic Software modules (see [\[1\]](#page-8-3)), which is also valid for Platform Types. Thus, the specification "General Specification on Basic Software modules" [\[1\]](#page-8-3) shall be considered as additional and required specifi-

9 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

C166/ST10 v8.5 C Cross-Compiler User's Manual, V5.16

Building Applications for Embedded V800, V4.0, 30.1.2004

<span id="page-8-12"></span>[10] Wind River (Diab Data) for PowerPC Version 5.2.1

<span id="page-8-13"></span>[11] Wind River (Diab Data) for PowerPC Version 5.2.1

<span id="page-8-3"></span>[1] General Specification of Basic Software Modules

<span id="page-8-4"></span>[2] General Requirements on Basic Software Modules

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-3"></span>**4.3 Applicability to safety related environments**

The AUTOSAR [boolean](#page-20-0) type may be used if the correct usage (see [\[SWS\\_Platform\\_00027\]](#page-18-2)) is proven by a formal code review or a static analysis by a

The optimized AUTOSAR integer data types (\*\_least) may be used if the correct usage (see chapter [7.4\)](#page-18-0) is proven by a formal code review or a static analysis by a

10 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

validated static analysis tool.

validated static analysis tool.

<span id="page-10-0"></span>**5 Dependencies to other modules**

Two header file structures are applicable. One is depending on communication related basic software modules and the second is depending on non-communication related

11 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

None.

None

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

<span id="page-10-3"></span>**5.1.2 Header file structure**

basic software modules.

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00013\]](#page-20-6) [\[SWS\\_Platform\\_00014\]](#page-21-4) [\[SWS\\_Platform\\_00015\]](#page-21-5) [\[SWS\\_Platform\\_00016\]](#page-22-3) [\[SWS\\_Platform\\_00017\]](#page-22-4) [\[SWS\\_Platform\\_00018\]](#page-22-5) [\[SWS\\_Platform\\_00020\]](#page-23-4) [\[SWS\\_Platform\\_00021\]](#page-23-5) [\[SWS\\_Platform\\_00022\]](#page-24-3) [\[SWS\\_Platform\\_00023\]](#page-24-4) [\[SWS\\_Platform\\_00024\]](#page-24-5) [\[SWS\\_Platform\\_00025\]](#page-25-2)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00026\]](#page-20-7) [\[SWS\\_Platform\\_00027\]](#page-18-2) [\[SWS\\_Platform\\_00034\]](#page-18-3)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-3"></span>**[SRS\_BSW\_00003]** All software modules shall

<span id="page-11-4"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall

<span id="page-11-5"></span>**[SRS\_BSW\_00006]** The source code of software

information

include files

dependent.

<span id="page-11-2"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-11-6"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-11-7"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler

<span id="page-11-8"></span>**[SRS\_BSW\_00353]** All integer type definitions of

header

<span id="page-11-9"></span>**[SRS\_BSW\_00380]** Configuration parameters being

boolean type

<span id="page-11-1"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-11-10"></span>**[SRS\_BSW\_00402]** Each module shall provide

is not fulfilled by this document.

The following tables reference the requirements specified in General Requirements on Basic Software Modules [\[2\]](#page-8-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement

**Requirement Description Satisfied by**

modules above the µC

Modules shall use only

native C data types

provide version and identification

perform a pre-processor check of the versions of all imported

Abstraction Layer (MCAL) shall not be processor and compiler

AUTOSAR data types instead of

Module file shall provide version numbers in the header file

specific methods to map objects

target and compiler specific scope shall be placed and organized in a single type

stored in memory shall be placed into separate c-files

12 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

version information

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

**Requirement Description Satisfied by**

configuration sets

enter a wait state

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

only allowed to be called from task bodies provided by the

the possibility to define RAM segments which are not to be initialized during startup

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

defined in a structure

macro and function

structure of BSW Modules Implementing Autosar Service

requirements from Other

Autosar Application Software shall return a Std\_ReturnType

un-initialized module shall return

13 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-12-0"></span>**[SRS\_BSW\_00403]** The Basic Software Module

<span id="page-12-1"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-12-2"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-12-4"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined

<span id="page-12-5"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its

<span id="page-12-6"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-12-7"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide

<span id="page-12-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be

<span id="page-12-9"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-12-10"></span>**[SRS\_BSW\_00440]** The callback function invocation

<span id="page-12-11"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-12-13"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

Modules

immediately

<span id="page-12-14"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by

<span id="page-12-15"></span>**[SRS\_BSW\_00450]** A Main function of a

<span id="page-12-12"></span>**[SRS\_BSW\_00447]** Standardizing Include file

order or sequence

BSW Scheduler

<span id="page-12-3"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

**Requirement Description Satisfied by**

these registers occur

harmonized

<span id="page-13-3"></span>**[SRS\_BSW\_00454]** An alternative interface without a

<span id="page-13-4"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in

Modules

<span id="page-13-5"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-13-6"></span>**[SRS\_BSW\_00458]** Classification of production errors

<span id="page-13-9"></span>**[SRS\_BSW\_00461]** Modules called by generic

<span id="page-13-10"></span>**[SRS\_BSW\_00462]** All Standardized Autosar

<span id="page-13-11"></span>**[SRS\_BSW\_00463]** Naming convention of callout prototypes

used

<span id="page-13-14"></span>**[SRS\_BSW\_00466]** Classification of extended

<span id="page-13-15"></span>**[SRS\_BSW\_00467]** The init / deinit services shall

<span id="page-13-16"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-13-18"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on

root cause.

<span id="page-13-17"></span>**[SRS\_BSW\_00470]** Execution frequency of

<span id="page-13-19"></span>**[SRS\_BSW\_00472]** Avoid detection of two

<span id="page-13-13"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name

production errors

production errors

<span id="page-13-12"></span>**[SRS\_BSW\_00464]** File names shall be considered

<span id="page-13-7"></span>**[SRS\_BSW\_00459]** It shall be possible to

protected if concurrent access to

parameter of category DATA\_ REFERENCE shall be available.

software components shall be invoked by the Basis SW

concurrently execute a service offered by a BSW module in

<span id="page-13-8"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_Platform\\_00063\]](#page-39-1)

different partitions

generic module

modules shall satisfy all interfaces requested by the

Interfaces shall have unique requirement Id / number

case sensitive regardless of the filesystem in which they are

any two files so that they only differ by the cases of their letters

only be called by BswM or EcuM

production errors and extended

detection of production errors the ability to heal from previously detected production errors

production errors with the same

14 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

production error detection

order to harmonize BSW

<span id="page-13-1"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Platform\\_00063\]](#page-39-1)

<span id="page-13-0"></span>**[SRS\_BSW\_00451]** Hardware registers shall be

<span id="page-13-2"></span>**[SRS\_BSW\_00453]** BSW Modules shall be

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

[\[SWS\\_Platform\\_00063\]](#page-39-1)

**Requirement Description Satisfied by**

be specified in C99

from external devices

<span id="page-14-1"></span>**[SRS\_BSW\_00477]** The functional interfaces of

<span id="page-14-3"></span>**[SRS\_BSW\_00479]** Interfaces for handling request

<span id="page-14-4"></span>**[SRS\_BSW\_00480]** NullPointer Errors shall follow a naming rule

naming rule

<span id="page-14-6"></span>**[SRS\_BSW\_00482]** Get Version Informationfunction

<span id="page-14-8"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and

value.

<span id="page-14-9"></span>**[SRS\_BSW\_00485]** Input parameters of structure

<span id="page-14-10"></span>**[SRS\_BSW\_00486]** Input parameters of array type

<span id="page-14-11"></span>**[SRS\_BSW\_00487]** Errors for module initialization

<span id="page-14-15"></span><span id="page-14-14"></span>**[SRS\_BSW\_00491]** Specification of trigger

<span id="page-14-16"></span>**[SRS\_BSW\_00492]** Reporting of security events

<span id="page-14-17"></span>**[SRS\_BSW\_00493]** Definition of security event ID symbols

<span id="page-14-18"></span>**[SRS\_BSW\_00494]** ServiceInterface argument with

during startup

a pointer datatype

<span id="page-14-7"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle

<span id="page-14-5"></span>**[SRS\_BSW\_00481]** Invalid configuration set

<span id="page-14-0"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_Platform\\_00063\]](#page-39-1)

<span id="page-14-2"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_Platform\\_00063\]](#page-39-1)

AUTOSAR BSW modules shall

selection errors shall follow a

shall follow a naming rule

buffer alignments internally

type shall be passed as a reference to a constant structure

shall follow a naming rule

conditions and context data

shall be passed as a reference to the constant array base type

<span id="page-14-13"></span><span id="page-14-12"></span>**[SRS\_BSW\_00488]** Classification of security events [\[SWS\\_Platform\\_00063\]](#page-39-1) **[SRS\_BSW\_00489]** Reporting of security events [\[SWS\\_Platform\\_00063\]](#page-39-1) **[SRS\_BSW\_00490]** List possible security events [\[SWS\\_Platform\\_00063\]](#page-39-1)

15 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

enum types shall be passed as a

<span id="page-15-0"></span>**7 Functional specification**

be indicated by defining [CPU\\_TYPE](#page-27-4).c*()*

**[SWS\_Platform\_00002]** dAll platform specific abstracted AUTOSAR data types and symbols shall be defined in the Platform\_Types.h header file. It is not allowed to add any extension to this file. Any extension invalidates the AUTOSAR conformity.c*()*

**[SWS\_Platform\_00044]** dFor each platform the register width of the CPU used shall

**[SWS\_Platform\_00045]** dAccording to the register width of the CPU used, [CPU\\_TYPE](#page-27-4) shall be assigned to one of the symbols [CPU\\_TYPE\\_8](#page-27-5), [CPU\\_TYPE\\_16](#page-27-6), [CPU\\_TYPE\\_32](#page-27-7)

The pattern for bit, byte and word ordering in native types, such as integers, is called

**[SWS\_Platform\_00043]** dFor each platform the appropriate bit order on register level shall be indicated in the platform types header file using the symbol [CPU\\_BIT\\_ORDER](#page-27-9).c

**[SWS\_Platform\_00046]** dFor each platform the appropriate byte order on memory level shall be indicated in the platform types header file using the symbol [CPU\\_BYTE\\_-](#page-27-10)

**[SWS\_Platform\_00048]** dIn case of Big Endian bit ordering [CPU\\_BIT\\_ORDER](#page-27-9) shall be

**[SWS\_Platform\_00049]** dIn case of Little Endian bit ordering [CPU\\_BIT\\_ORDER](#page-27-9) shall

16 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

assigned to [MSB\\_FIRST](#page-27-11) in the platform types header file.c*()*

be assigned to [LSB\\_FIRST](#page-27-12) in the platform types header file.c*()*

<span id="page-15-1"></span>**7.1 General issues**

<span id="page-15-2"></span>**7.2 CPU Type**

or [CPU\\_TYPE\\_64](#page-27-8).c*()*

<span id="page-15-3"></span>**7.3 Endianess**

*endianess*.

[ORDER](#page-27-10).c*()*

<span id="page-15-4"></span>**7.3.1 Bit Ordering (Register)**

*()*

**Figure 7.1: Big Endian bit ordering versus Little Endian bit ordering**

The *naming* convention Bit0, Bit1, etc. and the bit's *significance* within a byte, word, etc. are different topics and shall not be mixed. The counting scheme of bits in Motorola[\[3\]](#page-8-5) µC-architecture's (Big Endian Bit Order) starts with Bit0 indicating the Most Significant Bit, whereas all other µC using Little Endian Bit Order assign Bit0 to be the Least

The MSB in an accumulator is always stored as the left-most bit regardless of the CPU type. Hence, Big and Little Endianess bit orders imply different bit-naming conventions.

**[SWS\_Platform\_00050]** dIn case of Big Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-27-10) shall

17 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

be assigned to [HIGH\\_BYTE\\_FIRST](#page-27-13) in the platform types header file.c*()*

**Important Note:**

Significant Bit!

<span id="page-16-0"></span>**7.3.2 Byte Ordering (Memory)**

[HIGH\\_BYTE\\_FIRST](#page-27-13))

**Figure 7.2: Big Endian ([HIGH\\_BYTE\\_FIRST](#page-27-13)) byte ordering**

n Byte1 Most Significant Byte [\(](#page-27-13)

n+1 Byte0 Least Significant Byte

shall be assigned to [LOW\\_BYTE\\_FIRST](#page-27-14) in the platform types header file.c*()*

**[SWS\_Platform\_00051]** dIn case of Little Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-27-10)

**Figure 7.3: Little Endian ([LOW\\_BYTE\\_FIRST](#page-27-14)) byte ordering**

18 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Address Data Order*

[LOW\\_BYTE\\_FIRST](#page-27-14))

*Address Data Order*

*Byte0*.

Examples of usage:

[least](#page-23-6)

<span id="page-18-1"></span>**7.5 Boolean data type**

<sup>1</sup> boolean var = TRUE;

<sup>1</sup> boolean var = FALSE;

<sup>2</sup> ...

<sup>2</sup> ...

<sup>3</sup> var = TRUE; <sup>4</sup> var = FALSE;

n Byte0 Least Significant Byte [\(](#page-27-14)

n+1 Byte1 Most Significant Byte

**Naming convention for illustration:** The Most Significant Byte within a 16 bit wide data is named *Byte1*. The Least Significant Byte within a 16 bit wide data is named

**Important Note:** The naming convention *Byte0* and *Byte1* is not unique and may be

For details refer to the chapter "AUTOSAR Integer Data Types" of the document "Gen-

• Switch case arguments (e.g. maximum number of states = 17 ⇒ use [uint8\\_-](#page-23-6)

<span id="page-18-2"></span>**[SWS\_Platform\_00027]** dThe standard AUTOSAR type [boolean](#page-20-0) shall be implemented as an unsigned integer with a bit length that is the shortest one natively

<span id="page-18-3"></span>**[SWS\_Platform\_00034]** dThe standard AUTOSAR type [boolean](#page-20-0) shall only be used in conjunction with the standard symbols [TRUE](#page-28-4) and [FALSE](#page-28-5). For value assignments of variables of type [boolean](#page-20-0) no arithmetic or logical operators (+, ++, -, --, \*, /, %, <<,

19 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

supported by the platform (in general 8 bits).c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

>>, ~, &) must be used. The only allowed forms of assignment are:

<sup>5</sup> var = (a < b) /\* same for ">", "<=", ">=" \*/

<sup>6</sup> var = (c && d) /\* same for "!", "||" \*/ <sup>7</sup> var = (e != f) /\* same for "==" \*/

The only allowed forms of comparison are:

• Loop counters (e.g. maximum loop count = 124 ⇒ use [uint8\\_least](#page-23-6)

different in the manufacturer's reference documentation for a particular µC.

<span id="page-18-0"></span>**7.4 Optimized integer data types**

eral Requirements on Basic Software Modules" [\[1\]](#page-8-3).

 if (var == TRUE) ... if (var == FALSE) ... if (var != TRUE) ... if (var != FALSE) ...

<span id="page-19-0"></span>**7.6 Error classification**

the respective subsections below.

There are no development errors.

<span id="page-19-1"></span>**7.6.1 Development Errors**

<span id="page-19-2"></span>**7.6.2 Runtime Errors**

<span id="page-19-3"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-19-4"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-19-5"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[1\]](#page-8-3) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

20 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<sup>7</sup> if (var) ... <sup>8</sup> if (!var) ...

c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

BSW modules.

<span id="page-20-1"></span>**8 API specification**

<span id="page-20-2"></span>**8.1 Imported types**

<span id="page-20-3"></span>**8.2 Type definitions**

<span id="page-20-7"></span>**[SWS\_Platform\_00026]** d

<span id="page-20-0"></span>*Name* boolean *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

<span id="page-20-5"></span>**8.2.2 uint8**

<span id="page-20-6"></span>**[SWS\_Platform\_00013]** d

*Name* uint8 *Kind* Type

*Available via* Platform\_Types.h

but where no pointers can point to.c*()*

impacts the chosen ranges for these types.c*()*

*Range* FALSE 0 –

See [\[SWS\\_Platform\\_00027\]](#page-18-2) for implementation and usage.

*Range* 0..255 – 0x00..0xFF

*Description* This standard AUTOSAR type shall be of 8 bit unsigned.

**[SWS\_Platform\_00061]** dConcerning the signed integer types, AUTOSAR supports for compiler and target implementation only 2 complement arithmetic. This directly

TRUE 1 – *Description* This standard AUTOSAR type shall only be used together with the definitions TRUE and FALSE.

**[SWS\_Platform\_00060]** dThe [boolean](#page-20-0) type shall always be mapped to a platform specific type where pointers can be applied to in order to enable a passing of parameters via API.There are specific BIT types of some HW platforms which are very efficient

5

21 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Not applicable.

<span id="page-20-4"></span>**8.2.1 boolean**

FFFFFFFFFFFFFFFF

4

*Range* 0..65535 – 0x0000..0xFFFF

*Range* 0..4294967295 – 0x00000000..0xFFFFFFFF

*Range* 0..18446744073709551615 – 0x0000000000000000..0x

5

22 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall be of 16 bit unsigned.

*Description* This standard AUTOSAR type shall be 32 bit unsigned.

*Description* This standard AUTOSAR type shall be 64 bit unsigned.

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-21-4"></span>**[SWS\_Platform\_00014]** d

*Name* uint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-21-5"></span>**[SWS\_Platform\_00015]** d

*Name* uint32 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

**[SWS\_Platform\_00066]** d

<span id="page-21-0"></span>*Name* uint64 *Kind* Type

<span id="page-21-3"></span>**8.2.5 uint64**

*Available via* Platform\_Types.h

<span id="page-21-2"></span>**8.2.4 uint32**

*Available via* Platform\_Types.h

<span id="page-21-1"></span>**8.2.3 uint16**

*Available via* Platform\_Types.h

4

*Range* -128..+127 – 0x80..0x7F

*Range* -32768..+32767 – 0x8000..0x7FFF

*Range* -2147483648..+2147483647 – 0x80000000..0x7FFFFFFF

5

23 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall be of 8 bit signed.

*Description* This standard AUTOSAR type shall be of 16 bit signed.

*Description* This standard AUTOSAR type shall be 32 bit signed.

*Variation* –

c*()*

<span id="page-22-0"></span>**8.2.6 sint8**

*Available via* Platform\_Types.h

<span id="page-22-3"></span>**[SWS\_Platform\_00016]** d

*Name* sint8 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-22-4"></span>**[SWS\_Platform\_00017]** d

*Name* sint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-22-5"></span>**[SWS\_Platform\_00018]** d

*Name* sint32 *Kind* Type

<span id="page-22-2"></span>**8.2.8 sint32**

*Available via* Platform\_Types.h

<span id="page-22-1"></span>**8.2.7 sint16**

*Available via* Platform\_Types.h

– 0x8000000000000000 ..

0x7FFFFFFFFFFFFFFF

4

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

**[SWS\_Platform\_00067]** d

*Range* -9223372036854775808 ..

*Available via* Platform\_Types.h

<span id="page-23-0"></span>9223372036854775807

*Description* This standard AUTOSAR type shall be 64 bit signed.

*Range* At least 0..255 – 0x00..0xFF

5

24 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This optimized AUTOSAR type shall be at least 8 bit unsigned.

*Name* sint64 *Kind* Type

*Variation* –

<span id="page-23-2"></span>**8.2.10 uint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-23-3"></span>**8.2.11 uint16\_least**

<span id="page-23-5"></span>**[SWS\_Platform\_00021]** d

*Name* uint16\_least *Kind* Type

<span id="page-23-4"></span>**[SWS\_Platform\_00020]** d

<span id="page-23-6"></span>*Name* uint8\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

See chapter [7.4](#page-18-0) for implementation and usage.

c*()*

<span id="page-23-1"></span>**8.2.9 sint64**

*Available via* Platform\_Types.h

4

*Range* At least 0..4294967295 – 0x00000000..0xFFFFFFFF

*Range* At least 0..65535 – 0x0000..0xFFFF

*Description* This optimized AUTOSAR type shall be at least 16 bit unsigned.

*Description* This optimized AUTOSAR type shall be at least 32 bit unsigned.

*Range* At least -128..+127 – 0x80..0x7F

25 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This optimized AUTOSAR type shall be at least 8 bit signed.

*Derived from* uint

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-24-0"></span>**8.2.12 uint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-24-1"></span>**8.2.13 sint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-24-2"></span>**8.2.14 sint16\_least**

<span id="page-24-5"></span>**[SWS\_Platform\_00024]** d

<span id="page-24-4"></span>**[SWS\_Platform\_00023]** d

*Name* sint8\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

<span id="page-24-3"></span>**[SWS\_Platform\_00022]** d

*Name* uint32\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

*Available via* Platform\_Types.h

See chapter [7.4](#page-18-0) for implementation and usage.

See chapter [7.4](#page-18-0) for implementation and usage.

See chapter [7.4](#page-18-0) for implementation and usage.

– 0x80000000..0x7FFFFFFF

– –

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary32".

*Description* This standard AUTOSAR type shall follow the 32-bit binary interchange format according to IEEE

26 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Name* sint16\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-25-0"></span>**8.2.15 sint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

**[SWS\_Platform\_00041]** d

*Name* float32 *Kind* Type

*Variation* –

c*()*

*Range* -3.4028235e+38 ..

*Available via* Platform\_Types.h

<span id="page-25-1"></span>**8.2.16 float32**

<span id="page-25-2"></span>**[SWS\_Platform\_00025]** d

*Name* sint32\_least *Kind* Type *Derived from* sint *Range* At least

*Available via* Platform\_Types.h

*Range* At least -32768..+32767 – 0x8000..0x7FFF

*Description* This optimized AUTOSAR type shall be at least 16 bit signed.

See chapter [7.4](#page-18-0) for implementation and usage.

-2147483648..+2147483647

See chapter [7.4](#page-18-0) for implementation and usage.

+3.4028235e+38

*Description* This optimized AUTOSAR type shall be at least 32 bit signed.

– –

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary64".

Note: This type shall be used for buffers that contain data returned to the caller.

Note: This type shall be used for buffers that are passed to the callee.

27 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall follow the 64-bit binary interchange format according to IEEE

<span id="page-26-0"></span>**8.2.17 float64**

<span id="page-26-1"></span>**8.2.18 VoidPtr**

**[SWS\_Platform\_91001]** d

*Name* VoidPtr *Kind* Pointer *Type* void\*

*Variation* –

<span id="page-26-2"></span>**8.2.19 ConstVoidPtr**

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

<span id="page-27-6"></span><span id="page-27-5"></span><span id="page-27-4"></span>CPU\_TYPE\_8 – Indicating a 8 bit processor CPU\_TYPE\_16 – Indicating a 16 bit processor CPU\_TYPE\_32 – Indicating a 32 bit processor

<span id="page-27-8"></span><span id="page-27-7"></span>CPU\_TYPE\_64 – Indicating a 64 bit processor

<span id="page-27-11"></span><span id="page-27-9"></span>MSB\_FIRST – The most significant bit is the first bit of the bit

<span id="page-27-12"></span>LSB\_FIRST – The least significant bit is the first bit of the bit

<span id="page-27-10"></span>HIGH\_BYTE\_FIRST – Within uint16, the high byte is located before

LOW\_BYTE\_FIRST – Within uint16, the low byte is located before

<span id="page-27-14"></span><span id="page-27-13"></span>5

28 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

the low byte.

the high byte.

sequence.

sequence.

*Description* This symbol shall be defined as #define having one of the values CPU\_TYPE\_8, CPU\_TYPE\_16,

*Description* This symbol shall be defined as #define having one of the values MSB\_FIRST or LSB\_FIRST

CPU\_TYPE\_32 or CPU\_TYPE\_64 according to the platform.

<span id="page-27-0"></span>**8.3 Symbol definitions**

**[SWS\_Platform\_00064]** d

*Name* CPU\_TYPE *Kind* Enumeration

*Available via* Platform\_Types.h

<span id="page-27-2"></span>**8.3.2 CPU\_BIT\_ORDER**

**[SWS\_Platform\_00038]** d

*Name* CPU\_BIT\_ORDER *Kind* Enumeration

*Available via* Platform\_Types.h

<span id="page-27-3"></span>**8.3.3 CPU\_BYTE\_ORDER**

*Name* CPU\_BYTE\_ORDER

**[SWS\_Platform\_00039]** d

*Kind* Enumeration

according to the platform.

<span id="page-27-1"></span>**8.3.1 CPU\_TYPE**

*Range*

c*()*

*Range*

c*()*

*Range*

4 *Description* This symbol shall be defined as #define having one of the values HIGH\_BYTE\_FIRST or LOW\_

BYTE\_FIRST according to the platform.

*Range* FALSE 0x00 –

#ifndef TRUE #define TRUE 1 #endif

#ifndef FALSE #define FALSE 0

tions shall be avoided using a conditional check.c*()*

[boolean](#page-20-0) type defined in Platform\_Types.h.c*()*

#endif

*Available via* Platform\_Types.h

<span id="page-28-1"></span>**8.4 Function definitions**

<span id="page-28-2"></span>**8.5 Call-back notifications**

<span id="page-28-3"></span>**8.6 Scheduled functions**

Not applicable.

Not applicable.

Not applicable.

*Description* The symbols TRUE and FALSE shall be defined as follows:

<span id="page-28-5"></span><span id="page-28-4"></span>TRUE 0x01 –

**[SWS\_Platform\_00054]** dIn case of in-built compiler support of the symbols, redefini-

**[SWS\_Platform\_00055]** dThese symbols shall only be used in conjunction with the

29 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Available via* Platform\_Types.h

<span id="page-28-0"></span>**8.3.4 TRUE, FALSE**

**[SWS\_Platform\_00056]** d

*Name* TRUE\_FALSE *Kind* Enumeration

c*()*

c*()*

<span id="page-29-0"></span>**8.7 Expected Interfaces**

30 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Not applicable.

<span id="page-30-0"></span>**9 Sequence diagrams**

31 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Not applicable.

<span id="page-31-0"></span>**10 Configuration specification**

For details refer to the chapter 10.3 "Published Information" in [\[1\]](#page-8-3).

32 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-31-1"></span>**10.1 Published parameters**

<span id="page-32-0"></span>**A Annex**

ANSI C types:

Symbols:

Types:

<span id="page-32-1"></span>**A.1 Type definitions - general**

 #define CPU\_TYPE\_8 8 #define CPU\_TYPE\_16 16 #define CPU\_TYPE\_32 32 #define CPU\_TYPE\_64 64 #define MSB\_FIRST 0 #define LSB\_FIRST 1 #define HIGH\_BYTE\_FIRST 0 #define LOW\_BYTE\_FIRST 1

<span id="page-32-2"></span>**A.2 Type definitions - S12X**

 #define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef signed char sint8\_least; typedef unsigned char uint8\_least; typedef signed short sint16\_least; typedef unsigned short uint16\_least; typedef signed long sint32\_least; typedef unsigned long uint32\_least; typedef float float32; typedef double float64;

<span id="page-32-3"></span>**A.3 Type definitions - ST10**

ping to the ANSI C types:

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

The platform type files for all platforms could contain the following symbols:

The platform types for Freescale S12X[\[4\]](#page-8-6)[\[5\]](#page-8-7)[\[6\]](#page-8-8) could have the following mapping to the

The platform types for ST Microelectronics ST10[\[7\]](#page-8-9)[\[8\]](#page-8-10) could have the following map-

33 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Symbols:

Types:

 #define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned short uint8\_least; typedef unsigned short uint16\_least; typedef unsigned long uint32\_least; typedef signed short sint8\_least; typedef signed short sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-33-0"></span>**A.4 Type definitions - ST30**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

the ANSI C types:

Symbols:

Types:

The platform types for STMicroelectronics ST30 could have the following mapping to

34 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

 typedef float float32; typedef double float64;

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-34-1"></span>**A.6 Type definitions - MPC5554**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER MSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16;

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

to the ANSI C types:

Symbols:

Types:

The platform types for NEC V850[\[9\]](#page-8-11) could have the following mapping to the ANSI C

The platform types for Freescale MPC5554[\[10\]](#page-8-12)[\[11\]](#page-8-13) could have the following mapping

35 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-34-0"></span>**A.5 Type definitions - V850**

types:

Types:

Symbols:

 typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-35-0"></span>**A.7 Type definitions - TC1796/TC1766**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-35-1"></span>**A.8 Type definitions - MB91F**

to the ANSI C types:

Symbols:

Types:

types:

Symbols:

The platform types for Infineon TC1796/TC1766[\[12\]](#page-8-14) could have the following mapping

The platform types for Fujitsu MB91F could have the following mapping to the ANSI C

36 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-36-0"></span>**A.9 Type definitions - M16C/M32C**

 #define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST #define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64; typedef unsigned short uint8\_least; typedef unsigned short uint16\_least; typedef unsigned long uint32\_least; typedef signed short sint8\_least; typedef signed short sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

the ANSI C types:

Symbols:

Types:

The platform types for Renesas M16C and M32C could have the following mapping to

37 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Types:

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

<span id="page-37-0"></span>**A.10 Type definitions - SHx**

 #define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

 typedef unsigned char boolean; typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed int sint32; typedef signed long long sint64; typedef unsigned int uint32; typedef unsigned long long uint64; typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least; typedef float float32; typedef double float64;

<span id="page-37-1"></span>**A.11 Type definitions - ARM Cortex A53**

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

The platform types for ARM Cortex A53[\[13\]](#page-8-15) in Little Endian could have the following

38 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

 typedef unsigned int uint16\_least; typedef unsigned int uint32\_least; typedef signed int sint8\_least; typedef signed int sint16\_least; typedef signed int sint32\_least; typedef float float32; typedef double float64;

39 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-39-0"></span>**B Not applicable requirements**

*[BSW\\_00492,](#page-14-16) [SRS\\_BSW\\_00493,](#page-14-17) [SRS\\_BSW\\_00494\)](#page-14-18)*

<span id="page-39-1"></span>**[SWS\_Platform\_00063]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00003,](#page-11-3) [SRS\\_BSW\\_00004,](#page-11-4) [SRS\\_BSW\\_00006,](#page-11-5) [SRS\\_BSW\\_00318,](#page-11-6) [SRS\\_BSW\\_00351,](#page-11-7) [SRS\\_BSW\\_00353,](#page-11-8) [SRS\\_BSW\\_00380,](#page-11-9) [SRS\\_BSW\\_00402,](#page-11-10) [SRS\\_-](#page-12-0) [BSW\\_00403,](#page-12-0) [SRS\\_BSW\\_00424,](#page-12-1) [SRS\\_BSW\\_00425,](#page-12-2) [SRS\\_BSW\\_00426,](#page-12-3) [SRS\\_-](#page-12-4) [BSW\\_00427,](#page-12-4) [SRS\\_BSW\\_00428,](#page-12-5) [SRS\\_BSW\\_00433,](#page-12-6) [SRS\\_BSW\\_00437,](#page-12-7) [SRS\\_-](#page-12-8) [BSW\\_00438,](#page-12-8) [SRS\\_BSW\\_00439,](#page-12-9) [SRS\\_BSW\\_00440,](#page-12-10) [SRS\\_BSW\\_00441,](#page-12-11) [SRS\\_-](#page-12-12) [BSW\\_00447,](#page-12-12) [SRS\\_BSW\\_00448,](#page-12-13) [SRS\\_BSW\\_00449,](#page-12-14) [SRS\\_BSW\\_00450,](#page-12-15) [SRS\\_-](#page-13-0) [BSW\\_00451,](#page-13-0) [SRS\\_BSW\\_00452,](#page-13-1) [SRS\\_BSW\\_00453,](#page-13-2) [SRS\\_BSW\\_00454,](#page-13-3) [SRS\\_-](#page-13-4) [BSW\\_00456,](#page-13-4) [SRS\\_BSW\\_00457,](#page-13-5) [SRS\\_BSW\\_00458,](#page-13-6) [SRS\\_BSW\\_00459,](#page-13-7) [SRS\\_-](#page-13-8) [BSW\\_00460,](#page-13-8) [SRS\\_BSW\\_00461,](#page-13-9) [SRS\\_BSW\\_00462,](#page-13-10) [SRS\\_BSW\\_00463,](#page-13-11) [SRS\\_-](#page-13-12) [BSW\\_00464,](#page-13-12) [SRS\\_BSW\\_00465,](#page-13-13) [SRS\\_BSW\\_00466,](#page-13-14) [SRS\\_BSW\\_00467,](#page-13-15) [SRS\\_-](#page-13-16) [BSW\\_00469,](#page-13-16) [SRS\\_BSW\\_00470,](#page-13-17) [SRS\\_BSW\\_00471,](#page-13-18) [SRS\\_BSW\\_00472,](#page-13-19) [SRS\\_-](#page-14-0) [BSW\\_00473,](#page-14-0) [SRS\\_BSW\\_00477,](#page-14-1) [SRS\\_BSW\\_00478,](#page-14-2) [SRS\\_BSW\\_00479,](#page-14-3) [SRS\\_-](#page-14-4) [BSW\\_00480,](#page-14-4) [SRS\\_BSW\\_00481,](#page-14-5) [SRS\\_BSW\\_00482,](#page-14-6) [SRS\\_BSW\\_00483,](#page-14-7) [SRS\\_-](#page-14-8) [BSW\\_00484,](#page-14-8) [SRS\\_BSW\\_00485,](#page-14-9) [SRS\\_BSW\\_00486,](#page-14-10) [SRS\\_BSW\\_00487,](#page-14-11) [SRS\\_-](#page-14-12) [BSW\\_00488,](#page-14-12) [SRS\\_BSW\\_00489,](#page-14-13) [SRS\\_BSW\\_00490,](#page-14-14) [SRS\\_BSW\\_00491,](#page-14-15) [SRS\\_-](#page-14-16)*

40 of 40 Document ID 48: AUTOSAR\_SWS\_PlatformTypes