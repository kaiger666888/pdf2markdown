• No content changes (only converted

• Chapter 7.1 Error sections updated

• Changed Document Status from

• Addition on mnemonic for boolean as

• Removal of the requirement SWS\_

• Updation of unspecified value range for BitPn, BitStartPn, BitLn and

• Updation of MISRA violation

• Artifact inclusion based on ArtifactAnalysis corrected

**Document Title** Specification of Bit Handling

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

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 399

Routines

**Document Change History**

to LaTex)

• Editorial changes

requirement

• Editorial changes

comment format

Bfx\_00204

ShiftCnt • Clarifications

1 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

"u8"

Final to published

• Addition of 64bit handling

• Updated SWS\_Bfx\_00017 for the return type of Bfx\_GetBit function from 1 and 0 to TRUE and FALSE • Updated chapter 8.1 for the definition of bit addressing and updated the examples of Bfx\_SetBit, Bfx\_ClrBit,

Bfx\_GetBit, Bfx\_SetBits, Bfx\_ CopyBit, Bfx\_PutBits, Bfx\_PutBit • Updated SWS\_Bfx\_00017 for the return type of Bfx\_GetBit function from 1 and 0 to TRUE and FALSE without changing the formula • Updated SWS\_Bfx\_00011 and SWS\_Bfx\_00022 for the review

comments provided for the examples

• In Table 2, replaced Boolean with

• In SWS\_Bfx\_00029, in example re-placed BFX\_GetBits\_u16u8u8\_ u16 with Bfx\_GetBits\_u16u8u8\_u16

• Correct usage of const in function

• Improve description of how to map

• Change return value of Test Bit API

• Improve memory map handling • Change number of parameter in Put

• Improve the definition of error

boolean

declarations • Editoral changes

• Editorial Changes

functions to C-files

classification • Editorial changes

to boolean.

Bit Api.

2 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

• Requirements described with more clarity for 'Bit Shift and Rotate'

• Table correction for PutBit routines

definition removed as DET call not

• Configuration parameter description /

• 'Copy Bit routine' interfaces

supported by library

• Error classification support and

support removed for XXX\_ GetVersionInfo routine

• Renaming of the term DET in the abbreviation to "Default Error Trace"

• Additional bit handling functions

• Signature for necessary Bit handling functions optimized for easy usage • Bit handling on all signed variables

operations

corrected

eliminated

introduced

Administration • Initial Release

3 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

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

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-14-0) 15

5 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3 Comment about functions optimized for target](#page-15-1) . . . . . . . . . . . . . . 16 [8.4 Bit functions definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.4.1 Bfx\\_SetBit](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.4.2 Bfx\\_ClrBit](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4.3 Bfx\\_GetBit](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.4.4 Bfx\\_SetBits](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.4.5 Bfx\\_GetBits](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.4.6 Bfx\\_SetBitMask](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.7 Bfx\\_ClrBitMask](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.4.8 Bfx\\_TstBitMask](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4.9 Bfx\\_TstBitLnMask](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4.10 Bfx\\_TstParityEven](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.11 Bfx\\_ToggleBits](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.12 Bfx\\_ToggleBitMask](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27

[7.1 Error Classification](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Development Errors](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Runtime Errors](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Transient Faults](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Production Errors](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.5 Extended Production Errors](#page-12-6) . . . . . . . . . . . . . . . . . . . 13 [7.2 Initialization and shutdown](#page-12-7) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Using Library API](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Library implementation](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[8.4.13 Bfx\\_ShiftBitRt](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.14 Bfx\\_ShiftBitLt](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4.15 Bfx\\_RotBitRt](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.16 Bfx\\_RotBitLt](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.17 Bfx\\_CopyBit](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.4.18 Bfx\\_PutBits](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.19 Bfx\\_PutBitsMask](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.20 Bfx\\_PutBit](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.5 Callback notifications](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.6 Scheduled functions](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.7 Expected interfaces](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.7.1 Mandatory interfaces](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . 36 [8.7.2 Optional interfaces](#page-35-4) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.7.3 Configurable interfaces](#page-35-5) . . . . . . . . . . . . . . . . . . . . . 36 [8.8 Version API](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.8.1 Bfx\\_GetVersionInfo](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37

[9 Sequence diagrams](#page-37-0) 38

[10 Configuration specification](#page-38-0) 39

[A Not applicable requirements](#page-38-4) 39

6 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

[10.1 How to read this chapter](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2 Containers and configuration parameters](#page-38-2) . . . . . . . . . . . . . . . . . 39 [10.3 Published Information](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Figure 1.1: Layered Architecture**

Bfx routines specification specifies the functionality, API and the configuration of the AUTOSAR library for BIT functionality dedicated to fixed-point arithmetic routines.

All bit functions are re-entrant and can handle several simultaneous requests from the

7 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

application.

and below figure shows position of AUTOSAR library in layered architecture.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

module that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

DET Default Error Tracer

Abbreviation / Acronym: Description:

The glossary below includes acronyms and abbreviations relevant to the Bfx Library

u8 Short name for uint8, specified in AUTOSAR\_SWS\_Platform Types

s8 Short name for sint8, specified in AUTOSAR\_SWS\_Platform Types

PlatformTypes

PlatformTypes

PlatformTypes

PlatformTypes

Types

u16 Short name for uint16, specified in AUTOSAR\_SWS\_

u32 Short name for uint32, specified in AUTOSAR\_SWS\_

s16 Short name for sint16, specified in AUTOSAR\_SWS\_

s32 Short name for sint32, specified in AUTOSAR\_SWS\_

boolean Boolean data type, specified in AUTOSAR\_SWS\_Platform

8 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

Bfx Short name for Bitfield functions for fixed point

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-8-5"></span>[4] Requirements on Libraries AUTOSAR\_SRS\_Libraries

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for IFX Library.

AUTOSAR\_SWS\_BSWGeneral

General], which is also valid for IFX Library.

<http://www.iso.org>

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

[2] ISO/IEC 9899:1990 Programming Language - C

<span id="page-8-4"></span>[3] General Specification of Basic Software Modules

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

<span id="page-9-1"></span>**4.1 Limitations**

No limitations

No restrictions

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-2"></span>**[SWS\_Bfx\_00220]** dThe Bfx module shall provide the following files:

be done according to one of the options described below.c*()*

• C files, Bfx\_<name>.c used to implement the library. All C files shall be prefixed

Header file Bfx.h provides all public function prototypes and types defined by the BFX

**[SWS\_Bfx\_00222]** dImplementation & grouping of routines with respect to C files shall

Option 3 : <Name> can be removed so that single C file shall contain all Bfx functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Depending on the tool-chain linking on demand can be pos-

11 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

• 2.3 Group by other methods: (individual grouping allowed)

<span id="page-10-1"></span>**5.1 File structure**

with 'Bfx'.

eg.: Bfx\_setbit.c etc.

eg.: Bfx.c.

sible or not.

library specificationc*[\(SRS\\_LIBS\\_00005\)](#page-11-1)*

• 2.1 Group by object family:

eg.:Bfx\_set.c, Bfx\_get.c

• 2.2 Group by routine family:

eg.: Bfx\_bit8.c,Bfx\_bit16.c etc.

[\[SWS\\_Bfx\\_00209\]](#page-13-2)

[\[SWS\\_Bfx\\_00212\]](#page-13-3)

[\[SWS\\_Bfx\\_00213\]](#page-13-4)

[\[SWS\\_Bfx\\_00212\]](#page-13-3)

[\[SWS\\_Bfx\\_00302\]](#page-36-2)

[\[SWS\\_Bfx\\_00302\]](#page-36-2)

[\[SWS\\_Bfx\\_00999\]](#page-38-5)

[\[SWS\\_Bfx\\_00314\]](#page-38-6)

[\[SWS\\_Bfx\\_00200\]](#page-12-8)

[\[SWS\\_Bfx\\_00201\]](#page-13-5)

[\[SWS\\_Bfx\\_00220\]](#page-10-2)

[\[SWS\\_Bfx\\_00205\]](#page-13-6)

[\[SWS\\_Bfx\\_00206\]](#page-13-7)

[\[SWS\\_Bfx\\_00207\]](#page-13-8)

[\[SWS\\_Bfx\\_00203\]](#page-13-9) [\[SWS\\_Bfx\\_00208\]](#page-13-10)

<span id="page-11-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[4\]](#page-8-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

C language shall conform to the MISRA C 2012 Standard.

AUTOSAR data types instead of

and constants shall be placed and organized in a standard type

a function to read out the version information of a dedicated module implementation

Modules shall apply a naming rule for enabling/disabling the

existence of the API

requirements from Other

library functions shall not be

before all BSW modules and

**Requirement Description Satisfied by**

Modules shall use only

native C data types

<span id="page-11-8"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-11-9"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-11-11"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

<span id="page-11-10"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

header file

<span id="page-11-12"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-11-13"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-11-15"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

Modules

<span id="page-11-14"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

<span id="page-11-2"></span>**[SRS\_LIBS\_00002]** A library shall be operational

<span id="page-11-3"></span>**[SRS\_LIBS\_00003]** A library shall be operational

<span id="page-11-1"></span>**[SRS\_LIBS\_00005]** Each library shall provide one

<span id="page-11-5"></span>**[SRS\_LIBS\_00007]** Using a library should be

interface

<span id="page-11-6"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure

all callers

<span id="page-11-7"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided

<span id="page-11-4"></span>**[SRS\_LIBS\_00018]** A library function may only call

library functions

documented

configurable

application SW-Cs

until the shutdown

header file with its public

the microcontroller so that the library code is shared between

12 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

boolean type

<span id="page-12-0"></span>**7 Functional specification**

**[SWS\_Bfx\_00223] :** dSection 7.1 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-12-8"></span>**[SWS\_Bfx\_00200]** dBfx library shall not require initialization phase. A library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM,

13 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

<span id="page-12-1"></span>**7.1 Error Classification**

which may occur in BSW modules.c*()*

the respective subsections below.

There are no development errors.

<span id="page-12-2"></span>**7.1.1 Development Errors**

<span id="page-12-3"></span>**7.1.2 Runtime Errors**

<span id="page-12-4"></span>**7.1.3 Transient Faults**

There are no transient faults.

<span id="page-12-5"></span>**7.1.4 Production Errors**

There are no production errors.

<span id="page-12-6"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

<span id="page-12-7"></span>**7.2 Initialization and shutdown**

thus the library shall be ready.c*[\(SRS\\_LIBS\\_00002\)](#page-11-2)*

There are no runtime errors

<span id="page-13-5"></span>**[SWS\_Bfx\_00201]** dBfx library shall not require a shutdown operation phase.c*[\(SRS\\_-](#page-11-3)*

<span id="page-13-9"></span>**[SWS\_Bfx\_00203]** dBfx API can be directly called from BSW modules or SWC. No

<span id="page-13-6"></span>**[SWS\_Bfx\_00205]** dUsing a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where they

<span id="page-13-7"></span>**[SWS\_Bfx\_00206]** dThe Bfx library shall be implemented in a way that the code can

<span id="page-13-8"></span>**[SWS\_Bfx\_00207]** dUsage of macros must be avoided in the context of Library. The library function must be declared as function or as inline function and Macro #define

<span id="page-13-10"></span>**[SWS\_Bfx\_00208]** dA library function shall not call any BSW module functions, e.g. the DET. A library function can call any other library functions since all library functions are re-entrant but not BSW module functions, as they may not be re-entrantc*[\(SRS\\_-](#page-11-4)*

<span id="page-13-2"></span>**[SWS\_Bfx\_00209]** dThe library, written in C programming language, should confirm to

<span id="page-13-3"></span>**[SWS\_Bfx\_00212]** dAll AUTOSAR library Modules should use the AUTOSAR data types (Integers, Boolean) instead of native C data types, unless this library is clearly identified to be compliant only with a platform.c*[\(SRS\\_BSW\\_00304,](#page-11-9) [SRS\\_BSW\\_00378\)](#page-11-10)*

<span id="page-13-4"></span>**[SWS\_Bfx\_00213]** dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library clearly identified to be compliant only

**[SWS\_Bfx\_00214]** dAll Bit Library modules shall avoid handling user faults and values

14 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

Please refer to SWS\_BSW\_00115 for more details.c*[\(SRS\\_BSW\\_00007\)](#page-11-8)*

be shared among callers in different memory partitions.c*[\(SRS\\_LIBS\\_00015\)](#page-11-6)*

port definition is required. It is a pure function call.c*[\(SRS\\_LIBS\\_00018\)](#page-11-4)*

*[LIBS\\_00003\)](#page-11-3)*

<span id="page-13-0"></span>**7.3 Using Library API**

the BSW/SWC template.

are integrated.c*[\(SRS\\_LIBS\\_00007\)](#page-11-5)*

<span id="page-13-1"></span>**7.4 Library implementation**

should not be used.c*[\(SRS\\_LIBS\\_00017\)](#page-11-7)*

with a platform.c*[\(SRS\\_BSW\\_00348\)](#page-11-11)*

outside specified range.c*()*

*[LIBS\\_00018\)](#page-11-4)*

the MISRA C Standard.

<span id="page-14-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software, these types are defined in Platform\_Types.h [6]. The following mnemonic are used in the library routine names.

The naming convention for the api's with boolean return type/parameter type is given

If there is no boolean data type present in the return type/parameter type then \_u8

**Table 8.1: Base Types**

5

15 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

As described in [6], the ranges for each of the base types are shown in Table 2.

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

the integer types will vary between implementations.

as \_u8 which shall be interpreted as \_b. (Boolean)

**Base Type Range** boolean [TRUE,FALSE] uint8 [ 0, 255 ] sint8 [ -128, 127 ] uint16 [ 0, 65535 ] sint16 [ -32768, 32767 ]

**Size Platform Type Mnemonic**

unsigned 8-Bit boolean u8 signed 8-Bit sint8 s8 signed 16-Bit sint16 s16 signed 32-Bit sint32 s32 unsigned 8-Bit uint8 u8 unsigned 16-Bit uint16 u16 unsigned 32-Bit uint32 u32

shall be interpreted as \_u8 only.

<span id="page-14-1"></span>**8.1 Imported types**

**[]** d

c*()*

Note:

4

**Table 8.2: Ranges for Base Types**

• Mnemonics will be used in the name of the routines (using <InTypeMn1> that

• The real type will be used in the description of the prototypes of the routines

The functions described in this library may be realized as regular functions or as a ,

16 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

uint32 [ 0, 4294967295 ]

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

(using <InType> or <OutType>).

The bit addressing for the document is

<span id="page-15-0"></span>**8.2 Type definitions**

None

inline functions

sint32 [ -2147483648, 2147483647 ]

• The bit position of the lowest significant bit is defined as 0(zero)

• The bit field length is defined as the number of bits.

<span id="page-15-1"></span>**8.3 Comment about functions optimized for target**

<span id="page-16-0"></span>**8.4 Bit functions definitions**

*Service Name* Bfx\_SetBit\_<TypeMn>u8

*Service ID [hex]* 0x01 to 0x03 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

\*Data = \*Data | (0x01 << BitPn)

Bfx\_SetBit\_u8u8(&Data, 2)

c*()*

For Example:

Data = 10001010b

*Syntax* void Bfx\_SetBit\_<TypeMn>u8 **(**

*Parameters (in)* BitPn Bit position

*Parameters (inout)* Data Pointer to input data

*Description* This function shall set the logical status of input data as '1' at the requested bit position.

Function ID[hex] Function prototype Maximum value of BitPn

17 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

**)**

**[SWS\_Bfx\_00002]** dExpected functionality:

The Data will be updated to 10001110bc*()*

**[SWS\_Bfx\_00008]** dList of implemented functionsc*()*

0x001 void Bfx\_SetBit\_u8u8(uint8\*, uint8) 7 0x002 void Bfx\_SetBit\_u16u8(uint16\*, uint8) 15 0x003 void Bfx\_SetBit\_u32u8(uint32\*, uint8) 31 0x004 void Bfx\_SetBit\_u64u8(uint64\*, uint8) 63

<Type>**\*** Data, uint8 BitPn

<span id="page-16-1"></span>**8.4.1 Bfx\_SetBit**

**[SWS\_Bfx\_00001]** d

<span id="page-17-0"></span>**8.4.2 Bfx\_ClrBit**

**[SWS\_Bfx\_00010]** d

*Service Name* Bfx\_ClrBit\_<TypeMn>u8

*Service ID [hex]* 0x06 to 0x08 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c*()*

For Example:

Data = 10001010b

Bfx\_ClrBit\_u8u8(&Data, 1)

*Syntax* void Bfx\_ClrBit\_<TypeMn>u8 **(**

*Parameters (in)* BitPn Bit position

*Parameters (inout)* Data Pointer to input data

*Description* This function shall clear the logical status of the input data to '0' at the requested bit position.

**)**

**[SWS\_Bfx\_00011]** dExpected functionality:

The Data will be updated to 10001000bc*()*

**[SWS\_Bfx\_00015]** dList of implemented functionsc*()*

0x006 void Bfx\_ClrBit\_u8u8(uint8\*, uint8) 7 0x007 void Bfx\_ClrBit\_u16u8(uint16\*, uint8) 15 0x008 void Bfx\_ClrBit\_u32u8(uint32\*, uint8) 31 0x009 void Bfx\_ClrBit\_u64u8(uint64\*, uint8) 63

Function ID[hex] Function prototype Maximum value of BitPn

18 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

\*Data = (\*Data & ~(0x01 << BitPn))

<Type>**\*** Data, uint8 BitPn

<span id="page-18-0"></span>**8.4.3 Bfx\_GetBit**

**[SWS\_Bfx\_00016]** d

*Service Name* Bfx\_GetBit\_<InTypeMn>u8\_u8

**)**

*Parameters (in)* Data Input data

*Return value* boolean Bit Status

**[SWS\_Bfx\_00020]** dList of implemented functionsc*()*

0x00A boolean Bfx\_GetBit\_u8u8\_

0x00B boolean Bfx\_GetBit\_u16u8\_

0x00C boolean Bfx\_GetBit\_u32u8\_

0x00D boolean Bfx\_GetBit\_u64u8\_

BitPn Bit position

**[SWS\_Bfx\_00017]** dResult = TRUE, ((Data & (0x01 << BitPn)) != 0)

Function ID[hex] Function prototype maximum value of BitPn

7

15

31

63

u8(uint8,uint8)

u8(uint16,uint8)

u8(uint32,uint8)

u8(uint64,uint8)

19 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

*Description* This function shall return the logical status of the input data for the requested bit position.

*Service ID [hex]* 0x0a to 0x0c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

Result = FALSE, else

Bfx\_GetBit\_u8u8(10001010b, 1)

For Example:

returns TRUEc*()*

c*()*

*Syntax* boolean Bfx\_GetBit\_<InTypeMn>u8\_u8 **(** <InType> Data, uint8 BitPn

<span id="page-19-0"></span>**8.4.4 Bfx\_SetBits**

**[SWS\_Bfx\_00021]** d

*Parameters (in)*

c*()*

*Service Name* Bfx\_SetBits\_<TypeMn>u8u8u8

**)**

*Service ID [hex]* 0x20 to 0x22 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00022]** dc*()*

For Example:

< BitLn >

Bfx\_SetBits\_u16u8u8u8(&Data, 5, 5, 1)

The Data will be updated to 1110101111100111b

Data = 1110100000000111b

*Syntax* void Bfx\_SetBits\_<TypeMn>u8u8u8 **(** <Type>**\*** Data, uint8 BitStartPn, uint8 BitLn, uint8 Status

*Parameters (inout)* Data Pointer to input data

for the length 'BitLn'.

BitStartPn Start bit position BitLn Bit field length

*Description* This function shall set the input data as '1' or '0' as per 'Status' value starting from 'BitStartPn'

15 14 13 12 11 10 9 - 2 1 0 1 1 1 0 1 0 0 0 0 0 0

20 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

<Bit Start Pn>

Status Status value

Maximum value of Bit

StartPn

8 7 8

16 15 16

32 31 32

64 63 64

**[SWS\_Bfx\_00025]** dList of implemented functions:c*()*

Ln

Function ID[hex] Function prototype Maximum value of Bit

u8u8u8u8(uint8\*, uint8, uint8, uint8)

u16u8u8u8(uint16\*, uint8, uint8, uint8)

u32u8u8u8(uint32\*, uint8, uint8, uint8)

u64u8u8u8(uint64\*, uint8, uint8, uint8)

*Service Name* Bfx\_GetBits\_<TypeMn>u8u8\_<TypeMn>

*Return value* <Type> Bit field sequence

Ln'.

**)**

*Service ID [hex]* 0x26 to 0x28 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

*Syntax* <Type> Bfx\_GetBits\_<TypeMn>u8u8\_<TypeMn> **(** <Type> Data, uint8 BitStartPn, uint8 BitLn

> Data Input data BitStartPn Start bit position

BitLn Bit field length

*Description* This function shall return the Bits of the input data starting from 'BitStartPn' for the length of 'Bit

21 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

0x020 void Bfx\_SetBits\_

0x021 void Bfx\_SetBits\_

0x022 void Bfx\_SetBits\_

0x023 void Bfx\_SetBits\_

<span id="page-20-0"></span>**8.4.5 Bfx\_GetBits**

**[SWS\_Bfx\_00028]** d

*Parameters (in)*

c*()*

AUTOSAR CP R21-11

Maximum value for BitStartPn + BitLn

15 14 13 12 11 10 9 - 2 1 0 1 1 1 0 1 0 0 0 1 1 1

> BitStart Pn

> > Maximum value of Bit

StartPn

8 7 8

16 15 16

32 31 32

64 63 64

**[SWS\_Bfx\_00029]** dc*()*

For Example:

< BitLn >

returns 0000000000010100b

0x026 uint8 Bfx\_GetBits\_

0x027 uint16 Bfx\_GetBits\_

0x028 uint32 Bfx\_GetBits\_

0x029 uint64 Bfx\_GetBits\_

<span id="page-21-0"></span>**8.4.6 Bfx\_SetBitMask**

**[SWS\_Bfx\_00035]** d

Bfx\_GetBits\_u16u8u8\_u16(1110100000000111b, 9, 5)

**[SWS\_Bfx\_00034]** dList of implemented functions:c*()*

Ln

Function ID[hex] Function prototype Maximum value of Bit

u8(uint8,uint8,uint8)

u16(uint16,uint8,uint8)

u32(uint32,uint8,uint8)

u64(uint64,uint8,uint8)

*Service Name* Bfx\_SetBitMask\_<TypeMn><TypeMn>

**)**

*Service ID [hex]* 0x2a to 0x2c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Syntax* void Bfx\_SetBitMask\_<TypeMn><TypeMn> **(** <Type>**\*** Data, <Type> Mask

*Parameters (in)* Mask Mask used to set bits *Parameters (inout)* Data Pointer to input data

*Description* This function shall set the data to logical status '1' as per the corresponding Mask bits when set to value 1 and remaining bits will retain their original values. 5

22 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

u8u8u8\_

u16u8u8\_

u32u8u8\_

u64u8u8\_

AUTOSAR CP R21-11

Maximum value for BitStartPn + BitLn

4

*Available via* Bfx.h

\*Data = \*Data | Maskc*()*

<span id="page-22-0"></span>**8.4.7 Bfx\_ClrBitMask**

**[SWS\_Bfx\_00039]** d

**[SWS\_Bfx\_00036]** dExpected functionality:

**[SWS\_Bfx\_00038]** dList of implemented functions:c*()*

*Service Name* Bfx\_ClrBitMask\_<TypeMn><TypeMn>

*Parameters (in)* Mask Mask value

the mask.

**[SWS\_Bfx\_00045]** dList of implemented functions:c*()*

*Parameters (inout)* Data Pointer to input data

*Description* This function shall clear the logical status to '0' for the input data for all the bit positions as per

**[SWS\_Bfx\_00040]** dThis function shall clear the data to logical status '0' as per the corresponding mask bits value when set to 1. The remaining bits shall retain their

23 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

**)**

*Service ID [hex]* 0x30 to 0x32 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c*()*

original values.

Expected functionality:

\*Data = \*Data & ~Maskc*()*

*Syntax* void Bfx\_ClrBitMask\_<TypeMn><TypeMn> **(** <Type>**\*** Data, <Type> Mask

Function ID[hex] Function prototype

0X02A void Bfx\_SetBitMask\_u8u8(uint8\*, uint8) 0X02B void Bfx\_SetBitMask\_u16u16(uint16\*, uint16) 0X02C void Bfx\_SetBitMask\_u32u32(uint32\*, uint32) 0x02D void Bfx\_SetBitMask\_u64u64(uint64\*, uint64)

c*()*

Function ID[hex] Function prototype

*Service Name* Bfx\_TstBitMask\_<InTypeMn><InTypeMn>\_u8

**)**

*Parameters (in)* Data Input data

*Return value* boolean Value

*Service ID [hex]* 0x36 to 0x38 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

Result = FALSE, all other casec*()*

c*()*

For example:

<InType> Data, <InType> Mask

*Syntax* boolean Bfx\_TstBitMask\_<InTypeMn><InTypeMn>\_u8 **(**

Mask Mask value

**[SWS\_Bfx\_00047]** dResult = TRUE, ((Data & Mask) == Mask)

Bfx\_TstBitMask\_u8u8\_u8(10010011b,10010000b) returns TRUE.

In all other cases this function shall return FALSE.

*Description* This function shall return TRUE, if all bits defined in Mask value are set in the input Data value.

24 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

<span id="page-23-0"></span>**8.4.8 Bfx\_TstBitMask**

**[SWS\_Bfx\_00046]** d

0x030 void Bfx\_ClrBitMask\_u8u8(uint8\*, uint8) 0x031 void Bfx\_ClrBitMask\_u16u16(uint16\*, uint16) 0x032 void Bfx\_ClrBitMask\_u32u32(uint32\*, uint32) 0x033 void Bfx\_ClrBitMask\_u64u64(uint64\*, uint64)

**[SWS\_Bfx\_00050]** dList of implemented functions:c*()*

*Service Name* Bfx\_TstBitLnMask\_<InTypeMn><InTypeMn>\_u8

**)**

*Parameters (in)* Data Input data

*Return value* boolean Data

**[SWS\_Bfx\_00055]** dList of implemented functions:c*()*

Function ID[hex] Function prototype

<InType> Data, <InType> Mask

*Syntax* boolean Bfx\_TstBitLnMask\_<InTypeMn><InTypeMn>\_u8 **(**

Mask Mask value

*Description* This function makes a test on the input data and if at least one bit is set as per the mask, then the function shall return TRUE, otherwise it shall return FALSE.

0x03A boolean Bfx\_TstBitLnMask\_u8u8\_u8(uint8,uint8) 0x03B boolean Bfx\_TstBitLnMask\_u16u16\_u8(uint16,uint16) 0x03C boolean Bfx\_TstBitLnMask\_u32u32\_u8(uint32,uint32) 0x03D boolean Bfx\_TstBitLnMask\_u64u64\_u8(uint64,uint64)

25 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

<span id="page-24-0"></span>**8.4.9 Bfx\_TstBitLnMask**

*Service ID [hex]* 0x3a to 0x3c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

c*()*

**[SWS\_Bfx\_00051]** d

Function ID[hex] Function prototype

0x036 boolean Bfx\_TstBitMask\_u8u8\_u8(uint8,uint8) 0x037 boolean Bfx\_TstBitMask\_u16u16\_u8(uint16,uint16) 0x038 boolean Bfx\_TstBitMask\_u32u32\_u8(uint32,uint32) 0x039 boolean Bfx\_TstBitMask\_u64u64\_u8(uint64,uint64)

<span id="page-25-0"></span>**8.4.10 Bfx\_TstParityEven**

*Service ID [hex]* 0x40 to 0x42 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

<span id="page-25-1"></span>**8.4.11 Bfx\_ToggleBits**

*Service Name* Bfx\_ToggleBits\_<TypeMn>

*Service ID [hex]* 0x46 to 0x48 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None *Return value* None

**)**

*Syntax* void Bfx\_ToggleBits\_<TypeMn> **(**

<Type>**\*** Data

*Parameters (inout)* Data Pointer to input data

*Description* This function toggles all the bits of data (1's Complement Data).

5

26 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

**[SWS\_Bfx\_00061]** d

c*()*

*Service Name* Bfx\_TstParityEven\_<InTypeMn>\_u8

*Parameters (in)* Data Input Data

*Return value* boolean Status

**)**

*Syntax* boolean Bfx\_TstParityEven\_<InTypeMn>\_u8 **(** <InTypeMn> Data

otherwise it returns FALSE.

**[SWS\_Bfx\_00060]** dList of implemented functions:c*()*

Function ID[hex] Function prototype

0x040 boolean Bfx\_TstParityEven\_u8\_u8(uint8) 0x041 boolean Bfx\_TstParityEven\_u16\_u8(uint16) 0x042 boolean Bfx\_TstParityEven\_u32\_u8(uint32) 0x043 boolean Bfx\_TstParityEven\_u64\_u8(uint64)

*Description* This function tests the number of bits set to 1. If this number is even, it shall return TRUE,

**[SWS\_Bfx\_00056]** d

4

*Description* This function toggles the bits of data when the corresponding bit of the mask is enabled and set

27 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

*Available via* Bfx.h

<span id="page-26-0"></span>**8.4.12 Bfx\_ToggleBitMask**

*Service ID [hex]* 0x4a to 0x4c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c*()*

**[SWS\_Bfx\_00066]** d

**[SWS\_Bfx\_00065]** dList of implemented functions:c*()*

*Service Name* Bfx\_ToggleBitMask\_<TypeMn><TypeMn>

**)**

*Parameters (in)* Mask Mask

to 1.

*Parameters (inout)* Data Pointer to input data

*Syntax* void Bfx\_ToggleBitMask\_<TypeMn><TypeMn> **(** <Type>**\*** Data, <Type> Mask

Function ID[hex] Function prototype

0x046 void Bfx\_ToggleBits\_u8(uint8\*) 0x047 void Bfx\_ToggleBits\_u16(uint16\*) 0x048 void Bfx\_ToggleBits\_u32(uint32\*) 0x049 void Bfx\_ToggleBits\_u64(uint64\*)

c*()*

**[SWS\_Bfx\_00069]** dList of implemented functions:c*()*

<span id="page-27-0"></span>**8.4.13 Bfx\_ShiftBitRt**

*Service Name* Bfx\_ShiftBitRt\_<TypeMn>u8

**)**

*Service ID [hex]* 0x50 to 0x52 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c*()*

*Syntax* void Bfx\_ShiftBitRt\_<TypeMn>u8 **(**

*Parameters (in)* ShiftCnt Shift right count *Parameters (inout)* Data Pointer to input data

shift cycle.

**[SWS\_Bfx\_00075]** dList of implemented functions:c*()*

0X051 void Bfx\_ShiftBitRt\_u16u8(uint16\*,

0X052 void Bfx\_ShiftBitRt\_u32u8(uint32\*,

0x053 void Bfx\_ShiftBitRt\_u64u8(uint64\*,

0X050 void Bfx\_ShiftBitRt\_u8u8(uint8\*, uint8) 7

uint8)

uint8)

uint8)

<Type>**\*** Data, uint8 ShiftCnt

**[SWS\_Bfx\_00070]** d

Function ID[hex] Function prototype

0x04A void Bfx\_ToggleBitMask\_u8u8(uint8\*, uint8) 0x04B void Bfx\_ToggleBitMask\_u16u16(uint16\*, uint16) 0x04C void Bfx\_ToggleBitMask\_u32u32(uint32\*, uint32) 0x04D void Bfx\_ToggleBitMask\_u64u64(uint64\*, uint64)

*Description* This function shall shift data to the right by ShiftCnt. The most significant bit (left-most bit) is

Function ID[hex] Function prototype Maximum value of ShiftCnt

28 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

replaced by a '0' bit and the least significant bit (right-most bit) is discarded for every single bit

15

31

63

<span id="page-28-0"></span>**8.4.14 Bfx\_ShiftBitLt**

*Service Name* Bfx\_ShiftBitLt\_<TypeMn>u8

**)**

*Service ID [hex]* 0x56 to 0x58 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c*()*

*Syntax* void Bfx\_ShiftBitLt\_<TypeMn>u8 **(**

*Parameters (in)* ShiftCnt Shift left count *Parameters (inout)* Data Pointer to input data

shift cycle.

**[SWS\_Bfx\_00080]** dList of implemented functions:c*()*

0X057 void Bfx\_ShiftBitLt\_u16u8(uint16\*,

0X058 void Bfx\_ShiftBitLt\_u32u8(uint32\*,

0x059 void Bfx\_ShiftBitLt\_u64u8(uint64\*,

0X056 void Bfx\_ShiftBitLt\_u8u8(uint8\*, uint8) 7

uint8)

uint8)

uint8)

<Type>**\*** Data, uint8 ShiftCnt

*Description* This function shall shift data to the left by ShiftCnt. The least significant bit (right-most bit) is

Function ID[hex] Function prototype Maximum value of ShiftCnt

29 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

replaced by a '0' bit and the most significant bit (left-most bit) is discarded for every single bit

15

31

63

**[SWS\_Bfx\_00076]** d

<span id="page-29-0"></span>**8.4.15 Bfx\_RotBitRt**

**[SWS\_Bfx\_00086]** d

*Service Name* Bfx\_RotBitRt\_<TypeMn>u8

**)**

uint8 Data = 0001 0111 (before rotate right)

uint8 Data = 0001 0111 (before rotate right)

**[SWS\_Bfx\_00090]** dList of implemented functions:c*()*

0X05B void Bfx\_RotBitRt\_u16u8(uint16\*,

0X05C void Bfx\_RotBitRt\_u32u8(uint32\*,

0x05D void Bfx\_RotBitRt\_u64u8(uint64\*,

0X05A void Bfx\_RotBitRt\_u8u8(uint8\*, uint8) 7

uint8)

uint8)

uint8)

Data = 1000 1011 (after rotate right)

Data = 1110 0010 (after rotate right)

*Service ID [hex]* 0x5a to 0x5c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c*()* For example:

If ShiftCnt = 1 then,

If ShiftCnt = 3 then,

*Syntax* void Bfx\_RotBitRt\_<TypeMn>u8 **(**

*Parameters (in)* ShiftCnt Shift count

*Parameters (inout)* Data Pointer to input data

*Description* This function shall rotate data to the right by ShiftCnt. The least significant bit is rotated to the most significant bit location for every single bit shift cycle.

Function ID[hex] Function prototype Maximum value of ShiftCnt

30 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

15

31

63

<Type>**\*** Data, uint8 ShiftCnt

<span id="page-30-0"></span>**8.4.16 Bfx\_RotBitLt**

**[SWS\_Bfx\_00095]** d

*Service Name* Bfx\_RotBitLt\_<TypeMn>u8

**)**

uint8 Data = 1011 0111 (before rotate left)

uint8 Data = 1011 0111 (before rotate left)

**[SWS\_Bfx\_00098]** dList of implemented functions:c*()*

0X061 void Bfx\_RotBitLt\_u16u8(uint16\*,

0X062 void Bfx\_RotBitLt\_u32u8(uint32\*,

0x063 void Bfx\_RotBitLt\_u64u8(uint64\*,

0X060 void Bfx\_RotBitLt\_u8u8(uint8\*, uint8) 7

uint8)

uint8)

uint8)

Data = 0110 1111 (after rotate left)

Data = 1011 1101 (after rotate left)

*Service ID [hex]* 0x60 to 0x62 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c*()* For example:

If ShiftCnt = 1 then,

If ShiftCnt = 3 then,

*Syntax* void Bfx\_RotBitLt\_<TypeMn>u8 **(**

*Parameters (in)* ShiftCnt Shift count

*Parameters (inout)* Data Pointer to input data

*Description* This function shall rotate data to the left by ShiftCnt. The most significant bit is rotated to the least significant bit location for every single bit shift cycle.

Function ID[hex] Function prototype Maximum value of ShiftCnt

31 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

15

31

63

<Type>**\*** Data, uint8 ShiftCnt

DestinationPosition

7

15

31

63

<span id="page-31-0"></span>**8.4.17 Bfx\_CopyBit**

**[SWS\_Bfx\_00101]** d

*Parameters (in)*

*Service Name* Bfx\_CopyBit\_<TypeMn>u8<TypeMn>u8

**)**

*Service ID [hex]* 0x66 to 0x68 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

DestinationData = 10100001b

c*()* For Example:

*Syntax* void Bfx\_CopyBit\_<TypeMn>u8<TypeMn>u8 **(**

<Type> SourceData, uint8 SourcePosition

*Parameters (inout)* DestinationData Pointer to destination data

BFX\_CopyBit\_u8u8u8u8(&DestinationData, 6, 11011010, 1)

**[SWS\_Bfx\_00108]** dList of implemented functions:c*()*

0X066 void Bfx\_CopyBit\_u8u8u8u8(uint8\*,

0X067 void Bfx\_CopyBit\_u16u8u16u8(uint16\*,

0X068 void Bfx\_CopyBit\_u32u8u32u8(uint32\*,

0x069 void Bfx\_CopyBit\_u64u8u64u8(uint64\*,

position.

The DestinationData will have 11100001b

<Type>**\*** DestinationData, uint8 DestinationPosition,

DestinationPosition Destination position SourceData Source data

*Description* This function shall copy a bit from source data from bit position to destination data at bit

Function ID[hex] Function prototype Maximum value for SourcePosition and

32 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

uint8, uint8, uint8)

uint8, uint16, uint8)

uint8, uint32, uint8)

uint8, uint64, uint8)

SourcePosition Source position

<span id="page-32-0"></span>**8.4.18 Bfx\_PutBits**

**[SWS\_Bfx\_00110]** d

*Parameters (in)*

*Service Name* Bfx\_PutBits\_<TypeMn>u8u8<TypeMn>

**)**

*Service ID [hex]* 0x70 to 0x72 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

The Data will have 11110110b

0x070 void Bfx\_PutBits\_

0x071 void Bfx\_PutBits\_

0x072 void Bfx\_PutBits\_

0x073 void Bfx\_PutBits\_

c*()* For Example:

Data = 11110000b

*Syntax* void Bfx\_PutBits\_<TypeMn>u8u8<TypeMn> **(** <Type>**\*** Data, uint8 BitStartPn, uint8 BitLn, <Type> Pattern

*Parameters (inout)* Data Pointer to input data

position.

Bfx\_PutBits\_u8u8u8u8(&Data, 1, 3, 00000011b)

**[SWS\_Bfx\_00112]** dList of implemented functions:c*()*

Function ID[hex] Function prototype Maximum value of Bit

u8u8u8u8(uint8\*, uint8, uint8, uint8)

u16u8u8u16(uint16\*, uint8, uint8, uint16)

u32u8u8u32(uint32\*, uint8, uint8, uint32)

u64u8u8u64(uint64\*, uint8, uint8, uint64)

BitStartPn Start bit position BitLn Bit field length

Pattern Pattern to be set

Ln

Maximum value of Bit

Maximum value for BitStartPn + BitLn

StartPn

8 7 8

16 15 16

32 31 32

64 63 64

33 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

*Description* This function shall put bits as mentioned in Pattern to the input Data from the specified bit

<span id="page-33-0"></span>**8.4.19 Bfx\_PutBitsMask**

*Service ID [hex]* 0x80 to 0x82 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

results in \*Data = 11101101b

c*()* For Example:

*Service Name* Bfx\_PutBitsMask\_<TypeMn><TypeMn><TypeMn>

<Type>**\*** Data, <Type> Pattern, <Type> Mask

*Parameters (in)* Pattern Pattern to be set

*Parameters (inout)* Data Pointer to input data

to 1 in the input Data.

**[SWS\_Bfx\_00124]** dList of implemented functions:c*()*

Function ID[hex] Function prototype

Bfx\_PutBitsMask\_u8u8u8(11100000b, 11001101b, 00001111b)

**)**

*Syntax* void Bfx\_PutBitsMask\_<TypeMn><TypeMn><TypeMn> **(**

Mask Mask value

*Description* This function shall put all bits defined in Pattern and for which the corresponding Mask bit is set

0x080 void Bfx\_PutBitsMask\_u8u8u8(uint8\*, uint8, uint8) 0x081 void Bfx\_PutBitsMask\_u16u16u16(uint16\*, uint16, uint16) 0x082 void Bfx\_PutBitsMask\_u32u32u32(uint32\*, uint32, uint32) 0x083 void Bfx\_PutBitsMask\_u64u64u64(uint64\*, uint64, uint64)

34 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

**[SWS\_Bfx\_00120]** d

<span id="page-34-0"></span>**8.4.20 Bfx\_PutBit**

**[SWS\_Bfx\_00130]** d

*Service Name* Bfx\_PutBit\_<TypeMn>u8u8

**)**

*Service ID [hex]* 0x85 to 0x87 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

uint8 InputData = 11100111b;

results in InputData = 11110111b

c*()* For Example:

*Syntax* void Bfx\_PutBit\_<TypeMn>u8u8 **(**

*Parameters (in)* BitPn Bit position

value.

Bfx\_PutBit\_u8u8u8(&InputData, 4, TRUE);

**[SWS\_Bfx\_00132]** dList of implemented functions:c*()*

0x085 void Bfx\_PutBit\_u8u8u8(uint8\*, uint8,

0x086 void Bfx\_PutBit\_u16u8u8(uint16\*,

0x087 void Bfx\_PutBit\_u32u8u8(uint32\*,

0x088 void Bfx\_PutBit\_u64u8u8(uint64\*,

boolean)

uint8, boolean)

uint8, boolean)

uint8, boolean)

35 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

*Parameters (inout)* Data Pointer to input data

<Type>**\*** Data, uint8 BitPn, boolean Status

Status Status value

*Description* This function shall update the bit specified by BitPn of input data as '1' or '0' as per 'Status'

Function ID[hex] Function prototype Maximum value of BitPn

7

15

31

63

<span id="page-35-0"></span>**8.5 Callback notifications**

<span id="page-35-1"></span>**8.6 Scheduled functions**

<span id="page-35-2"></span>**8.7 Expected interfaces**

<span id="page-35-3"></span>**8.7.1 Mandatory interfaces**

<span id="page-35-4"></span>**8.7.2 Optional interfaces**

<span id="page-35-5"></span>**8.7.3 Configurable interfaces**

36 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

The Bfx library does not have scheduled functions.

None

None

None

None

None

<span id="page-36-0"></span>**8.8 Version API**

**[SWS\_Bfx\_00301]** d

*Service ID [hex]* 0xff

*Return value* None

*Available via* Bfx.h

Vendor specific version numbers

Module Id

Vendor Id

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-36-1"></span>**8.8.1 Bfx\_GetVersionInfo**

*Service Name* Bfx\_GetVersionInfo

*Syntax* void Bfx\_GetVersionInfo **(**

*Description* Returns the version information of this library.

c*()* The version information of a BSW module generally contains:

ule's header file.c*[\(SRS\\_BSW\\_00407,](#page-11-12) [SRS\\_BSW\\_00411\)](#page-11-13)*

**)**

Std\_VersionInfoType**\*** Versioninfo

*Parameters (out)* Versioninfo Pointer to where to store the version information of this module.

<span id="page-36-2"></span>**[SWS\_Bfx\_00302]** dIf source code for caller and callee of Bfx\_GetVersionInfo is available, the Bfx library should realize Bfx\_GetVersionInfo as a macro defined in the mod-

37 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

Format according [BSW00321]

<span id="page-37-0"></span>**9 Sequence diagrams**

38 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

Not applicable

<span id="page-38-0"></span>**10 Configuration specification**

<span id="page-38-1"></span>**10.1 How to read this chapter**

shall not be configurable.c*[\(SRS\\_LIBS\\_00001\)](#page-11-14)*

<span id="page-38-4"></span>**A Not applicable requirements**

<span id="page-38-3"></span>**10.3 Published Information**

SWS\_BSWGeneral.

*[\(SRS\\_BSW\\_00448\)](#page-11-15)*

Bfx.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-38-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-38-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

<span id="page-38-6"></span>**[SWS\_Bfx\_00314]** dThe Bfx library shall not have any configuration options that may affect the functional behavior of the routines. i.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error

However, a library vendor is allowed to add specific configuration options concerning

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-38-5"></span>**[SWS\_Bfx\_00999]** dThese requirements are not applicable to this specification.c

39 of 39 Document ID 399: AUTOSAR\_SWS\_BFXLibrary

intend to leave Chapter [10.1](#page-38-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-38-3) specifies published information of the module Bfx.

<span id="page-38-2"></span>**10.2 Containers and configuration parameters**

library implementation, e.g. for resources consumption optimization.