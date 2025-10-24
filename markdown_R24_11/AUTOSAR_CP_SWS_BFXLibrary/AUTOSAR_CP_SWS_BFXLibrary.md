**Document Title** Specification of Bit Handling

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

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

**Document Identification No** 399

Routines

**Document Change History**

• No content change

• No content change

00141.

LaTex)

• New Functions added: SWS\_Bfx\_ 91002, SWS\_Bfx\_00134, SWS\_Bfx\_ 00135, SWS\_Bfx\_91003, SWS\_Bfx\_ 00137, SWS\_Bfx\_91004, SWS\_Bfx\_ 00139, SWS\_Bfx\_91005 and SWS\_Bfx\_

• No content changes (only converted to

• Chapter 7.1 Error sections updated

• Changed Document Status from Final to

• Addition of 64bit handling requirement

• Artifact inclusion based on ArtifactAnalysis corrected

• Editorial changes

published

5

1 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

• Addition on mnemonic for boolean as

• Removal of the requirement SWS\_Bfx\_

• Updation of MISRA violation comment

• Updation of unspecified value range for BitPn, BitStartPn, BitLn and ShiftCnt

• Updated SWS\_Bfx\_00017 for the return type of Bfx\_GetBit function from 1 and 0

• Updated chapter 8.1 for the definition of

examples of Bfx\_SetBit, Bfx\_ClrBit, Bfx\_ GetBit, Bfx\_SetBits, Bfx\_CopyBit, Bfx\_

• Updated SWS\_Bfx\_00017 for the return type of Bfx\_GetBit function from 1 and 0 to TRUE and FALSE without changing

• Updated SWS\_Bfx\_00011 and SWS\_ Bfx\_00022 for the review comments

provided for the examples

• In Table 2, replaced Boolean with

• In SWS\_Bfx\_00029, in example

with Bfx\_GetBits\_u16u8u8\_u16

• Correct usage of const in function

re-placed BFX\_GetBits\_u16u8u8\_u16

bit addressing and updated the

4

"u8"

00204

format

• Clarifications

to TRUE and FALSE

PutBits, Bfx\_PutBit

the formula

boolean

declarations

• Editoral changes

• Editorial Changes

5

2 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

• Editorial changes

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Improve description of how to map

• Change return value of Test Bit API to

• Change number of parameter in Put Bit

• Requirements described with more clarity for 'Bit Shift and Rotate'

• Table correction for PutBit routines

• 'Copy Bit routine' interfaces corrected

• Configuration parameter description /

support removed for XXX\_ GetVersionInfo routine

• Renaming of the term DET in the abbreviation to "Default Error Trace"

• Signature for necessary Bit handling functions optimized for easy usage

• Bit handling on all signed variables

• Additional bit handling functions

• Error classification support and definition removed as DET call not supported by

• Improve the definition of error

• Improve memory map handling

functions to C-files

classification

boolean.

Api.

operations

library

eliminated

introduced

Administration • Initial Release

3 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

• Editorial changes

4

AUTOSAR Release Management

Administration

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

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

[8 API specification](#page-15-0) 16

5 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

[8.1 Imported types](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2 Type definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3 Comment about functions optimized for target](#page-16-1) . . . . . . . . . . . . . . . 17 [8.4 Bit functions definitions](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4.1 Bfx\\_SetBit](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4.2 Bfx\\_ClrBit](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.4.3 Bfx\\_GetBit](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.4.4 Bfx\\_SetBits](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.4.5 Bfx\\_GetBits](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.6 Bfx\\_SetBitMask](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.4.7 Bfx\\_ClrBitMask](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4.8 Bfx\\_TstBitMask](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4.9 Bfx\\_TstBitLnMask](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.10 Bfx\\_TstParityEven](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.11 Bfx\\_ToggleBits](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.12 Bfx\\_ToggleBitMask](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4.13 Bfx\\_ShiftBitRt](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[7.1 Error Classification](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Development Errors](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Runtime Errors](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Production Errors](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Extended Production Errors](#page-12-5) . . . . . . . . . . . . . . . . . . . . 13 [7.2 Initialization and shutdown](#page-12-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Using Library API](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Library implementation](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.4.14 Bfx\\_ShiftBitLt](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.15 Bfx\\_RotBitRt](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.4.16 Bfx\\_RotBitLt](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.17 Bfx\\_CopyBit](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.18 Bfx\\_PutBits](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.4.19 Bfx\\_PutBitsMask](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4.20 Bfx\\_PutBit](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.21 Bfx\\_ShiftBitSat](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.4.22 Bfx\\_CountLeadingOnes](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.23 Bfx\\_CountLeadingSigns](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [8.4.24 Bfx\\_CountLeadingZeros](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [8.5 Callback notifications](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6 Scheduled functions](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.7 Expected interfaces](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.7.1 Mandatory interfaces](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.7.2 Optional interfaces](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.7.3 Configurable interfaces](#page-41-5) . . . . . . . . . . . . . . . . . . . . . . 42 [8.8 Version API](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.8.1 Bfx\\_GetVersionInfo](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-44-0) 45

[A Not applicable requirements](#page-45-0) 46

[B History of Specification Items](#page-46-0) 47

[R23-11](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [B.1.1 Added Specification Items in R24-11](#page-46-2) . . . . . . . . . . . . . . . 47 [B.1.2 Changed Specification Items in R24-11](#page-46-3) . . . . . . . . . . . . . 47 [B.1.3 Deleted Specification Items in R24-11](#page-46-4) . . . . . . . . . . . . . . 47

[R22-11](#page-46-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [B.2.1 Added Specification Items in R23-11](#page-46-6) . . . . . . . . . . . . . . . 47 [B.2.2 Changed Specification Items in R23-11](#page-46-7) . . . . . . . . . . . . . 47 [B.2.3 Deleted Specification Items in R23-11](#page-47-0) . . . . . . . . . . . . . . 48

[B.1 Specification Item History of this document compared to AUTOSAR](#page-46-1)

[B.2 Specification Item History of this document compared to AUTOSAR](#page-46-5)

6 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

[10.1 How to read this chapter](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2 Containers and configuration parameters](#page-44-2) . . . . . . . . . . . . . . . . . . 45 [10.3 Published Information](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Figure 1.1: Layered Architecture**

Bfx routines specification specifies the functionality, API and the configuration of the AUTOSAR library for BIT functionality dedicated to fixed-point arithmetic routines.

All bit functions are re-entrant and can handle several simultaneous requests from the

7 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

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

8 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

Bfx Short name for Bitfield functions for fixed point

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<https://www.iso.org>

<span id="page-8-5"></span>[4] Requirements on Libraries

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for IFX Library.

AUTOSAR\_CP\_RS\_Libraries

General], which is also valid for IFX Library.

[2] ISO/IEC 9899:1990 Programming Language - C

<span id="page-8-4"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-9-1"></span>**4.1 Limitations**

No limitations

No restrictions

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>**5.1 File structure**

*Upstream requirements:* [SRS\\_LIBS\\_00005](#page-11-1)

dThe Bfx module shall provide the following files:

be done according to one of the options described below.c

• C files, Bfx\_<name>.c used to implement the library. All C files shall be prefixed

Header file Bfx.h provides all public function prototypes and types defined by the BFX

**[SWS\_Bfx\_00222]** dImplementation & grouping of routines with respect to C files shall

Option 3 : <Name> can be removed so that single C file shall contain all Bfx functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Depending on the tool-chain linking on demand can be pos-

11 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

• 2.3 Group by other methods: (individual grouping allowed)

<span id="page-10-2"></span>**[SWS\_Bfx\_00220]**

with 'Bfx'.

library specificationc

eg.: Bfx\_setbit.c etc.

eg.: Bfx.c.

sible or not.

• 2.1 Group by object family:

eg.:Bfx\_set.c, Bfx\_get.c

• 2.2 Group by routine family:

eg.: Bfx\_bit8.c,Bfx\_bit16.c etc.

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-8"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

types

<span id="page-11-11"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-11-10"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-11-14"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-11-15"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-11-17"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-11-16"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

the API

configurable

<span id="page-11-2"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-11-3"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

<span id="page-11-1"></span>**[SRS\_LIBS\_00005]** Each library shall provide one header

<span id="page-11-13"></span>**[SRS\_LIBS\_00011]** All function names and type names

<span id="page-11-6"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-11-4"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

implementation

<span id="page-11-9"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

The following tables reference the requirements specified in [\[4\]](#page-8-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_Bfx\\_00209\]](#page-14-0)

[\[SWS\\_Bfx\\_00212\]](#page-14-1)

[\[SWS\\_Bfx\\_00213\]](#page-14-2)

[\[SWS\\_Bfx\\_00212\]](#page-14-1)

[\[SWS\\_Bfx\\_00302\]](#page-42-2)

[\[SWS\\_Bfx\\_00302\]](#page-42-2)

[\[SWS\\_Bfx\\_00999\]](#page-45-1)

[\[SWS\\_Bfx\\_00314\]](#page-44-4)

[\[SWS\\_Bfx\\_00200\]](#page-12-7)

[\[SWS\\_Bfx\\_00201\]](#page-13-2)

[\[SWS\\_Bfx\\_00220\]](#page-10-2)

[\[SWS\\_Bfx\\_00206\]](#page-13-4)

[\[SWS\\_Bfx\\_00135\]](#page-37-1) [\[SWS\\_Bfx\\_00137\]](#page-38-1) [\[SWS\\_Bfx\\_00139\]](#page-39-1) [\[SWS\\_Bfx\\_00141\]](#page-40-1)

[\[SWS\\_Bfx\\_00139\]](#page-39-1) [\[SWS\\_Bfx\\_00141\]](#page-40-1)

[\[SWS\\_Bfx\\_00135\]](#page-37-1) [\[SWS\\_Bfx\\_00137\]](#page-38-1) [\[SWS\\_Bfx\\_00139\]](#page-39-1) [\[SWS\\_Bfx\\_00141\]](#page-40-1)

[\[SWS\\_Bfx\\_00203\]](#page-13-6) [\[SWS\\_Bfx\\_00208\]](#page-14-3)

ment this means that this requirement is not fulfilled by this document.

language shall conform to the MISRA

Modules shall use only AUTOSAR data types instead of native C data

constants shall be placed and organized in a standard type header

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

requirements from other modules

all BSW modules and application

library functions shall not be

file with its public interface

<span id="page-11-5"></span>**[SRS\_LIBS\_00007]** Using a library should be documented [\[SWS\\_Bfx\\_00205\]](#page-13-3)

shall start with "Library short name\_"

microcontroller so that the library code is shared between all callers

<span id="page-11-7"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_Bfx\\_00207\]](#page-13-5)

<span id="page-11-12"></span>**[SRS\_LIBS\_00009]** All library functions shall be re-entrant [\[SWS\\_Bfx\\_00135\]](#page-37-1) [\[SWS\\_Bfx\\_00137\]](#page-38-1)

**Table 6.1: Requirements Tracing**

12 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

**Requirement Description Satisfied by**

C 2012 Standard.

<span id="page-12-0"></span>**7 Functional specification**

**[SWS\_Bfx\_00223] :** dSection 7.1 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

dBfx library shall not require initialization phase. A library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM, thus the library shall

13 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-12-1"></span>**7.1 Error Classification**

which may occur in BSW modules.c

the respective subsections below.

There are no development errors.

<span id="page-12-2"></span>**7.1.1 Development Errors**

<span id="page-12-3"></span>**7.1.2 Runtime Errors**

There are no runtime errors

<span id="page-12-4"></span>**7.1.3 Production Errors**

<span id="page-12-7"></span>**[SWS\_Bfx\_00200]**

be ready.c

There are no production errors.

<span id="page-12-5"></span>**7.1.4 Extended Production Errors**

There are no extended production errors.

<span id="page-12-6"></span>**7.2 Initialization and shutdown**

*Upstream requirements:* [SRS\\_LIBS\\_00002](#page-11-2)

<span id="page-13-2"></span>**[SWS\_Bfx\_00201]**

<span id="page-13-6"></span>**[SWS\_Bfx\_00203]**

<span id="page-13-3"></span>**[SWS\_Bfx\_00205]**

template.

are integrated.c

<span id="page-13-4"></span>**[SWS\_Bfx\_00206]**

<span id="page-13-5"></span>**[SWS\_Bfx\_00207]**

*Upstream requirements:* [SRS\\_LIBS\\_00003](#page-11-3)

*Upstream requirements:* [SRS\\_LIBS\\_00018](#page-11-4)

*Upstream requirements:* [SRS\\_LIBS\\_00007](#page-11-5)

<span id="page-13-1"></span>**7.4 Library implementation**

*Upstream requirements:* [SRS\\_LIBS\\_00015](#page-11-6)

callers in different memory partitions.c

*Upstream requirements:* [SRS\\_LIBS\\_00017](#page-11-7)

quired. It is a pure function call.c

<span id="page-13-0"></span>**7.3 Using Library API**

dBfx library shall not require a shutdown operation phase.c

dBfx API can be directly called from BSW modules or SWC. No port definition is re-

dUsing a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the BSW/SWC

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where they

dThe Bfx library shall be implemented in a way that the code can be shared among

dUsage of macros must be avoided in the context of Library. The library function must be declared as function or as inline function and Macro #define should not be used.c

14 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-14-3"></span>**[SWS\_Bfx\_00208]**

<span id="page-14-0"></span>**[SWS\_Bfx\_00209]**

<span id="page-14-1"></span>**[SWS\_Bfx\_00212]**

<span id="page-14-2"></span>**[SWS\_Bfx\_00213]**

outside specified range.c

compliant only with a platform.c

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-11-11)

dard.

*Upstream requirements:* [SRS\\_LIBS\\_00018](#page-11-4)

*Upstream requirements:* [SRS\\_BSW\\_00007](#page-11-8)

not BSW module functions, as they may not be re-entrantc

Please refer to SWS\_BSW\_00115 for more details.c

*Upstream requirements:* [SRS\\_BSW\\_00304,](#page-11-9) [SRS\\_BSW\\_00378](#page-11-10)

dA library function shall not call any BSW module functions, e.g. the DET. A library function can call any other library functions since all library functions are re-entrant but

dThe library, written in C programming language, should confirm to the MISRA C Stan-

dAll AUTOSAR library Modules should use the AUTOSAR data types (Integers, Boolean) instead of native C data types, unless this library is clearly identified to be

dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library clearly identified to be compliant only with a platform.c

**[SWS\_Bfx\_00214]** dAll Bit Library modules shall avoid handling user faults and values

15 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-15-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

the integer types will vary between implementations.

as \_u8 which shall be interpreted as \_b. (Boolean)

**Base Type Range** boolean [TRUE,FALSE] uint8 [ 0, 255 ] sint8 [ -128, 127 ] uint16 [ 0, 65535 ]

**Size Platform Type Mnemonic**

unsigned 8-Bit boolean u8 signed 8-Bit sint8 s8 signed 16-Bit sint16 s16 signed 32-Bit sint32 s32 unsigned 8-Bit uint8 u8 unsigned 16-Bit uint16 u16 unsigned 32-Bit uint32 u32

shall be interpreted as \_u8 only.

<span id="page-15-2"></span>**[SWS\_Bfx\_91001] Definition of imported datatypes of module Bfx** d

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software, these types are defined in Platform\_Types.h [6]. The following mnemonic are used in the library routine names.

The naming convention for the api's with boolean return type/parameter type is given

If there is no boolean data type present in the return type/parameter type then \_u8

**Table 8.1: Base Types**

5

16 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

As described in [6], the ranges for each of the base types are shown in Table 2.

<span id="page-15-1"></span>**8.1 Imported types**

c

Note:

4

**Table 8.2: Ranges for Base Types**

• Mnemonics will be used in the name of the routines (using <InTypeMn1> that

• The real type will be used in the description of the prototypes of the routines

The functions described in this library may be realized as regular functions or as a ,

17 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

sint16 [ -32768, 32767 ] uint32 [ 0, 4294967295 ]

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

(using <InType> or <OutType>).

The bit addressing for the document is

<span id="page-16-0"></span>**8.2 Type definitions**

None

inline functions

sint32 [ -2147483648, 2147483647 ]

• The bit position of the lowest significant bit is defined as 0(zero)

• The bit field length is defined as the number of bits.

<span id="page-16-1"></span>**8.3 Comment about functions optimized for target**

<span id="page-17-0"></span>**8.4 Bit functions definitions**

*Service Name* Bfx\_SetBit\_<TypeMn>u8

*Service ID [hex]* 0x01 to 0x03 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00002]** d

For Example:

Data = 10001010b

Expected functionality:

\*Data = \*Data | (0x01 << BitPn)

Bfx\_SetBit\_u8u8(&Data, 2)

The Data will be updated to 10001110bc

<span id="page-17-2"></span>**[SWS\_Bfx\_00008]** dList of implemented functionsc

0x001 void Bfx\_SetBit\_u8u8(uint8\*, uint8) 7 0x002 void Bfx\_SetBit\_u16u8(uint16\*, uint8) 15 0x003 void Bfx\_SetBit\_u32u8(uint32\*, uint8) 31 0x004 void Bfx\_SetBit\_u64u8(uint64\*, uint8) 63

c

*Syntax* void Bfx\_SetBit\_<TypeMn>u8 (

*Parameters (in)* BitPn Bit position

*Parameters (inout)* Data Pointer to input data

)

<Type>\* Data, uint8 BitPn

**[SWS\_Bfx\_00001] Definition of API function Bfx\_SetBit\_<TypeMn>u8** d

*Description* This function shall set the logical status of input data as '1' at the requested bit position.

Function ID[hex] Function prototype Maximum value of BitPn

18 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-17-1"></span>**8.4.1 Bfx\_SetBit**

<span id="page-18-0"></span>**8.4.2 Bfx\_ClrBit**

*Service Name* Bfx\_ClrBit\_<TypeMn>u8

*Service ID [hex]* 0x06 to 0x08 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00011]** d

For Example:

Data = 10001010b

Bfx\_ClrBit\_u8u8(&Data, 1)

Expected functionality:

\*Data = (\*Data & ~(0x01 << BitPn))

The Data will be updated to 10001000bc

<span id="page-18-1"></span>**[SWS\_Bfx\_00015]** dList of implemented functionsc

0x006 void Bfx\_ClrBit\_u8u8(uint8\*, uint8) 7 0x007 void Bfx\_ClrBit\_u16u8(uint16\*, uint8) 15 0x008 void Bfx\_ClrBit\_u32u8(uint32\*, uint8) 31 0x009 void Bfx\_ClrBit\_u64u8(uint64\*, uint8) 63

Function ID[hex] Function prototype Maximum value of BitPn

19 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

c

*Syntax* void Bfx\_ClrBit\_<TypeMn>u8 (

*Parameters (in)* BitPn Bit position

*Parameters (inout)* Data Pointer to input data

)

<Type>\* Data, uint8 BitPn

**[SWS\_Bfx\_00010] Definition of API function Bfx\_ClrBit\_<TypeMn>u8** d

*Description* This function shall clear the logical status of the input data to '0' at the requested bit position.

<span id="page-19-1"></span>**[SWS\_Bfx\_00016] Definition of API function Bfx\_GetBit\_<InTypeMn>u8\_u8** d

*Description* This function shall return the logical status of the input data for the requested bit position.

Function ID[hex] Function prototype maximum value of BitPn

7

15

31

63

u8(uint8,uint8)

u8(uint16,uint8)

u8(uint32,uint8)

u8(uint64,uint8)

20 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-19-0"></span>**8.4.3 Bfx\_GetBit**

*Service Name* Bfx\_GetBit\_<InTypeMn>u8\_u8

)

*Parameters (in)* Data Input data

*Return value* boolean Bit Status

Result = TRUE, ((Data & (0x01 << BitPn)) != 0)

<span id="page-19-2"></span>**[SWS\_Bfx\_00020]** dList of implemented functionsc

0x00A boolean Bfx\_GetBit\_u8u8\_

0x00B boolean Bfx\_GetBit\_u16u8\_

0x00C boolean Bfx\_GetBit\_u32u8\_

0x00D boolean Bfx\_GetBit\_u64u8\_

BitPn Bit position

*Service ID [hex]* 0x0a to 0x0c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

**[SWS\_Bfx\_00017]** d

Result = FALSE, else

Bfx\_GetBit\_u8u8(10001010b, 1)

For Example:

returns TRUEc

c

*Syntax* boolean Bfx\_GetBit\_<InTypeMn>u8\_u8 ( <InType> Data, uint8 BitPn

**[SWS\_Bfx\_00021] Definition of API function Bfx\_SetBits\_<TypeMn>u8u8u8** d

BitStartPn Start bit position BitLn Bit field length

*Description* This function shall set the input data as '1' or '0' as per 'Status' value starting from 'BitStartPn'

15 14 13 12 11 10 9 - 2 1 0 1 1 1 0 1 0 0 0 0 0 0

21 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<Bit Start Pn>

Status Status value

<span id="page-20-0"></span>**8.4.4 Bfx\_SetBits**

*Parameters (in)*

c

c

For Example:

Data = 1110100000000111b

*Service Name* Bfx\_SetBits\_<TypeMn>u8u8u8

)

*Service ID [hex]* 0x20 to 0x22 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

< BitLn >

Bfx\_SetBits\_u16u8u8u8(&Data, 5, 5, 1)

The Data will be updated to 1110101111100111b

**[SWS\_Bfx\_00022]** d

*Syntax* void Bfx\_SetBits\_<TypeMn>u8u8u8 ( <Type>\* Data, uint8 BitStartPn, uint8 BitLn, uint8 Status

*Parameters (inout)* Data Pointer to input data

for the length 'BitLn'.

Maximum value of Bit

StartPn

8 7 8

16 15 16

32 31 32

64 63 64

**[SWS\_Bfx\_00028] Definition of API function Bfx\_GetBits\_<TypeMn>u8u8\_<Type**

*Description* This function shall return the Bits of the input data starting from 'BitStartPn' for the length of 'Bit

22 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-21-1"></span>**[SWS\_Bfx\_00025]** dList of implemented functions:c

Function ID[hex] Function prototype Maximum value of Bit

u8u8u8u8(uint8\*, uint8, uint8, uint8)

u16u8u8u8(uint16\*, uint8, uint8, uint8)

u32u8u8u8(uint32\*, uint8, uint8, uint8)

u64u8u8u8(uint64\*, uint8, uint8, uint8)

*Service Name* Bfx\_GetBits\_<TypeMn>u8u8\_<TypeMn>

*Return value* <Type> Bit field sequence

Ln'.

)

*Service ID [hex]* 0x26 to 0x28 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

*Syntax* <Type> Bfx\_GetBits\_<TypeMn>u8u8\_<TypeMn> ( <Type> Data, uint8 BitStartPn, uint8 BitLn

> Data Input data BitStartPn Start bit position

BitLn Bit field length

0x020 void Bfx\_SetBits\_

0x021 void Bfx\_SetBits\_

0x022 void Bfx\_SetBits\_

0x023 void Bfx\_SetBits\_

<span id="page-21-0"></span>**8.4.5 Bfx\_GetBits**

**Mn>** d

*Parameters (in)*

c

Ln

AUTOSAR CP R24-11

Maximum value for BitStartPn + BitLn

15 14 13 12 11 10 9 - 2 1 0 1 1 1 0 1 0 0 0 1 1 1

> BitStart Pn

> > Maximum value of Bit

StartPn

8 7 8

16 15 16

32 31 32

64 63 64

**[SWS\_Bfx\_00035] Definition of API function Bfx\_SetBitMask\_<TypeMn><Type**

5

23 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

**[SWS\_Bfx\_00029]** d

c

For Example:

< BitLn >

returns 0000000000010100b

0x026 uint8 Bfx\_GetBits\_

0x027 uint16 Bfx\_GetBits\_

0x028 uint32 Bfx\_GetBits\_

0x029 uint64 Bfx\_GetBits\_

<span id="page-22-0"></span>**8.4.6 Bfx\_SetBitMask**

**Mn>** d

Bfx\_GetBits\_u16u8u8\_u16(1110100000000111b, 9, 5)

<span id="page-22-1"></span>**[SWS\_Bfx\_00034]** dList of implemented functions:c

Function ID[hex] Function prototype Maximum value of Bit

u8(uint8,uint8,uint8)

u16(uint16,uint8,uint8)

u32(uint32,uint8,uint8)

u64(uint64,uint8,uint8)

*Service Name* Bfx\_SetBitMask\_<TypeMn><TypeMn>

)

*Service ID [hex]* 0x2a to 0x2c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Bfx\_SetBitMask\_<TypeMn><TypeMn> ( <Type>\* Data, <Type> Mask

*Parameters (in)* Mask Mask used to set bits

u8u8u8\_

u16u8u8\_

u32u8u8\_

u64u8u8\_

Ln

AUTOSAR CP R24-11

Maximum value for BitStartPn + BitLn

4

*Description* This function shall set the data to logical status '1' as per the corresponding Mask bits when set to value 1 and remaining bits will retain their original values.

*Parameters (inout)* Data Pointer to input data

<span id="page-23-1"></span>**[SWS\_Bfx\_00038]** dList of implemented functions:c

*Service Name* Bfx\_ClrBitMask\_<TypeMn><TypeMn>

*Parameters (in)* Mask Mask value

*Parameters (inout)* Data Pointer to input data

)

*Service ID [hex]* 0x30 to 0x32 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Syntax* void Bfx\_ClrBitMask\_<TypeMn><TypeMn> ( <Type>\* Data, <Type> Mask

Function ID[hex] Function prototype

0X02A void Bfx\_SetBitMask\_u8u8(uint8\*, uint8) 0X02B void Bfx\_SetBitMask\_u16u16(uint16\*, uint16) 0X02C void Bfx\_SetBitMask\_u32u32(uint32\*, uint32) 0x02D void Bfx\_SetBitMask\_u64u64(uint64\*, uint64)

**[SWS\_Bfx\_00039] Definition of API function Bfx\_ClrBitMask\_<TypeMn><Type**

5

24 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00036]** d

Expected functionality:

\*Data = \*Data | Mask

<span id="page-23-0"></span>**8.4.7 Bfx\_ClrBitMask**

**Mn>** d

c

c

4 *Description* This function shall clear the logical status to '0' for the input data for all the bit positions as per

This function shall clear the data to logical status '0' as per the corresponding mask

<span id="page-24-2"></span>**[SWS\_Bfx\_00046] Definition of API function Bfx\_TstBitMask\_<InTypeMn><In**

5

25 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

bits value when set to 1. The remaining bits shall retain their original values.

the mask.

<span id="page-24-1"></span>**[SWS\_Bfx\_00045]** dList of implemented functions:c

*Service Name* Bfx\_TstBitMask\_<InTypeMn><InTypeMn>\_u8

)

*Parameters (in)* Data Input data

*Return value* boolean Value

*Service ID [hex]* 0x36 to 0x38 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

<InType> Data, <InType> Mask

*Syntax* boolean Bfx\_TstBitMask\_<InTypeMn><InTypeMn>\_u8 (

Mask Mask value

Function ID[hex] Function prototype

0x030 void Bfx\_ClrBitMask\_u8u8(uint8\*, uint8) 0x031 void Bfx\_ClrBitMask\_u16u16(uint16\*, uint16) 0x032 void Bfx\_ClrBitMask\_u32u32(uint32\*, uint32) 0x033 void Bfx\_ClrBitMask\_u64u64(uint64\*, uint64)

*Available via* Bfx.h

**[SWS\_Bfx\_00040]** d

Expected functionality:

\*Data = \*Data & ~Mask

<span id="page-24-0"></span>**8.4.8 Bfx\_TstBitMask**

**TypeMn>\_u8** d

c

c

4 *Description* This function shall return TRUE, if all bits defined in Mask value are set in the input Data value.

26 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

In all other cases this function shall return FALSE.

Bfx\_TstBitMask\_u8u8\_u8(10010011b,10010000b) returns TRUE.

*Available via* Bfx.h

Result = TRUE, ((Data & Mask) == Mask)

Result = FALSE, all other case

**[SWS\_Bfx\_00047]** d

c

c

For example:

<span id="page-26-1"></span>**[SWS\_Bfx\_00050]** dList of implemented functions:c

<span id="page-26-0"></span>**8.4.9 Bfx\_TstBitLnMask**

**TypeMn>\_u8** d

Function ID[hex] Function prototype

*Service Name* Bfx\_TstBitLnMask\_<InTypeMn><InTypeMn>\_u8

)

*Parameters (in)* Data Input data

*Return value* boolean Data

<span id="page-26-3"></span>**[SWS\_Bfx\_00055]** dList of implemented functions:c

Function ID[hex] Function prototype

*Service ID [hex]* 0x3a to 0x3c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

c

<InType> Data, <InType> Mask

*Syntax* boolean Bfx\_TstBitLnMask\_<InTypeMn><InTypeMn>\_u8 (

Mask Mask value

0x036 boolean Bfx\_TstBitMask\_u8u8\_u8(uint8,uint8) 0x037 boolean Bfx\_TstBitMask\_u16u16\_u8(uint16,uint16) 0x038 boolean Bfx\_TstBitMask\_u32u32\_u8(uint32,uint32) 0x039 boolean Bfx\_TstBitMask\_u64u64\_u8(uint64,uint64)

<span id="page-26-2"></span>**[SWS\_Bfx\_00051] Definition of API function Bfx\_TstBitLnMask\_<InTypeMn><In**

*Description* This function makes a test on the input data and if at least one bit is set as per the mask, then the function shall return TRUE, otherwise it shall return FALSE.

0x03A boolean Bfx\_TstBitLnMask\_u8u8\_u8(uint8,uint8) 0x03B boolean Bfx\_TstBitLnMask\_u16u16\_u8(uint16,uint16) 0x03C boolean Bfx\_TstBitLnMask\_u32u32\_u8(uint32,uint32) 0x03D boolean Bfx\_TstBitLnMask\_u64u64\_u8(uint64,uint64)

27 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

<span id="page-27-2"></span>**[SWS\_Bfx\_00056] Definition of API function Bfx\_TstParityEven\_<InTypeMn>\_u8**

*Description* This function tests the number of bits set to 1. If this number is even, it shall return TRUE,

<span id="page-27-0"></span>**8.4.10 Bfx\_TstParityEven**

*Service ID [hex]* 0x40 to 0x42 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

<span id="page-27-1"></span>**8.4.11 Bfx\_ToggleBits**

*Service Name* Bfx\_ToggleBits\_<TypeMn>

*Service ID [hex]* 0x46 to 0x48 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

)

*Syntax* void Bfx\_ToggleBits\_<TypeMn> (

<Type>\* Data

*Parameters (inout)* Data Pointer to input data

*Service Name* Bfx\_TstParityEven\_<InTypeMn>\_u8

*Parameters (in)* Data Input Data

*Return value* boolean Status

<span id="page-27-3"></span>**[SWS\_Bfx\_00060]** dList of implemented functions:c

Function ID[hex] Function prototype

0x040 boolean Bfx\_TstParityEven\_u8\_u8(uint8) 0x041 boolean Bfx\_TstParityEven\_u16\_u8(uint16) 0x042 boolean Bfx\_TstParityEven\_u32\_u8(uint32) 0x043 boolean Bfx\_TstParityEven\_u64\_u8(uint64)

**[SWS\_Bfx\_00061] Definition of API function Bfx\_ToggleBits\_<TypeMn>** d

5

28 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

)

*Syntax* boolean Bfx\_TstParityEven\_<InTypeMn>\_u8 ( <InTypeMn> Data

otherwise it returns FALSE.

d

c

4

**[SWS\_Bfx\_00066] Definition of API function Bfx\_ToggleBitMask\_<Type**

*Description* This function toggles the bits of data when the corresponding bit of the mask is enabled and set

29 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

*Description* This function toggles all the bits of data (1's Complement Data).

<span id="page-28-1"></span>**[SWS\_Bfx\_00065]** dList of implemented functions:c

*Service Name* Bfx\_ToggleBitMask\_<TypeMn><TypeMn>

)

*Parameters (in)* Mask Mask

to 1.

*Parameters (inout)* Data Pointer to input data

*Syntax* void Bfx\_ToggleBitMask\_<TypeMn><TypeMn> ( <Type>\* Data, <Type> Mask

Function ID[hex] Function prototype

0x046 void Bfx\_ToggleBits\_u8(uint8\*) 0x047 void Bfx\_ToggleBits\_u16(uint16\*) 0x048 void Bfx\_ToggleBits\_u32(uint32\*) 0x049 void Bfx\_ToggleBits\_u64(uint64\*)

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

<span id="page-28-0"></span>**8.4.12 Bfx\_ToggleBitMask**

*Service ID [hex]* 0x4a to 0x4c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c

**Mn><TypeMn>** d

c

<span id="page-29-1"></span>**[SWS\_Bfx\_00069]** dList of implemented functions:c

<span id="page-29-0"></span>**8.4.13 Bfx\_ShiftBitRt**

*Service Name* Bfx\_ShiftBitRt\_<TypeMn>u8

)

*Service ID [hex]* 0x50 to 0x52 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c

*Syntax* void Bfx\_ShiftBitRt\_<TypeMn>u8 ( <Type>\* Data, uint8 ShiftCnt

*Parameters (in)* ShiftCnt Shift right count *Parameters (inout)* Data Pointer to input data

shift cycle.

<span id="page-29-2"></span>**[SWS\_Bfx\_00075]** dList of implemented functions:c

0X051 void Bfx\_ShiftBitRt\_u16u8(uint16\*,

0X052 void Bfx\_ShiftBitRt\_u32u8(uint32\*,

0x053 void Bfx\_ShiftBitRt\_u64u8(uint64\*,

0X050 void Bfx\_ShiftBitRt\_u8u8(uint8\*, uint8) 7

uint8)

uint8)

uint8)

Function ID[hex] Function prototype

0x04A void Bfx\_ToggleBitMask\_u8u8(uint8\*, uint8) 0x04B void Bfx\_ToggleBitMask\_u16u16(uint16\*, uint16) 0x04C void Bfx\_ToggleBitMask\_u32u32(uint32\*, uint32) 0x04D void Bfx\_ToggleBitMask\_u64u64(uint64\*, uint64)

**[SWS\_Bfx\_00070] Definition of API function Bfx\_ShiftBitRt\_<TypeMn>u8** d

*Description* This function shall shift data to the right by ShiftCnt. The most significant bit (left-most bit) is

Function ID[hex] Function prototype Maximum value of ShiftCnt

30 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

replaced by a '0' bit and the least significant bit (right-most bit) is discarded for every single bit

15

31

63

<span id="page-30-0"></span>**8.4.14 Bfx\_ShiftBitLt**

*Service Name* Bfx\_ShiftBitLt\_<TypeMn>u8

)

*Service ID [hex]* 0x56 to 0x58 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c

*Syntax* void Bfx\_ShiftBitLt\_<TypeMn>u8 ( <Type>\* Data, uint8 ShiftCnt

*Parameters (in)* ShiftCnt Shift left count *Parameters (inout)* Data Pointer to input data

shift cycle.

<span id="page-30-1"></span>**[SWS\_Bfx\_00080]** dList of implemented functions:c

0X057 void Bfx\_ShiftBitLt\_u16u8(uint16\*,

0X058 void Bfx\_ShiftBitLt\_u32u8(uint32\*,

0x059 void Bfx\_ShiftBitLt\_u64u8(uint64\*,

0X056 void Bfx\_ShiftBitLt\_u8u8(uint8\*, uint8) 7

uint8)

uint8)

uint8)

**[SWS\_Bfx\_00076] Definition of API function Bfx\_ShiftBitLt\_<TypeMn>u8** d

*Description* This function shall shift data to the left by ShiftCnt. The least significant bit (right-most bit) is

Function ID[hex] Function prototype Maximum value of ShiftCnt

31 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

replaced by a '0' bit and the most significant bit (left-most bit) is discarded for every single bit

15

31

63

<span id="page-31-0"></span>**8.4.15 Bfx\_RotBitRt**

*Service Name* Bfx\_RotBitRt\_<TypeMn>u8

)

uint8 Data = 0001 0111 (before rotate right)

uint8 Data = 0001 0111 (before rotate right)

<span id="page-31-1"></span>**[SWS\_Bfx\_00090]** dList of implemented functions:c

0X05B void Bfx\_RotBitRt\_u16u8(uint16\*,

0X05C void Bfx\_RotBitRt\_u32u8(uint32\*,

0x05D void Bfx\_RotBitRt\_u64u8(uint64\*,

0X05A void Bfx\_RotBitRt\_u8u8(uint8\*, uint8) 7

uint8)

uint8)

uint8)

Function ID[hex] Function prototype Maximum value of ShiftCnt

32 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

15

31

63

Data = 1000 1011 (after rotate right)

Data = 1110 0010 (after rotate right)

*Service ID [hex]* 0x5a to 0x5c *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

c

For example:

If ShiftCnt = 1 then,

If ShiftCnt = 3 then,

*Syntax* void Bfx\_RotBitRt\_<TypeMn>u8 (

*Parameters (in)* ShiftCnt Shift count

*Parameters (inout)* Data Pointer to input data

<Type>\* Data, uint8 ShiftCnt

**[SWS\_Bfx\_00086] Definition of API function Bfx\_RotBitRt\_<TypeMn>u8** d

*Description* This function shall rotate data to the right by ShiftCnt. The least significant bit is rotated to the most significant bit location for every single bit shift cycle.

<span id="page-32-0"></span>**8.4.16 Bfx\_RotBitLt**

*Service Name* Bfx\_RotBitLt\_<TypeMn>u8

)

uint8 Data = 1011 0111 (before rotate left)

uint8 Data = 1011 0111 (before rotate left)

<span id="page-32-1"></span>**[SWS\_Bfx\_00098]** dList of implemented functions:c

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

c

For example:

If ShiftCnt = 1 then,

If ShiftCnt = 3 then,

*Syntax* void Bfx\_RotBitLt\_<TypeMn>u8 (

*Parameters (in)* ShiftCnt Shift count

*Parameters (inout)* Data Pointer to input data

<Type>\* Data, uint8 ShiftCnt

**[SWS\_Bfx\_00095] Definition of API function Bfx\_RotBitLt\_<TypeMn>u8** d

*Description* This function shall rotate data to the left by ShiftCnt. The most significant bit is rotated to the least significant bit location for every single bit shift cycle.

Function ID[hex] Function prototype Maximum value of ShiftCnt

33 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

15

31

63

**[SWS\_Bfx\_00101] Definition of API function Bfx\_CopyBit\_<TypeMn>u8<Type**

<span id="page-33-0"></span>**8.4.17 Bfx\_CopyBit**

*Service Name* Bfx\_CopyBit\_<TypeMn>u8<TypeMn>u8

)

*Service ID [hex]* 0x66 to 0x68 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

DestinationData = 10100001b

The DestinationData will have 11100001b

*Syntax* void Bfx\_CopyBit\_<TypeMn>u8<TypeMn>u8 (

<Type> SourceData, uint8 SourcePosition

*Parameters (inout)* DestinationData Pointer to destination data

BFX\_CopyBit\_u8u8u8u8(&DestinationData, 6, 11011010, 1)

<span id="page-33-1"></span>**[SWS\_Bfx\_00108]** dList of implemented functions:c

0X066 void Bfx\_CopyBit\_u8u8u8u8(uint8\*,

0X067 void Bfx\_CopyBit\_u16u8u16u8(uint16\*,

0X068 void Bfx\_CopyBit\_u32u8u32u8(uint32\*,

0x069 void Bfx\_CopyBit\_u64u8u64u8(uint64\*,

position.

<Type>\* DestinationData, uint8 DestinationPosition,

DestinationPosition Destination position SourceData Source data

*Description* This function shall copy a bit from source data from bit position to destination data at bit

Function ID[hex] Function prototype Maximum value for SourcePosition and

34 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

uint8, uint8, uint8)

uint8, uint16, uint8)

uint8, uint32, uint8)

uint8, uint64, uint8)

DestinationPosition

7

15

31

63

SourcePosition Source position

**Mn>u8** d

*Parameters (in)*

For Example:

c

**[SWS\_Bfx\_00110] Definition of API function Bfx\_PutBits\_<TypeMn>u8u8<Type**

<span id="page-34-0"></span>**8.4.18 Bfx\_PutBits**

*Service Name* Bfx\_PutBits\_<TypeMn>u8u8<TypeMn>

)

*Service ID [hex]* 0x70 to 0x72 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

The Data will have 11110110b

0x070 void Bfx\_PutBits\_

0x071 void Bfx\_PutBits\_

0x072 void Bfx\_PutBits\_

0x073 void Bfx\_PutBits\_

*Syntax* void Bfx\_PutBits\_<TypeMn>u8u8<TypeMn> ( <Type>\* Data, uint8 BitStartPn, uint8 BitLn, <Type> Pattern

*Parameters (inout)* Data Pointer to input data

position.

Bfx\_PutBits\_u8u8u8u8(&Data, 1, 3, 00000011b)

<span id="page-34-1"></span>**[SWS\_Bfx\_00112]** dList of implemented functions:c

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

35 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

*Description* This function shall put bits as mentioned in Pattern to the input Data from the specified bit

**Mn>** d

*Parameters (in)*

For Example:

Data = 11110000b

c

**[SWS\_Bfx\_00120] Definition of API function Bfx\_PutBitsMask\_<TypeMn><Type**

*Description* This function shall put all bits defined in Pattern and for which the corresponding Mask bit is set

*Service Name* Bfx\_PutBitsMask\_<TypeMn><TypeMn><TypeMn>

*Parameters (in)* Pattern Pattern to be set

*Parameters (inout)* Data Pointer to input data

to 1 in the input Data.

<span id="page-35-1"></span>**[SWS\_Bfx\_00124]** dList of implemented functions:c

Function ID[hex] Function prototype

0x080 void Bfx\_PutBitsMask\_u8u8u8(uint8\*, uint8, uint8) 0x081 void Bfx\_PutBitsMask\_u16u16u16(uint16\*, uint16, uint16) 0x082 void Bfx\_PutBitsMask\_u32u32u32(uint32\*, uint32, uint32) 0x083 void Bfx\_PutBitsMask\_u64u64u64(uint64\*, uint64, uint64)

36 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

Bfx\_PutBitsMask\_u8u8u8(11100000b, 11001101b, 00001111b)

)

*Service ID [hex]* 0x80 to 0x82 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

results in \*Data = 11101101b

c

For Example:

<Type>\* Data, <Type> Pattern, <Type> Mask

*Syntax* void Bfx\_PutBitsMask\_<TypeMn><TypeMn><TypeMn> (

Mask Mask value

<span id="page-35-0"></span>**8.4.19 Bfx\_PutBitsMask**

**Mn><TypeMn>** d

<span id="page-36-0"></span>**8.4.20 Bfx\_PutBit**

*Service Name* Bfx\_PutBit\_<TypeMn>u8u8

)

*Service ID [hex]* 0x85 to 0x87 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bfx.h

uint8 InputData = 11100111b;

results in InputData = 11110111b

c

For Example:

*Syntax* void Bfx\_PutBit\_<TypeMn>u8u8 (

*Parameters (in)* BitPn Bit position

value.

Bfx\_PutBit\_u8u8u8(&InputData, 4, TRUE);

<span id="page-36-1"></span>**[SWS\_Bfx\_00132]** dList of implemented functions:c

0x085 void Bfx\_PutBit\_u8u8u8(uint8\*, uint8,

0x086 void Bfx\_PutBit\_u16u8u8(uint16\*,

0x087 void Bfx\_PutBit\_u32u8u8(uint32\*,

0x088 void Bfx\_PutBit\_u64u8u8(uint64\*,

boolean)

uint8, boolean)

uint8, boolean)

uint8, boolean)

37 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

*Parameters (inout)* Data Pointer to input data

<Type>\* Data, uint8 BitPn, boolean Status

**[SWS\_Bfx\_00130] Definition of API function Bfx\_PutBit\_<TypeMn>u8u8** d

Status Status value

*Description* This function shall update the bit specified by BitPn of input data as '1' or '0' as per 'Status'

Function ID[hex] Function prototype Maximum value of BitPn

7

15

31

63

<span id="page-37-0"></span>**8.4.21 Bfx\_ShiftBitSat**

*Service ID [hex]* 0x100 *Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (out)* None

*Available via* Bfx.h

**[SWS\_Bfx\_00134]** d

c

*Service Name* Bfx\_ShiftBitSat\_<TypeMn>s8

)

*Description* Arithmetic shift with saturation

amount specified by shift count to left.

leading one bit is shifted out.

bits shifted out are discarded.

dList of Implemented Functions:c

pending on the sign-bit.

<span id="page-37-1"></span>**[SWS\_Bfx\_00135]**

*Parameters (inout)* Data Input value

*Return value* <Type> Shifted and saturated bit pattern.

*Syntax* <Type> Bfx\_ShiftBitSat\_<TypeMn>s8 ( sint8 ShiftCnt, <Type> Data

**[SWS\_Bfx\_91002] Definition of API function Bfx\_ShiftBitSat\_<TypeMn>s8** d

*Parameters (in)* ShiftCnt Shift count (-<MaxShiftRight> ... -1: right, 1 ... <MaxShiftLeft>: left)

If the shift count is greater than or equal to zero, then shift the value in Data by the

For signed data an arithmetic shift is performed. The vacated bits are filled with zeros and the result is saturated if its sign bit differs from the sign bits that are shifted out.

For unsigned data a logical shift is performed. In this case the result is saturated, if the

If the shift count is less than zero, right-shift the value in Data by the absolute value of the shift count. The vacated bits are filled with the sign-bit (the most significant bit) and

Note that a shift right by the word width leaves all zeros or all ones in the result, de-

Example of 32 bit signed integer: The range for shift count is -32 to +31, allowing a shift left up to 31 bit positions and a shift right up to 32 bit positions (a shift right by 32

38 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

bits leaves all zeros or all ones in the result, depending on the sign bit).c

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-11-1) [SRS\\_LIBS\\_00009,](#page-11-12) [SRS\\_LIBS\\_00011](#page-11-13)

Function ID[hex] Function prototype Max Shift Left Max Shift Right

<span id="page-38-2"></span>**[SWS\_Bfx\_91003] Definition of API function Bfx\_CountLeadingOnes\_<TypeMn>**

*Description* Count the number of consecutive ones in Data starting with the most significant bit and return

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-11-1) [SRS\\_LIBS\\_00009,](#page-11-12) [SRS\\_LIBS\\_00011](#page-11-13)

Function ID[hex] Function prototype Maximum return value

39 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

8

16

32

64

0x0F1 Bfx\_ShiftBitSat\_s8s8\_s8 8 8 0X0F2 Bfx\_ShiftBitSat\_u8s8\_u8 8 8 0X0F3 Bfx\_ShiftBitSat\_s16s8\_s16 16 16 0X0F4 Bfx\_ShiftBitSat\_u16s8\_u16 16 16 0X0F5 Bfx\_ShiftBitSat\_s32s8\_s32 31 32 0X0F6 Bfx\_ShiftBitSat\_u32s8\_u32 31 32 0X0F7 Bfx\_ShiftBitSat\_s64s8\_s64 63 64 0X0F8 Bfx\_ShiftBitSat\_u64s8\_u64 63 64

<span id="page-38-0"></span>**8.4.22 Bfx\_CountLeadingOnes**

*Service ID [hex]* 0x101 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

dList of implemented functions:c

<span id="page-38-1"></span>**[SWS\_Bfx\_00137]**

*Service Name* Bfx\_CountLeadingOnes\_<TypeMn>

*Parameters (in)* Data Input data

*Return value* uint8 Bit position

the result.

0xF0 uint8 Bfx\_CountLeadingOnes\_u8

0xF1 uint8 Bfx\_CountLeadingOnes\_u16

0xF2 uint8 Bfx\_CountLeadingOnes\_u32

0xF3 uint8 Bfx\_CountLeadingOnes\_u64

(uint8)

(uint16)

(uint32)

(uint64)

)

*Syntax* uint8 Bfx\_CountLeadingOnes\_<TypeMn> ( <Type> Data

d

c

<span id="page-39-0"></span>**8.4.23 Bfx\_CountLeadingSigns**

*Service Name* Bfx\_CountLeadingSigns\_<TypeMn>

*Parameters (in)* Data Input data

*Return value* uint8 Bit position

0xF4 uint8 Bfx\_CountLeadingSigns\_s8

0xF5 uint8 Bfx\_CountLeadingSigns\_s16

0xF6 uint8 Bfx\_CountLeadingSigns\_s32

0xF7 uint8 Bfx\_CountLeadingSigns\_s64

(sint8)

(sint16)

(sint32)

(sint64)

)

*Service ID [hex]* 0x102 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

dList of implemented functions:c

<span id="page-39-1"></span>**[SWS\_Bfx\_00139]**

*Syntax* uint8 Bfx\_CountLeadingSigns\_<TypeMn> ( <Type> Data

d

c

<span id="page-39-2"></span>**[SWS\_Bfx\_91004] Definition of API function Bfx\_CountLeadingSigns\_<TypeMn>**

*Description* Count the number of consecutive bits which have the same value as most significant bit in Data,

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-11-1) [SRS\\_LIBS\\_00009,](#page-11-12) [SRS\\_LIBS\\_00011](#page-11-13)

Function ID[hex] Function prototype Maximum return value

40 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

sign bits minus one, giving the number of redundant sign bits in Data.

starting with bit at position msb minus one. Put the result in Data. It is the number of leading

8

16

32

64

<span id="page-40-0"></span>**8.4.24 Bfx\_CountLeadingZeros**

*Service Name* Bfx\_CountLeadingZeros\_<TypeMn>

*Parameters (in)* Data Input data

*Return value* uint8 Bit position

the result.

0xF8 uint8 Bfx\_CountLeadingZeros\_u8

0xF9 uint8 Bfx\_CountLeadingZeros\_u16

0xFA uint8 Bfx\_CountLeadingZeros\_u32

0xFB uint8 Bfx\_CountLeadingZeros\_u64

(uint8)

(uint16)

(uint32)

(uint64)

)

*Service ID [hex]* 0x103 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Bfx.h

dList of implemented functions:c

<span id="page-40-1"></span>**[SWS\_Bfx\_00141]**

*Syntax* uint8 Bfx\_CountLeadingZeros\_<TypeMn> ( <Type> Data

d

c

<span id="page-40-2"></span>**[SWS\_Bfx\_91005] Definition of API function Bfx\_CountLeadingZeros\_<TypeMn>**

*Description* Count the number of consecutive zeros in Data starting with the most significant bit and return

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-11-1) [SRS\\_LIBS\\_00009,](#page-11-12) [SRS\\_LIBS\\_00011](#page-11-13)

Function ID[hex] Function prototype Maximum return value

41 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

8

16

32

64

<span id="page-41-0"></span>**8.5 Callback notifications**

<span id="page-41-1"></span>**8.6 Scheduled functions**

<span id="page-41-2"></span>**8.7 Expected interfaces**

<span id="page-41-3"></span>**8.7.1 Mandatory interfaces**

<span id="page-41-4"></span>**8.7.2 Optional interfaces**

<span id="page-41-5"></span>**8.7.3 Configurable interfaces**

42 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

The Bfx library does not have scheduled functions.

None

None

None

None

None

<span id="page-42-0"></span>**8.8 Version API**

<span id="page-42-1"></span>**8.8.1 Bfx\_GetVersionInfo**

*Service ID [hex]* 0xff

*Return value* None

*Available via* Bfx.h

Vendor specific version numbers

c

Module Id

Vendor Id

<span id="page-42-2"></span>**[SWS\_Bfx\_00302]**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Bfx\_GetVersionInfo

*Syntax* void Bfx\_GetVersionInfo (

*Description* Returns the version information of this library.

The version information of a BSW module generally contains:

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-11-14) [SRS\\_BSW\\_00411](#page-11-15)

)

**[SWS\_Bfx\_00301] Definition of API function Bfx\_GetVersionInfo** d

Std\_VersionInfoType\* Versioninfo

*Parameters (out)* Versioninfo Pointer to where to store the version information of this module.

dIf source code for caller and callee of Bfx\_GetVersionInfo is available, the Bfx library should realize Bfx\_GetVersionInfo as a macro defined in the module's header file.c

43 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

Format according [BSW00321]

<span id="page-43-0"></span>**9 Sequence diagrams**

44 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

Not applicable

<span id="page-44-0"></span>**10 Configuration specification**

<span id="page-44-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_LIBS\\_00001](#page-11-16)

<span id="page-44-3"></span>**10.3 Published Information**

SWS\_BSWGeneral.

<span id="page-44-4"></span>**[SWS\_Bfx\_00314]**

configurable.c

Bfx.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-44-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-44-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

dThe Bfx library shall not have any configuration options that may affect the functional behavior of the routines. i.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error shall not be

However, a library vendor is allowed to add specific configuration options concerning

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

45 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

library implementation, e.g. for resources consumption optimization.

intend to leave Chapter [10.1](#page-44-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-44-3) specifies published information of the module Bfx.

<span id="page-44-2"></span>**10.2 Containers and configuration parameters**

<span id="page-45-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

46 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

*Upstream requirements:* [SRS\\_BSW\\_00448](#page-11-17)

<span id="page-45-1"></span>**[SWS\_Bfx\_00999]**

<span id="page-46-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R23-11**

none

none

none

none

<span id="page-46-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-46-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-46-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-46-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-46-7"></span>**B.2.2 Changed Specification Items in R23-11**

[\[SWS\\_Bfx\\_00016\]](#page-19-1) Definition of API function Bfx\_GetBit\_<InTypeMn>u8\_u8

5

47 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

**AUTOSAR R22-11**

**Number Heading**

[\[SWS\\_Bfx\\_00008\]](#page-17-2) [\[SWS\\_Bfx\\_00015\]](#page-18-1)

[\[SWS\\_Bfx\\_00020\]](#page-19-2) [\[SWS\\_Bfx\\_00025\]](#page-21-1)

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-46-1"></span>**B.1 Specification Item History of this document compared to**

<span id="page-46-5"></span>**B.2 Specification Item History of this document compared to**

4

[\[SWS\\_Bfx\\_00046\]](#page-24-2) Definition of API function Bfx\_TstBitMask\_<InTypeMn><InTypeMn>\_u8

[\[SWS\\_Bfx\\_00051\]](#page-26-2) Definition of API function Bfx\_TstBitLnMask\_<InTypeMn><InTypeMn>\_u8

[\[SWS\\_Bfx\\_00056\]](#page-27-2) Definition of API function Bfx\_TstParityEven\_<InTypeMn>\_u8

[\[SWS\\_Bfx\\_91001\]](#page-15-2) Definition of imported datatypes of module Bfx

<span id="page-47-0"></span>**B.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_Bfx\\_91003\]](#page-38-2) Definition of API function Bfx\_CountLeadingOnes\_<TypeMn> [\[SWS\\_Bfx\\_91004\]](#page-39-2) Definition of API function Bfx\_CountLeadingSigns\_<TypeMn> [\[SWS\\_Bfx\\_91005\]](#page-40-2) Definition of API function Bfx\_CountLeadingZeros\_<TypeMn>

**Table B.1: Changed Specification Items in R23-11**

48 of 48 Document ID 399: AUTOSAR\_CP\_SWS\_BFXLibrary

**Number Heading**

[\[SWS\\_Bfx\\_00034\]](#page-22-1) [\[SWS\\_Bfx\\_00038\]](#page-23-1) [\[SWS\\_Bfx\\_00045\]](#page-24-1)

[\[SWS\\_Bfx\\_00050\]](#page-26-1)

[\[SWS\\_Bfx\\_00055\]](#page-26-3)

[\[SWS\\_Bfx\\_00060\]](#page-27-3) [\[SWS\\_Bfx\\_00065\]](#page-28-1) [\[SWS\\_Bfx\\_00069\]](#page-29-1) [\[SWS\\_Bfx\\_00075\]](#page-29-2) [\[SWS\\_Bfx\\_00080\]](#page-30-1) [\[SWS\\_Bfx\\_00090\]](#page-31-1) [\[SWS\\_Bfx\\_00098\]](#page-32-1) [\[SWS\\_Bfx\\_00108\]](#page-33-1) [\[SWS\\_Bfx\\_00112\]](#page-34-1) [\[SWS\\_Bfx\\_00124\]](#page-35-1) [\[SWS\\_Bfx\\_00132\]](#page-36-1) [\[SWS\\_Bfx\\_00135\]](#page-37-1) [\[SWS\\_Bfx\\_00137\]](#page-38-1) [\[SWS\\_Bfx\\_00139\]](#page-39-1) [\[SWS\\_Bfx\\_00141\]](#page-40-1)

none