**Document Title** Specification of Fixed Point Math Routines

**Document Change History**

• No content changes.

• No content changes.

• Corrected the datatype of

(SWS\_Mfx\_00008)

(SWS\_Mfx\_00053)

is added

5

1 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

• Update [SWS\_Mfx\_00064] for the Function IDs 0x152 to 0x156 with the new 'Associated maximum shift' value

Mfx\_Add\_u32s32\_u8 function

• Correct parameter description for

• New Signum function Mfx\_Sgn\_s32\_s8

• Missing input parameter and return value description of Mfx\_DivShLeft function (SWS\_Mfx\_00058) added

• Editorial change (converted to LaTex)

• Chapter 7.1 Error sections updated

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 394

• Changed Document Status from Final to

• Added requirement tracing information

• Removal of (\*\*) from Mul variants in

• Renamed "Development Error Tracer" to "Default Error Tracer" in abbreviations

• Removal of the requirement SWS\_Mfx\_

• Maximum shift value updated for SWS\_

• Updated SWS\_Mfx\_00073 for clarity in

• Updated SWS\_Mfx\_00017 for shift value of Function ID 0x200 to 0x205 from 64 to

• Updated SWS\_Mfx\_00001 under Section 5.1 File Structure

• Minor corrections and clarifications

• Corrections and removals of duplicate

• The renaming of "Development Error Tracer" to "Default Error Tracer" is done

4

• Editorial changes

• Editorial changes

for SWS\_Mfx\_00024

• Addition of (\*) for 0x078

SWS\_Mfx\_00024

in abbreviations

00204

Mfx\_00064

• Clarifications

63

min/max handling

• Editorial Changes

• Editorial changes

functions

5

2 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

published

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Addition to the list of function for consistency and completeness

• New API created to achieve completion

• File structure has been detailed for what

• Fix typing errors in document

concerns naming conventions

of the need

4

Administration • Initial Release

3 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Administration

Administration

Administration • Editorial Changes

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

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

[8 API specification](#page-18-0) 19

5 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

[8.1 Imported types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2 Type definitions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3 Comment about rounding](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.4 Comment about routines optimization](#page-19-2) . . . . . . . . . . . . . . . . . . . . 20 [8.4.1 Optimized with constants](#page-19-3) . . . . . . . . . . . . . . . . . . . . . 20 [8.5 Mathematical routines definitions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [8.5.1 Additions](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.5.2 Subtractions](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.5.3 Absolute value](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5.4 Absolute value of a difference](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [8.5.5 Multiplications](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5.6 Divisions rounded towards 0](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [8.5.7 Divisions rounded off](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.8 Combinations of multiplication and division rounded towards 0](#page-33-0) 34 [8.5.9 Combinations of multiplication and division rounded off](#page-35-0) . . . . 36 [8.5.10 Combinations of multiplication and shift right](#page-37-0) . . . . . . . . . . 38 [8.5.11 Combinations of division and shift left](#page-39-0) . . . . . . . . . . . . . . 40

[7.1 Error classification](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Development Errors](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 Runtime Errors](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.3 Production Error](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.4 Extended Production Errors](#page-14-5) . . . . . . . . . . . . . . . . . . . . 15 [7.2 Initialization and shutdown](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 Using Library API](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 Library implementation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.5.12 Modulo](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.5.13 Limiting](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.5.14 Limitations with only one value for minimum and maximum](#page-44-0) . . 45 [8.5.15 Minimum and maximum](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46 [8.5.16 Signum Function](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.6 2n Scaled Integer Math Functions](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [8.6.1 Conversion](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6.1.1 16-Bit to 8-Bit 2n Scaled Integer Conversion](#page-48-1) . . . . . . 49 [8.6.1.2 8-Bit to 16-Bit 2n Scaled Integer Conversion](#page-49-0) . . . . . . 50 [8.6.1.3 32-Bit to 16-Bit 2n Scaled Integer Conversion](#page-50-0) . . . . . 51 [8.6.1.4 16-Bit to 32-Bit 2n Scaled Integer Conversion](#page-51-0) . . . . . 52 [8.6.2 Multiplication](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.6.2.1 16-Bit Multiplication of 2n Scaled Integer](#page-52-1) . . . . . . . . 53 [8.6.2.2 32-Bit Multiplication of 2n Scaled Integer](#page-53-0) . . . . . . . . 54 [8.6.3 Division](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.6.3.1 16-Bit Division of 2n Scaled Integer](#page-54-1) . . . . . . . . . . . 55 [8.6.3.2 32-Bit Division of 2n Scaled Integer](#page-56-0) . . . . . . . . . . . 57 [8.6.4 Addition](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.6.4.1 16-Bit Addition of 2n Scaled Integer](#page-57-1) . . . . . . . . . . 58 [8.6.4.2 32-Bit Addition of 2n Scaled Integer](#page-59-0) . . . . . . . . . . 60 [8.6.5 Subtraction](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.6.5.1 16-Bit Subtraction of 2n Scaled Integer](#page-60-1) . . . . . . . . . 61 [8.6.5.2 32-Bit Subtraction of 2n Scaled Integer](#page-62-0) . . . . . . . . . 63 [8.6.6 Absolute Difference of 2n Scaled Integer](#page-63-0) . . . . . . . . . . . . 64 [8.6.7 Absolute Value](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.6.7.1 16-Bit Absolute Value of 2n Scaled Integer](#page-65-1) . . . . . . . 66 [8.6.7.2 32-Bit Absolute Value of 2n Scaled Integer](#page-66-0) . . . . . . . 67

[8.7 Examples of use of functions](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.7.1 Combinations of multiplication and shift right](#page-67-1) . . . . . . . . . . 68 [8.7.2 Combinations of division and shift left](#page-67-2) . . . . . . . . . . . . . . 68 [8.8 Version API](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.8.1 Mfx\\_GetVersionInfo](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.9 Callback notifications](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.10 Scheduled functions](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.11 Expected interfaces](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.11.1 Mandatory interfaces](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . 70 [8.11.2 Optional interfaces](#page-69-3) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.11.3 Configurable interfaces](#page-69-4) . . . . . . . . . . . . . . . . . . . . . . 70 [8.12 Service Interfaces](#page-69-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[9 Sequence diagrams](#page-70-0) 71

[10 Configuration specification](#page-71-0) 72

6 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

[10.1 How to read this chapter](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2 Containers and configuration parameters](#page-71-2) . . . . . . . . . . . . . . . . . . 72 [10.3 Published Information](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

[A Not applicable requirements](#page-73-0) 74

[B History of Specification Items](#page-74-0) 75

[R22-11.](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [B.1.1 Added Specification Items in R23-11](#page-74-2) . . . . . . . . . . . . . . . 75 [B.1.2 Changed Specification Items in R23-11](#page-74-3) . . . . . . . . . . . . . 75 [B.1.3 Deleted Specification Items in R23-11](#page-74-4) . . . . . . . . . . . . . . 75

[R23-11.](#page-74-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [B.2.1 Added Specification Items in R24-11](#page-74-6) . . . . . . . . . . . . . . . 75 [B.2.2 Changed Specification Items in R24-11](#page-74-7) . . . . . . . . . . . . . 75 [B.2.3 Deleted Specification Items in R24-11](#page-74-8) . . . . . . . . . . . . . . 75

[B.1 Specification Item History of this document compared to AUTOSAR](#page-74-1)

[B.2 Specification Item History of this document compared to AUTOSAR](#page-74-5)

7 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-7-0"></span>**1 Introduction and functional overview**

library dedicated to arithmetic routines for fixed point values.

• addition

• subtraction

• absolute value

• multiplication

• division

• modulo

• limitation

• addition

• subtraction

• absolute value

• multiplication

• division

• absolute value of differences

• absolute value of differences

• combination of multiplication and division

• combination of multiplication and shift right

• conversion (specific to 2n Scaled Integers)

Some of these functions are proposed too for 2n Scaled Integers :

All routines are re-entrant and can be used by multiple runnables at the same time.

8 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

• combination of division and shift left

This mathematical library (MFX) contains the following routines :

This specification specifies the functionality, API and the configuration of the AUTOSAR

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

DET Default Error Tracer

Limit Limitation routine Max Maximum

MFX/Mfx Math - Fixed Point library

AbsDiff Absolute value of a difference

DivShLeft Combination of division and shift left

Minmax Limitation with only one value for min and max

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_

s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_

s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_

u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_

u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_

u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_

9 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

PlatformTypes

PlatformTypes

PlatformTypes

PlatformTypes

PlatformTypes

PlatformTypes

MulDiv Combination of multiplication and division MulShRight Combination of multiplication and shift right

**Abbreviation / Acronym: Description:** Abs Absolute value

Add Addition AR Autosar

Div Division

Min Minimum

Mod Modulo routine Mul Multiplication

Sub Subtraction

The glossary below includes acronyms and abbreviations relevant to the MFXLibrary

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<https://www.iso.org>

<span id="page-9-6"></span>[5] Requirements on Libraries

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for MFXLibrary.

[2] ISO/IEC 9899:1990 Programming Language - C

<span id="page-9-4"></span>[3] General Specification of Basic Software Modules

<span id="page-9-5"></span>[4] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

General], which is also valid for MFXLibrary.

AUTOSAR\_CP\_RS\_Libraries

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

• No requirements on Service library can be implemented in multiple ways. Many small routines can be combined into one implementation file. For bigger routines, one file shall contain one routine implementation. Generally one routine per object file is recommended from linker optimization point of view. For Bit handling routines more routines can contribute to form one object file. This kind of grouping is not achieved in Release 4.0, Rev001 and will be addressed in Release 4.0,

11 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-10-1"></span>**4.1 Limitations**

rev002

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>**5.1 File structure**

*Upstream requirements:* [SRS\\_LIBS\\_00005](#page-13-0)

dThe MFX module shall provide the following files:

below options and there is no restriction to follow the same.

eg.: Mfx\_NomMath.c, Mfx\_ScaledMath.c

• 2.3 Group by method family: if it makes sense

• C files, Mfx\_<name>.c used to implement the library. All C files shall be prefixed

Implementation & grouping of routines with respect to C files is recommended as per

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

• 2.5 Group by other methods: (individual grouping allowed)

Option 3 : <Name> can be removed so that single C file shall contain all MFX functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

12 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-11-2"></span>**[SWS\_Mfx\_00001]**

with 'Mfx'.

eg.: Mfx\_Add\_u8u8\_u8.c etc.

eg.: Mfx\_Add.c

eg.: Mfx\_Add8.c

eg.: Mfx.c.

options.

• 2.1 Group by object family:

• 2.2 Group by routine family:

• 2.4 Group by architecture:

c

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-8"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-12-1"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

types

<span id="page-12-9"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-12-10"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-12-3"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-12-14"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-12-4"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-12-15"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-12-13"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-12-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-11"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-12-2"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

configurable

<span id="page-12-12"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

implementation

identification

<span id="page-12-6"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

independent

<span id="page-12-5"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

The following tables reference the requirements specified in [\[4\]](#page-9-5), [\[5\]](#page-9-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Mfx\\_00215\]](#page-68-3)

[\[SWS\\_Mfx\\_00209\]](#page-16-1)

[\[SWS\\_Mfx\\_00212\]](#page-17-0)

[\[SWS\\_Mfx\\_00213\]](#page-17-1)

[\[SWS\\_Mfx\\_00215\]](#page-68-3)

[\[SWS\\_Mfx\\_00215\]](#page-68-3)

[\[SWS\\_Mfx\\_00211\]](#page-16-2)

[\[SWS\\_Mfx\\_00214\]](#page-71-4)

[\[SWS\\_Mfx\\_00212\]](#page-17-0)

[\[SWS\\_Mfx\\_00214\]](#page-71-4)

[\[SWS\\_Mfx\\_00214\]](#page-71-4)

[\[SWS\\_Mfx\\_00216\]](#page-68-4)

[\[SWS\\_Mfx\\_00210\]](#page-16-3)

[\[SWS\\_Mfx\\_00218\]](#page-71-5)

5

13 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

[\[SWS\\_Mfx\\_00215\]](#page-68-3) [\[SWS\\_Mfx\\_00216\]](#page-68-4)

requirement this means that this requirement is not fulfilled by this document.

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

library functions shall not be

4

**Table 6.1: Requirements Tracing**

14 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

[\[SWS\\_Mfx\\_00200\]](#page-15-2)

[\[SWS\\_Mfx\\_00201\]](#page-15-3)

[\[SWS\\_Mfx\\_00203\]](#page-15-4)

[\[SWS\\_Mfx\\_91001\]](#page-46-1)

[\[SWS\\_Mfx\\_00206\]](#page-16-4)

[\[SWS\\_Mfx\\_00208\]](#page-16-6)

[\[SWS\\_Mfx\\_00001\]](#page-11-2) [\[SWS\\_Mfx\\_91001\]](#page-46-1)

**Requirement Description Satisfied by**

file with its public interface

<span id="page-13-8"></span><span id="page-13-4"></span>**[SRS\_LIBS\_00007]** Using a library should be documented [\[SWS\\_Mfx\\_00205\]](#page-15-5) **[SRS\_LIBS\_00009]** All library functions shall be re-entrant [\[SWS\\_Mfx\\_91001\]](#page-46-1)

shall start with "Library short name\_"

microcontroller so that the library code is shared between all callers

<span id="page-13-6"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_Mfx\\_00207\]](#page-16-5)

all BSW modules and application

<span id="page-13-1"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-13-2"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

<span id="page-13-3"></span>**[SRS\_LIBS\_00004]** Using libraries shall not pass through a port interface

<span id="page-13-0"></span>**[SRS\_LIBS\_00005]** Each library shall provide one header

<span id="page-13-9"></span>**[SRS\_LIBS\_00011]** All function names and type names

<span id="page-13-5"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-13-7"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

<span id="page-14-0"></span>**7 Functional specification**

**[SWS\_Mfx\_00227]** dSection 7.1 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

15 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-14-1"></span>**7.1 Error classification**

which may occur in BSW modules.c

the respective subsections below.

There are no development errors.

<span id="page-14-2"></span>**7.1.1 Development Errors**

<span id="page-14-3"></span>**7.1.2 Runtime Errors**

There are no runtime errors.

<span id="page-14-4"></span>**7.1.3 Production Error**

There are no production errors.

<span id="page-14-5"></span>**7.1.4 Extended Production Errors**

There are no extended production errors.

<span id="page-15-0"></span>**7.2 Initialization and shutdown**

*Upstream requirements:* [SRS\\_LIBS\\_00002](#page-13-1)

*Upstream requirements:* [SRS\\_LIBS\\_00003](#page-13-2)

*Upstream requirements:* [SRS\\_LIBS\\_00004](#page-13-3)

*Upstream requirements:* [SRS\\_LIBS\\_00007](#page-13-4)

required. It is a pure function call.c

<span id="page-15-1"></span>**7.3 Using Library API**

dMFX library shall not require a shutdown operation phase.c

dMFX library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM, thus the library

dMFX API can be directly called from BSW modules or SWC. No port definition is

dUsing a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the BSW/SWC

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where they

16 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-15-2"></span>**[SWS\_Mfx\_00200]**

shall be ready.c

<span id="page-15-3"></span>**[SWS\_Mfx\_00201]**

<span id="page-15-4"></span>**[SWS\_Mfx\_00203]**

<span id="page-15-5"></span>**[SWS\_Mfx\_00205]**

template.

are integrated.c

<span id="page-16-0"></span>**7.4 Library implementation**

*Upstream requirements:* [SRS\\_LIBS\\_00015](#page-13-5)

callers in different memory partitions.c

*Upstream requirements:* [SRS\\_LIBS\\_00017](#page-13-6)

*Upstream requirements:* [SRS\\_LIBS\\_00018](#page-13-7)

*Upstream requirements:* [SRS\\_BSW\\_00007](#page-12-1)

*Upstream requirements:* [SRS\\_BSW\\_00437](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-12-3)

inline function. Macro #define should not be used.c

But other BSW modules functions may not be re-entrant.c

Please refer to SWS\_BSW\_00115 for more details.c

dEach AUTOSAR library Module implementation <library>\*.c and

dThe MFX library shall be implemented in a way that the code can be shared among

dUsage of macros should be avoided. The function should be declared as function or

dA library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions. Because a library function shall be re-entrant.

dThe library, written in C programming language, should conform to the MISRA C

<library>\*.h shall map their code to memory sections using the AUTOSAR memory

dEach AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the header file Std\_Types.h.c

17 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-16-4"></span>**[SWS\_Mfx\_00206]**

<span id="page-16-5"></span>**[SWS\_Mfx\_00207]**

<span id="page-16-6"></span>**[SWS\_Mfx\_00208]**

<span id="page-16-1"></span>**[SWS\_Mfx\_00209]**

<span id="page-16-3"></span>**[SWS\_Mfx\_00210]**

mapping mechanism.c

<span id="page-16-2"></span>**[SWS\_Mfx\_00211]**

Standard.

<span id="page-17-0"></span>**[SWS\_Mfx\_00212]**

<span id="page-17-1"></span>**[SWS\_Mfx\_00213]**

form.c

compliant only with a platform.c

*Upstream requirements:* [SRS\\_BSW\\_00306](#page-12-6)

*Upstream requirements:* [SRS\\_BSW\\_00378,](#page-12-4) [SRS\\_BSW\\_00304](#page-12-5)

dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be

dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be compliant only with a plat-

**[SWS\_Mfx\_00225]** dIntegral promotion has to be adhered to when implementing Mfx services. Thus, to obtain maximal precision, intermediate results shall not be limited.c

18 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-18-0"></span>**8 API specification**

<span id="page-18-2"></span>**[SWS\_Mfx\_91002] Definition of imported datatypes of module Mfx** d

In this chapter, all types included from the following modules are listed:

Std\_Types.h sint8, uint8, sint16, uint16, sint32, uint32

**Size Platform Type Mnemonic**

sint32 [ -2147483648, 2147483647 ]

signed 8-Bit sint8 s8 signed 16-Bit sint16 s16 signed 32-Bit sint32 s32 unsigned 8-Bit uint8 u8 unsigned 16-Bit uint16 u16 unsigned 32-Bit uint32 u32

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software, these types are defined in Platform\_Types.h [6].The following mnemonics are used in the library routine names.

**Table 8.1: Base Types**

**Table 8.2: Ranges for Base Types**

19 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

As described in [6], the ranges for each of the base types are shown in Table 2.

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

**Module Imported Type**

the integer types will vary between implementations.

**Base Type Range** uint8 [ 0, 255 ] sint8 [ -128, 127 ] uint16 [ 0, 65535 ] sint16 [ -32768, 32767 ] uint32 [ 0, 4294967295 ]

As a convention in the rest of the document:

<span id="page-18-1"></span>**8.1 Imported types**

c

• mnemonics will be used in the name of the routines (using <InTypeMn1> that

• the real type will be used in the description of the prototypes of the routines (using

means Type Mnemonic for Input 1)

<InType1> or <OutType>).

<span id="page-19-1"></span>**8.3 Comment about rounding**

Two types of rounding can be applied:

Results are "rounded off", it means:

• 0 <= X < 0.5 rounded to 0

• 0.5 <= X < 1 rounded to 1

• -0.5 < X <= 0 rounded to 0

• -1 < X <= -0.5 rounded to -1

Results are rounded towards zero:

• 0 <= X < 1 rounded to 0

• -1 < X <= 0 rounded to 0

<span id="page-19-3"></span>**8.4.1 Optimized with constants**

function "must be constant".

<span id="page-19-2"></span>**8.4 Comment about routines optimization**

time. It may not contain a variable or function call.

when constant expressions are not used.

For optimization purpose, in some routines, it is mandatory that an argument of the

The requirement is that the expression must be fully evaluated at compile time. It may be a constant literal, macro, or arithmetic expression that can be computed at compile

For example, the parameters for the radix points are constant expressions so that they may be eliminated after the pre-process phase of compilation. When implemented properly as an inline function or macro, the calculations for the number of shifts necessary are done at compile time, not at run time. There is a ROM/throughput penalty

20 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-19-0"></span>**8.2 Type definitions**

None.

<span id="page-20-0"></span>**8.5 Mathematical routines definitions**

*Service Name* Mfx\_Add\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

)

*Parameters (in)* x\_value First argument

*Return value* <OutType> Result of the calculation *Description* This routine makes an addition between the two arguments.

**[SWS\_Mfx\_00008]** dHere is the list of implemented functions.c

0x001 uint8 Mfx\_Add\_u8u8\_u8( uint8 , uint8); 0x002 uint8 Mfx\_Add\_u8s8\_u8( uint8 , sint8); 0x003 sint8 Mfx\_Add\_u8s8\_s8( uint8 , sint8); 0x004 uint8 Mfx\_Add\_s8s8\_u8( sint8 , sint8); 0x005 sint8 Mfx\_Add\_s8s8\_s8( sint8 , sint8);

0x006 uint16 Mfx\_Add\_u16u16\_u16( uint16 , uint16); 0x007 uint16 Mfx\_Add\_u16s16\_u16( uint16 , sint16); 0x008 sint16 Mfx\_Add\_u16s16\_s16( uint16 , sint16); 0x009 uint8 Mfx\_Add\_s16s16\_u8( sint16 , sint16);

5

21 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Function ID[hex] Function prototype

*Service ID [hex]* 0x001 to 0x024 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value + y\_valuec

of negative or positive overflow.c

c

<InType1> x\_value, <InType2> y\_value

*Syntax* <OutType> Mfx\_Add\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

y\_value Second argument

**[SWS\_Mfx\_00006]** dThis routine makes an addition between the two arguments:

**[SWS\_Mfx\_00007]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00002] Definition of API function Mfx\_Add\_<InTypeMn1><InType**

<span id="page-20-1"></span>**8.5.1 Additions**

**Mn2>\_<OutTypeMn>** d

4

**[SWS\_Mfx\_00009] Definition of API function Mfx\_Sub\_<InTypeMn1><InType**

5

22 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

*Service Name* Mfx\_Sub\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

)

*Service ID [hex]* 0x025 to 0x054 *Sync/Async* Synchronous *Reentrancy* Reentrant

<InType1> x\_value, <InType2> y\_value

*Syntax* <OutType> Mfx\_Sub\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

0x00A sint8 Mfx\_Add\_s16s16\_s8( sint16 , sint16); 0x00B uint16 Mfx\_Add\_s16s16\_u16( sint16 , sint16); 0x00C sint16 Mfx\_Add\_s16s16\_s16( sint16 , sint16); 0x00D sint8 Mfx\_Add\_u32u32\_s8( uint32 , uint32); 0x00E sint16 Mfx\_Add\_u32u32\_s16( uint32 , uint32); 0x00F uint32 Mfx\_Add\_u32u32\_u32( uint32 , uint32); 0x010 sint32 Mfx\_Add\_u32u32\_s32( uint32 , uint32); 0x011 uint32 Mfx\_Add\_u32s32\_u32( uint32 , sint32); 0x012 sint32 Mfx\_Add\_u32s32\_s32( uint32 , sint32); 0x013 uint32 Mfx\_Add\_s32s32\_u32( sint32 , sint32); 0x014 sint32 Mfx\_Add\_s32s32\_s32( sint32 , sint32); 0x015 uint8 Mfx\_Add\_s32s32\_u8( sint32 , sint32); 0x016 sint8 Mfx\_Add\_s32s32\_s8( sint32 , sint32); 0x017 uint16 Mfx\_Add\_s32s32\_u16( sint32 , sint32); 0x018 sint16 Mfx\_Add\_s32s32\_s16( sint32 , sint32); 0x019 sint16 Mfx\_Add\_u32s32\_s16( uint32 , sint32); 0x01A sint8 Mfx\_Add\_u32s32\_s8( uint32 , sint32); 0x01B uint16 Mfx\_Add\_u32s32\_u16( uint32 , sint32); 0x01C uint8 Mfx\_Add\_u32s32\_u8( uint32 , sint32); 0x01D uint16 Mfx\_Add\_u32u32\_u16( uint32 , uint32); 0x01E uint8 Mfx\_Add\_u32u32\_u8( uint32 , uint32); 0x01F sint16 Mfx\_Add\_u16u16\_s16( uint16 , uint16); 0x020 uint8 Mfx\_Add\_u16u16\_u8( uint16 , uint16); 0x021 uint8 Mfx\_Add\_u16s16\_u8( uint16 , sint16); 0x022 sint8 Mfx\_Add\_u16u16\_s8( uint16 , uint16); 0x023 sint8 Mfx\_Add\_u16s16\_s8( uint16 , sint16); 0x024 sint8 Mfx\_Add\_u8u8\_s8( uint8 , uint8);

Function ID[hex] Function prototype

<span id="page-21-0"></span>**8.5.2 Subtractions**

**Mn2>\_<OutTypeMn>** d

4

**[SWS\_Mfx\_00010]** dThis routine makes a subtraction between the two arguments:

**[SWS\_Mfx\_00011]** dReturn-value shall be saturated to boundary values in the event

5

23 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

y\_value Second argument

*Parameters (in)* x\_value First argument

*Return value* <OutType> Result of the calculation *Description* This routine makes a subtraction between the two arguments.

**[SWS\_Mfx\_00012]** dHere is the list of implemented functions.c

0x025 uint8 Mfx\_Sub\_u8u8\_u8( uint8 , uint8); 0x026 sint8 Mfx\_Sub\_u8u8\_s8( uint8 , uint8); 0x027 uint8 Mfx\_Sub\_u8s8\_u8( uint8 , sint8); 0x028 sint8 Mfx\_Sub\_s8u8\_s8( sint8 , uint8); 0x029 sint8 Mfx\_Sub\_s8s8\_s8( sint8 , sint8); 0x02A uint8 Mfx\_Sub\_u16u16\_u8( uint16 , uint16); 0x02B sint8 Mfx\_Sub\_u16u16\_s8( uint16 , uint16); 0x02C uint8 Mfx\_Sub\_s16s16\_u8( sint16 , sint16); 0x02D sint8 Mfx\_Sub\_s16s16\_s8( sint16 , sint16); 0x02E uint8 Mfx\_Sub\_s32s32\_u8( sint32 , sint32); 0x02F sint8 Mfx\_Sub\_s32s32\_s8( sint32 , sint32); 0x030 uint16 Mfx\_Sub\_u16u16\_u16( uint16 , uint16); 0x031 uint16 Mfx\_Sub\_u16s16\_u16( uint16 , sint16); 0x032 sint16 Mfx\_Sub\_s16u16\_s16( sint16 , uint16); 0x033 sint16 Mfx\_Sub\_u16s16\_s16( uint16 , sint16); 0x034 uint16 Mfx\_Sub\_s16s16\_u16( sint16 , sint16); 0x035 sint16 Mfx\_Sub\_u16u16\_s16( uint16 , uint16); 0x036 sint16 Mfx\_Sub\_s16s16\_s16( sint16 , sint16); 0x037 uint8 Mfx\_Sub\_s32u32\_u8( sint32 , uint32); 0x038 sint8 Mfx\_Sub\_u32s32\_s8( uint32 , sint32); 0x039 uint16 Mfx\_Sub\_s32u32\_u16( sint32 , uint32); 0x03A uint16 Mfx\_Sub\_u32u32\_u16( uint32 , uint32); 0x03B sint16 Mfx\_Sub\_u32u32\_s16( uint32 , uint32);

Function ID[hex] Function prototype

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value - y\_valuec

of negative or positive overflow.c

c

4

**[SWS\_Mfx\_00013] Definition of API function Mfx\_Abs\_<InTypeMn1>\_<OutType**

5

24 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

0x03C uint16 Mfx\_Sub\_s32s32\_u16( sint32 , sint32); 0x03D sint16 Mfx\_Sub\_s32s32\_s16( sint32 , sint32); 0x03E uint32 Mfx\_Sub\_u32u32\_u32( uint32 , uint32); 0x03F uint32 Mfx\_Sub\_u32s32\_u32( uint32 , sint32); 0x040 uint32 Mfx\_Sub\_s32u32\_u32( sint32 , uint32); 0x041 sint32 Mfx\_Sub\_u32u32\_s32( uint32 , uint32); 0x042 sint32 Mfx\_Sub\_s32u32\_s32( sint32 , uint32); 0x043 sint32 Mfx\_Sub\_u32s32\_s32( uint32 , sint32); 0x044 uint32 Mfx\_Sub\_s32s32\_u32( sint32 , sint32); 0x045 sint32 Mfx\_Sub\_s32s32\_s32( sint32 , sint32); 0x046 sint16 Mfx\_Sub\_s32u32\_s16( sint32 , uint32); 0x047 sint8 Mfx\_Sub\_s32u32\_s8( sint32 , uint32); 0x048 sint16 Mfx\_Sub\_u32s32\_s16( uint32 , sint32); 0x049 uint16 Mfx\_Sub\_u32s32\_u16( uint32 , sint32); 0x04A uint8 Mfx\_Sub\_u32s32\_u8( uint32 , sint32); 0x04B sint8 Mfx\_Sub\_u32u32\_s8( uint32 , uint32); 0x04C uint8 Mfx\_Sub\_u32u32\_u8( uint32 , uint32); 0x04D uint16 Mfx\_Sub\_s16u16\_u16( sint16 , uint16); 0x04E uint8 Mfx\_Sub\_u16s16\_u8( uint16 , sint16); 0x04F uint8 Mfx\_Sub\_s16u16\_u8( sint16 , uint16); 0x050 sint8 Mfx\_Sub\_u16s16\_s8( uint16 , sint16); 0x051 sint8 Mfx\_Sub\_s16u16\_s8( sint16 , uint16); 0x052 uint8 Mfx\_Sub\_s8u8\_u8( sint8 , uint8); 0x053 uint8 Mfx\_Sub\_s8s8\_u8( sint8 , sint8); 0x054 sint8 Mfx\_Sub\_u8s8\_s8( uint8 , sint8);

Function ID[hex] Function prototype

<span id="page-23-0"></span>**8.5.3 Absolute value**

*Service Name* Mfx\_Abs\_<InTypeMn1>\_<OutTypeMn>

*Parameters (in)* x\_value First argument

)

*Service ID [hex]* 0x055 to 0x05E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Syntax* <OutType> Mfx\_Abs\_<InTypeMn1>\_<OutTypeMn> ( <InType1> x\_value

**Mn>** d

4

**[SWS\_Mfx\_00014]** dThis routine computes the absolute value of a signed value:

**[SWS\_Mfx\_00015]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00017] Definition of API function Mfx\_AbsDiff\_<InTypeMn1><InType**

5

25 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

*Syntax* <OutType> Mfx\_AbsDiff\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

*Return value* <OutType> Result of the calculation *Description* This routine computes the absolute value of a signed value.

**[SWS\_Mfx\_00016]** dHere is the list of implemented functions.c

0x055 uint8 Mfx\_Abs\_s8\_u8( sint8 ); 0x056 sint8 Mfx\_Abs\_s8\_s8( sint8 ); 0x057 uint8 Mfx\_Abs\_s32\_u8( sint32 ); 0x058 uint16 Mfx\_Abs\_s16\_u16( sint16 ); 0x059 sint16 Mfx\_Abs\_s16\_s16( sint16 ); 0x05A sint16 Mfx\_Abs\_s32\_s16( sint32 ); 0x05B uint32 Mfx\_Abs\_s32\_u32( sint32 ); 0x05C sint32 Mfx\_Abs\_s32\_s32( sint32 ); 0x05D sint8 Mfx\_Abs\_s32\_s8( sint32 ); 0x05E uint16 Mfx\_Abs\_s32\_u16( sint32 );

Function ID[hex] Function prototype

*Service Name* Mfx\_AbsDiff\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

*Available via* Mfx.h

Return-value = | x\_value |c

of negative or positive overflow.c

<span id="page-24-0"></span>**8.5.4 Absolute value of a difference**

)

*Parameters (in)* x\_value First argument

*Service ID [hex]* 0x05F to 0x082 *Sync/Async* Synchronous *Reentrancy* Reentrant

**Mn2>\_<OutTypeMn>** d

c

4

**[SWS\_Mfx\_00018]** dThis routine computes the absolute value of a difference between

**[SWS\_Mfx\_00019]** dReturn-value shall be saturated to boundary values in the event

5

26 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

y\_value Second argument

*Description* This routine computes the absolute value of a difference between 2 values.

*Return value* <OutType> Result of the calculation

**[SWS\_Mfx\_00020]** dHere is the list of implemented functions.c

0x05F uint8 Mfx\_AbsDiff\_u8u8\_u8( uint8 , uint8); 0x060 uint16 Mfx\_AbsDiff\_u16u16\_u16( uint16 , uint16); 0x061 uint8 Mfx\_AbsDiff\_s16s16\_u8( sint16 , sint16); 0x062 uint16 Mfx\_AbsDiff\_s16s16\_u16( sint16 , sint16); 0x063 uint8 Mfx\_AbsDiff\_u32s32\_u8( uint32 , sint32); 0x064 uint16 Mfx\_AbsDiff\_u32s32\_u16( uint32 , sint32); 0x065 uint32 Mfx\_AbsDiff\_u32s32\_u32( uint32 , sint32); 0x066 uint32 Mfx\_AbsDiff\_u32u32\_u32( uint32 , uint32); 0x067 uint8 Mfx\_AbsDiff\_s32s32\_u8( sint32 , sint32); 0x068 sint16 Mfx\_AbsDiff\_s32s32\_s16( sint32 , sint32); 0x069 sint32 Mfx\_AbsDiff\_s32s32\_s32( sint32 , sint32); 0x06A sint8 Mfx\_AbsDiff\_s32s32\_s8( sint32 , sint32); 0x06B uint16 Mfx\_AbsDiff\_s32s32\_u16( sint32 , sint32); 0x06C uint32 Mfx\_AbsDiff\_s32s32\_u32( sint32 , sint32); 0x06D uint16 Mfx\_AbsDiff\_u32u32\_u16( uint32 , uint32); 0x06E uint8 Mfx\_AbsDiff\_u32u32\_u8( uint32 , uint32); 0x06F sint8 Mfx\_Absdiff\_u32u32\_s8( uint32 , uint32); 0x070 sint16 Mfx\_Absdiff\_u32u32\_s16( uint32 , uint32); 0x071 sint32 Mfx\_Absdiff\_u32u32\_s32( uint32 , uint32); 0x072 sint8 Mfx\_Absdiff\_u32s32\_s8( uint32 , sint32); 0x073 sint16 Mfx\_Absdiff\_u32s32\_s16( uint32 , sint32); 0x074 sint32 Mfx\_Absdiff\_u32s32\_s32( uint32 , sint32); 0x075 uint16 Mfx\_AbsDiff\_u16s16\_u16( uint16 , sint16);

Function ID[hex] Function prototype

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

Return-value = | x\_value - y\_value |c

c

2 values:

of overflow.c

4

27 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

0x076 sint16 Mfx\_AbsDiff\_u16u16\_s16( uint16 , uint16); 0x077 sint16 Mfx\_AbsDiff\_u16s16\_s16( uint16 , sint16); 0x078 sint16 Mfx\_AbsDiff\_s16s16\_s16( sint16 , sint16); 0x079 uint8 Mfx\_AbsDiff\_u16u16\_u8( uint16 , uint16); 0x07A uint8 Mfx\_AbsDiff\_u16s16\_u8( uint16 , sint16); 0x07B sint8 Mfx\_AbsDiff\_u16u16\_s8( uint16 , uint16); 0x07C sint8 Mfx\_AbsDiff\_u16s16\_s8( uint16 , sint16); 0x07D sint8 Mfx\_AbsDiff\_s16s16\_s8( sint16 , sint16); 0x07E uint8 Mfx\_AbsDiff\_u8s8\_u8( uint8 , sint8); 0x07F uint8 Mfx\_AbsDiff\_s8s8\_u8( sint8 , sint8); 0x080 sint8 Mfx\_AbsDiff\_u8u8\_s8( uint8 , uint8); 0x081 sint8 Mfx\_AbsDiff\_u8s8\_s8( uint8 , sint8); 0x082 sint8 Mfx\_AbsDiff\_s8s8\_s8( sint8 , sint8);

Function ID[hex] Function prototype

**[SWS\_Mfx\_00021] Definition of API function Mfx\_Mul\_<InTypeMn1><InType**

*Service Name* Mfx\_Mul\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Parameters (in)* x\_value First argument

*Return value* <OutType> Result of the calculation

*Description* This routine makes a multiplication between the two arguments.

)

*Service ID [hex]* 0x083 to 0x0A7 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value \* y\_valuec

of negative or positive overflow.c

c

<InType1> x\_value, <InType2> y\_value

*Syntax* <OutType> Mfx\_Mul\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

y\_value Second argument

**[SWS\_Mfx\_00022]** dThis routine makes a multiplication between the two arguments:

**[SWS\_Mfx\_00023]** dReturn-value shall be saturated to boundary values in the event

28 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-27-0"></span>**8.5.5 Multiplications**

**Mn2>\_<OutTypeMn>** d

**[SWS\_Mfx\_00024]** dHere is the list of implemented functions.c

0x083 uint8 Mfx\_Mul\_u8u8\_u8( uint8 , uint8); 0x084 uint8 Mfx\_Mul\_s8s8\_u8( sint8 , sint8); 0x085 sint8 Mfx\_Mul\_s8s8\_s8( sint8 , sint8);

0x086 uint16 Mfx\_Mul\_u16u16\_u16( uint16 , uint16); 0x087 uint16 Mfx\_Mul\_s16s16\_u16( sint16 , sint16); 0x088 uint8 Mfx\_Mul\_s16s16\_u8( sint16 , sint16); 0x089 sint8 Mfx\_Mul\_s16s16\_s8( sint16 , sint16); 0x08A sint16 Mfx\_Mul\_s16s16\_s16( sint16 , sint16); 0x08B uint32 Mfx\_Mul\_u32u32\_u32( uint32 , uint32); 0x08C sint32 Mfx\_Mul\_u32u32\_s32( uint32 , uint32); 0x08D uint32 Mfx\_Mul\_s32s32\_u32( sint32 , sint32); 0x08E uint8 Mfx\_Mul\_s32s32\_u8( sint32 , sint32); 0x08F sint8 Mfx\_Mul\_u32u32\_s8( uint32 , uint32); 0x090 sint8 Mfx\_Mul\_s32s32\_s8( sint32 , sint32); 0x091 sint16 Mfx\_Mul\_u32u32\_s16( uint32 , uint32); 0x092 sint16 Mfx\_Mul\_s32s32\_s16( sint32 , sint32); 0x093 uint16 Mfx\_Mul\_s32s32\_u16( sint32 , sint32); 0x094 sint32 Mfx\_Mul\_s32s32\_s32( sint32 , sint32); 0x095 sint16 Mfx\_Mul\_u32s32\_s16( uint32 , sint32); 0x096 sint8 Mfx\_Mul\_u32s32\_s8( uint32 , sint32); 0x097 uint8 Mfx\_Mul\_u32s32\_u8( uint32 , sint32); 0x098 uint16 Mfx\_Mul\_u32u32\_u16( uint32 , uint32); 0x099 uint8 Mfx\_Mul\_u32u32\_u8( uint32 , uint32); 0x09A uint8 Mfx\_Mul\_u8s8\_u8( uint8 , sint8); 0x09B sint8 Mfx\_Mul\_u8s8\_s8( uint8 , sint8); 0x09C uint16 Mfx\_Mul\_u16s16\_u16( uint16 , sint16); 0x09D sint16 Mfx\_Mul\_u16s16\_s16( uint16 , sint16); 0x09E sint32 Mfx\_Mul\_u16s16\_s32( uint16 , sint16); 0x09F uint16 Mfx\_Mul\_u32s32\_u16( uint32 , sint32); 0x0A0 uint32 Mfx\_Mul\_u32s32\_u32( uint32 , sint32); 0x0A1 sint32 Mfx\_Mul\_u32s32\_s32( uint32 , sint32); 0x0A2 sint16 Mfx\_Mul\_u16u16\_s16( uint16 , uint16); 0x0A3 uint8 Mfx\_Mul\_u16u16\_u8( uint16 , uint16); 0x0A4 uint8 Mfx\_Mul\_u16s16\_u8( uint16 , sint16); 0x0A5 sint8 Mfx\_Mul\_u16u16\_s8( uint16 , uint16); 0x0A6 sint8 Mfx\_Mul\_u16s16\_s8( uint16 , sint16); 0x0A7 sint8 Mfx\_Mul\_u8u8\_s8( uint8 , uint8);

29 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Function ID[hex] Function prototype

**[SWS\_Mfx\_00025] Definition of API function Mfx\_Div\_<InTypeMn1><InType**

<span id="page-29-0"></span>**8.5.6 Divisions rounded towards 0**

)

*Service ID [hex]* 0x0A8 to 0x0D7 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value / y\_valuec

of negative or positive overflow.c

c

*Service Name* Mfx\_Div\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Parameters (in)* x\_value First argument

*Return value* <OutType> Result of the calculation *Description* These routines make a division between the two arguments.

<InType1> x\_value, <InType2> y\_value

*Syntax* <OutType> Mfx\_Div\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

y\_value Second argument

**[SWS\_Mfx\_00026]** dThese routines make a division between the two arguments:

\* If x\_value ≥ 0 then the function returns the maximum value of the output type

\* If x\_value < 0 then the function returns the minimum value of the output typec

**[SWS\_Mfx\_00028]** dThe result after division by zero is defined by:

**[SWS\_Mfx\_00030]** dThe result is rounded towards 0.c

**[SWS\_Mfx\_00031]** dHere is the list of implemented functions.c

0x0A8 uint8 Mfx\_Div\_u8u8\_u8( uint8 , uint8); 0x0A9 uint8 Mfx\_Div\_s8u8\_u8( sint8 , uint8); 0x0AA uint8 Mfx\_Div\_u8s8\_u8( uint8 , sint8);

5

30 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Function ID[hex] Function prototype

**[SWS\_Mfx\_00027]** dReturn-value shall be saturated to boundary values in the event

**Mn2>\_<OutTypeMn>** d

4

31 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Function ID[hex] Function prototype

0x0AB uint8 Mfx\_Div\_s8s8\_u8( sint8 , sint8); 0x0AC sint8 Mfx\_Div\_u8s8\_s8( uint8 , sint8); 0x0AD sint8 Mfx\_Div\_s8u8\_s8( sint8 , uint8); 0x0AE sint8 Mfx\_Div\_s8s8\_s8( sint8 , sint8);

0x0AF uint16 Mfx\_Div\_u16u16\_u16( uint16 , uint16); 0x0B0 uint16 Mfx\_Div\_s16u16\_u16( sint16 , uint16); 0x0B1 uint16 Mfx\_Div\_u16s16\_u16( uint16 , sint16); 0x0B2 sint16 Mfx\_Div\_u16s16\_s16( uint16 , sint16); 0x0B3 sint16 Mfx\_Div\_s16u16\_s16( sint16 , uint16); 0x0B4 uint16 Mfx\_Div\_s16s16\_u16( sint16 , sint16); 0x0B5 uint8 Mfx\_Div\_s16s16\_u8( sint16 , sint16); 0x0B6 sint8 Mfx\_Div\_s16s16\_s8( sint16 , sint16); 0x0B7 sint16 Mfx\_Div\_s16s16\_s16( sint16 , sint16); 0x0B8 sint16 Mfx\_Div\_s32u32\_s16( sint32 , uint32); 0x0B9 uint32 Mfx\_Div\_u32u32\_u32( uint32 , uint32); 0x0BA uint32 Mfx\_Div\_s32u32\_u32( sint32 , uint32); 0x0BB uint32 Mfx\_Div\_u32s32\_u32( uint32 , sint32); 0x0BC sint32 Mfx\_Div\_u32s32\_s32( uint32 , sint32); 0x0BD sint32 Mfx\_Div\_s32u32\_s32( sint32 , uint32); 0x0BE uint32 Mfx\_Div\_s32s32\_u32( sint32 , sint32); 0x0BF uint8 Mfx\_Div\_s32s32\_u8( sint32 , sint32); 0x0C0 sint8 Mfx\_Div\_s32s32\_s8( sint32 , sint32); 0x0C1 uint16 Mfx\_Div\_s32s32\_u16( sint32 , sint32); 0x0C2 sint16 Mfx\_Div\_s32s32\_s16( sint32 , sint32); 0x0C3 sint32 Mfx\_Div\_s32s32\_s32( sint32 , sint32); 0x0C4 sint8 Mfx\_Div\_u32u32\_s8( uint32 , uint32); 0x0C5 sint16 Mfx\_Div\_u32u32\_s16( uint32 , uint32); 0x0C6 sint32 Mfx\_Div\_u32u32\_s32( uint32 , uint32); 0x0C7 sint8 Mfx\_Div\_s32u32\_s8( sint32 , uint32); 0x0C8 uint16 Mfx\_Div\_s32u32\_u16( sint32 , uint32); 0x0C9 uint8 Mfx\_Div\_s32u32\_u8( sint32 , uint32); 0x0CA sint16 Mfx\_Div\_u32s32\_s16( uint32 , sint32); 0x0CB sint8 Mfx\_Div\_u32s32\_s8( uint32 , sint32); 0x0CC uint16 Mfx\_Div\_u32s32\_u16( uint32 , sint32); 0x0CD uint8 Mfx\_Div\_u32s32\_u8( uint32 , sint32); 0x0CE uint16 Mfx\_Div\_u32u32\_u16( uint32 , uint32); 0x0CF uint8 Mfx\_Div\_u32u32\_u8( uint32 , uint32); 0x0D0 sint16 Mfx\_Div\_u16u16\_s16( uint16 , uint16); 0x0D1 uint8 Mfx\_Div\_u16u16\_u8( uint16 , uint16); 0x0D2 uint8 Mfx\_Div\_u16s16\_u8( uint16 , sint16); 0x0D3 uint8 Mfx\_Div\_s16u16\_u8( sint16 , uint16); 0x0D4 sint8 Mfx\_Div\_u16u16\_s8( uint16 , uint16); 0x0D5 sint8 Mfx\_Div\_u16s16\_s8( uint16 , sint16); 0x0D6 sint8 Mfx\_Div\_s16u16\_s8( sint16 , uint16); 0x0D7 sint8 Mfx\_Div\_u8u8\_s8( uint8 , uint8);

**[SWS\_Mfx\_00032] Definition of API function Mfx\_RDiv\_<InTypeMn1><InType**

*Service Name* Mfx\_RDiv\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

)

*Parameters (in)* x\_value First argument

*Return value* <OutType> Result of the calculation *Description* These routines make a division between the two arguments.

*Service ID [hex]* 0x0D8 to 0x107 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value / y\_valuec

of negative or positive overflow.c

**[SWS\_Mfx\_00037]** dThe result is rounded off.c

c

<InType1> x\_value, <InType2> y\_value

*Syntax* <OutType> Mfx\_RDiv\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

y\_value Second argument

**[SWS\_Mfx\_00033]** dThese routines make a division between the two arguments:

\* If x\_value ≥ 0 then the function returns the maximum value of the output type

\* If x\_value < 0 then the function returns the minimum value of the output typec

**[SWS\_Mfx\_00035]** dThe result after division by zero is defined by:

**[SWS\_Mfx\_00038]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype : RDiv

0x0D8 uint8 Mfx\_RDiv\_u8u8\_u8( uint8 , uint8); 0x0D9 uint8 Mfx\_RDiv\_s8u8\_u8( sint8 , uint8); 0x0DA uint8 Mfx\_RDiv\_u8s8\_u8( uint8 , sint8);

5

32 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

**[SWS\_Mfx\_00034]** dReturn-value shall be saturated to boundary values in the event

<span id="page-31-0"></span>**8.5.7 Divisions rounded off**

**Mn2>\_<OutTypeMn>** d

4

33 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Function ID[hex] Function prototype : RDiv

0x0DB uint8 Mfx\_RDiv\_s8s8\_u8( sint8 , sint8); 0x0DC sint8 Mfx\_RDiv\_u8s8\_s8( uint8 , sint8); 0x0DD sint8 Mfx\_RDiv\_s8u8\_s8( sint8 , uint8); 0x0DE sint8 Mfx\_RDiv\_s8s8\_s8( sint8 , sint8);

0x0DF uint16 Mfx\_RDiv\_u16u16\_u16( uint16 , uint16); 0x0E0 uint16 Mfx\_RDiv\_s16u16\_u16( sint16 , uint16); 0x0E1 uint16 Mfx\_RDiv\_u16s16\_u16( uint16 , sint16); 0x0E2 sint16 Mfx\_RDiv\_u16s16\_s16( uint16 , sint16); 0x0E3 sint16 Mfx\_RDiv\_s16u16\_s16( sint16 , uint16); 0x0E4 uint16 Mfx\_RDiv\_s16s16\_u16( sint16 , sint16); 0x0E5 uint8 Mfx\_RDiv\_s16s16\_u8( sint16 , sint16); 0x0E6 sint8 Mfx\_RDiv\_s16s16\_s8( sint16 , sint16); 0x0E7 sint16 Mfx\_RDiv\_s16s16\_s16( sint16 , sint16); 0x0E8 sint16 Mfx\_RDiv\_s32u32\_s16( sint32 , uint32); 0x0E9 uint32 Mfx\_RDiv\_u32u32\_u32( uint32 , uint32); 0x0EA uint32 Mfx\_RDiv\_s32u32\_u32( sint32 , uint32); 0x0EB uint32 Mfx\_RDiv\_u32s32\_u32( uint32 , sint32); 0x0EC sint32 Mfx\_RDiv\_u32s32\_s32( uint32 , sint32); 0x0ED sint32 Mfx\_RDiv\_s32u32\_s32( sint32 , uint32); 0x0EE uint32 Mfx\_RDiv\_s32s32\_u32( sint32 , sint32); 0x0EF uint8 Mfx\_RDiv\_s32s32\_u8( sint32 , sint32); 0x0F0 sint8 Mfx\_RDiv\_s32s32\_s8( sint32 , sint32); 0x0F1 uint16 Mfx\_RDiv\_s32s32\_u16( sint32 , sint32); 0x0F2 sint16 Mfx\_RDiv\_s32s32\_s16( sint32 , sint32); 0x0F3 sint32 Mfx\_RDiv\_s32s32\_s32( sint32 , sint32); 0x0F4 sint8 Mfx\_RDiv\_u32u32\_s8( uint32 , uint32); 0x0F5 sint16 Mfx\_RDiv\_u32u32\_s16( uint32 , uint32); 0x0F6 sint32 Mfx\_RDiv\_u32u32\_s32( uint32 , uint32); 0x0F7 sint8 Mfx\_RDiv\_s32u32\_s8( sint32 , uint32); 0x0F8 uint16 Mfx\_RDiv\_s32u32\_u16( sint32 , uint32); 0x0F9 uint8 Mfx\_RDiv\_s32u32\_u8( sint32 , uint32); 0x0FA sint16 Mfx\_RDiv\_u32s32\_s16( uint32 , sint32); 0xoFB sint8 Mfx\_RDiv\_u32s32\_s8( uint32 , sint32); 0x0FC uint16 Mfx\_RDiv\_u32s32\_u16( uint32 , sint32); 0x0FD uint8 Mfx\_RDiv\_u32s32\_u8( uint32 , sint32); 0x0FE uint16 Mfx\_RDiv\_u32u32\_u16( uint32 , uint32); 0x0FF uint8 Mfx\_RDiv\_u32u32\_u8( uint32 , uint32); 0x100 sint16 Mfx\_RDiv\_u16u16\_s16( uint16 , uint16); 0x101 uint8 Mfx\_RDiv\_u16u16\_u8( uint16 , uint16); 0x102 uint8 Mfx\_RDiv\_u16s16\_u8( uint16 , sint16); 0x103 uint8 Mfx\_RDiv\_s16u16\_u8( sint16 , uint16); 0x104 sint8 Mfx\_RDiv\_u16u16\_s8( uint16 , uint16); 0x105 sint8 Mfx\_RDiv\_u16s16\_s8( uint16 , sint16); 0x106 sint8 Mfx\_RDiv\_s16u16\_s8( sint16 , uint16); 0x107 sint8 Mfx\_RDiv\_u8u8\_s8( uint8 , uint8);

<span id="page-33-0"></span>**8.5.8 Combinations of multiplication and division rounded towards 0**

*Service Name* Mfx\_MulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>

x\_value First argument y\_value Second argument

z\_value Third argument

<InType1> x\_value, <InType2> y\_value, <InType3> z\_value

*Return value* <OutType> Result of the calculation

argument.

**Mn2><InTypeMn3>\_<OutTypeMn>** d

)

*Service ID [hex]* 0x108 to 0x121 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

and a division by the third argument:

of negative or positive overflow.c

Return-value = x\_value \* y\_value / z\_valuec

*Parameters (in)*

c

type

**[SWS\_Mfx\_00039] Definition of API function Mfx\_MulDiv\_<InTypeMn1><InType**

*Syntax* <OutType> Mfx\_MulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn> (

*Description* These routines make a multiplication between the two arguments and a division by the third

**[SWS\_Mfx\_00040]** dThese routines make a multiplication between the two arguments

**[SWS\_Mfx\_00041]** dReturn-value shall be saturated to boundary values in the event

\* If x\_value\*y\_value ≥ 0 then the function returns the maximum value of the output

\* If x\_value\*y\_value < 0 then the function returns the minimum value of the output typec

34 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

**[SWS\_Mfx\_00042]** dThe result after division by zero is defined by:

**[SWS\_Mfx\_00044]** dThe result is rounded towards 0.c

**[SWS\_Mfx\_00045]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype : Div

0x108 uint16 Mfx\_MulDiv\_s32s32s32\_u16( sint32 , sint32 , sint32); 0x109 sint16 Mfx\_MulDiv\_s32s32s32\_s16( sint32 , sint32 , sint32); 0x10A uint16 Mfx\_MulDiv\_u32u32u16\_u16( uint32 , uint32 ,

0x10B sint16 Mfx\_MulDiv\_s32s32s16\_s16( sint32 , sint32 , sint16); 0x10C uint16 Mfx\_MulDiv\_s16u16s16\_u16( sint16 , uint16 , sint16); 0x10D uint16 Mfx\_MulDiv\_s16u16u16\_u16( sint16 , uint16 , uint16); 0x10E uint16 Mfx\_MulDiv\_u16u16u16\_u16( uint16 , uint16 ,

0x10F sint16 Mfx\_MulDiv\_s16u16s16\_s16( sint16 , uint16 , sint16); 0x110 sint16 Mfx\_MulDiv\_s16s16u16\_s16( sint16 , sint16 , uint16); 0x111 sint16 Mfx\_MulDiv\_s16u16u16\_s16( sint16 , uint16 , uint16); 0x112 sint16 Mfx\_MulDiv\_s16s16s16\_s16( sint16 , sint16 , sint16); 0x113 uint32 Mfx\_MulDiv\_u32u32u32\_u32( uint32 , uint32 ,

0x114 uint32 Mfx\_MulDiv\_u32u32s32\_u32( uint32 , uint32 , sint32); 0x115 uint32 Mfx\_MulDiv\_u32s32u32\_u32( uint32 , sint32 , uint32); 0x116 uint32 Mfx\_MulDiv\_u32s32s32\_u32( uint32 , sint32 , sint32); 0x117 sint32 Mfx\_MulDiv\_s32s32u32\_s32( sint32 , sint32 , uint32); 0x118 sint32 Mfx\_MulDiv\_s32u32s32\_s32( sint32 , uint32 , sint32); 0x119 sint32 Mfx\_MulDiv\_s32u32u32\_s32( sint32 , uint32 , uint32); 0x11A sint32 Mfx\_MulDiv\_s32s32s32\_s32( sint32 , sint32 , sint32); 0x11B uint16 Mfx\_MulDiv\_u32u32u32\_u16( uint32 , uint32 ,

uint16);

uint16);

uint32);

uint32);

0x11C uint16 Mfx\_MulDiv\_u16s16s16\_u16( uint16 , sint16 , sint16); 0x11D uint16 Mfx\_MulDiv\_u16s16u16\_u16( uint16 , sint16 , uint16); 0x11E sint16 Mfx\_MulDiv\_u16s16s16\_s16( uint16 , sint16 , sint16); 0x11F sint16 Mfx\_MulDiv\_u16s16u16\_s16( uint16 , sint16 , uint16); 0x120 sint32 Mfx\_MulDiv\_u32s32s32\_s32( uint32 , sint32 , sint32); 0x121 sint32 Mfx\_MulDiv\_u32s32u32\_s32( uint32 , sint32 , uint32);

Note : The redundancy due to commutativity will be reduced in the next version

35 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-35-0"></span>**8.5.9 Combinations of multiplication and division rounded off**

*Service Name* Mfx\_RMulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>

x\_value First argument y\_value Second argument

z\_value Third argument

<InType1> x\_value, <InType2> y\_value, <InType3> z\_value

*Return value* <OutType> Result of the calculation

argument.

**Mn2><InTypeMn3>\_<OutTypeMn>** d

)

*Service ID [hex]* 0x122 to 0x13B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

and a division by the third argument:

of negative or positive overflow.c

Return-value = x\_value \* y\_value / z\_valuec

**[SWS\_Mfx\_00051]** dThe result is rounded off.c

*Parameters (in)*

c

type

**[SWS\_Mfx\_00046] Definition of API function Mfx\_RMulDiv\_<InTypeMn1><InType**

*Syntax* <OutType> Mfx\_RMulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn> (

*Description* These routines make a multiplication between the two arguments and a division by the third

**[SWS\_Mfx\_00047]** dThese routines make a multiplication between the two arguments

**[SWS\_Mfx\_00048]** dReturn-value shall be saturated to boundary values in the event

\* If x\_value\*y\_value ≥ 0 then the function returns the maximum value of the output

\* If x\_value\*y\_value < 0 then the function returns the minimum value of the output typec

36 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

**[SWS\_Mfx\_00049]** dThe result after division by zero is defined by:

**[SWS\_Mfx\_00052]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype : RDiv

0x122 uint16 Mfx\_RMulDiv\_s32s32s32\_u16( sint32 , sint32 ,

0x123 sint16 Mfx\_RMulDiv\_s32s32s32\_s16( sint32 , sint32 ,

0x124 uint16 Mfx\_RMulDiv\_u32u32u16\_u16( uint32 , uint32 ,

0x125 sint16 Mfx\_RMulDiv\_s32s32s16\_s16( sint32 , sint32 ,

0x126 uint16 Mfx\_RMulDiv\_s16u16s16\_u16( sint16 , uint16 ,

0x127 uint16 Mfx\_RMulDiv\_s16u16u16\_u16( sint16 , uint16 ,

0x128 uint16 Mfx\_RMulDiv\_u16u16u16\_u16( uint16 , uint16 ,

0x129 sint16 Mfx\_RMulDiv\_s16u16s16\_s16( sint16 , uint16 ,

0x12A sint16 Mfx\_RMulDiv\_s16s16u16\_s16( sint16 , sint16 ,

0x12B sint16 Mfx\_RMulDiv\_s16u16u16\_s16( sint16 , uint16 ,

0x12C sint16 Mfx\_RMulDiv\_s16s16s16\_s16( sint16 , sint16 ,

0x12D uint32 Mfx\_RMulDiv\_u32u32u32\_u32( uint32 , uint32 ,

0x12E uint32 Mfx\_RMulDiv\_u32u32s32\_u32( uint32 , uint32 ,

0x12F uint32 Mfx\_RMulDiv\_u32s32u32\_u32( uint32 , sint32 ,

0x130 uint32 Mfx\_RMulDiv\_u32s32s32\_u32( uint32 , sint32 ,

0x131 sint32 Mfx\_RMulDiv\_s32s32u32\_s32( sint32 , sint32 ,

0x132 sint32 Mfx\_RMulDiv\_s32u32s32\_s32( sint32 , uint32 ,

0x133 sint32 Mfx\_RMulDiv\_s32u32u32\_s32( sint32 , uint32 ,

0x134 sint32 Mfx\_RMulDiv\_s32s32s32\_s32( sint32 , sint32 ,

0x135 uint16 Mfx\_RMulDiv\_u32u32u32\_u16( uint32 , uint32 ,

0x136 uint16 Mfx\_RMulDiv\_u16s16s16\_u16( uint16 , sint16 ,

0x137 uint16 Mfx\_RMulDiv\_u16s16u16\_u16( uint16 , sint16 ,

0x138 sint16 Mfx\_RMulDiv\_u16s16s16\_s16( uint16 , sint16 ,

0x139 sint16 Mfx\_RMulDiv\_u16s16u16\_s16( uint16 , sint16 ,

0x13A sint32 Mfx\_RMulDiv\_u32s32s32\_s32( uint32 , sint32 ,

0x13B sint32 Mfx\_RMulDiv\_u32s32u32\_s32( uint32 , sint32 ,

Note : The redundancy due to commutativity will be reduced in the next version

37 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

sint32);

sint32);

uint16);

sint16);

sint16);

uint16);

uint16);

sint16);

uint16);

uint16);

sint16);

uint32);

sint32);

uint32);

sint32);

uint32);

sint32);

uint32);

sint32);

uint32);

sint16);

uint16);

sint16);

uint16);

sint32);

uint32);

<span id="page-37-0"></span>**8.5.10 Combinations of multiplication and shift right**

*Service Name* Mfx\_MulShRight\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value, uint8 shift

*Return value* <OutType> Result of the calculation

by the third argument.

and applies a shift right defined by the third argument:

**[SWS\_Mfx\_00057]** dHere is the list of implemented functions.c

0x13C uint8 Mfx\_MulShRight\_s16s16u8\_u8(

0x13D sint8 Mfx\_MulShRight\_s16s16u8\_s8(

Function ID[hex] Function prototype Associated

sint16 , sint16 , uint8 );

sint16 , sint16 , uint8 );

Return-value = (x\_value \* y\_value) >> shiftc

x\_value First factor y\_value Second factor

**TypeMn2>\_<OutTypeMn>** d

*Service ID [hex]* 0x13C to 0x151 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

keep the bit of sign.c

of negative or positive overflow.c

*Parameters (in)*

c

)

**[SWS\_Mfx\_00053] Definition of API function Mfx\_MulShRight\_<InTypeMn1><In**

*Description* This routine makes a multiplication between the two arguments and applies a shift right defined

**[SWS\_Mfx\_00054]** dThis routine makes a multiplication between the two arguments

**[SWS\_Mfx\_00055]** dWe precise that for the shift right of a negative number, we always

**[SWS\_Mfx\_00056]** dReturn-value shall be saturated to boundary values in the event

5

38 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

shift Shift left of the fixed point result. Must be a constant expression.

Maximum shift according to SWS\_Mfx\_00057

maximum shift

30

30

*Syntax* <OutType> Mfx\_MulShRight\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

maximum shift

30

30

63

63

63

63

63

63

62

62

62

62

62

62

63

63

63

63

63

63

4

s16( sint16 , sint16 , uint8 );

u16( sint16 , sint16 , uint8 );

uint32 , sint32 , uint8 );

uint32 , sint32 , uint8 );

u16( uint32 , sint32 , uint8 );

s16( uint32 , sint32 , uint8 );

u32( uint32 , sint32 , uint8 );

s32( uint32 , sint32 , uint8 );

sint32 , sint32 , uint8 );

sint32 , sint32 , uint8 );

s16( sint32 , sint32 , uint8 );

u16( sint32 , sint32 , uint8 );

u32( sint32 , sint32 , uint8 );

s32( sint32 , sint32 , uint8 );

uint32 , uint32 , uint8 );

uint32 , uint32 , uint8 );

u16( uint32 , uint32 , uint8 );

s16( uint32 , uint32 , uint8 );

u32( uint32 , uint32 , uint8 );

s32( uint32 , uint32 , uint8 );

If you want to see an example of the use of these functions, see [Section](#page-67-1) [8.7.1](#page-67-1) .

39 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Function ID[hex] Function prototype Associated

0x13E sint16 Mfx\_MulShRight\_s16s16u8\_

0x13F uint16 Mfx\_MulShRight\_s16s16u8\_

0x140 uint8 Mfx\_MulShRight\_u32s32u8\_u8(

0x141 sint8 Mfx\_MulShRight\_u32s32u8\_s8(

0x142 uint16 Mfx\_MulShRight\_u32s32u8\_

0x143 sint16 Mfx\_MulShRight\_u32s32u8\_

0x144 uint32 Mfx\_MulShRight\_u32s32u8\_

0x145 sint32 Mfx\_MulShRight\_u32s32u8\_

0x146 sint8 Mfx\_MulShRight\_s32s32u8\_s8(

0x147 uint8 Mfx\_MulShRight\_s32s32u8\_u8(

0x148 sint16 Mfx\_MulShRight\_s32s32u8\_

0x149 uint16 Mfx\_MulShRight\_s32s32u8\_

0x14A uint32 Mfx\_MulShRight\_s32s32u8\_

0x14B sint32 Mfx\_MulShRight\_s32s32u8\_

0x14C uint8 Mfx\_MulShRight\_u32u32u8\_u8(

0x14D sint8 Mfx\_MulShRight\_u32u32u8\_s8(

0x14E uint16 Mfx\_MulShRight\_u32u32u8\_

0x14F sint16 Mfx\_MulShRight\_u32u32u8\_

0x150 uint32 Mfx\_MulShRight\_u32u32u8\_

0x151 sint32 Mfx\_MulShRight\_u32u32u8\_

<span id="page-39-0"></span>**8.5.11 Combinations of division and shift left**

)

*Return value* <OutType> Quotient result

Return-value = (x\_value << shift) / y\_valuec

*Service Name* Mfx\_DivShLeft\_<InTypeMn1><InTypeMn2>u8\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value, uint8 shift

x\_value Numerator y\_value Denominator

makes a division by the second argument.

the first argument, and then makes a division by the second argument:

**[SWS\_Mfx\_00062]** dThe result after division by zero is defined by:

**[SWS\_Mfx\_00064]** dHere is the list of implemented functions.c

**TypeMn2>u8\_<OutTypeMn>** d

*Service ID [hex]* 0x152 to 0x16E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

keep the bit of sign.c

of negative or positive overflow.c

*Parameters (in)*

c

**[SWS\_Mfx\_00058] Definition of API function Mfx\_DivShLeft\_<InTypeMn1><In**

shift Shift left of the fixed point result. Must be a constant expression.

Maximum shift according to SWS\_Mfx\_00064

*Syntax* <OutType> Mfx\_DivShLeft\_<InTypeMn1><InTypeMn2>u8\_<OutTypeMn> (

*Description* This routine applies a shift left defined by the third argument to the first argument, and then

**[SWS\_Mfx\_00059]** dThis routine applies a shift left defined by the third argument to

**[SWS\_Mfx\_00060]** dWe precise that for the shift left of a negative number, we always

**[SWS\_Mfx\_00061]** dReturn-value shall be saturated to boundary values in the event

\* If x\_value ≥ 0 then the function returns the maximum value of the output type

\* If x\_value < 0 then the function returns the minimum value of the output typec

40 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

8

16

16

16

16

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

31

Function ID[hex] Function prototype Associated maximum shift

uint16 , uint16 , uint8 );

uint16 , uint16 , uint8 );

sint16 , sint16 , uint8 );

sint16 , uint16 , uint8 );

uint32 , uint32 , uint8 );

uint32 , uint32 , uint8 );

sint32 , sint32 , uint8 );

sint32 , uint32 , uint8 );

uint32 , sint32 , uint8 );

uint32 , sint32 , uint8 );

uint32 , sint32 , uint8 );

uint32 , sint32 , uint8 );

uint32 , sint32 , uint8 );

uint32 , sint32 , uint8 );

sint32 , sint32 , uint8 );

sint32 , sint32 , uint8 );

sint32 , sint32 , uint8 );

sint32 , sint32 , uint8 );

sint32 , sint32 , uint8 );

uint32 , uint32 , uint8 );

uint32 , uint32 , uint8 );

uint32 , uint32 , uint8 );

uint32 , uint32 , uint8 );

sint32 , uint32 , uint8 );

sint32 , uint32 , uint8 );

sint32 , uint32 , uint8 );

5

41 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

, uint8 , uint8 );

0x152 uint8 Mfx\_DivShLeft\_u8u8u8\_u8( uint8

0x153 uint8 Mfx\_DivShLeft\_u16u16u8\_u8(

0x154 uint16 Mfx\_DivShLeft\_u16u16u8\_u16(

0x155 sint16 Mfx\_DivShLeft\_s16s16u8\_s16(

0x156 sint16 Mfx\_DivShLeft\_s16u16u8\_s16(

0x157 uint16 Mfx\_DivShLeft\_u32u32u8\_u16(

0x158 uint32 Mfx\_DivShLeft\_u32u32u8\_u32(

0x159 sint32 Mfx\_DivShLeft\_s32s32u8\_s32(

0x15A sint32 Mfx\_DivShLeft\_s32u32u8\_s32(

0x15B uint8 Mfx\_DivShLeft\_u32s32u8\_u8(

0x15C sint8 Mfx\_DivShLeft\_u32s32u8\_s8(

0x15D uint16 Mfx\_DivShLeft\_u32s32u8\_u16(

0x15E sint16 Mfx\_DivShLeft\_u32s32u8\_s16(

0x15F uint32 Mfx\_DivShLeft\_u32s32u8\_u32(

0x160 sint32 Mfx\_DivShLeft\_u32s32u8\_s32(

0x161 sint8 Mfx\_DivShLeft\_s32s32u8\_s8(

0x162 uint8 Mfx\_DivShLeft\_s32s32u8\_u8(

0x163 sint16 Mfx\_DivShLeft\_s32s32u8\_s16(

0x164 uint16 Mfx\_DivShLeft\_s32s32u8\_u16(

0x165 uint32 Mfx\_DivShLeft\_s32s32u8\_u32(

0x166 uint8 Mfx\_DivShLeft\_u32u32u8\_u8(

0x167 sint8 Mfx\_DivShLeft\_u32u32u8\_s8(

0x168 sint16 Mfx\_DivShLeft\_u32u32u8\_s16(

0x169 sint32 Mfx\_DivShLeft\_u32u32u8\_s32(

0x16A uint8 Mfx\_DivShLeft\_s32u32u8\_u8(

0x16B sint8 Mfx\_DivShLeft\_s32u32u8\_s8(

0x16C uint16 Mfx\_DivShLeft\_s32u32u8\_u16(

31

31

4

Function ID[hex] Function prototype Associated maximum shift

sint32 , uint32 , uint8 );

sint32 , uint32 , uint8 );

**[SWS\_Mfx\_00065] Definition of API function Mfx\_Mod\_<TypeMn>** d

y\_value Second argument

**[SWS\_Mfx\_00068]** dIn other cases, Return-value = x\_value mod y\_valuec

**[SWS\_Mfx\_00069]** dThe sign of the remainder is the same than the sign of x\_value.c

42 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

*Description* This routine returns the remainder of the division x\_value / y\_value if y\_value is not zero.

If you want to see an example of the use of these functions, see [Section](#page-67-2) [8.7.2](#page-67-2) .

0x16D sint16 Mfx\_DivShLeft\_s32u32u8\_s16(

0x16E uint32 Mfx\_DivShLeft\_s32u32u8\_u32(

<span id="page-41-0"></span>**8.5.12 Modulo**

*Service Name* Mfx\_Mod\_<TypeMn>

*Service ID [hex]* 0x16F to 0x178 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

c

*Syntax* <Type> Mfx\_Mod\_<TypeMn> (

)

*Parameters (in)* x\_value First argument

*Return value* <Type> Result of the calculation

**[SWS\_Mfx\_00066]** dIf y\_value is zero, the result is zero.c

**[SWS\_Mfx\_00070]** dHere is the list of implemented functions.c

<Type> x\_value, <Type> y\_value

Function ID[hex] Function prototype

0x16F uint8 Mfx\_Mod\_u8( uint8 , uint8); 0x170 sint8 Mfx\_Mod\_s8( sint8 , sint8); 0x171 uint16 Mfx\_Mod\_u16( uint16 , uint16); 0x172 sint16 Mfx\_Mod\_s16( sint16 , sint16); 0x173 uint32 Mfx\_Mod\_u32( uint32 , uint32); 0x174 sint32 Mfx\_Mod\_s32( sint32 , sint32); 0x175 uint8 Mfx\_Mod\_u32u32\_u8( uint32 , uint32) 0x176 sint8 Mfx\_Mod\_s32s32\_s8( sint32 , sint32) 0x177 uint16 Mfx\_Mod\_u32u32\_u16( uint32 , uint32) 0x178 sint16 Mfx\_Mod\_s32s32\_s16( sint32 , sint32)

43 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-43-0"></span>**8.5.13 Limiting**

*Parameters (in)*

c

*Service Name* Mfx\_Limit\_<TypeMn>

*Service ID [hex]* 0x179 to 0x17E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Syntax* <Type> Mfx\_Limit\_<TypeMn> (

)

<Type> value, <Type> min\_value, <Type> max\_value

*Return value* <Type> Result of the calculation

**[SWS\_Mfx\_00073] Definition of API function Mfx\_Limit\_<TypeMn>** d

value input value.

*Description* This routine limits the input value between Lower Bound and Upper Bound.

**[SWS\_Mfx\_00074]** dReturn-value = min\_value if value < min\_valuec

**[SWS\_Mfx\_00075]** dReturn-value = max\_value if value > max\_valuec

0x179 uint8 Mfx\_Limit\_u8( uint8 , uint8, uint8); 0x17A sint8 Mfx\_Limit\_s8( sint8 , sint8, sint8); 0x17B uint16 Mfx\_Limit\_u16( uint16 , uint16, uint16); 0x17C sint16 Mfx\_Limit\_s16( sint16 , sint16, sint16); 0x17D uint32 Mfx\_Limit\_u32( uint32 , uint32, uint32); 0x17E sint32 Mfx\_Limit\_s32( sint32 , sint32, sint32);

44 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

**[SWS\_Mfx\_00076]** dReturn-value = value in the other casesc

**[SWS\_Mfx\_00079]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

value.

value.

min\_value Lower Bound. min\_value shall not be strictly greater than max\_

max\_value Upper Bound. max\_value shall not be strictly lower than min\_

<span id="page-44-0"></span>**8.5.14 Limitations with only one value for minimum and maximum**

*Service Name* Mfx\_Minmax\_<TypeMn>

*Service ID [hex]* 0x17F to 0x184 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

The result value is :

c

*Syntax* <Type> Mfx\_Minmax\_<TypeMn> (

*Parameters (in)* value First argument

value.

**[SWS\_Mfx\_00085]** dvalue in the other casesc

**[SWS\_Mfx\_00086]** dHere is the list of implemented functions.c

0x17F uint8 Mfx\_Minmax\_u8( uint8 , uint8); 0x180 sint8 Mfx\_Minmax\_s8( sint8 , sint8); 0x181 uint16 Mfx\_Minmax\_u16( uint16 , uint16); 0x182 sint16 Mfx\_Minmax\_s16( sint16 , sint16); 0x183 uint32 Mfx\_Minmax\_u32( uint32 , uint32); 0x184 sint32 Mfx\_Minmax\_s32( sint32 , sint32);

Function ID[hex] Function prototype

)

<Type> value, <Type> minmax\_value

*Return value* <Type> Result of the calculation

**[SWS\_Mfx\_00082] Definition of API function Mfx\_Minmax\_<TypeMn>** d

minmax\_value Second argument

*Description* The routine limits a value to a minimum or a maximum that depends on the sign of the minmax\_

**[SWS\_Mfx\_00083]** dminmax\_value if minmax\_value ≥ 0 and value > minmax\_valuec

**[SWS\_Mfx\_00084]** dminmax\_value if minmax\_value < 0 and value < minmax\_valuec

45 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-45-0"></span>**8.5.15 Minimum and maximum**

*Service Name* Mfx\_Min\_<TypeMn>

*Service ID [hex]* 0x185 to 0x18A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Service Name* Mfx\_Max\_<TypeMn>

*Service ID [hex]* 0x18B to 0x190 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Syntax* <Type> Mfx\_Max\_<TypeMn> (

)

*Parameters (in)* x\_value First argument

*Return value* <Type> Result of the calculation *Description* This routine returns the maximum between two values.

**[SWS\_Mfx\_00094]** dReturn-value = x\_value if x\_value > y\_valuec

46 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

c

c

*Syntax* <Type> Mfx\_Min\_<TypeMn> (

)

*Parameters (in)* x\_value First argument

*Return value* <Type> Result of the calculation *Description* This routine returns the minimum between two values.

**[SWS\_Mfx\_00091]** dReturn-value = x\_value if x\_value < y\_valuec

**[SWS\_Mfx\_00093] Definition of API function Mfx\_Max\_<TypeMn>** d

y\_value Second argument

**[SWS\_Mfx\_00092]** dReturn-value = y\_value in the other casec

<Type> x\_value, <Type> y\_value

<Type> x\_value, <Type> y\_value

**[SWS\_Mfx\_00090] Definition of API function Mfx\_Min\_<TypeMn>** d

y\_value Second argument

**[SWS\_Mfx\_00095]** dReturn-value = y\_value in the other casec

**[SWS\_Mfx\_00096]** dHere is the list of implemented functions.c

0x185 uint8 Mfx\_Min\_u8( uint8 , uint8); 0x186 sint8 Mfx\_Min\_s8( sint8 , sint8); 0x187 uint16 Mfx\_Min\_u16( uint16 , uint16); 0x188 sint16 Mfx\_Min\_s16( sint16 , sint16); 0x189 uint32 Mfx\_Min\_u32( uint32 , uint32); 0x18A sint32 Mfx\_Min\_s32( sint32 , sint32); 0x18B uint8 Mfx\_Max\_u8( uint8 , uint8); 0x18C sint8 Mfx\_Max\_s8( sint8 , sint8); 0x18D uint16 Mfx\_Max\_u16( uint16 , uint16); 0x18E sint16 Mfx\_Max\_s16( sint16 , sint16); 0x18F uint32 Mfx\_Max\_u32( uint32 , uint32); 0x190 sint32 Mfx\_Max\_s32( sint32 , sint32);

<span id="page-46-1"></span>**[SWS\_Mfx\_91001] Definition of API function Mfx\_Sgn\_s32\_s8**

sint32 x\_value

*Return value* sint8 Sign of the first argument *Description* Signum function. Extract the sign of an integer value.

Return-value = -1, if x\_value < 0; 0, if x\_value == 0; 1, if x\_value > 0c

*Parameters (in)* x\_value First argument

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-13-0) [SRS\\_LIBS\\_00009,](#page-13-8) [SRS\\_LIBS\\_00011](#page-13-9)

**[SWS\_Mfx\_00223]** dExtract the sign of an integer value. It is defined as follows:

47 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Function ID[hex] Function prototype

<span id="page-46-0"></span>**8.5.16 Signum Function**

*Service Name* Mfx\_Sgn\_s32\_s8

*Service ID [hex]* 0x1dc *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Syntax* sint8 Mfx\_Sgn\_s32\_s8 (

)

d

c

<span id="page-47-0"></span>**8.6 2n Scaled Integer Math Functions**

• "C" is the result, "c" is the parameter for its radix.

case letters will be used for radix.

type. It can help for optimization purpose.

For example :

For all the following functions, upper case letters will be used for operands, and lower

A Radix will always be a signed integer on 16 bits (sint16). For that reason, the mnemonic will not appear in the name of the functions in order to have shorter names.

For all operations, the valid range is given for information. Indeed, operations with parameters outside of the valid range will be saturated within the range of the output

48 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

• "x" is the operand, "a" is the parameter that represents its radix,

<span id="page-48-0"></span>**8.6.1 Conversion**

**TypeMn>** d

*Parameters (in)*

toward zero.c

c

<span id="page-48-1"></span>**8.6.1.1 16-Bit to 8-Bit 2n Scaled Integer Conversion**

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

*Return value* <OutType> =2ˆ(c-a) \* x

)

*Service ID [hex]* 0x191 to 0x192 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

(C), determined by C = 2ˆ(c-a) \* x.c

of negative or positive overflow.c

<InType> x, sint16 a, sint16 c

*Syntax* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

*Description* The routine converts a scaled 16-bit integer to a scaled 8-bit integer.

**[SWS\_Mfx\_00104]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

**[SWS\_Mfx\_00100] Definition of API function Mfx\_ConvertP2\_<InTypeMn>\_<Out**

x Integer value of the fixed-point operand.

**[SWS\_Mfx\_00101]** dThe function returns the integer value of the fixed point conversion

**[SWS\_Mfx\_00102]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00103]** dIf it is necessary to round the result of this equation, it is rounded

0x191 uint8 Mfx\_ConvertP2\_u16\_u8(uint16 x, sint16 a, sint16 c) 0x192 sint8 Mfx\_ConvertP2\_s16\_s8(sint16 x, sint16 a, sint16 c)

49 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the fixed point operand. Must be a constant expression.

c Radix point position of the fixed point result. Must be a constant expression. Valid range: -15 <= (c - a) <= 7

<span id="page-49-0"></span>**8.6.1.2 8-Bit to 16-Bit 2n Scaled Integer Conversion**

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

*Return value* <OutType> =2ˆ(c-a) \* x

)

*Service ID [hex]* 0x193 to 0x194 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

(C), determined by C = 2ˆ(c-a) \* x.c

of negative or positive overflow.c

<InType> x, sint16 a, sint16 c

*Syntax* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

*Description* The routine converts a scaled 8-bit integer to a scaled 16-bit integer.

**[SWS\_Mfx\_00110]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

**TypeMn>** d

*Parameters (in)*

toward zero.c

c

**[SWS\_Mfx\_00106] Definition of API function Mfx\_ConvertP2\_<InTypeMn>\_<Out**

x Integer value of the fixed-point operand.

**[SWS\_Mfx\_00107]** dThe function returns the integer value of the fixed point conversion

**[SWS\_Mfx\_00108]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00109]** dIf it is necessary to round the result of this equation, it is rounded

0x193 uint16 Mfx\_ConvertP2\_u8\_u16(uint8 x, sint16 a, sint16 c) 0x194 sint16 Mfx\_ConvertP2\_s8\_s16 (sint8 x, sint16 a, sint16 c)

50 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the fixed point operand. Must be a constant expression.

c Radix point position of the fixed point result. Must be a constant expression. Valid range: -7 <= (c - a) <= 15

<span id="page-50-0"></span>**8.6.1.3 32-Bit to 16-Bit 2n Scaled Integer Conversion**

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

*Return value* <OutType> =2ˆ(c-a) \* x

)

*Service ID [hex]* 0x195 to 0x196 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

(C), determined by C = 2ˆ(c-a) \* x.c

of negative or positive overflow.c

<InType> x, sint16 a, sint16 c

*Syntax* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

*Description* The routine converts a scaled 32-bit integer to a scaled 16-bit integer.

**[SWS\_Mfx\_00116]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

**TypeMn>** d

*Parameters (in)*

toward zero.c

c

**[SWS\_Mfx\_00112] Definition of API function Mfx\_ConvertP2\_<InTypeMn>\_<Out**

x Integer value of the fixed-point operand.

**[SWS\_Mfx\_00113]** dThe function returns the integer value of the fixed point conversion

**[SWS\_Mfx\_00114]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00115]** dIf it is necessary to round the result of this equation, it is rounded

0x195 uint16 Mfx\_ConvertP2\_u32\_u16 (uint32 x, sint16 a, sint16 c) 0x196 sint16 Mfx\_ConvertP2\_s32\_s16 (sint32 x, sint16 a, sint16 c)

51 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the fixed point operand. Must be a constant expression.

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -31 <= (c - a) <= 15

<span id="page-51-0"></span>**8.6.1.4 16-Bit to 32-Bit 2n Scaled Integer Conversion**

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

*Return value* <OutType> =2ˆ(c-a) \* x

)

*Service ID [hex]* 0x197 to 0x198 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

(C), determined by C = 2ˆ(c-a) \* x.c

of negative or positive overflow.c

<InType> x, sint16 a, sint16 c

*Syntax* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

*Description* The routine converts a scaled 16-bit integer to a scaled 32-bit integer.

**[SWS\_Mfx\_00122]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

**TypeMn>** d

*Parameters (in)*

toward zero.c

c

**[SWS\_Mfx\_00118] Definition of API function Mfx\_ConvertP2\_<InTypeMn>\_<Out**

x Integer value of the fixed-point operand.

**[SWS\_Mfx\_00119]** dThe function returns the integer value of the fixed point conversion

**[SWS\_Mfx\_00120]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00121]** dIf it is necessary to round the result of this equation, it is rounded

0x197 uint32 Mfx\_ConvertP2\_u16\_u32(uint16 x, sint16 a, sint16 c) 0x198 sint32 Mfx\_ConvertP2\_s16\_s32(sint16 x, sint16 a, sint16 c)

52 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the fixed point operand. Must be a constant expression.

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -15 <= (c - a) <= 31

<span id="page-52-0"></span>**8.6.2 Multiplication**

**Mn2>\_<OutTypeMn>** d

*Parameters (in)*

c

<span id="page-52-1"></span>**8.6.2.1 16-Bit Multiplication of 2n Scaled Integer**

*Service Name* Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Return value* <OutType> = 2ˆ(c-b-a) \* [x \* y]

cation (C), determined by C = 2ˆ(c-b-a) \* [x \* y].c

**[SWS\_Mfx\_00128]** dHere is the list of implemented functions.c

)

*Service ID [hex]* 0x199 to 0x19E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

of negative or positive overflow.c

toward zero.c

*Syntax* <OutType> Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

**[SWS\_Mfx\_00124] Definition of API function Mfx\_MulP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

*Description* The routine multiplies two 16-bit integers with scaling factors set by input parameters.

**[SWS\_Mfx\_00125]** dThe function returns the integer value of the fixed point multipli-

**[SWS\_Mfx\_00126]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00127]** dIf it is necessary to round the result of this equation, it is rounded

53 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -31 <= (c - b - a) <= 15

constant expression.

constant expression.

Function ID[hex] Function prototype

<span id="page-53-0"></span>**8.6.2.2 32-Bit Multiplication of 2n Scaled Integer**

*Service Name* Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Return value* <OutType> = 2ˆ(c-b-a) \* [x \* y]

cation (C), determined by C = 2ˆ(c-b-a) \* [x \* y].c

)

*Service ID [hex]* 0x19F to 0x1A4 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Syntax* <OutType> Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

**Mn2>\_<OutTypeMn>** d

*Parameters (in)*

c

0x199 uint16 Mfx\_MulP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a,

0x19A uint16 Mfx\_MulP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a,

0x19B uint16 Mfx\_MulP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a,

0x19C sint16 Mfx\_MulP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a,

0x19D sint16 Mfx\_MulP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a,

0x19E sint16 Mfx\_MulP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a,

**[SWS\_Mfx\_00130] Definition of API function Mfx\_MulP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

*Description* The routine multiplies two 32-bit integers with scaling factors set by input parameters.

**[SWS\_Mfx\_00131]** dThe function returns the integer value of the fixed point multipli-

54 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -63 <= (c - b - a) <= 31

constant expression.

constant expression.

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

**[SWS\_Mfx\_00132]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00133]** dIf it is necessary to round the result of this equation, it is rounded

0x19F uint32 Mfx\_MulP2\_u32u32\_u32(uint32 x, uint32 y, sint16 a,

0x1A0 uint32 Mfx\_MulP2\_u32s32\_u32(uint32 x, sint32 y, sint16 a,

0x1A1 uint32 Mfx\_MulP2\_s32s32\_u32(sint32 x, sint32 y, sint16 a,

0x1A2 sint32 Mfx\_MulP2\_u32u32\_s32(uint32 x, uint32 y, sint16 a,

0x1A3 sint32 Mfx\_MulP2\_u32s32\_s32(uint32 x, sint32 y, sint16 a,

0x1A4 sint32 Mfx\_MulP2\_s32s32\_s32(sint32 x, sint32 y, sint16 a,

**[SWS\_Mfx\_00136] Definition of API function Mfx\_DivP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

5

55 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the first fixed point operand. Must be a

constant expression.

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

**[SWS\_Mfx\_00134]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

<span id="page-54-1"></span>**8.6.3.1 16-Bit Division of 2n Scaled Integer**

)

*Service ID [hex]* 0x1A5 to 0x1AC *Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Syntax* <OutType> Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

of negative or positive overflow.c

toward zero.c

<span id="page-54-0"></span>**8.6.3 Division**

*Parameters (in)*

**Mn2>\_<OutTypeMn>** d

4

**[SWS\_Mfx\_00137]** dThe function returns the integer value of the fixed point quotient

**[SWS\_Mfx\_00138]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00141]** dIf it is necessary to round the result of this equation, it is rounded

0x1A5 uint16 Mfx\_DivP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a,

0x1A6 uint16 Mfx\_DivP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a,

0x1A7 uint16 Mfx\_DivP2\_s16u16\_u16(sint16 x, uint16 y, sint16 a,

0x1A8 uint16 Mfx\_DivP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a,

0x1A9 sint16 Mfx\_DivP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a,

0x1AA sint16 Mfx\_DivP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a,

0x1AB sint16 Mfx\_DivP2\_s16u16\_s16(sint16 x, uint16 y, sint16 a,

0x1AC sint16 Mfx\_DivP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a,

56 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

**[SWS\_Mfx\_00139]** dIf the divisor, y, is zero, the result is defined by:

**[SWS\_Mfx\_00142]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

\* If x ≥ 0 then the function returns the maximum value of the output type

\* If x < 0 then the function returns the minimum value of the output typec

*Description* The routine divides two 16-bit integers with scaling factors set by input parameters.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

c

*Return value* <OutType> = [2ˆ(c+b-a) \* x] / y

(C), determined by C = [2ˆ(c+b-a) \* x] / y.c

of negative or positive overflow.c

toward zero.c

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -15 <= (c + b - a) <= 31

constant expression.

<span id="page-56-0"></span>**8.6.3.2 32-Bit Division of 2n Scaled Integer**

)

*Service ID [hex]* 0x1AD to 0x1B4 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Service Name* Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Return value* <OutType> = [2ˆ(c+b-a) \* x] / y

(C), determined by C = [2ˆ(c+b-a) \* x] / y.c

of negative or positive overflow.c

toward zero.c

*Syntax* <OutType> Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

**Mn2>\_<OutTypeMn>** d

*Parameters (in)*

c

**[SWS\_Mfx\_00144] Definition of API function Mfx\_DivP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

*Description* The routine divides two 32-bit integers with scaling factors set by input parameters.

**[SWS\_Mfx\_00145]** dThe function returns the integer value of the fixed point quotient

**[SWS\_Mfx\_00146]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00149]** dIf it is necessary to round the result of this equation, it is rounded

57 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

**[SWS\_Mfx\_00147]** dIf the divisor, y, is zero, the result is defined by:

**[SWS\_Mfx\_00150]** dHere is the list of implemented functions.c

\* If x ≥ 0 then the function returns the maximum value of the output type

\* If x < 0 then the function returns the minimum value of the output typec

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -31 <= (c + b - a) <= 63

constant expression.

constant expression.

Function ID[hex] Function prototype

<span id="page-57-1"></span>**8.6.4.1 16-Bit Addition of 2n Scaled Integer**

)

*Service ID [hex]* 0x1B5 to 0x1BA *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Service Name* Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Return value* <OutType> a >= b: 2ˆ(c-a) \* [x + (y \* 2ˆ(a-b))],

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Syntax* <OutType> Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

<span id="page-57-0"></span>**8.6.4 Addition**

*Parameters (in)*

**Mn2>\_<OutTypeMn>** d

0x1AD uint32 Mfx\_DivP2\_u32u32\_u32(uint32 x, uint32 y, sint16 a,

0x1AE uint32 Mfx\_DivP2\_u32s32\_u32(uint32 x, sint32 y, sint16 a,

0x1AF uint32 Mfx\_DivP2\_s32u32\_u32(sint32 x, uint32 y, sint16 a,

0x1B0 uint32 Mfx\_DivP2\_s32s32\_u32(sint32 x, sint32 y, sint16 a,

0x1B1 sint32 Mfx\_DivP2\_u32u32\_s32(uint32 x, uint32 y, sint16 a,

0x1B2 sint32 Mfx\_DivP2\_u32s32\_s32(uint32 x, sint32 y, sint16 a,

0x1B3 sint32 Mfx\_DivP2\_s32u32\_s32(sint32 x, uint32 y, sint16 a,

0x1B4 sint32 Mfx\_DivP2\_s32s32\_s32(sint32 x, sint32 y, sint16 a,

**[SWS\_Mfx\_00152] Definition of API function Mfx\_AddP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

5

58 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

a < b: 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) + y]

15, a >= b (c - a) <= 15, (b - c) <= 15, a < b

expression. Valid range: 0 <= |a - b| <= 15 (c - b) <= 15, (a - c) <=

constant expression.

constant expression.

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

4

**[SWS\_Mfx\_00153]** dThe function returns the integer value of the fixed point sum (C),

**[SWS\_Mfx\_00154]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00155]** dIf it is necessary to round the result of this equation, it is rounded

0x1B5 uint16 Mfx\_AddP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a,

0x1B6 uint16 Mfx\_AddP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a,

0x1B7 uint16 Mfx\_AddP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a,

0x1B8 sint16 Mfx\_AddP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a,

0x1B9 sint16 Mfx\_AddP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a,

0x1BA sint16 Mfx\_AddP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a,

59 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

**[SWS\_Mfx\_00156]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

*Description* The routine adds two 16-bit integers with scaling factors set by input parameters.

*Available via* Mfx.h

a ≥ b: C = 2ˆ(c-a) \* [x + (y \* 2ˆ(a-b))],

a < b: C = 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) + y].c

of negative or positive overflow.c

c

determined by

toward zero.c

<span id="page-59-0"></span>**8.6.4.2 32-Bit Addition of 2n Scaled Integer**

)

*Service ID [hex]* 0x1BB to 0x1C0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

a ≥ b: C = 2ˆ(c-a) \* [x + (y \* 2ˆ(a-b))],

a < b: C = 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) + y]c

of negative or positive overflow.c

c

determined by

toward zero.c

*Service Name* Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Return value* <OutType> a >= b: 2ˆ(c-a) \* [x + (y \* 2ˆ(a-b))],

*Description* The routine adds two 32-bit integers with scaling factors set by input parameters.

**[SWS\_Mfx\_00159]** dThe function returns the integer value of the fixed point sum (C),

**[SWS\_Mfx\_00160]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00161]** dIf it is necessary to round the result of this equation, it is rounded

60 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Syntax* <OutType> Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

**Mn2>\_<OutTypeMn>** d

*Parameters (in)*

**[SWS\_Mfx\_00158] Definition of API function Mfx\_AddP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

a < b: 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) + y]

31, a >= b (c - a) <= 31, (b - c) <= 31, a < b

expression. Valid range: 0 <= |a - b| <= 31 (c - b) <= 31, (a - c) <=

constant expression.

constant expression.

**[SWS\_Mfx\_00162]** dHere is the list of implemented functions.c

0x1BB uint32 Mfx\_AddP2\_u32u32\_u32(uint32 x, uint32 y, sint32 a,

0x1BC uint32 Mfx\_AddP2\_u32s32\_u32(uint32 x, sint32 y, sint32 a,

0x1BD uint32 Mfx\_AddP2\_s32s32\_u32(sint32 x, sint32 y, sint32 a,

0x1BE sint32 Mfx\_AddP2\_u32u32\_s32(uint32 x, uint32 y, sint32 a,

0x1BF sint32 Mfx\_AddP2\_u32s32\_s32(uint32 x, sint32 y, sint32 a,

0x1C0 sint32 Mfx\_AddP2\_s32s32\_s32(sint32 x, sint32 y, sint32 a,

**[SWS\_Mfx\_00164] Definition of API function Mfx\_SubP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

5

61 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

a < b: 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) - y]

15, a >= b (c - a) <= 15, (b - c) <= 15, a < b

expression. Valid range: 0 <= |a - b| <= 15 (c - b) <= 15, (a - c) <=

constant expression.

constant expression.

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

Function ID[hex] Function prototype

<span id="page-60-1"></span>**8.6.5.1 16-Bit Subtraction of 2n Scaled Integer**

*Service Name* Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Return value* <OutType> a >= b: 2ˆ(c-a) \* [x - (y \* 2ˆ(a-b))]

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

)

*Service ID [hex]* 0x1C1 to 0x1C8 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Syntax* <OutType> Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

<span id="page-60-0"></span>**8.6.5 Subtraction**

**Mn2>\_<OutTypeMn>** d

*Parameters (in)*

4

**[SWS\_Mfx\_00165]** dThe function returns the integer value of the fixed point difference

**[SWS\_Mfx\_00166]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00167]** dIf it is necessary to round the result of this equation, it is rounded

0x1C1 uint16 Mfx\_SubP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a,

0x1C2 uint16 Mfx\_SubP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a,

0x1C3 uint16 Mfx\_SubP2\_s16u16\_u16(sint16 x, uint16 y, sint16 a,

0x1C4 uint16 Mfx\_SubP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a,

0x1C5 sint16 Mfx\_SubP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a,

0x1C6 sint16 Mfx\_SubP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a,

0x1C7 sint16 Mfx\_SubP2\_s16u16\_s16(sint16 x, uint16 y, sint16 a,

0x1C8 sint16 Mfx\_SubP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a,

62 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

sint16 b, sint16 c)

**[SWS\_Mfx\_00168]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

*Description* The routine subtracts two 16-bit integers with scaling factors set by input parameters.

*Available via* Mfx.h

a ≥ b: C = 2ˆ(c-a) \* [x - (y \* 2ˆ(a-b))],

a < b: C = 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) - y]c

of negative or positive overflow.c

(C), determined by

toward zero.c

c

<span id="page-62-0"></span>**8.6.5.2 32-Bit Subtraction of 2n Scaled Integer**

*Service Name* Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Return value* <OutType> a >= b: 2ˆ(c-a) \* [x - (y \* 2ˆ(a-b))]

*Description* The routine subtracts two 32-bit integers with scaling factors set by input parameters.

**[SWS\_Mfx\_00171]** dThe function returns the integer value of the fixed point difference

**[SWS\_Mfx\_00172]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00173]** dIf it is necessary to round the result of this equation, it is rounded

63 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

)

*Service ID [hex]* 0x1C9 to 0x1D0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

a ≥ b: C = 2ˆ(c-a) \* [x - (y \* 2ˆ(a-b))],

a < b: C = 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) - y].c

of negative or positive overflow.c

(C), determined by

toward zero.c

c

*Syntax* <OutType> Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

**Mn2>\_<OutTypeMn>** d

*Parameters (in)*

**[SWS\_Mfx\_00170] Definition of API function Mfx\_SubP2\_<InTypeMn1><InType**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

a < b: 2ˆ(c-b) \* [(x \* 2ˆ(b-a)) - y]

31, a >= b (c - a) <= 31, (b - c) <= 31, a < b

expression. Valid range: 0 <= |a - b| <= 31 (c - b) <= 31, (a - c) <=

constant expression.

constant expression.

**[SWS\_Mfx\_00174]** dHere is the list of implemented functions.c

0x1C9 uint32 Mfx\_SubP2\_u32u32\_u32(uint32 x, uint32 y, sint32 a,

0x1CA uint32 Mfx\_SubP2\_u32s32\_u32(uint32 x, sint32 y, sint32 a,

0x1CB uint32 Mfx\_SubP2\_s32u32\_u32(sint32 x, uint32 y, sint32 a,

0x1CC uint32 Mfx\_SubP2\_s32s32\_u32(sint32 x, sint32 y, sint32 a,

0x1CD sint32 Mfx\_SubP2\_u32u32\_s32(uint32 x, uint32 y, sint32 a,

0x1CE sint32 Mfx\_SubP2\_u32s32\_s32(uint32 x, sint32 y, sint32 a,

0x1CF sint32 Mfx\_SubP2\_s32u32\_s32(sint32 x, uint32 y, sint32 a,

0x1D0 sint32 Mfx\_SubP2\_s32s32\_s32(sint32 x, sint32 y, sint32 a,

**[SWS\_Mfx\_00176] Definition of API function Mfx\_AbsDiffP2\_<InTypeMn1><In**

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

5

64 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a Radix point position of the first fixed point operand. Must be a

b Radix point position of the second fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

15, a >= b (c - a) <= 15, (b - c) <= 15, a < b

expression. Valid range: 0 <= |a - b| <= 15 (c - b) <= 15, (a - c) <=

constant expression.

constant expression.

*Syntax* <OutType> Mfx\_AbsDiffP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

sint32 b, sint32 c)

Function ID[hex] Function prototype

<span id="page-63-0"></span>**8.6.6 Absolute Difference of 2n Scaled Integer**

*Service Name* Mfx\_AbsDiffP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

)

*Service ID [hex]* 0x1D1 to 0x1D6 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

**TypeMn2>\_<OutTypeMn>** d

4

*Description* The routine subtracts and takes the absolute value of two 16-bit integers with scaling factors set

**[SWS\_Mfx\_00177]** dThe function returns the integer value of the fixed point absolute

**[SWS\_Mfx\_00178]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00179]** dIf it is necessary to round the result of this equation, it is rounded

0x1D1 uint16 Mfx\_AbsDiffP2\_u16u16\_u16(uint16 x, uint16 y, sint16

0x1D2 uint16 Mfx\_AbsDiffP2\_u16s16\_u16(uint16 x, sint16 y, sint16

0x1D3 uint16 Mfx\_AbsDiffP2\_s16s16\_u16(sint16 x, sint16 y, sint16

0x1D4 sint16 Mfx\_AbsDiffP2\_u16u16\_s16(uint16 x, uint16 y, sint16

0x1D5 sint16 Mfx\_AbsDiffP2\_u16s16\_s16(uint16 x, sint16 y, sint16

0x1D6 sint16 Mfx\_AbsDiffP2\_s16s16\_s16(sint16 x, sint16 y, sint16

65 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

a, sint16 b, sint16 c)

a, sint16 b, sint16 c)

a, sint16 b, sint16 c)

a, sint16 b, sint16 c)

a, sint16 b, sint16 c)

a, sint16 b, sint16 c)

a < b: 2ˆ(c-b) \* |(x \* 2ˆ(b-a)) - y|

*Return value* <OutType> a >= b: 2ˆ(c-a) \* |x - (y \* 2ˆ(a-b))|

**[SWS\_Mfx\_00180]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

by input parameters.

*Available via* Mfx.h

difference (C), determined by

a ≥ b: C = 2ˆ(c-a) \* |x - (y \* 2ˆ(a-b))|,

a < b: C = 2ˆ(c-b) \* |(x \* 2ˆ(b-a)) - y|.c

of negative or positive overflow.c

toward zero.c

c

<span id="page-65-0"></span>**8.6.7 Absolute Value**

<span id="page-65-1"></span>**8.6.7.1 16-Bit Absolute Value of 2n Scaled Integer**

*Syntax* <OutType> Mfx\_AbsP2\_s16\_<OutTypeMn> ( <InType1> x, sint16 a, sint16 c

*Service Name* Mfx\_AbsP2\_s16\_<OutTypeMn>

)

*Return value* <OutType> 2ˆ(c-a) \* |x|

parameters.

value (C), deter-mined by C = 2ˆ(c-a) \* |x|.c

of negative or positive overflow.c

*Service ID [hex]* 0x1D7 to 0x1D8 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Parameters (in)*

toward zero.c

c

**[SWS\_Mfx\_00182] Definition of API function Mfx\_AbsP2\_s16\_<OutTypeMn>** d

x Integer value of the fixed point operand.

*Description* The routine takes the absolute value of a 16-bit integer with scaling factors set by input

**[SWS\_Mfx\_00183]** dThe function returns the integer value of the fixed point absolute

**[SWS\_Mfx\_00184]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00185]** dIf it is necessary to round the result of this equation, it is rounded

() ()

0x1D7 uint16 Mfx\_AbsP2\_s16\_u16(sint16 x, sint16 a, sint16 c) 0x1D8 sint16 Mfx\_AbsP2\_s16\_s16(sint16 x, sint16 a, sint16 c)

66 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

**[SWS\_Mfx\_00186]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

a Radix point position of the first fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -15 <= (c - a) <= 15

constant expression.

<span id="page-66-0"></span>**8.6.7.2 32-Bit Absolute Value of 2n Scaled Integer**

*Syntax* <OutType> Mfx\_AbsP2\_s32\_<OutTypeMn> ( <InType1> x, sint16 a, sint16 c

*Service Name* Mfx\_AbsP2\_s32\_<OutTypeMn>

)

*Return value* <OutType> 2ˆ(c-a) \* |x|

parameters.

value (C), deter-mined by C = 2ˆ(c-a) \* |x|.c

of negative or positive overflow.c

*Service ID [hex]* 0x1D9 to 0x1DA *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfx.h

*Parameters (in)*

toward zero.c

c

**[SWS\_Mfx\_00188] Definition of API function Mfx\_AbsP2\_s32\_<OutTypeMn>** d

x Integer value of the fixed point operand.

*Description* The routine takes the absolute value of a 32-bit integer with scaling factors set by input

**[SWS\_Mfx\_00189]** dThe function returns the integer value of the fixed point absolute

**[SWS\_Mfx\_00190]** dReturn-value shall be saturated to boundary values in the event

**[SWS\_Mfx\_00191]** dIf it is necessary to round the result of this equation, it is rounded

0x1D9 uint32 Mfx\_AbsP2\_s32\_u32(sint32 x, sint16 a, sint16 c) 0x1DA sint32 Mfx\_AbsP2\_s32\_s32(sint32 x, sint16 a, sint16 c)

67 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

**[SWS\_Mfx\_00192]** dHere is the list of implemented functions.c

Function ID[hex] Function prototype

a Radix point position of the first fixed point operand. Must be a

c Radix point position of the fixed point result. Must be a constant

expression. Valid range: -31 <= (c - a) <= 31

constant expression.

<span id="page-67-0"></span>**8.7 Examples of use of functions**

(n2-n1)

(Max(u8)=28-1).

The result is :

The result is :

<span id="page-67-1"></span>**8.7.1 Combinations of multiplication and shift right**

as the combination of multiplication and shift right.

If we consider the factor that is a power of two : 2n1

The physical range of the factor is [0 , 0.996]

Mfx\_MulShRight\_s16s16u8\_s8(argument1, factor, 8)

<span id="page-67-2"></span>**8.7.2 Combinations of division and shift left**

If we consider the factor that is a power of two : 2n1

of 1 (20) coded with an u16 (Max(u16)=216-1).

The physical range of the result is [0 , 0.999985]

Mfx\_DivShLeft\_u16u16u8\_u16(argument1, argument2, 16)

The function that multiplies an argument by a factor of a given range can be interpreted

For example, we multiply a s8 value (argument1) by a factor of 1 (20) coded with an u8

In the domain of power train, the function that divides two arguments to compute a factor of a given range can be interpreted as the combination of division and shift left.

If we consider the maximum of the type used to code the result (factor) : 2n2-1

Then, the shift left we shall apply to the result of the division is given by : (n2-n1)

For example, we divide two u16 values (argument1 and argument2) to obtain a factor

68 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

If we consider the maximum of the type used to code the factor : 2n2-1

Then, the shift right we shall apply to the result of the multiplication is given by :

<span id="page-68-0"></span>**8.8 Version API**

d

c

Module Id

Vendor Id

None.

<span id="page-68-4"></span>**[SWS\_Mfx\_00216]**

<span id="page-68-2"></span>**8.9 Callback notifications**

<span id="page-68-1"></span>**8.8.1 Mfx\_GetVersionInfo**

*Service Name* Mfx\_GetVersionInfo

*Service ID [hex]* 0x1DB *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* Mfx.h

*Syntax* void Mfx\_GetVersionInfo (

)

<span id="page-68-3"></span>**[SWS\_Mfx\_00215] Definition of API function Mfx\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

[00321](#page-12-10)

*Description* Returns the version information of this library.

Vendor specific version numbers (SRS\_BSW\_00407).

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-7) [SRS\\_BSW\\_00411](#page-12-11)

The version information of a BSW module generally contains:

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-7) [SRS\\_BSW\\_00003,](#page-12-8) [SRS\\_BSW\\_00318,](#page-12-9) [SRS\\_BSW\\_-](#page-12-10)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

dIf source code for caller and callee of Mfx\_ GetVersionInfo is available, the Mfx library should realize Mfx\_ GetVersionInfo as a macro defined in the module's header file.c

69 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Format according [BSW00321]

<span id="page-69-0"></span>**8.10 Scheduled functions**

<span id="page-69-1"></span>**8.11 Expected interfaces**

<span id="page-69-2"></span>**8.11.1 Mandatory interfaces**

<span id="page-69-3"></span>**8.11.2 Optional interfaces**

<span id="page-69-4"></span>**8.11.3 Configurable interfaces**

<span id="page-69-5"></span>**8.12 Service Interfaces**

70 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

None.

None.

None.

None.

None.

The MFX library does not have scheduled functions.

71 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-70-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-71-0"></span>**10 Configuration specification**

<span id="page-71-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_LIBS\\_00001](#page-12-12)

<span id="page-71-3"></span>**10.3 Published Information**

MFXLibrary.

SWS\_BSWGeneral.

<span id="page-71-5"></span>**[SWS\_Mfx\_00218]**

configurable.c

<span id="page-71-4"></span>**[SWS\_Mfx\_00214]**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-71-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-71-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

dThe MFX library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error shall not be

However, a library vendor is allowed to add specific configuration options concerning

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

dThe standardized common published parameters as required by SRS\_BSW\_00402

72 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

in the SRS General on Basic Software Modules [chapter 3.1] shall be published

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-12-13) [SRS\\_BSW\\_00374,](#page-12-14) [SRS\\_BSW\\_00379](#page-12-15)

library implementation, e.g. for resources consumption optimization.

intend to leave Chapter [10.1](#page-71-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-71-3) specifies published information of the module MFXLibrary.

<span id="page-71-2"></span>**10.2 Containers and configuration parameters**

within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic

73 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

Additional module-specific published parameters are listed below if applicable.

Software Modules [chapter 3.1] .c

<span id="page-73-0"></span>**A Not applicable requirements**

**[SWS\_Mfx\_00222]** dThese requirements are not applicable to this specification.c

74 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary

<span id="page-74-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R22-11.**

none

none

none

none

none

<span id="page-74-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-74-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-74-4"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-74-6"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-74-7"></span>**B.2.2 Changed Specification Items in R24-11**

<span id="page-74-8"></span>**B.2.3 Deleted Specification Items in R24-11**

**AUTOSAR R23-11.**

[\[SWS\\_Mfx\\_91002\]](#page-18-2)

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-74-1"></span>**B.1 Specification Item History of this document compared to**

<span id="page-74-5"></span>**B.2 Specification Item History of this document compared to**

75 of 75 Document ID 394: AUTOSAR\_CP\_SWS\_MFXLibrary