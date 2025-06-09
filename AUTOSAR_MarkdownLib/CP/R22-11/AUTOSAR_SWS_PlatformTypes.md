**Document Title** Specification of Platform Types

**Document Change History**

• The standard AUTOSAR type

and float types.

added"

LaTeX

fixed.

• Editorial changes.

Final to published.

• Editorial changes. • Clarifications.

• Editorial changes.

• Editorial changes.

boolean shall now be implemented using the C99 build-in type \_Bool. • Introduced limit macros for integer

• Editorial changes and clarifications. • Requirements tracing improved.

• "VoidPtr" and "ConstVoidPtr" added • Document converted from Word to

• Wrong "Available via" references

• Changed Document Status from

• Support for 64 bit MCU's added.

• Chapter 7.6 "Error classification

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

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

**Document Identification No** 48

• Float types shall follow the

files is already specified in

SWS\_BSWGeneral.

• Editorial changes.

• Editorial changes.

documentation.

Administration • Editorial changes.

• Editorial changes.

appropriate binary interchange format of IEEE 754-2008.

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

2 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• Detailed published parameter names (module names) in chapter 10. The previous definition was ambigous

• Clarified support for variable register

[boolean](#page-20-0) variables.

mechanism.

2015-07-31 4.2.2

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

3 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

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

4 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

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

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-20-1) 21

5 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

[8.1 Imported types](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 boolean](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 uint8](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.3 uint16](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.4 uint32](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.5 uint64](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.6 sint8](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.7 sint16](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 General issues](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 CPU Type](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 Endianess](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.1 Bit Ordering \(Register\)](#page-15-4) . . . . . . . . . . . . . . . . . . . . . 16 [7.3.2 Byte Ordering \(Memory\)](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [7.4 Optimized integer data types](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 Boolean data type](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6 Error classification](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.1 Development Errors](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.2 Runtime Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.3 Transient Faults](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.4 Production Errors](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.5 Extended Production Errors](#page-19-5) . . . . . . . . . . . . . . . . . . . 20

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header file structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Applicability to safety related environments](#page-9-3) . . . . . . . . . . . . . . . . 10

**Contents**

[8.2.8 sint32](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.9 sint64](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.10 uint8\\_least](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.11 uint16\\_least](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.12 uint32\\_least](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.13 sint8\\_least](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.14 sint16\\_least](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.15 sint32\\_least](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.16 float32](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.17 float64](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.18 VoidPtr](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.19 ConstVoidPtr](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3 Symbol definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1 CPU\\_TYPE](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.2 CPU\\_BIT\\_ORDER](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.3 CPU\\_BYTE\\_ORDER](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.4 TRUE, FALSE](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4 Function definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.5 Call-back notifications](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6 Scheduled functions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.7 Expected Interfaces](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[9 Sequence diagrams](#page-29-0) 30

[10 Configuration specification](#page-30-0) 31

[A Not applicable requirements](#page-31-0) 32

6 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

[10.1 Published parameters](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

<span id="page-6-0"></span>**1 Introduction and functional overview**

come platform and compiler independent.

software module from platform A to B.

This document specifies the AUTOSAR platform types header file. It contains all platform dependent types and symbols. Those types must be abstracted in order to be-

It is required that all platform types files are unique within the AUTOSAR community to guarantee unique types per platform and to avoid type changes when moving a

7 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

glossary. These must appear in a local glossary.

SDU Service Data Unit (payload)

*Acronym Description*

*Abbreviation Description*

int Integer

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

• It is incremented by 1.

8 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

• An unsigned char has the value of 255.

Rollover mechanism The following example sequence is called 'rollover':

• The result is 0.

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

[4] ISO/IEC 9899:1999 <http://www.iso.org>

cation for Platform Types.

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-6"></span><span id="page-8-5"></span>[3] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12, V4.5

AUTOSAR provides a General Specification on Basic Software modules (see [\[1\]](#page-8-3)), which is also valid for Platform Types. Thus, the specification "General Specification on Basic Software modules" [\[1\]](#page-8-3) shall be considered as additional and required specifi-

9 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-8-3"></span>[1] General Specification of Basic Software Modules

<span id="page-8-4"></span>[2] General Requirements on Basic Software Modules

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-3"></span>**4.3 Applicability to safety related environments**

The AUTOSAR [boolean](#page-20-0) type may be used if the correct usage (see [\[SWS\\_Platform\\_00027\]](#page-18-2)) is proven by a formal code review or a static analysis by a

The optimized AUTOSAR integer data types (\*\_least) may be used if the correct usage (see chapter [7.4\)](#page-18-0) is proven by a formal code review or a static analysis by a

10 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

validated static analysis tool.

validated static analysis tool.

<span id="page-10-0"></span>**5 Dependencies to other modules**

Two header file structures are applicable. One is depending on communication related basic software modules and the second is depending on non-communication related

11 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

None.

None

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

<span id="page-10-3"></span>**5.1.2 Header file structure**

basic software modules.

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_00013\]](#page-20-6) [\[SWS\\_Platform\\_00014\]](#page-21-4) [\[SWS\\_Platform\\_00015\]](#page-21-5) [\[SWS\\_Platform\\_00016\]](#page-22-3) [\[SWS\\_Platform\\_00017\]](#page-22-4) [\[SWS\\_Platform\\_00018\]](#page-22-5) [\[SWS\\_Platform\\_00020\]](#page-23-4) [\[SWS\\_Platform\\_00021\]](#page-23-5) [\[SWS\\_Platform\\_00022\]](#page-24-3) [\[SWS\\_Platform\\_00023\]](#page-24-4) [\[SWS\\_Platform\\_00024\]](#page-24-5) [\[SWS\\_Platform\\_00025\]](#page-25-3)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_00026\]](#page-20-7) [\[SWS\\_Platform\\_00027\]](#page-18-2) [\[SWS\\_Platform\\_00034\]](#page-18-3)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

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

12 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

version information

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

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

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

defined in a structure

macro and function

structure of BSW Modules Implementing Autosar Service

requirements from other

Autosar Application Software shall return a Std\_ReturnType

13 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-12-0"></span>**[SRS\_BSW\_00403]** The Basic Software Module

<span id="page-12-1"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-12-2"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-12-4"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined

<span id="page-12-5"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its

<span id="page-12-6"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-12-7"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide

<span id="page-12-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be

API

<span id="page-12-11"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-12-13"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

modules

<span id="page-12-14"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by

<span id="page-12-12"></span>**[SRS\_BSW\_00447]** Standardizing Include file

<span id="page-12-9"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-12-10"></span>**[SRS\_BSW\_00440]** The callback function invocation

order or sequence

BSW Scheduler

<span id="page-12-3"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

**Requirement Description Satisfied by**

these registers occur

immediately

harmonized

<span id="page-13-4"></span>**[SRS\_BSW\_00454]** An alternative interface without a

<span id="page-13-5"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in

Modules

<span id="page-13-6"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-13-7"></span>**[SRS\_BSW\_00458]** Classification of production errors

<span id="page-13-10"></span>**[SRS\_BSW\_00461]** Modules called by generic

<span id="page-13-11"></span>**[SRS\_BSW\_00462]** All Standardized Autosar

<span id="page-13-12"></span>**[SRS\_BSW\_00463]** Naming convention of callout prototypes

used

<span id="page-13-15"></span>**[SRS\_BSW\_00466]** Classification of extended

<span id="page-13-16"></span>**[SRS\_BSW\_00467]** The init / deinit services shall

<span id="page-13-17"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-13-19"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on

<span id="page-13-18"></span>**[SRS\_BSW\_00470]** Execution frequency of

<span id="page-13-14"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name

production errors

production errors

<span id="page-13-13"></span>**[SRS\_BSW\_00464]** File names shall be considered

<span id="page-13-8"></span>**[SRS\_BSW\_00459]** It shall be possible to

<span id="page-13-1"></span>**[SRS\_BSW\_00451]** Hardware registers shall be

<span id="page-13-3"></span>**[SRS\_BSW\_00453]** BSW Modules shall be

un-initialized module shall return

protected if concurrent access to

parameter of category DATA\_ REFERENCE shall be available.

software components shall be invoked by the Basis SW

concurrently execute a service offered by a BSW module in

<span id="page-13-9"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

different partitions

generic module

modules shall satisfy all interfaces requested by the

Interfaces shall have unique requirement Id / number

case sensitive regardless of the filesystem in which they are

any two files so that they only differ by the cases of their letters

only be called by BswM or EcuM

production errors and extended

detection of production errors the ability to heal from previously detected production errors

14 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

production error detection

order to harmonize BSW

<span id="page-13-2"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

<span id="page-13-0"></span>**[SRS\_BSW\_00450]** A Main function of a

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

[\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

**Requirement Description Satisfied by**

production errors with the same

AUTOSAR BSW modules shall

selection errors shall follow a

shall follow a naming rule

buffer alignments internally

type shall be passed as a reference to a constant structure

shall follow a naming rule

conditions and context data

shall be passed as a reference to the constant array base type

<span id="page-14-14"></span><span id="page-14-13"></span>**[SRS\_BSW\_00488]** Classification of security events [\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1) **[SRS\_BSW\_00489]** Reporting of security events [\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1) **[SRS\_BSW\_00490]** List possible security events [\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

15 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

enum types shall be passed as a

<span id="page-14-1"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

<span id="page-14-3"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_Platform\\_NA\\_00063\]](#page-31-1)

<span id="page-14-0"></span>**[SRS\_BSW\_00472]** Avoid detection of two

<span id="page-14-2"></span>**[SRS\_BSW\_00477]** The functional interfaces of

<span id="page-14-4"></span>**[SRS\_BSW\_00479]** Interfaces for handling request

<span id="page-14-5"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

naming rule

<span id="page-14-7"></span>**[SRS\_BSW\_00482]** Get version information function

<span id="page-14-9"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and

value.

<span id="page-14-10"></span>**[SRS\_BSW\_00485]** Input parameters of structure

<span id="page-14-11"></span>**[SRS\_BSW\_00486]** Input parameters of array type

<span id="page-14-12"></span>**[SRS\_BSW\_00487]** Errors for module initialization

<span id="page-14-16"></span><span id="page-14-15"></span>**[SRS\_BSW\_00491]** Specification of trigger

<span id="page-14-17"></span>**[SRS\_BSW\_00492]** Reporting of security events

<span id="page-14-18"></span>**[SRS\_BSW\_00493]** Definition of security event ID symbols

<span id="page-14-19"></span>**[SRS\_BSW\_00494]** ServiceInterface argument with

during startup

a pointer datatype

<span id="page-14-8"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle

<span id="page-14-6"></span>**[SRS\_BSW\_00481]** Invalid configuration set

root cause.

be specified in C99

from external devices

<span id="page-15-0"></span>**7 Functional specification**

be indicated by defining [CPU\\_TYPE](#page-26-4).c*()*

**[SWS\_Platform\_00002]** dAll platform specific abstracted AUTOSAR data types and symbols shall be defined in the Platform\_Types.h header file. It is not allowed to add any extension to this file. Any extension invalidates the AUTOSAR conformity.c*()*

**[SWS\_Platform\_00044]** dFor each platform the register width of the CPU used shall

**[SWS\_Platform\_00045]** dAccording to the register width of the CPU used, [CPU\\_TYPE](#page-26-4) shall be assigned to one of the symbols [CPU\\_TYPE\\_8](#page-26-5), [CPU\\_TYPE\\_16](#page-26-6), [CPU\\_TYPE\\_32](#page-26-7)

The pattern for bit, byte and word ordering in native types, such as integers, is called

**[SWS\_Platform\_00043]** dFor each platform the appropriate bit order on register level shall be indicated in the platform types header file using the symbol [CPU\\_BIT\\_ORDER](#page-27-3).c

**[SWS\_Platform\_00046]** dFor each platform the appropriate byte order on memory level shall be indicated in the platform types header file using the symbol [CPU\\_BYTE\\_-](#page-27-4)

**[SWS\_Platform\_00048]** dIn case of Big Endian bit ordering [CPU\\_BIT\\_ORDER](#page-27-3) shall be

**[SWS\_Platform\_00049]** dIn case of Little Endian bit ordering [CPU\\_BIT\\_ORDER](#page-27-3) shall

16 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

assigned to [MSB\\_FIRST](#page-27-5) in the platform types header file.c*()*

be assigned to [LSB\\_FIRST](#page-27-6) in the platform types header file.c*()*

<span id="page-15-1"></span>**7.1 General issues**

<span id="page-15-2"></span>**7.2 CPU Type**

or [CPU\\_TYPE\\_64](#page-26-8).c*()*

<span id="page-15-3"></span>**7.3 Endianess**

*endianess*.

[ORDER](#page-27-4).c*()*

<span id="page-15-4"></span>**7.3.1 Bit Ordering (Register)**

*()*

**Figure 7.1: Big Endian bit ordering versus Little Endian bit ordering**

The *naming* convention Bit0, Bit1, etc. and the bit's *significance* within a byte, word, etc. are different topics and shall not be mixed. The counting scheme of bits in Motorola[\[3\]](#page-8-5) µC-architecture's (Big Endian Bit Order) starts with Bit0 indicating the Most Significant Bit, whereas all other µC using Little Endian Bit Order assign Bit0 to be the Least

The MSB in an accumulator is always stored as the left-most bit regardless of the CPU type. Hence, Big and Little Endianess bit orders imply different bit-naming conventions.

**[SWS\_Platform\_00050]** dIn case of Big Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-27-4) shall

17 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

be assigned to [HIGH\\_BYTE\\_FIRST](#page-27-7) in the platform types header file.c*()*

**Important Note:**

Significant Bit!

<span id="page-16-0"></span>**7.3.2 Byte Ordering (Memory)**

[HIGH\\_BYTE\\_FIRST](#page-27-7))

**Figure 7.2: Big Endian ([HIGH\\_BYTE\\_FIRST](#page-27-7)) byte ordering**

n Byte1 Most Significant Byte [\(](#page-27-7)

n+1 Byte0 Least Significant Byte

shall be assigned to [LOW\\_BYTE\\_FIRST](#page-27-8) in the platform types header file.c*()*

**[SWS\_Platform\_00051]** dIn case of Little Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-27-4)

**Figure 7.3: Little Endian ([LOW\\_BYTE\\_FIRST](#page-27-8)) byte ordering**

18 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Address Data Order*

[LOW\\_BYTE\\_FIRST](#page-27-8))

*Address Data Order*

*Byte0*.

Examples of usage:

[least](#page-23-6)

<span id="page-18-1"></span>**7.5 Boolean data type**

<sup>1</sup> boolean var = TRUE;

<sup>2</sup> ...

<sup>3</sup> var = TRUE; <sup>4</sup> var = FALSE;

n Byte0 Least Significant Byte [\(](#page-27-8)

n+1 Byte1 Most Significant Byte

**Naming convention for illustration:** The Most Significant Byte within a 16 bit wide data is named *Byte1*. The Least Significant Byte within a 16 bit wide data is named

**Important Note:** The naming convention *Byte0* and *Byte1* is not unique and may be

For details refer to the chapter "AUTOSAR Integer Data Types" of the document "Gen-

• Switch case arguments (e.g. maximum number of states = 17 ⇒ use [uint8\\_-](#page-23-6)

<span id="page-18-2"></span>**[SWS\_Platform\_00027]** dThe standard AUTOSAR type [boolean](#page-20-0) shall be imple-

Note: According to [\[4\]](#page-8-6), chapter 6.2.5 (page 33), line 2, an object declared as type \_Bool is large enough to store the values 0 and 1. Thus, the exact size of an object of

<span id="page-18-3"></span>**[SWS\_Platform\_00034]** dThe standard AUTOSAR type [boolean](#page-20-0) shall only be used in conjunction with the standard symbols [TRUE](#page-27-9) and [FALSE](#page-27-10). For value assignments of variables of type [boolean](#page-20-0) no arithmetic or logical operators (+, ++, -, --, \*, /, %, <<,

19 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

mented using the C99 build-in type \_Bool.c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

>>, ~, &) must be used. The only allowed forms of assignment are:

<sup>5</sup> var = (a < b) /\* same for ">", "<=", ">=" \*/

<sup>6</sup> var = (c && d) /\* same for "!", "||" \*/ <sup>7</sup> var = (e != f) /\* same for "==" \*/

The only allowed forms of comparison are:

type [boolean](#page-20-0) is NOT defined by AUTOSAR anymore.

• Loop counters (e.g. maximum loop count = 124 ⇒ use [uint8\\_least](#page-23-6)

different in the manufacturer's reference documentation for a particular µC.

<span id="page-18-0"></span>**7.4 Optimized integer data types**

eral Requirements on Basic Software Modules" [\[1\]](#page-8-3).

<sup>1</sup> boolean var = FALSE;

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

20 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<sup>7</sup> if (var) ... <sup>8</sup> if (!var) ...

c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

BSW modules.

<sup>2</sup> ...

<span id="page-20-1"></span>**8 API specification**

<span id="page-20-2"></span>**8.1 Imported types**

<span id="page-20-3"></span>**8.2 Type definitions**

<span id="page-20-7"></span>**[SWS\_Platform\_00026]** d

<span id="page-20-0"></span>*Name* boolean *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

<span id="page-20-6"></span>**[SWS\_Platform\_00013]** d

*Name* uint8 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Available via* Platform\_Types.h

<span id="page-20-5"></span>**8.2.2 uint8**

*Available via* Platform\_Types.h

impacts the chosen ranges for these types.c*()*

*Range* FALSE false –

See [\[SWS\\_Platform\\_00027\]](#page-18-2) for implementation and usage.

*Description* This standard AUTOSAR type shall be of 8 bit unsigned.

**[SWS\_Platform\_00061]** dConcerning the signed integer types, AUTOSAR supports for compiler and target implementation only 2 complement arithmetic. This directly

TRUE true – *Description* This standard AUTOSAR type shall only be used together with the definitions TRUE and FALSE.

*Range* UINT8\_MIN 0 Minimum possible uint8 value

21 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

UINT8\_MAX 255 Maximum possible uint8 value

Not applicable.

<span id="page-20-4"></span>**8.2.1 boolean**

<span id="page-21-1"></span>**8.2.3 uint16**

<span id="page-21-4"></span>**[SWS\_Platform\_00014]** d

*Range* UINT16\_MIN 0 Minimum possible uint16 value

*Range* UINT32\_MIN 0 Minimum possible uint32 value

*Range* UINT64\_MIN 0 Minimum possible uint64 value

22 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall be of 16 bit unsigned.

*Description* This standard AUTOSAR type shall be 32 bit unsigned.

*Description* This standard AUTOSAR type shall be 64 bit unsigned.

UINT16\_MAX 65535 Maximum possible uint16 value

UINT32\_MAX 4294967295 Maximum possible uint32 value

<span id="page-21-0"></span>UINT64\_MAX 18446744073709551615 Maximum possible uint64 value

*Name* uint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-21-5"></span>**[SWS\_Platform\_00015]** d

*Name* uint32 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

**[SWS\_Platform\_00066]** d

*Name* uint64 *Kind* Type

*Variation* –

c*()*

*Available via* Platform\_Types.h

<span id="page-21-3"></span>**8.2.5 uint64**

*Available via* Platform\_Types.h

<span id="page-21-2"></span>**8.2.4 uint32**

*Available via* Platform\_Types.h

<span id="page-22-0"></span>**8.2.6 sint8**

<span id="page-22-3"></span>**[SWS\_Platform\_00016]** d

*Range* SINT8\_MIN -128 Minimum possible sint8 value

*Range* SINT16\_MIN -32768 Minimum possible sint16 value

*Range* SINT32\_MIN -2147483648 Minimum possible sint32 value

23 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This standard AUTOSAR type shall be of 8 bit signed.

*Description* This standard AUTOSAR type shall be of 16 bit signed.

*Description* This standard AUTOSAR type shall be 32 bit signed.

SINT8\_MAX 127 Maximum possible sint8 value

SINT16\_MAX 32767 Maximum possible sint16 value

SINT32\_MAX 2147483647 Maximum possible sint32 value

*Name* sint8 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-22-4"></span>**[SWS\_Platform\_00017]** d

*Name* sint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-22-5"></span>**[SWS\_Platform\_00018]** d

*Name* sint32 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Available via* Platform\_Types.h

<span id="page-22-2"></span>**8.2.8 sint32**

*Available via* Platform\_Types.h

<span id="page-22-1"></span>**8.2.7 sint16**

*Available via* Platform\_Types.h

<span id="page-23-1"></span>**8.2.9 sint64**

**[SWS\_Platform\_00067]** d

*Range* SINT64\_MIN -9223372036854775808 Minimum possible sint64 value

*Range* At least 0..255 – 0x00..0xFF

*Range* At least 0..65535 – 0x0000..0xFFFF

24 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This optimized AUTOSAR type shall be at least 16 bit unsigned.

*Description* This optimized AUTOSAR type shall be at least 8 bit unsigned.

*Description* This standard AUTOSAR type shall be 64 bit signed.

<span id="page-23-0"></span>SINT64\_MAX 9223372036854775807 Maximum possible sint64 value

*Name* sint64 *Kind* Type

*Variation* –

<span id="page-23-2"></span>**8.2.10 uint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-23-3"></span>**8.2.11 uint16\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-23-5"></span>**[SWS\_Platform\_00021]** d

*Name* uint16\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

<span id="page-23-4"></span>**[SWS\_Platform\_00020]** d

<span id="page-23-6"></span>*Name* uint8\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

See chapter [7.4](#page-18-0) for implementation and usage.

See chapter [7.4](#page-18-0) for implementation and usage.

c*()*

*Available via* Platform\_Types.h

<span id="page-24-0"></span>**8.2.12 uint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-24-1"></span>**8.2.13 sint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-24-2"></span>**8.2.14 sint16\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-24-5"></span>**[SWS\_Platform\_00024]** d

*Name* sint16\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

<span id="page-24-4"></span>**[SWS\_Platform\_00023]** d

*Name* sint8\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

<span id="page-24-3"></span>**[SWS\_Platform\_00022]** d

*Name* uint32\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

See chapter [7.4](#page-18-0) for implementation and usage.

See chapter [7.4](#page-18-0) for implementation and usage.

See chapter [7.4](#page-18-0) for implementation and usage.

*Range* At least 0..4294967295 – 0x00000000..0xFFFFFFFF

*Description* This optimized AUTOSAR type shall be at least 32 bit unsigned.

*Range* At least -128..+127 – 0x80..0x7F

*Range* At least -32768..+32767 – 0x8000..0x7FFF

25 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

*Description* This optimized AUTOSAR type shall be at least 16 bit signed.

*Description* This optimized AUTOSAR type shall be at least 8 bit signed.

– 0x80000000..0x7FFFFFFF

FLOAT32\_MIN 1.17549435e-38 Smallest positive value of float32

FLOAT32\_EPSILON 1.19209290e-07 Smallest increment between two

FLOAT64\_MIN 2.2250738585072014e-308 Smallest positive value of float64

FLOAT64\_EPSILON 2.2204460492503131e-16 Smallest increment between two

FLOAT64\_MAX 1.7976931348623157e+308 Largest value of float64

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary64".

*Description* This standard AUTOSAR type shall follow the 64-bit binary interchange format according to IEEE

26 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

values of float32

values of float64

FLOAT32\_MAX 3.40282347e+38 Largest value of float32

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary32".

*Description* This standard AUTOSAR type shall follow the 32-bit binary interchange format according to IEEE

<span id="page-25-0"></span>**8.2.15 sint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

**[SWS\_Platform\_00041]** d

*Name* float32 *Kind* Type

*Variation* –

<span id="page-25-2"></span>**8.2.17 float64**

**[SWS\_Platform\_00042]** d

*Name* float64 *Kind* Type

*Available via* Platform\_Types.h

*Available via* Platform\_Types.h

<span id="page-25-1"></span>**8.2.16 float32**

*Range*

c*()*

*Range*

c*()*

<span id="page-25-3"></span>**[SWS\_Platform\_00025]** d

*Name* sint32\_least *Kind* Type *Derived from* sint *Range* At least

*Available via* Platform\_Types.h

-2147483648..+2147483647

See chapter [7.4](#page-18-0) for implementation and usage.

*Description* This optimized AUTOSAR type shall be at least 32 bit signed.

<span id="page-26-0"></span>**8.2.18 VoidPtr**

**[SWS\_Platform\_91001]** d

*Name* VoidPtr *Kind* Pointer *Type* void\*

*Variation* –

<span id="page-26-1"></span>**8.2.19 ConstVoidPtr**

*Variation* –

<span id="page-26-3"></span>**8.3.1 CPU\_TYPE**

**[SWS\_Platform\_91002]** d

*Name* ConstVoidPtr *Kind* Const Pointer *Type* const void\*

*Available via* Platform\_Types.h

<span id="page-26-2"></span>**8.3 Symbol definitions**

**[SWS\_Platform\_00064]** d

*Name* CPU\_TYPE *Kind* Enumeration

*Available via* Platform\_Types.h

c*()*

c*()*

*Range*

c*()*

*Available via* Platform\_Types.h

*Description* This standard AUTOSAR type shall be a void pointer

*Description* This standard AUTOSAR type shall be a void pointer to const.

Note: This type shall be used for buffers that contain data returned to the caller.

Note: This type shall be used for buffers that are passed to the callee.

<span id="page-26-6"></span><span id="page-26-5"></span><span id="page-26-4"></span>CPU\_TYPE\_8 – Indicating a 8 bit processor CPU\_TYPE\_16 – Indicating a 16 bit processor CPU\_TYPE\_32 – Indicating a 32 bit processor

<span id="page-26-8"></span><span id="page-26-7"></span>CPU\_TYPE\_64 – Indicating a 64 bit processor

*Description* This symbol shall be defined as #define having one of the values CPU\_TYPE\_8, CPU\_TYPE\_16,

27 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

CPU\_TYPE\_32 or CPU\_TYPE\_64 according to the platform.

<span id="page-27-5"></span><span id="page-27-3"></span>MSB\_FIRST – The most significant bit is the first bit of the bit

<span id="page-27-6"></span>LSB\_FIRST – The least significant bit is the first bit of the bit

<span id="page-27-7"></span><span id="page-27-4"></span>HIGH\_BYTE\_FIRST – Within uint16, the high byte is located before

<span id="page-27-8"></span>LOW\_BYTE\_FIRST – Within uint16, the low byte is located before

the low byte.

the high byte.

*Description* This symbol shall be defined as #define having one of the values MSB\_FIRST or LSB\_FIRST

*Description* This symbol shall be defined as #define having one of the values HIGH\_BYTE\_FIRST or LOW\_

BYTE\_FIRST according to the platform.

*Range* FALSE false –

#ifndef TRUE #define TRUE true

#ifndef FALSE #define FALSE false

#endif

#endif

*Available via* Platform\_Types.h

*Description* The symbols TRUE and FALSE shall be defined as follows:

<span id="page-27-10"></span><span id="page-27-9"></span>TRUE true –

28 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

sequence.

sequence.

<span id="page-27-0"></span>**8.3.2 CPU\_BIT\_ORDER**

**[SWS\_Platform\_00038]** d

*Range*

c*()*

*Range*

c*()*

c*()*

*Name* CPU\_BIT\_ORDER *Kind* Enumeration

*Available via* Platform\_Types.h

<span id="page-27-1"></span>**8.3.3 CPU\_BYTE\_ORDER**

*Name* CPU\_BYTE\_ORDER

**[SWS\_Platform\_00039]** d

*Kind* Enumeration

*Available via* Platform\_Types.h

<span id="page-27-2"></span>**8.3.4 TRUE, FALSE**

**[SWS\_Platform\_00056]** d

*Name* TRUE\_FALSE *Kind* Enumeration

according to the platform.

**[SWS\_Platform\_00054]** dIn case of in-built compiler support of the symbols, redefini-

**[SWS\_Platform\_00055]** dThese symbols shall only be used in conjunction with the

29 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

tions shall be avoided using a conditional check.c*()*

[boolean](#page-20-0) type defined in Platform\_Types.h.c*()*

<span id="page-28-0"></span>**8.4 Function definitions**

<span id="page-28-1"></span>**8.5 Call-back notifications**

<span id="page-28-2"></span>**8.6 Scheduled functions**

<span id="page-28-3"></span>**8.7 Expected Interfaces**

Not applicable.

Not applicable.

Not applicable.

Not applicable.

<span id="page-29-0"></span>**9 Sequence diagrams**

30 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

Not applicable.

<span id="page-30-0"></span>**10 Configuration specification**

For details refer to the chapter 10.3 "Published Information" in [\[1\]](#page-8-3).

31 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes

<span id="page-30-1"></span>**10.1 Published parameters**

<span id="page-31-0"></span>**A Not applicable requirements**

*[BSW\\_00492,](#page-14-17) [SRS\\_BSW\\_00493,](#page-14-18) [SRS\\_BSW\\_00494\)](#page-14-19)*

<span id="page-31-1"></span>**[SWS\_Platform\_NA\_00063]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00003,](#page-11-3) [SRS\\_BSW\\_00004,](#page-11-4) [SRS\\_BSW\\_00006,](#page-11-5) [SRS\\_BSW\\_00318,](#page-11-6) [SRS\\_BSW\\_00351,](#page-11-7) [SRS\\_BSW\\_00353,](#page-11-8) [SRS\\_BSW\\_00380,](#page-11-9) [SRS\\_BSW\\_00402,](#page-11-10) [SRS\\_-](#page-12-0) [BSW\\_00403,](#page-12-0) [SRS\\_BSW\\_00424,](#page-12-1) [SRS\\_BSW\\_00425,](#page-12-2) [SRS\\_BSW\\_00426,](#page-12-3) [SRS\\_-](#page-12-4) [BSW\\_00427,](#page-12-4) [SRS\\_BSW\\_00428,](#page-12-5) [SRS\\_BSW\\_00433,](#page-12-6) [SRS\\_BSW\\_00437,](#page-12-7) [SRS\\_-](#page-12-8) [BSW\\_00438,](#page-12-8) [SRS\\_BSW\\_00439,](#page-12-9) [SRS\\_BSW\\_00440,](#page-12-10) [SRS\\_BSW\\_00441,](#page-12-11) [SRS\\_-](#page-12-12) [BSW\\_00447,](#page-12-12) [SRS\\_BSW\\_00448,](#page-12-13) [SRS\\_BSW\\_00449,](#page-12-14) [SRS\\_BSW\\_00450,](#page-13-0) [SRS\\_-](#page-13-1) [BSW\\_00451,](#page-13-1) [SRS\\_BSW\\_00452,](#page-13-2) [SRS\\_BSW\\_00453,](#page-13-3) [SRS\\_BSW\\_00454,](#page-13-4) [SRS\\_-](#page-13-5) [BSW\\_00456,](#page-13-5) [SRS\\_BSW\\_00457,](#page-13-6) [SRS\\_BSW\\_00458,](#page-13-7) [SRS\\_BSW\\_00459,](#page-13-8) [SRS\\_-](#page-13-9) [BSW\\_00460,](#page-13-9) [SRS\\_BSW\\_00461,](#page-13-10) [SRS\\_BSW\\_00462,](#page-13-11) [SRS\\_BSW\\_00463,](#page-13-12) [SRS\\_-](#page-13-13) [BSW\\_00464,](#page-13-13) [SRS\\_BSW\\_00465,](#page-13-14) [SRS\\_BSW\\_00466,](#page-13-15) [SRS\\_BSW\\_00467,](#page-13-16) [SRS\\_-](#page-13-17) [BSW\\_00469,](#page-13-17) [SRS\\_BSW\\_00470,](#page-13-18) [SRS\\_BSW\\_00471,](#page-13-19) [SRS\\_BSW\\_00472,](#page-14-0) [SRS\\_-](#page-14-1) [BSW\\_00473,](#page-14-1) [SRS\\_BSW\\_00477,](#page-14-2) [SRS\\_BSW\\_00478,](#page-14-3) [SRS\\_BSW\\_00479,](#page-14-4) [SRS\\_-](#page-14-5) [BSW\\_00480,](#page-14-5) [SRS\\_BSW\\_00481,](#page-14-6) [SRS\\_BSW\\_00482,](#page-14-7) [SRS\\_BSW\\_00483,](#page-14-8) [SRS\\_-](#page-14-9) [BSW\\_00484,](#page-14-9) [SRS\\_BSW\\_00485,](#page-14-10) [SRS\\_BSW\\_00486,](#page-14-11) [SRS\\_BSW\\_00487,](#page-14-12) [SRS\\_-](#page-14-13) [BSW\\_00488,](#page-14-13) [SRS\\_BSW\\_00489,](#page-14-14) [SRS\\_BSW\\_00490,](#page-14-15) [SRS\\_BSW\\_00491,](#page-14-16) [SRS\\_-](#page-14-17)*

32 of 32 Document ID 48: AUTOSAR\_SWS\_PlatformTypes