• Updated SWS\_Mfl\_00285 and

• New function added SWS\_Mfl\_ 00820 and updated the following: SWS\_Mfl\_00142, SWS\_Mfl\_00152, SWS\_Mfl\_00157, SWS\_Mfl\_00163, SWS\_Mfl\_91000, SWS\_Mfl\_91001, SWS\_Mfl\_00854, SWS\_Mfl\_91003

• New requirements SWS\_Mfl\_00843 and SWS\_Mfl\_00848 added for "Mfl\_

• New function added Mfl\_DivLim\_f32 with the requirements SWS\_Mfl\_ 00844, SWS\_Mfl\_00845, SWS\_Mfl\_

FloatToIntCvrt\_f32" function.

00846 and SWS\_Mfl\_00847. • Updated Chapter 7.1 Error

• Changed Document Status from

SWS\_Mfl\_00289.

and SWS\_Mfl\_91004.

• Editorial changes.

classification.

• Editorial changes

Final to published

**Document Title** Specification of Floating Point

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**Document Identification No** 397

Math Routines

• New function description for Mfl\_

conversion function - SWS\_Mfl\_ 00836, SWS\_Mfl\_00839, SWS\_Mfl\_

• Added description for Mfl\_Pow\_f32

• Updated name of parameter dT\_f32 in the requirements SWS\_Mfl\_

• A note has been added in Section 8.1 of MFL specification to provide clarity in usage of mnemonic for

• Inclusion of Pointer to Constant (P2CONST) for SWS\_Mfl\_00260, SWS\_Mfl\_00246, SWS\_Mfl\_00225 & SWS\_Mfl\_00223 and proper categorization of Parameters as Out/InOut for SWS\_Mfl\_00266,

00045, SWS\_Mfl\_00047, SWS\_Mfl\_

SWS\_Mfl\_00285 & SWS\_Mfl\_00037.

• Added new 64 bit variants in

00838, SWS\_Mfl\_00842

00301 & SWS\_Mfl\_00303

Boolean data types.

Mod\_f32 function

function

2019-07-29 4.4.1

2018-10-31 4.4.0

2017-12-08 4.3.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

• Section 2 has been revisited to

of Development Error tracer. • SWS\_Mfl\_00362 has been updated to provide clarity in requirements. • SWS\_Mfl\_00363 has been modified to provide clear requirements. • Updated the parameters in SWS\_ Mfl\_00360 for Mfl\_ArcTan2\_f32

library.

limits.

limits.

update Default Error Tracer instead

service to be in sync with standard C

• Updated SWS\_Mfl\_00122 to provide better clarity on the input parameter

00122 has been updated to provide better clarity on input parameter

• Updated MFL document to support MISRA 2012 standard. (Removed Reference related to MISRA 2004 from chapter 3.2 ans redundant statements in SWS\_Mfl\_00809 which already exist in SWS\_BSW document and SWS\_SRS document)

• Modified the reference to SRS\_

00810 & SWS\_Mfl\_00822

requirements.

3 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

BSW\_General (SRS\_BSW\_00437) & (SRS\_BSW\_00448) for SWS\_Mfl\_

• Verified that the spec SWS\_Mfl\_

2016-11-30 4.3.0

AUTOSAR Release Management

HystCenterHalfDelta\_f32\_u8", "Mfl\_

• BSWUML Model for "Mfl\_

• Description field has been

ParamPID\_Type.

f32 Parameter.

function.

f32.

4 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

updated/rectified for Tv\_C and Tnrec\_C parameters in Mfl\_

• Updated naming convention for TeQ\_

Tnrec Parameter in Mfl\_PISetParam

correct naming convention for TeQ\_

naming convention under Section

ArrayAverage\_f32\_f32" function was

violation/warning. (SWS\_Mfl\_00192)

updated in Section 8.2 and removed float64 data type from Section 8.1,

• Statement has been updated to

• Updated SWS\_Mfl\_00001 for

updated to include pointer to constant to avoid MISRA

• Valid range for float32 has been

• Removed the requirements SWS\_ Mfl\_00240, SWS\_Mfl\_00245, SWS\_

Mfl\_00250 & SWS\_Mfl\_00255 • Removed redundant requirements SWS\_Mfl\_00034, SWS\_Mfl\_00046 & SWS\_Mfl\_00302, which were covered as part of section 8.5.4.4.

5.1, File Structure

8.2 and Section 2

• BSWUML Model for "Mfl\_

• Corrected the description for TeQ\_ <Size> in section 8.5.4.1 and statement in section 8.5.4.4. • Naming convention followed for

HystLeftRight\_f32\_u8", "Mfl\_ HystDeltaRight\_f32\_u8" & "Mfl\_ HystLeftDelta\_f32\_u8" functions were updated in the Word Document. • Statement has been updated for Mfl\_ DT1Typ1Calc and Mfl\_DT1Typ2Calc to clearly mention the data type for the Time Equivalent parameter.

2015-07-31 4.2.2

AUTOSAR Release Management

• New Functions are added to convert values between Float and Integer. (SWS\_Mfl\_00837, SWS\_Mfl\_838, SWS\_Mfl\_840, SWS\_Mfl\_841 &

• BSWUML Model was updated for "Mfl\_FloatToIntCvrt\_f32" & "Mfl\_ IntToFloatCvrt" functions. (SWS\_ Mfl\_00836 & SWS\_Mfl\_839) • Updated usage of const in a

• Removed SWS\_Mfl\_00206, SWS\_ Mfl\_00207 and SWS\_Mfl\_00281

• Deprecated: Mfl\_DeadTime function • Removed: SWS\_Mfl\_00197 from

• Added: SWS\_Mfl\_00835 for Mfl\_ RampCalc function, a note for Mfl\_

RampGetSwitchPos function • Modified: Description for Mfl\_

• Description and requirements are modified for Mfl\_RampCalcJump,

• Formatting error in superscipts are

• Corrected "DT1" to "I" in I-Controller

• Description of the parameter "State" is corrected in Mfl\_Debounce and

Mfl\_DebounceInit functions

• Removal of 'Accumulator routine' • Revised 'Trigonometric routines'

• Added 'Median Sort Routines'

'DependencyOnArtifact'

RampSetParam function, Parameter (in) definition for Mfl\_RateLimiter\_f32

from Mfl\_RampCalc & Mfl\_ RampCalcJump functions.

SWS\_Mfl\_842)

consistent manner.

Mfl\_Hypot function

• Editorial changes

Mfl\_RampCalc

corrected

functions

• Corrected for

names

5 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

• Introduction of additional LIMITED

• Separation of DT1 Type 1 and Type 2

approximative function for calculatio

Functions for controllers • Ramp functions optimised for

effective usage

of TeQ

Administration • Initial Release

6 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Controller functions • Introduction of additional

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

7 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-12-0) 13

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other modules](#page-15-0) 16

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-18-0) 19

[8 Routine specification](#page-22-0) 23

8 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 Comment about rounding](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4 Comment about routines optimized for target](#page-23-1) . . . . . . . . . . . . . . 24 [8.5 Routine definitions](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.5.1 Floating point to Fixed-Point Conversion](#page-24-1) . . . . . . . . . . . . 25 [8.5.2 Fixed-Point to Floating-Point Conversion](#page-25-0) . . . . . . . . . . . 26 [8.5.3 Rounding](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.5.4 Controller routines](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5.4.1 Structure definitions for controller routines](#page-28-0) . . . . . . 29 [8.5.4.2 Proportional Controller](#page-33-0) . . . . . . . . . . . . . . . . . 34 [8.5.4.3 Proportional controller with first order time constant](#page-34-0) . 35 [8.5.4.4 Differential component with time delay : DT1](#page-37-0) . . . . 38 [8.5.4.5 Proportional & Differential controller](#page-43-0) . . . . . . . . . 44

[7.1 Error Classification](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 Development Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.2 Runtime Errors](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3 Transient Faults](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.4 Production Errors](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.5 Extended Production Errors](#page-18-6) . . . . . . . . . . . . . . . . . . . 19 [7.2 Error detection](#page-18-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Error notification](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Initialization and shutdown](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5 Using Library API](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6 Library implementation](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Applicability to car domains](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 File structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[8.5.4.6 Integral component](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [8.5.4.7 Proportional & Integral controller](#page-50-0) . . . . . . . . . . . 51 [8.5.4.8 Proportional, Integral & Differential controller](#page-57-0) . . . . 58 [8.5.5 Magnitude and Sign](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . 66 [8.5.6 Limiting](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.5.7 Logarithms and Exponentials](#page-69-0) . . . . . . . . . . . . . . . . . . 70 [8.5.8 Trigonometry](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.5.9 Average](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.5.10 Array Average](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.5.11 Hypotenuse](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.5.12 Ramp routines](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.5.12.1 Ramp routine](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [8.5.12.2 Ramp Initialisation](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [8.5.12.3 Ramp Set Slope](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [8.5.12.4 Ramp Out routine](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [8.5.12.5 Ramp Jump routine](#page-87-0) . . . . . . . . . . . . . . . . . . . 88 [8.5.12.6 Ramp switch routine](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [8.5.12.7 Get Ramp Switch position](#page-91-0) . . . . . . . . . . . . . . . 92 [8.5.12.8 Check Ramp Activity](#page-91-1) . . . . . . . . . . . . . . . . . . 92 [8.5.13 Hysteresis routines](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . 93 [8.5.13.1 Hysteresis center half delta](#page-92-1) . . . . . . . . . . . . . . 93 [8.5.13.2 Hysteresis left right](#page-93-0) . . . . . . . . . . . . . . . . . . . 94 [8.5.13.3 Hysteresis delta right](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [8.5.13.4 Hysteresis left delta](#page-95-0) . . . . . . . . . . . . . . . . . . 96 [8.5.14 Mfl\\_DeadTime](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.5.15 Debounce routines](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.5.15.1 Mfl\\_Debounce](#page-97-1) . . . . . . . . . . . . . . . . . . . . . 98 [8.5.15.2 Mfl\\_DebounceInit](#page-99-0) . . . . . . . . . . . . . . . . . . . . 100 [8.5.15.3 Mfl\\_DebounceSetParam](#page-100-0) . . . . . . . . . . . . . . . . 101 [8.5.16 Ascending Sort Routine](#page-101-0) . . . . . . . . . . . . . . . . . . . . . 102 [8.5.17 Descending Sort Routine](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [8.5.18 Median sort routine](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . 103 [8.5.19 Modulus](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [8.5.20 Division with limitation](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [8.5.21 Bit pattern](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.5.22 Fast inverse square root](#page-108-1) . . . . . . . . . . . . . . . . . . . . . 109 [8.5.23 Trigonometric routines](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . 110 [8.6 Examples of use of functions](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . 111 [8.7 Version API](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.7.1 Mfl\\_GetVersionInfo](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . . 111 [8.8 Callback notifications](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.9 Scheduled functions](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.10 Expected interfaces](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.10.1 Mandatory interfaces](#page-111-3) . . . . . . . . . . . . . . . . . . . . . . 112 [8.10.2 Optional interfaces](#page-111-4) . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.10.3 Configurable interfaces](#page-111-5) . . . . . . . . . . . . . . . . . . . . . 112

9 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

[9 Sequence diagrams](#page-112-0) 113

[10 Configuration specification](#page-113-0) 114

[A Not applicable requirements](#page-114-0) 115

10 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

[10.1 Published Information](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.2 Configuration option](#page-113-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114

<span id="page-10-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Figure 1.1: Layered Architecture**

This specification specifies the functionality, API and the configuration of the AUTOSAR

11 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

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

12 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

• Debounce

• Ascending Sort Routine

• Descending Sort Routine

<span id="page-12-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym: Description: abs Absolute value Lib Library

DET Default Error Tracer

Limit Limitation routine max Maximum

min Minimum Mn Mnemonic

in the AUTOSAR glossary, must appear in a local glossary.

MFL Mathematical Floating point Library

Acronyms and abbreviations, which have a local scope and therefore are not contained

f32 Mnemonic for the float32, specified in AUTOSAR\_SWS\_PlatformTypes

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_PlatformTypes boolean Boolean data type, specified in AUTOSAR\_SWS\_PlatformTypes

13 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-13-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

General], which is also valid for MFLLibrary.

<span id="page-13-2"></span>**3.2 Related specification**

quired specification for MFLLibrary.

<http://www.iso.org>

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-13-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

14 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

[1] ISO/IEC 9899:1990 Programming Language - C

<span id="page-13-3"></span>[2] General Specification of Basic Software Modules

<span id="page-14-0"></span>**4 Constraints and assumptions**

<span id="page-14-2"></span>**4.2 Applicability to car domains**

15 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-14-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-15-0"></span>**5 Dependencies to other modules**

<span id="page-15-2"></span>**[SWS\_Mfl\_00001]** dThe Mfl module shall provide the following files:

below options and there is no restriction to follow the same.

• C files, Mfl\_<name>.c used to implement the library. All C files shall be prefixed

Implementation & grouping of routines with respect to C files is recommended as per

Option 3 : <Name> can be removed so that single C file shall contain all Mfl functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

16 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

eg.: Mfl\_Conversion.c, Mfl\_Controller.c, Mfl\_Limit.c etc.

• 2.4 Group by other methods: (individual grouping allowed)

eg.: Mfl\_Sin.c, Mfl\_Exp.c, Mfl\_Arcsin.c, etc.

<span id="page-15-1"></span>**5.1 File structure**

with 'Mfl\_'.

c*[\(SRS\\_LIBS\\_00005\)](#page-17-0)*

eg.: Mfl\_Pt1\_f32.c etc.

eg.: Mfl.c.

options.

• 2.1 Group by object family:

• 2.2 Group by routine family:

• 2.3 Group by method family:

eg.:Mfl\_Pt1.c, Mfl\_Dt1.c, Mfl\_Pid.c

[\[SWS\\_Mfl\\_00815\]](#page-110-3)

[\[SWS\\_Mfl\\_00809\]](#page-20-1)

[\[SWS\\_Mfl\\_00812\]](#page-20-2)

[\[SWS\\_Mfl\\_00813\]](#page-20-3)

[\[SWS\\_Mfl\\_00815\]](#page-110-3)

[\[SWS\\_Mfl\\_00815\]](#page-110-3)

[\[SWS\\_Mfl\\_00811\]](#page-20-4)

[\[SWS\\_Mfl\\_00814\]](#page-113-3)

[\[SWS\\_Mfl\\_00812\]](#page-20-2)

[\[SWS\\_Mfl\\_00814\]](#page-113-3)

[\[SWS\\_Mfl\\_00814\]](#page-113-3)

[\[SWS\\_Mfl\\_00816\]](#page-111-6)

[\[SWS\\_Mfl\\_00810\]](#page-20-5)

[\[SWS\\_Mfl\\_00822\]](#page-114-1)

[\[SWS\\_Mfl\\_00818\]](#page-113-4)

[\[SWS\\_Mfl\\_00800\]](#page-19-3)

[\[SWS\\_Mfl\\_00801\]](#page-19-4)

5

17 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

[\[SWS\\_Mfl\\_00815\]](#page-110-3) [\[SWS\\_Mfl\\_00816\]](#page-111-6)

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-10"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-16-3"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

types

<span id="page-16-11"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-16-12"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-16-5"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-16-15"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-16-7"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-16-16"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-16-14"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-16-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-16-13"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-16-4"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-16-18"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-16-17"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

configurable

<span id="page-16-1"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-16-2"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

implementation

identification

<span id="page-16-8"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

independent

<span id="page-16-6"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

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

[\[SWS\\_Mfl\\_00001\]](#page-15-2) [\[SWS\\_Mfl\\_00854\]](#page-109-1) [\[SWS\\_Mfl\\_91001\]](#page-108-2) [\[SWS\\_Mfl\\_91003\]](#page-109-2)

[\[SWS\\_Mfl\\_91003\]](#page-109-2) [\[SWS\\_Mfl\\_91004\]](#page-110-4)

[\[SWS\\_Mfl\\_00854\]](#page-109-1) [\[SWS\\_Mfl\\_91001\]](#page-108-2) [\[SWS\\_Mfl\\_91003\]](#page-109-2) [\[SWS\\_Mfl\\_91004\]](#page-110-4)

[\[SWS\\_Mfl\\_00817\]](#page-19-5) [\[SWS\\_Mfl\\_00819\]](#page-18-8)

[\[SWS\\_Mfl\\_91004\]](#page-110-4)

[\[SWS\\_Mfl\\_00806\]](#page-20-6)

[\[SWS\\_Mfl\\_00808\]](#page-20-8)

4

**Table 6.1: RequirementsTracing**

18 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-17-5"></span>**[SRS\_LIBS\_00009]** All library functions shall be re-entrant [\[SWS\\_Mfl\\_00854\]](#page-109-1) [\[SWS\\_Mfl\\_91001\]](#page-108-2)

shall start with "Library short name\_"

check at runtime of the value of input parameters, shall be listed in SWS

microcontroller so that the library code is shared between all callers

<span id="page-17-3"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_Mfl\\_00807\]](#page-20-7)

**Requirement Description Satisfied by**

file with its public interface

<span id="page-17-0"></span>**[SRS\_LIBS\_00005]** Each library shall provide one header

<span id="page-17-6"></span>**[SRS\_LIBS\_00011]** All function names and type names

<span id="page-17-1"></span>**[SRS\_LIBS\_00013]** The error cases, resulting in the

<span id="page-17-2"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-17-4"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

<span id="page-18-0"></span>**7 Functional specification**

**[SWS\_Mfl\_00821]** dSection 7.1 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-18-8"></span>**[SWS\_Mfl\_00819]** dError detection: The validity of the parameters passed to library functions must be checked at the application level, there is no error detection or reporting within the library function. The library functions are required return a predefined but mathematically senseless value when they are called with invalid parameters. Warning, this strategy has the unsound consequence of masking errors throughout the software

19 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-18-1"></span>**7.1 Error Classification**

which may occur in BSW modules.c*()*

the respective subsections below.

There are no development errors.

<span id="page-18-2"></span>**7.1.1 Development Errors**

<span id="page-18-3"></span>**7.1.2 Runtime Errors**

<span id="page-18-4"></span>**7.1.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-18-5"></span>**7.1.4 Production Errors**

<span id="page-18-7"></span>**7.2 Error detection**

There are no production errors.

<span id="page-18-6"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

development process. All the invalid input cases shall be listed in the SWS specifying a predefined function return value that is not configurable. This value is dependant of

If values passed to the routines are not valid and out of the function specification, then

<span id="page-19-5"></span>**[SWS\_Mfl\_00817]** dThe functions shall not call the DET for error notification.c*[\(SRS\\_-](#page-17-1)*

<span id="page-19-3"></span>**[SWS\_Mfl\_00800]** dMfl library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM,

<span id="page-19-4"></span>**[SWS\_Mfl\_00801]** dMfl library shall not require a shutdown operation phase.c*[\(SRS\\_-](#page-16-2)*

Mfl API can be directly called from BSW modules or SWC. No port definition is required.

The statement 'Mfl.h' shall be placed by the developer or an application code generator

Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the BSW/SWC

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behavior, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where they

20 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

or a negative number of samples of an axis distribution is passed to a routine.

the function and the error case so it is determined case by case.

such error are not detected.c*[\(SRS\\_LIBS\\_00013\)](#page-17-1)*

E.g. If passed value > 32 for a bit-position

<span id="page-19-1"></span>**7.4 Initialization and shutdown**

thus the library shall be ready.c*[\(SRS\\_LIBS\\_00002\)](#page-16-1)*

<span id="page-19-0"></span>**7.3 Error notification**

<span id="page-19-2"></span>**7.5 Using Library API**

but not by the RTE generator

It is a pure function call.

*[LIBS\\_00013\)](#page-17-1)*

*[LIBS\\_00003\)](#page-16-2)*

template.

are integrated.

<span id="page-20-6"></span>**[SWS\_Mfl\_00806]** dThe Mfl library shall be implemented in a way that the code can be

<span id="page-20-7"></span>**[SWS\_Mfl\_00807]** dUsage of macros should be avoided. The function should be declared as function or inline function. Macro #define should not be used.c*[\(SRS\\_LIBS\\_-](#page-17-3)*

<span id="page-20-8"></span>**[SWS\_Mfl\_00808]** dA library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions. Because a library function shall be re-entrant. But other BSW modules functions may not be re-entrant.c*[\(SRS\\_-](#page-17-4)*

<span id="page-20-1"></span>**[SWS\_Mfl\_00809]** dThe library, written in C programming language, should conform

<span id="page-20-5"></span>**[SWS\_Mfl\_00810]** dEach AUTOSAR library Module implementation <library>\*.c and

<library>\*.h shall map their code to memory sections using the AUTOSAR memory

<span id="page-20-4"></span>**[SWS\_Mfl\_00811]** dEach AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the header

<span id="page-20-2"></span>**[SWS\_Mfl\_00812]** dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be compliant only with a platform.c*[\(SRS\\_BSW\\_00304,](#page-16-6) [SRS\\_BSW\\_00378\)](#page-16-7)*

<span id="page-20-3"></span>**[SWS\_Mfl\_00813]** dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be compliant

Note: The following functions are exact equivalents to the C99 Standard library functions. A detailed description can be found here:[10](ISO/IEC 9899:1990 Programming

21 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

only with a platform. eg. #pragma, typeof etc.c*[\(SRS\\_BSW\\_00306\)](#page-16-8)*

shared among callers in different memory partitions.c*[\(SRS\\_LIBS\\_00015\)](#page-17-2)*

Please refer to SWS\_BSW\_00115 for more details.c*[\(SRS\\_BSW\\_00007\)](#page-16-3)*

<span id="page-20-0"></span>**7.6 Library implementation**

*[00017\)](#page-17-3)*

*[LIBS\\_00018\)](#page-17-4)*

to the MISRA C Standard.

**[SWS\_Mfl\_00820]** d

Language - C)

mapping mechanism.c*[\(SRS\\_BSW\\_00437\)](#page-16-4)*

file Std\_Types.h.c*[\(SRS\\_BSW\\_00348\)](#page-16-5)*

Mfl\_Sin\_f32(float32) <=> sinf(float)

Mfl\_Cos\_f32(float32) <=> cosf(float)

Mfl\_Tan\_f32(float32) <=> tanf(float)

Mfl\_Exp\_f32(float32) <=> expf(float)

Mfl\_Log\_f32(float32) <=> logf(float)

Mfl\_ArcSin\_f32(float32) <=> asinf(float)

Mfl\_ArcCos\_f32(float32) <=> acosf(float)

Mfl\_ArcTan\_f32(float32) <=> atanf(float)

Mfl\_Hypot\_f32f32\_f32 <=> hypotfc*()*

Mfl\_ArcTan2\_f32(float32) <=> atan2f(float)

22 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-22-0"></span>**8 Routine specification**

In this chapter, all types included from the following modules are listed:

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software these types are defined in Platform\_Types.h [AUTOSAR\_SWS\_PlatformTypes]. The following mnemonic are used in

Std\_Types.h boolean, sint8, uint8, sint16, uint16, sint32, uint32, float32

the integer types will vary between implementations.

**Size Platform Type Mnemonic Range**

unsigned 8-Bit uint8 u8 [ 0, 255 ] unsigned 16-Bit uint16 u16 [ 0, 65535 ] unsigned 32-Bit uint32 u32 [ 0, 4294967295 ]

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

as \_u8 which shall be interpreted as \_b. (Boolean)

<InType1> or <OutType>).

shall be interpreted as \_u8 only.

**Note:**

unsigned 8-Bit boolean u8 [ TRUE, FALSE ] signed 8-Bit sint8 s8 [ -128, 127 ] signed 16-Bit sint16 s16 [ -32768, 32767 ]

signed 32-Bit sint32 s32 [ -2147483648, 2147483647 ]

32-Bit float32 f32 [-3.4028235E38, 3.4028235E38]

**Table 8.1: Mnemonic for Base Types**

• mnemonics will be used in the name of the routines (using <InTypeMn1> that

• the real type will be used in the description of the prototypes of the routines (using

The naming convention for the api's with boolean return type/parameter type is given

If there is no boolean data type present in the return type/parameter type then \_u8

23 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-22-1"></span>**8.1 Imported types**

**Module Imported Type**

<span id="page-22-2"></span>**8.2 Type definitions**

the library routine names.

<span id="page-23-0"></span>**8.3 Comment about rounding**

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

142

<span id="page-23-1"></span>**8.4 Comment about routines optimized for target**

The routines described in this library may be realized as regular routines or inline functions. For ROM optimization purposes, it is recommended that the c routines be real-

• Some routines can be replaced by another routine using integer promotion.

• Some routines can be replaced by the combination of a limiting routine and a

24 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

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

**[SWS\_Mfl\_00009]** d

Function ID and prototypes

c*()*

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00005]** d

<span id="page-24-1"></span>**8.5.1 Floating point to Fixed-Point Conversion**

*Syntax* <OutType> Mfl\_Cvrt\_f32\_<OutTypeMn> ( float32 ValFloat, sint16 ValFixedExponent

the following equation.

Function ID[hex] Function prototype

*Parameters (in)* ValFloat Floating-point quantity to be converted.

*Return value* <OutType> Returns the integer value of the fixed-point result

*Description* Returns the integer value of the fixed point result of the conversion, determined according to

The return value shall be saturated to the return type boundary values in the event of

If it is necessary to round the result of this equation, it is rounded toward zero.

0x01 uint16 Mfl\_Cvrt\_f32\_u16(float32, sint16 ) 0x02 sint16 Mfl\_Cvrt\_f32\_s16(float32, sint16 ) 0x03 uint32 Mfl\_Cvrt\_f32\_u32(float32, sint16 ) 0x04 sint32 Mfl\_Cvrt\_f32\_s32(float32, sint16 )

25 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

ValFixedExponent Exponent of the fixed-point result of the conversion.

*Service Name* Mfl\_Cvrt\_f32\_<OutTypeMn>

)

c*()*

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00010]** d

<span id="page-25-0"></span>**8.5.2 Fixed-Point to Floating-Point Conversion**

*Syntax* float32 Mfl\_Cvrt\_<InTypeMn>\_f32 (

<InType> ValFixedInteger, sint16 ValFixedExponent

*Return value* float32 The floating-point result of the conversion.

*Parameters (in)* ValFixedInteger Integer value of the fixed-point quantity to be converted

*Description* Returns the floating-point result of the conversion, determined according to the following

ValFixedExponent Exponent of the fixed-point quantity to be converted.

*Service Name* Mfl\_Cvrt\_<InTypeMn>\_f32

)

equation.

Result = ValFixedInteger \* 2-ValFixedExponent

Function ID[hex] Function prototype

0x05 float32 Mfl\_Cvrt\_u16\_f32( uint16, sint16 ) 0x06 float32 Mfl\_Cvrt\_s16\_f32( sint16, sint16 ) 0x07 float32 Mfl\_Cvrt\_u32\_f32( uint32, sint16 ) 0x08 float32 Mfl\_Cvrt\_s32\_f32( sint32, sint16 )

26 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Service ID [hex]* 0x05 to 0x08 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Function ID and prototypes

**[SWS\_Mfl\_00011]** d

**[SWS\_Mfl\_00012]** d

<span id="page-26-0"></span>**8.5.3 Rounding**

**[SWS\_Mfl\_00013]** d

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

36.5 will be rounded to 37.00

c*()* For example:

For example:

c*()*

**[SWS\_Mfl\_00017]** d

*Syntax* float32 Mfl\_Round\_f32 (

)

number.

c*()* For example:

**[SWS\_Mfl\_00015]** d

*Syntax* float32 Mfl\_Trunc\_f32 (

)

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Rounded value of operand.

*Description* Returns the integer value determined by rounding the argument toward the nearest whole

If the argument is halfway between two integers, it is rounded away from zero.

27 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Description* Returns the integer value determined by rounding the argument toward zero.

*Return value* float32 Truncated value

**[SWS\_Mfl\_00018]** d

*Service Name* Mfl\_Ceil\_f32

*Service ID [hex]* 0x0B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*Service Name* Mfl\_Floor\_f32

*Service ID [hex]* 0x0C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

<span id="page-27-0"></span>**8.5.4 Controller routines**

*Syntax* float32 Mfl\_Floor\_f32 (

)

**[SWS\_Mfl\_00020]** d

c*()*

c*()*

*Syntax* float32 Mfl\_Ceil\_f32 (

)

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Ceiling of the ValValue.

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Operand rounded to floor.

*Description* Returns the integer value determined by rounding the argument toward positive infinity.

*Description* Returns the natural number value determined by rounding the argument toward negative infinity.

Controller routines includes P, PT1, DT1, PD, I, PI, PID governors used in control system applications. For these controllers, the required parameters are derived using Laplace-Z transformation. The following parameters are required to calculate the new

28 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Yn = a1 \* Yn-1 + b0 \* Xn + b1 \* Xn-1 + b2 \* Xn-2 + . . . . . . + bn-1 \* X1 + bn \* X0

controller output yn and can be represented in the following equation.

In the equation, the following symbols are used

Symbols Description

<span id="page-28-0"></span>**8.5.4.1 Structure definitions for controller routines**

the actual input value Xn which is assigned directly.

T1 : Decay time constant

dT : Time step = sampling interval

K\_<size>, K\_C : Amplification factor

dT\_<size> : Time step = sampling interval

TeQ\_<size> : Time equivalent = exp (-dT/ T1).

Tv \_<size>, Tv \_C : Lead time

T1rec\_<size> : Reciprocal delay time constant = 1/ T1

Tnrec \_<size>, Tnrec \_C : Reciprocal follow-up time = 1/ Tn.

Following C-structures are specially defined for the controller routines.

Tv : Lead time

plementation:

Tn : Follow-up time

The System parameters, used in the equations are given by:

K : Amplification factor, the description of the semantic is given in

Yn Actual output to calculate

Yn-1 Output value, one time step before Xn Actual input, given from the input Xn-1 Input, one time step before Xn-2 Input, two time steps before X1 Input, n-1 time steps before X0 Input, n time steps before

a1, b0, b1, b2, bn-1, bn Controller dependent proportional parameters are used to

System parameters are separated from time or time equivalent parameters. The system parameters are grouped in controller dependent structures Mfl\_ Param<controller>\_Type, whereas the time (equivalent) parameters are assigned directly. Systems states are grouped in a structure Mfl\_State<controller>\_Type except

The time & time equivalent parameters in the equation / implementation are given by:

Analogous to the abbreviations above, the following abbreviations are used in the im-

Herein "<size>" denotes the size of the variable, e.g \_f32 stand for a float32 bit variable.

29 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

describe the weight of the states.

**[SWS\_Mfl\_00025]** d

*Elements*

c*()*

c*()*

c*()*

*Elements*

*Elements*

*Name* Mfl\_StatePT1\_Type

<span id="page-29-0"></span>X1

Y1

*Name* Mfl\_StateDT1Typ1\_Type

<span id="page-29-1"></span>X1

X2

Y1

*Name* Mfl\_StateDT1Typ2\_Type

<span id="page-29-2"></span>X1

Y1

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Description* System State Structure for DT1-Type2 controller routine

*Description* System State Structure for DT1-Type1 controller routine

*Description* System State Structure for PT1 controller routine

*Comment* Input value, one time step before

*Comment* Output value, one time step before

*Comment* Input value, one time step before

*Comment* Input value, two time steps before

*Comment* Output value, one time step before

*Comment* Input value, one time step before

*Comment* Output value, one time step before

30 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00823]** d

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00824]** d

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00825]** d

*Elements*

c*()*

c*()*

c*()*

*Elements*

*Elements*

*Name* Mfl\_StatePD\_Type

<span id="page-30-0"></span>X1

Y1

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Description* System State Structure for I controller routine

*Comment* Input value, one time step before

*Comment* Output value, one time step before

31 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Comment* Lead time

*Comment* Amplification factor

*Description* System and Time equivalent parameter Structure for PD controller routine

*Description* System State Structure for PD controller routine

*Comment* Input value, one time step before

*Comment* Output value, one time step before

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00826]** d

*Name* Mfl\_ParamPD\_Type

<span id="page-30-1"></span>K\_C

Tv\_C

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00827]** d

*Available via* Mfl.h

*Name* Mfl\_StateI\_Type *Kind* Structure

<span id="page-30-2"></span>X1

Y1

**[SWS\_Mfl\_00828]** d

*Elements*

c*()*

c*()*

c*()*

*Elements*

*Elements*

*Name* Mfl\_StatePI\_Type

<span id="page-31-0"></span>X1

Y1

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Type* float32

*Comment* Amplification factor

*Comment* Reciprocal follow up time (1/Tn) *Description* System and Time equivalent parameter Structure for PI additive (*Type1 and Type 2*) controller

*Comment* Input value, one time step before

*Comment* Input value, two time step before

*Comment* Output value, one time step before

32 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Description* System State Structure for PID additive (*Type1 and Type 2*) controller routine

*Comment* Input value, one time step before

*Comment* Output value, one time step before

*Description* System State Structure for PI additive (*Type1 and Type 2*) controller routine

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00829]** d

*Name* Mfl\_ParamPI\_Type

<span id="page-31-1"></span>K\_C

Tnrec\_C

routine

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00830]** d

*Name* Mfl\_StatePID\_Type

<span id="page-31-2"></span>X1

X2

Y1

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00831]** d

*Elements*

c*()*

c*()*

*Elements*

*Name* Mfl\_ParamPID\_Type

<span id="page-32-1"></span>K\_C

Tv\_C

Tnrec\_C

routine

<span id="page-32-0"></span>Min\_C

Max\_C

*Description* Controller limit value structure

*Type* float32

*Type* float32 *Comment* Lead time

*Type* float32

*Type* float32

*Type* float32

*Comment* Minimum limit value

*Comment* Maximum limit value

33 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Comment* Amplification factor

*Comment* Reciprocal follow up time (1/Tn)

*Description* System and Time equivalent parameter Structure for PID additive (*Type1 and Type 2*) controller

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00832]** d

*Available via* Mfl.h

*Name* Mfl\_Limits\_Type *Kind* Structure

<span id="page-33-0"></span>**8.5.4.2 Proportional Controller**

1. 'P' Controller

**[SWS\_Mfl\_00026]** d

*Service Name* Mfl\_PCalc

*Service ID [hex]* 0x10

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

Implemented difference equation:

*Service Name* Mfl\_POut\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Syntax* float32 Mfl\_POut\_f32 (

)

**[SWS\_Mfl\_00027]** d

\*P\_pf32 = K\_f32 \* X\_f32

1. Get 'P' output

**[SWS\_Mfl\_00030]** d

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_PCalc (

)

*Description* Differential equation: Y = K \* X

*Parameters (in)* X\_f32 input value

This routine can be realised using inline function.

const float32\* P\_pf32

*Parameters (in)* P\_pf32 Pointer to the calculated state

*Return value* float32 Return 'P' controller output value

5

34 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Proportional component calculates Y(x) = Kp \* X.

float32 X\_f32, float32\* P\_pf32, float32 K\_f32

*Parameters (inout)* P\_pf32 Pointer to the calculated state

K\_f32 Amplification factor

4

*Description* This routine returns 'P' controllers output value limited by the return data type

<span id="page-34-0"></span>**8.5.4.3 Proportional controller with first order time constant**

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32

This routine calculates proportional element with first order time constant.

[Mfl\\_StatePT1\\_Type\\*](#page-29-0) State\_cpst,

K\_f32 Amplification factor

*Description* This routine computes PT1 controller output value using below difference equation

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 - TeQ\_f32) \* State\_cpst->X1

35 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

TeQ\_f32 Time equivalent

*Parameters (inout)* State\_cpst Pointer to PT1 state structure

Yn= exp(-dT/T1) \* Yn-1+ K(1- exp(-dT/T1)) \* Xn-1

X\_f32 Input value for the PT1 element

Routine Mfl\_CalcTeQ\_f32, given in [REF], shall be used for Mfl\_PT1Calc function to

*Available via* Mfl.h

**[SWS\_Mfl\_00031]** d

Output value = \*P\_pf32

1. 'PT1' Controller

*Service Name* Mfl\_PT1Calc

*Service ID [hex]* 0x1A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00033]** d

*Parameters (in)*

c*()*

**[SWS\_Mfl\_00032]** d

calculate the time equivalent TeQ\_f32.

*Syntax* void Mfl\_PT1Calc (

)

c*()*

c*()*

where TeQ\_f32 = exp (-dT/T1)

State\_cpst->Y1 = K\_f32 \* X\_f32

State\_cpst->X1 respectively.

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00037]** d

*Service ID [hex]* 0x1B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

Initialisation of output state variable Y1.

**[SWS\_Mfl\_00038]** d

**[SWS\_Mfl\_00039]** d

State\_cpst->Y1 = Output\_value

1. 'PT1' Set State Value

*Service Name* Mfl\_PT1SetState

*Syntax* void Mfl\_PT1SetState (

)

If (TeQ\_f32 = 0) then PT1 controller follows Input value,

This routine can be realised using inline function.

calculated Output\_value and current input value shall be stored to State\_cpst->Y1 and

[Mfl\\_StatePT1\\_Type\\*](#page-29-0) State\_cpst,

Y1\_f32 Initial value for output state

36 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PT1 element.

**[SWS\_Mfl\_00035]** d

**[SWS\_Mfl\_00036]** d

c*()*

c*()*

c*()*

c*()*

c*()*

Initialisation of input state variable X1.

1. Calculate time equivalent Value

*Service Name* Mfl\_CalcTeQ\_f32

This routine can be realised using inline function.

*Syntax* float32 Mfl\_CalcTeQ\_f32 (

)

float32 T1rec\_f32, float32 dT\_f32

*Parameters (in)* T1rec\_f32 Reciprocal delay time

*Return value* float32 Time Equivalent TeQ\_f32

*Description* This routine calculates time equivalent factor

1. Calculate an approximate time equivalent Value

float32 T1rec\_f32, float32 dT\_f32

*Parameters (in)* T1rec\_f32 Reciprocal delay time

dT\_f32 Sample Time

dT\_f32 Sample Time

This routine calculates approximate time equivalent and can be realised using inline

5

37 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

State\_cpst->X1 = X1\_f32.

**[SWS\_Mfl\_00040]** d

*Service ID [hex]* 0x1C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

TeQ\_f32 = exp(-T1rec\_f32 \* dT\_f32)

*Service Name* Mfl\_CalcTeQApp\_f32

*Syntax* float32 Mfl\_CalcTeQApp\_f32 (

)

**[SWS\_Mfl\_00041]** d

**[SWS\_Mfl\_00315]** d

*Service ID [hex]* 0x1E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

c*()*

c*()*

functionc*()*

4

[const Mfl\\_StatePT1\\_Type\\*](#page-29-0) State\_cpst

*Return value* float32 Time Equivalent TeQApp\_f32

*Description* This routine calculates time equivalent factor

This routine can be realised using inline function.c*()*

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'PT1' controllers output value

<span id="page-37-0"></span>**8.5.4.4 Differential component with time delay : DT1**

This routine calculates differential element with first order time constant.

DT1Typ2Calc functions to calculate the time equivalent TeQ\_f32.

Routine Mfl\_CalcTeQ\_f32, given in [REF], shall be used for Mfl\_DT1Typ1Calc and Mfl\_

38 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Return value* float32 Return 'PT1' controller output value

*Parameters (out)* None

*Available via* Mfl.h

TeQApp\_f32 = 1 - (T1rec\_f32 \* dT\_f32)

*Service Name* Mfl\_PT1Out\_f32

*Syntax* float32 Mfl\_PT1Out\_f32 (

)

**[SWS\_Mfl\_00316]** d

**[SWS\_Mfl\_00042]** d

1. Get 'PT1' output

*Service ID [hex]* 0x1D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

1. 'DT1' Controller - Type1

**[SWS\_Mfl\_00043]** d

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00044]** d

*Service ID [hex]* 0x20

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

- State\_cpst->X2) / dT\_f32)

where TeQ\_f32 = exp(-dT\_f32/T1)

**[SWS\_Mfl\_00045]** d

**[SWS\_Mfl\_00047]** d

**[SWS\_Mfl\_00048]** d

**[SWS\_Mfl\_00049]** d

State\_cpst->Y1 = Output\_value

*Parameters (in)*

c*()*

c*()*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_DT1Typ1Calc

*Syntax* void Mfl\_DT1Typ1Calc (

)

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32, float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state structure

[Mfl\\_StateDT1Typ1\\_Type\\*](#page-29-1) State\_cpst,

K\_f32 Amplification factor TeQ\_f32 Time equivalent

dT\_f32 Sample Time

*Description* This routine computes DT1 controller output value using differential equation

Yn= exp(-dT/T1) \* Yn-1+ K \* (1- exp(-dT/T1)) \* ((Xn-1 - Xn-2) / dT)

If (TeQ\_f32 = 0) then DT1 controller follows Input value,

Output\_value = K\_f32 \* (X\_f32 - State\_cpst->X1) / dT\_f32

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2.

39 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

X\_f32 Input value for the DT1 controller

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 - TeQ\_f32) \* ((State\_cpst->X1

State\_cpst->X2 = State\_cpst->X1

1. 'DT1' Controller - Type2

*Service Name* Mfl\_DT1Typ2Calc

*Syntax* void Mfl\_DT1Typ2Calc (

)

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00300]** d

*Service ID [hex]* 0xC0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

where TeQ\_f32 = exp(-dT\_f32/T1)

**[SWS\_Mfl\_00301]** d

cpst->X1) / dT\_f32)

**[SWS\_Mfl\_00303]** d

**[SWS\_Mfl\_00304]** d

*Parameters (in)*

c*()*

c*()*

c*()*

c*()*

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32, float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state structure

Yn= exp(-dT/T1) \* Yn-1+ K \* (1- exp(-dT/T1)) \* ((Xn - Xn-1) / dT)

If (TeQ\_f32 = 0) then DT1 controller follows Input value,

Output\_value = K\_f32 \* (X\_f32 - State\_cpst->X1) / dT\_f32

[Mfl\\_StateDT1Typ2\\_Type\\*](#page-29-2) State\_cpst,

K\_f32 Amplification factor TeQ\_f32 Time equivalent

dT\_f32 Sample Time

*Description* This routine computes DT1 controller output value using differential equation

X\_f32 Input value for the DT1 controller

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 - TeQ\_f32) \* ((X\_f32 - State\_

40 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X1\_f32, float32 X2\_f32, float32 Y1\_f32

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a DT1 element.

[Mfl\\_StateDT1Typ1\\_Type\\*](#page-29-1) State\_cpst,

X1\_f32 Initial value for the input state X1 X2\_f32 Initial value for the input state X2

Y1\_f32 Initial value for the output state

41 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

This routine can be realised using inline function.c*()*

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00305]** d

**[SWS\_Mfl\_00050]** d

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

State\_cpst->X2 = X2\_f32

Initialisation of output state variable Y1.

1. Set 'DT1' State Value - Type2

Initialisation of input state variables X1 and X2.

**[SWS\_Mfl\_00051]** d

**[SWS\_Mfl\_00052]** d

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

State\_cpst->X1 = X\_f32x

1. Set 'DT1' State Value - Type1

*Service Name* Mfl\_DT1Typ1SetState

*Syntax* void Mfl\_DT1Typ1SetState (

)

c*()*

This routine can be realised using inline function.c*()*

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for the input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a DT1 element.

[Mfl\\_StateDT1Typ2\\_Type\\*](#page-29-2) State\_cpst,

Y1\_f32 Initial value for the output state

42 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Service Name* Mfl\_DT1Typ2SetState

*Syntax* void Mfl\_DT1Typ2SetState (

)

**[SWS\_Mfl\_00306]** d

*Service ID [hex]* 0xC1 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.c*()*

1. Get 'DT1' output - Type1

**[SWS\_Mfl\_00307]** d

**[SWS\_Mfl\_00308]** d

c*()*

c*()*

**[SWS\_Mfl\_00053]** d

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

1. Get 'DT1' output - Type2

*Service Name* Mfl\_DT1Typ2Out\_f32

**[SWS\_Mfl\_00054]** d

**[SWS\_Mfl\_00310]** d

*Service ID [hex]* 0xC2 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00311]** d

c*()*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_DT1Typ1Out\_f32

*Syntax* float32 Mfl\_DT1Typ1Out\_f32 (

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'DT1' controller's output value

This routine can be realised using inline function.c*()*

*Syntax* float32 Mfl\_DT1Typ2Out\_f32 (

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'DT1' controller's output value

*Return value* float32 Return 'DT1' controller output value

)

*Return value* float32 Return 'DT1' controller output value

)

[const Mfl\\_StateDT1Typ1\\_Type\\*](#page-29-1) State\_cpst

[const Mfl\\_StateDT1Typ2\\_Type\\*](#page-29-2) State\_cpst

43 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-43-0"></span>**8.5.4.5 Proportional & Differential controller**

1. PD Controller

**[SWS\_Mfl\_00055]** d

*Service Name* Mfl\_PDCalc

*Service ID [hex]* 0x2A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00056]** d

**[SWS\_Mfl\_00057]** d

**[SWS\_Mfl\_00058]** d

State\_cpst->X1 = X\_f32

1. PD Set State Value

*Parameters (in)*

c*()*

c*()*

c*()*

*Syntax* void Mfl\_PDCalc (

)

This routine is a combination of proportional & differential controller.

[Mfl\\_StatePD\\_Type\\*](#page-30-0) State\_cpst, [const Mfl\\_ParamPD\\_Type\\*](#page-30-1) Param\_cpst,

dT\_f32 Sample Time

(Param\_cpst->K\_C \* (Param\_cpst->Tv\_C/dT\_f32) \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

X\_f32 Input value for the PD controller Param\_cpst Pointer to parameter structure

*Description* This routine computes proportional plus derivative controller output value using differential

Output\_value = (Param\_cpst->K\_C \* (1+ Param\_cpst->Tv\_C/dT\_f32) \* X\_f32) -

44 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

float32 X\_f32,

float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state structure

equation

Yn= K(1+Tv/dT) \* Xn- K(Tv/dT) \* Xn-1

This routine can be realised using inline function.c*()*

[Mfl\\_StatePD\\_Type\\*](#page-30-0) State\_cpst,

Y1\_f32 Initial value for output state

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PD element.

**[SWS\_Mfl\_00059]** d

*Service ID [hex]* 0x2B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

1. Set 'PD' Parameters

*Service Name* Mfl\_PDSetParam

*Syntax* void Mfl\_PDSetParam (

)

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.c*()*

float32 K\_f32, float32 Tv\_f32

*Parameters (in)* K\_f32 Amplification factor

[Mfl\\_ParamPD\\_Type\\*](#page-30-1) Param\_cpst,

Tv\_f32 Lead time

5

45 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00060]** d

**[SWS\_Mfl\_00061]** d

**[SWS\_Mfl\_00062]** d

*Service ID [hex]* 0x2C *Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

*Service Name* Mfl\_PDSetState

*Syntax* void Mfl\_PDSetState (

)

4

*Parameters (out)* Param\_cpst Pointer to internal parameter structure

*Description* The routine sets the parameter structure of a PD element.

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Param\_cpst->K\_C = K\_f32

Param\_cpst->Tv\_C = Tv\_f32

*Service Name* Mfl\_PDOut\_f32

*Service ID [hex]* 0x2D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00067]** d

c*()*

c*()*

*Syntax* float32 Mfl\_PDOut\_f32 (

)

1. Get 'PD' output

**[SWS\_Mfl\_00066]** d

Initialisation of amplification factor.

Initialisation of lead time state variable

This routine can be realised using inline function.c*()*

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'PD' controllers output value.

*Return value* float32 Return 'PD' controller output value

[const Mfl\\_StatePD\\_Type\\*](#page-30-0) State\_cpst

46 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00063]** d

**[SWS\_Mfl\_00064]** d

c*()*

c*()*

<span id="page-46-0"></span>**8.5.4.6 Integral component**

*Service Name* Mfl\_ICalc

*Service ID [hex]* 0x30

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Yn= Yn-1 + K \* dT \* Xn-1

This derives implementation:

State\_cpst->X1 respectively.

State\_cpst->X1 = X\_f32

State\_cpst->Y1 = Output\_value

1. 'I' Controller with limitation

**[SWS\_Mfl\_00069]** d

**[SWS\_Mfl\_00070]** d

*Parameters (in)*

c*()*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_ICalc (

)

1. 'I' Controller

**[SWS\_Mfl\_00068]** d

This routine calculates Integration element.

float32 X\_f32,

float32 K\_f32, float32 dT\_f32

*Parameters (out)* State\_cpst Pointer to state variable.

[Mfl\\_StateI\\_Type\\*](#page-30-2) State\_cpst,

X\_f32 Input value for the 'I' controller

K\_f32 Amplification factor

dT\_f32 Sample Time

*Description* This routine computes I controller output value using differential equation

Output\_value = State\_cpst->Y1 + K\_f32 \* dT\_f32 \* State\_cpst->X1

Calculated Output\_value and current input value shall be stored to State\_cpst->Y1 and

47 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00320]** d

*Service Name* Mfl\_ILimCalc

*Service ID [hex]* 0x32

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

Yn= Yn-1 + K \* dT \* Xn-1

This derives implementation:

**[SWS\_Mfl\_00321]** d

**[SWS\_Mfl\_00322]** d

**[SWS\_Mfl\_00323]** d

State\_cpst->X1 respectively.

State\_cpst->X1 = X\_f32

State\_cpst->Y1 = Output\_value

*Parameters (in)*

c*()*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_ILimCalc (

)

float32 X\_f32,

float32 K\_f32,

float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state variable

[Mfl\\_StateI\\_Type\\*](#page-30-2) State\_cpst,

[const Mfl\\_Limits\\_Type\\*](#page-32-0) Limit\_cpst,

K\_f32 Amplification factor Limit\_cpst Pointer to limit structure

dT\_f32 Sample Time

*Description* This routine computes I controller output value using differential equation

Output\_value = State\_cpst->Y1 + K\_f32 \* dT\_f32 \* State\_cpst->X1

Limit output value with maximum and minimum controller limits.

Calculated Output\_value and current input value shall be stored to State\_cpst->Y1 and

48 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

X\_f32 Input value for the 'I' controller

1. Set limits for controllers

*Service Name* Mfl\_CtrlSetLimit

*Syntax* void Mfl\_CtrlSetLimit (

)

*Parameters (in)* Min\_f32 Minimum limit

*Parameters (inout)* Limit\_cpst Pointer to limit structure

float32 Min\_f32, float32 Max\_f32,

[Mfl\\_Limits\\_Type\\*](#page-32-0) Limit\_cpst

Max\_f32 Maximum limit

Note : "This routine (Mfl\_CtrlSetLimit) is depreciated and will not be supported in future

49 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00324]** d

*Service ID [hex]* 0x34

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00325]** d

Update limit structure

Limit\_cpst->Min\_C = Min\_f32

Limit\_cpst->Max\_C = Max\_f32

Replacement routine : Mfl\_CtrlSetLimits "

*Description* Update limit structure

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

c*()*

release

**[SWS\_Mfl\_00367]** d

*Service ID [hex]* 0xC9 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00368]** d

Update limit structure

Limit\_cpst->Min\_C = Min\_f32

Limit\_cpst->Max\_C = Max\_f32

*Service Name* Mfl\_ISetState

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_ISetState (

)

1. Set 'I' State Value

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00072]** d

c*()*

**[SWS\_Mfl\_00071]** d

c*()*

*Description* Update limit structure

*Service Name* Mfl\_CtrlSetLimits

*Syntax* void Mfl\_CtrlSetLimits (

)

*Parameters (in)* Min\_f32 Minimum limit

This routine can be realised using inline function.c*()*

*Parameters (inout)* Limit\_cpst Pointer to limit structure

[Mfl\\_Limits\\_Type\\*](#page-32-0) Limit\_cpst,

Max\_f32 Maximum limit

[Mfl\\_StateI\\_Type\\*](#page-30-2) State\_cpst,

Y1\_f32 Initial value for output state

50 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of an I element.

float32 Min\_f32, float32 Max\_f32

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.c*()*

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'I' controllers output value.

*Return value* float32 Return 'I' controller output value

This routine is a combination of Proportional & Integral controller.

51 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

[const Mfl\\_StateI\\_Type\\*](#page-30-2) State\_cpst

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

**[SWS\_Mfl\_00073]** d

1. Get 'I' output

**[SWS\_Mfl\_00074]** d

*Service Name* Mfl\_IOut\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

<span id="page-50-0"></span>**8.5.4.7 Proportional & Integral controller**

**[SWS\_Mfl\_00075]** d

c*()*

c*()*

*Syntax* float32 Mfl\_IOut\_f32 (

)

c*()*

**8.5.4.7.1 'PI' Controller - Type1 (Implicit type)**

float32 X\_f32,

float32 dT\_f32

[Mfl\\_StatePI\\_Type\\*](#page-31-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-31-1) Param\_cpst,

dT\_f32 Sample Time

*Parameters (out)* State\_cpst Pointer to the internal state structure.

differential equation

(1 - Param\_cpst->Tnrec\_C \* dT\_f32) \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure

*Description* This routine computes Proportional plus integral controller (implicit type) output value using

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* X\_f32) - (Param\_cpst->K\_C \*

52 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00076]** d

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

c*()*

c*()*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_PITyp1Calc

*Syntax* void Mfl\_PITyp1Calc (

)

Yn= Yn-1+ K \* Xn- K \* (1 - dT/Tn) \* Xn-1

**8.5.4.7.2 'PI' Controller - Type1 with limitation (Implicit type)**

[Mfl\\_StatePI\\_Type\\*](#page-31-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-31-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-32-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral controller (implicit type) output value using

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* X\_f32) - (Param\_cpst->K\_C \*

53 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

float32 X\_f32,

float32 dT\_f32

differential equation

(1 - Param\_cpst->Tnrec\_C \* dT\_f32) \* State\_cpst->X1)

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

**[SWS\_Mfl\_00326]** d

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

**[SWS\_Mfl\_00329]** d

*Parameters (in)*

c*()*

c*()*

c*()*

*Service Name* Mfl\_PITyp1LimCalc

*Syntax* void Mfl\_PITyp1LimCalc (

)

State\_cpst->Y1 = Output\_value

Current input value X\_f32 shall be stored to State\_cpst->X1.

**8.5.4.7.3 'PI' Controller - Type2 (Explicit type)**

float32 X\_f32,

float32 dT\_f32

[Mfl\\_StatePI\\_Type\\*](#page-31-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-31-1) Param\_cpst,

dT\_f32 Sample Time

*Parameters (out)* State\_cpst Pointer to the internal state structure.

differential equation

T\_f32) \* X\_f32) - (Param\_cpst->K\_C \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure

*Description* This routine computes Proportional plus integral controller (explicit type) output value using

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* (1 + Param\_cpst->Tnrec\_C \* d

54 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00330]** d

**[SWS\_Mfl\_00080]** d

*Service ID [hex]* 0x36

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00081]** d

**[SWS\_Mfl\_00082]** d

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_PITyp2Calc

*Syntax* void Mfl\_PITyp2Calc (

)

Yn= Yn-1 + K \* (1 + dT/Tn) \* Xn - K \* Xn-1

State\_cpst->X1 = X\_f32

c*()*

c*()*

State\_cpst->Y1 = Output\_value

Current input value X\_f32 shall be stored to State\_cpst->X1.

**8.5.4.7.4 'PI' Controller - Type2 with limitation (Explicit type)**

[Mfl\\_StatePI\\_Type\\*](#page-31-0) State\_cpst, [const Mfl\\_ParamPI\\_Type\\*](#page-31-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-32-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral controller (explicit type) output value using

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* (1 + Param\_cpst->Tnrec\_C \* d

55 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

float32 X\_f32,

float32 dT\_f32

differential equation

T\_f32) \* X\_f32) - (Param\_cpst->K\_C \* State\_cpst->X1)

Limit output value with maximum and minimum controller limits.

Yn= Yn-1 + K \* (1 + dT/Tn) \* Xn - K \* Xn-1

**[SWS\_Mfl\_00083]** d

**[SWS\_Mfl\_00331]** d

*Service ID [hex]* 0xC4 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00332]** d

**[SWS\_Mfl\_00333]** d

*Parameters (in)*

c*()*

c*()*

*Service Name* Mfl\_PITyp2LimCalc

*Syntax* void Mfl\_PITyp2LimCalc (

)

State\_cpst->X1 = X\_f32

c*()*

c*()*

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X1\_f32, float32 Y1\_f32

*Parameters (in)* X1\_f32 Initial value for input state

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PI element.

[Mfl\\_StatePI\\_Type\\*](#page-31-0) State\_cpst,

Y1\_f32 Initial value for output state

56 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

This routine can be realised using inline function.c*()*

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00334]** d

**[SWS\_Mfl\_00335]** d

**[SWS\_Mfl\_00084]** d

State\_cpst->X1 = X\_f32

1. Set 'PI' State Value

*Service Name* Mfl\_PISetState

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

Initialisation of output state variable Y1.

**[SWS\_Mfl\_00085]** d

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Mfl\_PISetState (

)

c*()*

c*()*

**[SWS\_Mfl\_00086]** d

**[SWS\_Mfl\_00087]** d

*Service ID [hex]* 0x38

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Param\_cpst->K\_C = K\_f32

Initialisation of amplification factor.

Param\_cpst->Tnrec\_C = Tnrec\_f32

**[SWS\_Mfl\_00088]** d

**[SWS\_Mfl\_00089]** d

1. Get 'PI' output

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

State\_cpst->X1 = X1\_f32

1. Set 'PI' Parameters

*Service Name* Mfl\_PISetParam

*Syntax* void Mfl\_PISetParam (

)

Initialisation of input state variable X1.

This routine can be realised using inline function.c*()*

float32 K\_f32, float32 Tnrec\_f32

*Parameters (in)* K\_f32 Amplification factor

Initialisation of reciprocal follow up time state variable

This routine can be realised using inline function.c*()*

[Mfl\\_ParamPI\\_Type\\*](#page-31-1) Param\_cpst,

Tnrec\_f32 Reciprocal follow-up time

57 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Parameters (out)* Param\_cpst Pointer to internal parameter structure

*Description* The routine sets the parameter structure of a PI element.

**[SWS\_Mfl\_00090]** d

*Service Name* Mfl\_PIOut\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00091]** d

**[SWS\_Mfl\_00092]** d

*Service ID [hex]* 0x3A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Parameters (in)*

c*()*

c*()*

*Syntax* float32 Mfl\_PIOut\_f32 (

)

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'PI' controllers output value.

<span id="page-57-0"></span>**8.5.4.8 Proportional, Integral & Differential controller**

float32 X\_f32,

float32 dT\_f32

1. 'PID' Controller - Type1 (Implicit type)

*Syntax* void Mfl\_PIDTyp1Calc (

)

*Service Name* Mfl\_PIDTyp1Calc

This routine is a combination of Proportional, integral & differential controller

[Mfl\\_StatePID\\_Type\\*](#page-31-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-32-1) Param\_cpst,

dT\_f32 Sample Time

*Parameters (out)* State\_cpst Pointer to the internal state structure.

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure

5

58 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Return value* float32 Return 'PI' controller output value

[const Mfl\\_StatePI\\_Type\\*](#page-31-0) State\_cpst

4 *Description* This routine computes Proportional plus integral plus derivative controller (implicit type) output

Yn=Yn-1+ K \* (1 + Tv/dT) \* Xn- K \*(1 - dT/Tn + 2Tv/dT) \* Xn-1 + K \* (Tv/dT) \* Xn-2

calc2 = Param\_cpst->K\_C \* (1 - dT\_f32 \* Param\_cpst->Tnrec\_C + 2 \* t\_val) \* State\_

59 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

value using differential equation

*Available via* Mfl.h

This derives implementation:

calc1 = Param\_cpst->K\_C \* (1 + t\_val) \* X\_f32

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

Current input value X\_f32 shall be stored to State\_cpst->X1.

1. 'PID' Controller - Type1 with limitation (Implicit type)

**[SWS\_Mfl\_00093]** d

**[SWS\_Mfl\_00094]** d

**[SWS\_Mfl\_00095]** d

State\_cpst->X1 = X\_f32

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

c*()*

cpst->X1

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00340]** d

*Service ID [hex]* 0xC5 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

This derives implementation:

calc1 = Param\_cpst->K\_C \* (1 + t\_val) \* X\_f32

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Limit output value with maximum and minimum controller limits.

**[SWS\_Mfl\_00341]** d

**[SWS\_Mfl\_00342]** d

*Parameters (in)*

c*()*

cpst->X1

c*()*

*Service Name* Mfl\_PIDTyp1LimCalc

*Syntax* void Mfl\_PIDTyp1LimCalc (

)

float32 X\_f32,

float32 dT\_f32

[Mfl\\_StatePID\\_Type\\*](#page-31-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-32-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-32-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

value using differential equation

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral plus derivative controller (implicit type) output

Yn=Yn-1+ K \* (1 + Tv/dT) \* Xn- K \*(1 - dT/Tn + 2Tv/dT) \* Xn-1 + K \* (Tv/dT) \* Xn-2

calc2 = Param\_cpst->K\_C \* (1 - dT\_f32 \* Param\_cpst->Tnrec\_C + 2 \* t\_val) \* State\_

60 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

*Service Name* Mfl\_PIDTyp2Calc

*Syntax* void Mfl\_PIDTyp2Calc (

)

1. 'PID' Controller - Type2 (Explicit type)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X\_f32,

float32 dT\_f32

[Mfl\\_StatePID\\_Type\\*](#page-31-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-32-1) Param\_cpst,

dT\_f32 Sample Time

*Parameters (out)* State\_cpst Pointer to the internal state structure

value using differential equation

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure

*Description* This routine computes Proportional plus integral plus derivative controller (explicit type) output

Yn = Yn-1 + K \* (1 + dT/Tn+ Tv/dT) \* Xn- K \*(1 + 2Tv/dT) \* Xn-1+ K \* (Tv/dT) \* Xn-2

calc1 = Param\_cpst->K\_C \* (1 + dT\_f32 \* Param\_cpst->Tnrec\_C + t\_val) \* X\_f32

61 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00343]** d

**[SWS\_Mfl\_00344]** d

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00096]** d

*Service ID [hex]* 0x3B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00097]** d

*Parameters (in)*

c*()*

c*()*

c*()*

c*()*

calc2 = Param\_cpst->K\_C \* (1 + 2 \* t\_val) \* State\_cpst->X1

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

Current input value X\_f32 shall be stored to State\_cpst->X1.

1. 'PID' Controller - Type2 with limitation (Explicit type)

float32 X\_f32,

float32 dT\_f32

[Mfl\\_StatePID\\_Type\\*](#page-31-2) State\_cpst, [const Mfl\\_ParamPID\\_Type\\*](#page-32-1) Param\_cpst, [const Mfl\\_Limits\\_Type\\*](#page-32-0) Limit\_cpst,

dT\_f32 Sample Time *Parameters (inout)* State\_cpst Pointer to the internal state structure

value using differential equation

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description* This routine computes Proportional plus integral plus derivative controller (explicit type) output

62 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00098]** d

**[SWS\_Mfl\_00099]** d

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00345]** d

*Service ID [hex]* 0xC6 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

*Parameters (in)*

c*()*

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

*Service Name* Mfl\_PIDTyp2LimCalc

*Syntax* void Mfl\_PIDTyp2LimCalc (

)

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Yn = Yn-1 + K \* (1 + dT/Tn+ Tv/dT) \* Xn- K \*(1 + 2Tv/dT) \* Xn-1+ K \* (Tv/dT) \* Xn-2

calc1 = Param\_cpst->K\_C \* (1 + dT\_f32 \* Param\_cpst->Tnrec\_C + t\_val) \* X\_f32

calc2 = Param\_cpst->K\_C \* (1 + 2 \* t\_val) \* State\_cpst->X1

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

63 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Current input value X\_f32 shall be stored to State\_cpst->X1.

This routine can be realised using inline function.c*()*

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

**[SWS\_Mfl\_00346]** d

**[SWS\_Mfl\_00347]** d

**[SWS\_Mfl\_00348]** d

**[SWS\_Mfl\_00349]** d

State\_cpst->X1 = X\_f32

1. Set 'PID' State Value

c*()*

c*()*

c*()*

This derives implementation:

**[SWS\_Mfl\_00100]** d

*Service ID [hex]* 0x3C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

State\_cpst->X2 = X2\_f32

**[SWS\_Mfl\_00103]** d

1. Set 'PID' Parameters

*Service Name* Mfl\_PIDSetParam

*Syntax* void Mfl\_PIDSetParam (

)

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

Initialisation of input state variable X2.

This routine can be realised using inline function.c*()*

float32 K\_f32, float32 Tv\_f32, float32 Tnrec\_f32

[Mfl\\_ParamPID\\_Type\\*](#page-32-1) Param\_cpst,

5

64 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00101]** d

**[SWS\_Mfl\_00102]** d

*Parameters (in)*

c*()*

c*()*

*Service Name* Mfl\_PIDSetState

*Syntax* void Mfl\_PIDSetState (

)

[Mfl\\_StatePID\\_Type\\*](#page-31-2) State\_cpst,

X1\_f32 Initial value for input state X2\_f32 Initial value for input state

Y1\_f32 Initial value for output state

float32 X1\_f32, float32 X2\_f32, float32 Y1\_f32

*Parameters (out)* State\_cpst Pointer to internal state structure

*Description* The routine initialises internal state variables of a PID element.

4

K\_f32 Amplification factor

Tnrec\_f32 Reciprocal follow-up timer

Tv\_f32 Lead Time

*Parameters (out)* Param\_cpst Pointer to internal parameter structure

*Description* The routine sets the parameter structure of a PID element.

**[SWS\_Mfl\_00105]** dInitialisation of lead time state variable

Initialisation of reciprocal follow up time state variable

This routine can be realised using inline function.c*()*

*Parameters (in)* State\_cpst Pointer to state structure

*Description* This routine returns 'PID' controllers output value.

*Return value* float32 Return 'PID' controller output value

[const Mfl\\_StatePID\\_Type\\*](#page-31-2) State\_cpst

65 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Service ID [hex]* 0x3D *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Initialisation of amplification factor.

Param\_cpst->Tnrec\_C = Tnrec\_f32

*Service Name* Mfl\_PIDOut\_f32

*Syntax* float32 Mfl\_PIDOut\_f32 (

)

Param\_cpst->K\_C = K\_f32c*()*

Param\_cpst->Tv\_C = Tv\_f32

**[SWS\_Mfl\_00104]** d

**[SWS\_Mfl\_00106]** d

1. Get 'PID' output

*Service ID [hex]* 0x3E *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

c*()*

**[SWS\_Mfl\_00107]** d

*Parameters (in)*

c*()*

c*()*

**[SWS\_Mfl\_00108]** d

**[SWS\_Mfl\_00110]** d

c*()*

c*()*

c*()*

c*()*

Output value = State\_cpst->Y1

<span id="page-65-0"></span>**8.5.5 Magnitude and Sign**

*Service Name* Mfl\_Abs\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00111]** d

ValAbs = | ValValue |

**[SWS\_Mfl\_00112]** d

*Service Name* Mfl\_Sign\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x41

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00113]** d

*Syntax* sint8 Mfl\_Sign\_f32 (

)

*Syntax* float32 Mfl\_Abs\_f32 (

)

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Absolute value of operand.

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* sint8 Integer representing the sign of the operand.

*Description* Returns the sign of the argument (ValSign), determined according to the following equation.

66 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

equation.

*Description* Returns the absolute value of the argument (ValAbs), determined according to the following

ValSign = 1, ValValue > 0.0

ValSign = 0, ValValue == 0.0

ValSign = -1, ValValue < 0.0

*Service Name* Mfl\_Max\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00117]** d

*Syntax* float32 Mfl\_Max\_f32 (

)

float32 ValValue1, float32 ValValue2

*Parameters (in)* ValValue1 Floating-point operand.

following equation.

ValMax = ValValue1, ValValue1 ≥ ValValue2

ValMax = ValValue2, ValValue1 < ValValue2

*Return value* float32 Maximum value of two arguments.

ValValue2 Floating-point operand.

*Description* Returns the value of the larger of the two arguments (ValMax), determined according to the

67 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00114]** d

**[SWS\_Mfl\_00115]** d

<span id="page-66-0"></span>**8.5.6 Limiting**

**[SWS\_Mfl\_00116]** d

c*()*

c*()*

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00118]** d

*Service Name* Mfl\_Min\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Min = Value1, Value1 ≤ Value2

Min = Value2, Value1 > Value2

*Service Name* Mfl\_RateLimiter\_f32

*Syntax* float32 Mfl\_RateLimiter\_f32 (

*Return value* float32 Limited value.

if ( newval > oldval ) and (( newval - oldval ) > maxdif )

*Description* An increasing value and decreasing value is rate limited by maxdif

)

float32 newval, float32 oldval, float32 maxdif

newval Variable to be limited. oldval Previous value of newval.

68 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

maxdif Absolute maximum difference allowed between previous value (oldval) and the current value (newval).

**[SWS\_Mfl\_00119]** d

**[SWS\_Mfl\_00120]** d

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00121]** d

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

*Syntax* float32 Mfl\_Min\_f32 (

)

float32 Value1, float32 Value2

*Parameters (in)* Value1 Floating-point operand.

following equation.

*Return value* float32 Minimum value of two arguments.

Value2 Floating-point operand.

*Description* Returns the value of the smaller of the two arguments (Min), determined according to the

Result = oldval + maxdif

Result = oldval - maxdif

Result = newval

**[SWS\_Mfl\_00122]** d

*Service Name* Mfl\_Limit\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

newVal = lowLim, val ≤ lowLim

newVal = upLim, val ≥ upLim

newVal = val, lowLim < val < upLim

**[SWS\_Mfl\_00123]** d

*Parameters (in)*

c*()*

c*()*

*Syntax* float32 Mfl\_Limit\_f32 (

)

else

c*()*

else if ( newval < oldval ) and (( oldval - newval ) > maxdif )

float32 val, float32 lowLim, float32 upLim

*Return value* float32 Limited value.

val Quantity to be bounded.

*Description* Returns the bounded value (newVal), determined according to the following equation.

69 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

lowLim Lower bound. lowLim shall not be strictly greater than upLim.

upLim Upper bound. upLim shall not be strictly lower than lowLim.

<span id="page-69-0"></span>**8.5.7 Logarithms and Exponentials**

*Syntax* float32 Mfl\_Pow\_f32 (

)

float32 ValBase, float32 ValExp

*Return value* float32 ValBase raised to ValExp power.

If ValExp = 0, and ValBase = 0, ValResult = 1, ( 00 = 1)

If ValBase = 0 and ValExp <> 0, ValResult = 0, ( 0ValExp = 0)

*Parameters (in)* ValBase Base to be raised to an exponent. Valid range:ValBase > 0.0 ValExp Exponent by which to raise the base.

*Description* Returns the ValBase raised to ValExp power, determined according to the following equation.

If ValBase and ValExp are having maximum value of type float32, the return value will

70 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Service Name* Mfl\_Pow\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

ValResult = ValBaseValExp

**[SWS\_Mfl\_00131]** d

**[SWS\_Mfl\_00132]** d

**[SWS\_Mfl\_00133]** d

be toward positive infinity.

c*()*

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00130]** d

**[SWS\_Mfl\_00135]** d

*Service Name* Mfl\_Sqrt\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x51

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00136]** d

ValSqrt = ValValue1/2

**[SWS\_Mfl\_00137]** d

**[SWS\_Mfl\_00140]** d

*Service Name* Mfl\_Exp\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00141]** d

ValExp = eValValue

*Syntax* float32 Mfl\_Exp\_f32 (

)

c*()*

c*()*

c*()*

c*()*

c*()*

*Syntax* float32 Mfl\_Sqrt\_f32 (

)

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 Square root of ValValue

ValValue shall be passed as positive value. (ValValue ≥ 0)

float32 ValValue

*Parameters (in)* ValValue Floating-point operand.

*Return value* float32 e raised to ValValue power

equation.

*Description* Returns the exponential of the operand (ValExp), determined according to the following

71 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

equation

*Description* Returns the square root of the operand (ValSqrt), determined according to the following

**[SWS\_Mfl\_00142]** d

c*()*

Call the function with input value in the range [-24PI, +24PI]

72 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00145]** d

*Service Name* Mfl\_Log\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00146]** d

**[SWS\_Mfl\_00147]** d

<span id="page-72-0"></span>**8.5.8 Trigonometry**

**[SWS\_Mfl\_00150]** d

*Service Name* Mfl\_Sin\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00151]** d

*Syntax* float32 Mfl\_Sin\_f32 (

)

float32 value

*Parameters (in)* value angle in radians

*Description* Calculates the sine of the argument.

*Return value* float32 result = sine ( value )

73 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

ValLog = loge(ValValue)

ValValue shall be passed as > 0 value.

c*()*

c*()*

c*()*

c*()*

*Syntax* float32 Mfl\_Log\_f32 (

)

float32 ValValue

*Return value* float32 Natural log of ValValue

following equation.

*Parameters (in)* ValValue Floating-point operand. Valid range: ValValue > 0.0

*Description* Returns the natural (base-e) logarithm of the operand (ValLog), determined according to the

Result: result = sine ( value )

Call the function with input value in the range [-24PI, +24PI]

float32 value

*Parameters (in)* value angle in radians

*Description* Calculates the cosine of the argument.

*Return value* float32 result = cosine ( value )

Call the function with input value in the range [-24PI, +24PI]

float32 value

*Parameters (in)* value angle in radians

*Return value* float32 result = tangent( value )

5

74 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00152]** d

**[SWS\_Mfl\_00155]** d

*Service Name* Mfl\_Cos\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Result: result = cosine ( value )

*Service Name* Mfl\_Tan\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x57

*Parameters (inout)* None *Parameters (out)* None

*Syntax* float32 Mfl\_Tan\_f32 (

)

**[SWS\_Mfl\_00156]** d

**[SWS\_Mfl\_00157]** d

**[SWS\_Mfl\_00160]** d

*Syntax* float32 Mfl\_Cos\_f32 (

)

c*()*

c*()*

c*()*

c*()*

c*()*

4

75 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Description* Calculates the tangent of the argument.

Call the function with input value in the range [-24PI, +24PI]

*Available via* Mfl.h

Result: result = tangent( value )

**[SWS\_Mfl\_00161]** d

**[SWS\_Mfl\_00163]** d

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00165]** d

*Service Name* Mfl\_arcSin\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00167]** d

**[SWS\_Mfl\_00168]** d

**[SWS\_Mfl\_00350]** d

Range of the value shall be [-1, +1]

Replacement routine : Mfl\_ArcSin\_f32"

*Syntax* float32 Mfl\_ArcSin\_f32 (

)

float32 value

*Parameters (in)* value The value whose arc sine is to be returned

*Return value* float32 The arc sine of the argument, in radians *Description* Returns the arc sine of an angle, in the range of -pi/2 through pi/2.

*Service Name* Mfl\_ArcSin\_f32

*Service ID [hex]* 0xBC *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00352]** d

c*()*

c*()*

c*()*

c*()*

release

*Syntax* float32 Mfl\_arcSin\_f32 (

)

If the argument is zero, then the result is a zero.

float32 value

*Parameters (in)* value The value whose arc sine is to be returned

*Return value* float32 The arc sine of the argument, in radians *Description* Returns the arc sine of an angle, in the range of -pi/2 through pi/2.

Note : "This routine (Mfl\_arcSin\_f32) is depreciated and will not be supported in future

76 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

If the argument is zero, then the result is a zero.

c*()*

c*()*

c*()*

c*()*

release

**[SWS\_Mfl\_00353]** d

**[SWS\_Mfl\_00170]** d

*Service ID [hex]* 0x59

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Range of the value shall be [-1, +1]

Replacement routine : Mfl\_ArcCos\_f32"

*Syntax* float32 Mfl\_ArcCos\_f32 (

)

float32 value

*Parameters (in)* value The value whose arc cosine is to be returned

*Return value* float32 The arc cosine of the argument, in radians

5

77 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Service Name* Mfl\_ArcCos\_f32

*Service ID [hex]* 0xBD *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

**[SWS\_Mfl\_00172]** d

**[SWS\_Mfl\_00354]** d

Range of the value shall be [-1, +1]

*Service Name* Mfl\_arcCos\_f32

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* float32 Mfl\_arcCos\_f32 (

)

float32 value

*Parameters (in)* value The value whose arc cosine is to be returned

*Return value* float32 The arc cosine of the argument, in radians *Description* Returns the arc cosine of an angle, in the range of 0.0 through pi.

Note : "This routine (Mfl\_arcCos\_f32) is depreciated and will not be supported in future

4

*Description* Returns the arc cosine of an angle, in the range of 0.0 through pi.

*Available via* Mfl.h

Range of the value shall be [-1, +1]

*Service Name* Mfl\_arcTan\_f32

*Service ID [hex]* 0x5A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00177]** d

**[SWS\_Mfl\_00357]** d

*Syntax* float32 Mfl\_arcTan\_f32 (

)

Replacement routine : Mfl\_ArcTan\_f32"

*Syntax* float32 Mfl\_ArcTan\_f32 (

)

float32 value

*Parameters (in)* value The value whose arc tan is to be returned.

*Service Name* Mfl\_ArcTan\_f32

*Service ID [hex]* 0xBE *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

float32 value

*Parameters (in)* value The value whose arc tan is to be returned.

*Return value* float32 the arc tan of the argument, in radians *Description* Returns the arc tangent of an angle, in the range of -pi/2 through pi/2.

If the argument is zero, then the result is a zero with the same sign as the argument.

Note : "This routine (Mfl\_arcTan\_f32) is depreciated and will not be supported in future

5

78 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00356]** d

**[SWS\_Mfl\_00175]** d

c*()*

c*()*

c*()*

c*()*

release

4

If the argument is zero, then the result is a zero with the same sign as the argument.

*Return value* float32 the arc tan of the argument, in radians *Description* Returns the arc tangent of an angle, in the range of -pi/2 through pi/2.

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00359]** d

**[SWS\_Mfl\_00180]** d

*Service ID [hex]* 0x5B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00182]** d

**[SWS\_Mfl\_00183]** d

Z = X2\_f32 / X1\_f32

Result = Z / (1.0 + (0.28 \* Zˆ2))

Result = (pi / 2) - (Z / (Zˆ2 + 0.28))

if (Z > 1) Then

if (Z < 1) Then

future release

*Service Name* Mfl\_arcTan2\_f32

*Syntax* float32 Mfl\_arcTan2\_f32 (

)

*Parameters (in)* X1\_f32 Input value 1

float32 X1\_f32, float32 X2\_f32

X2\_f32 Input value 2

*Return value* float32 Returns arctan for inputs X1\_f32 & X2\_f32

If the argument is zero, then the result is a zero with the same sign as the argument.

Note : "This routine (Mfl\_arcTan2\_f32) is depreciated and will not be supported in

79 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Description* Returns the arc tangent of an angle, in the range of [-pi to pi]

c*()*

c*()*

c*()*

c*()*

c*()*

Replacement routine : Mfl\_ArcTan2\_f32"

*Syntax* float32 Mfl\_ArcTan2\_f32 (

)

float32 y, float32 x

*Parameters (in)* y y coordinate

x x coordinate

*Return value* float32 Returns arctan for inputs y and x *Description* Returns the arc tangent of an angle, in the range of [-pi to pi]

*Service Name* Mfl\_ArcTan2\_f32

**[SWS\_Mfl\_00360]** d

*Service ID [hex]* 0xBF *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

If the x coordinate is zero, then check

**[SWS\_Mfl\_00362]** d

if(y > 0.0) then

if(y = 0.0) then

if(y < 0.0) then

**[SWS\_Mfl\_00363]** d

Result = Z / (1.0 + (0.28 \* Zˆ2))

Result = (pi / 2) - (Z / (Zˆ2 + 0.28))

Result = (y < 0.0f) ? Result - PI : Result + PI

80 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

if (|Z| < 1) Then

if (x < 0.0f) Then

Return PI/2

Return Zero

Return -PI/2

c*()*

Z = y / x

Else

c*()*

if ( y < 0.0f ) Result = Result - PI;

*Service Name* Mfl\_Average\_f32\_f32

*Syntax* float32 Mfl\_Average\_f32\_f32 (

*Parameters (in)* value1 Input value1

*Description* The routine returns average value.

)

float32 value1, float32 value2

*Return value* float32 Return value of the function

value2 Input value2

c*()*

c*()*

c*()*

<span id="page-80-0"></span>**8.5.9 Average**

**[SWS\_Mfl\_00190]** d

*Service ID [hex]* 0x61

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Output = (Value1 + Value2 ) / 2

*Service Name* Mfl\_ArrayAverage\_f32\_f32

)

*Syntax* float32 Mfl\_ArrayAverage\_f32\_f32 (

uint32 Count

*Parameters (in)* Array Pointer to an array

const float32\* Array,

Count Number of array elements

5

81 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00191]** d

<span id="page-80-1"></span>**8.5.10 Array Average**

*Service ID [hex]* 0x65

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_Mfl\_00192]** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

*Return value* float32 Return value of the function

*Description* The routine returns average value of an array.

Output = (Array[0] + Array[1]+\_ \_ Array[N-1] ) / N

*Syntax* float32 Mfl\_Hypot\_f32f32\_f32 (

)

float32 x\_value, float32 y\_value

*Return value* float32 Return value of the function

Result = square\_root ( x\_value \* x\_value + y\_value \* y\_value)

*Description* This service computes the length of a vector

This service computes the length of a vector:

*Parameters (in)* x\_value First argument Recommended input range: [-24PI, +24PI]

In case of a change of the input value, the ramp output value follows the input value

82 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

y\_value Second argument Recommended input range [-24PI, +24PI]

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00193]** d

<span id="page-81-0"></span>**8.5.11 Hypotenuse**

**[SWS\_Mfl\_00195]** d

*Service ID [hex]* 0x70

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00196]** d

<span id="page-81-1"></span>**8.5.12 Ramp routines**

with a specified limited slope.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_Hypot\_f32f32\_f32

c*()*

c*()*

c*()*

c*()*

Mfl\_ParamRamp\_Type and Mfl\_StateRamp\_Type are the data types for storing ramp parameters. Usage of Switch-Routine and Jump-Routine is optional based on the functionality requirement. Usage of Switch-Routine, Jump-Routine, Calc-Routine and Out-

*Comment* Positive slope for ramp in absolute value

*Comment* Negative slope for ramp in absolute value

Method have the following precondition concerning the sequence of the calls.

• [Mfl\\_RampCalcSwitch](#page-89-0)

• [Mfl\\_RampCalcJump](#page-87-1)

• [Mfl\\_RampOut\\_f32](#page-86-1)

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00833]** d

*Kind* Structure

*Available via* Mfl.h

Structure definition for function argument

<span id="page-82-1"></span>SlopePos\_f32

SlopeNeg\_f32

*Description* Structure definition for Ramp routine

<span id="page-82-0"></span>State\_f32

Dir\_s8

Switch\_s8

*Description* Structure definition for Ramp routine

*Type* float32

*Type* float32

*Type* float32

*Type* sint8

*Type* sint8

*Comment* State of the ramp

*Comment* Ramp direction

*Comment* Position of switch

83 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Name* Mfl\_ParamRamp\_Type

*Name* Mfl\_StateRamp\_Type

• [Mfl\\_RampCalc](#page-83-1)

**[SWS\_Mfl\_00200]** d

*Elements*

c*()*

c*()*

*Elements*

<span id="page-83-0"></span>**8.5.12.1 Ramp routine**

*Service ID [hex]* 0x90

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00835]** d

>State\_f32 = X\_f32.

**[SWS\_Mfl\_00202]** d

**[SWS\_Mfl\_00203]** d

if (State\_cpst->Dir\_s8 == RISING)

if (State\_cpst->Dir\_s8 == FALLING)

*Parameters (in)*

c*()*

c*()*

f32)

c*()*

f32)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_RampCalc

*Syntax* void Mfl\_RampCalc (

)

<span id="page-83-1"></span>float32 X\_f32,

float32 dT\_f32

*Parameters (inout)* State\_cpst Pointer to state structure

[Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpst, [const Mfl\\_ParamRamp\\_Type\\*](#page-82-1) Param\_cpcst,

dT\_f32 Sample Time

X\_f32 Target value for the ramp to reach Param\_cpcst Pointer to parameter structure

*Description* The ramp output value increases or decreases a value with slope \* dT\_f32 depending if (State\_ cpst->State\_f32 > X\_f32) or (State\_cpst->State\_f32 < X\_f32).

If the ramp state State\_cpst->State\_f32 has reached or crossed the target value X\_ f32 while the direction of the ramp had been RISING/FALLING, then set State\_cpst-

State\_cpst->State\_f32 = State\_cpst->State\_f32 + (Param\_cpcst->SlopePos\_f32 \* dT\_

State\_cpst->State\_f32 = State\_cpst->State\_f32 - (Param\_cpcst->SlopeNeg\_f32 \* dT\_

84 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

If ramp direction is rising then ramp increases a value with slope \* dT\_f32

If ramp direction is falling then ramp decreases a value with slope \* dT\_f32

**[SWS\_Mfl\_00201]** d

Direction of the ramp is stored so that a change of the target can be recognized and

the output will follow immediately to the new target value.

State\_cpst->Dir\_s8 states are: RISING, FALLING, END.

Comparison of State and Target decides ramp direction.

If(State\_cpst->State\_f32 > X\_f32) then State\_cpst->Dir\_s8 = FALLING

If(State\_cpst->State\_f32 < X\_f32) then State\_cpst->Dir\_s8 = RISING

If(State\_cpst->State\_f32 == X\_f32) then State\_cpst->Dir\_s8 = END

[Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpst,

float32 Val\_f32

*Parameters (in)* Val\_f32 Initial value for state variable *Parameters (inout)* State\_cpst Pointer to the state structure

*Description* Initializes the state, direction and switch parameters for the ramp.

ramp direction states: RISING = 1, FALLING = -1, END = 0c*()*

Ramp direction is initialised with END value. User has no possibility to change or

85 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00204]** d

**[SWS\_Mfl\_00205]** d

<span id="page-84-0"></span>**8.5.12.2 Ramp Initialisation**

*Service Name* Mfl\_RampInitState

*Syntax* void Mfl\_RampInitState (

)

**[SWS\_Mfl\_00208]** d

*Service ID [hex]* 0x91

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00209]** d

modify ramp direction.

**[SWS\_Mfl\_00275]** d

For example:

State\_cpst->Dir\_s8 = END

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

c*()*

Initialisation of switch variable. User has no possibility to change or modify switch

switch states: TARGET\_A = 1, TARGET\_B = -1, OFF = 0c*()*

[Mfl\\_ParamRamp\\_Type\\*](#page-82-1) Param\_cpst, float32 SlopePosVal\_f32, float32 SlopeNegVal\_f32

SlopeNegVal\_f32 Negative slope value

*Description* Sets the slope parameter for the ramp provided by the structure Mfl\_ParamRamp\_Type.

86 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Initialisation of state variable

**[SWS\_Mfl\_00276]** d

initialization value.

For example:

c*()*

State\_cpst ->State\_f32 = Val\_f32

State\_cpst->Switch\_s8 = OFF

<span id="page-85-0"></span>**8.5.12.3 Ramp Set Slope**

*Service ID [hex]* 0x92

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00211]** d

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mfl\_RampSetParam

*Syntax* void Mfl\_RampSetParam (

)

Sets positive and negative ramp slopes.

Param\_cpst->SlopePos\_f32 = SlopePosVal\_f32

Param\_cpst->SlopeNeg\_f32 = SlopeNegVal\_f32

*Parameters (in)* SlopePosVal\_f32 Positive slope value

*Parameters (out)* Param\_cpst Pointer to parameter structure

**[SWS\_Mfl\_00210]** d

<span id="page-86-0"></span>**8.5.12.4 Ramp Out routine**

*Service Name* Mfl\_RampOut\_f32

*Syntax* float32 Mfl\_RampOut\_f32 (

*Parameters (in)* State\_cpcst Pointer to the state value

*Description* Returns the internal state of the ramp element.

*Return value* float32 Internal state of the ramp element

)

Return Value = State\_cpcst->State\_f32

<span id="page-86-1"></span>[const Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpcst

87 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00212]** d

*Service ID [hex]* 0x93

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00213]** d

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-87-0"></span>**8.5.12.5 Ramp Jump routine**

*Service Name* Mfl\_RampCalcJump

*Syntax* void Mfl\_RampCalcJump (

)

<span id="page-87-1"></span>float32 X\_f32,

*Parameters (in)* X\_f32 Target value for ramp to jump *Parameters (inout)* State\_cpst Pointer to the state value

functionality is untouched.

standard ramp behaviour.

[Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpst

*Description* This routine works in addition to main ramp function Mfl\_RampCalc to provide a faster adaption

If target value changes to a value contrary to current ramp direction and ramp has not reached its old target value then ramp state jumps to new target value immediately.

Otherwise the previous values of State\_cpst->Dir\_s8 and State\_cpst->State\_f32

88 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

to target value. If ramp is still rising (or falling) and target value is not reached, then input value of ramp jumps to a lower (or higher) value of current ramp state, ramp will jump to that value immediately. This functionality is helpful if input target value of ramp changes its direction often and significantly and ramp should reach target value faster than without that functionality. If the target is reached or the target does not change its direction, the standard behaviour of ramp

In general, this routine decides whether a jump has to be done or not, if there is a change in the target. After a call to this function, Mfl\_RampCalc function shall be called to execute the

**[SWS\_Mfl\_00214]** d

*Service ID [hex]* 0x94

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

State\_cpst->State\_f32 = X\_f32

State\_cpst->Dir\_s8 = END

**[SWS\_Mfl\_00215]** d

should be kept.

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-88-0"></span>**8.5.12.6 Ramp switch routine**

*Service Name* Mfl\_RampCalcSwitch\_f32

)

*Syntax* float32 Mfl\_RampCalcSwitch\_f32 (

float32 Xa\_f32, float32 Xb\_f32,

float32 dT\_f32

[Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpst, [const Mfl\\_ParamRamp\\_Type\\*](#page-82-1) Param\_cpcst,

dT\_f32 Sample Time

*Description* This routine switches ramp between two target values based on the Switch value.

If ramp is active then ramp will change to reach selected target with defined slope.

then State\_cpst->State\_f32 = State\_cpst->State\_f32 + (Param\_cpcst->SlopePos\_f32

89 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Parameters (inout)* State\_cpst Pointer to actual value of the ramp

*Return value* float32 Returns the actual state of the ramp

If (State\_cpst->Switch\_s8 == TARGET\_A), target = Xa\_f32

If (State\_cpst->Switch\_s8 == TARGET\_B), target = Xb\_f32

State\_cpst->Dir\_s8 holds direction information

Ramp direction status: RISING, FALLING, END

Xa\_f32 Target value for the ramp to reach if switch is in position 'A' Xb\_f32 Target value for the ramp to reach if switch is in position 'B' Param\_cpcst Pointer to the parameter structure which contains the positive and negative slope of the ramp

**[SWS\_Mfl\_00216]** d

*Service ID [hex]* 0x95

*Parameters (out)* None

*Available via* Mfl.h

Switch decides target to select.

**[SWS\_Mfl\_00217]** d

**[SWS\_Mfl\_00218]** d

**[SWS\_Mfl\_00219]** d

if (State\_cpst->Dir\_s8 == RISING)

else if (State\_cpst->Dir\_s8 == FALLING)

*Parameters (in)*

c*()*

c*()*

c*()*

\* dT\_f32)

*Sync/Async* Synchronous *Reentrancy* Reentrant

then State\_cpst->State\_f32 = State\_cpst->State\_f32 - (Param\_cpcst->SlopeNeg\_f32 \*

Once ramp value reaches the selected target value, the ramp direction status is

If the ramp has reached its destination and no change of switch occurs, the output

Note : "This routine (Mfl\_RampCalcSwitch\_f32) is depreciated and will not be sup-

State\_cpst->State\_f32 = target value which is decided by State\_cpst->Switch\_s8.

dT\_f32)

**[SWS\_Mfl\_00220]** d

**[SWS\_Mfl\_00221]** d

**[SWS\_Mfl\_00222]** d

ported in future release.

*Service ID [hex]* 0xCA *Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_Mfl\_00369]** d

State\_cpst->Dir\_s8 == END

value follows the actual target value.

If(State\_cpst->State\_f32 == target value)

Replacement routine : Mfl\_RampCalcSwitch "

*Syntax* float32 Mfl\_RampCalcSwitch (

)

<span id="page-89-0"></span>float32 Xa\_f32, float32 Xb\_f32, boolean Switch,

*Service Name* Mfl\_RampCalcSwitch

Return\_value = Xa\_f32 (if State\_cpst->Switch\_s8 is TARGET\_A)

Return\_value = Xb\_f32 (if State\_cpst->Switch\_s8 is TARGET\_B)

Calculated ramp value shall be stored to State\_cpst->State\_f32 variable.

[Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpst

*Parameters (in)* Xa\_f32 Target value for the ramp to reach if switch is in position 'A' 5

90 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

switched to END.

c*()*

c*()*

c*()*

c*()*

else if (State\_cpst->Dir\_s8 == END)

4

Switch Switch to decide target value

*Description* This routine switches between two target values for a ramp service based on a Switch

State\_cpst->Dir\_s8 shall be set to END to reset direction information in case of target

91 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Mfl\_RampCalcSwitch has to be called before Mfl\_RampCalc routine

*Parameters (inout)* State\_cpst Pointer to StateRamp structure

*Return value* float32 Returns the selected target value

parameter.

If Switch = TRUE, then Xa\_f32 is selected.

State\_cpst->Switch\_s8 is set to TARGET\_A

If Swtich = FALSE, then Xb\_f32 is selected.

State\_cpst->Switch\_s8 is set to TARGET\_B

State\_cpst->Dir\_s8 hold direction information

Parameter Switch decides which target value is selected.

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00370]** d

Return value = Xa\_f32

Return value = Xb\_f32

**[SWS\_Mfl\_00371]** d

**[SWS\_Mfl\_00372]** d

c*()*

c*()*

switch.

c*()*

c*()*

Xb\_f32 Target value for the ramp to reach if switch is in position 'B'

<span id="page-91-0"></span>**8.5.12.7 Get Ramp Switch position**

*Service Name* Mfl\_RampGetSwitchPos

)

*Syntax* boolean Mfl\_RampGetSwitchPos (

*Parameters (in)* State\_cpst Pointer to the state structure

*Return value* boolean return value TRUE or FALSE *Description* Gets the current switch position of ramp switch function.

function "Mfl\_RampCalcSwitch" or "Mfl\_RampCalc".

*Syntax* boolean Mfl\_RampCheckActivity (

*Parameters (in)* State\_cpst Pointer to the state structure

*Return value* boolean return value TRUE or FALSE

returns FALSE.

[const Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpst

Return value = TRUE if Switch position State\_cpst->Switch\_s8 = TARGET\_A

Return value = FALSE if Switch position State\_cpst->Switch\_s8 = TARGET\_B

[const Mfl\\_StateRamp\\_Type\\*](#page-82-0) State\_cpst

*Description* This routine checks the status of the ramp and returns a TRUE if the ramp is active, otherwise it

92 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Note: The function "Mfl\_RampGetSwitchPos" should be called only after calling the

**[SWS\_Mfl\_00223]** d

*Service ID [hex]* 0x96

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

<span id="page-91-1"></span>**8.5.12.8 Check Ramp Activity**

*Service Name* Mfl\_RampCheckActivity

)

**[SWS\_Mfl\_00224]** d

**[SWS\_Mfl\_00225]** d

*Service ID [hex]* 0x97

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_Mfl\_00226]** d

**[SWS\_Mfl\_00236]** d

*Service ID [hex]* 0xA0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00237]** d

**[SWS\_Mfl\_00238]** d

**[SWS\_Mfl\_00239]** d

switching point

*Parameters (in)*

c*()*

c*()*

c*()*

c*()*

<span id="page-92-0"></span>**8.5.13 Hysteresis routines**

<span id="page-92-1"></span>**8.5.13.1 Hysteresis center half delta**

*Service Name* Mfl\_HystCenterHalfDelta\_f32\_u8

)

*Syntax* boolean Mfl\_HystCenterHalfDelta\_f32\_u8 ( float32 X, float32 center, float32 halfDelta, uint8\* State

*Parameters (inout)* State Pointer to state value

X Input value

*Description* Hysteresis with center and left and right side halfDelta switching point.

center Center of hysteresis range

halfDelta Half width of hysteresis range

Return value is TRUE if input is greater then center plus halfDelta switching point.

Return value is FALSE if input is less then center minus halfDelta switching point.

Return value is former state value if input is in the range of halfDelta around the center

93 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

c*()*

return value = TRUE, if Ramp is active (State\_cpst->Dir\_s8 != END)

return value = FALSE, if Ramp is inactive (State\_cpst->Dir\_s8 == END)

<span id="page-93-0"></span>**8.5.13.2 Hysteresis left right**

*Service Name* Mfl\_HystLeftRight\_f32\_u8

)

*Syntax* boolean Mfl\_HystLeftRight\_f32\_u8 ( float32 X, float32 Lsp, float32 Rsp, uint8\* State

*Parameters (inout)* State Pointer to state value

*Description* Hysteresis with left and right switching point.

X Input value

Return value is TRUE if input is greater then right switching point.

Return value is FALSE if input is less then left switching point.

Lsp Left switching point

Rsp Right switching point

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

Return value is former state value if input is between left and right switching points

94 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00241]** d

*Service ID [hex]* 0xA3 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00242]** d

**[SWS\_Mfl\_00243]** d

**[SWS\_Mfl\_00244]** d

*Parameters (in)*

c*()*

c*()*

c*()*

c*()*

<span id="page-94-0"></span>**8.5.13.3 Hysteresis delta right**

*Service Name* Mfl\_HystDeltaRight\_f32\_u8

)

*Syntax* boolean Mfl\_HystDeltaRight\_f32\_u8 ( float32 X, float32 Delta, float32 Rsp, uint8\* State

*Parameters (inout)* State Pointer to state value

X Input value

*Description* Hysteresis with right switching point and delta to left switching point

Return value is TRUE if input is greater then right switching point.

Return value is FALSE if input is less then right switching point minus delta.

Return value is former state value if input is between right switching points and right

95 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Delta Left switching point = rsp - delta

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

Rsp Right switching point

**[SWS\_Mfl\_00246]** d

*Service ID [hex]* 0xA5 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00247]** d

**[SWS\_Mfl\_00248]** d

**[SWS\_Mfl\_00249]** d

minus delta.

*Parameters (in)*

c*()*

c*()*

c*()*

c*()*

<span id="page-95-0"></span>**8.5.13.4 Hysteresis left delta**

*Service Name* Mfl\_HystLeftDelta\_f32\_u8

)

*Syntax* boolean Mfl\_HystLeftDelta\_f32\_u8 ( float32 X, float32 Lsp, float32 Delta, uint8\* State

*Parameters (inout)* State Pointer to state value

X Input value

*Description* Hysteresis with left switching point and delta to right switching point.

Return value is FALSE if input is less then left switching point.

Lsp Left switching point

Return value is TRUE if input is greater then left switching point plus delta.

Delta Right switching point = lsp + delta

*Return value* boolean Returns TRUE or FALSE depending of input value and state value

Return value is former state value if input is between left switching points and left plus

96 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

**[SWS\_Mfl\_00251]** d

*Service ID [hex]* 0xA7 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00252]** d

**[SWS\_Mfl\_00253]** d

**[SWS\_Mfl\_00254]** d

*Parameters (in)*

c*()*

c*()*

c*()*

delta.

c*()*

<span id="page-96-0"></span>**8.5.14 Mfl\_DeadTime**

*Service ID [hex]* 0xAA *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00257]** d

**[SWS\_Mfl\_00258]** d

**[SWS\_Mfl\_00259]** d

*Kind* Structure

Structure definition for function argument

*Name* Mfl\_DeadTimeParam\_Type

<span id="page-96-1"></span>dsintStatic

\*lszStatic

\*dtbufBegStatic

*Type* float32

*Type* float32

in case high delay time.

*Parameters (in)*

c*()*

c*()*

c*()*

*Elements*

*Service Name* Mfl\_DeadTime\_f32\_f32

)

*Syntax* float32 Mfl\_DeadTime\_f32\_f32 ( float32 X,

> float32 DelayTime, float32 StepTime,

[Mfl\\_DeadTimeParam\\_Type\\*](#page-96-1) Param

X Input value

StepTime Sample time

Buffer size shall be configured as per the delay time range requirement.

*Comment* Time since the last pack was written

5

97 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Comment* Pointer to actual buffer position

*Description* This routine returns input value with specified delay time.

DelayTime Time to be delayed

*Parameters (inout)* Param Pointer to parameter structure of type Mfl\_DeadTimeParam\_Type

*Return value* float32 Returns the actual state of the dead time element as sint16 value

Buffer data stores input samples hence reproduced output signal will reduce samples

**[SWS\_Mfl\_00256]** d

4

c*()* "Note: This routine (Mfl\_DeadTime\_f32\_f32) is depreciated and will not be sup-

*Type* float32

*Type* float32

\*dtbufEndStatic

*Description* Structure definition for Dead Time routine

*Available via* Mfl.h

ported in future release."

<span id="page-97-0"></span>**8.5.15 Debounce routines**

*Service Name* Mfl\_Debounce\_u8\_u8

*Syntax* boolean Mfl\_Debounce\_u8\_u8 (

)

value.

If(X != State->XOld) then check start debouncing.

boolean X,

float32 dT

<span id="page-97-1"></span>**8.5.15.1 Mfl\_Debounce**

*Service ID [hex]* 0xB0 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

**[SWS\_Mfl\_00261]** d

**[SWS\_Mfl\_00262]** d

*Parameters (in)*

c*()*

c*()*

**[SWS\_Mfl\_00260]** d

*Comment* Pointer to begin of buffer

*Comment* Pointer to end of buffer

[Mfl\\_DebounceState\\_Type\\*](#page-98-0) State, [const Mfl\\_DebounceParam\\_Type\\*](#page-98-1) Param,

X Input value

dT Sample Time *Parameters (inout)* State Pointer to structure for debouncing state variables

*Description* This routine debounces a digital input signal and returns the state of the signal as a boolean

98 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Return value* boolean Returns the debounced input value

Param Pointer to state structure of type Mfl\_DebounceState\_Type

If transition is from Low to High, then use Param->TimeLowHigh as debouncing time

State->Timer is incremented with sample time for debouncing input signal.

where TimePeriod = Param->TimeLowHigh or Param->TimeHighLow

Old value shall be returned as a output value. Current input is stored to old state.

*Comment* Time for a High to Low transition, given in 10ms steps

*Comment* Time for a Low to High transition, given in 10ms steps

<span id="page-98-0"></span>5

99 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Once reached to the set period, old state is updated with X.

State->XOld = X, and stop the timer, State->Timer = 0

otherwise use Param->TimeHighLow

c*()*

c*()*

c*()*

*Elements*

c*()*

**[SWS\_Mfl\_00263]** d

State->Timer += dT;

**[SWS\_Mfl\_00264]** d

State->XOld = X

**[SWS\_Mfl\_00265]** d

*Kind* Structure

*Available via* Mfl.h

**[SWS\_Mfl\_00834]** d

*Kind* Structure *Elements* XOld

Return value = State->XOld

Structure definition for function argument

*Name* Mfl\_DebounceParam\_Type

*Name* Mfl\_DebounceState\_Type

<span id="page-98-1"></span>TimeHighLow

TimeLowHigh

*Description* Structure definition for Debouncing parameters

*Type* float32

*Type* float32

If(State ->Timer ≥ TimePeriod)

4

*Comment* Old input value from last call

*Comment* Timer for internal state

[Mfl\\_DebounceState\\_Type\\*](#page-98-0) State,

*Parameters (out)* State Pointer to structure for debouncing state variables

100 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Type* boolean

*Type* float32

*Description* Structure definition for Debouncing state variables

Timer

*Available via* Mfl.h

**[SWS\_Mfl\_00266]** d

*Service ID [hex]* 0xB1 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

**[SWS\_Mfl\_00267]** d

**[SWS\_Mfl\_00268]** d

State->Timer = 0

State->XOld = X

<span id="page-99-0"></span>**8.5.15.2 Mfl\_DebounceInit**

*Service Name* Mfl\_DebounceInit

*Syntax* void Mfl\_DebounceInit (

)

Sets the input state to the given init value.

boolean X

*Description* This routine call shall stop the debouncing timer.

*Parameters (in)* X Initial value for the input state

c*()*

c*()*

c*()*

c*()*

<span id="page-100-0"></span>**8.5.15.3 Mfl\_DebounceSetParam**

*Service Name* Mfl\_DebounceSetparam

*Syntax* void Mfl\_DebounceSetparam (

debouncing.

Replacement routine : Mfl\_DebounceSetParam "

*Syntax* void Mfl\_DebounceSetParam (

)

)

[Mfl\\_DebounceParam\\_Type\\*](#page-98-1) Param,

*Parameters (in)* THighLow Value for TimeHighLow of Mfl\_DebounceParam\_Type

*Parameters (out)* Param Pointer to state structure of type Mfl\_DebounceParam\_Type

*Description* This routine sets timing parameters, time for high to low transition and time for low to high for

Note : "This routine (Mfl\_DebounceSetparam) is depreciated and will not be supported

[Mfl\\_DebounceParam\\_Type\\*](#page-98-1) Param,

*Parameters (in)* THighLow Value for TimeHighLow of Mfl\_DebounceParam\_Type

*Parameters (out)* Param Pointer to state structure of type Mfl\_DebounceParam\_Type 5

101 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

TLowHigh Value for TimeLowHigh of Mfl\_DebounceParam\_Type

float32 THighLow, float32 TLowHigh

TLowHigh Value for TimeLowHigh of Mfl\_DebounceParam\_Type

float32 THighLow, float32 TLowHigh

**[SWS\_Mfl\_00269]** d

*Service ID [hex]* 0xB2 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Mfl.h

Param-> TimeHighLow = THighLow

Param-> TimeLowHigh = TLowHigh

*Service Name* Mfl\_DebounceSetParam

**[SWS\_Mfl\_00270]** d

in future release

**[SWS\_Mfl\_00365]** d

*Service ID [hex]* 0xC8 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

c*()*

c*()*

4

*Description* This routine sets timing parameters, time for high to low transition and time for low to high for

*Description* The sorting algorithm modifies the given input array in ascending order & returns sorted array

102 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

*Return value* None

*Available via* Mfl.h

Param-> TimeHighLow = THighLow

Param-> TimeLowHigh = TLowHigh

<span id="page-101-0"></span>**8.5.16 Ascending Sort Routine**

*Service Name* Mfl\_SortAscend\_f32

*Syntax* void Mfl\_SortAscend\_f32 (

)

float32\* Array, uint16 Num

*Parameters (in)* Num Size of an data array *Parameters (inout)* Array Pointer to an data array

result via pointer

Input array : float32 Array [5] = {-42.0, -10.0, 88.0, 8.0, 15.0};

Result : Array will be sorted to [-42.0, -10.0, 8.0, 15.0, 88.0]

**[SWS\_Mfl\_00366]** d

**[SWS\_Mfl\_00271]** d

*Service ID [hex]* 0xB5 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

c*()* Example for signed array:

c*()*

c*()*

debouncing.

<span id="page-102-0"></span>**8.5.17 Descending Sort Routine**

*Service Name* Mfl\_SortDescend\_f32

*Syntax* void Mfl\_SortDescend\_f32 (

)

float32\* Array, uint16 Num

*Parameters (in)* Num Size of an data array *Parameters (inout)* Array Pointer to an data array

result via pointer

Input array : float32 Array [5] = {-42.0, -10.0, 88.0, 8.0, 15.0};

Result : Array will be sorted to [88.0, 15.0, 8.0, -10.0, -42.0]

*Description* The sorting algorithm modifies the given input array in descending order & returns sorted array

**[SWS\_Mfl\_00273]** d

*Service ID [hex]* 0xBA *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Mfl.h

c*()* Example for signed array:

<span id="page-102-1"></span>**8.5.18 Median sort routine**

*Service Name* Mfl\_MedianSort\_f32\_f32

)

*Syntax* float32 Mfl\_MedianSort\_f32\_f32 (

uint8 N

*Parameters (in)* N Size of an array *Parameters (inout)* Array Pointer to an array

variable.

Input array [5] = [42.0, 10.0, 88.0, 8.0, 15.0]

float32\* Array,

*Return value* float32 Return value of the function

have sorted values after this routine call.

*Description* This routine sorts values of an array in ascending order. Input array passed by the pointer shall

103 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

If N is set incorrectly there is a security risk of buffer overrun. Memory corruption is possible, if parameter N is greater than the array size. Therefore N is recommended to be a constant, not a

**[SWS\_Mfl\_00285]** d

*Service ID [hex]* 0xBB *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Mfl.h

c*()* For example:

Sorted array[5] = [8.0, 10.0, 15.0, 42.0, 88.0]

Sorted\_array[4] = [8.0, 10.0, 15.0, 42.0]

Return\_Value = Sorted\_array [N/2] = 15

Sorted\_array[5] = [8.0, 10.0, 15.0, 42.0, 88.0]

*Service Name* Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32

) *Service ID [hex]* 0xD1 to 0xD6, 0xD9 to 0xDA

Result = (15.0 + 10.0) / 2.0 = 12.5c*()*

Returns the median value of sorted array in case of N is even.

Returns the median value of sorted array in case of N is odd.

In above calculation, N/2 shall be rounded off towards 0.

*Syntax* float32 Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32 ( <InType> ValInteger

*Parameters (in)* ValInteger Integer value to be converted

*Return value* float32 Returns the float value *Description* Returns the Float value for the corresponding Integer input.

**[SWS\_Mfl\_00837]** dThe result shall be round ties to even.c*()*

If N is set incorrectly there is a security risk of buffer overrun. Memory corruption is possible, if parameter N is greater than the array size. Therefore N is recommended to

104 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Result = (Sorted\_array[N/2] + Sorted\_array[(N/2) - 1] ) / 2

**[SWS\_Mfl\_00287]** d

**[SWS\_Mfl\_00288]** d

For example:

For example:

Result = 15.0c*()*

c*()*

c*()*

**[SWS\_Mfl\_00289]** d

**[SWS\_Mfl\_00836]** d

be a constant, not a variable.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

Function ID and prototypes

**[SWS\_Mfl\_00838]** d

**[SWS\_Mfl\_00839]** d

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

) *Service ID [hex]* 0xCB to 0xD0, 0xD7 to 0xD8

c*()*

c*()*

c*()*

c*()*

c*()*

Function ID[hex] Function prototype

float32 ValFloat

*Return value* <OutType> Returns the integer value

*Parameters (in)* ValFloat Floating-point value to be converted

*Description* Returns the Integer value for the corresponding floating point input.

The return value shall be saturated to the return type boundary values in the event of

If the input is +/- Infinity, then the output shall be limited to target type boundaries

105 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

0xD1 float32 Mfl\_IntToFloatCvrt\_u8\_f32(uint8) 0xD2 float32 Mfl\_IntToFloatCvrt\_s8\_f32(sint8) 0xD3 float32 Mfl\_IntToFloatCvrt\_u16\_f32(uint16) 0xD4 float32 Mfl\_IntToFloatCvrt\_s16\_f32(sint16) 0xD5 float32 Mfl\_IntToFloatCvrt\_u32\_f32(uint32) 0xD6 float32 Mfl\_IntToFloatCvrt\_s32\_f32(sint32) 0xD9 float32 Mfl\_IntToFloatCvrt\_u64\_f32(uint64) 0xDA float32 Mfl\_IntToFloatCvrt\_s64\_f32(sint64)

If the input is NaN, then the output of the conversion shall be zero.

0xCB uint8 Mfl\_FloatToIntCvrt\_f32\_u8(float32) 0xCC sint8 Mfl\_FloatToIntCvrt\_f32\_s8(float32) 0xCD uint16 Mfl\_FloatToIntCvrt\_f32\_u16(float32) 0xCE sint16 Mfl\_FloatToIntCvrt\_f32\_s16(float32) 0xCF uint32 Mfl\_FloatToIntCvrt\_f32\_u32(float32) 0xD0 sint32 Mfl\_FloatToIntCvrt\_f32\_s32(float32) 0xD7 uint64 Mfl\_FloatToIntCvrt\_f32\_u64(float32) 0xD8 sint64 Mfl\_FloatToIntCvrt\_f32\_s64(float32)

106 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Function ID[hex] Function prototype

c*()*

c*()*

**[SWS\_Mfl\_00842]** d

<span id="page-106-0"></span>**8.5.19 Modulus**

**[SWS\_Mfl\_00849]** d

Service name: Mfl\_Mod\_f32

Service ID[hex]: 0xDB Sync/Async: Synchronous Reentrancy: Reentrant

Parameters (inout): None

Available via: Mfl.h

if the dividend and divisor is finite then,

**[SWS\_Mfl\_00851]** d

**[SWS\_Mfl\_00852]** d

be NaN (not a number).

- If the divisor is zero

- If dividend is +/- infinity

- If dividend or divisor is NaN

- mod(0, 0) or mod(+/∞, +/∞)

c*()*

c*()*

c*()*

Syntax: Mfl\_Mod\_St\_Type Mfl\_Mod\_f32(float32 x\_f32, float32 y\_f32, float32\* Result)

Return value: Mfl\_Mod\_St\_Type Returns status of modulus operation

Description: This routine returns the value x\_f32 - (n\*y\_f32), for some integer n such that, if y\_

\*Result = x\_f32 % y\_f32 and the sign of result shall be same as sign of divdend.

return as the result and the sign of result shall be same as that of the dividend.

- If the dividend is +/-0 and the divisor is finite number then the result shall be +/-0.

- If the dividend is finite number and divisor is +/-Infinity then the dividend shall be

Returns E\_INVALID, if there is an invalid operation and the result of the operation shall

107 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

y\_f32 divisor

Parameters (in): x\_f32 dividend

Parameters (out): Result Pointer to the Result

magnitude of y\_f32.

Returns E\_SUCCESS, in case of the following scenarios,

The operations considered as invalid in the following scenarios:

AUTOSAR CP R22-11

E\_SUCCESS: Mod operation success

E\_INVALID: Invalid Operation

f32 is nonzero, the result has the same sign as x\_f32 and magnitude less than the

<span id="page-107-0"></span>**8.5.20 Division with limitation**

Service ID[hex]: 0xDC Sync/Async: Synchronous Reentrancy: Reentrant

Parameters (inout): None

Available via: Mfl.h

**[SWS\_Mfl\_00845]** d

IF(\*Result > max\_f32)

ELSE IF(\*Result < min\_f32)

\*Result = max\_f32

\*Result = min\_f32

operands' signs.

**[SWS\_Mfl\_00846]** d

c*()*

operands' signs.

Service name: Mfl\_DivLim\_f32

Syntax: Mfl\_Div\_St Mfl\_DivLim\_f32(float32 x\_f32, float32 y\_f32, float32 min\_f32, float32

x\_f32 dividend y\_f32 divisor

min\_f32 minimum limit, min\_f32 shall not be

max\_f32 maximum limit, max\_f32 shall not be

strictly greater than max\_f32

strictly lower than min\_f32

successful

E\_SUCCESS: Division operation

E\_DIVBYZERO: Divide by Zero E\_INVALID: Invalid operation

max\_f32, float32\* Result)

Parameters (out): Result Pointer to the result Return value: Mfl\_Div\_St Returns status of division

Description: Divides x\_f32 by y\_f32 and limits the result within the min\_f32 and max\_f32 value.

Returns E\_SUCCESS, in case of the following scenarios,if the dividend and divisor are finite then,Result = X\_f32 / Y\_f32 and the sign of result is the exclusive OR of the

If the dividend is +/-Infinity and the divisor is finite number then the result shall be saturated to max/min based on the sign of the result which is the exclusive OR of the

If the divisor is Infinity and dividend is finite number then the result shall be zero and

108 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

the sign of result is the exclusive OR of the operands' signs.

**[SWS\_Mfl\_00844]** d

Parameters (in):

c*()*

Returns E\_INVALID, if there is an invalid operation and the result of the IEEE754 divi-

According to IEEE 754 the results of 0/0 and (+/- ∞)/(+/- ∞) are invalid. In these cases

Returns E\_DIVBYZERO, if the divisor is zero and the dividend is a finite non-zero number, the result shall be max/min based on the sign of the result which is the exclusive

sion operation is NaN (not a number).

c*()*

c*()*

c*()*

**[SWS\_Mfl\_00847]** d

<span id="page-108-0"></span>**8.5.21 Bit pattern**

**[SWS\_Mfl\_91000]** d

*Service ID [hex]* 0x101 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

<span id="page-108-2"></span>**[SWS\_Mfl\_91001]** d

<span id="page-108-1"></span>**8.5.22 Fast inverse square root**

*Service Name* Mfl\_RSqrt\_f32

*Service ID [hex]* 0x104 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* float32 Mfl\_RSqrt\_f32 (

)

float32 ValValue

*Service Name* Mfl\_Bitpat\_f32\_u32

*Syntax* uint32 Mfl\_Bitpat\_f32\_u32 (

)

float32 Value

*Parameters (in)* Value Floating-point value to be represented

*Description* Return the bit representation of the single point precision float value

*Return value* uint32 Bit representation of the single precision floating point value

5

109 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

OR of the operands' signs.

the function result shall remain at its initial value.

4

Calculate an approximation of the reciprocal of the square root of ValValue (1/sqrt(ValValue)). The accuracy of the result is no less than 6.75 bits, and therefore

This instruction can be used to implement a floating-point square root function in software using the Newton-Raphson iterative method.c*[\(SRS\\_LIBS\\_00005,](#page-17-0) [SRS\\_LIBS\\_-](#page-17-5)*

*Parameters (in)* ValValue Floating-point operand.

*Description* Fast reciprocal square root of the operand (ValSqrt)

always within +/- 1 % of the accurate result.

c*[\(SRS\\_LIBS\\_00005,](#page-17-0) [SRS\\_LIBS\\_00009,](#page-17-5) [SRS\\_LIBS\\_00011\)](#page-17-6)*

*Return value* float32 Reciprocal square root of ValValue

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

*[00009,](#page-17-5) [SRS\\_LIBS\\_00011\)](#page-17-6)*

<span id="page-109-2"></span>**[SWS\_Mfl\_91003]** d

<span id="page-109-0"></span>**8.5.23 Trigonometric routines**

*Service Name* Mfl\_Cos\_s32\_f32

*Service ID [hex]* 0x102 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

which is the same as:

*Syntax* float32 Mfl\_Cos\_s32\_f32 (

)

*Description* Fast cosine calculation

sint32 x\_value

c*[\(SRS\\_LIBS\\_00005,](#page-17-0) [SRS\\_LIBS\\_00009,](#page-17-5) [SRS\\_LIBS\\_00011\)](#page-17-6)*

Algorithm hint (no requirement) for x\_value [-PI/2...PI/2]:

*Parameters (in)* x\_value Physical range: [-PI, PI[ Resolution: 2\*PI/(232)

*Return value* float32 result = cosine ( x\_value ), range: [-1.0 ... 1.0]

Mfl\_Cos\_s32\_f32 ( x\_value ) = c1 + c2 \* x\_valueˆ 2 + c3 \* x\_valueˆ 4

Mfl\_Cos\_s32\_f32 ( x\_value ) = c1 + x\_valueˆ 2 \* ( c2 + c3 \* x\_valueˆ 2 )

110 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-109-1"></span>**[SWS\_Mfl\_00854]** d

<span id="page-110-4"></span>**[SWS\_Mfl\_91004]** d

*Service Name* Mfl\_Sin\_s32\_f32

*Service ID [hex]* 0x103 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mfl.h

<span id="page-110-1"></span>**8.7 Version API**

<span id="page-110-3"></span>**[SWS\_Mfl\_00815]** d

*Service ID [hex]* 0xff

*Return value* None

*Available via* Mfl.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-110-2"></span>**8.7.1 Mfl\_GetVersionInfo**

*Service Name* Mfl\_GetVersionInfo

*Syntax* void Mfl\_GetVersionInfo (

*Description* Returns the version information of this library.

)

None

*Description* Fast sine calculation

Algorithm hint (no requirement):

<span id="page-110-0"></span>**8.6 Examples of use of functions**

*Syntax* float32 Mfl\_Sin\_s32\_f32 (

)

sint32 x\_value

c*[\(SRS\\_LIBS\\_00005,](#page-17-0) [SRS\\_LIBS\\_00009,](#page-17-5) [SRS\\_LIBS\\_00011\)](#page-17-6)*

*Parameters (in)* x\_value Physical range: [-PI, PI[ Resolution: 2\*PI/(232)

*Return value* float32 result = sine ( x\_value ), range: [-1.0 ... 1.0]

Mfl\_Sin\_s32\_f32(x\_value) = Mfl\_Cos\_s32\_f32(1073741824 (physical: pi/2) - x\_value)

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00407,](#page-16-9) [SRS\\_BSW\\_00003,](#page-16-10) [SRS\\_BSW\\_00318,](#page-16-11) [SRS\\_BSW\\_00321\)](#page-16-12)*

111 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

Format according [BSW00321]

The version information of a BSW module generally contains:

• Vendor specific version numbers (SRS\_BSW\_00407).

ule's header file.c*[\(SRS\\_BSW\\_00407,](#page-16-9) [SRS\\_BSW\\_00411\)](#page-16-13)*

The Mfl library does not have scheduled functions.

<span id="page-111-6"></span>**[SWS\_Mfl\_00816]** dIf source code for caller and callee of Mfl\_GetVersionInfo is available, the Mfl library should realize Mfl\_GetVersionInfo as a macro defined in the mod-

112 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

• Module Id

• Vendor Id

None

None

None

None

None

<span id="page-111-0"></span>**8.8 Callback notifications**

<span id="page-111-1"></span>**8.9 Scheduled functions**

<span id="page-111-2"></span>**8.10 Expected interfaces**

<span id="page-111-3"></span>**8.10.1 Mandatory interfaces**

<span id="page-111-4"></span>**8.10.2 Optional interfaces**

<span id="page-111-5"></span>**8.10.3 Configurable interfaces**

113 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

<span id="page-112-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-113-0"></span>**10 Configuration specification**

<span id="page-113-3"></span>**[SWS\_Mfl\_00814]** dThe standardized common published parameters as required by [\[SRS\\_BSW\\_00402\]](#page-16-14) in the General Requirements on Basic Software Modules [REF] shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modules [REF].c*[\(SRS\\_BSW\\_00402,](#page-16-14) [SRS\\_BSW\\_00374,](#page-16-15) [SRS\\_-](#page-16-16)*

<span id="page-113-4"></span>**[SWS\_Mfl\_00818]** dThe Mfl library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error

However, a library vendor is allowed to add specific configuration options concerning

114 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary

library implementation, e.g. for resources consumption optimization.

Additional module-specific published parameters are listed below if applicable.

<span id="page-113-1"></span>**10.1 Published Information**

<span id="page-113-2"></span>**10.2 Configuration option**

shall not be configurable.c*[\(SRS\\_LIBS\\_00001\)](#page-16-17)*

*[BSW\\_00379\)](#page-16-16)*

<span id="page-114-0"></span>**A Not applicable requirements**

*[\(SRS\\_BSW\\_00448\)](#page-16-18)*

<span id="page-114-1"></span>**[SWS\_Mfl\_00822]** dThese requirements are not applicable to this specification.c

115 of 115 Document ID 397: AUTOSAR\_SWS\_MFLLibrary