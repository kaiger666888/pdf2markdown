• New function added SWS\_Mfl\_91007.

• Updated SWS\_Mfl\_00285 and SWS\_

• New function added SWS\_Mfl\_00820 and updated the following: SWS\_Mfl\_ 00142, SWS\_Mfl\_00152, SWS\_Mfl\_ 00157, SWS\_Mfl\_00163, SWS\_Mfl\_ 91000, SWS\_Mfl\_91001, SWS\_Mfl\_ 00854, SWS\_Mfl\_91003 and SWS\_Mfl\_

• New requirements SWS\_Mfl\_00843 and SWS\_Mfl\_00848 added for "Mfl\_ FloatToIntCvrt\_f32" function.

• New function added Mfl\_DivLim\_f32 with the requirements SWS\_Mfl\_00844, SWS\_Mfl\_00845, SWS\_Mfl\_00846 and

• Updated Chapter 7.1 Error classification.

• Added SWS\_Mfl\_91006.

• Updated SWS\_Mfl\_00305.

Mfl\_00289.

91004.

5

1 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

• Editorial changes.

SWS\_Mfl\_00847.

**Document Title** Specification of Floating Point

**Document Change History**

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

**Document Identification No** 397

Math Routines

• Changed Document Status from Final to

• New function description for Mfl\_Mod\_

• Added new 64 bit variants in conversion function - SWS\_Mfl\_00836, SWS\_Mfl\_ 00839, SWS\_Mfl\_00838, SWS\_Mfl\_

• Added description for Mfl\_Pow\_f32

• Updated name of parameter dT\_f32 in the requirements SWS\_Mfl\_00045, SWS\_Mfl\_00047, SWS\_Mfl\_00301 &

• A note has been added in Section 8.1 of MFL specification to provide clarity in usage of mnemonic for Boolean data

(P2CONST) for SWS\_Mfl\_00260, SWS\_ Mfl\_00246, SWS\_Mfl\_00225 & SWS\_ Mfl\_00223 and proper categorization of Parameters as Out/InOut for SWS\_Mfl\_ 00266, SWS\_Mfl\_00285 & SWS\_Mfl\_

• Section 2 has been revisited to update

• SWS\_Mfl\_00362 has been updated to provide clarity in requirements.

• SWS\_Mfl\_00363 has been modified to

• Updated the parameters in SWS\_Mfl\_ 00360 for Mfl\_ArcTan2\_f32 service to be

• Updated SWS\_Mfl\_00122 to provide better clarity on the input parameter

5

Default Error Tracer instead of Development Error tracer.

provide clear requirements.

in sync with standard C library.

• Inclusion of Pointer to Constant

• Editorial changes

published

f32 function

00842

function

types.

00037.

limits.

5

2 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

SWS\_Mfl\_00303

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-07-29 4.4.1

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

4 • Verified that the spec SWS\_Mfl\_00122 has been updated to provide better clarity on input parameter limits.

• Updated MFL document to support MISRA 2012 standard. (Removed Reference related to MISRA 2004 from chapter 3.2 ans redundant statements in SWS\_Mfl\_00809 which already exist in SWS\_BSW document and SWS\_SRS

• Modified the reference to SRS\_BSW\_ General (SRS\_BSW\_00437) & (SRS\_ BSW\_00448) for SWS\_Mfl\_00810 & SWS\_Mfl\_00822 requirements.

HystCenterHalfDelta\_f32\_u8", "Mfl\_

• Statement has been updated for Mfl\_ DT1Typ1Calc and Mfl\_DT1Typ2Calc to clearly mention the data type for the

updated/rectified for Tv\_C and Tnrec\_C parameters in Mfl\_ParamPID\_Type.

• Updated naming convention for TeQ\_f32

<Size> in section 8.5.4.1 and statement

• Naming convention followed for Tnrec Parameter in Mfl\_PISetParam function.

• Statement has been updated to correct naming convention for TeQ\_f32.

• Updated SWS\_Mfl\_00001 for naming convention under Section 5.1, File

5

• Corrected the description for TeQ\_

• BSWUML Model for "Mfl\_

HystLeftRight\_f32\_u8", "Mfl\_ HystDeltaRight\_f32\_u8" & "Mfl\_ HystLeftDelta\_f32\_u8" functions were updated in the Word Document.

Time Equivalent parameter.

• Description field has been

Parameter.

Structure

5

3 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

in section 8.5.4.4.

document)

4

2015-07-31 4.2.2

AUTOSAR Release Management

4 • BSWUML Model for "Mfl\_ArrayAverage\_ f32\_f32" function was updated to include pointer to constant to avoid MISRA violation/warning. (SWS\_Mfl\_00192)

• Valid range for float32 has been updated in Section 8.2 and removed float64 data type from Section 8.1, 8.2 and Section 2

• Removed the requirements SWS\_Mfl\_ 00240, SWS\_Mfl\_00245, SWS\_Mfl\_

00250 & SWS\_Mfl\_00255

as part of section 8.5.4.4.

FloatToIntCvrt\_f32" & "Mfl\_

00836 & SWS\_Mfl\_839)

Mfl\_842)

manner.

functions.

5

4 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

• Removed redundant requirements SWS\_Mfl\_00034, SWS\_Mfl\_00046 & SWS\_Mfl\_00302, which were covered

• New Functions are added to convert values between Float and Integer. (SWS\_Mfl\_00837, SWS\_Mfl\_838, SWS\_Mfl\_840, SWS\_Mfl\_841 & SWS\_

• BSWUML Model was updated for "Mfl\_

IntToFloatCvrt" functions. (SWS\_Mfl\_

• Updated usage of const in a consistent

• Removed SWS\_Mfl\_00206, SWS\_Mfl\_ 00207 and SWS\_Mfl\_00281 from Mfl\_ RampCalc & Mfl\_RampCalcJump

4

2014-10-31 4.2.1

2014-03-31 4.1.3

AUTOSAR Release Management

AUTOSAR Release Management

• Deprecated: Mfl\_DeadTime function

• Removed: SWS\_Mfl\_00197 from Mfl\_

RampSetParam function, Parameter (in)

modified for Mfl\_RampCalcJump, Mfl\_

• Added: SWS\_Mfl\_00835 for Mfl\_ RampCalc function, a note for Mfl\_

RampGetSwitchPos function

• Modified: Description for Mfl\_

definition for Mfl\_RateLimiter\_f32

• Description and requirements are

• Formatting error in superscipts are

• Corrected "DT1" to "I" in I-Controller

• Description of the parameter "State" is corrected in Mfl\_Debounce and Mfl\_

• Corrected for 'DependencyOnArtifact'

• Revised 'Trigonometric routines' names

• Removal of 'Accumulator routine'

• Added 'Median Sort Routines'

Functions for controllers

Controller functions

• Introduction of additional LIMITED

• Ramp functions optimised for effective

• Separation of DT1 Type 1 and Type 2

• Introduction of additional approximative

function for calculatio of TeQ

DebounceInit functions

Hypot function

• Editorial changes

RampCalc

corrected

functions

usage

Administration • Initial Release

5 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

4

AUTOSAR Release Management

Administration

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

[8 Routine specification](#page-21-0) 22

7 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[8.1 Imported types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2 Type definitions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3 Comment about rounding](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.4 Comment about routines optimized for target](#page-23-0) . . . . . . . . . . . . . . 24 [8.5 Routine definitions](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.5.1 Floating point to Fixed-Point Conversion](#page-24-1) . . . . . . . . . . . . 25 [8.5.2 Fixed-Point to Floating-Point Conversion](#page-25-0) . . . . . . . . . . . 26 [8.5.3 Rounding](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5.4 Controller routines](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.5.4.1 Structure definitions for controller routines](#page-29-0) . . . . . . 30 [8.5.4.2 Proportional Controller](#page-35-0) . . . . . . . . . . . . . . . . . 36 [8.5.4.3 Proportional controller with first order time constant](#page-36-0) . 37 [8.5.4.4 Differential component with time delay : DT1](#page-40-0) . . . . 41 [8.5.4.5 Proportional & Differential controller](#page-47-0) . . . . . . . . . 48 [8.5.4.6 Integral component](#page-50-0) . . . . . . . . . . . . . . . . . . . 51

[7.1 Error Classification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Development Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Runtime Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Production Errors](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.4 Extended Production Errors](#page-17-5) . . . . . . . . . . . . . . . . . . . 18 [7.2 Error detection](#page-17-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Error notification](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4 Initialization and shutdown](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 Using Library API](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6 Library implementation](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 File structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[8.5.4.7 Proportional & Integral controller](#page-55-0) . . . . . . . . . . . 56 [8.5.4.8 Proportional, Integral & Differential controller](#page-62-0) . . . . 63 [8.5.5 Magnitude and Sign](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . 72 [8.5.6 Limiting](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.5.7 Logarithms and Exponentials](#page-75-0) . . . . . . . . . . . . . . . . . . 76 [8.5.8 Trigonometry](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.5.9 Average](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.5.10 Array Average](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.5.11 Hypotenuse](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.5.12 Ramp routines](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.5.12.1 Ramp routine](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [8.5.12.2 Ramp Initialisation](#page-92-0) . . . . . . . . . . . . . . . . . . . 93 [8.5.12.3 Ramp Set Slope](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [8.5.12.4 Ramp Out routine](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [8.5.12.5 Ramp Jump routine](#page-95-0) . . . . . . . . . . . . . . . . . . . 96 [8.5.12.6 Ramp switch routine](#page-96-0) . . . . . . . . . . . . . . . . . . 97 [8.5.12.7 Get Ramp Switch position](#page-99-0) . . . . . . . . . . . . . . . 100 [8.5.12.8 Check Ramp Activity](#page-99-1) . . . . . . . . . . . . . . . . . . 100 [8.5.13 Hysteresis routines](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . 101 [8.5.13.1 Hysteresis center half delta](#page-100-1) . . . . . . . . . . . . . . 101 [8.5.13.2 Hysteresis left right](#page-101-0) . . . . . . . . . . . . . . . . . . . 102 [8.5.13.3 Hysteresis delta right](#page-103-0) . . . . . . . . . . . . . . . . . . 104 [8.5.13.4 Hysteresis left delta](#page-104-0) . . . . . . . . . . . . . . . . . . 105 [8.5.14 Mfl\\_DeadTime](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [8.5.15 Debounce routines](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . 107 [8.5.15.1 Mfl\\_Debounce](#page-106-1) . . . . . . . . . . . . . . . . . . . . . 107 [8.5.15.2 Mfl\\_DebounceInit](#page-108-0) . . . . . . . . . . . . . . . . . . . . 109 [8.5.15.3 Mfl\\_DebounceSetParam](#page-109-0) . . . . . . . . . . . . . . . . 110 [8.5.16 Ascending Sort Routine](#page-110-0) . . . . . . . . . . . . . . . . . . . . . 111 [8.5.17 Descending Sort Routine](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [8.5.18 Median sort routine](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . 113 [8.5.19 Bit pattern](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.5.20 Fast inverse square root](#page-120-0) . . . . . . . . . . . . . . . . . . . . . 121 [8.5.21 Trigonometric routines](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . 122 [8.6 Examples of use of functions](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . 123 [8.7 Version API](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.7.1 Mfl\\_GetVersionInfo](#page-122-2) . . . . . . . . . . . . . . . . . . . . . . . 123 [8.8 Callback notifications](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.9 Scheduled functions](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.10 Expected interfaces](#page-123-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.10.1 Mandatory interfaces](#page-123-3) . . . . . . . . . . . . . . . . . . . . . . 124 [8.10.2 Optional interfaces](#page-123-4) . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.10.3 Configurable interfaces](#page-123-5) . . . . . . . . . . . . . . . . . . . . . 124

[9 Sequence diagrams](#page-124-0) 125

[10 Configuration specification](#page-125-0) 126

8 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[10.1 Published Information](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [10.2 Configuration option](#page-125-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126

[A Not applicable requirements](#page-126-0) 127

[B Change history of AUTOSAR traceable items](#page-127-0) 128

[lease R24-11](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [B.1.1 Added Specification Items in R24-11](#page-127-2) . . . . . . . . . . . . . . 128 [B.1.2 Changed Specification Items in R24-11](#page-127-3) . . . . . . . . . . . . 128 [B.1.3 Deleted Specification Items in R24-11](#page-127-4) . . . . . . . . . . . . . 128

[lease R23-11](#page-127-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [B.2.1 Added Specification Items in R23-11](#page-127-6) . . . . . . . . . . . . . . 128 [B.2.2 Changed Specification Items in R23-11](#page-128-0) . . . . . . . . . . . . 129 [B.2.3 Deleted Specification Items in R23-11](#page-130-0) . . . . . . . . . . . . . 131

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-127-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-127-5)

9 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-9-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Figure 1.1: Layered Architecture**

This specification specifies the functionality, API and the configuration of the AUTOSAR

10 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

library dedicated to arithmetic routines for floating point values.

• Conversion

• Rounding

• Limiting

• Average

• Trigonometric

• Array Average

• Ramp routines

• Hysteresis function

• Hypotenuse

• Dead Time

• Controller routines

• Magnitude and sign

• Logarithms and exponential

The float math library contains routines addressing the following topics:

& below figure shows position of AUTOSAR library in layered architecture.

All routines are re-entrant. They may be used by multiple runnables at the same time.

11 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

• Debounce

• Ascending Sort Routine

• Descending Sort Routine

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym: Description: abs Absolute value Lib Library

DET Default Error Tracer

Limit Limitation routine max Maximum

min Minimum Mn Mnemonic

in the AUTOSAR glossary, must appear in a local glossary.

MFL Mathematical Floating point Library

Acronyms and abbreviations, which have a local scope and therefore are not contained

f32 Mnemonic for the float32, specified in AUTOSAR\_SWS\_PlatformTypes

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_PlatformTypes boolean Boolean data type, specified in AUTOSAR\_SWS\_PlatformTypes

12 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-12-0"></span>**3 Related documentation**

<https://www.iso.org>

<span id="page-12-2"></span>**3.2 Related specification**

quired specification for MFLLibrary.

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-12-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[1] ISO/IEC 9899:1990 Programming Language - C

<span id="page-12-3"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

General], which is also valid for MFLLibrary.

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

14 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-13-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-14-0"></span>**5 Dependencies to other modules**

<span id="page-14-1"></span>**5.1 File structure**

*Upstream requirements:* [SRS\\_LIBS\\_00005](#page-16-0)

dThe Mfl module shall provide the following files:

below options and there is no restriction to follow the same.

• C files, Mfl\_<name>.c used to implement the library. All C files shall be prefixed

Implementation & grouping of routines with respect to C files is recommended as per

Option 3 : <Name> can be removed so that single C file shall contain all Mfl functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

15 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

eg.: Mfl\_Conversion.c, Mfl\_Controller.c, Mfl\_Limit.c etc.

• 2.4 Group by other methods: (individual grouping allowed)

eg.: Mfl\_Sin.c, Mfl\_Exp.c, Mfl\_Arcsin.c, etc.

<span id="page-14-2"></span>**[SWS\_Mfl\_00001]**

with 'Mfl\_'.

eg.: Mfl\_Pt1\_f32.c etc.

eg.: Mfl.c.

options.

• 2.1 Group by object family:

• 2.2 Group by routine family:

• 2.3 Group by method family:

eg.:Mfl\_Pt1.c, Mfl\_Dt1.c, Mfl\_Pid.c

c

[\[SWS\\_Mfl\\_00815\]](#page-122-3)

[\[SWS\\_Mfl\\_00809\]](#page-19-1)

[\[SWS\\_Mfl\\_00812\]](#page-20-0)

[\[SWS\\_Mfl\\_00813\]](#page-20-1)

[\[SWS\\_Mfl\\_00815\]](#page-122-3)

[\[SWS\\_Mfl\\_00815\]](#page-122-3)

[\[SWS\\_Mfl\\_00811\]](#page-20-2)

[\[SWS\\_Mfl\\_00814\]](#page-125-3)

[\[SWS\\_Mfl\\_00812\]](#page-20-0)

[\[SWS\\_Mfl\\_00814\]](#page-125-3)

[\[SWS\\_Mfl\\_00814\]](#page-125-3)

[\[SWS\\_Mfl\\_00816\]](#page-123-6)

[\[SWS\\_Mfl\\_00810\]](#page-19-2)

[\[SWS\\_Mfl\\_00822\]](#page-126-1)

[\[SWS\\_Mfl\\_00818\]](#page-125-4)

[\[SWS\\_Mfl\\_00800\]](#page-18-3)

[\[SWS\\_Mfl\\_00801\]](#page-18-4)

5

16 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[\[SWS\\_Mfl\\_00815\]](#page-122-3) [\[SWS\\_Mfl\\_00816\]](#page-123-6)

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-10"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-15-3"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

types

<span id="page-15-11"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-15-12"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-15-5"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-15-15"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-15-7"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-15-16"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-15-14"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-15-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-13"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-15-4"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-15-18"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-15-17"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

configurable

<span id="page-15-1"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-15-2"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

implementation

identification

<span id="page-15-8"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

independent

<span id="page-15-6"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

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

[\[SWS\\_Mfl\\_00001\]](#page-14-2) [\[SWS\\_Mfl\\_00854\]](#page-120-1) [\[SWS\\_Mfl\\_91001\]](#page-120-2) [\[SWS\\_Mfl\\_91003\]](#page-121-1)

[\[SWS\\_Mfl\\_91003\]](#page-121-1) [\[SWS\\_Mfl\\_91004\]](#page-121-2)

[\[SWS\\_Mfl\\_00854\]](#page-120-1) [\[SWS\\_Mfl\\_91001\]](#page-120-2) [\[SWS\\_Mfl\\_91003\]](#page-121-1) [\[SWS\\_Mfl\\_91004\]](#page-121-2)

[\[SWS\\_Mfl\\_00817\]](#page-18-5) [\[SWS\\_Mfl\\_00819\]](#page-17-7)

[\[SWS\\_Mfl\\_91004\]](#page-121-2)

[\[SWS\\_Mfl\\_00806\]](#page-19-3)

[\[SWS\\_Mfl\\_00808\]](#page-19-5)

4

**Table 6.1: Requirements Tracing**

17 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-16-5"></span>**[SRS\_LIBS\_00009]** All library functions shall be re-entrant [\[SWS\\_Mfl\\_00854\]](#page-120-1) [\[SWS\\_Mfl\\_91001\]](#page-120-2)

shall start with "Library short name\_"

check at runtime of the value of input parameters, shall be listed in SWS

microcontroller so that the library code is shared between all callers

<span id="page-16-3"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_Mfl\\_00807\]](#page-19-4)

**Requirement Description Satisfied by**

file with its public interface

<span id="page-16-0"></span>**[SRS\_LIBS\_00005]** Each library shall provide one header

<span id="page-16-6"></span>**[SRS\_LIBS\_00011]** All function names and type names

<span id="page-16-1"></span>**[SRS\_LIBS\_00013]** The error cases, resulting in the

<span id="page-16-2"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-16-4"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

<span id="page-17-0"></span>**7 Functional specification**

**[SWS\_Mfl\_00821]** dSection 7.1 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

dError detection: The validity of the parameters passed to library functions must be checked at the application level, there is no error detection or reporting within the library function. The library functions are required return a predefined but mathematically senseless value when they are called with invalid parameters. Warning, this strategy has the unsound consequence of masking errors throughout the software development

18 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-17-1"></span>**7.1 Error Classification**

which may occur in BSW modules.c

the respective subsections below.

There are no development errors.

<span id="page-17-2"></span>**7.1.1 Development Errors**

<span id="page-17-3"></span>**7.1.2 Runtime Errors**

There are no runtime errors.

<span id="page-17-4"></span>**7.1.3 Production Errors**

<span id="page-17-6"></span>**7.2 Error detection**

<span id="page-17-7"></span>**[SWS\_Mfl\_00819]**

There are no production errors.

<span id="page-17-5"></span>**7.1.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_LIBS\\_00013](#page-16-1)

process. All the invalid input cases shall be listed in the SWS specifying a predefined function return value that is not configurable. This value is dependant of the function

If values passed to the routines are not valid and out of the function specification, then

dMfl library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM, thus the library shall

Mfl API can be directly called from BSW modules or SWC. No port definition is required.

The statement 'Mfl.h' shall be placed by the developer or an application code generator

19 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

or a negative number of samples of an axis distribution is passed to a routine.

and the error case so it is determined case by case.

E.g. If passed value > 32 for a bit-position

*Upstream requirements:* [SRS\\_LIBS\\_00013](#page-16-1)

<span id="page-18-1"></span>**7.4 Initialization and shutdown**

*Upstream requirements:* [SRS\\_LIBS\\_00002](#page-15-1)

*Upstream requirements:* [SRS\\_LIBS\\_00003](#page-15-2)

<span id="page-18-2"></span>**7.5 Using Library API**

but not by the RTE generator

It is a pure function call.

dThe functions shall not call the DET for error notification.c

dMfl library shall not require a shutdown operation phase.c

such error are not detected.c

<span id="page-18-0"></span>**7.3 Error notification**

<span id="page-18-5"></span>**[SWS\_Mfl\_00817]**

<span id="page-18-3"></span>**[SWS\_Mfl\_00800]**

<span id="page-18-4"></span>**[SWS\_Mfl\_00801]**

be ready.c

Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the BSW/SWC

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behavior, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where they

dThe Mfl library shall be implemented in a way that the code can be shared among

dUsage of macros should be avoided. The function should be declared as function or

dA library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions. Because a library function shall be re-entrant.

dThe library, written in C programming language, should conform to the MISRA C

<library>\*.h shall map their code to memory sections using the AUTOSAR memory

20 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

template.

are integrated.

<span id="page-19-3"></span>**[SWS\_Mfl\_00806]**

<span id="page-19-4"></span>**[SWS\_Mfl\_00807]**

<span id="page-19-5"></span>**[SWS\_Mfl\_00808]**

<span id="page-19-1"></span>**[SWS\_Mfl\_00809]**

<span id="page-19-2"></span>**[SWS\_Mfl\_00810]**

mapping mechanism.c

Standard.

<span id="page-19-0"></span>**7.6 Library implementation**

*Upstream requirements:* [SRS\\_LIBS\\_00015](#page-16-2)

callers in different memory partitions.c

*Upstream requirements:* [SRS\\_LIBS\\_00017](#page-16-3)

*Upstream requirements:* [SRS\\_LIBS\\_00018](#page-16-4)

*Upstream requirements:* [SRS\\_BSW\\_00007](#page-15-3)

*Upstream requirements:* [SRS\\_BSW\\_00437](#page-15-4)

inline function. Macro #define should not be used.c

But other BSW modules functions may not be re-entrant.c

Please refer to SWS\_BSW\_00115 for more details.c

dEach AUTOSAR library Module implementation <library>\*.c and

<span id="page-20-2"></span>**[SWS\_Mfl\_00811]**

<span id="page-20-0"></span>**[SWS\_Mfl\_00812]**

<span id="page-20-1"></span>**[SWS\_Mfl\_00813]**

eg. #pragma, typeof etc.c

Mfl\_Sin\_f32(float32) <=> sinf(float)

Mfl\_Cos\_f32(float32) <=> cosf(float)

Mfl\_Tan\_f32(float32) <=> tanf(float)

Mfl\_Exp\_f32(float32) <=> expf(float)

Mfl\_Log\_f32(float32) <=> logf(float)

Mfl\_ArcSin\_f32(float32) <=> asinf(float)

Mfl\_ArcCos\_f32(float32) <=> acosf(float)

Mfl\_ArcTan\_f32(float32) <=> atanf(float)

Mfl\_Hypot\_f32f32\_f32 <=> hypotfc

Mfl\_ArcTan2\_f32(float32) <=> atan2f(float)

**[SWS\_Mfl\_00820]** d

Language - C)

compliant only with a platform.c

*Upstream requirements:* [SRS\\_BSW\\_00306](#page-15-8)

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-15-5)

*Upstream requirements:* [SRS\\_BSW\\_00304,](#page-15-6) [SRS\\_BSW\\_00378](#page-15-7)

dEach AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the header file Std\_Types.h.c

dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be

dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be compliant only with a platform.

Note: The following functions are exact equivalents to the C99 Standard library functions. A detailed description can be found here:[10](ISO/IEC 9899:1990 Programming

21 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-21-0"></span>**8 Routine specification**

In this chapter, all types included from the following modules are listed:

<span id="page-21-3"></span>**[SWS\_Mfl\_91006] Definition of imported datatypes of module Mfl** d

Std Std\_Types.h boolean, sint8, uint8, sint16, uint16, sint32, uint32, float32

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software these types are defined in Platform\_Types.h [AUTOSAR\_SWS\_PlatformTypes]. The following mnemonic are used in

*Module Header File Imported Type*

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

the integer types will vary between implementations.

**Size Platform Type Mnemonic Range**

unsigned 8-Bit uint8 u8 [ 0, 255 ] unsigned 16-Bit uint16 u16 [ 0, 65535 ] unsigned 32-Bit uint32 u32 [ 0, 4294967295 ]

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

<InType1> or <OutType>).

unsigned 8-Bit boolean u8 [ TRUE, FALSE ] signed 8-Bit sint8 s8 [ -128, 127 ] signed 16-Bit sint16 s16 [ -32768, 32767 ]

signed 32-Bit sint32 s32 [ -2147483648, 2147483647 ]

32-Bit float32 f32 [-3.4028235E38, 3.4028235E38]

**Table 8.1: Mnemonic for Base Types**

• mnemonics will be used in the name of the routines (using <InTypeMn1> that

• the real type will be used in the description of the prototypes of the routines (using

22 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-21-1"></span>**8.1 Imported types**

<span id="page-21-2"></span>**8.2 Type definitions**

the library routine names.

c

The naming convention for the api's with boolean return type/parameter type is given

If there is no boolean data type present in the return type/parameter type then \_u8

<span id="page-22-3"></span><span id="page-22-2"></span><span id="page-22-1"></span>E\_INVALID – Invalid Operation

<span id="page-22-6"></span><span id="page-22-5"></span><span id="page-22-4"></span>E\_SUCCESS – Division success E\_DIVBYZERO – Divide by Zero

<span id="page-22-7"></span>E\_INVALID – Invalid Operation

23 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

as \_u8 which shall be interpreted as \_b. (Boolean)

*Description* Specifies the status of the Mod operation

<span id="page-22-9"></span>**[SWS\_Mfl\_91005] Definition of datatype MfL\_Div\_st** d

<span id="page-22-8"></span>**[SWS\_Mfl\_91002] Definition of datatype Mfl\_Mod\_St\_Type** d

*Range* E\_SUCCESS – Mod operation success

shall be interpreted as \_u8 only.

*Name* Mfl\_Mod\_St\_Type *Kind* Enumeration

*Available via* Mfl.h

*Name* MfL\_Div\_st *Kind* Enumeration

*Available via* Mfl\_Types.h

<span id="page-22-0"></span>**8.3 Comment about rounding**

Two types of rounding can be applied:

Results are 'rounded off', it means:

• 0 <= X < 0.5 rounded to 0

• 0.5 <= X < 1 rounded to 1

• -0.5 < X <= 0 rounded to 0

• -1 < X <= -0.5 rounded to -1

Results are rounded towards zero.

• 0 <= X < 1 rounded to 0

*Description* –

**Note:**

c

*Range*

c

• -1 < X <= 0 rounded to 0

routine with a different signature.

<span id="page-23-0"></span>**8.4 Comment about routines optimized for target**

The routines described in this library may be realized as regular routines or inline functions. For ROM optimization purposes, it is recommended that the c routines be real-

• Some routines can be replaced by another routine using integer promotion.

• Some routines can be replaced by the combination of a limiting routine and a

24 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

ized as individual source files so they may be linked in on an as-needed basis.

For example, depending on the target, two types of optimization can be done:

<span id="page-24-0"></span>**8.5 Routine definitions**

*Service ID [hex]* 0x01 to 0x04 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Result = ValFloat \* 2ValFixedExponent

**[SWS\_Mfl\_00006]** d

**[SWS\_Mfl\_00007]** d

overflow or underflow.

**[SWS\_Mfl\_00008]** d

Function ID and prototypes

c

c

c

c

<span id="page-24-1"></span>**8.5.1 Floating point to Fixed-Point Conversion**

*Syntax* <OutType> Mfl\_Cvrt\_f32\_<OutTypeMn> ( float32 ValFloat, sint16 ValFixedExponent

the following equation.

*Parameters (in)* ValFloat Floating-point quantity to be converted.

*Return value* <OutType> Returns the integer value of the fixed-point result

*Description* Returns the integer value of the fixed point result of the conversion, determined according to

The return value shall be saturated to the return type boundary values in the event of

25 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

If it is necessary to round the result of this equation, it is rounded toward zero.

*Service Name* Mfl\_Cvrt\_f32\_<OutTypeMn>

)

**[SWS\_Mfl\_00005] Definition of API function Mfl\_Cvrt\_f32\_<OutTypeMn>** d

ValFixedExponent Exponent of the fixed-point result of the conversion.

**[SWS\_Mfl\_00009]** d

c

c

c

Function ID[hex] Function prototype

<span id="page-25-0"></span>**8.5.2 Fixed-Point to Floating-Point Conversion**

*Syntax* float32 Mfl\_Cvrt\_<InTypeMn>\_f32 (

*Service Name* Mfl\_Cvrt\_<InTypeMn>\_f32

)

equation.

Result = ValFixedInteger \* 2-ValFixedExponent

*Service ID [hex]* 0x05 to 0x08 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Function ID and prototypes

**[SWS\_Mfl\_00011]** d

0x01 uint16 Mfl\_Cvrt\_f32\_u16(float32, sint16 ) 0x02 sint16 Mfl\_Cvrt\_f32\_s16(float32, sint16 ) 0x03 uint32 Mfl\_Cvrt\_f32\_u32(float32, sint16 ) 0x04 sint32 Mfl\_Cvrt\_f32\_s32(float32, sint16 )

<span id="page-25-1"></span>**[SWS\_Mfl\_00010] Definition of API function Mfl\_Cvrt\_<InTypeMn>\_f32** d

*Parameters (in)* ValFixedInteger Integer value of the fixed-point quantity to be converted

*Description* Returns the floating-point result of the conversion, determined according to the following

26 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

ValFixedExponent Exponent of the fixed-point quantity to be converted.

<InType> ValFixedInteger, sint16 ValFixedExponent

*Return value* float32 The floating-point result of the conversion.

**[SWS\_Mfl\_00012]** d

c

Function ID[hex] Function prototype

0x05 float32 Mfl\_Cvrt\_u16\_f32( uint16, sint16 ) 0x06 float32 Mfl\_Cvrt\_s16\_f32( sint16, sint16 ) 0x07 float32 Mfl\_Cvrt\_u32\_f32( uint32, sint16 ) 0x08 float32 Mfl\_Cvrt\_s32\_f32( sint32, sint16 )

27 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-27-0"></span>**8.5.3 Rounding**

*Service Name* Mfl\_Trunc\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

36.56 will be truncated to 36.00

*Service Name* Mfl\_Round\_f32

*Service ID [hex]* 0x0A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

36.56 will be rounded to 37.00

*Syntax* float32 Mfl\_Round\_f32 (

)

number.

c

c

For example:

**[SWS\_Mfl\_00017]** d

For example:

*Syntax* float32 Mfl\_Trunc\_f32 (

)

<span id="page-27-1"></span>**[SWS\_Mfl\_00013] Definition of API function Mfl\_Trunc\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Description* Returns the integer value determined by rounding the argument toward zero.

<span id="page-27-2"></span>**[SWS\_Mfl\_00015] Definition of API function Mfl\_Round\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Rounded value of operand.

*Description* Returns the integer value determined by rounding the argument toward the nearest whole

28 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Return value* float32 Truncated value

If the argument is halfway between two integers, it is rounded away from zero.

*Description* Returns the integer value determined by rounding the argument toward positive infinity.

*Description* Returns the natural number value determined by rounding the argument toward negative infinity.

Controller routines includes P, PT1, DT1, PD, I, PI, PID governors used in control system applications. For these controllers, the required parameters are derived using

29 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-28-1"></span>**[SWS\_Mfl\_00018] Definition of API function Mfl\_Ceil\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Ceiling of the ValValue.

<span id="page-28-2"></span>**[SWS\_Mfl\_00020] Definition of API function Mfl\_Floor\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Operand rounded to floor.

For example:

c

c

c

36.5 will be rounded to 37.00

*Service Name* Mfl\_Ceil\_f32

*Service ID [hex]* 0x0B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*Service Name* Mfl\_Floor\_f32

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

<span id="page-28-0"></span>**8.5.4 Controller routines**

*Syntax* float32 Mfl\_Floor\_f32 (

)

*Syntax* float32 Mfl\_Ceil\_f32 (

)

Laplace-Z transformation. The following parameters are required to calculate the new

Yn = a1 \* Yn-1 + b0 \* Xn + b1 \* Xn-1 + b2 \* Xn-2 + . . . . . . + bn-1 \* X1 + bn \* X0

a1, b0, b1, b2, bn-1, bn Controller dependent proportional parameters are used to

System parameters are separated from time or time equivalent parameters. The system parameters are grouped in controller dependent structures Mfl\_ Param<controller>\_Type, whereas the time (equivalent) parameters are assigned directly. Systems states are grouped in a structure Mfl\_State<controller>\_Type except

The time & time equivalent parameters in the equation / implementation are given by:

Analogous to the abbreviations above, the following abbreviations are used in the im-

30 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

describe the weight of the states.

controller output yn and can be represented in the following equation.

In the equation, the following symbols are used

Symbols Description

<span id="page-29-0"></span>**8.5.4.1 Structure definitions for controller routines**

the actual input value Xn which is assigned directly.

T1 : Decay time constant

dT : Time step = sampling interval

K\_<size>, K\_C : Amplification factor

dT\_<size> : Time step = sampling interval

Tv \_<size>, Tv \_C : Lead time

T1rec\_<size> : Reciprocal delay time constant = 1/ T1

Tnrec \_<size>, Tnrec \_C : Reciprocal follow-up time = 1/ Tn.

Tv : Lead time

plementation:

Tn : Follow-up time

The System parameters, used in the equations are given by:

K : Amplification factor, the description of the semantic is given in

Yn Actual output to calculate

Yn-1 Output value, one time step before Xn Actual input, given from the input Xn-1 Input, one time step before Xn-2 Input, two time steps before X1 Input, n-1 time steps before X0 Input, n time steps before

TeQ\_<size> : Time equivalent = exp (-dT/ T1).

*Name* Mfl\_StatePT1\_Type

<span id="page-30-0"></span>X1

Y1

*Name* Mfl\_StateDT1Typ1\_Type

<span id="page-30-1"></span>X1

X2

Y1

*Name* Mfl\_StateDT1Typ2\_Type

X1

Y1

*Kind* Structure

*Available via* Mfl.h

*Kind* Structure

*Available via* Mfl.h

*Kind* Structure

*Elements*

c

c

*Elements*

*Elements*

Herein "<size>" denotes the size of the variable, e.g \_f32 stand for a float32 bit variable.

Following C-structures are specially defined for the controller routines.

*Comment* Input value, one time step before

*Comment* Output value, one time step before

<span id="page-30-4"></span>**[SWS\_Mfl\_00823] Definition of datatype Mfl\_StateDT1Typ1\_Type** d

*Comment* Input value, one time step before

*Comment* Input value, two time steps before

*Comment* Output value, one time step before

<span id="page-30-5"></span>**[SWS\_Mfl\_00824] Definition of datatype Mfl\_StateDT1Typ2\_Type** d

*Comment* Input value, one time step before

<span id="page-30-2"></span>5

31 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-30-3"></span>**[SWS\_Mfl\_00025] Definition of datatype Mfl\_StatePT1\_Type** d

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Description* System State Structure for DT1-Type1 controller routine

*Description* System State Structure for PT1 controller routine

4

*Comment* Output value, one time step before

*Comment* Input value, one time step before

*Comment* Output value, one time step before

*Type* float32

<span id="page-31-3"></span>**[SWS\_Mfl\_00825] Definition of datatype Mfl\_StatePD\_Type** d

*Type* float32

*Type* float32

<span id="page-31-4"></span>**[SWS\_Mfl\_00826] Definition of datatype Mfl\_ParamPD\_Type** d

*Type* float32

*Type* float32

*Comment* Lead time

<span id="page-31-5"></span>**[SWS\_Mfl\_00827] Definition of datatype Mfl\_StateI\_Type** d

*Type* float32

*Comment* Input value, one time step before

5

32 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Comment* Amplification factor

*Description* System and Time equivalent parameter Structure for PD controller routine

*Description* System State Structure for PD controller routine

*Description* System State Structure for DT1-Type2 controller routine

*Available via* Mfl.h

*Name* Mfl\_StatePD\_Type

<span id="page-31-0"></span>X1

Y1

*Kind* Structure

*Available via* Mfl.h

*Name* Mfl\_ParamPD\_Type

<span id="page-31-1"></span>K\_C

Tv\_C

*Kind* Structure

*Available via* Mfl.h

*Name* Mfl\_StateI\_Type *Kind* Structure

<span id="page-31-2"></span>X1

Y1

c

c

c

*Elements*

*Elements*

*Elements*

4

33 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Comment* Output value, one time step before

*Type* float32

*Description* System State Structure for I controller routine

*Available via* Mfl.h

c

<span id="page-33-3"></span>**[SWS\_Mfl\_00828] Definition of datatype Mfl\_StatePI\_Type** d

*Type* float32

*Type* float32

*Comment* Input value, one time step before

*Comment* Output value, one time step before

*Description* System State Structure for PI additive (*Type1 and Type 2*) controller routine

<span id="page-33-4"></span>**[SWS\_Mfl\_00829] Definition of datatype Mfl\_ParamPI\_Type** d

*Type* float32

*Type* float32

<span id="page-33-5"></span>**[SWS\_Mfl\_00830] Definition of datatype Mfl\_StatePID\_Type** d

*Type* float32

*Type* float32

*Type* float32

*Comment* Amplification factor

*Comment* Reciprocal follow up time (1/Tn) *Description* System and Time equivalent parameter Structure for PI additive (*Type1 and Type 2*) controller

*Comment* Input value, one time step before

*Comment* Input value, two time step before

*Comment* Output value, one time step before

34 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Description* System State Structure for PID additive (*Type1 and Type 2*) controller routine

*Name* Mfl\_StatePI\_Type

<span id="page-33-0"></span>X1

Y1

*Kind* Structure

*Available via* Mfl.h

*Name* Mfl\_ParamPI\_Type

<span id="page-33-1"></span>K\_C

Tnrec\_C

routine

*Kind* Structure

*Available via* Mfl.h

*Name* Mfl\_StatePID\_Type

<span id="page-33-2"></span>X1

X2

Y1

*Kind* Structure

*Available via* Mfl.h

*Elements*

c

c

c

*Elements*

*Elements*

<span id="page-34-2"></span>**[SWS\_Mfl\_00831] Definition of datatype Mfl\_ParamPID\_Type** d

*Comment* Amplification factor

*Comment* Reciprocal follow up time (1/Tn)

*Description* System and Time equivalent parameter Structure for PID additive (*Type1 and Type 2*) controller

*Type* float32

*Type* float32 *Comment* Lead time

*Type* float32

<span id="page-34-3"></span>**[SWS\_Mfl\_00832] Definition of datatype Mfl\_Limits\_Type** d

*Type* float32

*Type* float32

*Comment* Minimum limit value

*Comment* Maximum limit value

35 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Name* Mfl\_ParamPID\_Type

<span id="page-34-1"></span>K\_C

Tv\_C

Tnrec\_C

routine

<span id="page-34-0"></span>Min\_C

Max\_C

*Description* Controller limit value structure

*Kind* Structure

*Available via* Mfl.h

*Available via* Mfl.h

*Name* Mfl\_Limits\_Type *Kind* Structure

*Elements*

c

c

*Elements*

<span id="page-35-0"></span>**8.5.4.2 Proportional Controller**

1. 'P' Controller

*Service Name* Mfl\_PCalc

*Service ID [hex]* 0x10

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

Implemented difference equation:

*Service Name* Mfl\_POut\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x12

*Syntax* float32 Mfl\_POut\_f32 (

)

**[SWS\_Mfl\_00027]** d

\*P\_pf32 = K\_f32 \* X\_f32

1. Get 'P' output

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_PCalc (

)

*Description* Differential equation: Y = K \* X

*Parameters (in)* X\_f32 input value

This routine can be realised using inline function.

<span id="page-35-1"></span>**[SWS\_Mfl\_00030] Definition of API function Mfl\_POut\_f32** d

const float32\* P\_pf32

*Parameters (in)* P\_pf32 Pointer to the calculated state

5

36 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Proportional component calculates Y(x) = Kp \* X.

**[SWS\_Mfl\_00026] Definition of API function Mfl\_PCalc** d

float32 X\_f32, float32\* P\_pf32, float32 K\_f32

*Parameters (inout)* P\_pf32 Pointer to the calculated state

K\_f32 Amplification factor

4

*Return value* float32 Return 'P' controller output value

<span id="page-36-0"></span>**8.5.4.3 Proportional controller with first order time constant**

<span id="page-36-1"></span>**[SWS\_Mfl\_91007] Definition of API function Mfl\_PT1Typ1Calc** d

[Mfl\\_StatePT1\\_Type\\*](#page-30-0) State\_cpst,

K\_f32 Amplification factor

TeQ\_f32 Time equivalent

*Parameters (inout)* State\_cpst Pointer to PT1 state structure

T/T1) \* Yn-1+ K(1 - exp(-dT/T1)) \* Xn

X\_f32 Input value for the PT1 element

*Description* This routine computes PT1 controller output value using below difference equation Yn = exp(-d

37 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32

This routine calculates proportional element with first order time constant.

Routine Mfl\_CalcTeQ\_f32, given in [REF], shall be used for Mfl\_PT1Calc function to

*Description* This routine returns 'P' controllers output value limited by the return data type

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00031]** d

Output value = \*P\_pf32

1. 'PT1' Controller

*Service ID [hex]* 0x105 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

*Parameters (in)*

c

calculate the time equivalent TeQ\_f32.

*Service Name* Mfl\_PT1Typ1Calc

*Syntax* void Mfl\_PT1Typ1Calc (

)

c

c

**[SWS\_Mfl\_00032] Definition of API function Mfl\_PT1Calc** d

[Mfl\\_StatePT1\\_Type\\*](#page-30-0) State\_cpst,

K\_f32 Amplification factor

*Description* This routine computes PT1 controller output value using below difference equation

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 - TeQ\_f32) \* State\_cpst->X1

calculated Output\_value and current input value shall be stored to State\_cpst->Y1 and

38 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

TeQ\_f32 Time equivalent

*Parameters (inout)* State\_cpst Pointer to PT1 state structure

Yn= exp(-dT/T1) \* Yn-1+ K(1- exp(-dT/T1)) \* Xn-1

If (TeQ\_f32 = 0) then PT1 controller follows Input value,

X\_f32 Input value for the PT1 element

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32

*Service Name* Mfl\_PT1Calc

*Service ID [hex]* 0x1A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

where TeQ\_f32 = exp (-dT/T1)

State\_cpst->Y1 = K\_f32 \* X\_f32

State\_cpst->X1 respectively.

State\_cpst->X1 = X\_f32

State\_cpst->Y1 = Output\_value

1. 'PT1' Set State Value

**[SWS\_Mfl\_00033]** d

**[SWS\_Mfl\_00035]** d

**[SWS\_Mfl\_00036]** d

*Parameters (in)*

c

c

c

*Syntax* void Mfl\_PT1Calc (

)

This routine can be realised using inline function.

*Service Name* Mfl\_PT1SetState

*Service ID [hex]* 0x1B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32.

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

1. Calculate time equivalent Value

This routine can be realised using inline function.

**[SWS\_Mfl\_00038]** d

**[SWS\_Mfl\_00039]** d

*Syntax* void Mfl\_PT1SetState (

)

**[SWS\_Mfl\_00037] Definition of API function Mfl\_PT1SetState** d

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PT1 element.

[Mfl\\_StatePT1\\_Type\\*](#page-30-0) State\_cpst,

Y1\_f32 Initial value for output state

39 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

c

c

c

c

<span id="page-39-0"></span>**[SWS\_Mfl\_00040] Definition of API function Mfl\_CalcTeQ\_f32** d

dT\_f32 Sample Time

This routine calculates approximate time equivalent and can be realised using inline

40 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-39-1"></span>**[SWS\_Mfl\_00315] Definition of API function Mfl\_CalcTeQApp\_f32** d

dT\_f32 Sample Time

float32 T1rec\_f32, float32 dT\_f32

*Parameters (in)* T1rec\_f32 Reciprocal delay time

*Description* This routine calculates time equivalent factor

*Return value* float32 Time Equivalent TeQApp\_f32

float32 T1rec\_f32, float32 dT\_f32

*Parameters (in)* T1rec\_f32 Reciprocal delay time

*Return value* float32 Time Equivalent TeQ\_f32

*Description* This routine calculates time equivalent factor

1. Calculate an approximate time equivalent Value

*Service Name* Mfl\_CalcTeQ\_f32

*Service ID [hex]* 0x1C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

TeQ\_f32 = exp(-T1rec\_f32 \* dT\_f32)

*Service Name* Mfl\_CalcTeQApp\_f32

*Service ID [hex]* 0x1E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00316]** d

c

*Syntax* float32 Mfl\_CalcTeQApp\_f32 (

)

**[SWS\_Mfl\_00041]** d

c

functionc

*Syntax* float32 Mfl\_CalcTeQ\_f32 (

)

TeQApp\_f32 = 1 - (T1rec\_f32 \* dT\_f32)

*Service Name* Mfl\_PT1Out\_f32

*Service ID [hex]* 0x1D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

1. 'DT1' Controller - Type1

**[SWS\_Mfl\_00043]** d

c

c

This routine can be realised using inline function.c

*Syntax* float32 Mfl\_PT1Out\_f32 (

)

<span id="page-40-1"></span>**[SWS\_Mfl\_00042] Definition of API function Mfl\_PT1Out\_f32** d

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'PT1' controllers output value

<span id="page-40-0"></span>**8.5.4.4 Differential component with time delay : DT1**

This routine calculates differential element with first order time constant.

DT1Typ2Calc functions to calculate the time equivalent TeQ\_f32.

Routine Mfl\_CalcTeQ\_f32, given in [REF], shall be used for Mfl\_DT1Typ1Calc and Mfl\_

41 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Return value* float32 Return 'PT1' controller output value

[const Mfl\\_StatePT1\\_Type\\*](#page-30-0) State\_cpst

1. Get 'PT1' output

**[SWS\_Mfl\_00044] Definition of API function Mfl\_DT1Typ1Calc** d

[Mfl\\_StateDT1Typ1\\_Type\\*](#page-30-1) State\_cpst,

K\_f32 Amplification factor TeQ\_f32 Time equivalent

dT\_f32 Sample Time

*Description* This routine computes DT1 controller output value using differential equation

Yn= exp(-dT/T1) \* Yn-1+ K \* (1- exp(-dT/T1)) \* ((Xn-1 - Xn-2) / dT)

If (TeQ\_f32 = 0) then DT1 controller follows Input value,

Output\_value = K\_f32 \* (X\_f32 - State\_cpst->X1) / dT\_f32

Calculated Output\_value shall be stored to State\_cpst->Y1.

X\_f32 Input value for the DT1 controller

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 - TeQ\_f32) \* ((State\_cpst->X1

42 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32, float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state structure

*Service Name* Mfl\_DT1Typ1Calc

*Service ID [hex]* 0x20

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

- State\_cpst->X2) / dT\_f32)

where TeQ\_f32 = exp(-dT\_f32/T1)

<span id="page-41-0"></span>**[SWS\_Mfl\_00045]** d

**[SWS\_Mfl\_00047]** d

**[SWS\_Mfl\_00048]** d

State\_cpst->Y1 = Output\_value

*Parameters (in)*

c

c

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_DT1Typ1Calc (

)

**[SWS\_Mfl\_00049]** d

State\_cpst->X1 = X\_f32

c

State\_cpst->X2 = State\_cpst->X1

1. 'DT1' Controller - Type2

*Service Name* Mfl\_DT1Typ2Calc

*Service ID [hex]* 0xC0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

where TeQ\_f32 = exp(-dT\_f32/T1)

**[SWS\_Mfl\_00301]** d

cpst->X1) / dT\_f32)

**[SWS\_Mfl\_00303]** d

*Parameters (in)*

c

c

*Syntax* void Mfl\_DT1Typ2Calc (

)

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2.

**[SWS\_Mfl\_00300] Definition of API function Mfl\_DT1Typ2Calc** d

[Mfl\\_StateDT1Typ2\\_Type\\*](#page-30-2) State\_cpst,

K\_f32 Amplification factor TeQ\_f32 Time equivalent

dT\_f32 Sample Time

*Description* This routine computes DT1 controller output value using differential equation

X\_f32 Input value for the DT1 controller

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 - TeQ\_f32) \* ((X\_f32 - State\_

43 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32, float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state structure

Yn= exp(-dT/T1) \* Yn-1+ K \* (1- exp(-dT/T1)) \* ((Xn - Xn-1) / dT)

Current input value X\_f32 shall be stored to State\_cpst->X1.

If (TeQ\_f32 = 0) then DT1 controller follows Input value,

c

c

**[SWS\_Mfl\_00304]** d

<span id="page-43-0"></span>**[SWS\_Mfl\_00305]** d

State\_cpst->X1 = X\_f32

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Initialisation of output state variable Y1.

**[SWS\_Mfl\_00051]** d

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

1. Set 'DT1' State Value - Type1

*Service Name* Mfl\_DT1Typ1SetState

This routine can be realised using inline function.c

*Syntax* void Mfl\_DT1Typ1SetState (

)

State\_cpst->Y1 = Output\_value

Output\_value = K\_f32 \* (X\_f32 - State\_cpst->X1) / dT\_f32

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X1\_f32, float32 X2\_f32, float32 Y1\_f32

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a DT1 element.

**[SWS\_Mfl\_00050] Definition of API function Mfl\_DT1Typ1SetState** d

[Mfl\\_StateDT1Typ1\\_Type\\*](#page-30-1) State\_cpst,

X1\_f32 Initial value for the input state X1 X2\_f32 Initial value for the input state X2

Y1\_f32 Initial value for the output state

44 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

State\_cpst->X2 = X2\_f32

*Service ID [hex]* 0xC1 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

1. Get 'DT1' output - Type1

**[SWS\_Mfl\_00307]** d

**[SWS\_Mfl\_00308]** d

c

c

1. Set 'DT1' State Value - Type2

*Service Name* Mfl\_DT1Typ2SetState

Initialisation of input state variables X1 and X2.

This routine can be realised using inline function.c

*Syntax* void Mfl\_DT1Typ2SetState (

)

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for the input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a DT1 element.

**[SWS\_Mfl\_00306] Definition of API function Mfl\_DT1Typ2SetState** d

[Mfl\\_StateDT1Typ2\\_Type\\*](#page-30-2) State\_cpst,

Y1\_f32 Initial value for the output state

45 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**[SWS\_Mfl\_00052]** d

c

This routine can be realised using inline function.c

46 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-46-0"></span>**[SWS\_Mfl\_00053] Definition of API function Mfl\_DT1Typ1Out\_f32** d

[const Mfl\\_StateDT1Typ1\\_Type\\*](#page-30-1) State\_cpst

*Service Name* Mfl\_DT1Typ1Out\_f32

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

1. Get 'DT1' output - Type2

*Service Name* Mfl\_DT1Typ2Out\_f32

*Service ID [hex]* 0xC2 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00311]** d

**[SWS\_Mfl\_00054]** d

c

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* float32 Mfl\_DT1Typ1Out\_f32 (

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'DT1' controller's output value

This routine can be realised using inline function.c

*Syntax* float32 Mfl\_DT1Typ2Out\_f32 (

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'DT1' controller's output value

*Return value* float32 Return 'DT1' controller output value

)

*Return value* float32 Return 'DT1' controller output value

<span id="page-46-1"></span>**[SWS\_Mfl\_00310] Definition of API function Mfl\_DT1Typ2Out\_f32** d

[const Mfl\\_StateDT1Typ2\\_Type\\*](#page-30-2) State\_cpst

47 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

)

<span id="page-47-0"></span>**8.5.4.5 Proportional & Differential controller**

1. PD Controller

*Service Name* Mfl\_PDCalc

*Service ID [hex]* 0x2A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00056]** d

**[SWS\_Mfl\_00057]** d

**[SWS\_Mfl\_00058]** d

*Parameters (in)*

c

c

c

*Syntax* void Mfl\_PDCalc (

)

This routine is a combination of proportional & differential controller.

[Mfl\\_StatePD\\_Type\\*](#page-31-0) State\_cpst, [const Mfl\\_ParamPD\\_Type\\*](#page-31-1) Param\_cpst,

dT\_f32 Sample Time

X\_f32 Input value for the PD controller Param\_cpst Pointer to parameter structure

*Description* This routine computes proportional plus derivative controller output value using differential

Output\_value = (Param\_cpst->K\_C \* (1+ Param\_cpst->Tv\_C/dT\_f32) \* X\_f32) -

48 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

(Param\_cpst->K\_C \* (Param\_cpst->Tv\_C/dT\_f32) \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

**[SWS\_Mfl\_00055] Definition of API function Mfl\_PDCalc** d

float32 X\_f32,

float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state structure

equation

Yn= K(1+Tv/dT) \* Xn- K(Tv/dT) \* Xn-1

This derives implementation:

State\_cpst->Y1 = Output\_value

State\_cpst->X1 = X\_f32

1. PD Set State Value

*Service Name* Mfl\_PDSetState

*Service ID [hex]* 0x2B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

1. Set 'PD' Parameters

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.c

**[SWS\_Mfl\_00060]** d

**[SWS\_Mfl\_00061]** d

c

c

*Syntax* void Mfl\_PDSetState (

)

This routine can be realised using inline function.c

**[SWS\_Mfl\_00059] Definition of API function Mfl\_PDSetState** d

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PD element.

[Mfl\\_StatePD\\_Type\\*](#page-31-0) State\_cpst,

Y1\_f32 Initial value for output state

49 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**[SWS\_Mfl\_00062] Definition of API function Mfl\_PDSetParam** d

float32 K\_f32, float32 Tv\_f32

*Parameters (in)* K\_f32 Amplification factor

[Mfl\\_ParamPD\\_Type\\*](#page-31-1) Param\_cpst,

Tv\_f32 Lead time

*Parameters (out)* Param\_cpst Pointer to internal parameter structure

*Description* The routine sets the parameter structure of a PD element.

*Service Name* Mfl\_PDSetParam

*Service ID [hex]* 0x2C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Initialisation of amplification factor.

Initialisation of lead time state variable

This routine can be realised using inline function.c

<span id="page-49-0"></span>**[SWS\_Mfl\_00066] Definition of API function Mfl\_PDOut\_f32** d

*Parameters (in)* State\_cpst Pointer to state structure

[const Mfl\\_StatePD\\_Type\\*](#page-31-0) State\_cpst

5

50 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Param\_cpst->K\_C = K\_f32

Param\_cpst->Tv\_C = Tv\_f32

*Service Name* Mfl\_PDOut\_f32

*Service ID [hex]* 0x2D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Syntax* float32 Mfl\_PDOut\_f32 (

)

1. Get 'PD' output

**[SWS\_Mfl\_00063]** d

**[SWS\_Mfl\_00064]** d

c

c

*Syntax* void Mfl\_PDSetParam (

)

4

*Return value* float32 Return 'PD' controller output value

*Description* This routine returns 'PD' controllers output value.

*Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

<span id="page-50-0"></span>**8.5.4.6 Integral component**

*Service Name* Mfl\_ICalc

*Service ID [hex]* 0x30

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Yn= Yn-1 + K \* dT \* Xn-1

This derives implementation:

**[SWS\_Mfl\_00069]** d

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_ICalc (

)

This routine calculates Integration element.

**[SWS\_Mfl\_00068] Definition of API function Mfl\_ICalc** d

float32 X\_f32,

float32 K\_f32, float32 dT\_f32

*Parameters (out)* State\_cpst Pointer to state variable.

[Mfl\\_StateI\\_Type\\*](#page-31-2) State\_cpst,

X\_f32 Input value for the 'I' controller

51 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

K\_f32 Amplification factor

dT\_f32 Sample Time

*Description* This routine computes I controller output value using differential equation

**[SWS\_Mfl\_00067]** d

1. 'I' Controller

c

c

Output\_value = State\_cpst->Y1 + K\_f32 \* dT\_f32 \* State\_cpst->X1

**[SWS\_Mfl\_00320] Definition of API function Mfl\_ILimCalc** d

[Mfl\\_StateI\\_Type\\*](#page-31-2) State\_cpst,

[const Mfl\\_Limits\\_Type\\*](#page-34-0) Limit\_cpst,

K\_f32 Amplification factor Limit\_cpst Pointer to limit structure

dT\_f32 Sample Time

*Description* This routine computes I controller output value using differential equation

Output\_value = State\_cpst->Y1 + K\_f32 \* dT\_f32 \* State\_cpst->X1

52 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

X\_f32 Input value for the 'I' controller

float32 X\_f32,

float32 K\_f32,

float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state variable

Calculated Output\_value and current input value shall be stored to State\_cpst->Y1 and

c

c

**[SWS\_Mfl\_00070]** d

State\_cpst->X1 respectively.

State\_cpst->X1 = X\_f32

State\_cpst->Y1 = Output\_value

1. 'I' Controller with limitation

*Service Name* Mfl\_ILimCalc

*Service ID [hex]* 0x32

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

Yn= Yn-1 + K \* dT \* Xn-1

This derives implementation:

**[SWS\_Mfl\_00321]** d

*Parameters (in)*

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_ILimCalc (

)

**[SWS\_Mfl\_00322]** d

**[SWS\_Mfl\_00323]** d

State\_cpst->X1 respectively.

State\_cpst->X1 = X\_f32

State\_cpst->Y1 = Output\_value

1. Set limits for controllers

*Service Name* Mfl\_CtrlSetLimit

*Service ID [hex]* 0x34

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00325]** d

Update limit structure

Limit\_cpst->Min\_C = Min\_f32

*Description* Update limit structure

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_CtrlSetLimit (

)

*Parameters (in)* Min\_f32 Minimum limit

*Parameters (inout)* Limit\_cpst Pointer to limit structure

c

c

c

Limit output value with maximum and minimum controller limits.

**[SWS\_Mfl\_00324] Definition of API function Mfl\_CtrlSetLimit** d

[Mfl\\_Limits\\_Type\\*](#page-34-0) Limit\_cpst

Max\_f32 Maximum limit

53 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 Min\_f32, float32 Max\_f32,

Calculated Output\_value and current input value shall be stored to State\_cpst->Y1 and

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

Note : "This routine (Mfl\_CtrlSetLimit) is depreciated and will not be supported in future

54 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Limit\_cpst->Max\_C = Max\_f32

Replacement routine : Mfl\_CtrlSetLimits "

c

release

**[SWS\_Mfl\_00367] Definition of API function Mfl\_CtrlSetLimits** d

[Mfl\\_Limits\\_Type\\*](#page-34-0) Limit\_cpst,

Max\_f32 Maximum limit

float32 Min\_f32, float32 Max\_f32

*Service Name* Mfl\_CtrlSetLimits

*Service ID [hex]* 0xC9 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00368]** d

Update limit structure

Limit\_cpst->Min\_C = Min\_f32

Limit\_cpst->Max\_C = Max\_f32

*Service Name* Mfl\_ISetState

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

c

*Syntax* void Mfl\_ISetState (

)

1. Set 'I' State Value

c

*Description* Update limit structure

*Syntax* void Mfl\_CtrlSetLimits (

)

*Parameters (in)* Min\_f32 Minimum limit

This routine can be realised using inline function.c

**[SWS\_Mfl\_00071] Definition of API function Mfl\_ISetState** d

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of an I element.

[Mfl\\_StateI\\_Type\\*](#page-31-2) State\_cpst,

Y1\_f32 Initial value for output state

55 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Parameters (inout)* Limit\_cpst Pointer to limit structure

**[SWS\_Mfl\_00072]** d

**[SWS\_Mfl\_00073]** d

1. Get 'I' output

c

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

*Service Name* Mfl\_IOut\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

<span id="page-55-0"></span>**8.5.4.7 Proportional & Integral controller**

**[SWS\_Mfl\_00075]** d

c

c

*Syntax* float32 Mfl\_IOut\_f32 (

)

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.c

<span id="page-55-1"></span>**[SWS\_Mfl\_00074] Definition of API function Mfl\_IOut\_f32** d

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'I' controllers output value.

*Return value* float32 Return 'I' controller output value

This routine is a combination of Proportional & Integral controller.

56 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[const Mfl\\_StateI\\_Type\\*](#page-31-2) State\_cpst

**8.5.4.7.1 'PI' Controller - Type1 (Implicit type)**

*Service Name* Mfl\_PITyp1Calc

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

This derives implementation:

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00077]** d

**[SWS\_Mfl\_00078]** d

**[SWS\_Mfl\_00079]** d

State\_cpst->X1 = X\_f32

*Parameters (in)*

c

c

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_PITyp1Calc (

)

Yn= Yn-1+ K \* Xn- K \* (1 - dT/Tn) \* Xn-1

**[SWS\_Mfl\_00076] Definition of API function Mfl\_PITyp1Calc** d

[Mfl\\_StatePI\\_Type\\*](#page-33-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-33-1) Param\_cpst,

dT\_f32 Sample Time

*Parameters (out)* State\_cpst Pointer to the internal state structure.

differential equation

(1 - Param\_cpst->Tnrec\_C \* dT\_f32) \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure

*Description* This routine computes Proportional plus integral controller (implicit type) output value using

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* X\_f32) - (Param\_cpst->K\_C \*

57 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 X\_f32,

float32 dT\_f32

**8.5.4.7.2 'PI' Controller - Type1 with limitation (Implicit type)**

float32 X\_f32,

float32 dT\_f32

differential equation

(1 - Param\_cpst->Tnrec\_C \* dT\_f32) \* State\_cpst->X1)

Limit output value with maximum and minimum controller limits.

*Service Name* Mfl\_PITyp1LimCalc

*Service ID [hex]* 0xC3 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

Yn= Yn-1+ K \* Xn- K \* (1 - dT/Tn) \* Xn-1

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

**[SWS\_Mfl\_00327]** d

**[SWS\_Mfl\_00328]** d

*Parameters (in)*

c

c

c

*Syntax* void Mfl\_PITyp1LimCalc (

)

**[SWS\_Mfl\_00326] Definition of API function Mfl\_PITyp1LimCalc** d

[Mfl\\_StatePI\\_Type\\*](#page-33-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-33-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-34-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral controller (implicit type) output value using

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* X\_f32) - (Param\_cpst->K\_C \*

58 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**[SWS\_Mfl\_00329]** d

**[SWS\_Mfl\_00330]** d

State\_cpst->X1 = X\_f32

*Service Name* Mfl\_PITyp2Calc

*Service ID [hex]* 0x36

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00081]** d

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_PITyp2Calc (

)

Yn= Yn-1 + K \* (1 + dT/Tn) \* Xn - K \* Xn-1

c

c

State\_cpst->Y1 = Output\_value

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

**[SWS\_Mfl\_00080] Definition of API function Mfl\_PITyp2Calc** d

[Mfl\\_StatePI\\_Type\\*](#page-33-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-33-1) Param\_cpst,

dT\_f32 Sample Time

*Parameters (out)* State\_cpst Pointer to the internal state structure.

differential equation

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure

*Description* This routine computes Proportional plus integral controller (explicit type) output value using

59 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 X\_f32,

float32 dT\_f32

**8.5.4.7.3 'PI' Controller - Type2 (Explicit type)**

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* (1 + Param\_cpst->Tnrec\_C \* d

T\_f32) \* X\_f32) - (Param\_cpst->K\_C \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

**8.5.4.7.4 'PI' Controller - Type2 with limitation (Explicit type)**

float32 X\_f32,

float32 dT\_f32

differential equation

**[SWS\_Mfl\_00331] Definition of API function Mfl\_PITyp2LimCalc** d

[Mfl\\_StatePI\\_Type\\*](#page-33-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-33-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-34-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral controller (explicit type) output value using

60 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

c

c

c

**[SWS\_Mfl\_00082]** d

**[SWS\_Mfl\_00083]** d

State\_cpst->X1 = X\_f32

*Service Name* Mfl\_PITyp2LimCalc

*Service ID [hex]* 0xC4 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

*Parameters (in)*

c

*Syntax* void Mfl\_PITyp2LimCalc (

)

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00332]** d

**[SWS\_Mfl\_00333]** d

**[SWS\_Mfl\_00334]** d

**[SWS\_Mfl\_00335]** d

State\_cpst->X1 = X\_f32

1. Set 'PI' State Value

*Service Name* Mfl\_PISetState

*Service ID [hex]* 0x37

*Syntax* void Mfl\_PISetState (

)

c

c

c

This derives implementation:

Yn= Yn-1 + K \* (1 + dT/Tn) \* Xn - K \* Xn-1

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

T\_f32) \* X\_f32) - (Param\_cpst->K\_C \* State\_cpst->X1)

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

**[SWS\_Mfl\_00084] Definition of API function Mfl\_PISetState** d

float32 X1\_f32, float32 Y1\_f32

[Mfl\\_StatePI\\_Type\\*](#page-33-0) State\_cpst,

5

61 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

This routine can be realised using inline function.c

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* (1 + Param\_cpst->Tnrec\_C \* d

4

Y1\_f32 Initial value for output state

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PI element.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

1. Set 'PI' Parameters

*Service Name* Mfl\_PISetParam

*Service ID [hex]* 0x38

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_PISetParam (

)

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.c

**[SWS\_Mfl\_00087] Definition of API function Mfl\_PISetParam** d

float32 K\_f32, float32 Tnrec\_f32

*Parameters (in)* K\_f32 Amplification factor

[Mfl\\_ParamPI\\_Type\\*](#page-33-1) Param\_cpst,

Tnrec\_f32 Reciprocal follow-up time

62 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Parameters (out)* Param\_cpst Pointer to internal parameter structure

*Description* The routine sets the parameter structure of a PI element.

**[SWS\_Mfl\_00085]** d

**[SWS\_Mfl\_00086]** d

c

c

**[SWS\_Mfl\_00088]** d

**[SWS\_Mfl\_00089]** d

1. Get 'PI' output

c

Initialisation of amplification factor.

Param\_cpst->Tnrec\_C = Tnrec\_f32

*Service Name* Mfl\_PIOut\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00091]** d

c

c

*Syntax* float32 Mfl\_PIOut\_f32 (

)

Initialisation of reciprocal follow up time state variable

This routine can be realised using inline function.c

<span id="page-62-1"></span>**[SWS\_Mfl\_00090] Definition of API function Mfl\_PIOut\_f32** d

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'PI' controllers output value.

<span id="page-62-0"></span>**8.5.4.8 Proportional, Integral & Differential controller**

1. 'PID' Controller - Type1 (Implicit type)

This routine is a combination of Proportional, integral & differential controller

63 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Return value* float32 Return 'PI' controller output value

[const Mfl\\_StatePI\\_Type\\*](#page-33-0) State\_cpst

Param\_cpst->K\_C = K\_f32

**[SWS\_Mfl\_00092] Definition of API function Mfl\_PIDTyp1Calc** d

[Mfl\\_StatePID\\_Type\\*](#page-33-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-34-1) Param\_cpst,

dT\_f32 Sample Time

*Parameters (out)* State\_cpst Pointer to the internal state structure.

value using differential equation

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure

*Description* This routine computes Proportional plus integral plus derivative controller (implicit type) output

Yn=Yn-1+ K \* (1 + Tv/dT) \* Xn- K \*(1 - dT/Tn + 2Tv/dT) \* Xn-1 + K \* (Tv/dT) \* Xn-2

calc2 = Param\_cpst->K\_C \* (1 - dT\_f32 \* Param\_cpst->Tnrec\_C + 2 \* t\_val) \* State\_

64 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 X\_f32,

float32 dT\_f32

*Service Name* Mfl\_PIDTyp1Calc

*Service ID [hex]* 0x3A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

This derives implementation:

calc1 = Param\_cpst->K\_C \* (1 + t\_val) \* X\_f32

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

**[SWS\_Mfl\_00093]** d

**[SWS\_Mfl\_00094]** d

**[SWS\_Mfl\_00095]** d

State\_cpst->Y1 = Output\_value

*Parameters (in)*

c

cpst->X1

c

c

*Syntax* void Mfl\_PIDTyp1Calc (

)

State\_cpst->X2 = State\_cpst->X1

*Service Name* Mfl\_PIDTyp1LimCalc

*Syntax* void Mfl\_PIDTyp1LimCalc (

)

State\_cpst->X1 = X\_f32

*Service ID [hex]* 0xC5 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

calc1 = Param\_cpst->K\_C \* (1 + t\_val) \* X\_f32

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

**[SWS\_Mfl\_00341]** d

*Parameters (in)*

c

cpst->X1

c

c

Current input value X\_f32 shall be stored to State\_cpst->X1.

1. 'PID' Controller - Type1 with limitation (Implicit type)

float32 X\_f32,

float32 dT\_f32

**[SWS\_Mfl\_00340] Definition of API function Mfl\_PIDTyp1LimCalc** d

[Mfl\\_StatePID\\_Type\\*](#page-33-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-34-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-34-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

value using differential equation

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral plus derivative controller (implicit type) output

Yn=Yn-1+ K \* (1 + Tv/dT) \* Xn- K \*(1 - dT/Tn + 2Tv/dT) \* Xn-1 + K \* (Tv/dT) \* Xn-2

calc2 = Param\_cpst->K\_C \* (1 - dT\_f32 \* Param\_cpst->Tnrec\_C + 2 \* t\_val) \* State\_

65 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**[SWS\_Mfl\_00342]** d

**[SWS\_Mfl\_00343]** d

**[SWS\_Mfl\_00344]** d

State\_cpst->X1 = X\_f32

c

c

c

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

**[SWS\_Mfl\_00096] Definition of API function Mfl\_PIDTyp2Calc** d

[Mfl\\_StatePID\\_Type\\*](#page-33-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-34-1) Param\_cpst,

dT\_f32 Sample Time

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure

5

66 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 X\_f32,

float32 dT\_f32

Current input value X\_f32 shall be stored to State\_cpst->X1.

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

*Service Name* Mfl\_PIDTyp2Calc

*Service ID [hex]* 0x3B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (in)*

*Syntax* void Mfl\_PIDTyp2Calc (

)

1. 'PID' Controller - Type2 (Explicit type)

4

*Description* This routine computes Proportional plus integral plus derivative controller (explicit type) output

Yn = Yn-1 + K \* (1 + dT/Tn+ Tv/dT) \* Xn- K \*(1 + 2Tv/dT) \* Xn-1+ K \* (Tv/dT) \* Xn-2

calc1 = Param\_cpst->K\_C \* (1 + dT\_f32 \* Param\_cpst->Tnrec\_C + t\_val) \* X\_f32

*Parameters (out)* State\_cpst Pointer to the internal state structure

value using differential equation

calc2 = Param\_cpst->K\_C \* (1 + 2 \* t\_val) \* State\_cpst->X1

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

Current input value X\_f32 shall be stored to State\_cpst->X1.

1. 'PID' Controller - Type2 with limitation (Explicit type)

67 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

*Return value* None

*Available via* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00097]** d

**[SWS\_Mfl\_00098]** d

**[SWS\_Mfl\_00099]** d

State\_cpst->X1 = X\_f32

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

c

c

c

c

**[SWS\_Mfl\_00345] Definition of API function Mfl\_PIDTyp2LimCalc** d

[Mfl\\_StatePID\\_Type\\*](#page-33-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-34-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-34-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

value using differential equation

calc2 = Param\_cpst->K\_C \* (1 + 2 \* t\_val) \* State\_cpst->X1

Limit output value with maximum and minimum controller limits.

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral plus derivative controller (explicit type) output

Yn = Yn-1 + K \* (1 + dT/Tn+ Tv/dT) \* Xn- K \*(1 + 2Tv/dT) \* Xn-1+ K \* (Tv/dT) \* Xn-2

calc1 = Param\_cpst->K\_C \* (1 + dT\_f32 \* Param\_cpst->Tnrec\_C + t\_val) \* X\_f32

68 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Service Name* Mfl\_PIDTyp2LimCalc

*Service ID [hex]* 0xC6 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00346]** d

**[SWS\_Mfl\_00347]** d

*Parameters (in)*

c

c

*Syntax* void Mfl\_PIDTyp2LimCalc (

)

float32 X\_f32,

float32 dT\_f32

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

69 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Current input value X\_f32 shall be stored to State\_cpst->X1.

This routine can be realised using inline function.c

**[SWS\_Mfl\_00348]** d

**[SWS\_Mfl\_00349]** d

State\_cpst->X1 = X\_f32

1. Set 'PID' State Value

c

c

**[SWS\_Mfl\_00100] Definition of API function Mfl\_PIDSetState** d

float32 X1\_f32, float32 X2\_f32, float32 Y1\_f32

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PID element.

[Mfl\\_StatePID\\_Type\\*](#page-33-2) State\_cpst,

X1\_f32 Initial value for input state X2\_f32 Initial value for input state

Y1\_f32 Initial value for output state

70 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Service Name* Mfl\_PIDSetState

*Service ID [hex]* 0x3C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

State\_cpst->X2 = X2\_f32

1. Set 'PID' Parameters

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

Initialisation of input state variable X2.

This routine can be realised using inline function.c

**[SWS\_Mfl\_00101]** d

**[SWS\_Mfl\_00102]** d

*Parameters (in)*

c

c

*Syntax* void Mfl\_PIDSetState (

)

**[SWS\_Mfl\_00103] Definition of API function Mfl\_PIDSetParam** d

float32 K\_f32, float32 Tv\_f32, float32 Tnrec\_f32

[Mfl\\_ParamPID\\_Type\\*](#page-34-1) Param\_cpst,

K\_f32 Amplification factor

Tnrec\_f32 Reciprocal follow-up timer

71 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Tv\_f32 Lead Time

*Parameters (out)* Param\_cpst Pointer to internal parameter structure

*Description* The routine sets the parameter structure of a PID element.

**[SWS\_Mfl\_00105]** dInitialisation of lead time state variable

Initialisation of reciprocal follow up time state variable

This routine can be realised using inline function.c

*Service Name* Mfl\_PIDSetParam

*Service ID [hex]* 0x3D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Initialisation of amplification factor.

Param\_cpst->K\_C = K\_f32c

Param\_cpst->Tv\_C = Tv\_f32

Param\_cpst->Tnrec\_C = Tnrec\_f32

**[SWS\_Mfl\_00104]** d

**[SWS\_Mfl\_00106]** d

1. Get 'PID' output

*Parameters (in)*

c

c

*Syntax* void Mfl\_PIDSetParam (

)

<span id="page-71-1"></span>**[SWS\_Mfl\_00107] Definition of API function Mfl\_PIDOut\_f32** d

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'PID' controllers output value.

*Return value* float32 Return 'PID' controller output value

<span id="page-71-2"></span>**[SWS\_Mfl\_00110] Definition of API function Mfl\_Abs\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Absolute value of operand.

equation.

*Description* Returns the absolute value of the argument (ValAbs), determined according to the following

72 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[const Mfl\\_StatePID\\_Type\\*](#page-33-2) State\_cpst

*Service Name* Mfl\_PIDOut\_f32

*Service ID [hex]* 0x3E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

<span id="page-71-0"></span>**8.5.5 Magnitude and Sign**

*Service Name* Mfl\_Abs\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00111]** d

*Syntax* float32 Mfl\_Abs\_f32 (

)

**[SWS\_Mfl\_00108]** d

c

c

c

*Syntax* float32 Mfl\_PIDOut\_f32 (

)

ValAbs = | ValValue |

*Service Name* Mfl\_Sign\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x41

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

ValSign = 1, ValValue > 0.0

ValSign = 0, ValValue == 0.0

ValSign = -1, ValValue < 0.0

**[SWS\_Mfl\_00113]** d

**[SWS\_Mfl\_00114]** d

**[SWS\_Mfl\_00115]** d

*Syntax* sint8 Mfl\_Sign\_f32 (

)

<span id="page-72-0"></span>**[SWS\_Mfl\_00112] Definition of API function Mfl\_Sign\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* sint8 Integer representing the sign of the operand.

*Description* Returns the sign of the argument (ValSign), determined according to the following equation.

73 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

c

c

c

c

c

<span id="page-73-0"></span>**8.5.6 Limiting**

*Service Name* Mfl\_Max\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*Service Name* Mfl\_Min\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00117]** d

c

c

c

*Syntax* float32 Mfl\_Max\_f32 (

)

<span id="page-73-1"></span>**[SWS\_Mfl\_00116] Definition of API function Mfl\_Max\_f32** d

float32 ValValue1, float32 ValValue2

*Parameters (in)* ValValue1 Floating-point operand.

following equation.

ValMax = ValValue1, ValValue1 ≥ ValValue2

ValMax = ValValue2, ValValue1 < ValValue2

*Syntax* float32 Mfl\_Min\_f32 (

)

*Return value* float32 Maximum value of two arguments.

<span id="page-73-2"></span>**[SWS\_Mfl\_00118] Definition of API function Mfl\_Min\_f32** d

float32 Value1, float32 Value2

*Parameters (in)* Value1 Floating-point operand.

following equation.

*Return value* float32 Minimum value of two arguments.

Value2 Floating-point operand.

*Description* Returns the value of the smaller of the two arguments (Min), determined according to the

74 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

ValValue2 Floating-point operand.

*Description* Returns the value of the larger of the two arguments (ValMax), determined according to the

**[SWS\_Mfl\_00119]** d

c

Min = Value1, Value1 ≤ Value2

Min = Value2, Value1 > Value2

*Service Name* Mfl\_RateLimiter\_f32

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00121]** d

Result = oldval + maxdif

Result = oldval - maxdif

Result = newval

*Parameters (in)*

c

else

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* float32 Mfl\_RateLimiter\_f32 (

*Return value* float32 Limited value.

if ( newval > oldval ) and (( newval - oldval ) > maxdif )

else if ( newval < oldval ) and (( oldval - newval ) > maxdif )

*Description* An increasing value and decreasing value is rate limited by maxdif

)

float32 newval, float32 oldval, float32 maxdif

<span id="page-74-0"></span>**[SWS\_Mfl\_00120] Definition of API function Mfl\_RateLimiter\_f32** d

newval Variable to be limited. oldval Previous value of newval.

75 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

maxdif Absolute maximum difference allowed between previous value (oldval) and the current value (newval).

<span id="page-75-1"></span>**[SWS\_Mfl\_00122] Definition of API function Mfl\_Limit\_f32** d

val Quantity to be bounded.

*Description* Returns the bounded value (newVal), determined according to the following equation.

lowLim Lower bound. lowLim shall not be strictly greater than upLim.

upLim Upper bound. upLim shall not be strictly lower than lowLim.

float32 val, float32 lowLim, float32 upLim

*Return value* float32 Limited value.

*Service Name* Mfl\_Limit\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

newVal = lowLim, val ≤ lowLim

newVal = upLim, val ≥ upLim

newVal = val, lowLim < val < upLim

<span id="page-75-0"></span>**8.5.7 Logarithms and Exponentials**

*Syntax* float32 Mfl\_Pow\_f32 (

)

*Service Name* Mfl\_Pow\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x50

*Parameters (inout)* None

<span id="page-75-2"></span>**[SWS\_Mfl\_00130] Definition of API function Mfl\_Pow\_f32** d

float32 ValBase, float32 ValExp

*Parameters (in)* ValBase Base to be raised to an exponent. Valid range:ValBase > 0.0 ValExp Exponent by which to raise the base.

5

76 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**[SWS\_Mfl\_00123]** d

*Parameters (in)*

c

c

*Syntax* float32 Mfl\_Limit\_f32 (

)

4

*Description* Returns the ValBase raised to ValExp power, determined according to the following equation.

If ValBase and ValExp are having maximum value of type float32, the return value will

77 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Return value* float32 ValBase raised to ValExp power.

If ValExp = 0, and ValBase = 0, ValResult = 1, ( 00 = 1)

If ValBase = 0 and ValExp <> 0, ValResult = 0, ( 0ValExp = 0)

*Parameters (out)* None

*Available via* Mfl.h

ValResult = ValBaseValExp

**[SWS\_Mfl\_00131]** d

**[SWS\_Mfl\_00132]** d

**[SWS\_Mfl\_00133]** d

be toward positive infinity.

c

c

c

c

<span id="page-77-0"></span>**[SWS\_Mfl\_00135] Definition of API function Mfl\_Sqrt\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Square root of ValValue

ValValue shall be passed as positive value. (ValValue ≥ 0)

<span id="page-77-1"></span>**[SWS\_Mfl\_00140] Definition of API function Mfl\_Exp\_f32** d

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 e raised to ValValue power

equation.

*Description* Returns the exponential of the operand (ValExp), determined according to the following

78 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

equation

*Description* Returns the square root of the operand (ValSqrt), determined according to the following

*Service Name* Mfl\_Sqrt\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x51

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00136]** d

ValSqrt = ValValue1/2

**[SWS\_Mfl\_00137]** d

*Service Name* Mfl\_Exp\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00141]** d

*Syntax* float32 Mfl\_Exp\_f32 (

)

c

c

c

c

*Syntax* float32 Mfl\_Sqrt\_f32 (

)

ValExp = eValValue

**[SWS\_Mfl\_00142]** d

Call the function with input value in the range [-24PI, +24PI]

79 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

c

c

<span id="page-79-1"></span>**[SWS\_Mfl\_00145] Definition of API function Mfl\_Log\_f32** d

float32 ValValue

*Return value* float32 Natural log of ValValue

<span id="page-79-2"></span>**[SWS\_Mfl\_00150] Definition of API function Mfl\_Sin\_f32** d

float32 value

*Parameters (in)* value angle in radians

*Return value* float32 result = sine ( value )

5

80 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

following equation.

*Parameters (in)* ValValue Floating-point operand. Valid range: ValValue > 0.0

*Description* Returns the natural (base-e) logarithm of the operand (ValLog), determined according to the

*Service Name* Mfl\_Log\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00146]** d

**[SWS\_Mfl\_00147]** d

<span id="page-79-0"></span>**8.5.8 Trigonometry**

*Service Name* Mfl\_Sin\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None

*Syntax* float32 Mfl\_Sin\_f32 (

)

ValValue shall be passed as > 0 value.

ValLog = loge(ValValue)

c

c

c

*Syntax* float32 Mfl\_Log\_f32 (

)

4

*Description* Calculates the sine of the argument.

Call the function with input value in the range [-24PI, +24PI]

<span id="page-80-0"></span>**[SWS\_Mfl\_00155] Definition of API function Mfl\_Cos\_f32** d

float32 value

*Parameters (in)* value angle in radians

*Description* Calculates the cosine of the argument.

*Return value* float32 result = cosine ( value )

Call the function with input value in the range [-24PI, +24PI]

81 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Available via* Mfl.h

Result: result = sine ( value )

*Service Name* Mfl\_Cos\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Result: result = cosine ( value )

**[SWS\_Mfl\_00156]** d

**[SWS\_Mfl\_00157]** d

*Syntax* float32 Mfl\_Cos\_f32 (

)

**[SWS\_Mfl\_00151]** d

**[SWS\_Mfl\_00152]** d

c

c

c

c

c

c

<span id="page-81-0"></span>**[SWS\_Mfl\_00160] Definition of API function Mfl\_Tan\_f32** d

float32 value

*Parameters (in)* value angle in radians

*Description* Calculates the tangent of the argument.

*Return value* float32 result = tangent( value )

Call the function with input value in the range [-24PI, +24PI]

82 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Service Name* Mfl\_Tan\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x57

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Result: result = tangent( value )

**[SWS\_Mfl\_00161]** d

**[SWS\_Mfl\_00163]** d

c

c

c

*Syntax* float32 Mfl\_Tan\_f32 (

)

<span id="page-82-0"></span>**[SWS\_Mfl\_00165] Definition of API function Mfl\_arcSin\_f32** d

*Parameters (in)* value The value whose arc sine is to be returned

*Return value* float32 The arc sine of the argument, in radians *Description* Returns the arc sine of an angle, in the range of -pi/2 through pi/2.

Note : "This routine (Mfl\_arcSin\_f32) is depreciated and will not be supported in future

5

83 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-82-1"></span>**[SWS\_Mfl\_00350] Definition of API function Mfl\_ArcSin\_f32** d

*Parameters (in)* value The value whose arc sine is to be returned

*Return value* float32 The arc sine of the argument, in radians

float32 value

float32 value

*Service Name* Mfl\_arcSin\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00167]** d

**[SWS\_Mfl\_00168]** d

Range of the value shall be [-1, +1]

Replacement routine : Mfl\_ArcSin\_f32"

*Syntax* float32 Mfl\_ArcSin\_f32 (

)

*Service Name* Mfl\_ArcSin\_f32

*Service ID [hex]* 0xBC *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

c

c

c

release

*Syntax* float32 Mfl\_arcSin\_f32 (

)

If the argument is zero, then the result is a zero.

4

*Description* Returns the arc sine of an angle, in the range of -pi/2 through pi/2.

<span id="page-83-0"></span>**[SWS\_Mfl\_00170] Definition of API function Mfl\_arcCos\_f32** d

*Parameters (in)* value The value whose arc cosine is to be returned

*Return value* float32 The arc cosine of the argument, in radians *Description* Returns the arc cosine of an angle, in the range of 0.0 through pi.

Note : "This routine (Mfl\_arcCos\_f32) is depreciated and will not be supported in future

84 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 value

If the argument is zero, then the result is a zero.

*Available via* Mfl.h

**[SWS\_Mfl\_00352]** d

**[SWS\_Mfl\_00353]** d

Range of the value shall be [-1, +1]

*Service Name* Mfl\_arcCos\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x59

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Range of the value shall be [-1, +1]

Replacement routine : Mfl\_ArcCos\_f32"

**[SWS\_Mfl\_00172]** d

*Syntax* float32 Mfl\_arcCos\_f32 (

)

c

c

c

c

c

release

<span id="page-84-1"></span>**[SWS\_Mfl\_00354] Definition of API function Mfl\_ArcCos\_f32** d

*Parameters (in)* value The value whose arc cosine is to be returned

*Return value* float32 The arc cosine of the argument, in radians *Description* Returns the arc cosine of an angle, in the range of 0.0 through pi.

<span id="page-84-0"></span>**[SWS\_Mfl\_00175] Definition of API function Mfl\_arcTan\_f32** d

*Parameters (in)* value The value whose arc tan is to be returned.

*Return value* float32 the arc tan of the argument, in radians *Description* Returns the arc tangent of an angle, in the range of -pi/2 through pi/2.

If the argument is zero, then the result is a zero with the same sign as the argument.

Note : "This routine (Mfl\_arcTan\_f32) is depreciated and will not be supported in future

85 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 value

float32 value

*Service Name* Mfl\_ArcCos\_f32

*Service ID [hex]* 0xBD *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Range of the value shall be [-1, +1]

*Service Name* Mfl\_arcTan\_f32

*Service ID [hex]* 0x5A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00177]** d

*Syntax* float32 Mfl\_arcTan\_f32 (

)

**[SWS\_Mfl\_00356]** d

c

c

c

c

release

*Syntax* float32 Mfl\_ArcCos\_f32 (

)

Replacement routine : Mfl\_ArcTan\_f32"

*Syntax* float32 Mfl\_ArcTan\_f32 (

)

*Service Name* Mfl\_ArcTan\_f32

*Service ID [hex]* 0xBE *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*Service Name* Mfl\_arcTan2\_f32

*Service ID [hex]* 0x5B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00182]** d

*Syntax* float32 Mfl\_arcTan2\_f32 (

)

*Parameters (in)* X1\_f32 Input value 1

**[SWS\_Mfl\_00359]** d

c

c

c

<span id="page-85-1"></span>**[SWS\_Mfl\_00357] Definition of API function Mfl\_ArcTan\_f32** d

*Parameters (in)* value The value whose arc tan is to be returned.

*Return value* float32 the arc tan of the argument, in radians *Description* Returns the arc tangent of an angle, in the range of -pi/2 through pi/2.

<span id="page-85-0"></span>**[SWS\_Mfl\_00180] Definition of API function Mfl\_arcTan2\_f32** d

X2\_f32 Input value 2

*Return value* float32 Returns arctan for inputs X1\_f32 & X2\_f32

86 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Description* Returns the arc tangent of an angle, in the range of [-pi to pi]

float32 X1\_f32, float32 X2\_f32

If the argument is zero, then the result is a zero with the same sign as the argument.

float32 value

If the argument is zero, then the result is a zero with the same sign as the argument.

Note : "This routine (Mfl\_arcTan2\_f32) is depreciated and will not be supported in

87 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-86-0"></span>**[SWS\_Mfl\_00360] Definition of API function Mfl\_ArcTan2\_f32** d

x x coordinate

*Return value* float32 Returns arctan for inputs y and x *Description* Returns the arc tangent of an angle, in the range of [-pi to pi]

c

c

c

**[SWS\_Mfl\_00183]** d

Z = X2\_f32 / X1\_f32

Result = Z / (1.0 + (0.28 \* Zˆ2))

Result = (pi / 2) - (Z / (Zˆ2 + 0.28))

Replacement routine : Mfl\_ArcTan2\_f32"

*Syntax* float32 Mfl\_ArcTan2\_f32 (

)

float32 y, float32 x

*Parameters (in)* y y coordinate

*Service Name* Mfl\_ArcTan2\_f32

*Service ID [hex]* 0xBF *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

If the x coordinate is zero, then check

**[SWS\_Mfl\_00362]** d

if(y > 0.0) then

if(y = 0.0) then

Return PI/2

if (Z > 1) Then

if (Z < 1) Then

future release

Return Zero

Return -PI/2

Z = y / x

Else

c

c

c

if(y < 0.0) then

**[SWS\_Mfl\_00363]** d

Result = Z / (1.0 + (0.28 \* Zˆ2))

Result = (pi / 2) - (Z / (Zˆ2 + 0.28))

if ( y < 0.0f ) Result = Result - PI;

*Service Name* Mfl\_Average\_f32\_f32

*Service ID [hex]* 0x61

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* float32 Mfl\_Average\_f32\_f32 (

*Parameters (in)* value1 Input value1

*Description* The routine returns average value.

)

float32 value1, float32 value2

*Return value* float32 Return value of the function

Result = (y < 0.0f) ? Result - PI : Result + PI

<span id="page-87-1"></span>**[SWS\_Mfl\_00190] Definition of API function Mfl\_Average\_f32\_f32** d

value2 Input value2

88 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

if (|Z| < 1) Then

if (x < 0.0f) Then

<span id="page-87-0"></span>**8.5.9 Average**

**[SWS\_Mfl\_00191]** d

<span id="page-88-0"></span>**8.5.10 Array Average**

*Service ID [hex]* 0x65

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00193]** d

<span id="page-88-1"></span>**8.5.11 Hypotenuse**

*Service Name* Mfl\_Hypot\_f32f32\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

c

c

Output = (Value1 + Value2 ) / 2

*Service Name* Mfl\_ArrayAverage\_f32\_f32

)

*Syntax* float32 Mfl\_ArrayAverage\_f32\_f32 (

uint32 Count

*Parameters (in)* Array Pointer to an array

*Description* The routine returns average value of an array.

Output = (Array[0] + Array[1]+\_ \_ Array[N-1] ) / N

*Syntax* float32 Mfl\_Hypot\_f32f32\_f32 (

)

float32 x\_value, float32 y\_value

*Return value* float32 Return value of the function

const float32\* Array,

<span id="page-88-2"></span>**[SWS\_Mfl\_00192] Definition of API function Mfl\_ArrayAverage\_f32\_f32** d

Count Number of array elements

<span id="page-88-3"></span>**[SWS\_Mfl\_00195] Definition of API function Mfl\_Hypot\_f32f32\_f32** d

5

89 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

4

In case of a change of the input value, the ramp output value follows the input value

Mfl\_ParamRamp\_Type and Mfl\_StateRamp\_Type are the data types for storing ramp parameters. Usage of Switch-Routine and Jump-Routine is optional based on the functionality requirement. Usage of Switch-Routine, Jump-Routine, Calc-Routine and Out-

90 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Method have the following precondition concerning the sequence of the calls.

y\_value Second argument Recommended input range [-24PI, +24PI]

*Parameters (in)* x\_value First argument Recommended input range: [-24PI, +24PI]

*Return value* float32 Return value of the function

Result = square\_root ( x\_value \* x\_value + y\_value \* y\_value)

*Description* This service computes the length of a vector

This service computes the length of a vector:

*Service ID [hex]* 0x70

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00196]** d

<span id="page-89-0"></span>**8.5.12 Ramp routines**

with a specified limited slope.

• [Mfl\\_RampCalcSwitch](#page-98-0)

• [Mfl\\_RampCalcJump](#page-95-1)

• [Mfl\\_RampOut\\_f32](#page-94-1)

Structure definition for function argument

• [Mfl\\_RampCalc](#page-90-1)

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-90-4"></span>**[SWS\_Mfl\_00200] Definition of datatype Mfl\_ParamRamp\_Type** d

*Comment* Positive slope for ramp in absolute value

*Comment* Negative slope for ramp in absolute value

*Type* float32

*Type* float32

<span id="page-90-5"></span>**[SWS\_Mfl\_00833] Definition of datatype Mfl\_StateRamp\_Type** d

*Comment* State of the ramp

*Comment* Ramp direction

*Comment* Position of switch

**[SWS\_Mfl\_00201] Definition of API function Mfl\_RampCalc** d

[Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpst, [const Mfl\\_ParamRamp\\_Type\\*](#page-90-3) Param\_cpcst,

5

91 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-90-1"></span>float32 X\_f32,

float32 dT\_f32

*Type* float32

*Type* sint8

*Type* sint8

*Name* Mfl\_ParamRamp\_Type

*Name* Mfl\_StateRamp\_Type

*Kind* Structure

*Available via* Mfl.h

<span id="page-90-0"></span>**8.5.12.1 Ramp routine**

*Service ID [hex]* 0x90

*Service Name* Mfl\_RampCalc

*Syntax* void Mfl\_RampCalc (

)

<span id="page-90-3"></span>SlopePos\_f32

SlopeNeg\_f32

*Description* Structure definition for Ramp routine

<span id="page-90-2"></span>State\_f32

Dir\_s8

Switch\_s8

*Description* Structure definition for Ramp routine

*Kind* Structure

*Available via* Mfl.h

*Elements*

c

c

*Elements*

4

X\_f32 Target value for the ramp to reach Param\_cpcst Pointer to parameter structure

*Description* The ramp output value increases or decreases a value with slope \* dT\_f32 depending if (State\_ cpst->State\_f32 > X\_f32) or (State\_cpst->State\_f32 < X\_f32).

If the ramp state State\_cpst->State\_f32 has reached or crossed the target value X\_ f32 while the direction of the ramp had been RISING/FALLING, then set State\_cpst-

State\_cpst->State\_f32 = State\_cpst->State\_f32 + (Param\_cpcst->SlopePos\_f32 \* dT\_

State\_cpst->State\_f32 = State\_cpst->State\_f32 - (Param\_cpcst->SlopeNeg\_f32 \* dT\_

Direction of the ramp is stored so that a change of the target can be recognized and

92 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

If ramp direction is rising then ramp increases a value with slope \* dT\_f32

If ramp direction is falling then ramp decreases a value with slope \* dT\_f32

the output will follow immediately to the new target value.

dT\_f32 Sample Time

*Parameters (inout)* State\_cpst Pointer to state structure

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00835]** d

>State\_f32 = X\_f32.

**[SWS\_Mfl\_00202]** d

**[SWS\_Mfl\_00203]** d

**[SWS\_Mfl\_00204]** d

if (State\_cpst->Dir\_s8 == RISING)

if (State\_cpst->Dir\_s8 == FALLING)

*Parameters (in)*

c

c

f32)

f32)

c

c

State\_cpst->Dir\_s8 states are: RISING, FALLING, END.

Comparison of State and Target decides ramp direction.

If(State\_cpst->State\_f32 > X\_f32) then State\_cpst->Dir\_s8 = FALLING

If(State\_cpst->State\_f32 < X\_f32) then State\_cpst->Dir\_s8 = RISING

If(State\_cpst->State\_f32 == X\_f32) then State\_cpst->Dir\_s8 = END

**[SWS\_Mfl\_00208] Definition of API function Mfl\_RampInitState** d

float32 Val\_f32

*Parameters (in)* Val\_f32 Initial value for state variable *Parameters (inout)* State\_cpst Pointer to the state structure

ramp direction states: RISING = 1, FALLING = -1, END = 0c

*Description* Initializes the state, direction and switch parameters for the ramp.

Ramp direction is initialised with END value. User has no possibility to change or

93 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpst,

c

c

c

**[SWS\_Mfl\_00205]** d

<span id="page-92-0"></span>**8.5.12.2 Ramp Initialisation**

*Service Name* Mfl\_RampInitState

*Service ID [hex]* 0x91

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00209]** d

modify ramp direction.

**[SWS\_Mfl\_00275]** d

For example:

State\_cpst->Dir\_s8 = END

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_RampInitState (

)

Initialisation of switch variable. User has no possibility to change or modify switch

Initialisation of state variable

**[SWS\_Mfl\_00276]** d

initialization value.

For example:

c

State\_cpst ->State\_f32 = Val\_f32

State\_cpst->Switch\_s8 = OFF

<span id="page-93-0"></span>**8.5.12.3 Ramp Set Slope**

*Service ID [hex]* 0x92

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00211]** d

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_RampSetParam

*Syntax* void Mfl\_RampSetParam (

)

Sets positive and negative ramp slopes.

Param\_cpst->SlopePos\_f32 = SlopePosVal\_f32

Param\_cpst->SlopeNeg\_f32 = SlopeNegVal\_f32

*Parameters (in)* SlopePosVal\_f32 Positive slope value

*Parameters (out)* Param\_cpst Pointer to parameter structure

switch states: TARGET\_A = 1, TARGET\_B = -1, OFF = 0c

**[SWS\_Mfl\_00210] Definition of API function Mfl\_RampSetParam** d

[Mfl\\_ParamRamp\\_Type\\*](#page-90-3) Param\_cpst, float32 SlopePosVal\_f32, float32 SlopeNegVal\_f32

SlopeNegVal\_f32 Negative slope value

*Description* Sets the slope parameter for the ramp provided by the structure Mfl\_ParamRamp\_Type.

94 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-94-0"></span>**8.5.12.4 Ramp Out routine**

*Service ID [hex]* 0x93

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00213]** d

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_RampOut\_f32

*Syntax* float32 Mfl\_RampOut\_f32 (

)

Return Value = State\_cpcst->State\_f32

<span id="page-94-2"></span>**[SWS\_Mfl\_00212] Definition of API function Mfl\_RampOut\_f32** d

*Parameters (in)* State\_cpcst Pointer to the state value

*Description* Returns the internal state of the ramp element.

*Return value* float32 Internal state of the ramp element

<span id="page-94-1"></span>[const Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpcst

95 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-95-0"></span>**8.5.12.5 Ramp Jump routine**

*Service Name* Mfl\_RampCalcJump

*Service ID [hex]* 0x94

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

State\_cpst->State\_f32 = X\_f32

State\_cpst->Dir\_s8 = END

should be kept.

**[SWS\_Mfl\_00215]** d

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_RampCalcJump (

)

**[SWS\_Mfl\_00214] Definition of API function Mfl\_RampCalcJump** d

[Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpst

*Description* This routine works in addition to main ramp function Mfl\_RampCalc to provide a faster adaption

If target value changes to a value contrary to current ramp direction and ramp has not reached its old target value then ramp state jumps to new target value immediately.

Otherwise the previous values of State\_cpst->Dir\_s8 and State\_cpst->State\_f32

96 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

to target value. If ramp is still rising (or falling) and target value is not reached, then input value of ramp jumps to a lower (or higher) value of current ramp state, ramp will jump to that value immediately. This functionality is helpful if input target value of ramp changes its direction often and significantly and ramp should reach target value faster than without that functionality. If the target is reached or the target does not change its direction, the standard behaviour of ramp

In general, this routine decides whether a jump has to be done or not, if there is a change in the target. After a call to this function, Mfl\_RampCalc function shall be called to execute the

<span id="page-95-1"></span>float32 X\_f32,

*Parameters (in)* X\_f32 Target value for ramp to jump *Parameters (inout)* State\_cpst Pointer to the state value

functionality is untouched.

standard ramp behaviour.

<span id="page-96-0"></span>**8.5.12.6 Ramp switch routine**

*Service ID [hex]* 0x95

*Parameters (out)* None

*Available via* Mfl.h

Switch decides target to select.

**[SWS\_Mfl\_00217]** d

**[SWS\_Mfl\_00218]** d

**[SWS\_Mfl\_00219]** d

if (State\_cpst->Dir\_s8 == RISING)

*Parameters (in)*

c

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_RampCalcSwitch\_f32

)

*Syntax* float32 Mfl\_RampCalcSwitch\_f32 (

float32 Xa\_f32, float32 Xb\_f32,

float32 dT\_f32

<span id="page-96-1"></span>**[SWS\_Mfl\_00216] Definition of API function Mfl\_RampCalcSwitch\_f32** d

[Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpst, [const Mfl\\_ParamRamp\\_Type\\*](#page-90-3) Param\_cpcst,

dT\_f32 Sample Time

*Description* This routine switches ramp between two target values based on the Switch value.

If ramp is active then ramp will change to reach selected target with defined slope.

97 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Parameters (inout)* State\_cpst Pointer to actual value of the ramp

*Return value* float32 Returns the actual state of the ramp

If (State\_cpst->Switch\_s8 == TARGET\_A), target = Xa\_f32

If (State\_cpst->Switch\_s8 == TARGET\_B), target = Xb\_f32

State\_cpst->Dir\_s8 holds direction information

Ramp direction status: RISING, FALLING, END

Xa\_f32 Target value for the ramp to reach if switch is in position 'A' Xb\_f32 Target value for the ramp to reach if switch is in position 'B' Param\_cpcst Pointer to the parameter structure which contains the positive and negative slope of the ramp

then State\_cpst->State\_f32 = State\_cpst->State\_f32 + (Param\_cpcst->SlopePos\_f32

then State\_cpst->State\_f32 = State\_cpst->State\_f32 - (Param\_cpcst->SlopeNeg\_f32 \*

Once ramp value reaches the selected target value, the ramp direction status is

If the ramp has reached its destination and no change of switch occurs, the output

Note : "This routine (Mfl\_RampCalcSwitch\_f32) is depreciated and will not be sup-

98 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

State\_cpst->State\_f32 = target value which is decided by State\_cpst->Switch\_s8.

\* dT\_f32)

dT\_f32)

**[SWS\_Mfl\_00220]** d

**[SWS\_Mfl\_00221]** d

**[SWS\_Mfl\_00222]** d

ported in future release.

State\_cpst->Dir\_s8 == END

value follows the actual target value.

If(State\_cpst->State\_f32 == target value)

Replacement routine : Mfl\_RampCalcSwitch "

Return\_value = Xa\_f32 (if State\_cpst->Switch\_s8 is TARGET\_A)

Return\_value = Xb\_f32 (if State\_cpst->Switch\_s8 is TARGET\_B)

Calculated ramp value shall be stored to State\_cpst->State\_f32 variable.

switched to END.

c

c

c

c

else if (State\_cpst->Dir\_s8 == FALLING)

else if (State\_cpst->Dir\_s8 == END)

<span id="page-98-1"></span>**[SWS\_Mfl\_00369] Definition of API function Mfl\_RampCalcSwitch** d

[Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpst

Switch Switch to decide target value

*Description* This routine switches between two target values for a ramp service based on a Switch

State\_cpst->Dir\_s8 shall be set to END to reset direction information in case of target

99 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Xa\_f32 Target value for the ramp to reach if switch is in position 'A' Xb\_f32 Target value for the ramp to reach if switch is in position 'B'

*Service Name* Mfl\_RampCalcSwitch

*Service ID [hex]* 0xCA *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00370]** d

Return value = Xa\_f32

Return value = Xb\_f32

**[SWS\_Mfl\_00371]** d

**[SWS\_Mfl\_00372]** d

*Parameters (in)*

c

c

switch.

c

*Syntax* float32 Mfl\_RampCalcSwitch (

parameter.

If Switch = TRUE, then Xa\_f32 is selected.

State\_cpst->Switch\_s8 is set to TARGET\_A

If Swtich = FALSE, then Xb\_f32 is selected.

State\_cpst->Switch\_s8 is set to TARGET\_B

State\_cpst->Dir\_s8 hold direction information

Parameter Switch decides which target value is selected.

)

<span id="page-98-0"></span>float32 Xa\_f32, float32 Xb\_f32, boolean Switch,

*Parameters (inout)* State\_cpst Pointer to StateRamp structure

*Return value* float32 Returns the selected target value

Mfl\_RampCalcSwitch has to be called before Mfl\_RampCalc routine

<span id="page-99-2"></span>**[SWS\_Mfl\_00223] Definition of API function Mfl\_RampGetSwitchPos** d

[const Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpst

Return value = TRUE if Switch position State\_cpst->Switch\_s8 = TARGET\_A

Return value = FALSE if Switch position State\_cpst->Switch\_s8 = TARGET\_B

<span id="page-99-3"></span>**[SWS\_Mfl\_00225] Definition of API function Mfl\_RampCheckActivity** d

[const Mfl\\_StateRamp\\_Type\\*](#page-90-2) State\_cpst

5

100 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Note: The function "Mfl\_RampGetSwitchPos" should be called only after calling the

<span id="page-99-0"></span>**8.5.12.7 Get Ramp Switch position**

*Service Name* Mfl\_RampGetSwitchPos

*Service ID [hex]* 0x96

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00224]** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* boolean Mfl\_RampGetSwitchPos (

*Parameters (in)* State\_cpst Pointer to the state structure

*Return value* boolean return value TRUE or FALSE *Description* Gets the current switch position of ramp switch function.

function "Mfl\_RampCalcSwitch" or "Mfl\_RampCalc".

*Syntax* boolean Mfl\_RampCheckActivity (

<span id="page-99-1"></span>**8.5.12.8 Check Ramp Activity**

*Service Name* Mfl\_RampCheckActivity

)

c

c

c

4

*Description* This routine checks the status of the ramp and returns a TRUE if the ramp is active, otherwise it

<span id="page-100-2"></span>**[SWS\_Mfl\_00236] Definition of API function Mfl\_HystCenterHalfDelta\_f32\_u8** d

*Parameters (in)* State\_cpst Pointer to the state structure

*Return value* boolean return value TRUE or FALSE

return value = TRUE, if Ramp is active (State\_cpst->Dir\_s8 != END)

return value = FALSE, if Ramp is inactive (State\_cpst->Dir\_s8 == END)

returns FALSE.

*Service ID [hex]* 0x97

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

<span id="page-100-0"></span>**8.5.13 Hysteresis routines**

*Service ID [hex]* 0xA0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

*Parameters (in)*

c

<span id="page-100-1"></span>**8.5.13.1 Hysteresis center half delta**

*Service Name* Mfl\_HystCenterHalfDelta\_f32\_u8

)

*Syntax* boolean Mfl\_HystCenterHalfDelta\_f32\_u8 ( float32 X, float32 center, float32 halfDelta, uint8\* State

*Parameters (inout)* State Pointer to state value

X Input value

*Description* Hysteresis with center and left and right side halfDelta switching point.

center Center of hysteresis range

halfDelta Half width of hysteresis range

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

101 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**[SWS\_Mfl\_00226]** d

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

Return value is TRUE if input is greater then center plus halfDelta switching point.

Return value is FALSE if input is less then center minus halfDelta switching point.

Return value is former state value if input is in the range of halfDelta around the center

<span id="page-101-1"></span>**[SWS\_Mfl\_00241] Definition of API function Mfl\_HystLeftRight\_f32\_u8** d

X Input value

Return value is TRUE if input is greater then right switching point.

Lsp Left switching point

Rsp Right switching point

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

102 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**[SWS\_Mfl\_00237]** d

**[SWS\_Mfl\_00238]** d

**[SWS\_Mfl\_00239]** d

<span id="page-101-0"></span>**8.5.13.2 Hysteresis left right**

*Service ID [hex]* 0xA3 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00242]** d

*Parameters (in)*

c

c

*Service Name* Mfl\_HystLeftRight\_f32\_u8

)

*Syntax* boolean Mfl\_HystLeftRight\_f32\_u8 ( float32 X, float32 Lsp, float32 Rsp, uint8\* State

*Parameters (inout)* State Pointer to state value

*Description* Hysteresis with left and right switching point.

switching point

c

c

c

**[SWS\_Mfl\_00243]** d

**[SWS\_Mfl\_00244]** d

c

c

Return value is FALSE if input is less then left switching point.

Return value is former state value if input is between left and right switching points

103 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-103-0"></span>**8.5.13.3 Hysteresis delta right**

*Service ID [hex]* 0xA5 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00247]** d

**[SWS\_Mfl\_00248]** d

**[SWS\_Mfl\_00249]** d

minus delta.

*Parameters (in)*

c

c

c

c

*Service Name* Mfl\_HystDeltaRight\_f32\_u8

)

*Syntax* boolean Mfl\_HystDeltaRight\_f32\_u8 ( float32 X, float32 Delta, float32 Rsp, uint8\* State

*Parameters (inout)* State Pointer to state value

<span id="page-103-1"></span>**[SWS\_Mfl\_00246] Definition of API function Mfl\_HystDeltaRight\_f32\_u8** d

X Input value

*Description* Hysteresis with right switching point and delta to left switching point

Return value is TRUE if input is greater then right switching point.

Return value is FALSE if input is less then right switching point minus delta.

Return value is former state value if input is between right switching points and right

104 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Delta Left switching point = rsp - delta

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

Rsp Right switching point

<span id="page-104-0"></span>**8.5.13.4 Hysteresis left delta**

*Service ID [hex]* 0xA7 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00252]** d

**[SWS\_Mfl\_00253]** d

**[SWS\_Mfl\_00254]** d

*Parameters (in)*

c

c

c

delta.

c

*Service Name* Mfl\_HystLeftDelta\_f32\_u8

)

*Syntax* boolean Mfl\_HystLeftDelta\_f32\_u8 ( float32 X, float32 Lsp, float32 Delta, uint8\* State

*Parameters (inout)* State Pointer to state value

<span id="page-104-1"></span>**[SWS\_Mfl\_00251] Definition of API function Mfl\_HystLeftDelta\_f32\_u8** d

X Input value

*Description* Hysteresis with left switching point and delta to right switching point.

Lsp Left switching point

Return value is TRUE if input is greater then left switching point plus delta.

Return value is FALSE if input is less then left switching point.

Delta Right switching point = lsp + delta

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

Return value is former state value if input is between left switching points and left plus

105 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-105-0"></span>**8.5.14 Mfl\_DeadTime**

*Service ID [hex]* 0xAA *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00257]** d

**[SWS\_Mfl\_00258]** d

Structure definition for function argument

*Name* Mfl\_DeadTimeParam\_Type

<span id="page-105-1"></span>dsintStatic

*Type* float32

*Kind* Structure

in case high delay time.

*Parameters (in)*

c

c

c

*Elements*

*Service Name* Mfl\_DeadTime\_f32\_f32

)

*Syntax* float32 Mfl\_DeadTime\_f32\_f32 ( float32 X,

> float32 DelayTime, float32 StepTime,

<span id="page-105-2"></span>**[SWS\_Mfl\_00256] Definition of API function Mfl\_DeadTime\_f32\_f32** d

[Mfl\\_DeadTimeParam\\_Type\\*](#page-105-1) Param

X Input value

StepTime Sample time

Buffer size shall be configured as per the delay time range requirement.

<span id="page-105-3"></span>**[SWS\_Mfl\_00259] Definition of datatype Mfl\_DeadTimeParam\_Type** d

*Comment* Time since the last pack was written 5

106 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Description* This routine returns input value with specified delay time.

DelayTime Time to be delayed

*Parameters (inout)* Param Pointer to parameter structure of type Mfl\_DeadTimeParam\_Type

*Return value* float32 Returns the actual state of the dead time element as sint16 value

Buffer data stores input samples hence reproduced output signal will reduce samples

4

"Note: This routine (Mfl\_DeadTime\_f32\_f32) is depreciated and will not be supported

*Comment* Pointer to actual buffer position

*Comment* Pointer to begin of buffer

*Comment* Pointer to end of buffer

<span id="page-106-2"></span>**[SWS\_Mfl\_00260] Definition of API function Mfl\_Debounce\_u8\_u8** d

[Mfl\\_DebounceState\\_Type\\*](#page-108-1) State, [const Mfl\\_DebounceParam\\_Type\\*](#page-107-0) Param,

X Input value

dT Sample Time *Parameters (inout)* State Pointer to structure for debouncing state variables

*Description* This routine debounces a digital input signal and returns the state of the signal as a boolean

107 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Return value* boolean Returns the debounced input value

Param Pointer to state structure of type Mfl\_DebounceState\_Type

\*lszStatic

\*dtbufBegStatic

\*dtbufEndStatic

*Description* Structure definition for Dead Time routine

*Available via* Mfl.h

<span id="page-106-0"></span>**8.5.15 Debounce routines**

*Service Name* Mfl\_Debounce\_u8\_u8

*Syntax* boolean Mfl\_Debounce\_u8\_u8 (

)

value.

boolean X,

float32 dT

<span id="page-106-1"></span>**8.5.15.1 Mfl\_Debounce**

*Service ID [hex]* 0xB0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00261]** d

*Parameters (in)*

c

in future release."

c

*Type* float32

*Type* float32

*Type* float32

If(X != State->XOld) then check start debouncing.

If transition is from Low to High, then use Param->TimeLowHigh as debouncing time

State->Timer is incremented with sample time for debouncing input signal.

where TimePeriod = Param->TimeLowHigh or Param->TimeHighLow

Old value shall be returned as a output value. Current input is stored to old state.

<span id="page-107-1"></span>**[SWS\_Mfl\_00265] Definition of datatype Mfl\_DebounceParam\_Type** d

*Comment* Time for a High to Low transition, given in 10ms steps

*Comment* Time for a Low to High transition, given in 10ms steps

5

108 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Once reached to the set period, old state is updated with X.

State->XOld = X, and stop the timer, State->Timer = 0

c

c

c

c

*Elements*

**[SWS\_Mfl\_00262]** d

**[SWS\_Mfl\_00263]** d

State->Timer += dT;

**[SWS\_Mfl\_00264]** d

State->XOld = X

Return value = State->XOld

*Kind* Structure

Structure definition for function argument

*Name* Mfl\_DebounceParam\_Type

<span id="page-107-0"></span>TimeHighLow

TimeLowHigh

*Type* float32

*Type* float32

If(State ->Timer ≥ TimePeriod)

otherwise use Param->TimeHighLow

4

<span id="page-108-2"></span>**[SWS\_Mfl\_00834] Definition of datatype Mfl\_DebounceState\_Type** d

*Comment* Old input value from last call

*Comment* Timer for internal state

**[SWS\_Mfl\_00266] Definition of API function Mfl\_DebounceInit** d

[Mfl\\_DebounceState\\_Type\\*](#page-108-1) State,

*Parameters (out)* State Pointer to structure for debouncing state variables

109 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Type* boolean

*Type* float32

*Description* Structure definition for Debouncing state variables

*Description* Structure definition for Debouncing parameters

*Available via* Mfl.h

*Kind* Structure

*Available via* Mfl.h

<span id="page-108-0"></span>**8.5.15.2 Mfl\_DebounceInit**

*Service Name* Mfl\_DebounceInit

*Service ID [hex]* 0xB1 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00267]** d

State->Timer = 0

*Syntax* void Mfl\_DebounceInit (

)

boolean X

*Description* This routine call shall stop the debouncing timer.

*Parameters (in)* X Initial value for the input state

*Name* Mfl\_DebounceState\_Type

<span id="page-108-1"></span>XOld

Timer

c

c

c

c

*Elements*

**[SWS\_Mfl\_00268]** d

State->XOld = X

c

Sets the input state to the given init value.

<span id="page-109-0"></span>**8.5.15.3 Mfl\_DebounceSetParam**

*Service Name* Mfl\_DebounceSetparam

*Service ID [hex]* 0xB2 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Param-> TimeHighLow = THighLow

Param-> TimeLowHigh = TLowHigh

**[SWS\_Mfl\_00270]** d

in future release

c

c

*Syntax* void Mfl\_DebounceSetparam (

debouncing.

Replacement routine : Mfl\_DebounceSetParam "

)

**[SWS\_Mfl\_00269] Definition of API function Mfl\_DebounceSetparam** d

[Mfl\\_DebounceParam\\_Type\\*](#page-107-0) Param,

*Parameters (in)* THighLow Value for TimeHighLow of Mfl\_DebounceParam\_Type

*Parameters (out)* Param Pointer to state structure of type Mfl\_DebounceParam\_Type

*Description* This routine sets timing parameters, time for high to low transition and time for low to high for

Note : "This routine (Mfl\_DebounceSetparam) is depreciated and will not be supported

110 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

TLowHigh Value for TimeLowHigh of Mfl\_DebounceParam\_Type

float32 THighLow, float32 TLowHigh

**[SWS\_Mfl\_00365] Definition of API function Mfl\_DebounceSetParam** d

[Mfl\\_DebounceParam\\_Type\\*](#page-107-0) Param,

*Parameters (in)* THighLow Value for TimeHighLow of Mfl\_DebounceParam\_Type

**[SWS\_Mfl\_00271] Definition of API function Mfl\_SortAscend\_f32** d

*Description* The sorting algorithm modifies the given input array in ascending order & returns sorted array

5

111 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32\* Array, uint16 Num

*Parameters (in)* Num Size of an data array *Parameters (inout)* Array Pointer to an data array

result via pointer

*Parameters (out)* Param Pointer to state structure of type Mfl\_DebounceParam\_Type

*Description* This routine sets timing parameters, time for high to low transition and time for low to high for

TLowHigh Value for TimeLowHigh of Mfl\_DebounceParam\_Type

float32 THighLow, float32 TLowHigh

*Service Name* Mfl\_DebounceSetParam

*Service ID [hex]* 0xC8 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Param-> TimeHighLow = THighLow

Param-> TimeLowHigh = TLowHigh

<span id="page-110-0"></span>**8.5.16 Ascending Sort Routine**

*Service Name* Mfl\_SortAscend\_f32

*Service ID [hex]* 0xB5 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Syntax* void Mfl\_SortAscend\_f32 (

)

**[SWS\_Mfl\_00366]** d

c

c

*Syntax* void Mfl\_DebounceSetParam (

debouncing.

)

4

Input array : float32 Array [5] = {-42.0, -10.0, 88.0, 8.0, 15.0};

Result : Array will be sorted to [-42.0, -10.0, 8.0, 15.0, 88.0]

float32\* Array, uint16 Num

*Parameters (in)* Num Size of an data array *Parameters (inout)* Array Pointer to an data array

result via pointer

Input array : float32 Array [5] = {-42.0, -10.0, 88.0, 8.0, 15.0};

Result : Array will be sorted to [88.0, 15.0, 8.0, -10.0, -42.0]

**[SWS\_Mfl\_00273] Definition of API function Mfl\_SortDescend\_f32** d

*Description* The sorting algorithm modifies the given input array in descending order & returns sorted array

112 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Available via* Mfl.h

Example for signed array:

<span id="page-111-0"></span>**8.5.17 Descending Sort Routine**

*Service Name* Mfl\_SortDescend\_f32

*Service ID [hex]* 0xBA *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

Example for signed array:

c

*Syntax* void Mfl\_SortDescend\_f32 (

)

c

<span id="page-112-0"></span>**8.5.18 Median sort routine**

*Service ID [hex]* 0xBB *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

c

For example:

For example:

For example:

**[SWS\_Mfl\_00287]** d

**[SWS\_Mfl\_00288]** d

*Service Name* Mfl\_MedianSort\_f32\_f32

)

*Syntax* float32 Mfl\_MedianSort\_f32\_f32 (

uint8 N

*Parameters (in)* N Size of an array *Parameters (inout)* Array Pointer to an array

variable.

Input array [5] = [42.0, 10.0, 88.0, 8.0, 15.0]

Sorted array[5] = [8.0, 10.0, 15.0, 42.0, 88.0]

Sorted\_array[4] = [8.0, 10.0, 15.0, 42.0]

Return\_Value = Sorted\_array [N/2] = 15

Sorted\_array[5] = [8.0, 10.0, 15.0, 42.0, 88.0]

Result = (15.0 + 10.0) / 2.0 = 12.5c

float32\* Array,

*Return value* float32 Return value of the function

Returns the median value of sorted array in case of N is even.

Returns the median value of sorted array in case of N is odd.

113 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Result = (Sorted\_array[N/2] + Sorted\_array[(N/2) - 1] ) / 2

have sorted values after this routine call.

<span id="page-112-1"></span>**[SWS\_Mfl\_00285] Definition of API function Mfl\_MedianSort\_f32\_f32** d

*Description* This routine sorts values of an array in ascending order. Input array passed by the pointer shall

If N is set incorrectly there is a security risk of buffer overrun. Memory corruption is possible, if parameter N is greater than the array size. Therefore N is recommended to be a constant, not a

Result = 15.0c

c

d

c

c

**[SWS\_Mfl\_00289]** d

be a constant, not a variable.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Function ID and prototypes

**[SWS\_Mfl\_00838]** d

In above calculation, N/2 shall be rounded off towards 0.

*Service Name* Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32

) *Service ID [hex]* 0xD1 to 0xD6, 0xD9 to 0xDA

*Syntax* float32 Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32 ( <InType> ValInteger

*Parameters (in)* ValInteger Integer value to be converted

*Return value* float32 Returns the float value *Description* Returns the Float value for the corresponding Integer input.

**[SWS\_Mfl\_00837]** dThe result shall be round ties to even.c

Function ID[hex] Function prototype

0xD1 float32 Mfl\_IntToFloatCvrt\_u8\_f32(uint8) 0xD2 float32 Mfl\_IntToFloatCvrt\_s8\_f32(sint8) 0xD3 float32 Mfl\_IntToFloatCvrt\_u16\_f32(uint16) 0xD4 float32 Mfl\_IntToFloatCvrt\_s16\_f32(sint16) 0xD5 float32 Mfl\_IntToFloatCvrt\_u32\_f32(uint32) 0xD6 float32 Mfl\_IntToFloatCvrt\_s32\_f32(sint32) 0xD9 float32 Mfl\_IntToFloatCvrt\_u64\_f32(uint64) 0xDA float32 Mfl\_IntToFloatCvrt\_s64\_f32(sint64)

114 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

If N is set incorrectly there is a security risk of buffer overrun. Memory corruption is possible, if parameter N is greater than the array size. Therefore N is recommended to

<span id="page-113-0"></span>**[SWS\_Mfl\_00836] Definition of API function Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32**

**[SWS\_Mfl\_00839] Definition of API function Mfl** d

float32 ValFloat

*Return value* <OutType> Returns the integer value

*Parameters (in)* ValFloat Floating-point value to be converted

*Description* Returns the Integer value for the corresponding floating point input.

The return value shall be saturated to the return type boundary values in the event of

If the input is +/- Infinity, then the output shall be limited to target type boundaries

115 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

If the input is NaN, then the output of the conversion shall be zero.

*Service Name* Mfl

*Syntax* <OutType> Mfl (

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00840]** d

overflow or underflow.

**[SWS\_Mfl\_00841]** d

**[SWS\_Mfl\_00843]** d

**[SWS\_Mfl\_00848]** d

(max/min) after the conversion.

The result shall be rounded toward zero.

c

c

c

c

c

) *Service ID [hex]* 0xCB to 0xD0, 0xD7 to 0xD8

**[SWS\_Mfl\_00842]** d

c

Function ID[hex] Function prototype

0xCB uint8 Mfl\_FloatToIntCvrt\_f32\_u8(float32) 0xCC sint8 Mfl\_FloatToIntCvrt\_f32\_s8(float32) 0xCD uint16 Mfl\_FloatToIntCvrt\_f32\_u16(float32) 0xCE sint16 Mfl\_FloatToIntCvrt\_f32\_s16(float32) 0xCF uint32 Mfl\_FloatToIntCvrt\_f32\_u32(float32) 0xD0 sint32 Mfl\_FloatToIntCvrt\_f32\_s32(float32) 0xD7 uint64 Mfl\_FloatToIntCvrt\_f32\_u64(float32) 0xD8 sint64 Mfl\_FloatToIntCvrt\_f32\_s64(float32)

116 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-116-0"></span>**[SWS\_Mfl\_00850] Definition of API function Mfl\_Mod\_f32** d

y\_f32 divisor

*Return value* [Mfl\\_Mod\\_St\\_Type](#page-22-1) Returns status of modulus operation

[E\\_SUCCESS](#page-22-2): Division success E\_DIVBYZERO: Divide by Zero [E\\_INVALID](#page-22-3): Invalid Operation

the result has the same sign as x\_f32 and magnitude less than the magnitude of y\_f32.

*Description* This routine returns the value x\_f32 - (n\*y\_f32), for some integer n such that, if y\_f32 is nonzero,

\*Result = x\_f32 % y\_f32 and the sign of result shall be same as sign of divdend.

return as the result and the sign of result shall be same as that of the dividend.

- If the dividend is +/-0 and the divisor is finite number then the result shall be +/-0.

- If the dividend is finite number and divisor is +/-Infinity then the dividend shall be

Returns E\_INVALID, if there is an invalid operation and the result of the operation shall

117 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

float32 x\_f32, float32 y\_f32, float32\* Result

*Syntax* [Mfl\\_Mod\\_St\\_Type](#page-22-1) Mfl\_Mod\_f32 (

*Parameters (in)* x\_f32 dividend

*Parameters (out)* Result Pointer to the Result

Returns E\_SUCCESS, in case of the following scenarios,

The operations considered as invalid in the following scenarios:

if the dividend and divisor is finite then,

)

*Service Name* Mfl\_Mod\_f32

*Service ID [hex]* 0x100 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via*

**[SWS\_Mfl\_00851]** d

**[SWS\_Mfl\_00852]** d

be NaN (not a number).

- If the divisor is zero

- If dividend is +/- infinity

- If dividend or divisor is NaN

c

c

118 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

- mod(0, 0) or mod(+/∞, +/∞)

c

<span id="page-118-0"></span>**[SWS\_Mfl\_00844] Definition of API function Mfl\_DivLim\_f32** d

X\_f32 X\_f32 Dividend Y\_f32 Y\_f32 Divisor

*Description* Divides X\_f32 by Y\_f32 and limits the result within min\_f32 and max\_f32 value.

min\_f32 min\_f32 minimum limit, min\_f32 shall not be strictly greater than

max\_f32 max\_f32 maximum limit, max\_f32 shall not be strictly lower than

[E\\_SUCCESS](#page-22-5): Division success [E\\_DIVBYZERO](#page-22-6): Divide by Zero [E\\_INVALID](#page-22-7): Invalid Operation

max\_f32

min\_f32

Returns E\_SUCCESS, in case of the following scenarios,if the dividend and divisor are finite then,Result = X\_f32 / Y\_f32 and the sign of result is the exclusive OR of the

If the dividend is +/-Infinity and the divisor is finite number then the result shall be saturated to max/min based on the sign of the result which is the exclusive OR of the

If the divisor is Infinity and dividend is finite number then the result shall be zero and

119 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

the sign of result is the exclusive OR of the operands' signs.

float32 X\_f32, float32 Y\_f32, float32 min\_f32, float32 max\_f32, float32\* Result

*Parameters (out)* Result Result Pointer to the Result *Return value* [MfL\\_Div\\_st](#page-22-4) Returns status of division

*Service Name* Mfl\_DivLim\_f32

*Service ID [hex]* 0xDC *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00845]** d

IF(\*Result > max\_f32)

ELSE IF(\*Result < min\_f32)

\*Result = max\_f32

\*Result = min\_f32

operands' signs.

**[SWS\_Mfl\_00846]** d

c

operands' signs.

*Parameters (in)*

c

*Syntax* [MfL\\_Div\\_st](#page-22-4) Mfl\_DivLim\_f32 (

)

Returns E\_INVALID, if there is an invalid operation and the result of the IEEE754 divi-

According to IEEE 754 the results of 0/0 and (+/- ∞)/(+/- ∞) are invalid. In these cases

Returns E\_DIVBYZERO, if the divisor is zero and the dividend is a finite non-zero number, the result shall be max/min based on the sign of the result which is the exclusive

<span id="page-119-1"></span>**[SWS\_Mfl\_91000] Definition of API function Mfl\_Bitpat\_f32\_u32** d

*Parameters (in)* Value Floating-point value to be represented

*Description* Return the bit representation of the single point precision float value

*Return value* uint32 Bit representation of the single precision floating point value

120 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

sion operation is NaN (not a number).

c

c

c

**[SWS\_Mfl\_00847]** d

<span id="page-119-0"></span>**8.5.19 Bit pattern**

OR of the operands' signs.

*Service Name* Mfl\_Bitpat\_f32\_u32

*Service ID [hex]* 0x101 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*Syntax* uint32 Mfl\_Bitpat\_f32\_u32 (

)

float32 Value

the function result shall remain at its initial value.

<span id="page-120-0"></span>**8.5.20 Fast inverse square root**

*Service Name* Mfl\_RSqrt\_f32

*Service ID [hex]* 0x104 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

<span id="page-120-1"></span>**[SWS\_Mfl\_00854]**

*Syntax* float32 Mfl\_RSqrt\_f32 (

)

always within +/- 1 % of the accurate result.

ware using the Newton-Raphson iterative method.c

d

c

d

<span id="page-120-2"></span>**[SWS\_Mfl\_91001] Definition of API function Mfl\_RSqrt\_f32**

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Description* Fast reciprocal square root of the operand (ValSqrt)

*Return value* float32 Reciprocal square root of ValValue

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-5) [SRS\\_LIBS\\_00011](#page-16-6)

Calculate an approximation of the reciprocal of the square root of ValValue (1/sqrt(ValValue)). The accuracy of the result is no less than 6.75 bits, and therefore

This instruction can be used to implement a floating-point square root function in soft-

121 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-5) [SRS\\_LIBS\\_00011](#page-16-6)

<span id="page-121-0"></span>**8.5.21 Trigonometric routines**

*Service Name* Mfl\_Cos\_s32\_f32

*Service ID [hex]* 0x102 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

which is the same as:

*Service Name* Mfl\_Sin\_s32\_f32

*Service ID [hex]* 0x103 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Description* Fast sine calculation

*Syntax* float32 Mfl\_Sin\_s32\_f32 (

)

*Syntax* float32 Mfl\_Cos\_s32\_f32 (

)

*Description* Fast cosine calculation

d

c

d

<span id="page-121-1"></span>**[SWS\_Mfl\_91003] Definition of API function Mfl\_Cos\_s32\_f32**

sint32 x\_value

Algorithm hint (no requirement) for x\_value [-PI/2...PI/2]:

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-5) [SRS\\_LIBS\\_00011](#page-16-6)

*Parameters (in)* x\_value Physical range: [-PI, PI[ Resolution: 2\*PI/(232)

*Return value* float32 result = cosine ( x\_value ), range: [-1.0 ... 1.0]

Mfl\_Cos\_s32\_f32 ( x\_value ) = c1 + c2 \* x\_valueˆ 2 + c3 \* x\_valueˆ 4

Mfl\_Cos\_s32\_f32 ( x\_value ) = c1 + x\_valueˆ 2 \* ( c2 + c3 \* x\_valueˆ 2 )

*Upstream requirements:* [SRS\\_LIBS\\_00005,](#page-16-0) [SRS\\_LIBS\\_00009,](#page-16-5) [SRS\\_LIBS\\_00011](#page-16-6)

*Parameters (in)* x\_value Physical range: [-PI, PI[ Resolution: 2\*PI/(232)

*Return value* float32 result = sine ( x\_value ), range: [-1.0 ... 1.0]

5

122 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-121-2"></span>**[SWS\_Mfl\_91004] Definition of API function Mfl\_Sin\_s32\_f32**

sint32 x\_value

4

Mfl\_Sin\_s32\_f32(x\_value) = Mfl\_Cos\_s32\_f32(1073741824 (physical: pi/2) - x\_value)

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-15-9) [SRS\\_BSW\\_00003,](#page-15-10) [SRS\\_BSW\\_00318,](#page-15-11) [SRS\\_BSW\\_-](#page-15-12)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

123 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

Format according [BSW00321]

<span id="page-122-3"></span>**[SWS\_Mfl\_00815] Definition of API function Mfl\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

[00321](#page-15-12)

*Description* Returns the version information of this library.

The version information of a BSW module generally contains:

• Vendor specific version numbers (SRS\_BSW\_00407).

*Syntax* void Mfl\_GetVersionInfo (

)

*Available via* Mfl.h

<span id="page-122-1"></span>**8.7 Version API**

<span id="page-122-2"></span>**8.7.1 Mfl\_GetVersionInfo**

*Service Name* Mfl\_GetVersionInfo

*Service ID [hex]* 0xff

*Return value* None

*Available via* Mfl.h

• Module Id

• Vendor Id

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

Algorithm hint (no requirement):

<span id="page-122-0"></span>**8.6 Examples of use of functions**

c

None

d

c

<span id="page-123-6"></span>**[SWS\_Mfl\_00816]**

None

None

None

None

None

<span id="page-123-0"></span>**8.8 Callback notifications**

<span id="page-123-1"></span>**8.9 Scheduled functions**

<span id="page-123-2"></span>**8.10 Expected interfaces**

<span id="page-123-3"></span>**8.10.1 Mandatory interfaces**

<span id="page-123-4"></span>**8.10.2 Optional interfaces**

<span id="page-123-5"></span>**8.10.3 Configurable interfaces**

The Mfl library does not have scheduled functions.

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-15-9) [SRS\\_BSW\\_00411](#page-15-13)

dIf source code for caller and callee of Mfl\_GetVersionInfo is available, the Mfl library should realize Mfl\_GetVersionInfo as a macro defined in the module's header file.c

124 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

125 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-124-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-125-0"></span>**10 Configuration specification**

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-15-14) [SRS\\_BSW\\_00374,](#page-15-15) [SRS\\_BSW\\_00379](#page-15-16)

Additional module-specific published parameters are listed below if applicable.

dThe standardized common published parameters as required by [\[SRS\\_BSW\\_00402\]](#page-15-14) in the General Requirements on Basic Software Modules [REF] shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic

dThe Mfl library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error shall not be

However, a library vendor is allowed to add specific configuration options concerning

126 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

library implementation, e.g. for resources consumption optimization.

<span id="page-125-1"></span>**10.1 Published Information**

<span id="page-125-3"></span>**[SWS\_Mfl\_00814]**

<span id="page-125-4"></span>**[SWS\_Mfl\_00818]**

configurable.c

Software Modules [REF].c

<span id="page-125-2"></span>**10.2 Configuration option**

*Upstream requirements:* [SRS\\_LIBS\\_00001](#page-15-17)

<span id="page-126-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

127 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

*Upstream requirements:* [SRS\\_BSW\\_00448](#page-15-18)

<span id="page-126-1"></span>**[SWS\_Mfl\_00822]**

<span id="page-127-0"></span>**B Change history of AUTOSAR traceable items**

appear as hyperlinks in the document.

**Number Heading**

none

none

**TOSAR Release R24-11**

<span id="page-127-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-127-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-127-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**TOSAR Release R23-11**

**Number Heading**

<span id="page-127-6"></span>**B.2.1 Added Specification Items in R23-11**

[\[SWS\\_Mfl\\_00850\]](#page-116-0) Definition of API function Mfl\_Mod\_f32 [\[SWS\\_Mfl\\_91002\]](#page-22-8) Definition of datatype Mfl\_Mod\_St\_Type

[\[SWS\\_Mfl\\_91005\]](#page-22-9) Definition of datatype MfL\_Div\_st

[\[SWS\\_Mfl\\_91006\]](#page-21-3) Definition of imported datatypes of module Mfl [\[SWS\\_Mfl\\_91007\]](#page-36-1) Definition of API function Mfl\_PT1Typ1Calc

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-127-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Added Specification Items in R24-11**

<span id="page-127-5"></span>**B.2 Traceable item history of this document according to AU-**

**Table B.2: Added Specification Items in R23-11**

128 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

<span id="page-128-0"></span>**B.2.2 Changed Specification Items in R23-11**

[\[SWS\\_Mfl\\_00010\]](#page-25-1) Definition of API function Mfl\_Cvrt\_<InTypeMn>\_f32

[\[SWS\\_Mfl\\_00053\]](#page-46-0) Definition of API function Mfl\_DT1Typ1Out\_f32

[\[SWS\\_Mfl\\_00120\]](#page-74-0) Definition of API function Mfl\_RateLimiter\_f32

5

129 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[\[SWS\\_Mfl\\_00122\]](#page-75-1) Definition of API function Mfl\_Limit\_f32 [\[SWS\\_Mfl\\_00130\]](#page-75-2) Definition of API function Mfl\_Pow\_f32 [\[SWS\\_Mfl\\_00135\]](#page-77-0) Definition of API function Mfl\_Sqrt\_f32 [\[SWS\\_Mfl\\_00140\]](#page-77-1) Definition of API function Mfl\_Exp\_f32 [\[SWS\\_Mfl\\_00145\]](#page-79-1) Definition of API function Mfl\_Log\_f32 [\[SWS\\_Mfl\\_00150\]](#page-79-2) Definition of API function Mfl\_Sin\_f32 [\[SWS\\_Mfl\\_00155\]](#page-80-0) Definition of API function Mfl\_Cos\_f32 [\[SWS\\_Mfl\\_00160\]](#page-81-0) Definition of API function Mfl\_Tan\_f32 [\[SWS\\_Mfl\\_00165\]](#page-82-0) Definition of API function Mfl\_arcSin\_f32 [\[SWS\\_Mfl\\_00170\]](#page-83-0) Definition of API function Mfl\_arcCos\_f32 [\[SWS\\_Mfl\\_00175\]](#page-84-0) Definition of API function Mfl\_arcTan\_f32 [\[SWS\\_Mfl\\_00180\]](#page-85-0) Definition of API function Mfl\_arcTan2\_f32 [\[SWS\\_Mfl\\_00190\]](#page-87-1) Definition of API function Mfl\_Average\_f32\_f32 [\[SWS\\_Mfl\\_00192\]](#page-88-2) Definition of API function Mfl\_ArrayAverage\_f32\_f32 [\[SWS\\_Mfl\\_00195\]](#page-88-3) Definition of API function Mfl\_Hypot\_f32f32\_f32 [\[SWS\\_Mfl\\_00200\]](#page-90-4) Definition of datatype Mfl\_ParamRamp\_Type

[\[SWS\\_Mfl\\_00066\]](#page-49-0) Definition of API function Mfl\_PDOut\_f32 [\[SWS\\_Mfl\\_00074\]](#page-55-1) Definition of API function Mfl\_IOut\_f32 [\[SWS\\_Mfl\\_00090\]](#page-62-1) Definition of API function Mfl\_PIOut\_f32 [\[SWS\\_Mfl\\_00107\]](#page-71-1) Definition of API function Mfl\_PIDOut\_f32 [\[SWS\\_Mfl\\_00110\]](#page-71-2) Definition of API function Mfl\_Abs\_f32 [\[SWS\\_Mfl\\_00112\]](#page-72-0) Definition of API function Mfl\_Sign\_f32 [\[SWS\\_Mfl\\_00116\]](#page-73-1) Definition of API function Mfl\_Max\_f32 [\[SWS\\_Mfl\\_00118\]](#page-73-2) Definition of API function Mfl\_Min\_f32

[\[SWS\\_Mfl\\_00013\]](#page-27-1) Definition of API function Mfl\_Trunc\_f32 [\[SWS\\_Mfl\\_00015\]](#page-27-2) Definition of API function Mfl\_Round\_f32 [\[SWS\\_Mfl\\_00018\]](#page-28-1) Definition of API function Mfl\_Ceil\_f32 [\[SWS\\_Mfl\\_00020\]](#page-28-2) Definition of API function Mfl\_Floor\_f32 [\[SWS\\_Mfl\\_00025\]](#page-30-3) Definition of datatype Mfl\_StatePT1\_Type [\[SWS\\_Mfl\\_00030\]](#page-35-1) Definition of API function Mfl\_POut\_f32 [\[SWS\\_Mfl\\_00040\]](#page-39-0) Definition of API function Mfl\_CalcTeQ\_f32 [\[SWS\\_Mfl\\_00042\]](#page-40-1) Definition of API function Mfl\_PT1Out\_f32

**Number Heading**

[\[SWS\\_Mfl\\_00045\]](#page-41-0)

4

[\[SWS\\_Mfl\\_00212\]](#page-94-2) Definition of API function Mfl\_RampOut\_f32

[\[SWS\\_Mfl\\_00216\]](#page-96-1) Definition of API function Mfl\_RampCalcSwitch\_f32 [\[SWS\\_Mfl\\_00223\]](#page-99-2) Definition of API function Mfl\_RampGetSwitchPos [\[SWS\\_Mfl\\_00225\]](#page-99-3) Definition of API function Mfl\_RampCheckActivity

[\[SWS\\_Mfl\\_00241\]](#page-101-1) Definition of API function Mfl\_HystLeftRight\_f32\_u8 [\[SWS\\_Mfl\\_00246\]](#page-103-1) Definition of API function Mfl\_HystDeltaRight\_f32\_u8 [\[SWS\\_Mfl\\_00251\]](#page-104-1) Definition of API function Mfl\_HystLeftDelta\_f32\_u8 [\[SWS\\_Mfl\\_00256\]](#page-105-2) Definition of API function Mfl\_DeadTime\_f32\_f32 [\[SWS\\_Mfl\\_00259\]](#page-105-3) Definition of datatype Mfl\_DeadTimeParam\_Type [\[SWS\\_Mfl\\_00260\]](#page-106-2) Definition of API function Mfl\_Debounce\_u8\_u8 [\[SWS\\_Mfl\\_00265\]](#page-107-1) Definition of datatype Mfl\_DebounceParam\_Type [\[SWS\\_Mfl\\_00285\]](#page-112-1) Definition of API function Mfl\_MedianSort\_f32\_f32

[\[SWS\\_Mfl\\_00310\]](#page-46-1) Definition of API function Mfl\_DT1Typ2Out\_f32 [\[SWS\\_Mfl\\_00315\]](#page-39-1) Definition of API function Mfl\_CalcTeQApp\_f32

[\[SWS\\_Mfl\\_00350\]](#page-82-1) Definition of API function Mfl\_ArcSin\_f32 [\[SWS\\_Mfl\\_00354\]](#page-84-1) Definition of API function Mfl\_ArcCos\_f32 [\[SWS\\_Mfl\\_00357\]](#page-85-1) Definition of API function Mfl\_ArcTan\_f32 [\[SWS\\_Mfl\\_00360\]](#page-86-0) Definition of API function Mfl\_ArcTan2\_f32 [\[SWS\\_Mfl\\_00369\]](#page-98-1) Definition of API function Mfl\_RampCalcSwitch [\[SWS\\_Mfl\\_00823\]](#page-30-4) Definition of datatype Mfl\_StateDT1Typ1\_Type [\[SWS\\_Mfl\\_00824\]](#page-30-5) Definition of datatype Mfl\_StateDT1Typ2\_Type

[\[SWS\\_Mfl\\_00825\]](#page-31-3) Definition of datatype Mfl\_StatePD\_Type [\[SWS\\_Mfl\\_00826\]](#page-31-4) Definition of datatype Mfl\_ParamPD\_Type [\[SWS\\_Mfl\\_00827\]](#page-31-5) Definition of datatype Mfl\_StateI\_Type [\[SWS\\_Mfl\\_00828\]](#page-33-3) Definition of datatype Mfl\_StatePI\_Type [\[SWS\\_Mfl\\_00829\]](#page-33-4) Definition of datatype Mfl\_ParamPI\_Type [\[SWS\\_Mfl\\_00830\]](#page-33-5) Definition of datatype Mfl\_StatePID\_Type [\[SWS\\_Mfl\\_00831\]](#page-34-2) Definition of datatype Mfl\_ParamPID\_Type [\[SWS\\_Mfl\\_00832\]](#page-34-3) Definition of datatype Mfl\_Limits\_Type [\[SWS\\_Mfl\\_00833\]](#page-90-5) Definition of datatype Mfl\_StateRamp\_Type [\[SWS\\_Mfl\\_00834\]](#page-108-2) Definition of datatype Mfl\_DebounceState\_Type

[\[SWS\\_Mfl\\_00844\]](#page-118-0) Definition of API function Mfl\_DivLim\_f32 [\[SWS\\_Mfl\\_91000\]](#page-119-1) Definition of API function Mfl\_Bitpat\_f32\_u32 [\[SWS\\_Mfl\\_91001\]](#page-120-2) Definition of API function Mfl\_RSqrt\_f32 [\[SWS\\_Mfl\\_91003\]](#page-121-1) Definition of API function Mfl\_Cos\_s32\_f32

[\[SWS\\_Mfl\\_00836\]](#page-113-0) Definition of API function Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32

5

130 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

[\[SWS\\_Mfl\\_00236\]](#page-100-2) Definition of API function Mfl\_HystCenterHalfDelta\_f32\_u8

**Number Heading**

[\[SWS\\_Mfl\\_00305\]](#page-43-0)

4

**Table B.3: Changed Specification Items in R23-11**

**Table B.4: Deleted Specification Items in R23-11**

131 of 131 Document ID 397: AUTOSAR\_CP\_SWS\_MFLLibrary

**Number Heading**

**Number Heading**

[SWS\_Mfl\_00849]

[\[SWS\\_Mfl\\_91004\]](#page-121-2) Definition of API function Mfl\_Sin\_s32\_f32

<span id="page-130-0"></span>**B.2.3 Deleted Specification Items in R23-11**