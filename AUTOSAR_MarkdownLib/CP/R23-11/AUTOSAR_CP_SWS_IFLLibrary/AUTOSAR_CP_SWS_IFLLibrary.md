**Document Title** Specification of Floating Point

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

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

AUTOSAR Release Management

**Document Identification No** 398

Interpolation Routines

• No content changes.

SWS\_Ifl\_91003

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

published

00234, SWS\_Ifl\_00235

00011 and SWS\_Ifl\_00221

• Requirements added SWS\_Ifl\_91000 to

• Requirements added SWS\_Ifl\_00226, SWS\_Ifl\_00228, SWS\_Ifl\_00229, SWS\_ Ifl\_00231, SWS\_Ifl\_00232, SWS\_Ifl\_

• Modified SWS\_Ifl\_00170 , SWS\_Ifl\_

• Chapter 7.1 Error sections updated

• Changed Document Status from Final to

Routines

• Section 2 has been revisited to update

redundant statements in SWS\_Ifl\_00209

Default Error Tracer instead of Development Error tracer

• Updated IFL document to support MISRA 2012 standard. (Removed

which already exist in SWS\_BSW document and SWS\_SRS document)

& SWS\_Ifl\_00224 requirements.

SWS\_Ifx\_00170

1 of Section 8.1

reference in section 3.1

Structure

version

5

2 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

IpoMap function

• Editorial changes

• Updated Record layouts definitions for

• Updated SWS\_Ifl\_00001 for naming convention under Section 5.1, File

• Updated valid range for float32 in Table

function parameters for SWS\_Ifl\_00010, SWS\_Ifl\_00021 & SWS\_Ifl\_00025

• IFL Blueprint modified for the schema

• Corrected array-out-of-bounds for Ifl\_

• Added IFL RecordLayout Blueprint

• The usage of const is updated in

• Serial numbers in Section 3.2

• Updated the correct reference to SRS\_ BSW\_General (SRS\_BSW\_00437) & (SRS\_BSW\_00448) for SWS\_Ifl\_00210

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

Routines

• Corrected the formula for integrated map interpolation and map interpolation

• Corrected array out-of-bounds for curve

• Modified the reference to non-existant

elementCalprmElementPrototype to

• Corrected for 'DependencyOnArtifact'

• Configuration parameter description /

• XXX\_GetVersionInfo routine name

• DPSearch function optimised using

• Removal of normalised functions

Param-eterDataPrototype

sup-ported by library

• Error classification support and defi-nition removed as DET call not

support removed for XXX\_ GetVersionInfo routine.

interpolation

metamodel

corrected.

Administration • Initial Release

3 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

structure pointer

4

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Routines

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Routines

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-16-0) 17

5 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

[8.1 Imported types](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2 Type definitions](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3 Comment about rounding](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4 Comment about routines optimized for target](#page-17-1) . . . . . . . . . . . . . . . 18 [8.5 Interpolation routines definitions](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [8.5.1 Distributed data point search and interpolation](#page-19-0) . . . . . . . . . 20 [8.5.1.1 Data Point Search](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [8.5.1.2 Curve interpolation](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [8.5.1.3 Map interpolation](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.5.1.4 Single point interpolation](#page-23-0) . . . . . . . . . . . . . . . . . 24 [8.5.2 Integrated data point search and interpolation](#page-23-1) . . . . . . . . . 24 [8.5.2.1 Integrated curve interpolation](#page-24-0) . . . . . . . . . . . . . . 25 [8.5.2.2 Integrated map interpolation](#page-25-0) . . . . . . . . . . . . . . . 26 [8.5.2.3 Cuboid 3D interpolation](#page-27-0) . . . . . . . . . . . . . . . . . 28

[7.1 Error Classification](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Development Errors](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Runtime Errors](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 Transient Faults](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4 Production Errors](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.5 Extended Production Errors](#page-13-6) . . . . . . . . . . . . . . . . . . . . 14 [7.2 Error detection](#page-13-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Error notification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Initialization and shutdown](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.5 Using Library API](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.6 Library implementation](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

Routines

[8.5.2.4 Mixed type interpolation of integer curve](#page-28-0) . . . . . . . . 29 [8.5.2.5 Mixed type interpolation of integer map](#page-29-0) . . . . . . . . . 30 [8.5.2.6 Mixed type interpolation of integer 3D Cuboid](#page-30-0) . . . . . 31 [8.5.3 Record layouts for interpolation routines](#page-32-0) . . . . . . . . . . . . . 33 [8.5.3.1 Record layout for map values](#page-32-1) . . . . . . . . . . . . . . 33 [8.5.3.2 Record layout definitions](#page-33-0) . . . . . . . . . . . . . . . . . 34

[8.6 Examples of use of functions](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.7 Version API](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.7.1 Ifl\\_GetVersionInfo](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.8 Callback notifications](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.9 Scheduled routines](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.10 Expected interfaces](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.10.1 Mandatory interfaces](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.10.2 Optional interfaces](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.10.3 Configurable interfaces](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . 36

[9 Sequence diagrams](#page-36-0) 37

[10 Configuration specification](#page-37-0) 38

[A Not applicable requirements](#page-38-0) 39

[B History of Specification Items](#page-39-0) 40

6 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

[R22-11.](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [B.1.1 Added Specification Items in R23-11](#page-39-2) . . . . . . . . . . . . . . . 40 [B.1.2 Changed Specification Items in R23-11](#page-39-3) . . . . . . . . . . . . . 40 [B.1.3 Deleted Specification Items in R23-11](#page-39-4) . . . . . . . . . . . . . . 40

[B.1 Specification Item History of this document compared to AUTOSAR](#page-39-1)

[10.1 Published Information](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2 Configuration option](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

Routines

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Figure 1.1: Layered Architecture**

This specification specifies the functionality, API and the configuration of the AUTOSAR

All routines are re-entrant. They may be used by multiple runnables at the same time.

7 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

library dedicated to interpolation and lookup routines for floating point values.

The interpolation library contains the following routines:

• Distributed data point search and interpolation

• Integrated data point search and interpolation

and below figure shows position of AUTOSAR library in layered architecture.

Routines

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym Description

Mn Mnemonic Lib Library

DET Default Error Tracer ROM Read only memory hex Hexadecimal Rev Revision

in the AUTOSAR glossary, must appear in a local glossary.

IFL Interpolation Floating point Library

Acronyms and abbreviations, which have a local scope and therefore are not contained

f32 Mnemonic for the float32, specified in AUTOSAR\_SWS\_PlatformTypes

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_PlatformTypes

8 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Routines

<span id="page-8-0"></span>**3 Related documentation**

[1] IFL\_RecordLayout\_Blueprint

<https://www.iso.org>

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for IFL Library.

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

AUTOSAR\_MOD\_IFL\_RecordLayout\_Blueprint.arxml

[2] ISO/IEC 9899:1990 Programming Language - C

<span id="page-8-3"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

General], which is also valid for IFL Library.

Routines

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

Routines

<span id="page-10-0"></span>**5 Dependencies to other modules**

**[SWS\_Ifl\_00001]** dThe Ifl module shall provide the following files:

below options and there is no restriction to follow the same.

• 2.2 Group by routine family: eg.: Ifl\_IpoMap.c

• 2.3 Group by method family: eg.: Ifl\_Ipo.c etc.

• C files, Ifl\_<name>.c used to implement the library. All C files shall be prefixed

Implementation & grouping of routines with respect to C files is recommended as per

Option 3 : <Name> can be removed so that single C file shall contain all Ifl functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

11 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

• 2.1 Group by object family: eg.:Ifl\_IpoCur.c, Ifl\_DPSearch.c

• 2.4 Group by other methods: (individual grouping allowed)

<span id="page-10-1"></span>**5.1 File structure**

with 'Ifl\_'.

eg.: Ifl.c.

options.c*()*

eg.: Ifl\_IntIpoMap\_f32f32\_f32.c etc.

Routines

[\[SWS\\_Ifl\\_00215\]](#page-34-5)

[\[SWS\\_Ifl\\_00209\]](#page-15-1)

[\[SWS\\_Ifl\\_00212\]](#page-15-2)

[\[SWS\\_Ifl\\_00213\]](#page-15-3)

[\[SWS\\_Ifl\\_00215\]](#page-34-5)

[\[SWS\\_Ifl\\_00215\]](#page-34-5)

[\[SWS\\_Ifl\\_00211\]](#page-15-4)

[\[SWS\\_Ifl\\_00214\]](#page-37-3)

[\[SWS\\_Ifl\\_00212\]](#page-15-2)

[\[SWS\\_Ifl\\_00214\]](#page-37-3)

[\[SWS\\_Ifl\\_00214\]](#page-37-3)

[\[SWS\\_Ifl\\_00216\]](#page-34-6)

[\[SWS\\_Ifl\\_00210\]](#page-15-5)

[\[SWS\\_Ifl\\_00224\]](#page-38-1)

[\[SWS\\_Ifl\\_00218\]](#page-37-4)

[\[SWS\\_Ifl\\_00200\]](#page-14-3)

[\[SWS\\_Ifl\\_00201\]](#page-14-4)

5

12 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

[\[SWS\\_Ifl\\_00215\]](#page-34-5) [\[SWS\\_Ifl\\_00216\]](#page-34-6)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-10"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-11-3"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

types

<span id="page-11-11"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-11-12"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-11-5"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-11-15"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-11-7"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-11-16"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-11-14"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-11-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-11-13"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-11-4"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-11-18"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-11-17"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

configurable

<span id="page-11-1"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-11-2"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

implementation

identification

<span id="page-11-8"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

independent

<span id="page-11-6"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

**Requirement Description Satisfied by**

C 2012 Standard.

version and identification information

language shall conform to the MISRA

Modules shall use only AUTOSAR data types instead of native C data

shall be compiler and platform

Module file shall provide version numbers in the header file

Basic Software Modules shall be enumerated according specific rules

constants shall be placed and organized in a standard type header

provide a readable module vendor

module identifier in the header file and in the module XML description

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

possibility to define RAM segments which are not to be initialized during

requirements from other modules

all BSW modules and application

library functions shall not be

Routines

[\[SWS\\_Ifl\\_91000\]](#page-27-1) [\[SWS\\_Ifl\\_91001\]](#page-28-1) [\[SWS\\_Ifl\\_91002\]](#page-29-1)

[\[SWS\\_Ifl\\_91000\]](#page-27-1) [\[SWS\\_Ifl\\_91001\]](#page-28-1) [\[SWS\\_Ifl\\_91002\]](#page-29-1)

[\[SWS\\_Ifl\\_91003\]](#page-30-1)

[\[SWS\\_Ifl\\_91003\]](#page-30-1)

[\[SWS\\_Ifl\\_91003\]](#page-30-1)

[\[SWS\\_Ifl\\_00206\]](#page-15-6)

[\[SWS\\_Ifl\\_00208\]](#page-15-8)

[\[SWS\\_Ifl\\_00217\]](#page-14-5) [\[SWS\\_Ifl\\_00219\]](#page-13-8)

4

<span id="page-12-5"></span>**[SRS\_LIBS\_00009]** All library functions shall be re-entrant [\[SWS\\_Ifl\\_91000\]](#page-27-1) [\[SWS\\_Ifl\\_91001\]](#page-28-1) [\[SWS\\_Ifl\\_91002\]](#page-29-1)

**Table 6.1: RequirementsTracing**

13 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

**Requirement Description Satisfied by**

file with its public interface

shall start with "Library short name\_"

check at runtime of the value of input parameters, shall be listed in SWS

microcontroller so that the library code is shared between all callers

<span id="page-12-2"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_Ifl\\_00207\]](#page-15-7)

<span id="page-12-4"></span>**[SRS\_LIBS\_00005]** Each library shall provide one header

<span id="page-12-6"></span>**[SRS\_LIBS\_00011]** All function names and type names

<span id="page-12-0"></span>**[SRS\_LIBS\_00013]** The error cases, resulting in the

<span id="page-12-1"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-12-3"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

Routines

<span id="page-13-0"></span>**7 Functional specification**

**[SWS\_Ifl\_00223]** dSection 7.1 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-13-8"></span>**[SWS\_Ifl\_00219]** dError detection: Function should check at runtime (both in production and development code) the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the function specification. All the error cases shall be listed in SWS and the

14 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

<span id="page-13-1"></span>**7.1 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-13-2"></span>**7.1.1 Development Errors**

<span id="page-13-3"></span>**7.1.2 Runtime Errors**

<span id="page-13-4"></span>**7.1.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-13-5"></span>**7.1.4 Production Errors**

<span id="page-13-7"></span>**7.2 Error detection**

There are no production errors.

<span id="page-13-6"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

occur in BSW modules.c*()*

Routines

function should return a specified value (in SWS) that is not configurable. This value is

If values passed to the routines are not valid and out of the function specification, then

<span id="page-14-5"></span>**[SWS\_Ifl\_00217]** dThe functions shall not call the DET for error notification.c*[\(SRS\\_-](#page-12-0)*

<span id="page-14-3"></span>**[SWS\_Ifl\_00200]** dIfl library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM,

<span id="page-14-4"></span>**[SWS\_Ifl\_00201]** dIfl library shall not require a shutdown operation phase.c*[\(SRS\\_-](#page-11-2)*

Ifl API can be directly called from BSW modules or SWC. No port definition is required.

The statement 'Ifl.h' shall be placed by the developer or an application code generator

Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the BSW/SWC

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where they

15 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

dependant of the function and the error case so it is determined case by case.

or a negative number of samples of an axis distribution is passed to a routine.

such error are not detected.c*[\(SRS\\_LIBS\\_00013\)](#page-12-0)*

E.g. If passed value > 32 for a bit-position

<span id="page-14-1"></span>**7.4 Initialization and shutdown**

thus the library shall be ready.c*[\(SRS\\_LIBS\\_00002\)](#page-11-1)*

<span id="page-14-0"></span>**7.3 Error notification**

<span id="page-14-2"></span>**7.5 Using Library API**

but not by the RTE generator

It is a pure function call.

*[LIBS\\_00013\)](#page-12-0)*

*[LIBS\\_00003\)](#page-11-2)*

template.

are integrated.

Routines

<span id="page-15-6"></span>**[SWS\_Ifl\_00206]** dThe Ifl library shall be implemented in a way that the code can be

<span id="page-15-7"></span>**[SWS\_Ifl\_00207]** dUsage of macros should be avoided. The function should be declared as function or inline function. Macro #define should not be used.c*[\(SRS\\_LIBS\\_-](#page-12-2)*

<span id="page-15-8"></span>**[SWS\_Ifl\_00208]** dA library function can call other library functions because all library functions shall be re-entrant. A library function shall not call any BSW modules func-

<span id="page-15-1"></span>**[SWS\_Ifl\_00209]** dThe library, written in C programming language, should conform to

<span id="page-15-5"></span>**[SWS\_Ifl\_00210]** dEach AUTOSAR library Module implementation <library>\*.c and

<library>\*.h shall map their code to memory sections using the AUTOSAR memory

<span id="page-15-4"></span>**[SWS\_Ifl\_00211]** dEach AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the header

<span id="page-15-2"></span>**[SWS\_Ifl\_00212]** dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified

<span id="page-15-3"></span>**[SWS\_Ifl\_00213]** dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be compliant

**[SWS\_Ifl\_00220]** dIf input value is less than first distribution entry then first value of the distribution array shall be returned or used in the interpolation routines. If input value is greater than last distribution entry then last value of the distribution array shall be

**[SWS\_Ifl\_00221]** dAxis distribution passed to Ifx routines shall have normal monotony

16 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

to be compliant only with a platform.c*[\(SRS\\_BSW\\_00304,](#page-11-6) [SRS\\_BSW\\_00378\)](#page-11-7)*

only with a platform. eg. #pragma, typeof etc.c*[\(SRS\\_BSW\\_00306\)](#page-11-8)*

shared among callers in different memory partitions.c*[\(SRS\\_LIBS\\_00015\)](#page-12-1)*

Please refer to SWS\_BSW\_00115 for more details.c*[\(SRS\\_BSW\\_00007\)](#page-11-3)*

<span id="page-15-0"></span>**7.6 Library implementation**

tions, e.g. the DET.c*[\(SRS\\_LIBS\\_00018\)](#page-12-3)*

mapping mechanism.c*[\(SRS\\_BSW\\_00437\)](#page-11-4)*

returned or used in the interpolation routines.c*()*

file Std\_Types.h.c*[\(SRS\\_BSW\\_00348\)](#page-11-5)*

the MISRA C Standard.

sequence.c*()*

*[00017\)](#page-12-2)*

Routines

<span id="page-16-0"></span>**8 API specification**

**Module file Imported Type**

In this chapter, all types included from the following modules are listed:

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus in order to improve the portability of the software these types are defined in Platform\_Types.h [AUTOSAR\_SWS\_PlatformTypes]. The following mnemonic are used in

Std\_Types.h sint8, uint8, sint16, uint16, sint32, uint32, float32

the integer types will vary between implementations.

**Size Platform Type Mnemonic Range**

unsigned 8-Bit uint8 u8 [ 0, 255 ] unsigned 16-Bit uint16 u16 [ 0, 65535 ] unsigned 32-Bit uint32 u32 [ 0, 4294967295 ]

As a convention in the rest of the document:

(using <InTypeMn1> or <OutType>).

Type Mnemonic for Input )

<span id="page-16-2"></span>**8.2 Type definitions**

Structure definition:

unsigned 8-Bit boolean NA [ TRUE, FALSE ] signed 8-Bit sint8 s8 [ -128, 127 ] signed 16-Bit sint16 s16 [ -32768, 32767 ]

signed 32-Bit sint32 s32 [ -2147483648, 2147483647 ]

32-Bit float32 f32 [-3.4028235E38, 3.4028235E38]

**Table 8.1: Mnemonic for Base Types**

• mnemonics will be used in the name of the routines (using <InType> that means

• The real type will be used in the description of the prototypes of the routines

17 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

<span id="page-16-1"></span>**8.1 Imported types**

the library routine names.

Routines

<span id="page-17-3"></span>**[SWS\_Ifl\_00005] Definition of datatype Ifl\_DPResultF32\_Type** d

*Comment* Data point index

*Comment* Data point ratio

the user directly. Only Ifl routines shall have access to this structure.c*()*

<span id="page-17-1"></span>**8.4 Comment about routines optimized for target**

The routines described in this library may be realized as regular routines or inline functions. For ROM optimization purposes, it is recommended that the c routines be real-

• Some routines can be replaced by another routine using integer promotion.

• Some routines can be replaced by the combination of a limiting routine and a

18 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

ized as individual source files so they may be linked in on an as-needed basis.

For example, depending on the target, two types of optimization can be done:

**[SWS\_Ifl\_00006]** dIfl\_DPResultF32\_Type structure shall not be read/write/modified by

*Type* uint32

*Type* float32

*Description* Structure used for data point search for index and ratio

*Name* Ifl\_DPResultF32\_Type

<span id="page-17-2"></span>Index

Ratio

<span id="page-17-0"></span>**8.3 Comment about rounding**

Two types of rounding can be applied:

Results are 'rounded off', it means:

• 0 <= X < 0.5 rounded to 0

• 0.5 <= X < 1 rounded to 1

• -0.5 < X <= 0 rounded to 0

• -1 < X <= -0.5 rounded to -1

Results are rounded towards zero.

• 0 <= X < 1 rounded to 0

• -1 < X <= 0 rounded to 0

routine with a different signature.

*Kind* Structure

*Available via* Ifl.h

*Elements*

c*()*

Routines

<span id="page-18-0"></span>**8.5 Interpolation routines definitions**

where: X is the input value

x0 = data point before X

x1 = data point after X

y0 = value at x0

y1 = value at x1

shown below.

{ uint32 N = 5;

} Curve\_f32;

struct

one array for all elements :

one structure for all elements :

float32 X[] ={0.0,10.0,26.0,36.0,64.0};

float32 Y[] ={1.0,12.0,17.0,11.0,6.0};

Interpolation between two given points is calculated as shown below.

**Figure 8.1**

**Figure 8.2: Linear interpolation**

Data point arrays can be grouped as one array or one structure for all elements as

19 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

float32 Curve\_f32 []={5,0.0,10.0,26.0,36.0,64.0,1.0,12.0,17.0,11.0,6.0};

Routines

Interpolation routines accepts arguments separately to support above scenarios. Rou-

In this interpolation method data point search (e.g. index and ratio) is calculated using routine Ifl\_DPSearch\_f32 which returns result structure Ifl\_DPResultF32\_Type. It contains index and ratio information. This result can be used by curve interpolation and

tine call example is given below for array and structure grouping respectively.

float32 Ifl\_IntIpoCur\_f32\_f32 (15, Curve\_f32[0], &Curve\_f32[1], &Curve\_f32[6]);

float32 Ifl\_IntIpoCur\_f32\_f32 (15, Curve\_f32.N, &Curve\_f32.X, &Curve\_f32.Y);

Interpolation can be calculated in two ways as shown below:

<span id="page-19-0"></span>**8.5.1 Distributed data point search and interpolation**

**[SWS\_Ifl\_00010] Definition of API function Ifl\_DPSearch\_f32** d

const float32\* X\_array

Xin Input value

*Parameters (out)* dpResult Pointer to the result structure

N Number of samples

X\_array Pointer to distribution array

5

20 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

float32 Xin, uint32 N,

[Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResult,

1. Distributed data point search and interpolation

2. Integrated data point search and interpolation

where, number of samples = 5

X axis distribution = 0.0 to 64.0

Y axis distribution = 1.0 to 6.0

Example :

map interpolation.

<span id="page-19-1"></span>**8.5.1.1 Data Point Search**

*Service ID [hex]* 0x001 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Parameters (in)*

*Service Name* Ifl\_DPSearch\_f32

*Syntax* void Ifl\_DPSearch\_f32 (

)

Routines

4 *Description* This routine searches the position of input Xin within the given distribution array X\_array, and

**[SWS\_Ifl\_00011]** dReturned Index shall be the lowest index for which (X\_array[index]

If (X\_array[0] <=Xin <= X\_array[N-1]), then returned Index shall be the lowest index.

dpResult ->Ratio = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])c*()*

dpResult->Index=indexdpResult->Ratio=(Xin-X\_array[index]) / (X\_array[index + 1] - X\_

**[SWS\_Ifl\_00012]** dIf the input value matches with one of the distribution array values,

**[SWS\_Ifl\_00013]** dIf (Xin < X\_array[0]), then return first index of an array and ratio =

**[SWS\_Ifl\_00014]** dIf (Xin > X\_array[N-1]), then return last index of an array and ratio =

**[SWS\_Ifl\_00016]** dIf X\_array[Index+1] == X\_array[Index], then the Ratio shall be zero.

21 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

returns index and ratio necessary for interpolation.

*Available via* Ifl.h

< Xin < X\_array[index + 1]).

If Xin = 20.0 then

then

0.0

0.0

dpResult ->Index = 1

array[index]) dpResult ->Index = index

return respective index and ratio as 0.0.

dpResult ->Index = index (Index of the set point)

**[SWS\_Ifl\_00015]** dThe minimum value of N shall be 1c*()*

If Input Xin == X\_array[index], then

dpResult ->Ratio = 0.0c*()*

dpResult ->Index = 0

dpResult ->Ratio = 0.0c*()*

dpResult ->Index = N - 1

dpResult ->Ratio = 0.0c*()*

dpResult->Ratio = 0.0c*()*

For a given array float32 X[] ={0.0,10.0,26.0,36.0,64.0};

dpResult ->Ratio = (20.0 - 10.0) / (26.0 - 10.0) = 0.625

c*()*

Routines

**[SWS\_Ifl\_00017]** dThis routine returns index and ratio through the structure of type Ifl\_

[const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResult,

Val\_array Pointer to the result distribution array

*Description* Based on searched index and ratio information, this routine calculates and returns interpolation

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* dpResult->Ratioc

**[SWS\_Ifl\_00180]** dDo not call this routine until you have searched the axis using the Ifl\_DPSearch routine. Only then it is ensured that the search result (Ifl\_DPResultF32\_

22 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

<span id="page-21-1"></span>**[SWS\_Ifl\_00021] Definition of API function Ifl\_IpoCur\_f32** d

*Parameters (in)* dpResult Data point search result

*Return value* float32 Result of the Interpolation

Type) contains valid data and is not used uninitialized.c*()*

for curve.

**[SWS\_Ifl\_00022]** dindex = dPResult->Index

const float32\* Val\_array

DPResultF32\_Typec*()*

<span id="page-21-0"></span>**8.5.1.2 Curve interpolation**

*Service Name* Ifl\_IpoCur\_f32

*Service ID [hex]* 0x004 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

if dPResult->Ratio == 0.0

Result = Val\_array[index]

c*()*

else

*()*

*Syntax* float32 Ifl\_IpoCur\_f32 (

)

Routines

<span id="page-22-0"></span>**8.5.1.3 Map interpolation**

*Service ID [hex]* 0x005 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

if (dpResultX->Ratio == 0)

if (dpResultY->Ratio == 0)

if (dpResultY->Ratio == 0)

LowerX = Val\_array [BaseIndex]

UpperX = Val\_array [BaseIndex + num\_value]

Result = Val\_array [BaseIndex]

LowerY = Val\_array [BaseIndex]

UpperY = Val\_array [BaseIndex + 1]

*Parameters (in)*

c*()*

map.

else

else

*Service Name* Ifl\_IpoMap\_f32

*Syntax* float32 Ifl\_IpoMap\_f32 (

)

<span id="page-22-1"></span>**[SWS\_Ifl\_00025] Definition of API function Ifl\_IpoMap\_f32** d

uint32 num\_value, const float32\* Val\_array

*Return value* float32 Result of the Interpolation

BaseIndex = dpResultX->Index \* num\_value + dpResultY->Index

Result = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

[const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultX, [const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultY,

dpResultX Data point search result for x axis dpResultY Data point search result for y axis

Val\_array Pointer to result distribution array

*Description* Based on searched indices and ratios information using the Ifl\_DPSearch\_f32 routine, this routine calculates and returns the interpolation result for map.

**[SWS\_Ifl\_00026]** dBased on searched indices and ratios information using the Ifl\_ DPSearch\_f32 routine, this routine calculates and returns the interpolation result for

23 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

num\_value Number of y axis points

Routines

else

LowerY = Val\_array [BaseIndex]

UpperY = Val\_array [BaseIndex + 1]

<span id="page-23-0"></span>**8.5.1.4 Single point interpolation**

*Service Name* Ifl\_Interpolate\_f32

*Service ID [hex]* 0x006 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

*Parameters (in)*

c*()*

*Syntax* float32 Ifl\_Interpolate\_f32 (

*Return value* float32 Iterpolated value

**[SWS\_Ifl\_00031]** dResult = Value1 + (Coef \* (Value2 - Value1))c*()*

<span id="page-23-1"></span>**8.5.2 Integrated data point search and interpolation**

equation.

ratio) and interpolation for curve, map.

)

LowerY = Val\_array [BaseIndex + num\_value]

UpperY = Val\_array [BaseIndex + num\_value + 1]

LowerX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

UpperX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratioc*()*

<span id="page-23-2"></span>**[SWS\_Ifl\_00030] Definition of API function Ifl\_Interpolate\_f32** d

float32 Value1, float32 Value2, float32 Coef

Type) contains valid data and is not used uninitialized.c*()*

**[SWS\_Ifl\_00181]** dDo not call this routine until you have searched the axis using the Ifl\_DPSearch routine. Only then it is ensured that the search result (Ifl\_DPResultF32\_

> Value1 First value to be used in the interpolation. Value2 Second value to be used in the interpolation.

Coef Interpolation coefficient.

*Description* Returns the result of the linear interpolation (Result), determined according to the following

In this method of interpolation, single routine does data point search (e.g. Index and

24 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Routines

<span id="page-24-0"></span>**8.5.2.1 Integrated curve interpolation**

)

*Syntax* float32 Ifl\_IntIpoCur\_f32\_f32 (

float32 X\_in, uint32 N,

*Return value* float32 Result of the Interpolation

*Service Name* Ifl\_IntIpoCur\_f32\_f32

*Service ID [hex]* 0x010 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

If (Xin == X\_array[index]),

Result = Val\_array[0]c*()*

Result = Val\_array[N-1]c*()*

Result = Val\_array[index]c*()*

**[SWS\_Ifl\_00038]** dIf Xin < X\_array[0], then

**[SWS\_Ifl\_00039]** dIf Xin > X\_array[N-1], then

**[SWS\_Ifl\_00040]** dThe minimum value of N shall be 1c*()*

X\_array[index+1])

*Parameters (in)*

c*()*

<span id="page-24-1"></span>**[SWS\_Ifl\_00035] Definition of API function Ifl\_IntIpoCur\_f32\_f32** d

const float32\* X\_array, const float32\* Val\_array

X\_in Input value

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index])\*RatioXc*()*

then result will be the respective Y array element indicated by the index.

N Number of samples X\_array Pointer to X distribution

Val\_array Pointer to Y values

*Description* This routine calculates interpolation of a curve at position Xin using below equa-tion.

**[SWS\_Ifl\_00036]** dindex = minimum value of integer index if (X\_array[index] < Xin <

**[SWS\_Ifl\_00037]** dIf the input value matches with one of the distribution array values,

25 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Routines

<span id="page-25-0"></span>**8.5.2.2 Integrated map interpolation**

*Service Name* Ifl\_IntIpoMap\_f32f32\_f32

)

*Service ID [hex]* 0x011 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

BaseIndex = IndexX \* Ny + indexY

UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + Ny]

UpperY = Val\_array [BaseIndex + Ny + 1]

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioXc*()*

LowerY = Val\_array [BaseIndex]

array[indexX+1])

c*()*

*Parameters (in)*

*Syntax* float32 Ifl\_IntIpoMap\_f32f32\_f32 ( float32 Xin, float32 Yin, uint32 Nx, uint32 Ny,

<span id="page-25-1"></span>**[SWS\_Ifl\_00041] Definition of API function Ifl\_IntIpoMap\_f32f32\_f32** d

Xin Input value for X axis Yin Input value for Y axis Nx Number of X axis intervals Ny Number of Y axis intervals

X\_array Pointer to the X axis distribution array Y\_array Pointer to the Y axis distribution array

*Description* This routine calculates Interpolation of a map at position X and Y using below equations.

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

**[SWS\_Ifl\_00042]** dindexX = minimum value of index if (X\_array[indexX] < Xin < X\_

26 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Val\_array Pointer to the result axis distribution array

const float32\* X\_array, const float32\* Y\_array, const float32\* Val\_array

*Return value* float32 Result of the Map Interpolation

Routines

**[SWS\_Ifl\_00043]** dIf (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

**[SWS\_Ifl\_00044]** dIf (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex]) \*

27 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

**[SWS\_Ifl\_00045]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

ray[indexY+1])

ray[indexX+1])

Result = Val\_array [BaseIndex]c*()*

**[SWS\_Ifl\_00046]** dIf Xin < X\_array[0], then

**[SWS\_Ifl\_00047]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifl\_00048]** dIf Yin < Y\_array[0], then

**[SWS\_Ifl\_00049]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifl\_00050]** dThe minimum value of N shall be 1c*()*

RatioYc*()*

RatioXc*()*

indexX = 0,

RatioX = 0.0c*()*

indexX = Nx - 1,

RatioX = 0.0c*()*

RatioY = 0.0c*()*

indexY = Ny - 1,

RatioY = 0.0c*()*

indexY = 0,

Routines

<span id="page-27-0"></span>**8.5.2.3 Cuboid 3D interpolation**

*Service Name* Ifl\_IpoCub\_f32

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

**[SWS\_Ifl\_00226]** dc*()*

Implementation:

neighbouring X/Y Maps.

num\_slice = num\_x \* num\_y

if(dpResultZ->Ratio==0.0)

dpResultZ->Index])

sultZ ->Index])

else

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* float32 Ifl\_IpoCub\_f32 (

)

<span id="page-27-1"></span>**[SWS\_Ifl\_91000] Definition of API function Ifl\_IpoCub\_f32** d

uint16 num\_x, uint16 num\_y,

*Return value* float32 Result of the interpolation

c*[\(SRS\\_LIBS\\_00005,](#page-12-4) [SRS\\_LIBS\\_00009,](#page-12-5) [SRS\\_LIBS\\_00011\)](#page-12-6)*

const float32\* Val\_array

[const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultX, [const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultY, [const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultZ,

dpResultX Data point search result for X axis dpResultY Data point search result for Y axis dpResultZ Data point search result for Z axis

Val\_array Pointer to the result axis distribution array

*Description* Based on searched indices and ratios information using the relevant Ifl\_DPSearch\_f32 routine, this routine calculates and returns the interpolation result for a 3D cuboid.

Based on searched indices and ratios information using the Ifl\_DPSearch\_f32 routine,

The axis order memory representation is [z][x][y]. This is the column-major orientation

Linear interpolation along x-axis between the result of two 2D interpolations between

Result=Ifl\_IpoMap\_f32 (dpResultX, dpResultY, num\_y, Val\_array[num\_slice \*

LowerXY=Ifl\_IpoMap\_f32 (dpResultX, dpResultY, num\_y, Val\_array[num\_slice \* dpRe-

28 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

COLUMN\_DIR from ASAM standard. The first axis z specifies the selected slice.

this routine calculates and returns the interpolation result for 3D cuboids.

num\_x Number of X axis points num\_y Number of Y axis points Routines

UpperXY=Ifl\_IpoMap\_f32 (dpResultX, dpResultY, num\_y, Val\_array[num\_slice \* dpRe-

Result=Ifl\_Interpolate\_f32 (LowerXY, UpperXY, dpResultZ->Ratio)

<span id="page-28-1"></span>**[SWS\_Ifl\_91001] Definition of API function Ifl\_IpoCur\_<InTypeMn>\_f32** d

[const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResult,

Val\_array Pointer to the result axis distribution array

*Description* Based on searched indices and ratios information using the relevant Ifl\_DPSearch\_f32 routine, this routine calculates and returns the interpolation result for a curve.

Result=Val\_array[index] + (Val\_array[index + 1]- Val\_array[index]) \* dpResult->Ratio

0x013 float32 Ifl\_IpoCur\_u8\_f32 ( const Ifl\_DPResultF32\_Type\*

0x014 float32 Ifl\_IpoCur\_u16\_f32 ( const Ifl\_DPResultF32\_Type\*

0x015 float32 Ifl\_IpoCur\_s8\_f32 ( const Ifl\_DPResultF32\_Type\*

0x016 float32 Ifl\_IpoCur\_s16\_f32 ( const Ifl\_DPResultF32\_Type\*

29 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

dpResult, const uint8\* Val\_array)

dpResult, const uint16\* Val\_array)

dpResult, const sint8\* Val\_array)

dpResult, const sint16\* Val\_array)

const <InType>\* Val\_array

<span id="page-28-0"></span>**8.5.2.4 Mixed type interpolation of integer curve**

*Syntax* float32 Ifl\_IpoCur\_<InTypeMn>\_f32 (

*Parameters (in)* dpResult Data point search result

*Return value* float32 Result of the interpolation

c*[\(SRS\\_LIBS\\_00005,](#page-12-4) [SRS\\_LIBS\\_00009,](#page-12-5) [SRS\\_LIBS\\_00011\)](#page-12-6)*

**[SWS\_Ifl\_00229]** dc*()* Here is the list of implemented routines:

Routine ID[hex] Routine prototype

*Service Name* Ifl\_IpoCur\_<InTypeMn>\_f32

)

*Service ID [hex]* 0x13 to 0x16 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

**[SWS\_Ifl\_00228]** dc*()*

index=dpResult->Index

if dpResult->Ratio==0.0

Result=Val\_array[index]

else

sultZ ->Index + 1])

Routines

<span id="page-29-0"></span>**8.5.2.5 Mixed type interpolation of integer map**

*Syntax* float32 Ifl\_IpoMap\_<InTypeMn>\_f32 (

uint32 num\_value,

*Return value* float32 Result of the interpolation

c*[\(SRS\\_LIBS\\_00005,](#page-12-4) [SRS\\_LIBS\\_00009,](#page-12-5) [SRS\\_LIBS\\_00011\)](#page-12-6)*

this routine calculates and returns the interpolation result for map.

BaseIndex = dpResultX->Index \* num\_value + dpResultY->Index

Result = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

const <InType>\* Val\_array

*Service Name* Ifl\_IpoMap\_<InTypeMn>\_f32

)

*Service ID [hex]* 0x18 to 0x1b *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

**[SWS\_Ifl\_00231]** dc*()*

if (dpResultX->Ratio == 0.0)

if (dpResultY->Ratio == 0.0)

else

else

Result = Val\_array [BaseIndex]

LowerY = Val\_array [BaseIndex]

if (dpResultY->Ratio == 0.0)

LowerX = Val\_array [BaseIndex]

UpperX = Val\_array [BaseIndex + num\_value]

UpperY = Val\_array [BaseIndex + 1]

*Parameters (in)*

<span id="page-29-1"></span>**[SWS\_Ifl\_91002] Definition of API function Ifl\_IpoMap\_<InTypeMn>\_f32** d

[const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultX, [const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultY,

dpResultX Data point search result for X axis dpResultY Data point search result for Y axis

*Description* Based on searched indices and ratios information using the relevant Ifl\_DPSearch\_f32 routine, this routine calculates and returns the interpolation result for a map.

Based on searched indices and ratios information using the Ifl\_DPSearch\_f32 routine,

30 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Val\_array Pointer to the result axis distribution array

num\_value Number of Y axis points

Routines

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, uint32

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, uint32

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, uint32

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, uint32

num\_value, const uint8\* Val\_array)

num\_value, const uint16\* Val\_array)

num\_value, const sint8\* Val\_array)

num\_value, const sint16\* Val\_array)

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

LowerX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

UpperX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

Routine ID[hex] Routine prototype

<span id="page-30-0"></span>**8.5.2.6 Mixed type interpolation of integer 3D Cuboid**

*Syntax* float32 Ifl\_IpoCub\_<InTypeMn>\_f32 (

uint16 num\_x, uint16 num\_y,

const <InType>\* Val\_array

*Service Name* Ifl\_IpoCub\_<InTypeMn>\_f32

)

*Service ID [hex]* 0x1C to 0x1F *Sync/Async* Synchronous *Reentrancy* Reentrant

0x018 float32 Ifl\_IpoMap\_u8\_f32 ( const Ifl\_DPResultF32\_Type\*

0x019 float32 Ifl\_IpoMap\_u16\_f32 ( const Ifl\_DPResultF32\_Type\*

0x01A float32 Ifl\_IpoMap\_s8\_f32 (const Ifl\_DPResultF32\_Type\*

0x01B float32 Ifl\_IpoMap\_s16\_f32 (const Ifl\_DPResultF32\_Type\*

<span id="page-30-1"></span>**[SWS\_Ifl\_91003] Definition of API function Ifl\_IpoCub\_<InTypeMn>\_f32** d

[const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultX, [const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultY, [const Ifl\\_DPResultF32\\_Type\\*](#page-17-2) dpResultZ,

5

31 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

LowerY = Val\_array [BaseIndex]

UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + num\_value]

Here is the list of implemented routines.

**[SWS\_Ifl\_00232]** dc*()*

UpperY = Val\_array [BaseIndex + num\_value + 1]

else

Routines

4 dpResultX Data point search result for X axis dpResultY Data point search result for Y axis dpResultZ Data point search result for Z axis

Val\_array Pointer to the result axis distribution array

*Description* Based on searched indices and ratios information using the relevant Ifl\_DPSearch\_f32 routine, this routine calculates and returns the interpolation result for a 3D cuboid.

Based on searched indices and ratios information using the Ifl\_DPSearch\_f32 routine,

The axis order memory representation is [z][x][y]. This is the column-major orientation COLUMN\_DIR from the ASAM standard. The first axis z specifies the selected slice.

Linear interpolation along x-axis between the result of two 2D interpolations between

Result = Ifl\_IpoMap\_<InTypeMn>\_f32 (dpResultX, dpResultY, num\_y, Val\_array[num\_

LowerXY = Ifl\_IpoMap\_<InTypeMn>\_f32 (dpResultX, dpResultY, num\_y, Val\_ar-

UpperXY = Ifl\_IpoMap\_<InTypeMn>\_f32 (dpResultX, dpResultY, num\_y, Val\_ar-

32 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Result = Ifl\_Interpolate\_f32 (LowerXY, UpperXY, dpResultZ->Ratio)

this routine calculates and returns the interpolation result for 3D cuboids.

num\_x Number of X axis points num\_y Number of Y axis points

*Return value* float32 Result of the interpolation

c*[\(SRS\\_LIBS\\_00005,](#page-12-4) [SRS\\_LIBS\\_00009,](#page-12-5) [SRS\\_LIBS\\_00011\)](#page-12-6)*

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifl.h

**[SWS\_Ifl\_00234]** dc*()*

Implementation:

neighboring X/Y Maps.

num\_slice = num\_x\*num\_y

if (dpResultZ->Ratio == 0.0)

ray[num\_slice\*dpResultZ->Index])

ray[num\_slice\*dpResultZ->Index + 1])

Here is the list of implemented routines.

slice\*dpResultZ->Index])

**[SWS\_Ifl\_00235]** dc*()*

else

Routines

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, const Ifl\_DPResultF32\_Type\* dpResultZ, uint16 num\_x, uint16

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, const Ifl\_DPResultF32\_Type\* dpResultZ, uint16 num\_x, uint16

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, const Ifl\_DPResultF32\_Type\* dpResultZ, uint16 num\_x, uint16

dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY, const Ifl\_DPResultF32\_Type\* dpResultZ, uint16 num\_x, uint16

num\_y, const uint8\* Val\_array)

num\_y, const uint16\* Val\_array)

num\_y, const sint8\* Val\_array)

num\_y, const sint16\* Val\_array)

Routine ID[hex] Routine prototype

<span id="page-32-0"></span>**8.5.3 Record layouts for interpolation routines**

of record layouts it is possible to specify complex objects.

<span id="page-32-1"></span>**8.5.3.1 Record layout for map values**

the usage of the inputs. See section 8.4.2.

COLUMN\_DIR order.

found in ASAM standard.

Example for cuboids order:

Example: cub = [1 2 3 4 5 6 7 8]

COLUMN\_DIR order [z][x][y]:

2x2x2 cuboid representation in memory

DIR order.

maps.

0x01C float32 Ifl\_IpoCub\_u8\_f32 ( const Ifl\_DPResultF32\_Type\*

0x01D float32 Ifl\_IpoCub\_u16\_f32 ( const Ifl\_DPResultF32\_Type\*

0x01E float32 Ifl\_IpoCub\_s8\_f32 (const Ifl\_DPResultF32\_Type\*

0x01F float32 Ifl\_IpoCub\_s16\_f32 (const Ifl\_DPResultF32\_Type\*

Record layout specifies calibration data serialization in the ECU memory which describes the shape of the characteristics. Single record layout can be referred by multiple instances of interpolation ParameterDataPrototype. Record layouts can be nested particular values refer to the particular property of the object. With different properties

Due to optimization, the orientation of map values in memory is different depending on

1. If the "X" and "Y" inputs are not swapped then, values "Val" of maps have to be in

2. If the "X" and "Y" inputs are swapped then, values "Val" of maps have to be in ROW\_

According to ASAM standard [ASAM MCD-2MC Version 1.5.1 and 1.6], COLUMN\_DIR and ROW\_DIR are formats of storing map values (Val[]) and more information can be

The "Z" input of cuboids is the third dimension and selects the slice X / Y or Y / X - 2D

33 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Routines

Slice 1:

Slice 2:

<span id="page-33-0"></span>**8.5.3.2 Record layout definitions**

Distr\_f32 uint32 N float32 X[]

MOD\_IFL\_RecordLayout\_Blueprint.arxml

<span id="page-33-1"></span>**8.6 Examples of use of functions**

IntCurve\_f32\_f32 uint32 N float32 X[] float32 Val[]

<span id="page-33-2"></span>**[SWS\_Ifl\_00170]** d

Curve\_f32 float32 Val[] Map\_f32 float32 Val[] Cub\_f32 float32 Val[]

Record layout Name

IntMap\_f32f32\_

f32

Remark:

None

c*()*

Below table specifies record layouts supported for interpolation routines.

Element1 Element2 Element3 Element4 Element5

uint32 Nx uint32 Ny float32 X[] float32 Y[] float32 Val[]

All combinations have to be defined in IFL\_RecordLayout\_Blueprint, AUTOSAR\_

34 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

[1 2

3 4]

[5 6

7 8]

Routines

<span id="page-34-0"></span>**8.7 Version API**

<span id="page-34-1"></span>**8.7.1 Ifl\_GetVersionInfo**

*Service ID [hex]* 0xff

*Return value* None

*Available via* Ifl.h

• Module Id

• Vendor Id

None.

None.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Ifl\_GetVersionInfo

*Syntax* void Ifl\_GetVersionInfo (

*Description* Returns the version information of this library.

header file.c*[\(SRS\\_BSW\\_00407,](#page-11-9) [SRS\\_BSW\\_00411\)](#page-11-13)*

The Ifl library does not have scheduled routines.

<span id="page-34-2"></span>**8.8 Callback notifications**

<span id="page-34-3"></span>**8.9 Scheduled routines**

<span id="page-34-4"></span>**8.10 Expected interfaces**

The version information of a BSW module generally contains:

• Vendor specific version numbers (SRS\_BSW\_00407).

)

<span id="page-34-5"></span>**[SWS\_Ifl\_00215] Definition of API function Ifl\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00407,](#page-11-9) [SRS\\_BSW\\_00003,](#page-11-10) [SRS\\_BSW\\_00318,](#page-11-11) [SRS\\_BSW\\_00321\)](#page-11-12)*

<span id="page-34-6"></span>**[SWS\_Ifl\_00216]** dIf source code for caller and callee of Ifl\_GetVersionInfo is available, the Ifl library should realize Ifl\_GetVersionInfo as a macro defined in the module's

35 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Format according [BSW00321]

Routines

<span id="page-35-0"></span>**8.10.1 Mandatory interfaces**

<span id="page-35-1"></span>**8.10.2 Optional interfaces**

<span id="page-35-2"></span>**8.10.3 Configurable interfaces**

36 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

None.

None.

None.

Routines

37 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

<span id="page-36-0"></span>**9 Sequence diagrams**

Not applicable.

Routines

<span id="page-37-0"></span>**10 Configuration specification**

<span id="page-37-3"></span>**[SWS\_Ifl\_00214]** dThe standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [REF] shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modules [REF].c*[\(SRS\\_BSW\\_00402,](#page-11-14) [SRS\\_BSW\\_00374,](#page-11-15) [SRS\\_-](#page-11-16)*

<span id="page-37-4"></span>**[SWS\_Ifl\_00218]** dThe Ifl library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error

However, a library vendor is allowed to add specific configuration options concerning

38 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

library implementation, e.g. for resources consumption optimization.

Additional module-specific published parameters are listed below if applicable.

<span id="page-37-1"></span>**10.1 Published Information**

<span id="page-37-2"></span>**10.2 Configuration option**

shall not be configurable.c*[\(SRS\\_LIBS\\_00001\)](#page-11-17)*

*[BSW\\_00379\)](#page-11-16)*

Routines

<span id="page-38-0"></span>**A Not applicable requirements**

*[BSW\\_00448\)](#page-11-18)*

<span id="page-38-1"></span>**[SWS\_Ifl\_00224]** dThese requirements are not applicable to this specification.c*[\(SRS\\_-](#page-11-18)*

39 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Routines

<span id="page-39-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**TOSAR R22-11.**

**Number Heading**

[\[SWS\\_Ifl\\_00170\]](#page-33-2)

none

none

<span id="page-39-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-39-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_Ifl\\_00005\]](#page-17-3) Definition of datatype Ifl\_DPResultF32\_Type [\[SWS\\_Ifl\\_00021\]](#page-21-1) Definition of API function Ifl\_IpoCur\_f32 [\[SWS\\_Ifl\\_00025\]](#page-22-1) Definition of API function Ifl\_IpoMap\_f32 [\[SWS\\_Ifl\\_00030\]](#page-23-2) Definition of API function Ifl\_Interpolate\_f32 [\[SWS\\_Ifl\\_00035\]](#page-24-1) Definition of API function Ifl\_IntIpoCur\_f32\_f32 [\[SWS\\_Ifl\\_00041\]](#page-25-1) Definition of API function Ifl\_IntIpoMap\_f32f32\_f32

[\[SWS\\_Ifl\\_91000\]](#page-27-1) Definition of API function Ifl\_IpoCub\_f32

<span id="page-39-4"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Ifl\\_91001\]](#page-28-1) Definition of API function Ifl\_IpoCur\_<InTypeMn>\_f32 [\[SWS\\_Ifl\\_91002\]](#page-29-1) Definition of API function Ifl\_IpoMap\_<InTypeMn>\_f32 [\[SWS\\_Ifl\\_91003\]](#page-30-1) Definition of API function Ifl\_IpoCub\_<InTypeMn>\_f32

**Table B.1: Changed Specification Items in R23-11**

40 of 40 Document ID 398: AUTOSAR\_CP\_SWS\_IFLLibrary

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-39-1"></span>**B.1 Specification Item History of this document compared to AU-**

Routines