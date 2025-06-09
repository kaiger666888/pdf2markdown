• Fixed CheckDocumentSource errors

• Fixed CheckDocumentSource errors

• Functions updated: SWS\_Ifx\_00014, SWS\_Ifx\_00017, SWS\_Ifx\_00022, SWS\_Ifx\_00027, SWS\_Ifx\_00032, SWS\_Ifx\_00209, SWS\_Ifx\_00041, SWS\_Ifx\_00051, SWS\_Ifx\_00062, SWS\_Ifx\_00077, SWS\_Ifx\_00087, SWS\_Ifx\_00097, SWS\_Ifx\_00110, SWS\_Ifx\_00122, SWS\_Ifx\_00222, SWS\_Ifx\_00136, SWS\_Ifx\_00151, SWS\_Ifx\_00236, SWS\_Ifx\_00166, SWS\_Ifx\_00181, SWS\_Ifx\_00247, SWS\_Ifx\_00185, SWS\_Ifx\_00186, SWS\_Ifx\_00006 and SWS\_Ifx\_00821.

• Functions added: SWS\_Ifx\_91002, SWS\_Ifx\_91003, SWS\_Ifx\_91004 and

• No content changes (only converted to

SWS\_Ifx\_91005.

• Artifact inclusion based on ArtifactAnalysis corrected

LaTex)

5

1 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Interpolation Routines

**Document Title** Specification of Fixed Point

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 396

• Chapter 7.1 Error sections updated

• Changed Document Status from Final to

• A new requirement (SWS\_Ifx\_00251) has been added under Section 7.6 to

• A requirement (SWS\_Ifx\_00250) has been removed as it is not realizable for

• Added a new requirement (SWS\_Ifx\_ 00250) to provide info on symmetricity

• A note has been added in SWS\_Ifx\_ 00016 as a suggestion to provide hardware independent solution too

• Section 2 has been updated to include abbreviation for (DET) Default Error

• Updated IFX document to support MISRA 2012 standard. (Removed redundant statements in SWS\_Ifx\_ 00809 which already exist in SWS\_BSW document and SWS\_SRS document)

• Modified the reference to SRS\_BSW\_ General (SRS\_BSW\_00437) & (SRS\_ BSW\_00448) for SWS\_Ifx\_00436 & SWS\_Ifx\_00999 requirements

provide clarity on the rounding mechanism for intermediate result

• Editorial changes

• Editorial changes

published

calculation.

tracer

5

2 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

all the scenarios

for interpolation services

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• Added a new statement in Section 8.5 below the formula to provide more clarity

• Updated the "Requirements tracea-bility"

• Updated Record layouts for distributed interpolation routines in SWS\_Ifx\_00185

• Updated SWS\_Ifx\_00001 for naming convetion under Section 5.1, File

• IFX RecordLayout Blueprint reference in

function parameters for SWS\_Ifx\_00004,

• The usage of const is corrected in

SWS\_Ifx\_00014, SWS\_Ifx\_00015, SWS\_Ifx\_00017, SWS\_Ifx\_00020, SWS\_Ifx\_00022, SWS\_Ifx\_00025, SWS\_Ifx\_00027, SWS\_Ifx\_00030, SWS\_Ifx\_00032, SWS\_Ifx\_00205 &

• Modified serial numbers in Section 3.2

Element7 in the Record Layout table of

• Corrections made for IntMap\_s16u8\_s8 function in Record Layout Table of

• Corrected array-out-of-bounds for Ifx\_

• Removed columns Element6 &

4

to the users

section

Structure

section 3.1

SWS\_Ifx\_00209

SWS\_Ifx\_00186

SWS\_Ifx\_00186

IpoMap function

• Editorial changes

5

3 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Rounding mechanism specified for

• Corrected the formula for integrated map interpolation and map interpolation

• Removed unwanted Ratio calculation for

rounding and Integrated fix-map look up without rounding and integrated map

• Modified the reference to non-existant

elementCalprmElementPrototype to

• Corrected for 'DependencyOnArtifact'

• Removal of rounding off feature from

• DPSearch function optimised using

integrated fix-I map look up with

look-up without rounding

Parameter-DataPrototype

'MAP lookup routines'

structure pointer

metamodel

DPRatio calculation

4

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

Administration

Administration

Administration • Initial Release

4 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-17-0) 18

6 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

[8.1 Imported types](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2 Type definitions](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.3 Comment about rounding](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.4 Comment about routines optimization](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [8.4.1 Target optimization](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.4.2 Optimization for routine numbers](#page-19-2) . . . . . . . . . . . . . . . . . 20 [8.5 Interpolation routines definitions](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . 20 [8.5.1 Distributed data point search and interpolation](#page-21-0) . . . . . . . . . 22 [8.5.1.1 Data Point Search](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [8.5.1.2 Curve interpolation](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [8.5.1.3 Curve look-up](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.5.1.4 Map interpolation](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [8.5.1.5 Map look-up](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5.1.6 Map look-up without rounding](#page-29-0) . . . . . . . . . . . . . . 30 [8.5.2 Integrated data point search and interpolation](#page-30-0) . . . . . . . . . 31 [8.5.2.1 Integrated curve interpolation](#page-31-0) . . . . . . . . . . . . . . 32 [8.5.2.2 Integrated curve look-up](#page-33-0) . . . . . . . . . . . . . . . . . 34

[7.1 Error Classification](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Development Errors](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 Runtime Errors](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.3 Production Errors](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.4 Extended Production Errors](#page-14-5) . . . . . . . . . . . . . . . . . . . . 15 [7.2 Initialization and shutdown](#page-14-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 Using Library API](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 library implementation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.5.2.3 Integrated fix-curve interpolation](#page-36-0) . . . . . . . . . . . . 37 [8.5.2.4 Integrated fix-curve look up](#page-38-0) . . . . . . . . . . . . . . . 39 [8.5.2.5 Integrated fix- I curve interpolation](#page-41-0) . . . . . . . . . . . 42 [8.5.2.6 Integrated fix- I curve look up](#page-43-0) . . . . . . . . . . . . . . 44 [8.5.2.7 Integrated map interpolation](#page-46-0) . . . . . . . . . . . . . . . 47 [8.5.2.8 Integrated map look-up](#page-50-0) . . . . . . . . . . . . . . . . . 51 [8.5.2.9 Integrated map look-up without rounding](#page-53-0) . . . . . . . . 54 [8.5.2.10 Integrated fix- map interpolation](#page-55-0) . . . . . . . . . . . . . 56 [8.5.2.11 Integrated fix- map look up](#page-58-0) . . . . . . . . . . . . . . . 59 [8.5.2.12 Integrated fix- map look up without rounding](#page-62-0) . . . . . . 63 [8.5.2.13 Integrated fix- I map interpolation](#page-64-0) . . . . . . . . . . . . 65 [8.5.2.14 Integrated fix- I map look up](#page-67-0) . . . . . . . . . . . . . . . 68 [8.5.2.15 Integrated fix- I map look up without rounding](#page-71-0) . . . . . 72 [8.5.2.16 Cuboid 3D interpolation](#page-73-0) . . . . . . . . . . . . . . . . . 74 [8.5.3 Record layouts for interpolation routines](#page-74-0) . . . . . . . . . . . . . 75 [8.5.3.1 Record layouts for map values](#page-75-0) . . . . . . . . . . . . . 76 [8.5.3.2 Record layout definitions](#page-75-1) . . . . . . . . . . . . . . . . . 76

[8.6 Examples of use of functions](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.7 Version API](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.7.1 Ifx\\_GetVersionInfo](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.8 Callback notifications](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.9 Scheduled functions](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.10 Expected Interfaces](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.10.1 Mandatory Interfaces](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . 79 [8.10.2 Optional Interfaces](#page-78-4) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.10.3 Configurable interfaces](#page-78-5) . . . . . . . . . . . . . . . . . . . . . . 79

[9 Sequence diagrams](#page-79-0) 80

[10 Configuration specification](#page-80-0) 81

[A Not applicable requirements](#page-81-0) 82

[B Change history of AUTOSAR traceable items](#page-82-0) 83

[lease R24-11](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [B.1.1 Added Specification Items in R24-11](#page-82-2) . . . . . . . . . . . . . . . 83 [B.1.2 Changed Specification Items in R24-11](#page-82-3) . . . . . . . . . . . . . 83 [B.1.3 Deleted Specification Items in R24-11](#page-82-4) . . . . . . . . . . . . . . 83

[lease R23-11](#page-82-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [B.2.1 Added Specification Items in R23-11](#page-82-6) . . . . . . . . . . . . . . . 83 [B.2.2 Changed Specification Items in R23-11](#page-82-7) . . . . . . . . . . . . . 83 [B.2.3 Deleted Specification Items in R23-11](#page-83-0) . . . . . . . . . . . . . . 84

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-82-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-82-5)

7 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

[10.1 How to read this chapter](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [10.2 Containers and configuration parameters](#page-80-2) . . . . . . . . . . . . . . . . . . 81 [10.3 Published Information](#page-80-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81

<span id="page-7-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Figure 1.1: Layered Architecture**

Ifx routines specification specifies the functionality, API and the configuration of the

All routines are re-entrant and can be used by multiple applications at the same time.

8 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

AUTOSAR library dedicated to interpolation routines for fixed point values.

The interpolation library contains the following routines:

• Distributed data point search and interpolation

• Integrated data point search and interpolation

and below figure shows position of AUTOSAR library in layered architecture.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

Cur Curve for Interpolation DET Default Error Tracer DPSearch Data point search DPResult Data point result Ifx Interpolation Fixed point

IntIpoCur Integrated interpolation of curve IntLkUpCur Integrated curve look-up

IntIpoFixCur Integrated interpolation of fixed curve IntLkUpFixCur Integrated fixed curve look-up

IntIpoFixMap Integrated interpolation of fixed map IntLkUpFixMap Integrated fixed map look-up

Lib Library

Map Map for Interpolation

IntIpoFixICur Integrated interpolation of fixed interval curve IntLkUpFixICur Integrated fixed interval curve look-up IntIpoMap Integrated interpolation of map IntLkUpMap Integrated map look-up

IntIpoFixIMap Integrated interpolation of fixed interval map IntLkUpFixIMap Integrated fixed interval map look-up

s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_

s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_

u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_

u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_

u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_

9 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

PlatformTypes

PlatformTypes

PlatformTypes

PlatformTypes

PlatformTypes

PlatformTypes

Abbreviation / Acronym: Description:

The glossary below includes acronyms and abbreviations relevant to the IFX Library

IpoCur Interpolation of curve used for distributed search and

LkUpCur Curve look-up used for distributed search and interpolation IpoMap Interpolation of map used for distributed search and

LkUpMap Map look-up used for distributed search and interpolation

interpolation

interpolation

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

[2] IFX\_RecordLayout\_Blueprint

[4] ASAM MCD-2MC Version 1.6

<https://www.iso.org>

<http://www.asam.net>

<span id="page-9-5"></span>[6] Requirements on Libraries

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for IFX Library.

AUTOSAR\_CP\_RS\_Libraries

General], which is also valid for IFX Library.

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

[3] ISO/IEC 9899:1990 Programming Language - C

<span id="page-9-4"></span>[5] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

11 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

**[SWS\_Ifx\_00001]** dThe Ifx module shall provide the following files:

Option 2 : <Name> can have common name of group of functions:

below options and there is no restriction to follow the same.

eg.:Ifx\_IpoMap.c, Ifx\_IpoCur.c, Ifx\_DPSearch.c

eg.: Ifx\_IpoMap.c, Ifx\_IntIpoMap.c, Ifx\_IpoCur.c etc.

eg.: Ifx\_Ipo.c, Ifx\_IntIpo.c, Ifx\_Lkup.c, Ifx\_IntLkup.c, etc.

• 2.5 Group by other methods: (individual grouping allowed)

Option 3 : <Name> can be removed so that single C file shall contain all Ifx functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

12 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

• C files, Ifx\_<name>.c used to implement the library. All C files shall be prefixed

Implementation & grouping of routines with respect to C files is recommended as per

Option 1 : <Name> can be function name providing one C file per function,

<span id="page-11-1"></span>**5.1 File structure**

with 'Ifx\_'.

eg.: Ifx\_IntIpoMap\_u16u8\_u8.c etc.

• 2.1 Group by object family:

• 2.2 Group by routine family:

• 2.3 Group by method family:

• 2.4 Group by architecture:

eg.: Ifx.c.

options.c

eg.: Ifx\_IpoMap8.c, Ifx\_IpoMap16.c

[\[SWS\\_Ifx\\_00815\]](#page-77-3)

[\[SWS\\_Ifx\\_00809\]](#page-16-0)

[\[SWS\\_Ifx\\_00812\]](#page-16-1)

[\[SWS\\_Ifx\\_00813\]](#page-16-2)

[\[SWS\\_Ifx\\_00815\]](#page-77-3)

[\[SWS\\_Ifx\\_00815\]](#page-77-3)

[\[SWS\\_Ifx\\_00811\]](#page-16-3)

[\[SWS\\_Ifx\\_00814\]](#page-80-4)

[\[SWS\\_Ifx\\_00812\]](#page-16-1)

[\[SWS\\_Ifx\\_00814\]](#page-80-4)

[\[SWS\\_Ifx\\_00814\]](#page-80-4)

[\[SWS\\_Ifx\\_00816\]](#page-77-4)

[\[SWS\\_Ifx\\_00810\]](#page-16-4)

[\[SWS\\_Ifx\\_00999\]](#page-81-1)

[\[SWS\\_Ifx\\_00818\]](#page-80-5)

5

13 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

[\[SWS\\_Ifx\\_00815\]](#page-77-3) [\[SWS\\_Ifx\\_00816\]](#page-77-4)

The following tables reference the requirements specified in [\[6\]](#page-9-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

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

library functions shall not be

**Requirement Description Satisfied by**

C 2012 Standard.

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-8"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-12-1"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

types

<span id="page-12-9"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-12-10"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-12-3"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-12-14"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-12-5"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-12-15"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-12-13"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-12-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-11"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-12-2"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-12-16"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-12-12"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

configurable

implementation

identification

<span id="page-12-6"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

independent

<span id="page-12-4"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

[\[SWS\\_Ifx\\_00800\]](#page-14-7)

[\[SWS\\_Ifx\\_00801\]](#page-15-2)

[\[SWS\\_Ifx\\_00806\]](#page-15-3)

[\[SWS\\_Ifx\\_00808\]](#page-15-5)

4

**Table 6.1: Requirements Tracing**

14 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**Requirement Description Satisfied by**

all BSW modules and application

microcontroller so that the library code is shared between all callers

<span id="page-13-3"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_Ifx\\_00807\]](#page-15-4)

<span id="page-13-0"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-13-2"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-13-4"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

<span id="page-13-1"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

**[SWS\_Ifx\_00823]** dSection 7.1 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

dIfx library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM, thus the library shall

15 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-1"></span>**7.1 Error Classification**

which may occur in BSW modules.c

the respective subsections below.

There are no development errors.

<span id="page-14-2"></span>**7.1.1 Development Errors**

<span id="page-14-3"></span>**7.1.2 Runtime Errors**

There are no runtime errors.

<span id="page-14-4"></span>**7.1.3 Production Errors**

<span id="page-14-7"></span>**[SWS\_Ifx\_00800]**

be ready.c

There are no production errors.

<span id="page-14-5"></span>**7.1.4 Extended Production Errors**

There are no extended production errors.

<span id="page-14-6"></span>**7.2 Initialization and shutdown**

*Upstream requirements:* [SRS\\_LIBS\\_00002](#page-13-0)

<span id="page-15-2"></span>**[SWS\_Ifx\_00801]**

*Upstream requirements:* [SRS\\_LIBS\\_00003](#page-13-1)

<span id="page-15-0"></span>**7.3 Using Library API**

but not by the RTE generator

<span id="page-15-1"></span>**7.4 library implementation**

*Upstream requirements:* [SRS\\_LIBS\\_00015](#page-13-2)

callers in different memory partitions.c

*Upstream requirements:* [SRS\\_LIBS\\_00017](#page-13-3)

*Upstream requirements:* [SRS\\_LIBS\\_00018](#page-13-4)

inline function. Macro #define should not be used.c

It is a pure function call.

template.

are integrated.

<span id="page-15-3"></span>**[SWS\_Ifx\_00806]**

<span id="page-15-4"></span>**[SWS\_Ifx\_00807]**

<span id="page-15-5"></span>**[SWS\_Ifx\_00808]**

dIfx library shall not require a shutdown operation phase.c

Ifx API can be directly called from BSW modules or SWC. No port definition is required.

The statement 'Ifx.h' shall be placed by the developer or an application code generator

Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the BSW/SWC

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where they

dThe Ifx library shall be implemented in a way that the code can be shared among

dUsage of macros should be avoided. The function should be declared as function or

dA library function can call other library functions because all library functions shall be re-entrant. A library function shall not call any BSW modules functions, e.g. the DET.c

16 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

dThe library, written in C programming language, should conform to the MISRA C

<library>\*.h shall map their code to memory sections using the AUTOSAR memory

dEach AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the header file Std\_Types.h.c

dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be

dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be compliant only with a platform.

**[SWS\_Ifx\_00820]** dIf input value is less than first distribution entry then first value of the distribution array shall be returned or used in the interpolation routines. If input value is greater than last distribution entry then last value of the distribution array shall

**[SWS\_Ifx\_00821]** dAxis distribution passed to Ifx routines shall have normal monotony

**[SWS\_Ifx\_00251]** dThe intermediate results during unscaling in interpolation calcula-

17 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-16-0"></span>**[SWS\_Ifx\_00809]**

<span id="page-16-4"></span>**[SWS\_Ifx\_00810]**

mapping mechanism.c

<span id="page-16-3"></span>**[SWS\_Ifx\_00811]**

<span id="page-16-1"></span>**[SWS\_Ifx\_00812]**

<span id="page-16-2"></span>**[SWS\_Ifx\_00813]**

sequence.c

eg. #pragma, typeof etc.c

compliant only with a platform.c

*Upstream requirements:* [SRS\\_BSW\\_00306](#page-12-6)

be returned or used in the interpolation routines.c

tion shall be Rounded towards zero.c

Standard.

*Upstream requirements:* [SRS\\_BSW\\_00007](#page-12-1)

*Upstream requirements:* [SRS\\_BSW\\_00437](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-12-3)

Please refer to SWS\_BSW\_00115 for more details.c

dEach AUTOSAR library Module implementation <library>\*.c and

*Upstream requirements:* [SRS\\_BSW\\_00304,](#page-12-4) [SRS\\_BSW\\_00378](#page-12-5)

]

<span id="page-17-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed :

<span id="page-17-2"></span>**[SWS\_Ifx\_91001] Definition of imported datatypes of module Ifx** d

Size Platform Type Mnemonic Range

unsigned 8-Bit uint8 u8 [ 0, 255 ] unsigned 16-Bit uint16 u16 [ 0, 65535 ] unsigned 32-Bit uint32 u32 [ 0, 4294967295 ]

unsigned 8-Bit boolean NA [ TRUE, FALSE ] signed 8-Bit sint8 s8 [ -128, 127 ] signed 16-Bit sint16 s16 [ -32768, 32767 ]

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software these types are defined in Platform\_Types.h [AUTOSAR\_SWS\_PlatformTypes]. The following mnemonic are used in

signed 32-Bit sint32 s32 [ -2147483648, 2147483647

**Table 8.1: Mnemonic for Base Types**

• mnemonics will be used in the name of the routines (using <InTypeMn1> that

• the real type will be used in the description of the prototypes of the routines (using

18 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

the integer types will vary between implementations.

As a convention in the rest of the document:

means Type Mnemonic for Input )

<InType> or <OutType>).

<span id="page-17-1"></span>**8.1 Imported types**

the library routine names.

c

<span id="page-18-0"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* Ifx.h

*Name* Ifx\_DPResultU16\_Type

<span id="page-18-2"></span>Index

Ratio

<span id="page-18-1"></span>**8.3 Comment about rounding**

Two types of rounding can be applied:

Results are 'rounded off', it means:

• 0 <= X < 0.5 rounded to 0

• 0.5 <= X < 1 rounded to 1

• -0.5 < X <= 0 rounded to 0

• -1 < X <= -0.5 rounded to -1

Results are rounded towards zero.

• 0 <= X < 1 rounded to 0

• -1 < X <= 0 rounded to 0

<span id="page-18-3"></span>**[SWS\_Ifx\_00002] Definition of datatype Ifx\_DPResultU16\_Type** d

*Comment* Data point index

*Comment* Data point ratio

**[SWS\_Ifx\_00200]** dIfx\_DPResultU16\_Type structure shall not be read/write/modified

19 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

by the user directly. Only Ifx routines shall have access to this structure.c

*Type* uint16

*Type* uint16

*Description* Structure used for data point search for index and ratio

**[SWS\_Ifx\_00003]** dRatio shall have resolution of 2-16c

**[SWS\_Ifx\_00248]** dRatio shall be rounded towards zeroc

Structure definition :

*Elements*

c

<span id="page-19-0"></span>**8.4 Comment about routines optimization**

routine with a different signature.

<span id="page-19-2"></span>**8.4.2 Optimization for routine numbers**

• Order: u32, s32, u16, s16, u8, s8

Ifx\_IntIpoMap\_s8u16\_u16

Ifx\_IntIpoMap\_u16s8\_u16

where: X is the input value

x0 = data point before X

x1 = data point after X

y0 = value at x0

With

section

In this case, below routine can be replaced as :

<span id="page-19-3"></span>**8.5 Interpolation routines definitions**

Interpolation between two given points is calculated as shown below.

• Rule 2: unsigned before signed (u16 before s16)

The routines described in this library may be realized as regular routines or inline functions. For ROM optimization purposes, it is recommended that the c routines be real-

Some routines can be replaced by another routine using integer promotion

Many routines can be omitted by exchanging 'X' and 'Y' data types. With this method, reduction in total number of routines is possible in case of Map interpolation routines.

Note: swapped inputs need another map value order in memory, see record layout

20 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

This optimization of routine numbers is done based on below mentioned rules.

• Rule 1: Bigger data type of 'X' and 'Y' comes first . (16 Bit before 8 Bit)

• Some routines can be replaced by the combination of a limiting routine and a

ized as individual source files so they may be linked in on an as-needed basis.

For example, depending on the target, two types of optimization can be done:

<span id="page-19-1"></span>**8.4.1 Target optimization**

• 00302

Quantization error is by design and shall not be compensated in implementation.

**Figure 8.1: Linear and lookup interpolation**

Above figure differentiates linear and lookup integration method. Linear method interpolates result considering two data points, whereas lookup interpolation returns entry

Data point arrays can be grouped as one array or one structure for all elements as

21 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

y1 = value at x1

There are two interpolation methods.

• Linear interpolation

• Lookup interpolation

one array for all elements :

uint8 X[] ={0,10,26,36,64};

uint8 Y[] ={1,12,17,11,6};

where, number of samples = 5

X axis distribution = 0 to 64

Y axis distribution = 1 to 6

one structure for all elements :

uint8 Curve\_u8 []={5,0,10,26,36,64,1,12,17,11,6};

data point.

struct

shown below.

{ sint16 N = 5;

} Curve\_u8;

Interpolation routines accepts arguments separately to support above scenarios. Rou-

In this interpolation method data point search (e.g. index and ratio) is calculated using routine Ifx\_DPSearch\_<InTypeMn> which returns result structure Ifx\_DPResultU16\_ Type. It contains index and ratio information. This result can be used by curve interpolation, curve look-up interpolation, map interpolation and map look-up interpolation.

**[SWS\_Ifx\_00004] Definition of API function Ifx\_DPSearch\_<InTypeMn>** d

[Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResult,

const <InType>\* X\_array

Xin Input value

*Parameters (out)* dpResult Pointer to the result structure

N Number of samples

*Description* Ifx\_DPSearch\_<InTypeMn> routine searches the position of input Xin within the given

X\_array Pointer to the X axis distribution array

22 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

distribution array X\_array, and returns index and ratio necessary for interpolation.

tine call example is given below for array and structure grouping respectively.

uint8 Ifx\_IntIpoCur\_u8\_u8 (15, Curve\_u8[0], &Curve\_u8[1], &Curve\_u8[6]);

uint8 Ifx\_IntIpoCur\_u8\_u8 (15, Curve\_u8.N, &Curve\_u8.X, &Curve\_u8.Y);

Interpolation can be calculated in two ways as shown below:

<span id="page-21-0"></span>**8.5.1 Distributed data point search and interpolation**

1. Distributed data point search and interpolation

2. Integrated data point search and interpolation

<span id="page-21-1"></span>**8.5.1.1 Data Point Search**

*Service Name* Ifx\_DPSearch\_<InTypeMn>

)

*Service ID [hex]* 0x001 to 0x004 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Ifx.h

*Parameters (in)*

c

*Syntax* void Ifx\_DPSearch\_<InTypeMn> (

<InType> Xin, <InType> N,

Example :

**[SWS\_Ifx\_00006]** dIf (X\_array[0] <= Xin <= X\_array[N-1]), then returned Index shall be

dpResult ->Index = index- dpResult ->Ratio = (Xin - X\_array[index]) / (X\_array [index+1]

**[SWS\_Ifx\_00008]** dIf the input value matches with one of the distribution array values,

**[SWS\_Ifx\_00009]** dIf (Xin < X\_array[0]), then return first index of an array and ratio = 0

**[SWS\_Ifx\_00010]** dIf (Xin > X\_array[N-1]), then return last index of an array and ratio

**[SWS\_Ifx\_00013]** dThis routine returns index and ratio through the structure of type

0x001 void Ifx\_DPSearch\_u8 (Ifx\_DPResultU16\_Type\*, uint8,

0x002 void Ifx\_DPSearch\_s8 (Ifx\_DPResultU16\_Type\*, sint8, sint8,

0x003 void Ifx\_DPSearch\_u16 (Ifx\_DPResultU16\_Type\*, uint16,

0x004 void Ifx\_DPSearch\_s16 (Ifx\_DPResultU16\_Type\*, sint16,

0x0C1 void Ifx\_DPSearch\_u32 (Ifx\_DPResultU16\_Type\* dpResult,

0x0C2 void Ifx\_DPSearch\_s32 (Ifx\_DPResultU16\_Type\* dpResult,

23 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint8, const uint8 \*)

uint16, const uint16 \* )

sint16, const sint16 \*)

uint32 Xin, uint32 N, const uint32 \* X\_array)

sint32 Xin, sint32 N, const sint32 \* X\_array)

const sint8 \*)

the lowest index.

- X\_array [index])c

then return the respective index and ratio = 0.

**[SWS\_Ifx\_00011]** dThe minimum value of N shall be 1c

<span id="page-22-0"></span>**[SWS\_Ifx\_00014]** dHere is the list of implemented routines.c

Service ID[hex] Service prototype

If (Xin == X\_array[index]), then

dpResult ->Index = index

dpResult ->Ratio = 0c

dpResult ->Index = 0

dpResult ->Ratio = 0c

dpResult ->Index = N - 1

Ifx\_DPResultU16\_Typec

dpResult ->Ratio = 0c

= 0

<span id="page-23-0"></span>**8.5.1.2 Curve interpolation**

*Service Name* Ifx\_IpoCur\_<OutTypeMn>

*Service ID [hex]* 0x005 to 0x008 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

if dPResult->Ratio == 0

Result = Val\_array[index]

c

else

Note:

)

*Syntax* <OutType> Ifx\_IpoCur\_<OutTypeMn> (

*Parameters (in)* dpResult Data point search result

*Return value* <OutType> Result of the Interpolation

for curve.

**[SWS\_Ifx\_00016]** dindex = dpResult->Index

used to avoid 64-bit arithmetic operation.

if (Val\_array[index] <= Val\_array[index+1]) then

if (Val\_array[index] > Val\_array[index+1]) then

U16\_Type) contains valid data and is not used uninitialized.c

**[SWS\_Ifx\_00015] Definition of API function Ifx\_IpoCur\_<OutTypeMn>** d

[const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResult,

Val\_array Pointer to the result axis distribution array

*Description* Based on searched index and ratio information, this routine calculates and returns interpolation

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* dpResult->Ratio

In case of missing HW support the Software solution mentioned below could also be

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* dpResult->Ratio

Result = Val\_array[index] - (Val\_array[index] - Val\_array[index+1]) \* dpResult->Ratioc

**[SWS\_Ifx\_00201]** dDo not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResult

24 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

const <InType>\* Val\_array

Type\*dpResult, const uint32\* Val\_array )

Type\*dpResult, const sint32\* Val\_array )

<span id="page-24-1"></span>**[SWS\_Ifx\_00017]** dHere is the list of implemented routines.c

0x005 sint8 Ifx\_IpoCur\_s8 (const Ifx\_DPResultU16\_Type\*, const

0x006 sint16 Ifx\_IpoCur\_s16 (const Ifx\_DPResultU16\_Type\*, const

0x007 uint16 Ifx\_IpoCur\_u16 (const Ifx\_DPResultU16\_Type\*, const

0x008 uint8 Ifx\_IpoCur\_u8 (const Ifx\_DPResultU16\_Type\*, const

0x0C3 uint32 Ifx\_IpoCur\_u32 (const Ifx\_DPResultU16\_

0x0C4 sint32 Ifx\_IpoCur\_s32 (const Ifx\_DPResultU16\_

**[SWS\_Ifx\_00020] Definition of API function Ifx\_LkUpCur\_<OutTypeMn>** d

[const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResult,

Val\_array Pointer to the result axis distribution array

*Description* Based on searched index and ratio information, this routine calculates and returns entry point

**[SWS\_Ifx\_00202]** dDo not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResult

25 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

const <InType>\* Val\_array

sint8 \*)

sint16 \*)

uint16 \*)

uint8 \*)

Routine ID[hex] Routine prototype

<span id="page-24-0"></span>**8.5.1.3 Curve look-up**

*Service Name* Ifx\_LkUpCur\_<OutTypeMn>

)

*Service ID [hex]* 0x00A to 0x00D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

c

*Syntax* <OutType> Ifx\_LkUpCur\_<OutTypeMn> (

*Parameters (in)* dpResult Data point search result

*Return value* <OutType> Entry point of the result array

of the result array.

**[SWS\_Ifx\_00021]** dResult = Val\_array[dpResult->Index]c

U16\_Type) contains valid data and is not used uninitialized.c

<span id="page-25-1"></span>**[SWS\_Ifx\_00022]** dHere is the list of implemented routines.c

0x00A sint8 Ifx\_LkUpCur\_s8 (const Ifx\_DPResultU16\_Type\*, const

0x00B sint16 Ifx\_LkUpCur\_s16 (const Ifx\_DPResultU16\_Type\*,

0x00C uint16 Ifx\_LkUpCur\_u16 (const Ifx\_DPResultU16\_Type\*,

0x0C5 sint32 Ifx\_LkUpCur\_s32 (const Ifx\_DPResultU16\_Type\*

0x0C6 uint32 Ifx\_LkUpCur\_u32 (const Ifx\_DPResultU16\_Type\*

**[SWS\_Ifx\_00025] Definition of API function Ifx\_IpoMap\_<OutTypeMn>** d

[const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultX, [const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultY,

dpResultX Data point search result for x axis dpResultY Data point search result for y axis

Val\_array Pointer to the result axis distribution array

*Description* Based on searched indices and ratios information using the relevant Ifx\_DPSearch routine, this routine calculates and returns the interpolation result for map.

**[SWS\_Ifx\_00026]** dBased on searched indices and ratios information using the relevant Ifx\_DPSearch routine, this routine calculates and returns the interpolation result

26 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

num\_value Number of y axis points

0x00D uint8 Ifx\_LkUpCur\_u8 (const Ifx\_DPResultU16\_Type\*, const

sint8 \*)

uint8 \*)

const sint16 \*)

const uint16 \*)

dpResult, const sint32 \* Val\_array)

dpResult, const uint32 \* Val\_array)

Routine ID[hex] Routine prototype

<span id="page-25-0"></span>**8.5.1.4 Map interpolation**

*Service Name* Ifx\_IpoMap\_<OutTypeMn>

)

*Service ID [hex]* 0x010 to 0x013 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

*Parameters (in)*

c

for map.

*Syntax* <OutType> Ifx\_IpoMap\_<OutTypeMn> (

uint16 num\_value,

*Return value* <OutType> Result of the Interpolation

BaseIndex = dpResultX->Index \* num\_value + dpResultY->Index

const <InType>\* Val\_array

if (dpResultX->Ratio == 0)

if (dpResultY->Ratio == 0)

if (dpResultY->Ratio == 0)

LowerX = Val\_array[BaseIndex]

LowerY = Val\_array [BaseIndex]

UpperY = Val\_array [BaseIndex + 1]

UpperX = Val\_array[BaseIndex + num\_value]

LowerY = Val\_array[BaseIndex + num\_value]

UpperY = Val\_array[BaseIndex + num\_value + 1]

else

else

else

Result = Val\_array [BaseIndex]

LowerY = Val\_array [BaseIndex]

UpperY = Val\_array [BaseIndex + 1]

Result = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

LowerX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

UpperX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratioc

U16\_Type) contains valid data and is not used uninitialized.c

<span id="page-26-0"></span>**[SWS\_Ifx\_00027]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

**[SWS\_Ifx\_00203]** dDo not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResult

0x010 uint8 Ifx\_IpoMap\_u8 ( const Ifx\_DPResultU16\_Type\*,

uint16, const uint8 \*)

5

27 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*dpResultY,

const Ifx\_DPResultU16\_Type\*dpResultY,

4

uint16, const uint16 \*)

uint16, const sint8 \*)

uint16, const sint16 \*)

Type\*dpResultX,

uint16 num\_value, const sint32 \* Val\_array)

Type\*dpResultX,

uint16 num\_value, const uint32 \* Val\_array)

0x011 uint16 Ifx\_IpoMap\_u16 ( const Ifx\_DPResultU16\_Type\*,

0x012 sint8 Ifx\_IpoMap\_s8 ( const Ifx\_DPResultU16\_Type\*,

0x013 sint16 Ifx\_IpoMap\_s16 ( const Ifx\_DPResultU16\_Type\*,

0x0C7 sint32 Ifx\_IpoMap\_s32 ( const Ifx\_DPResultU16\_

0x0C8 uint32 Ifx\_IpoMap\_u32 ( const Ifx\_DPResultU16\_

**[SWS\_Ifx\_00030] Definition of API function Ifx\_LkUpMap\_<OutTypeMn>** d

[const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultX, [const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultY,

dpResultX Data point search result for x axis dpResultY Data point search result for y axis

Val\_array Pointer to the result axis distribution array

5

28 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

num\_value Number of y axis points

Routine ID[hex] Routine prototype

<span id="page-27-0"></span>**8.5.1.5 Map look-up**

*Service Name* Ifx\_LkUpMap\_<OutTypeMn>

)

*Service ID [hex]* 0x015 to 0x018 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (in)*

*Syntax* <OutType> Ifx\_LkUpMap\_<OutTypeMn> (

uint16 num\_value,

const <InType>\* Val\_array

4

*Description* Based on searched index and ratio information, this routine calculates and returns entry value

**[SWS\_Ifx\_00031]** dBaseIndex = dpResultX->Index \* num\_value + dpResultY->Indexc

**[SWS\_Ifx\_00204]** dDo not call this routine until you have searched the axis to ensure

0x015 uint8 Ifx\_LkUpMap\_u8 ( const Ifx\_DPResultU16\_Type\*,

0x016 uint16 Ifx\_LkUpMap\_u16 ( const Ifx\_DPResultU16\_Type\*,

0x017 sint8 Ifx\_LkUpMap\_s8 ( const Ifx\_DPResultU16\_Type\*,

5

29 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint16, const uint8 \*)

uint16, const uint16 \*)

uint16, const sint8 \*)

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

**[SWS\_Ifx\_00033]** dif(dpResultX->Ratio < 0.5 && dpResultY->Ratio < 0.5) then

*Return value* <OutType> Entry point of the result array

of the result distribution array.

if(dpResultX->Ratio ≥ 0.5 && dpResultY->Ratio < 0.5) then

if(dpResultX->Ratio < 0.5 && dpResultY->Ratio ≥ 0.5) then

if(dpResultX->Ratio ≥ 0.5 && dpResultY->Ratio ≥ 0.5) then

the search result contains valid data and is not used uninitialized.c

<span id="page-28-0"></span>**[SWS\_Ifx\_00032]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

*Parameters (out)* None

*Available via* Ifx.h

return Val\_array [BaseIndex]

return Val\_array [BaseIndex + 1]

return Val\_array [BaseIndex + num\_value]

return Val\_array [BaseIndex + num\_value + 1]c

c

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*dpResultY,

const Ifx\_DPResultU16\_Type\*dpResultY,

4

0x018 sint16 Ifx\_LkUpMap\_s16 ( const Ifx\_DPResultU16\_Type\*,

0x0C9 sint32 Ifx\_LkUpMap\_s32 ( const Ifx\_DPResultU16\_

0x0CA uint32 Ifx\_LkUpMap\_u32 ( const Ifx\_DPResultU16\_Type\*

**[SWS\_Ifx\_00205] Definition of API function Ifx\_LkUpBaseMap\_<OutTypeMn>** d

dpResultX Data point search result for x axis dpResultY Data point search result for y axis

*Description* Based on searched index and ratio information, this routine calculates and returns entry value

**[SWS\_Ifx\_00206]** dBaseIndex = dpResultX->Index \* num\_value + dpResultY->Indexc

30 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Val\_array Pointer to the result axis distribution array

num\_value Number of y axis points

[const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultX, [const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultY,

uint16, const sint16 \*)

Type\*dpResultX,

uint16 num\_value, const sint32\* Val\_array)

uint16 num\_value, const uint32\* Val\_array)

dpResultX,

Routine ID[hex] Routine prototype

<span id="page-29-0"></span>**8.5.1.6 Map look-up without rounding**

*Service Name* Ifx\_LkUpBaseMap\_<OutTypeMn>

)

*Service ID [hex]* 0x0A5 to 0x0A8 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

*Parameters (in)*

c

*Syntax* <OutType> Ifx\_LkUpBaseMap\_<OutTypeMn> (

uint16 num\_value,

*Return value* <OutType> Entry point of the result array

of the result distribution array.

const <InType>\* Val\_array

**[SWS\_Ifx\_00207]** dReturn Value = Val\_array [BaseIndex]c

U16\_Type) contains valid data and is not used uninitialized.c

<span id="page-30-1"></span>**[SWS\_Ifx\_00209]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

<span id="page-30-0"></span>**8.5.2 Integrated data point search and interpolation**

ratio) and interpolation for curve, map or look-up table.

**[SWS\_Ifx\_00208]** dDo not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResult

0x0A5 uint8 Ifx\_LkUpBaseMap\_u8 ( const Ifx\_DPResultU16\_Type\*,

0x0A6 uint16 Ifx\_LkUpBaseMap\_u16 ( const Ifx\_DPResultU16\_

0x0A7 sint8 Ifx\_LkUpBaseMap\_s8 ( const Ifx\_DPResultU16\_Type\*,

0x0A8 sint16 Ifx\_LkUpBaseMap\_s16 ( const Ifx\_DPResultU16\_

0x0CB sint32 Ifx\_LkUpBaseMap\_s32 ( const Ifx\_DPResultU16\_

0x0CC uint32 Ifx\_LkUpBaseMap\_u32 ( const Ifx\_DPResultU16\_

In this method of interpolation, single routine does data point search (e.g. Index and

31 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint16, const uint8 \*)

Type\*,

uint16, const uint16 \*)

uint16, const sint8 \*)

Type\*,

uint16, const sint16 \*)

Type\* dpResultX,

uint16 num\_value, const sint32\* Val\_array)

Type\* dpResultX,

uint16 num\_Val, const uint32\* Val\_array)

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\*,

const Ifx\_DPResultU16\_Type\* dpResultY,

const Ifx\_DPResultU16\_Type\* dpResultY,

**[SWS\_Ifx\_00035] Definition of API function Ifx\_IntIpoCur\_<InTypeMn>\_<OutType**

<span id="page-31-0"></span>**8.5.2.1 Integrated curve interpolation**

*Service Name* Ifx\_IntIpoCur\_<InTypeMn>\_<OutTypeMn>

)

*Service ID [hex]* 0x01A to 0x029 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

If (Xin == X\_array[index]) then,

**[SWS\_Ifx\_00038]** dIf (Xin < X\_array[0]) then,

Result = Val\_array[index]c

Result = Val\_array[0]c

<InType> Xin, <InType> N,

*Return value* <OutType> Result of the Interpolation

**[SWS\_Ifx\_00036]** dIf (X\_array[0] < Xin < X\_array[N -1]), then

result shall be respective Y array element indicated by index.

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index])\*RatioXc

**[SWS\_Ifx\_00037]** dInput value matches with one of the distribution array value then

32 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

index = lowest index for which (Xin < X\_array[index + 1]).

*Syntax* <OutType> Ifx\_IntIpoCur\_<InTypeMn>\_<OutTypeMn> (

const <InType>\* X\_array, const <InType>\* Val\_array

Xin Input value

N Number of samples

*Description* This routine calculates interpolation of a curve at position Xin using below equation.

X\_array Pointer to the X axis distribution array

Val\_array Pointer to the result axis distribution array

**Mn>** d

*Parameters (in)*

c

**[SWS\_Ifx\_00039]** dIf (Xin > X\_array[N-1]) then,

**[SWS\_Ifx\_00040]** dThe minimum value of N shall be 1c

<span id="page-32-0"></span>**[SWS\_Ifx\_00041]** dHere is the list of implemented routines.c

0x01A uint8 Ifx\_IntIpoCur\_u8\_u8 ( uint8, uint8, const uint8 \*, const

0x01C sint8 Ifx\_IntIpoCur\_u8\_s8 ( uint8, uint8, const uint8 \*, const

0x01B uint16 Ifx\_IntIpoCur\_u8\_u16 ( uint8, uint8, const uint8 \*,

0x01D sint16 Ifx\_IntIpoCur\_u8\_s16 ( uint8, uint8, const uint8 \*,

0x01E uint8 Ifx\_IntIpoCur\_u16\_u8 ( uint16, uint16, const uint16 \*,

0x01F uint16 Ifx\_IntIpoCur\_u16\_u16 ( uint16, uint16, const uint16

0x020 sint8 Ifx\_IntIpoCur\_u16\_s8 ( uint16, uint16, const uint16 \*,

0x021 sint16 Ifx\_IntIpoCur\_u16\_s16 ( uint16, uint16, const uint16 \*,

0x022 uint8 Ifx\_IntIpoCur\_s8\_u8 ( sint8, sint8, const sint8 \*, const

0x024 sint8 Ifx\_IntIpoCur\_s8\_s8 ( sint8, sint8, const sint8 \*, const

0x023 uint16 Ifx\_IntIpoCur\_s8\_u16 ( sint8, sint8, const sint8 \*,

0x025 sint16 Ifx\_IntIpoCur\_s8\_s16 ( sint8, sint8, const sint8 \*,

0x026 uint8 Ifx\_IntIpoCur\_s16\_u8 ( sint16, sint16, const sint16 \*,

0x027 uint16 Ifx\_IntIpoCur\_s16\_u16 ( sint16, sint16, const sint16 \*,

0x028 sint8 Ifx\_IntIpoCur\_s16\_s8 ( sint16, sint16, const sint16 \*,

0x029 sint16 Ifx\_IntIpoCur\_s16\_s16 ( sint16, sint16, const sint16 \*,

0x0CD sint32 Ifx\_IntIpoCur\_s32\_s32 ( sint32 Xin, sint32 N, const

0x0CE uint32 Ifx\_IntIpoCur\_u32\_u32 ( uint32 Xin, uint32 N, const

33 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint8 \*)

sint8 \*)

const uint16 \*)

const sint16 \*)

const uint8 \*)

const sint8 \*)

const sint16 \*)

const uint16 \*)

const sint16 \*)

const uint8 \*)

const uint16 \*)

const sint8 \*)

const sint16 \*)

sint32\* X\_array, const sint32\* Val\_array)

uint32\* X\_array, const uint32\* Val\_array)

uint8 \*)

sint8 \*)

\*, const uint16 \*)

Routine ID[hex] Routine prototype

Result = Val\_array[N-1]c

**[SWS\_Ifx\_00045] Definition of API function Ifx\_IntLkUpCur\_<InTypeMn>\_<Out**

<span id="page-33-0"></span>**8.5.2.2 Integrated curve look-up**

*Service Name* Ifx\_IntLkUpCur\_<InTypeMn>\_<OutTypeMn>

)

*Service ID [hex]* 0x030 to 0x03F *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

Result = Val\_array[index]c

If (Xin == X\_array[index]) then,

**[SWS\_Ifx\_00048]** dIf (Xin < X\_array[0]) then,

**[SWS\_Ifx\_00049]** dIf (Xin > X\_array[N-1]) then,

Result = Val\_array[index]c

Result = Val\_array[0]c

Result = Val\_array[N-1]c

<InType> Xin, <InType> N,

*Syntax* <OutType> Ifx\_IntLkUpCur\_<InTypeMn>\_<OutTypeMn> (

const <InType>\* X\_array, const <InType>\* Val\_array

Xin Input value

*Return value* <OutType> Entry point of the result array

**[SWS\_Ifx\_00046]** dIf (X\_array[0] < Xin < X\_array[N -1]), then

result shall be respective Y array element indicated by index.

index = lowest index for which (Xin < X\_array[index + 1]).

equations.

N Number of samples

*Description* This routine returns respective entry value of the result at position Xin based on below

**[SWS\_Ifx\_00047]** dInput value matches with one of the distribution array value then

34 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

X\_array Pointer to the X axis distribution array

Val\_array Pointer to the result axis distribution array

**TypeMn>** d

*Parameters (in)*

c

**[SWS\_Ifx\_00050]** dThe minimum value of N shall be 1c

35 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-35-0"></span>**[SWS\_Ifx\_00051]** dHere is the list of implemented routines.c

0x030 uint8 Ifx\_IntLkUpCur\_u8\_u8 ( uint8 , uint8, const uint8 \*,

0x031 uint16 Ifx\_IntLkUpCur\_u8\_u16 ( uint8 , uint8, const uint8 \*,

0x032 sint8 Ifx\_IntLkUpCur\_u8\_s8 ( uint8 , uint8, const uint8 \*,

0x033 sint16 Ifx\_IntLkUpCur\_u8\_s16 ( uint8 , uint8, const uint8 \*,

0x034 uint8 Ifx\_IntLkUpCur\_u16\_u8 ( uint16 , uint16, const uint16

0x036 sint8 Ifx\_IntLkUpCur\_u16\_s8 ( uint16 , uint16, const uint16

0x035 uint16 Ifx\_IntLkUpCur\_u16\_u16 ( uint16 , uint16, const

0x037 sint16 Ifx\_IntLkUpCur\_u16\_s16 ( uint16 , uint16, const

0x038 uint8 Ifx\_IntLkUpCur\_s8\_u8 ( sint8 , sint8, const sint8 \*,

0x039 uint16 Ifx\_IntLkUpCur\_s8\_u16 ( sint8 , sint8, const sint8 \*,

0x03A sint8 Ifx\_IntLkUpCur\_s8\_s8 ( sint8, sint8, const sint8 \*, const

0x03B sint16 Ifx\_IntLkUpCur\_s8\_s16 ( sint8, sint8, const sint8 \*,

0x03C uint8 Ifx\_IntLkUpCur\_s16\_u8 ( sint16, sint16, const sint16 \*,

0x03D uint16 Ifx\_IntLkUpCur\_s16\_u16 ( sint16, sint16, const sint16

0x03E sint8 Ifx\_IntLkUpCur\_s16\_s8 ( sint16, sint16, const sint16 \*,

0x03F sint16 Ifx\_IntLkUpCur\_s16\_s16 ( sint16, sint16, const sint16

0x0CF sint32 Ifx\_IntLkUpCur\_s32\_s32 ( sint32 Xin, sint32 N, const

0x0D0 uint32 Ifx\_IntLkUpCur\_u32\_u32 ( uint32 Xin, uint32 N, const

36 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

const uint8 \* )

const uint16 \* )

const sint8 \* )

const sint16 \* )

\*, const uint8 \* )

\*, const sint8 \* )

const uint8 \* )

const uint16 \* )

const sint16 \* )

const uint8 \* )

const sint8 \* )

\*, const uint16 \* )

\*, const sint16 \* )

sint32\* X\_array, const sint32\* Val\_array )

uint32\* X\_array, const uint32\* Val\_array )

sint8 \* )

uint16 \*, const uint16 \* )

uint16 \*, const sint16 \* )

Routine ID[hex] Routine prototype

**[SWS\_Ifx\_00055] Definition of API function Ifx\_IntIpoFixCur\_<InTypeMn>\_<Out**

<span id="page-36-0"></span>**8.5.2.3 Integrated fix-curve interpolation**

)

*Service ID [hex]* 0x040 to 0x043 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array [index] = Offset + index \* 2Shift

If Offset = 10, Shift = 2 and N = 5 then,

X\_array[5] = {10, 14, 18, 22, 26}c

If (Xin == X\_array[index])

*Service Name* Ifx\_IntIpoFixCur\_<InTypeMn>\_<OutTypeMn>

<InType> Xin, <InType> N,

<InType> Offset, <InType> Shift

*Return value* <OutType> Result of the Interpolation

**[SWS\_Ifx\_00057]** dIf (X\_array[0] < Xin < X\_array[N -1]), then

result shall be respective Y array element indicated by index.

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* RatioXc

**[SWS\_Ifx\_00058]** dInput value matches with one of the distribution array value then

37 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

index = lowest index for which (Xin < X\_array[index + 1]).

*Syntax* <OutType> Ifx\_IntIpoFixCur\_<InTypeMn>\_<OutTypeMn> (

const <InType>\* Val\_array,

Xin Input value

N Number of samples

*Description* This routine calculates interpolation of a curve at position Xin using below equations.

**[SWS\_Ifx\_00056]** dX axis distribution points shall be calculated based on Offset and

Val\_array Pointer to the result axis distribution array Offset Offset of the first sampling value for X-axis

point interval

Shift 'Shift' is the power of 2, (2ˆShift) represents X-axis distribution

**TypeMn>** d

*Parameters (in)*

c

Shift values.

38 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Result = Val\_array[index]c

**[SWS\_Ifx\_00059]** dIf (Xin < X\_array[0]) then,

**[SWS\_Ifx\_00060]** dIf (Xin > X\_array[N-1]) then,

<span id="page-38-0"></span>**8.5.2.4 Integrated fix-curve look up**

)

*Service ID [hex]* 0x045 to 0x048 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Ifx\_IntLkUpFixCur\_<InTypeMn>\_<OutTypeMn>

<InType> Xin, <InType> N,

<InType> Offset, <InType> Shift

*Syntax* <OutType> Ifx\_IntLkUpFixCur\_<InTypeMn>\_<OutTypeMn> (

const <InType>\* Val\_array,

Xin Input value

N Number of samples

Val\_array Pointer to the result axis distribution array 5

39 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**Mn>\_<OutTypeMn>** d

*Parameters (in)*

**[SWS\_Ifx\_00061]** dThe minimum value of N shall be 1c

<span id="page-38-1"></span>**[SWS\_Ifx\_00062]** dHere is the list of implemented routines.c

0x040 uint8 Ifx\_IntIpoFixCur\_u8\_u8 ( uint8, uint8, const uint8 \*,

0x041 uint16 Ifx\_IntIpoFixCur\_u16\_u16 (uint16, uint16, const

0x042 sint8 Ifx\_IntIpoFixCur\_s8\_s8 ( sint8, sint8, const sint8 \*,

0x043 sint16 Ifx\_IntIpoFixCur\_s16\_s16 ( sint16, sint16, const

0x0D2 uint32 Ifx\_IntIpoFixCur\_u32\_u32 ( uint32 Xin, uint32 N,

0x0D1 sint32 Ifx\_IntIpoFixCur\_s32\_s32 ( sint32 Xin, sint32 N, const

**[SWS\_Ifx\_00070] Definition of API function Ifx\_IntLkUpFixCur\_<InType**

uint8, uint8)

sint8, sint8)

uint16 \*, uint16, uint16)

sint16 \*, sint16, sint16)

sint32\* Val\_array, sint32 offset, sint32 shift)

const uint32\* Val\_array, uint32 offset, uint32 shift)

Routine ID[hex] Routine prototype

Result = Val\_array[0]c

Result = Val\_array[N-1]c

4

*Description* This routine returns respective entry value of the result distribution array at position Xin based

**[SWS\_Ifx\_00071]** dX axis distribution points shall be calculated based on Offset and

**[SWS\_Ifx\_00073]** dInput value matches with one of the distribution array value then

40 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

*Return value* <OutType> Entry point of the result array

**[SWS\_Ifx\_00072]** dIf (X\_array[0] < Xin < X\_array[N -1]), then

result shall be respective Y array element indicated by index.

index = lowest index for which (Xin < X\_array[index + 1]).

on below equations.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array [index] = Offset + index \* 2Shift

If Offset = 10, Shift = 2 and N = 5 then,

X\_array[5] = {10, 14, 18, 22, 26}c

Result = Val\_array[index]c

If (Xin == X\_array[index]) then,

**[SWS\_Ifx\_00074]** dIf (Xin < X\_array[0]) then,

**[SWS\_Ifx\_00075]** dIf (Xin > X\_array[N-1]) then,

**[SWS\_Ifx\_00076]** dThe minimum value of N shall be 1c

<span id="page-39-0"></span>**[SWS\_Ifx\_00077]** dHere is the list of implemented routinesc

Result = Val\_array[index]c

Result = Val\_array[0]c

Result = Val\_array[N-1]c

c

Shift values.

Offset Offset of the first sampling value for X-axis

point interval

Shift 'Shift' is the power of 2, (2ˆShift) represents X-axis distribution

const sint32\* Val\_array, sint32 offset, sint32 shift)

const uint32\* Val\_array, uint32 offset, uint32 shift)

Routine ID[hex] Routine prototype

0x045 uint8 Ifx\_IntLkUpFixCur\_u8\_u8 (uint8, uint8, const uint8 \*,

0x046 uint16 Ifx\_IntLkUpFixCur\_u16\_u16 (uint16, uint16, const

0x047 sint8 Ifx\_IntLkUpFixCur\_s8\_s8 (sint8, sint8, const sint8 \*,

0x048 sint16 Ifx\_IntLkUpFixCur\_s16\_s16 (sint16, sint16, const

0x0D3 sint32 Ifx\_IntLkUpFixCur\_s32\_s32 (sint32 Xin, sint32 N,

0x0D4 uint32 Ifx\_IntLkUpFixCur\_u32\_u32 (uint32 Xin, uint32 N,

41 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint8, uint8)

sint8, sint8)

uint16 \*, uint16, uint16)

sint16 \*, sint16, sint16)

<span id="page-41-0"></span>**8.5.2.5 Integrated fix- I curve interpolation**

)

*Service ID [hex]* 0x04A to 0x04D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array [index] = offset + index \* Interval

If Offset = 5, Interval = 12 and N = 5 then,

X\_array[5] = {5, 17, 29, 41, 53}c

If (Xin == X\_array[index])

Interval values.

*Service Name* Ifx\_IntIpoFixICur\_<InTypeMn>\_<OutTypeMn>

<InType> Xin, <InType> N,

<InType> Offset, <InType> Interval

*Return value* <OutType> Result of the Interpolation

**[SWS\_Ifx\_00082]** dIf (X\_array[0] < Xin < X\_array[N -1]), then

result shall be respective Y array element indicated by index.

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* RatioXc

**[SWS\_Ifx\_00083]** dInput value matches with one of the distribution array value then

42 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

index = lowest index for which (Xin < X\_array[index + 1]).

*Syntax* <OutType> Ifx\_IntIpoFixICur\_<InTypeMn>\_<OutTypeMn> (

const <InType>\* Val\_array,

Xin Input value

N Number of samples

*Description* This routine calculates interpolation of a curve at position Xin using below equations.

**[SWS\_Ifx\_00081]** dX axis distribution points shall be calculated based on Offset and

Val\_array Pointer to the result axis distribution array Offset Offset of the first sampling value for X-axis

Interval represents X-axis distribution point fix interval

**TypeMn>** d

*Parameters (in)*

c

**[SWS\_Ifx\_00080] Definition of API function Ifx\_IntIpoFixICur\_<InTypeMn>\_<Out**

43 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Result = Val\_array[index]c

**[SWS\_Ifx\_00084]** dIf (Xin < X\_array[0]) then,

**[SWS\_Ifx\_00085]** dIf (Xin > X\_array[N-1]) then,

<span id="page-43-0"></span>**8.5.2.6 Integrated fix- I curve look up**

)

*Service ID [hex]* 0x050 to 0x053 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Ifx\_IntLkUpFixICur\_<InTypeMn>\_<OutTypeMnt>

<InType> Xin, <InType> N,

<InType> Offset, <InType> Interval

*Syntax* <OutType> Ifx\_IntLkUpFixICur\_<InTypeMn>\_<OutTypeMnt> (

const <InType>\* Val\_array,

Xin Input value

N Number of samples

Val\_array Pointer to the result axis distribution array 5

44 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**Mn>\_<OutTypeMnt>** d

*Parameters (in)*

**[SWS\_Ifx\_00086]** dThe minimum value of N shall be 1c

<span id="page-43-1"></span>**[SWS\_Ifx\_00087]** dHere is the list of implemented routines.c

0x04A uint8 Ifx\_IntIpoFixICur\_u8\_u8 ( uint8, uint8, const uint8 \*,

0x04B uint16 Ifx\_IntIpoFixICur\_u16\_u16 (uint16, uint16, const

0x04C sint8 Ifx\_IntIpoFixICur\_s8\_s8 ( sint8, sint8, const sint8 \*,

0x04D sint16 Ifx\_IntIpoFixICur\_s16\_s16 ( sint16, sint16, const

0x0D5 sint32 Ifx\_IntIpoFixICur\_s32\_s32 ( sint32 Xin, sint32 N,

0x0D6 uint32 Ifx\_IntIpoFixICur\_u32\_u32 ( uint32 Xin, uint32 N,

**[SWS\_Ifx\_00090] Definition of API function Ifx\_IntLkUpFixICur\_<InType**

uint8, uint8)

sint8, sint8)

uint16 \*, uint16, uint16)

sint16 \*, sint16, sint16)

const sint32 \* Val\_array, sint32 offset, sint32 Interval)

const uint32 \* Val\_array, uint32 offset, uint32 Interval)

Routine ID[hex] Routine prototype

Result = Val\_array[0]c

Result = Val\_array[N-1]c

4

*Description* This routine returns respective entry value of the result distribution array at position Xin based

**[SWS\_Ifx\_00091]** dX axis distribution points shall be calculated based on Offset and

**[SWS\_Ifx\_00093]** dInput value matches with one of the distribution array value then

45 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

*Return value* <OutType> Entry point of the result array

**[SWS\_Ifx\_00092]** dIf (X\_array[0] < Xin < X\_array[N -1]), then

result shall be respective Y array element indicated by index.

index = lowest index for which (Xin < X\_array[index + 1]).

on below equations.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array [index] = offset + index \* Interval

If Offset = 5, Interval = 12 and N = 5 then,

**[SWS\_Ifx\_00094]** dIf (Xin < X\_array[0]) then,

**[SWS\_Ifx\_00095]** dIf (Xin > X\_array[N-1]) then,

**[SWS\_Ifx\_00096]** dThe minimum value of N shall be 1c

<span id="page-44-0"></span>**[SWS\_Ifx\_00097]** dHere is the list of implemented routines.c

X\_array[5] = {5, 17, 29, 41, 53}c

Result = Val\_array[index]c

If (Xin == X\_array[index])

Result = Val\_array[index]c

Result = Val\_array[0]c

Result = Val\_array[N-1]c

Interval values.

c

Offset Offset of the first sampling value for X-axis Interval represents X-axis distribution point fix interval

const sint32 \* Val\_array, sint32 offset, sint32 Interval)

const uint32 \* Val\_array, uint32 offset, uint32 Interval)

Routine ID[hex] Routine prototype

0x050 uint8 Ifx\_IntLkUpFixICur\_u8\_u8 ( uint8, uint8, const uint8 \*,

0x051 uint16 Ifx\_IntLkUpFixICur\_u16\_u16 (uint16, uint16, const

0x052 sint8 Ifx\_IntLkUpFixICur\_s8\_s8 ( sint8, sint8, const sint8 \*,

0x053 sint16 Ifx\_IntLkUpFixICur\_s16\_s16 ( sint16, sint16, const

0x0D7 sint32 Ifx\_IntLkUpFixICur\_s32\_s32 ( sint32 Xin, sint32 N,

0x0D8 uint32 Ifx\_IntLkUpFixICur\_u32\_u32 ( uint32 Xin, uint32 N,

46 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint8, uint8)

sint8, sint8)

uint16 \*, uint16, uint16)

sint16 \*, sint16, sint16)

**[SWS\_Ifx\_00098] Definition of API function Ifx\_IntIpoMap\_<InTypeMn><InType**

*Syntax* <OutType> Ifx\_IntIpoMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

Xin Input value for X axis Yin Input value for Y axis Nx Number of X axis samples Ny Number of Y axis samples

X\_array Pointer to the X axis distribution array Y\_array Pointer to the Y axis distribution array

*Description* This routine calculates Interpolation of a map at position X and Y using below equations.

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])c

47 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Val\_array Pointer to the result axis distribution array

const <InType>\* X\_array, const <InType>\* Y\_array, const <InType>\* Val\_array

*Return value* <OutType> Result of the Map Interpolation

<span id="page-46-0"></span>**8.5.2.7 Integrated map interpolation**

)

*Service ID [hex]* 0x060 to 0x087 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00099]** dIndex calculation :

BaseIndex = IndexX \* Ny + indexYc

**[SWS\_Ifx\_00100]** dRatio calculation :

UpperY = Val\_array [BaseIndex + 1]

**[SWS\_Ifx\_00101]** dLowerY = Val\_array [BaseIndex]

*Service Name* Ifx\_IntIpoMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

**Mn>\_<OutTypeMn>** d

*Parameters (in)*

c

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioXc

**[SWS\_Ifx\_00102]** dIf (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

**[SWS\_Ifx\_00103]** dIf (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex]) \*

48 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**[SWS\_Ifx\_00104]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

LowerY = Val\_array [BaseIndex + Ny]

ray[indexY+1])

ray[indexX+1])

Result = Val\_array [BaseIndex]c

**[SWS\_Ifx\_00105]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00106]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00107]** dIf Yin < Y\_array[0], then

**[SWS\_Ifx\_00108]** dIf Yin > Y\_array[Ny-1], then

RatioYc

RatioXc

indexX = 0,

RatioX = 0c

indexX = Nx - 1,

RatioX = 0c

indexY = 0,

RatioY = 0c

indexY = Ny - 1,

RatioY = 0c

UpperY = Val\_array [BaseIndex + Ny + 1]

const uint16 \*, const uint8 \*, const uint8 \* )

const uint16 \*, const uint8 \*, const sint8 \* )

uint16, const uint16 \*, const uint8 \*, const uint16 \* )

uint16, const uint16 \*, const uint8 \*, const sint16 \* )

uint16, const uint16 \*, const uint16 \*, const uint8 \* )

uint16, const uint16 \*, const uint16 \*, const uint16 \* )

uint16, const uint16 \*, const uint16 \*, const sint8 \* )

uint16, const uint16 \*, const uint16 \*, const sint16 \* )

uint16, const uint16 \*, const sint8 \*, const uint16 \* )

uint16, const uint16 \*, const sint8 \*, const sint16 \* )

uint16, const uint16 \*, const sint16 \*, const uint8 \* )

uint16, const uint16 \*, const sint16 \*, const uint16 \* )

uint16, const uint16 \*, const sint16 \*, const sint8 \* )

uint16, const uint16 \*, const sint16 \*, const sint16 \* )

sint16, const sint16 \*, const uint8 \*, const uint16 \* )

sint16, const sint16 \*, const uint8 \*, const sint16 \* )

sint16, const sint16 \*, const sint8 \*, const uint16 \* )

const sint16 \*, const uint8 \*, const uint8 \* )

const sint16 \*, const uint8 \*, const sint8 \* )

const sint16 \*, const sint8 \*, const uint8 \* )

const sint16 \*, const sint8 \*, const sint8 \* )

const uint16 \*, const sint8 \*, const uint8 \* )

const uint16 \*, const sint8 \*, const sint8 \* )

**[SWS\_Ifx\_00109]** dThe minimum value of Nx and Ny shall be 1c

0x060 uint8 Ifx\_IntIpoMap\_u16u8\_u8 (uint16, uint8, uint16, uint16,

0x062 sint8 Ifx\_IntIpoMap\_u16u8\_s8 (uint16, uint8, uint16, uint16,

0x061 uint16 Ifx\_IntIpoMap\_u16u8\_u16 (uint16, uint8, uint16,

0x063 sint16 Ifx\_IntIpoMap\_u16u8\_s16 (uint16, uint8, uint16,

0x064 uint8 Ifx\_IntIpoMap\_u16u16\_u8 (uint16, uint16, uint16,

0x065 uint16 Ifx\_IntIpoMap\_u16u16\_u16 (uint16, uint16, uint16,

0x066 sint8 Ifx\_IntIpoMap\_u16u16\_s8 (uint16, uint16, uint16,

0x067 sint16 Ifx\_IntIpoMap\_u16u16\_s16 (uint16, uint16, uint16,

0x068 uint8 Ifx\_IntIpoMap\_u16s8\_u8 (uint16, sint8, uint16, uint16,

0x06A sint8 Ifx\_IntIpoMap\_u16s8\_s8 (uint16, sint8, uint16, uint16,

0x069 uint16 Ifx\_IntIpoMap\_u16s8\_u16 (uint16, sint8, uint16,

0x06B sint16 Ifx\_IntIpoMap\_u16s8\_s16 (uint16, sint8, uint16,

0x06C uint8 Ifx\_IntIpoMap\_u16s16\_u8 (uint16, sint16, uint16,

0x06D uint16 Ifx\_IntIpoMap\_u16s16\_u16 (uint16, sint16, uint16,

0x06E sint8 Ifx\_IntIpoMap\_u16s16\_s8 (uint16, sint16, uint16,

0x06F sint16 Ifx\_IntIpoMap\_u16s16\_s16 (uint16, sint16, uint16,

0x070 uint8 Ifx\_IntIpoMap\_s16u8\_u8 (sint16, uint8, sint16, sint16,

0x072 sint8 Ifx\_IntIpoMap\_s16u8\_s8 (sint16, uint8, sint16, sint16,

0x074 uint8 Ifx\_IntIpoMap\_s16s8\_u8 (sint16, sint8, sint16, sint16,

0x076 sint8 Ifx\_IntIpoMap\_s16s8\_s8 (sint16, sint8, sint16, sint16,

5

49 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

0x071 uint16 Ifx\_IntIpoMap\_s16u8\_u16 (sint16, uint8, sint16,

0x073 sint16 Ifx\_IntIpoMap\_s16u8\_s16 (sint16, uint8, sint16,

0x075 uint16 Ifx\_IntIpoMap\_s16s8\_u16 (sint16, sint8, sint16,

<span id="page-48-0"></span>**[SWS\_Ifx\_00110]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

sint16, const sint16 \*, const sint8 \*, const sint16 \* )

sint16, const sint16 \*, const sint16 \*, const uint8 \* )

sint16, const sint16 \*, const sint16 \*, const uint16 \* )

sint16, const sint16 \*, const sint16 \*, const sint8 \* )

sint16, const sint16 \*, const sint16 \*, const sint16 \* )

uint8 \*, const uint8 \*, const uint8 \* )

uint8 \*, const uint8 \*, const sint8 \* )

uint8 \*, const sint8 \*, const uint8 \* )

uint8 \*, const sint8 \*, const sint8 \* )

sint8 \*, const sint8 \*, const uint8 \* )

sint8 \*, const sint8 \*, const sint8 \* )

Y\_array, const sint32 \* Val\_array)

Y\_array, const uint32 \* Val\_array)

const uint8 \*, const uint8 \*, const uint16 \* )

const uint8 \*, const uint8 \*, const sint16 \* )

const uint8 \*, const sint8 \*, const uint16 \* )

const uint8 \*, const sint8 \*, const sint16 \* )

const sint8 \*, const sint8 \*, const uint16 \* )

const sint8 \*, const sint8 \*, const sint16 \* )

sint32 Nx, sint32 Ny, const sint32 \* X\_array, const sint32 \*

uint32 Nx, uint32 Ny, const uint32 \* X\_array, const uint32 \*

4

0x077 sint16 Ifx\_IntIpoMap\_s16s8\_s16 (sint16, sint8, sint16,

0x078 uint8 Ifx\_IntIpoMap\_s16s16\_u8 (sint16, sint16, sint16,

0x079 uint16 Ifx\_IntIpoMap\_s16s16\_u16 (sint16, sint16, sint16,

0x07A sint8 Ifx\_IntIpoMap\_s16s16\_s8 (sint16, sint16, sint16,

0x07B sint16 Ifx\_IntIpoMap\_s16s16\_s16 (sint16, sint16, sint16,

0x07D uint16 Ifx\_IntIpoMap\_u8u8\_u16 (uint8, uint8, uint8, uint8,

0x07F sint16 Ifx\_IntIpoMap\_u8u8\_s16 (uint8, uint8, uint8, uint8,

0x081 uint16 Ifx\_IntIpoMap\_u8s8\_u16 (uint8, sint8, uint8, uint8,

0x083 sint16 Ifx\_IntIpoMap\_u8s8\_s16 (uint8, sint8, uint8, uint8,

0x085 uint16 Ifx\_IntIpoMap\_s8s8\_u16 (sint8, sint8, sint8, sint8,

0x087 sint16 Ifx\_IntIpoMap\_s8s8\_s16 (sint8, sint8, sint8, sint8,

0x0D9 sint32 Ifx\_IntIpoMap\_s32s32\_s32 (sint32 Xin, sint32 Yin,

0x0DA uint32 Ifx\_IntIpoMap\_u32u32\_u32 (uint32 Xin, uint32 Yin,

50 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

0x07C uint8 Ifx\_IntIpoMap\_u8u8\_u8 (uint8, uint8, uint8, uint8, const

0x07E sint8 Ifx\_IntIpoMap\_u8u8\_s8 (uint8, uint8, uint8, uint8, const

0x080 uint8 Ifx\_IntIpoMap\_u8s8\_u8 (uint8, sint8, uint8, uint8, const

0x082 sint8 Ifx\_IntIpoMap\_u8s8\_s8 (uint8, sint8, uint8, uint8, const

0x084 uint8 Ifx\_IntIpoMap\_s8s8\_u8 (sint8, sint8, sint8, sint8, const

0x086 sint8 Ifx\_IntIpoMap\_s8s8\_s8 (sint8, sint8, sint8, sint8, const

Routine ID[hex] Routine prototype

**[SWS\_Ifx\_00111] Definition of API function Ifx\_IntLkUpMap\_<InTypeMn><InType**

*Syntax* <OutType> Ifx\_IntLkUpMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

Xin Input value for X axis Yin Input value for Y axis Nx Number of X axis samples Ny Number of Y axis samples

X\_array Pointer to the X axis distribution array Y\_array Pointer to the Y axis distribution array

*Description* This routine returns respective entry value of the result distribution array at position Xin and Yin

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

51 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Val\_array Pointer to the result axis distribution array

*Service Name* Ifx\_IntLkUpMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

*Return value* <OutType> Entry point of the result array

based on below equations.

const <InType>\* X\_array, const <InType>\* Y\_array, const <InType>\* Val\_array

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

)

*Service ID [hex]* 0x08A to 0x08D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00112]** dIndex calculation:

BaseIndex = IndexX \* Ny + indexYc

**[SWS\_Ifx\_00113]** dRatio calculation:

if (indexX < (Nx - 1))

c

else

RatioX = 0

<span id="page-50-0"></span>**8.5.2.8 Integrated map look-up**

**Mn>\_<OutTypeMn>** d

*Parameters (in)*

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

**[SWS\_Ifx\_00116]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

**[SWS\_Ifx\_00114]** dif(RatioX < 0.5 && RatioY < 0.5) then

if (indexY < (Ny - 1))

Result = Val\_array [BaseIndex]

if(RatioX ≥ 0.5 && RatioY < 0.5) then

Result = Val\_array [BaseIndex + Ny]

if(RatioX < 0.5 && RatioY ≥ 0.5) then

if(RatioX ≥ 0.5 && RatioY ≥ 0.5) then

Result = Val\_array [BaseIndex + Ny + 1]c

**[SWS\_Ifx\_00117]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00118]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00119]** dIf Yin < Y\_array[0], then

**[SWS\_Ifx\_00120]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00121]** dThe minimum value of Nx and Ny shall be 1c

52 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-51-0"></span>**[SWS\_Ifx\_00122]** dHere is the list of implemented routines.c

Result = Val\_array [BaseIndex + 1]

Result = Val\_array [BaseIndex]c

else

RatioY = 0c

indexX = 0c

indexY = 0c

indexX = Nx - 1c

indexY = Ny - 1c

const uint8 \*, const uint8 \*, const uint8 \*)

const sint8 \*, const sint8 \*, const sint8 \*)

Y\_array, const sint32 \* Val\_array)

Y\_array, const uint32 \* Val\_array)

uint16, const uint16 \*, const uint16 \*, const uint16 \*)

sint16, const sint16 \*, const sint16 \*, const sint16 \*)

sint32 Nx, sint32 Ny, const sint32 \* X\_array, const sint32 \*

uint32 Nx, uint32 Ny, const uint32 \* X\_array, const uint32 \*

Routine ID[hex] Routine prototype

0x08A uint8 Ifx\_IntLkUpMap\_u8u8\_u8(uint8, uint8, uint8, uint8,

0x08B sint8 Ifx\_IntLkUpMap\_s8s8\_s8 (sint8, sint8, sint8, sint8,

0x08C uint16 Ifx\_IntLkUpMap\_u16u16\_u16 (uint16, uint16, uint16,

0x08D sint16 Ifx\_IntLkUpMap\_s16s16\_s16 (sint16, sint16, sint16,

0x0DB sint32 Ifx\_IntLkUpMap\_s32s32\_s32 (sint32 Xin, sint32 Yin,

0x0DC uint32 Ifx\_IntLkUpMap\_u32u32\_u32 (uint32 Xin, uint32 Yin,

53 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-53-0"></span>**8.5.2.9 Integrated map look-up without rounding**

*Service Name* Ifx\_IntLkUpBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* X\_array, const <InType>\* Y\_array, const <InType>\* Val\_array

*Return value* <OutType> Entry point of the result array

based on below equations.

**[SWS\_Ifx\_00214]** dReturn Value = Val\_array [BaseIndex]c

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

)

*Service ID [hex]* 0x0AA to 0x0AD *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00212]** dIndex calculation:

BaseIndex = IndexX \* Ny + indexYc

Result = Val\_array [BaseIndex]c

**[SWS\_Ifx\_00217]** dIf Xin < X\_array[0], then

c

*Parameters (in)*

**TypeMn>\_<OutTypeMn>** d

**[SWS\_Ifx\_00211] Definition of API function Ifx\_IntLkUpBaseMap\_<InTypeMn><In**

*Syntax* <OutType> Ifx\_IntLkUpBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

Xin Input value for X axis Yin Input value for Y axis Nx Number of X axis samples Ny Number of Y axis samples

X\_array Pointer to the X axis distribution array Y\_array Pointer to the Y axis distribution array

*Description* This routine returns respective entry value of the result distribution array at position Xin and Yin

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

**[SWS\_Ifx\_00216]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

54 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Val\_array Pointer to the result axis distribution array

uint8, const uint8 \*, const uint8 \*, const uint8 \*)

sint8, const sint8 \*, const sint8 \*, const sint8 \*)

\* Y\_array, const sint32 \* Val\_array)

uint32 \* Y\_array, const uint32 \* Val\_array)

uint16, uint16, const uint16 \*, const uint16 \*, const uint16 \*)

sint16, sint16, const sint16 \*, const sint16 \*, const sint16 \*)

Yin, sint32 Nx, sint32 Ny, const sint32 \* X\_array, const sint32

Yin, uint32 Nx, uint32 Ny, const uint32 \* X\_array, const

indexX = 0c

indexY = 0c

indexX = Nx - 1c

indexY = Ny - 1c

**[SWS\_Ifx\_00218]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00219]** dIf Yin < Y\_array[0], then

**[SWS\_Ifx\_00220]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00221]** dThe minimum value of Nx and Ny shall be 1c

0x0AA uint8 Ifx\_IntLkUpBaseMap\_u8u8\_u8(uint8, uint8, uint8,

0x0AB sint8 Ifx\_IntLkUpBaseMap\_s8s8\_s8 (sint8, sint8, sint8,

0x0AC uint16 Ifx\_IntLkUpBaseMap\_u16u16\_u16 (uint16, uint16,

0x0AD sint16 Ifx\_IntLkUpBaseMap\_s16s16\_s16 (sint16, sint16,

0x0DD sint32 Ifx\_IntLkUpBaseMap\_s32s32\_s32 (sint32 Xin, sint32

0x0DE uint32 Ifx\_IntLkUpBaseMap\_u32u32\_u32 (uint32 Xin, uint32

55 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-54-0"></span>**[SWS\_Ifx\_00222]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

**[SWS\_Ifx\_00123] Definition of API function Ifx\_IntIpoFixMap\_<InTypeMn><In**

*Syntax* <OutType> Ifx\_IntIpoFixMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

Xin Input value for X axis Yin Input value for Y axis Nx Number to X axis samples Ny Number to Y axis samples

Val\_array Pointer to the result axis distribution array OffsetX Offset of the first sampling value for X-axis

point interval OffsetY Offset of the first sampling value for Y-axis

point interval

*Description* This routine calculates Interpolation of a map at position X and Y using below equations.

**[SWS\_Ifx\_00124]** dX and Y axis distribution points shall be calculated based on Offset

56 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

ShiftX 'Shift' is the power of 2, (2ˆShiftX) represents X-axis distribution

ShiftY 'Shift' is the power of 2, (2ˆShiftY) represents Y-axis distribution

const <InType>\* Val\_array,

<span id="page-55-0"></span>**8.5.2.10 Integrated fix- map interpolation**

)

*Service ID [hex]* 0x090 to 0x093 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array[index] = OffsetX + index \* 2ShiftX

Y\_array[index] = OffsetY + index \* 2ShiftY

axis = {10, 14, 18, 22, 26} (applicable to X and Y axis)c

If Offset = 10, Shift = 2 and N = 5 then,

**[SWS\_Ifx\_00125]** dIndex calculation :

and Shift values.

c

*Parameters (in)*

*Service Name* Ifx\_IntIpoFixMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

<InType> OffsetX, <InType> ShiftX, <InType> OffsetY, <InType> ShiftY

*Return value* <OutType> Result of the Interpolation

<InType> Xin, <InType> Yin, <InType> Nx, <inType> Ny,

**TypeMn>\_<OutTypeMn>** d

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])c

**[SWS\_Ifx\_00128]** dIf (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

**[SWS\_Ifx\_00129]** dIf (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex]) \*

57 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**[SWS\_Ifx\_00130]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

BaseIndex = IndexX \* Ny + indexYc

**[SWS\_Ifx\_00126]** dRatio calculation :

UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + Ny]

ray[indexY+1])

ray[indexX+1])

Result = Val\_array [BaseIndex]c

**[SWS\_Ifx\_00131]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00132]** dIf Xin > X\_array[Nx-1], then

RatioYc

RatioXc

indexX = 0,

RatioX = 0c

indexX = Nx - 1,

UpperY = Val\_array [BaseIndex + Ny + 1]

**[SWS\_Ifx\_00127]** dLowerY = Val\_array [BaseIndex]

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioXc

RatioX = 0c

indexY = 0,

RatioY = 0c

**[SWS\_Ifx\_00133]** dIf Yin < Y\_array[0], then

58 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

const uint8 \*, uint8, uint8, uint8, uint8)

const sint8 \*, sint8, sint8, sint8, sint8)

sint32 ShiftX, sint32 offsetY, sint32 shiftY)

uint32 ShiftX, uint32 offsetY, uint32 shiftY)

uint16, uint16, const uint16 \*, uint16, uint16, uint16, uint16)

sint32 Nx, sint32 Ny, const sint32 \* Val\_array, sint32 offsetX,

uint32 Nx, uint32 Ny, const uint32 \* Val\_array, uint32 offsetX,

sint16, const sint16 \*, sint16, sint16, sint16, sint16)

**[SWS\_Ifx\_00134]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00135]** dThe minimum value of Nx and Ny shall be 1c

0x090 uint8 Ifx\_IntIpoFixMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8,

0x092 sint8 Ifx\_IntIpoFixMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8,

0x093 sint16 Ifx\_IntIpoFixMap\_s16s16\_s16 ( sint16, sint16, sint16,

0x0DF sint32 Ifx\_IntIpoFixMap\_s32s32\_s32 (sint32 Xin, sint32 Yin,

0x0E0 uint32 Ifx\_IntIpoFixMap\_u32u32\_u32 (uint32 Xin, uint32 Yin,

**[SWS\_Ifx\_00139] Definition of API function Ifx\_IntLkUpFixMap\_<InTypeMn><In**

5

59 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

*Syntax* <OutType> Ifx\_IntLkUpFixMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

*Service Name* Ifx\_IntLkUpFixMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

<InType> OffsetX, <InType> ShiftX, <InType> OffsetY, <InType> ShiftY

const <InType>\* Val\_array,

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

*Parameters (in)* Xin Input value for X axis

0x091 uint16 Ifx\_IntIpoFixMap\_u16u16\_u16 ( uint16, uint16,

<span id="page-58-1"></span>**[SWS\_Ifx\_00136]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

<span id="page-58-0"></span>**8.5.2.11 Integrated fix- map look up**

)

*Service ID [hex]* 0x095 to 0x098 *Sync/Async* Synchronous *Reentrancy* Reentrant

**TypeMn>\_<OutTypeMn>** d

indexY = Ny - 1,

RatioY = 0c

4

Val\_array Pointer to the result axis distribution array OffsetX Offset of the first sampling value for X-axis

point interval OffsetY Offset of the first sampling value for Y-axis

point interval

*Description* This routine returns respective entry value of the result distribution array at position Xin and Yin

**[SWS\_Ifx\_00140]** dX and Y axis distribution points shall be calculated based on Offset

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

60 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

ShiftX 'Shift' is the power of 2, (2ˆShiftX) represents X-axis distribution

ShiftY 'Shift' is the power of 2, (2ˆShiftY) represents Y-axis distribution

Yin Input value for Y axis Nx Number to X axis samples Ny Number to Y axis samples

*Return value* <OutType> Entry point of the result array

based on below equations.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array[index] = offsetX + index \* 2ShiftX

Y\_array[index] = offsetY + index \* 2ShiftY

axis = {10, 14, 18, 22, 26} (applicable to X and Y axis)c

If Offset = 10, shift = 2 and N = 5 then,

**[SWS\_Ifx\_00141]** dIndex calculation:

BaseIndex = IndexX \* Ny + indexYc

**[SWS\_Ifx\_00143]** dRatio calculation:

if (indexX < (Nx - 1))

if (indexY < (Ny - 1))

else

RatioX = 0

and Shift values.

c

else

RatioY = 0c

indexX = 0c

indexY = 0c

indexX = Nx - 1c

indexY = Ny - 1c

Result = Val\_array [BaseIndex]

if(RatioX ≥ 0.5 && RatioY < 0.5) then

Result = Val\_array [BaseIndex + Ny]

if(RatioX < 0.5 && RatioY ≥ 0.5) then

if(RatioX ≥ 0.5 && RatioY ≥ 0.5) then

Result = Val\_array [BaseIndex + Ny + 1]c

**[SWS\_Ifx\_00146]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00147]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00148]** dIf Yin < Y\_array[0], then

**[SWS\_Ifx\_00149]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00150]** dThe minimum value of Nx and Ny shall be 1c

61 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-60-0"></span>**[SWS\_Ifx\_00151]** dHere is the list of implemented routines.c

Result = Val\_array [BaseIndex + 1]

Result = Val\_array [BaseIndex]c

**[SWS\_Ifx\_00144]** dif(RatioX < 0.5 && RatioY < 0.5) then

**[SWS\_Ifx\_00145]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

uint16, uint16, const uint16 \*, uint16, uint16, uint16, uint16)

sint16, sint16, const sint16 \*, sint16, sint16, sint16, sint16)

Yin, sint32 Nx, sint32 Ny, const sint32 \* Val\_array, sint32 offsetX, sint32 ShiftX, sint32 offsetY, sint32 shiftY)

Yin, uint32 Nx, uint32 Ny, const uint32 \* Val\_array, uint32 offsetX, uint32 ShiftX, uint32 offsetY, uint32 shiftY)

const uint8 \*, uint8, uint8, uint8, uint8)

const sint8 \*, sint8, sint8, sint8, sint8)

Routine ID[hex] Routine prototype

0x095 uint8 Ifx\_IntLkUpFixMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8,

0x097 sint8 Ifx\_IntLkUpFixMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8,

0x096 uint16 Ifx\_IntLkUpFixMap\_u16u16\_u16 ( uint16, uint16,

0x098 sint16 Ifx\_IntLkUpFixMap\_s16s16\_s16 ( sint16, sint16,

0x0E1 sint32 Ifx\_IntLkUpFixMap\_s32s32\_s32 (sint32 Xin, sint32

0x0E2 uint32 Ifx\_IntLkUpFixMap\_u32u32\_u32 (uint32 Xin, uint32

62 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-62-0"></span>**8.5.2.12 Integrated fix- map look up without rounding**

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

<InType> OffsetX, <InType> ShiftX, <InType> OffsetY, <InType> ShiftY

*Return value* <OutType> Entry point of the result array

based on below equations.

*Service Name* Ifx\_IntLkUpFixBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

Xin Input value for X axis Yin Input value for Y axis Nx Number to X axis samples Ny Number to Y axis samples

Val\_array Pointer to the result axis distribution array OffsetX Offset of the first sampling value for X-axis

point interval OffsetY Offset of the first sampling value for Y-axis

point interval

*Description* This routine returns respective entry value of the result distribution array at position Xin and Yin

**[SWS\_Ifx\_00226]** dX and Y axis distribution points shall be calculated based on Offset

63 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

ShiftX 'Shift' is the power of 2, (2ˆShiftX) represents X-axis distribution

ShiftY 'Shift' is the power of 2, (2ˆShiftY) represents Y-axis distribution

**Mn><InTypeMn>\_<OutTypeMn>** d

)

*Service ID [hex]* 0x0B0 to 0x0B3 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array[index] = offsetX + index \* 2ShiftX

Y\_array[index] = offsetY + index \* 2ShiftY

axis = {10, 14, 18, 22, 26} (applicable to X and Y axis)c

If Offset = 10, shift = 2 and N = 5 then,

**[SWS\_Ifx\_00227]** dIndex calculation:

and Shift values.

c

*Parameters (in)*

**[SWS\_Ifx\_00225] Definition of API function Ifx\_IntLkUpFixBaseMap\_<InType**

*Syntax* <OutType> Ifx\_IntLkUpFixBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

**[SWS\_Ifx\_00230]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

**[SWS\_Ifx\_00229]** dReturn Value = Val\_array [BaseIndex]c

BaseIndex = IndexX \* Ny + indexYc

Result = Val\_array [BaseIndex]c

indexX = 0c

indexY = 0c

indexX = Nx - 1c

indexY = Ny - 1c

**[SWS\_Ifx\_00231]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00232]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00233]** dIf Yin < Y\_array[0], then

**[SWS\_Ifx\_00234]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00235]** dThe minimum value of Nx and Ny shall be 1c

0x0B0 uint8 Ifx\_IntLkUpFixBaseMap\_u8u8\_u8 ( uint8, uint8, uint8,

0x0B1 uint16 Ifx\_IntLkUpFixBaseMap\_u16u16\_u16 ( uint16, uint16,

0x0B2 sint8 Ifx\_IntLkUpFixBaseMap\_s8s8\_s8 ( sint8, sint8, sint8,

0x0B3 sint16 Ifx\_IntLkUpFixBaseMap\_s16s16\_s16 ( sint16, sint16,

0x0E3 sint32 Ifx\_IntLkUpFixBaseMap\_s32s32\_s32 (sint32 Xin,

0x0E4 uint32 Ifx\_IntLkUpFixBaseMap\_u32u32\_u32 (uint32 Xin,

64 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint8, const uint8 \*, uint8, uint8, uint8, uint8)

sint8, const sint8 \*, sint8, sint8, sint8, sint8)

uint16, uint16, const uint16 \*, uint16, uint16, uint16, uint16)

sint16, sint16, const sint16 \*, sint16, sint16, sint16, sint16)

sint32 Yin, sint32 Nx, sint32 Ny, const sint32 \* Val\_array, sint32 offsetX, sint32 ShiftX, sint32 offsetY, sint32 shiftY)

uint32 Yin, uint32 Nx, uint32 Ny, const uint32 \* Val\_array, uint32 offsetX, uint32 ShiftX, uint32 offsetY, uint32 shiftY)

<span id="page-63-0"></span>**[SWS\_Ifx\_00236]** dHere is the list of implemented routinesc

Routine ID[hex] Routine prototype

<span id="page-64-0"></span>**8.5.2.13 Integrated fix- I map interpolation**

)

*Service ID [hex]* 0x09A to 0x09D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array[index] = offsetX + index \* IntervalX

Y\_array[index] = offsetY + index \* IntervalY

If Offset = 10, Interval = 2 and N = 5 then,

**[SWS\_Ifx\_00155]** dIndex calculation :

axis = {10, 12, 14, 16, 18} (applicable to X and Y axis)c

and Interval values.

c

*Parameters (in)*

*Service Name* Ifx\_IntIpoFixIMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

<InType> OffsetX, <InType> IntervalX, <InType> OffsetY, <InType> IntervalY

*Return value* <OutType> Result of the Interpolation

const <InType>\* Val\_array,

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

**TypeMn>\_<OutTypeMn>** d

**[SWS\_Ifx\_00153] Definition of API function Ifx\_IntIpoFixIMap\_<InTypeMn><In**

*Syntax* <OutType> Ifx\_IntIpoFixIMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

Xin Input value for X axis Yin Input value for Y axis Nx Number to X axis samples Ny Number to Y axis samples

Val\_array Pointer to the result axis distribution array OffsetX Offset of the first sampling value for X-axis IntervalX represents X-axis distribution point interval OffsetY Offset of the first sampling value for Y-axis

IntervalY represents Y-axis distribution point interval

*Description* This routine calculates Interpolation of a map at position X and Y using below equations.

**[SWS\_Ifx\_00154]** dX and Y axis distribution points shall be calculated based on Offset

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

65 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])c

**[SWS\_Ifx\_00158]** dIf (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

**[SWS\_Ifx\_00159]** dIf (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_ar-

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex]) \*

66 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**[SWS\_Ifx\_00160]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

BaseIndex = IndexX \* Ny + indexYc

**[SWS\_Ifx\_00156]** dRatio Calculation :

UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + Ny]

ray[indexY+1])

ray[indexX+1])

Result = Val\_array [BaseIndex]c

**[SWS\_Ifx\_00161]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00162]** dIf Xin > X\_array[Nx-1], then

RatioYc

RatioXc

indexX = 0,

RatioX = 0c

indexX = Nx - 1,

RatioX = 0c

UpperY = Val\_array [BaseIndex + Ny + 1]

**[SWS\_Ifx\_00157]** dLowerY = Val\_array [BaseIndex]

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioXc

67 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**[SWS\_Ifx\_00163]** dIf Yin < Y\_array[0], then

indexY = 0,

RatioY = 0c

const uint8 \*, uint8, uint8, uint8, uint8)

const sint8 \*, sint8, sint8, sint8, sint8)

sint32 ShiftX, sint32 offsetY, sint32 shiftY)

uint16, uint16, const uint16 \*, uint16, uint16, uint16, uint16)

sint32 Nx, sint32 Ny, const sint32 \* Val\_array, sint32 offsetX,

Yin, uint32 Nx, uint32 Ny, const uint32 \* Val\_array, uint32 offsetX, uint32 ShiftX, uint32 offsetY, uint32 shiftY)

sint16, const sint16 \*, sint16, sint16, sint16, sint16)

**[SWS\_Ifx\_00164]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00165]** dThe minimum value of Nx and Ny shall be 1c

0x09A uint8 Ifx\_IntIpoFixIMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8,

0x09C sint8 Ifx\_IntIpoFixIMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8,

0x09D sint16 Ifx\_IntIpoFixIMap\_s16s16\_s16 ( sint16, sint16, sint16,

0x0E5 sint32 Ifx\_IntIpoFixIMap\_s32s32\_s32 (sint32 Xin, sint32 Yin,

0x0E6 uint32 Ifx\_IntIpoFixIMap\_u32u32\_u32 (uint32 Xin, uint32

**[SWS\_Ifx\_00169] Definition of API function Ifx\_IntLkUpFixIMap\_<InTypeMn><In**

5

68 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

*Syntax* <OutType> Ifx\_IntLkUpFixIMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

*Service Name* Ifx\_IntLkUpFixIMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

<InType> OffsetX, <InType> IntervalX, <InType> OffsetY, <InType> IntervalY

const <InType>\* Val\_array,

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

*Parameters (in)* Xin Input value for X axis

0x09B uint16 Ifx\_IntIpoFixIMap\_u16u16\_u16 ( uint16, uint16,

<span id="page-67-1"></span>**[SWS\_Ifx\_00166]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

<span id="page-67-0"></span>**8.5.2.14 Integrated fix- I map look up**

)

*Service ID [hex]* 0x0A0 to 0x0A3 *Sync/Async* Synchronous *Reentrancy* Reentrant

**TypeMn>\_<OutTypeMn>** d

indexY = Ny - 1,

RatioY = 0c

4

Val\_array Pointer to the result axis distribution array OffsetX Offset of the first sampling value for X-axis IntervalX represents X-axis distribution point interval OffsetY Offset of the first sampling value for Y-axis IntervalY represents Y-axis distribution point interval

*Description* This routine returns respective entry value of the result distribution array at position Xin and Yin

**[SWS\_Ifx\_00170]** dX and Y axis distribution points shall be calculated based on Offset

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

69 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Yin Input value for Y axis Nx Number to X axis samples Ny Number to Y axis samples

*Return value* <OutType> Entry point of the result array

based on below equations.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array[index] = offsetX + index \* IntervalX

Y\_array[index] = offsetY + index \* IntervalY

If Offset = 10, Interval = 2 and N = 5 then,

**[SWS\_Ifx\_00171]** dIndex calculation:

BaseIndex = IndexX \* Ny + indexYc

**[SWS\_Ifx\_00173]** dRatio calculation:

if (indexX < (Nx - 1))

if (indexY < (Ny - 1))

else

else

RatioX = 0

axis = {10, 12, 14, 16, 18} (applicable to X and Y axis)c

and Interval values.

c

RatioY = 0c

indexX = 0c

indexY = 0c

indexX = Nx - 1c

indexY = Ny - 1c

Result = Val\_array [BaseIndex]

if(RatioX ≥ 0.5 && RatioY < 0.5) then

Result = Val\_array [BaseIndex + Ny]

if(RatioX < 0.5 && RatioY ≥ 0.5) then

if(RatioX ≥ 0.5 && RatioY ≥ 0.5) then

Result = Val\_array [BaseIndex + Ny + 1]c

**[SWS\_Ifx\_00176]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00177]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00178]** dIf Yin < Y\_array[0], then

**[SWS\_Ifx\_00179]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00180]** dThe minimum value of Nx and Ny shall be 1c

0x0A0 uint8 Ifx\_IntLkUpFixIMap\_u8u8\_u8 ( uint8, uint8, uint8,

0x0A1 uint16 Ifx\_IntLkUpFixIMap\_u16u16\_u16 ( uint16, uint16,

5

70 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint8, const uint8 \*, uint8, uint8, uint8, uint8)

uint16, uint16, const uint16 \*, uint16, uint16, uint16, uint16)

<span id="page-69-0"></span>**[SWS\_Ifx\_00181]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

Result = Val\_array [BaseIndex + 1]

Result = Val\_array [BaseIndex]c

**[SWS\_Ifx\_00174]** dif(RatioX < 0.5 && RatioY < 0.5) then

**[SWS\_Ifx\_00175]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

sint16, sint16, const sint16 \*, sint16, sint16, sint16, sint16)

Yin, sint32 Nx, sint32 Ny, const sint32 \* Val\_array, sint32 offsetX, sint32 IntervalX, sint32 offsetY, sint32 IntervalY)

Yin, uint32 Nx, uint32 Ny, const uint32 \* Val\_array, uint32 offsetX, uint32 IntervalX, uint32 offsetY, uint32 IntervalY)

const sint8 \*, sint8, sint8, sint8, sint8)

4

0x0A2 sint8 Ifx\_IntLkUpFixIMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8,

0x0A3 sint16 Ifx\_IntLkUpFixIMap\_s16s16\_s16 ( sint16, sint16,

0x0E7 sint32 Ifx\_IntLkUpFixIMap\_s32s32\_s32 (sint32 Xin, sint32

0x0E8 uint32 Ifx\_IntLkUpFixIMap\_u32u32\_u32 (uint32 Xin, uint32

71 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Routine ID[hex] Routine prototype

<span id="page-71-0"></span>**8.5.2.15 Integrated fix- I map look up without rounding**

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

<InType> OffsetX, <InType> IntervalX, <InType> OffsetY, <InType> IntervalY

*Return value* <OutType> Entry point of the result array

based on below equations.

*Service Name* Ifx\_IntLkUpFixIBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

Xin Input value for X axis Yin Input value for Y axis Nx Number to X axis samples Ny Number to Y axis samples

Val\_array Pointer to the result axis distribution array OffsetX Offset of the first sampling value for X-axis IntervalX represents X-axis distribution point interval OffsetY Offset of the first sampling value for Y-axis

IntervalY represents Y-axis distribution point interval

*Description* This routine returns respective entry value of the result distribution array at position Xin and Yin

**[SWS\_Ifx\_00237]** dX and Y axis distribution points shall be calculated based on Offset

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1])

72 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

**Mn><InTypeMn>\_<OutTypeMn>** d

)

*Service ID [hex]* 0x0B4 to 0x0B7 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

X\_array[index] = offsetX + index \* IntervalX

Y\_array[index] = offsetY + index \* IntervalY

If Offset = 10, Interval = 2 and N = 5 then,

**[SWS\_Ifx\_00238]** dIndex calculation:

axis = {10, 12, 14, 16, 18} (applicable to X and Y axis)c

and Interval values.

c

*Parameters (in)*

**[SWS\_Ifx\_00249] Definition of API function Ifx\_IntLkUpFixIBaseMap\_<InType**

*Syntax* <OutType> Ifx\_IntLkUpFixIBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

**[SWS\_Ifx\_00241]** dIf (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

**[SWS\_Ifx\_00240]** dReturn Value = Val\_array [BaseIndex]c

BaseIndex = IndexX \* Ny + indexYc

Result = Val\_array [BaseIndex]c

indexX = 0c

indexY = 0c

indexX = Nx - 1c

indexY = Ny - 1c

**[SWS\_Ifx\_00242]** dIf Xin < X\_array[0], then

**[SWS\_Ifx\_00243]** dIf Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00244]** dIf Yin < Y\_array[0], then

**[SWS\_Ifx\_00245]** dIf Yin > Y\_array[Ny-1], then

**[SWS\_Ifx\_00246]** dThe minimum value of Nx and Ny shall be 1c

0x0B4 uint8 Ifx\_IntLkUpFixIBaseMap\_u8u8\_u8 ( uint8, uint8, uint8,

0x0B6 sint8 Ifx\_IntLkUpFixIBaseMap\_s8s8\_s8 ( sint8, sint8, sint8,

0x0B7 sint16 Ifx\_IntLkUpFixIBaseMap\_s16s16\_s16 ( sint16, sint16,

0x0E9 sint32 Ifx\_IntLkUpFixIBaseMap\_s32s32\_s32 (sint32 Xin,

0x0EA uint32 Ifx\_IntLkUpFixIBaseMap\_u32u32\_u32 (uint32 Xin,

73 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

uint16)

IntervalY)

IntervalY)

0x0B5 uint16 Ifx\_IntLkUpFixIBaseMap\_u16u16\_u16 ( uint16,

uint8, const uint8 \*, uint8, uint8, uint8, uint8)

sint8, const sint8 \*, sint8, sint8, sint8, sint8)

uint16, uint16, uint16, const uint16 \*, uint16, uint16, uint16,

sint16, sint16, const sint16 \*, sint16, sint16, sint16, sint16)

sint32 Yin, sint32 Nx, sint32 Ny, const sint32 \* Val\_array, sint32 offsetX, sint32 IntervalX, sint32 offsetY, sint32

uint32 Yin, uint32 Nx, uint32 Ny, const uint32 \* Val\_array, uint32 offsetX, uint32 IntervalX, uint32 offsetY, uint32

<span id="page-72-0"></span>**[SWS\_Ifx\_00247]** dHere is the list of implemented routines.c

Routine ID[hex] Routine prototype

<span id="page-73-0"></span>**8.5.2.16 Cuboid 3D interpolation**

*Service Name* Ifx\_IpoCub\_<OutTypeMn>

)

*Service ID [hex]* 0x100 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_91003]** d

Implementation:

else

neighbouring X/Y Maps.

if(dpResultZ->Ratio==0)

slice \* dpResultZ->Index])

num\_slice = num\_x \* num\_y

*Parameters (in)*

c

*Syntax* <OutType> Ifx\_IpoCub\_<OutTypeMn> (

uint16 num\_x, uint16 num\_y,

*Return value* <OutType> Result of the interpolation

const <InType>\* Val\_array

**[SWS\_Ifx\_91002] Definition of API function Ifx\_IpoCub\_<OutTypeMn>** d

[const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultX, [const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultY, [const Ifx\\_DPResultU16\\_Type\\*](#page-18-2) dpResultZ,

dpResultX Data point search result for X axis dpResultY Data point search result for Y axis dpResultZ Data point search result for Z axis

Val\_array Pointer to the result axis distribution array

*Description* Based on searched indices and ratios information using the relevant Ifx\_DPSearch routine, this routine calculates and returns the interpolation result for a 3D cuboid.

Based on searched indices and ratios information using the relevant Ifx\_DPSearch routine, this routine calculates and returns the interpolation result for 3D cuboids.

The axis order memory representation is [z][x][y]. This is the column-major orientation COLUMN\_DIR from the ASAM standard. The first axis z specifies the selected slice.

Linear interpolation along x-axis between the result of two 2D interpolations between

Result=Ifx\_IpoMap\_<OutTypeMn> (dpResultX, dpResultY, num\_y, Val\_array[num\_

74 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

num\_x Number of X axis points num\_y Number of Y axis points

dpResultX, const Ifx\_DPResultU16\_Type \* dpResultY, const Ifx\_DPResultU16\_Type \* dpResultZ, uint16 num\_x, uint16

dpResultX, const Ifx\_DPResultU16\_Type \* dpResultY, const Ifx\_DPResultU16\_Type \* dpResultZ, uint16 num\_x, uint16

dpResultX, const Ifx\_DPResultU16\_Type \* dpResultY, const Ifx\_DPResultU16\_Type \* dpResultZ, uint16 num\_x, uint16

dpResult, const Ifx\_DPResultU16\_Type \* dpResultY, const Ifx\_DPResultU16\_Type \* dpResultZ, uint16 num\_x, uint16\_

num\_y, const sint8 \* Val\_array)

num\_y, const uint8 \* Val\_array)

num\_y, const sint16 \* Val\_array)

num y, const uint16 \* Val\_array)

LowerXY=Ifx\_IpoMap\_<OutTypeMn> (dpResultX, dpResultY, num\_y, Val\_array[num\_

UpperXY=Ifx\_IpoMap\_<OutTypeMn> (dpResultX, dpResultY, num\_y, Val\_array[num\_

Do not call this routine without using the Ifx\_DPSearch routine. It is ensures a valid

0x0F1 sint8 Ifx\_IpoCub\_s8 ( const Ifx\_DPResultU16\_Type \*

0x0F2 uint8 Ifx\_IpoCub\_u8 ( const Ifx\_DPResultU16\_Type \*

0x0F3 sint16 Ifx\_IpoCub\_s16 ( const Ifx\_DPResultU16\_Type \*

0x0F4 uint16 Ifx\_IpoCub\_u16 ( const Ifx\_DPResultU16\_Type \*

Record layout specifies calibration data serialization in the ECU memory which describes the shape of the characteristics. Single record layout can be referred by multiple instances of interpolation ParameterDataPrototype. Record layouts can be nested particular values refer to the particular property of the object. With different properties

75 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Result=LowerXY + dpResultZ->Ratio \* (UpperXY - LowerXY)

search result (Ifx\_DPResultU16\_Type) and initialization.

Routine ID[hex] Routine prototype

<span id="page-74-0"></span>**8.5.3 Record layouts for interpolation routines**

of record layouts it is possible to specify complex objects.

slice \* dpResultZ ->Index])

**[SWS\_Ifx\_91004]** d

**[SWS\_Ifx\_91005]** d

c

c

c

slice \* dpResultZ ->Index + 1])

Due to optimization, the orientation of map values in memory is different depending on

1. If the "X" and "Y" inputs are not swapped then, values "Val" of maps have to be in

2. If the "X" and "Y" inputs are swapped then, values "Val" of maps have to be in ROW\_

According to ASAM standard [ASAM MCD-2MC Version 1.5.1 and 1.6], COLUMN\_DIR and ROW\_DIR are formats of storing map values (Val[]) and more information can be

The "Z" input of cuboids is the third dimension and selects the slice X / Y or Y / X - 2D

2x2x2 cuboid representation in memory shall be COLUMN\_DIR according to the ASAM

Below table specifies record layouts supported for distributed interpolation routines.

5

76 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Record layout Name Element1 Element2 Distr\_s8 sint8 N sint8 X[] Distr\_u8 uint8 N uint8 X[] Distr\_s16 sint16 N sint16 X[] Distr\_u16 uint16 N uint16 X[]

<span id="page-75-0"></span>**8.5.3.1 Record layouts for map values**

the usage of the inputs. See section 8.4.2.

COLUMN\_DIR order.

found in ASAM standard.

Example for cuboids order:

standard : [1 2 3 4 5 6 7 8]

COLUMN\_DIR order [z][x][y]:

<span id="page-75-1"></span>**8.5.3.2 Record layout definitions**

Cur\_u8 uint8 Val[]

**[SWS\_Ifx\_00185]** d

DIR order.

maps.

Slice 1:

Slice 2:

[1 2

3 4]

[5 6

7 8]

4

Below table specifies record layouts supported for integrated interpolation routines.

All combinations have to be defined in IFX\_RecordLayout\_Blueprint, AUTOSAR\_

Note: As mentioned in in chapter 8.4, interpolation routines optimization is achieved by swaping X and Y axis during function call for Call-back notifications for below men-

77 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

For IntTypeMn, OutTypeMN of {s8, u8,s16, u16,s32, u32}

Cur\_u16 uint16 Val[] Cur\_s8 sint8 Val[] Cur\_s16 sint16 Val[] Map\_u8 uint8 Val[] Map\_u16 uint16 Val[] Map\_s8 sint8 Val[] Map\_s16 sint16 Val[] Cur\_u32 uint32 Val[] Cur\_s32 sint32 Val[] Map\_u32 uint32 Val[] Map\_s32 sint32 Val[] Cub\_s8 sint8 Val[] Cub\_s16 sint16 Val[] Cub\_u8 uint8 Val[] Cub\_u16 uint16 Val[]

c

**[SWS\_Ifx\_00186]** d

Remark:

tioned record layouts.

IntCur\_<nTypeMn>\_<OutTypeMn>

FixIntCur\_<InTypeMn>\_<OutTypeMn>

IntMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

For InTypeMn, OutTypeMn of {s8, u8, s16, u16}

MOD\_IFX\_RecordLayout\_Blueprint.arxml

FixIntMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

IntCub\_<InTypeMn><InTypeMn><InTypeMn>\_<OutTypeMn>

From Map\_u8u16\_u8 (S. No 61) to Map\_s16u16\_s16 (S. No 84)c

<span id="page-77-0"></span>**8.6 Examples of use of functions**

<span id="page-77-3"></span>**[SWS\_Ifx\_00815] Definition of API function Ifx\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

[00321](#page-12-10)

*Description* Returns the version information of this library.

Vendor specific version numbers (SRS\_BSW\_00407).

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-7) [SRS\\_BSW\\_00411](#page-12-11)

The version information of a BSW module generally contains:

*Syntax* void Ifx\_GetVersionInfo (

)

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-7) [SRS\\_BSW\\_00003,](#page-12-8) [SRS\\_BSW\\_00318,](#page-12-9) [SRS\\_BSW\\_-](#page-12-10)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

dIf source code for caller and callee of Ifx\_GetVersionInfo is available, the Ifx library should realize Ifx\_GetVersionInfo as a macro defined in the module's header file.c

78 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

Format according [BSW00321]

None

d

c

Module Id

Vendor Id

<span id="page-77-4"></span>**[SWS\_Ifx\_00816]**

<span id="page-77-1"></span>**8.7 Version API**

<span id="page-77-2"></span>**8.7.1 Ifx\_GetVersionInfo**

*Service Name* Ifx\_GetVersionInfo

*Service ID [hex]* 0xff

*Return value* None

*Available via* Ifx.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-78-0"></span>**8.8 Callback notifications**

<span id="page-78-1"></span>**8.9 Scheduled functions**

<span id="page-78-2"></span>**8.10 Expected Interfaces**

<span id="page-78-3"></span>**8.10.1 Mandatory Interfaces**

<span id="page-78-4"></span>**8.10.2 Optional Interfaces**

<span id="page-78-5"></span>**8.10.3 Configurable interfaces**

79 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

The Ifx library does not have scheduled functions.

None

None

None

None

None

80 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

<span id="page-79-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-80-0"></span>**10 Configuration specification**

<span id="page-80-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_LIBS\\_00001](#page-12-12)

<span id="page-80-3"></span>**10.3 Published Information**

SWS\_BSWGeneral.

<span id="page-80-5"></span>**[SWS\_Ifx\_00818]**

configurable.c

<span id="page-80-4"></span>**[SWS\_Ifx\_00814]**

[REF].c

Ifx.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-80-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-80-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

dThe Ifx library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error shall not be

However, a library vendor is allowed to add specific configuration options concerning

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

dThe standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [REF] shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modules

81 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-12-13) [SRS\\_BSW\\_00374,](#page-12-14) [SRS\\_BSW\\_00379](#page-12-15)

library implementation, e.g. for resources consumption optimization.

intend to leave Chapter [10.1](#page-80-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-80-3) specifies published information of the module Ifx.

<span id="page-80-2"></span>**10.2 Containers and configuration parameters**

<span id="page-81-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

82 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

*Upstream requirements:* [SRS\\_BSW\\_00448](#page-12-16)

<span id="page-81-1"></span>**[SWS\_Ifx\_00999]**

<span id="page-82-0"></span>**B Change history of AUTOSAR traceable items**

appear as hyperlinks in the document.

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-82-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-82-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-82-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-82-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-82-7"></span>**B.2.2 Changed Specification Items in R23-11**

[\[SWS\\_Ifx\\_00002\]](#page-18-3) Definition of datatype Ifx\_DPResultU16\_Type

**Number Heading**

[\[SWS\\_Ifx\\_00014\]](#page-22-0) [\[SWS\\_Ifx\\_00017\]](#page-24-1) [\[SWS\\_Ifx\\_00022\]](#page-25-1) [\[SWS\\_Ifx\\_00027\]](#page-26-0)

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-82-1"></span>**B.1 Traceable item history of this document according to**

<span id="page-82-5"></span>**B.2 Traceable item history of this document according to**

5

83 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

4

**Table B.1: Changed Specification Items in R23-11**

84 of 84 Document ID 396: AUTOSAR\_CP\_SWS\_IFXLibrary

[\[SWS\\_Ifx\\_91001\]](#page-17-2) Definition of imported datatypes of module Ifx

<span id="page-83-0"></span>**B.2.3 Deleted Specification Items in R23-11**

**Number Heading**

[\[SWS\\_Ifx\\_00032\]](#page-28-0) [\[SWS\\_Ifx\\_00041\]](#page-32-0) [\[SWS\\_Ifx\\_00051\]](#page-35-0) [\[SWS\\_Ifx\\_00062\]](#page-38-1) [\[SWS\\_Ifx\\_00077\]](#page-39-0) [\[SWS\\_Ifx\\_00087\]](#page-43-1) [\[SWS\\_Ifx\\_00097\]](#page-44-0) [\[SWS\\_Ifx\\_00110\]](#page-48-0) [\[SWS\\_Ifx\\_00122\]](#page-51-0) [\[SWS\\_Ifx\\_00136\]](#page-58-1) [\[SWS\\_Ifx\\_00151\]](#page-60-0) [\[SWS\\_Ifx\\_00166\]](#page-67-1) [\[SWS\\_Ifx\\_00181\]](#page-69-0) [\[SWS\\_Ifx\\_00209\]](#page-30-1) [\[SWS\\_Ifx\\_00222\]](#page-54-0) [\[SWS\\_Ifx\\_00236\]](#page-63-0) [\[SWS\\_Ifx\\_00247\]](#page-72-0)

none