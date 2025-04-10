Added description for Mfl\_Pow\_f32

Updated name of parameter dT\_f32

 A note has been added in Section 8.1 of MFL specification to provide clarity in usage of mnemonic for

Inclusion of Pointer to Constant

egorization of Parameters as Out/InOut for SWS\_Mfl\_00266,

(P2CONST) for SWS\_Mfl\_00260, SWS\_Mfl\_00246, SWS\_Mfl\_00225 & SWS\_Mfl\_00223 and proper cat-

SWS\_Mfl\_00045, SWS\_Mfl\_00047,

in the requirements

SWS\_Mfl\_00301 & SWS\_Mfl\_00303

Boolean data types.

SWS\_Mfl\_00285 & SWS\_Mfl\_00037.

1 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Floating Point

Math Routines

**Added:** 

**Modified:**

**Added:** 

**Modified:**

function

**Date Release Changed by Change Description**

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 397

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

 Section 2 has been revisited to update Default Error Tracer instead of

 SWS\_Mfl\_00362 has been updated to provide clarity in requirements. SWS\_Mfl\_00363 has been modified to provide clear requirements.

Mfl\_ArcTan2\_f32 service to be in sync with standard C library. Updated SWS\_Mfl\_00122 to provide better clarity on the input pa-

SWS\_Mfl\_00122 has been updated to provide better clarity on input pa-

 Updated MFL document to support MISRA 2012 standard. (Removed Reference related to MISRA 2004 from chapter 3.2 ans redundant statements in SWS\_Mfl\_00809 which already exist in SWS\_BSW document and SWS\_SRS docu-

SWS\_Mfl\_00822 requirements.

Development Error tracer.

 Updated the parameters in SWS\_Mfl\_00360 for

rameter limits. Verified that the spec

rameter limits.

 Modified the reference to SRS\_BSW\_General (SRS\_BSW\_00437) & (SRS\_BSW\_00448) for SWS\_Mfl\_00810 &

ment)

**Document Change History**

**Modified:**

**Date Release Changed by Change Description**

Release Management

2016-11-30 4.3.0 AUTOSAR

2 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

BSWUML Model for

Document.

**Document Change History**

**Modified:**

**Date Release Changed by Change Description**

Release Management

2015-07-31 4.2.2 AUTOSAR

3 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

"Mfl\_HystCenterHalfDelta\_f32\_u8",

"Mfl\_HystLeftRight\_f32\_u8", "Mfl\_HystDeltaRight\_f32\_u8" & "Mfl\_HystLeftDelta\_f32\_u8" functions were updated in the Word

Statement has been updated for

 Description field has been updated/rectified for Tv\_C and Tnrec\_C

Updated naming convention for

statement in section 8.5.4.4. Naming convention followed for

Mfl\_PISetParam function.

rect naming convention for

tion 8.1, 8.2 and Section 2

Statement has been updated to cor-

 Updated SWS\_Mfl\_00001 for naming convention under Section 5.1,

"Mfl\_ArrayAverage\_f32\_f32" function was updated to include pointer to constant to avoid MISRA violation/warning. (SWS\_Mfl\_00192) Valid range for float32 has been updated in Section 8.2 and removed float64 data type from Sec-

TeQ\_<Size> in section 8.5.4.1 and

Mfl\_DT1Typ2Calc to clearly mention the data type for the Time

Mfl\_DT1Typ1Calc and

Equivalent parameter.

Mfl\_ParamPID\_Type.

TeQ\_f32 Parameter. Corrected the description for

Tnrec Parameter in

TeQ\_f32.

File Structure BSWUML Model for

parameters in

Removed the requirements

New Functions are added to con-

SWS\_Mfl\_838, SWS\_Mfl\_840, SWS\_Mfl\_841 & SWS\_Mfl\_842)

 BSWUML Model was updated for "Mfl\_FloatToIntCvrt\_f32" & "Mfl\_IntToFloatCvrt" functions. (SWS\_Mfl\_00836 & SWS\_Mfl\_839)

Updated usage of const in a con-

SWS\_Mfl\_00206, SWS\_Mfl\_00207

Mfl\_RampCalcJump functions.

Deprecated: Mfl\_DeadTime func-

Removed: SWS\_Mfl\_00197 from

Mfl\_RampCalc function, a note for Mfl\_RampGetSwitchPos function

Mfl\_RampSetParam function, Pa-

Added: SWS\_Mfl\_00835 for

rameter (in) definition for

Modified: Description for

Mfl\_RateLimiter\_f32

Editorial changes

and SWS\_Mfl\_00281 from

sistent manner.

Mfl\_RampCalc &

Mfl\_Hypot function

Removed:

tion

ger. (SWS\_Mfl\_00837,

vert values between Float and Inte-

SWS\_Mfl\_00250 & SWS\_Mfl\_00255 Removed redundant requirements SWS\_Mfl\_00034, SWS\_Mfl\_00046 & SWS\_Mfl\_00302, which were covered as

part of section 8.5.4.4.

**Document Change History**

**Deleted:**

**Added:**

**Modified:**

**Date Release Changed by Change Description**

Release Management

Release

Release

Management

Management

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

4 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

SWS\_Mfl\_00240, SWS\_Mfl\_00245,

 Description and requirements are modified for Mfl\_RampCalcJump,

Formatting error in superscipts are

Corrected "DT1" to "I" in I-Controller

 Description of the parameter "State" is corrected in Mfl\_Debounce and Mfl\_DebounceInit functions Corrected for 'DependencyOnArti-

 Removal of 'Accumulator routine' Revised 'Trigonometric routines'

Added 'Median Sort Routines'

Functions for controllers

2 Controller functions

Introduction of additional LIMITED

Ramp functions optimised for effec-

Separation of DT1 Type 1 and Type

 Introduction of additional approximative function for calculatio of

Mfl\_RampCalc

corrected

functions

fact'

names

tive usage

TeQ

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

5 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

6 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-8-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Basic Software**

**Runtime Environment (RTE)**

**Application Layer**

**Figure : Layered architecture**

**ECU Hardware**

This specification specifies the functionality, API and the configuration of the AU-

TOSAR library dedicated to arithmetic routines for floating point values.

The float math library contains routines addressing the following topics:

 Conversion Rounding

 Trigonometric Controller routines

 Array Average Hypotenuse Ramp routines Hysteresis function

 Dead Time Debounce

time.

 Ascending Sort Routine Descending Sort Routine

Limiting

**A U T O S A R**

**L I B**

Average

Magnitude and sign

Logarithms and exponential

& below figure shows position of AUTOSAR library in layered architecture.

9 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

All routines are re-entrant. They may be used by multiple runnables at the same

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

MFL Mathematical Floating point Library

*Abbreviation /* 

abs Absolute value

DET Default Error Tracer

Limit Limitation routine

Lib Library

max Maximum

min Minimum Mn Mnemonic

*Acronym:*

Acronyms and abbreviations, which have a local scope and therefore are not con-

f32 Mnemonic for the float32, specified in AUTOSAR\_SWS\_PlatformTypes

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_PlatformTypes boolean Boolean data type, specified in AUTOSAR\_SWS\_PlatformTypes

tained in the AUTOSAR glossary, must appear in a local glossary.

10 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-4"></span>[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SRS\_MemoryMapping.pdf

<span id="page-10-2"></span>**3.2 Related standards and norms**

[10] ISO/IEC 9899:1990 Programming Language – C

[5] Basic Software Module Description Template,

[4] Specification of ECU Configuration,

[6] Specification of Platform Types,

AUTOSAR\_SRS\_Libraries.pdf

[8] Memory mapping mechanism,

[7] Requirement on Libraries,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-10-3"></span>[3] General Requirements on Basic Software Modules,

<span id="page-10-1"></span>**3.1 Input documents** 

11 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

<span id="page-11-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

12 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

**[SWS\_Mfl\_00001]** ⌈The Mfl module shall provide the following files:

below options and there is no restriction to follow the same.

C files, Mfl\_<name>.c used to implement the library. All C files shall be pre-

Implementation & grouping of routines with respect to C files is recommended as per

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

eg.: Mfl\_Conversion.c, Mfl\_Controller.c, Mfl\_Limit.c etc.

2.4 Group by other methods: (individual grouping allowed)

Option 3 : <Name> can be removed so that single C file shall contain all Mfl func-

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

<span id="page-12-1"></span>**5.1 File structure**

eg.: Mfl\_Pt1\_f32.c etc.

tions, eg.: Mfl.c.

options.

2.1 Group by object family:

2.2 Group by routine family:

2.3 Group by method family:

eg.:Mfl\_Pt1.c, Mfl\_Dt1.c, Mfl\_Pid.c

eg.: Mfl\_Sin.c, Mfl\_Exp.c, Mfl\_Arcsin.c, etc.

fixed with 'Mfl\_'. ⌋ (SRS\_LIBS\_00005)

13 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirements traceability**

cation information

**Requirement Description Satisfied by**

SRS\_BSW\_00003 All software modules shall provide version and identifi-

SRS\_BSW\_00007 All Basic SW Modules written in C language shall conform to the MISRA C 2012 Standard.

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file shall provide version numbers in the header file

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00374 All Basic Software Modules shall provide a readable

SRS\_BSW\_00379 All software modules shall provide a module identifier in

SRS\_BSW\_00407 Each BSW module shall provide a function to read out

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a

SRS\_BSW\_00437 Memory mapping shall provide the possibility to define

SRS\_BSW\_00448 Module SWS shall not contain requirements from Other

SRS\_LIBS\_00001 The functional behavior of each library functions shall

SRS\_LIBS\_00002 A library shall be operational before all BSW modules

SRS\_LIBS\_00005 Each library shall provide one header file with its public

SRS\_LIBS\_00013 The error cases, resulting in the check at runtime of the

SRS\_LIBS\_00015 It shall be possible to configure the microcontroller so

module vendor identification

mentation

API

startup

Modules

interface

not be configurable

and application SW-Cs

and platform independent

following data types instead of native C data types

Modules shall be enumerated according specific rules

placed and organized in a standard type header file

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Mfl\_00812

the header file and in the module XML description file.

SRS\_BSW\_00402 Each module shall provide version information SWS\_Mfl\_00814

the version information of a dedicated module imple-

naming rule for enabling/disabling the existence of the

RAM segments which are not to be initialized during

SRS\_LIBS\_00003 A library shall be operational until the shutdown SWS\_Mfl\_00801

value of input parameters, shall be listed in SWS

that the library code is shared between all callers

SRS\_LIBS\_00017 Usage of macros should be avoided SWS\_Mfl\_00807 SRS\_LIBS\_00018 A library function may only call library functions SWS\_Mfl\_00808

14 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

SWS\_Mfl\_00815

SWS\_Mfl\_00809

SWS\_Mfl\_00812

SWS\_Mfl\_00813

SWS\_Mfl\_00815

SWS\_Mfl\_00815

SWS\_Mfl\_00811

SWS\_Mfl\_00814

SWS\_Mfl\_00814

SWS\_Mfl\_00815, SWS\_Mfl\_00816

SWS\_Mfl\_00816

SWS\_Mfl\_00810

SWS\_Mfl\_00822

SWS\_Mfl\_00818

SWS\_Mfl\_00800

SWS\_Mfl\_00001

SWS\_Mfl\_00817, SWS\_Mfl\_00819

SWS\_Mfl\_00806

15 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-15-0"></span>**7 Functional specification**

No error classification definition as DET call not supported by library

then such error are not detected. ⌋ (SRS\_LIBS\_00013)

EcuM, thus the library shall be ready. ⌋ (SRS\_LIBS\_00002)

E.g. If passed value > 32 for a bit-position

<span id="page-15-4"></span>**7.4 Initialization and shutdown**

<span id="page-15-3"></span>**7.3 Error notification** 

(SRS\_LIBS\_00013)

(SRS\_LIBS\_00003)

<span id="page-15-5"></span>**7.5 Using Library API**

quired. It is a pure function call.

**[SWS\_Mfl\_00819]** ⌈Error detection: The validity of the parameters passed to library functions must be checked at the application level, there is no error detection or reporting within the library function. The library functions are required return a predefined but mathematically senseless value when they are called with invalid parameters. Warning, this strategy has the unsound consequence of masking errors throughout the software development process. All the invalid input cases shall be listed in the SWS specifying a predefined function return value that is not configurable. This value is dependant of the function and the error case so it is determined

If values passed to the routines are not valid and out of the function specification,

or a negative number of samples of an axis distribution is passed to a routine.

**[SWS\_Mfl\_00817]** ⌈The functions shall not call the DET for error notification. ⌋

**[SWS\_Mfl\_00800]** ⌈Mfl library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or

**[SWS\_Mfl\_00801]** ⌈Mfl library shall not require a shutdown operation phase. ⌋

<span id="page-15-1"></span>**7.1 Error classification**

**[SWS\_Mfl\_00821]**⌈

case by case.

<span id="page-15-2"></span>**7.2 Error detection** 

⌋()

16 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Mfl API can be directly called from BSW modules or SWC. No port definition is re-

The statement 'Mfl.h' shall be placed by the developer or an application code genera-

Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behavior, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where

**[SWS\_Mfl\_00806]** ⌈The Mfl library shall be implemented in a way that the code can

**[SWS\_Mfl\_00807]** ⌈Usage of macros should be avoided. The function should be declared as function or inline function. Macro #define should not be used. ⌋

**[SWS\_Mfl\_00808]** ⌈A library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions. Because a library function shall be re-entrant. But other BSW modules functions may not be re-entrant. ⌋

**[SWS\_Mfl\_00809]** ⌈The library, written in C programming language, should conform

**[SWS\_Mfl\_00810]** ⌈Each AUTOSAR library Module implementation <library>\*.c and <library>\*.h shall map their code to memory sections using the AUTOSAR memory

**[SWS\_Mfl\_00811]** ⌈Each AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the

**[SWS\_Mfl\_00812]** ⌈All AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be compliant only with a platform. ⌋ (SRS\_BSW\_00304,

be shared among callers in different memory partitions. ⌋ (SRS\_LIBS\_00015)

tor but not by the RTE generator

<span id="page-16-0"></span>**7.6 library implementation**

BSW/SWC template.

they are integrated.

(SRS\_LIBS\_00017)

(SRS\_LIBS\_00018)

to the MISRA C Standard.

⌋ (SRS\_BSW\_00007)

SRS\_BSW\_00378)

Please refer to SWS\_BSW\_00115 for more details.

mapping mechanism. ⌋ (SRS\_BSW\_00437)

header file Std\_Types.h. ⌋ (SRS\_BSW\_00348)

17 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**[SWS\_Mfl\_00813]** ⌈All AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be com-

pliant only with a platform. eg. #pragma, typeof etc. ⌋ (SRS\_BSW\_00306)

18 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-18-0"></span>**8 Routine specification**

*Module Imported Type*

used in the library routine names.

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

(using <InType1> or <OutType>).

shall be interpreted as \_u8 only.

<span id="page-18-3"></span>**8.3 Comment about rounding**

Two types of rounding can be applied:

as \_u8 which shall be interpreted as \_b. (Boolean)

**Note:**

In this chapter, all types included from the following modules are listed:

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software these types are defined in PlatformTypes.h [AUTOSAR\_SWS\_PlatformTypes]. The following mnemonic are

signed 32-Bit sint32 s32 [ -2147483648, 2147483647 ]

32-Bit float32 f32 [-3.4028235E38,

**Table 1: Mnemonic for Base Types**

mnemonics will be used in the name of the routines (using <InTypeMn1> that

the real type will be used in the description of the prototypes of the routines

The naming convention for the api's with boolean return type/parameter type is given

If there is no boolean data type present in the return type/parameter type then \_u8

**Size Platform Type Mnemonic Range** unsigned 8-Bit boolean u8 [ TRUE, FALSE ] signed 8-Bit sint8 s8 [ -128, 127 ] signed 16-Bit sint16 s16 [ -32768, 32767 ]

unsigned 8-Bit uint8 u8 [ 0, 255 ] unsigned 16-Bit uint16 u16 [ 0, 65535 ] unsigned 32-Bit uint32 u32 [ 0, 4294967295 ]

Std\_Types boolean, sint8, uint8, sint16, uint16, sint32, uint32, float32

the integer types will vary between implementations.

<span id="page-18-1"></span>**8.1 Imported types** 

<span id="page-18-2"></span>**8.2 Type definitions**

19 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

3.4028235E38]

Results are 'rounded off', it means:

Results are rounded towards zero. 0 <= X < 1 rounded to 0 -1 < X <= 0 rounded to 0

tine with a different signature.

 0 <= X < 0.5 rounded to 0 0.5 <= X < 1 rounded to 1 -0.5 < X <= 0 rounded to 0 -1 < X <= -0.5 rounded to -1

<span id="page-19-0"></span>**8.4 Comment about routines optimized for target**

The routines described in this library may be realized as regular routines or inline functions. For ROM optimization purposes, it is recommended that the c routines be realized as individual source files so they may be linked in on an as-needed basis.

Some routines can be replaced by the combination of a limiting routine and a rou-

For example, depending on the target, two types of optimization can be done: Some routines can be replaced by another routine using integer promotion.

20 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-20-0"></span>**8.5 Routine definitions**

**[SWS\_Mfl\_00005]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

Result = ValFloat \* 2ValFixedExponent

**[SWS\_Mfl\_00006]**⌈

**[SWS\_Mfl\_00007]**⌈

**[SWS\_Mfl\_00008]**⌈

**[SWS\_Mfl\_00009]**⌈

**[SWS\_Mfl\_00010]** ⌈

Function ID and prototypes

overflow or underflow.

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

<span id="page-20-1"></span>**8.5.1 Floating point to Fixed-Point Conversion** 

*Syntax:* <OutType> Mfl\_Cvrt\_f32\_<OutTypeMn>( float32 ValFloat,

sint16 ValFixedExponent

*Parameters (in):* ValFloat Floating-point quantity to be converted.

according to the following equation.

*Return value:* <OutType> Returns the integer value of the fixed-point result *Description:* Returns the integer value of the fixed point result of the conversion, determined

The return value shall be saturated to the return type boundary values in the event of

If it is necessary to round the result of this equation, it is rounded toward zero.

*Function ID[hex] Function prototype* 0x01 uint16 Mfl\_Cvrt\_f32\_u16(float32, sint16 ) 0x02 sint16 Mfl\_Cvrt\_f32\_s16(float32, sint16 ) 0x03 uint32 Mfl\_Cvrt\_f32\_u32(float32, sint16 ) 0x04 sint32 Mfl\_Cvrt\_f32\_s32(float32, sint16 )

<span id="page-20-2"></span>**8.5.2 Fixed-Point to Floating-Point Conversion**

*Service name:* Mfl\_Cvrt\_<InTypeMn>\_f32

ValFixedExponent Exponent of the fixed-point result of the conversion.

*Service name:* Mfl\_Cvrt\_f32\_<OutTypeMn>

)

None

*Service ID[hex]:* 0x01 to 0x04 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

21 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Syntax:* float32 Mfl\_Cvrt\_<InTypeMn>\_f32(

)

None

Result = ValFixedInteger \* 2-ValFixedExponent

following equation.

*Function ID[hex] Function prototype* 0x05 float32 Mfl\_Cvrt\_u16\_f32( uint16, sint16 ) 0x06 float32 Mfl\_Cvrt\_s16\_f32( sint16, sint16 ) 0x07 float32 Mfl\_Cvrt\_u32\_f32( uint32, sint16 ) 0x08 float32 Mfl\_Cvrt\_s32\_f32( sint32, sint16 )

float32 ValValue

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 Truncated value

*Service ID[hex]:* 0x05 to 0x08 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

Function ID and prototypes

**[SWS\_Mfl\_00011]**⌈

**[SWS\_Mfl\_00012]** ⌈

<span id="page-21-0"></span>**8.5.3 Rounding**

**[SWS\_Mfl\_00013]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None

*Available via:* Mfl.h

36.56 will be truncated to 36.00

*Parameters (in-*

*out):*

⌋ ()

For example:

*Service name:* Mfl\_Trunc\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Mfl\_Trunc\_f32(

)

None

*out):*

⌋ ()

⌋()

⌋ ( )

<InType> ValFixedInteger, sint16 ValFixedExponent

*Return value:* float32 The floating-point result of the conversion.

*Parameters (in):* ValFixedInteger Integer value of the fixed-point quantity to be converted

*Description:* Returns the floating-point result of the conversion, determined according to the

ValFixedExponent Exponent of the fixed-point quantity to be converted.

22 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Description:* Returns the integer value determined by rounding the argument toward zero.

**[SWS\_Mfl\_00015]** ⌈

*Service ID[hex]:* 0x0A

*Parameters (out):* None

*Available via:* Mfl.h

36.56 will be rounded to 37.00

36.5 will be rounded to 37.00

*Service name:* Mfl\_Ceil\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Mfl\_Ceil\_f32(

)

None

infinity.

*Syntax:* float32 Mfl\_Floor\_f32(

)

float32 ValValue

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 Ceiling of the ValValue.

float32 ValValue

*Parameters (in-*

*out):*

⌋ ()

⌋()

For example:

For example:

**[SWS\_Mfl\_00017]**⌈

**[SWS\_Mfl\_00018]** ⌈

*Service ID[hex]:* 0x0B

*Parameters (out):* None

*Available via:* Mfl.h

*Service name:* Mfl\_Floor\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Mfl\_00020]** ⌈

*Service ID[hex]:* 0x0C

*Parameters (in-*

*out):*

⌋ ()

*Service name:* Mfl\_Round\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Mfl\_Round\_f32(

)

None

float32 ValValue

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 Rounded value of operand.

est whole number.

*Description:* Returns the integer value determined by rounding the argument toward the near-

If the argument is halfway between two integers, it is rounded away from zero.

23 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Description:* Returns the integer value determined by rounding the argument toward positive

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 Operand rounded to floor.

negative infinity.

In the equation, the following symbols are used

Yn Actual output to calculate

Xn-1 Input, one time step before Xn-2 Input, two time steps before X1 Input, n-1 time steps before X0 Input, n time steps before

the states.

T1 : Decay time constant

dT : Time step = sampling interval

Tv : Lead time Tn : Follow-up time

Yn-1 Output value, one time step before Xn Actual input, given from the input

**8.5.4.1 Structure definitions for controller routines**

The System parameters, used in the equations are given by:

K\_<size>, K\_C : Amplification factor

*Description:* Returns the natural number value determined by rounding the argument toward

Controller routines includes P, PT1, DT1, PD, I, PI, PID governors used in control system applications. For these controllers, the required parameters are derived using Laplace-Z transformation. The following parameters are required to calculate the new

Yn = a1 \* Yn-1 + b0 \* Xn + b1 \* Xn-1 + b2 \* Xn-2 + ……. + bn-1 \* X1 + bn \* X0

System parameters are separated from time or time equivalent parameters. The system parameters are grouped in controller dependent structures Mfl\_Param<controller>\_Type, whereas the time (equivalent) parameters are assigned directly. Systems states are grouped in a structure Mfl\_State<controller>\_Type except the actual input value Xn which is assigned di-

K : Amplification factor, the description of the semantic is given in

Controller dependent proportional parameters are used to describe the weight of

controller output yn and can be represented in the following equation.

*Symbols Description*

None

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**8.5.4 Controller routines**

a1, b0, b1, b2, bn-1, bn

rectly.

implementation:

*out):*

<span id="page-23-0"></span>⌋ ()

24 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Analogous to the abbreviations above, the following abbreviations are used in the

The time & time equivalent parameters in the equation / implementation are given by:

T1rec\_<size> : Reciprocal delay time constant = 1/ T1

Herein "<size>" denotes the size of the variable, e.g \_f32 stand for a float32 bit varia-

*Element:* float32 X1 Input value, one time step before

*Element:* float32 X1 Input value, one time step before

*Element:* float32 X1 Input value, one time step before

*Element:* float32 X1 Input value, one time step before

float32 Tv\_C Lead time *Description:* System and Time equivalent parameter Structure for PD controller routine

float32 Y1 Output value, one time step before

float32 X2 Input value, two time steps before float32 Y1 Output value, one time step before

float32 Y1 Output value, one time step before

float32 Y1 Output value, one time step before

float32 Y1 Output value, one time step before

Tnrec \_<size>, Tnrec \_C : Reciprocal follow-up time = 1/ Tn. dT\_<size> : Time step = sampling interval TeQ\_<size> : Time equivalent = exp (-dT/ T1).

Following C-structures are specially defined for the controller routines.

*Description:* System State Structure for PT1 controller routine

*Description:* System State Structure for DT1-Type1 controller routine

*Description:* System State Structure for DT1-Type2 controller routine

*Description:* System State Structure for PD controller routine

*Description:* System State Structure for I controller routine

*Element:* float32 K\_C Amplification factor

Tv \_<size>, Tv \_C : Lead time

ble.

**[SWS\_Mfl\_00025]** ⌈

*Name:* Mfl\_StatePT1\_Type

*Name:* Mfl\_StateDT1Typ1\_Type

*Name:* Mfl\_StateDT1Typ2\_Type

*Name:* Mfl\_StatePD\_Type

*Name:* Mfl\_ParamPD\_Type

*Name:* Mfl\_StateI\_Type

*Type:* Structure

*Type:* Structure

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00823]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00824]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00825]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00826]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00827]** ⌈

*Type:* Structure

*Type:* Structure

*Type:* Structure

*Type:* Structure

25 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Element:* float32 X1 Input value, one time step before

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00828]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00829]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00830]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00831]** ⌈

*Available via:* Mfl.h ⌋ () **[SWS\_Mfl\_00832]** ⌈

*Available via:* Mfl.h

**8.5.4.2.1 'P' Controller**

*Service name:* Mfl\_PCalc

**[SWS\_Mfl\_00026]** ⌈

⌋ ()

*Type:* Structure

*Type:* Structure

*Type:* Structure

*Type:* Structure

*Type:* Structure

*Name:* Mfl\_StatePI\_Type

*Name:* Mfl\_ParamPI\_Type

*Name:* Mfl\_StatePID\_Type

*Name:* Mfl\_ParamPID\_Type

*Name:* Mfl\_Limits\_Type

**8.5.4.2 Proportional Controller** 

*Description:* Controller limit value structure

Proportional component calculates Y(x) = Kp \* X.

*Element:* float32 X1 Input value, one time step before

*Description:* System State Structure for PI additive (*Type1 and Type 2* ) controller routine

*Element:* float32 K\_C Amplification factor

*Element:* float32 K\_C Amplification factor

*Element:* float32 Min\_C Minimum limit value

*Type 2*) controller routine

float32 Tv\_C Lead time

*Description:* System and Time equivalent parameter Structure for PID additive (*Type1 and* 

float32 Max\_C Maximum limit value

*2* ) controller routine

float32 Y1 Output value, one time step before

float32 Tnrec\_C Reciprocal follow up time (1/Tn)

float32 X2 Input value, two time step before float32 Y1 Output value, one time step before

float32 Tnrec\_C Reciprocal follow up time (1/Tn)

*Description:* System and Time equivalent parameter Structure for PI additive (*Type1 and Type* 

*Element:* float32 X1 Input value, one time step before

*Description:* System State Structure for PID additive (*Type1 and Type 2* ) controller routine

26 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Syntax:* void Mfl\_PCalc(

)

*Description:* Differential equation:

Implemented difference equation:

*Parameters (in):* X\_f32 input value

Y = K \* X

This routine can be realised using inline function.

*Parameters (in):* P\_pf32 Pointer to the calculated state

*Return value:* float32 Return 'P' controller output value

**8.5.4.3 Proportional controller with first order time constant** 

This routine calculates proportional element with first order time constant.

*Syntax:* float32 Mfl\_POut\_f32(

)

None

to calculate the time equivalent TeQ\_f32.

*Service ID[hex]:* 0x10

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00027]**⌈

\*P\_pf32 = K\_f32 \* X\_f32

**[SWS\_Mfl\_00030]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00031]**⌈ Output value = \*P\_pf32

*Parameters (in-*

*out):*

⌋ ()

⌋()

**8.5.4.2.2 Get 'P' output**

*Service name:* Mfl\_POut\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

float32 X\_f32, float32\* P\_pf32, float32 K\_f32

K\_f32 Amplification factor

const float32\* P\_pf32

P\_pf32 Pointer to the calculated state

27 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Routine Mfl\_CalcTeQ\_f32, given in [8.5.4.3.3,](#page-28-0) shall be used for Mfl\_PT1Calc function

*Description:* This routine returns 'P' controllers output value limited by the return data type

**8.5.4.3.1 'PT1' Controller**

*Service name:* Mfl\_PT1Calc

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Mfl\_PT1Calc(

)

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32

Yn= exp(-dT/T1) \* Yn-1+ K(1- exp(-dT/T1)) \* Xn-1

If (TeQ\_f32 = 0) then PT1 controller follows Input value,

Mfl\_StatePT1\_Type\* State\_cpst,

X\_f32 Input value for the PT1 element

State\_cpst Pointer to PT1 state structure

*Description:* This routine computes PT1 controller output value using below difference equation

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 - TeQ\_f32) \* State\_cpst-

calculated Output\_value and current input value shall be stored to State\_cpst->Y1

K\_f32 Amplification factor TeQ\_f32 Time equivalent

**[SWS\_Mfl\_00032]** ⌈

*Service ID[hex]:* 0x1A

*Parameters (in):*

*out):*

⌋ ()

>X1

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

where TeQ\_f32 = exp (-dT/T1)

State\_cpst->Y1 = K\_f32 \* X\_f32

and State\_cpst->X1 respectively. State\_cpst->Y1 = Output\_value

**8.5.4.3.2 'PT1' Set State Value**

*Service name:* Mfl\_PT1SetState

This routine can be realised using inline function.

*Syntax:* void Mfl\_PT1SetState(

**[SWS\_Mfl\_00033]**⌈

**[SWS\_Mfl\_00035]**⌈

**[SWS\_Mfl\_00036]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00037]** ⌈

28 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Mfl\_StatePT1\_Type\* State\_cpst,

float32 X1\_f32, float32 Y1\_f32

*Parameters (in):* X1\_f32 Initial value for input state

*Parameters (out):* State\_cpst Pointer to internal state structure

*Description:* The routine initialises internal state variables of a PT1 element.

Y1\_f32 Initial value for output state

)

None

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

**8.5.4.3.3 Calculate time equivalent Value**

*Service name:* Mfl\_CalcTeQ\_f32

)

None

TeQ\_f32 = exp(-T1rec\_f32 \* dT\_f32)

This routine can be realised using inline function.

float32 T1rec\_f32, float32 dT\_f32

dT\_f32 Sample Time

*Parameters (in):* T1rec\_f32 Reciprocal delay time

*Return value:* float32 Time Equivalent TeQ\_f32 *Description:* This routine calculates time equivalent factor

*Syntax:* float32 Mfl\_CalcTeQ\_f32(

*Service ID[hex]:* 0x1B

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32.

**[SWS\_Mfl\_00038]**⌈

**[SWS\_Mfl\_00039]**⌈

**[SWS\_Mfl\_00040]** ⌈

*Service ID[hex]:* 0x1C

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00041]**⌈

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

<span id="page-28-0"></span>⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

29 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**8.5.4.3.4 Calculate an approximate time equivalent Value**

float32 T1rec\_f32, float32 dT\_f32

dT\_f32 Sample Time

*Return value:* float32 Time Equivalent TeQApp\_f32 *Description:* This routine calculates time equivalent factor

function

**[SWS\_Mfl\_00315]** ⌈

*Service ID[hex]:* 0x1E

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**8.5.4.3.5 Get 'PT1' output**

*Service name:* Mfl\_PT1Out\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

**[SWS\_Mfl\_00316]**⌈

**[SWS\_Mfl\_00042]** ⌈

*Service ID[hex]:* 0x1D

*Parameters (out):* None

*Available via:* Mfl.h

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00043]**⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfl\_CalcTeQApp\_f32

)

None

TeQApp\_f32 = 1 - (T1rec\_f32 \* dT\_f32)

This routine can be realised using inline function.

*Parameters (in):* State\_cpst Pointer to state structure

*Return value:* float32 Return 'PT1' controller output value

*Description:* This routine returns 'PT1' controllers output value

*Syntax:* float32 Mfl\_PT1Out\_f32(

*Syntax:* float32 Mfl\_CalcTeQApp\_f32(

*Parameters (in):* T1rec\_f32 Reciprocal delay time

This routine calculates approximate time equivalent and can be realised using inline

30 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_StatePT1\_Type\* State\_cpst

**8.5.4.4 Differential component with time delay : DT1**

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32, float32 dT\_f32

**8.5.4.4.1 'DT1' Controller - Type1**

*Service name:* Mfl\_DT1Typ1Calc

)

*Syntax:* void Mfl\_DT1Typ1Calc(

**[SWS\_Mfl\_00044]** ⌈

*Service ID[hex]:* 0x20

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

>X1 - State\_cpst->X2) / dT\_f32) where TeQ\_f32 = exp(-dT\_f32/T1)

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00045]**⌈

**[SWS\_Mfl\_00047]**⌈

**[SWS\_Mfl\_00048]**⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

This routine calculates differential element with first order time constant.

and Mfl\_DT1Typ2Calc functions to calculate the time equivalent TeQ\_f32.

Routine Mfl\_CalcTeQ\_f32, given in [8.5.4.3.3,](#page-28-0) shall be used for Mfl\_DT1Typ1Calc

Mfl\_StateDT1Typ1\_Type\* State\_cpst,

X\_f32 Input value for the DT1 controller

*Description:* This routine computes DT1 controller output value using differential equation

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 – TeQ\_f32) \* ((State\_cpst-

K\_f32 Amplification factor TeQ\_f32 Time equivalent dT\_f32 Sample Time

Yn= exp(-dT/T1) \* Yn-1+ K \* (1- exp(-dT/T1)) \* ((Xn-1 - Xn-2) / dT)

If (TeQ\_f32 = 0) then DT1 controller follows Input value, Output\_value = K\_f32 \* (X\_f32 - State\_cpst->X1) / dT\_f32

Calculated Output\_value shall be stored to State\_cpst->Y1.

State\_cpst Pointer to state structure

31 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**[SWS\_Mfl\_00049]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00300]** ⌈

*Service ID[hex]:* 0xC0

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

where TeQ\_f32 = exp(-dT\_f32/T1)

State\_cpst->Y1 = Output\_value

State\_cpst->X1) / dT\_f32)

**[SWS\_Mfl\_00301]**⌈

**[SWS\_Mfl\_00303]**⌈

**[SWS\_Mfl\_00304]**⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋()

State\_cpst->X2 = State\_cpst->X1

**8.5.4.4.2 'DT1' Controller - Type2**

*Service name:* Mfl\_DT1Typ2Calc

)

*Syntax:* void Mfl\_DT1Typ2Calc(

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2.

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X\_f32,

float32 K\_f32, float32 TeQ\_f32, float32 dT\_f32

Mfl\_StateDT1Typ2\_Type\* State\_cpst,

X\_f32 Input value for the DT1 controller

*Description:* This routine computes DT1 controller output value using differential equation

Output\_value = (TeQ\_f32 \* State\_cpst->Y1) + K\_f32 \* (1 – TeQ\_f32) \* ((X\_f32 -

K\_f32 Amplification factor TeQ\_f32 Time equivalent dT\_f32 Sample Time

Yn= exp(-dT/T1) \* Yn-1+ K \* (1- exp(-dT/T1)) \* ((Xn - Xn-1) / dT)

If (TeQ\_f32 = 0) then DT1 controller follows Input value, Output\_value = K\_f32 \* (X\_f32 - State\_cpst->X1) / dT\_f32

Calculated Output\_value shall be stored to State\_cpst->Y1.

State\_cpst Pointer to state structure

32 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

⌋()

⌋()

**[SWS\_Mfl\_00305]**⌈

**[SWS\_Mfl\_00050]** ⌈

*Service ID[hex]:* 0x22

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32 State\_cpst->X2 = X2\_f32

**[SWS\_Mfl\_00051]**⌈

**[SWS\_Mfl\_00052]**⌈

**[SWS\_Mfl\_00306]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

State\_cpst->X1 = X\_f32

**8.5.4.4.3 Set 'DT1' State Value – Type1**

*Service name:* Mfl\_DT1Typ1SetState

)

None

Initialisation of output state variable Y1.

Initialisation of input state variables X1 and X2.

**8.5.4.4.4 Set 'DT1' State Value – Type2**

*Service name:* Mfl\_DT1Typ2SetState

This routine can be realised using inline function.

*Syntax:* void Mfl\_DT1Typ2SetState(

float32 X1\_f32, float32 Y1\_f32

This routine can be realised using inline function.

*Syntax:* void Mfl\_DT1Typ1SetState(

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X1\_f32, float32 X2\_f32, float32 Y1\_f32

*Parameters (out):* State\_cpst Pointer to internal state structure

*Description:* The routine initialises internal state variables of a DT1 element.

Mfl\_StateDT1Typ1\_Type\* State\_cpst,

X1\_f32 Initial value for the input state X1 X2\_f32 Initial value for the input state X2 Y1\_f32 Initial value for the output state

33 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Mfl\_StateDT1Typ2\_Type\* State\_cpst,

)

None

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

**8.5.4.4.5 Get 'DT1' output – Type1**

*Service name:* Mfl\_DT1Typ1Out\_f32

)

None

This routine can be realised using inline function.

*Syntax:* float32 Mfl\_DT1Typ1Out\_f32(

*Parameters (in):* State\_cpst Pointer to state structure

*Description:* This routine returns 'DT1' controller's output value

*Return value:* float32 Return 'DT1' controller output value

*Parameters (in):* X1\_f32 Initial value for the input state

*Parameters (out):* State\_cpst Pointer to internal state structure

*Description:* The routine initialises internal state variables of a DT1 element.

Y1\_f32 Initial value for the output state

*Service ID[hex]:* 0xC1

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

**[SWS\_Mfl\_00307]**⌈

**[SWS\_Mfl\_00308]**⌈

**[SWS\_Mfl\_00053]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None

*Available via:* Mfl.h

Output value = State\_cpst->Y1

**8.5.4.4.6 Get 'DT1' output – Type2**

This routine can be realised using inline function.

**[SWS\_Mfl\_00054]**⌈

**[SWS\_Mfl\_00310]** ⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

34 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_StateDT1Typ1\_Type\* State\_cpst

*Service name:* Mfl\_DT1Typ2Out\_f32

)

None

**8.5.4.5 Proportional & Differential controller** 

*Service ID[hex]:* 0xC2

*Parameters (out):* None

*Available via:* Mfl.h

**8.5.4.5.1 PD Controller** 

*Service name:* Mfl\_PDCalc

*Syntax:* void Mfl\_PDCalc(

)

Yn= K(1+Tv/dT) \* Xn- K(Tv/dT) \* Xn-1

**[SWS\_Mfl\_00055]** ⌈

*Service ID[hex]:* 0x2A

*Parameters (in):*

*out):*

⌋ ()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00056]**⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00311]**⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Mfl\_DT1Typ2Out\_f32(

*Parameters (in):* State\_cpst Pointer to state structure

*Description:* This routine returns 'DT1' controller's output value

*Return value:* float32 Return 'DT1' controller output value

This routine is a combination of proportional & differential controller.

float32 X\_f32,

float32 dT\_f32

differential equation

dT\_f32 Sample Time

Mfl\_StatePD\_Type\* State\_cpst,

const Mfl\_ParamPD\_Type\* Param\_cpst,

X\_f32 Input value for the PD controller Param\_cpst Pointer to parameter structure

*Description:* This routine computes proportional plus derivative controller output value using

State\_cpst Pointer to state structure

const Mfl\_StateDT1Typ2\_Type\* State\_cpst

35 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Output\_value = (Param\_cpst->K\_C \* (1+ Param\_cpst->Tv\_C/dT\_f32) \* X\_f32) -

Mfl\_StatePD\_Type\* State\_cpst,

Y1\_f32 Initial value for output state

(Param\_cpst->K\_C \* (Param\_cpst->Tv\_C/dT\_f32) \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X1\_f32, float32 Y1\_f32

*Parameters (in):* X1\_f32 Initial value for input state

*Parameters (out):* State\_cpst Pointer to internal state structure

*Description:* The routine initialises internal state variables of a PD element.

This routine can be realised using inline function.

⌋()

⌋()

⌋()

**[SWS\_Mfl\_00057]**⌈

**[SWS\_Mfl\_00058]**⌈

**[SWS\_Mfl\_00059]** ⌈

*Service ID[hex]:* 0x2B

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

**8.5.4.5.3 Set 'PD' Parameters**

**[SWS\_Mfl\_00060]**⌈

**[SWS\_Mfl\_00061]**⌈

*out):*

⌋ ()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

State\_cpst->X1 = X\_f32

**8.5.4.5.2 PD Set State Value**

*Service name:* Mfl\_PDSetState

*Syntax:* void Mfl\_PDSetState(

)

None

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

State\_cpst->Y1 = Output\_value

36 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

This routine can be realised using inline function.

*Parameters (in):* K\_f32 Amplification factor

float32 K\_f32, float32 Tv\_f32

Tv\_f32 Lead time

*Parameters (out):* Param\_cpst Pointer to internal parameter structure

*Description:* The routine sets the parameter structure of a PD element.

Mfl\_ParamPD\_Type\* Param\_cpst,

**[SWS\_Mfl\_00062]** ⌈

*Service ID[hex]:* 0x2C

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

Param\_cpst->K\_C = K\_f32

Param\_cpst->Tv\_C = Tv\_f32

**8.5.4.5.4 Get 'PD' output**

*Service name:* Mfl\_PDOut\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Mfl\_00066]** ⌈

*Service ID[hex]:* 0x2D

*Parameters (out):* None

*Available via:* Mfl.h

*Parameters (in-*

*out):*

⌋ ()

Initialisation of amplification factor.

Initialisation of lead time state variable

This routine can be realised using inline function.

*Parameters (in):* State\_cpst Pointer to state structure

*Return value:* float32 Return 'PD' controller output value *Description:* This routine returns 'PD' controllers output value.

*Syntax:* float32 Mfl\_PDOut\_f32(

)

None

**[SWS\_Mfl\_00063]**⌈

**[SWS\_Mfl\_00064]**⌈

*out):*

⌋ ()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfl\_PDSetParam

*Syntax:* void Mfl\_PDSetParam(

)

None

37 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_StatePD\_Type\* State\_cpst

**[SWS\_Mfl\_00067]**⌈

⌋()

Output value = State\_cpst->Y1

**8.5.4.6 Integral component** 

**8.5.4.6.1 'I' Controller** 

*Service name:* Mfl\_ICalc

*Syntax:* void Mfl\_ICalc(

)

None

**[SWS\_Mfl\_00068]** ⌈

*Service ID[hex]:* 0x30

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

Yn= Yn-1 + K \* dT \* Xn-1

This derives implementation:

and State\_cpst->X1 respectively. State\_cpst->Y1 = Output\_value

**8.5.4.6.2 'I' Controller with limitation**

**[SWS\_Mfl\_00069]**⌈

**[SWS\_Mfl\_00070]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00320]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

This routine calculates Integration element.

float32 X\_f32,

float32 K\_f32, float32 dT\_f32

*Parameters (out):* State\_cpst Pointer to state variable.

Mfl\_StateI\_Type\* State\_cpst,

X\_f32 Input value for the 'I' controller

*Description:* This routine computes I controller output value using differential equation

K\_f32 Amplification factor dT\_f32 Sample Time

Output\_value = State\_cpst->Y1 + K\_f32 \* dT\_f32 \* State\_cpst->X1

38 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Calculated Output\_value and current input value shall be stored to State\_cpst->Y1

*Service name:* Mfl\_ILimCalc

*Service ID[hex]:* 0x32

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

Yn= Yn-1 + K \* dT \* Xn-1

This derives implementation:

**[SWS\_Mfl\_00321]**⌈

**[SWS\_Mfl\_00322]**⌈

**[SWS\_Mfl\_00323]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00324]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Mfl\_ILimCalc(

)

float32 X\_f32,

float32 K\_f32,

float32 dT\_f32

Mfl\_StateI\_Type\* State\_cpst,

const Mfl\_Limits\_Type\* Limit\_cpst,

X\_f32 Input value for the 'I' controller

K\_f32 Amplification factor Limit\_cpst Pointer to limit structure

State\_cpst Pointer to state variable

*Description:* This routine computes I controller output value using differential equation

dT\_f32 Sample Time

Output\_value = State\_cpst->Y1 + K\_f32 \* dT\_f32 \* State\_cpst->X1

Limit output value with maximum and minimum controller limits.

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

and State\_cpst->X1 respectively. State\_cpst->Y1 = Output\_value

**8.5.4.6.3 Set limits for controllers**

*Syntax:* void Mfl\_CtrlSetLimit(

float32 Min\_f32, float32 Max\_f32,

*Service name:* Mfl\_CtrlSetLimit

39 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Calculated Output\_value and current input value shall be stored to State\_cpst->Y1

Mfl\_Limits\_Type\* Limit\_cpst

Max\_f32 Maximum limit

Limit\_cpst Pointer to limit structure

Note : "This routine (Mfl\_CtrlSetLimit) is depreciated and will not be supported in fu-

Mfl\_Limits\_Type\* Limit\_cpst,

Max\_f32 Maximum limit

Limit\_cpst Pointer to limit structure

float32 Min\_f32, float32 Max\_f32

*Parameters (in):* Min\_f32 Minimum limit

)

*Description:* Update limit structure

Replacement routine : Mfl\_CtrlSetLimits "

*Syntax:* void Mfl\_CtrlSetLimits(

*Service name:* Mfl\_CtrlSetLimits

)

*Description:* Update limit structure

*Parameters (in):* Min\_f32 Minimum limit

*Service ID[hex]:* 0x34

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

Limit\_cpst->Min\_C = Min\_f32 Limit\_cpst->Max\_C = Max\_f32

**[SWS\_Mfl\_00325]**⌈ Update limit structure

**[SWS\_Mfl\_00367]** ⌈

*Service ID[hex]:* 0xC9

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

Limit\_cpst->Min\_C = Min\_f32 Limit\_cpst->Max\_C = Max\_f32

**8.5.4.6.4 Set 'I' State Value**

This routine can be realised using inline function.

**[SWS\_Mfl\_00368]**⌈ Update limit structure

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

ture release

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

40 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**[SWS\_Mfl\_00071]** ⌈

*Service ID[hex]:* 0x31

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

**8.5.4.6.5 Get 'I' output**

*Service name:* Mfl\_IOut\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Mfl\_00074]** ⌈

*Service ID[hex]:* 0x33

*Parameters (out):* None

*Available via:* Mfl.h

Output value = State\_cpst->Y1

**[SWS\_Mfl\_00075]**⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

**[SWS\_Mfl\_00072]**⌈

**[SWS\_Mfl\_00073]**⌈

*out):*

⌋ ()

⌋()

⌋()

*Service name:* Mfl\_ISetState

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Mfl\_ISetState(

)

None

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.

*Parameters (in):* State\_cpst Pointer to state structure

*Description:* This routine returns 'I' controllers output value.

*Return value:* float32 Return 'I' controller output value

*Syntax:* float32 Mfl\_IOut\_f32(

)

None

Mfl\_StateI\_Type\* State\_cpst,

Y1\_f32 Initial value for output state

float32 X1\_f32, float32 Y1\_f32

*Parameters (in):* X1\_f32 Initial value for input state

*Parameters (out):* State\_cpst Pointer to internal state structure

*Description:* The routine initialises internal state variables of an I element.

41 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_StateI\_Type\* State\_cpst

**8.5.4.7 Proportional & Integral controller**

**[SWS\_Mfl\_00076]** ⌈

*Service ID[hex]:* 0x35

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

This derives implementation:

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00077]**⌈

**[SWS\_Mfl\_00078]**⌈

**[SWS\_Mfl\_00079]**⌈

**[SWS\_Mfl\_00326]** ⌈

State\_cpst->X1 = X\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfl\_PITyp1Calc

*Syntax:* void Mfl\_PITyp1Calc(

)

None

Yn= Yn-1+ K \* Xn- K \* (1 - dT/Tn) \* Xn-1

**8.5.4.7.1 'PI' Controller – Type1 (Implicit type**)

This routine is a combination of Proportional & Integral controller.

float32 X\_f32,

float32 dT\_f32

dT\_f32 Sample Time

*Parameters (out):* State\_cpst Pointer to the internal state structure.

value using differential equation

(1 - Param\_cpst->Tnrec\_C \* dT\_f32) \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

**8.5.4.7.2 'PI' Controller – Type1 with limitation (Implicit type)**

Mfl\_StatePI\_Type\* State\_cpst,

const Mfl\_ParamPI\_Type\* Param\_cpst,

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure

*Description:* This routine computes Proportional plus integral controller (implicit type) output

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* X\_f32) - (Param\_cpst->K\_C \*

42 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Service name:* Mfl\_PITyp1LimCalc

)

*Service ID[hex]:* 0xC3

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

Yn= Yn-1+ K \* Xn- K \* (1 - dT/Tn) \* Xn-1

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00327]**⌈

**[SWS\_Mfl\_00328]**⌈

**[SWS\_Mfl\_00329]**⌈

**[SWS\_Mfl\_00330]**⌈

State\_cpst->X1 = X\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Mfl\_PITyp1LimCalc(

float32 X\_f32,

float32 dT\_f32

dT\_f32 Sample Time

value using differential equation

(1 - Param\_cpst->Tnrec\_C \* dT\_f32) \* State\_cpst->X1)

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

Mfl\_StatePI\_Type\* State\_cpst,

const Mfl\_ParamPI\_Type\* Param\_cpst, const Mfl\_Limits\_Type\* Limit\_cpst,

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

State\_cpst Pointer to the internal state structure

*Description:* This routine computes Proportional plus integral controller (implicit type) output

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* X\_f32) - (Param\_cpst->K\_C \*

43 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**8.5.4.7.3 'PI' Controller – Type2 (Explicit type)**

float32 X\_f32,

float32 dT\_f32

dT\_f32 Sample Time

*Parameters (out):* State\_cpst Pointer to the internal state structure.

value using differential equation

dT\_f32) \* X\_f32) - (Param\_cpst->K\_C \* State\_cpst->X1)

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

**8.5.4.7.4 'PI' Controller – Type2 with limitation (Explicit type)**

float32 X\_f32,

Mfl\_StatePI\_Type\* State\_cpst,

const Mfl\_ParamPI\_Type\* Param\_cpst,

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure

*Description:* This routine computes Proportional plus integral controller (explicit type) output

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* (1 + Param\_cpst->Tnrec\_C \*

**[SWS\_Mfl\_00080]** ⌈

*Service ID[hex]:* 0x36

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

This derives implementation:

State\_cpst->Y1 = Output\_value

*Service name:* Mfl\_PITyp2LimCalc

*Syntax:* void Mfl\_PITyp2LimCalc(

**[SWS\_Mfl\_00081]**⌈

**[SWS\_Mfl\_00082]**⌈

**[SWS\_Mfl\_00083]**⌈

**[SWS\_Mfl\_00331]** ⌈

State\_cpst->X1 = X\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfl\_PITyp2Calc

*Syntax:* void Mfl\_PITyp2Calc(

)

None

Yn= Yn-1 + K \* (1 + dT/Tn) \* Xn - K \* Xn-1

44 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_ParamPI\_Type\* Param\_cpst, const Mfl\_Limits\_Type\* Limit\_cpst,

Mfl\_StatePI\_Type\* State\_cpst,

float32 dT\_f32

dT\_f32 Sample Time

value using differential equation

dT\_f32) \* X\_f32) - (Param\_cpst->K\_C \* State\_cpst->X1)

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

Current input value X\_f32 shall be stored to State\_cpst->X1.

This routine can be realised using inline function.

*Syntax:* void Mfl\_PISetState(

X\_f32 Input value for the 'PI' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

State\_cpst Pointer to the internal state structure

*Description:* This routine computes Proportional plus integral controller (explicit type) output

Output\_value = State\_cpst->Y1 + (Param\_cpst->K\_C \* (1 + Param\_cpst->Tnrec\_C \*

)

*Service ID[hex]:* 0xC4

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

Yn= Yn-1 + K \* (1 + dT/Tn) \* Xn - K \* Xn-1

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

**[SWS\_Mfl\_00332]**⌈

**[SWS\_Mfl\_00333]**⌈

**[SWS\_Mfl\_00334]**⌈

**[SWS\_Mfl\_00335]**⌈

**[SWS\_Mfl\_00084]** ⌈

State\_cpst->X1 = X\_f32

**8.5.4.7.5 Set 'PI' State Value**

*Service name:* Mfl\_PISetState

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

45 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Mfl\_StatePI\_Type\* State\_cpst,

float32 X1\_f32, float32 Y1\_f32

*Parameters (in):* X1\_f32 Initial value for input state

*Parameters (out):* State\_cpst Pointer to internal state structure

*Description:* The routine initialises internal state variables of a PI element.

Y1\_f32 Initial value for output state

Mfl\_ParamPI\_Type\* Param\_cpst,

Tnrec\_f32 Reciprocal follow-up time

*Parameters (out):* Param\_cpst Pointer to internal parameter structure

*Description:* The routine sets the parameter structure of a PI element.

)

None

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

This routine can be realised using inline function.

*Parameters (in):* K\_f32 Amplification factor

float32 K\_f32, float32 Tnrec\_f32

*Service ID[hex]:* 0x37

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

**8.5.4.7.6 Set 'PI' Parameters**

*Service name:* Mfl\_PISetParam

*Syntax:* void Mfl\_PISetParam(

)

None

**[SWS\_Mfl\_00085]**⌈

**[SWS\_Mfl\_00086]**⌈

**[SWS\_Mfl\_00087]** ⌈

*Service ID[hex]:* 0x38

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

Param\_cpst->K\_C = K\_f32

Initialisation of amplification factor.

**[SWS\_Mfl\_00088]**⌈

*out):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

46 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

⌋()

⌋()

**[SWS\_Mfl\_00089]**⌈

**8.5.4.7.7 Get 'PI' output**

*Service name:* Mfl\_PIOut\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Mfl\_00090]** ⌈

*Service ID[hex]:* 0x39

*Parameters (out):* None

*Available via:* Mfl.h

Output value = State\_cpst->Y1

*Service name:* Mfl\_PIDTyp1Calc

)

*Syntax:* void Mfl\_PIDTyp1Calc(

**[SWS\_Mfl\_00091]**⌈

**[SWS\_Mfl\_00092]** ⌈

*Service ID[hex]:* 0x3A

*Parameters (in-* None

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-*

*out):*

⌋ ()

⌋()

Param\_cpst->Tnrec\_C = Tnrec\_f32

Initialisation of reciprocal follow up time state variable

This routine can be realised using inline function.

*Parameters (in):* State\_cpst Pointer to state structure

*Description:* This routine returns 'PI' controllers output value.

**8.5.4.8 Proportional, Integral & Differential controller**

float32 X\_f32,

float32 dT\_f32

dT\_f32 Sample Time

**8.5.4.8.1 'PID' Controller – Type1 (Implicit type)**

This routine is a combination of Proportional, integral & differential controller

Mfl\_StatePID\_Type\* State\_cpst,

const Mfl\_ParamPID\_Type\* Param\_cpst,

*Return value:* float32 Return 'PI' controller output value

const Mfl\_StatePI\_Type\* State\_cpst

*Syntax:* float32 Mfl\_PIOut\_f32(

)

None

47 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure

*Parameters (out):* State\_cpst Pointer to the internal state structure.

type) output value using differential equation

*Description:* This routine computes Proportional plus integral plus derivative controller (implicit

Yn=Yn-1+ K \* (1 + Tv/dT) \* Xn- K \*(1 - dT/Tn + 2Tv/dT) \* Xn-1 + K \* (Tv/dT) \* Xn-2

calc2 = Param\_cpst->K\_C \* (1 - dT\_f32 \* Param\_cpst->Tnrec\_C + 2 \* t\_val) \*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Return value:* None

*Available via:* Mfl.h

This derives implementation:

calc1 = Param\_cpst->K\_C \* (1 + t\_val) \* X\_f32

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2 Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

**8.5.4.8.2 'PID' Controller – Type1 with limitation (Implicit type)**

Mfl\_StatePID\_Type\* State\_cpst,

const Mfl\_ParamPID\_Type\* Param\_cpst, const Mfl\_Limits\_Type\* Limit\_cpst,

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X\_f32,

float32 dT\_f32

dT\_f32 Sample Time

**[SWS\_Mfl\_00093]**⌈

State\_cpst->X1

**[SWS\_Mfl\_00094]**⌈

**[SWS\_Mfl\_00095]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00340]** ⌈

*Service ID[hex]:* 0xC5

*Parameters (in):*

*out):*

*Parameters (in-*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

*Service name:* Mfl\_PIDTyp1LimCalc

)

*Syntax:* void Mfl\_PIDTyp1LimCalc(

48 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

State\_cpst Pointer to the internal state structure

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

*Description:* This routine computes Proportional plus integral plus derivative controller (implicit

Yn=Yn-1+ K \* (1 + Tv/dT) \* Xn- K \*(1 - dT/Tn + 2Tv/dT) \* Xn-1 + K \* (Tv/dT) \* Xn-2

calc2 = Param\_cpst->K\_C \* (1 - dT\_f32 \* Param\_cpst->Tnrec\_C + 2 \* t\_val) \*

type) output value using differential equation

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

calc1 = Param\_cpst->K\_C \* (1 + t\_val) \* X\_f32

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

*Service name:* Mfl\_PIDTyp2Calc

)

*Syntax:* void Mfl\_PIDTyp2Calc(

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2 Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

Current input value X\_f32 shall be stored to State\_cpst->X1.

float32 X\_f32,

float32 dT\_f32

**8.5.4.8.3 'PID' Controller – Type2 (Explicit type)**

**[SWS\_Mfl\_00341]**⌈

State\_cpst->X1

**[SWS\_Mfl\_00342]**⌈

**[SWS\_Mfl\_00343]**⌈

**[SWS\_Mfl\_00344]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00096]** ⌈

*Service ID[hex]:* 0x3B

⌋ ()

⌋()

⌋()

⌋()

⌋()

49 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_ParamPID\_Type\* Param\_cpst,

Mfl\_StatePID\_Type\* State\_cpst,

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure

*Description:* This routine computes Proportional plus integral plus derivative controller (explicit

Yn = Yn-1 + K \* (1 + dT/Tn+ Tv/dT) \* Xn- K \*(1 + 2Tv/dT) \* Xn-1+ K \* (Tv/dT) \* Xn-2

calc1 = Param\_cpst->K\_C \* (1 + dT\_f32 \* Param\_cpst->Tnrec\_C + t\_val) \* X\_f32

dT\_f32 Sample Time

*Parameters (out):* State\_cpst Pointer to the internal state structure

type) output value using differential equation

calc2 = Param\_cpst->K\_C \* (1 + 2 \* t\_val) \* State\_cpst->X1

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

**8.5.4.8.4 'PID' Controller – Type2 with limitation (Explicit type)**

float32 X\_f32,

float32 dT\_f32

Current input value X\_f32 shall be stored to State\_cpst->X1.

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2 Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

This derives implementation:

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

*Service name:* Mfl\_PIDTyp2LimCalc

)

*Syntax:* void Mfl\_PIDTyp2LimCalc(

**[SWS\_Mfl\_00097]**⌈

**[SWS\_Mfl\_00098]**⌈

**[SWS\_Mfl\_00099]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00345]** ⌈

*Service ID[hex]:* 0xC6

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

50 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_ParamPID\_Type\* Param\_cpst, const Mfl\_Limits\_Type\* Limit\_cpst,

Mfl\_StatePID\_Type\* State\_cpst,

X\_f32 Input value for the 'PID' controller Param\_cpst Pointer to parameter structure Limit\_cpst Pointer to limit structure

State\_cpst Pointer to the internal state structure

*Description:* This routine computes Proportional plus integral plus derivative controller (explicit

Yn = Yn-1 + K \* (1 + dT/Tn+ Tv/dT) \* Xn- K \*(1 + 2Tv/dT) \* Xn-1+ K \* (Tv/dT) \* Xn-2

calc1 = Param\_cpst->K\_C \* (1 + dT\_f32 \* Param\_cpst->Tnrec\_C + t\_val) \* X\_f32

dT\_f32 Sample Time

type) output value using differential equation

calc2 = Param\_cpst->K\_C \* (1 + 2 \* t\_val) \* State\_cpst->X1

Limit output value with maximum and minimum controller limits.

Calculated Output\_value shall be stored to State\_cpst->Y1.

Old input value State\_cpst->X1 shall be stored to State\_cpst->X2

Current input value X\_f32 shall be stored to State\_cpst->X1.

This routine can be realised using inline function.

calc3 = Param\_cpst->K\_C \* t\_val \* State\_cpst->X2 Output\_value = State\_cpst->Y1 + calc1 - calc2 + calc3

Where t\_val = Param\_cpst->Tv\_C / dT\_f32

If (Output\_value < Limit\_cpst->Min\_C) Then,

If (Output\_value > Limit\_cpst->Max\_C) Then,

Output\_value = Limit\_cpst->Min\_C

Output\_value = Limit\_cpst->Max\_C

State\_cpst->Y1 = Output\_value

State\_cpst->X2 = State\_cpst->X1

**8.5.4.8.5 Set 'PID' State Value**

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

This derives implementation:

**[SWS\_Mfl\_00346]**⌈

**[SWS\_Mfl\_00347]**⌈

**[SWS\_Mfl\_00348]**⌈

**[SWS\_Mfl\_00349]**⌈

State\_cpst->X1 = X\_f32

**[SWS\_Mfl\_00100]** ⌈

51 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Service name:* Mfl\_PIDSetState

*Syntax:* void Mfl\_PIDSetState(

)

None

Initialisation of output state variable Y1.

Initialisation of input state variable X1.

Initialisation of input state variable X2.

This routine can be realised using inline function.

float32 K\_f32, float32 Tv\_f32, float32 Tnrec\_f32

K\_f32 Amplification factor

Tnrec\_f32 Reciprocal follow-up timer

Tv\_f32 Lead Time

*Syntax:* void Mfl\_PIDSetParam(

*Service ID[hex]:* 0x3C

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

State\_cpst->Y1 = Y1\_f32

State\_cpst->X1 = X1\_f32

State\_cpst->X2 = X2\_f32

**8.5.4.8.6 Set 'PID' Parameters**

*Service name:* Mfl\_PIDSetParam

)

None

**[SWS\_Mfl\_00101]**⌈

**[SWS\_Mfl\_00102]**⌈

**[SWS\_Mfl\_00103]** ⌈

*Service ID[hex]:* 0x3D

*Parameters (in):*

*out):*

*Parameters (in-*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Mfl\_StatePID\_Type\* State\_cpst,

X1\_f32 Initial value for input state X2\_f32 Initial value for input state Y1\_f32 Initial value for output state

float32 X1\_f32, float32 X2\_f32, float32 Y1\_f32

*Parameters (out):* State\_cpst Pointer to internal state structure

*Description:* The routine initialises internal state variables of a PID element.

52 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Mfl\_ParamPID\_Type\* Param\_cpst,

*Parameters (out):* Param\_cpst Pointer to internal parameter structure

*Description:* The routine sets the parameter structure of a PID element.

*Return value:* None

*Available via:* Mfl.h

Param\_cpst->K\_C = K\_f32

Param\_cpst->Tv\_C = Tv\_f32

**8.5.4.8.7 Get 'PID' output**

*Service name:* Mfl\_PIDOut\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

**[SWS\_Mfl\_00107]** ⌈

*Service ID[hex]:* 0x3E

*Parameters (out):* None

*Available via:* Mfl.h

Output value = State\_cpst->Y1

<span id="page-52-0"></span>**8.5.5 Magnitude and Sign**

*Service name:* Mfl\_Abs\_f32

*Syntax:* float32 Mfl\_Abs\_f32(

)

**[SWS\_Mfl\_00110]** ⌈

*Service ID[hex]:* 0x40

*Parameters (in-*

*out):*

⌋()

Initialisation of amplification factor.

Initialisation of lead time state variable

Param\_cpst->Tnrec\_C = Tnrec\_f32

Initialisation of reciprocal follow up time state variable

This routine can be realised using inline function.

*Parameters (in):* State\_cpst Pointer to state structure

*Return value:* float32 Return 'PID' controller output value *Description:* This routine returns 'PID' controllers output value.

float32 ValValue

*Syntax:* float32 Mfl\_PIDOut\_f32(

**[SWS\_Mfl\_00104]**⌈

**[SWS\_Mfl\_00105]**⌈

**[SWS\_Mfl\_00106]**⌈

⌋ ()

⌋()

⌋()

⌋()

53 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

⌋ () **[SWS\_Mfl\_00108]**⌈

const Mfl\_StatePID\_Type\* State\_cpst

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00111]**⌈ ValAbs = | ValValue |

**[SWS\_Mfl\_00112]** ⌈

*Service ID[hex]:* 0x41

*Parameters (out):* None

*Available via:* Mfl.h

ValSign = 1, ValValue > 0.0

ValSign = 0, ValValue == 0.0

ValSign = -1, ValValue < 0.0

*Service name:* Mfl\_Max\_f32

*Syntax:* float32 Mfl\_Max\_f32(

**[SWS\_Mfl\_00113]**⌈

**[SWS\_Mfl\_00114]**⌈

**[SWS\_Mfl\_00115]**⌈

<span id="page-53-0"></span>**8.5.6 Limiting**

**[SWS\_Mfl\_00116]** ⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Service name:* Mfl\_Sign\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* sint8 Mfl\_Sign\_f32(

None

equation.

)

*out):*

⌋ ()

⌋()

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 Absolute value of operand.

float32 ValValue

*Return value:* sint8 Integer representing the sign of the operand.

*Description:* Returns the sign of the argument (ValSign), determined according to the following

following equation.

*Parameters (in):* ValValue Floating-point operand.

*Description:* Returns the absolute value of the argument (ValAbs), determined according to the

54 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

float32 ValValue1,

float32 ValValue2

*Return value:* float32 Maximum value of two arguments.

ing to the following equation.

float32 Value1, float32 Value2

Value2 Floating-point operand.

*Return value:* float32 Minimum value of two arguments.

to the following equation.

*Parameters (in):* Value1 Floating-point operand.

ValValue2 Floating-point operand.

*Description:* Returns the value of the larger of the two arguments (ValMax), determined accord-

*Parameters (in):* ValValue1 Floating-point operand.

)

None

ValMax = ValValue1, ValValue1 ≥ ValValue2 ValMax = ValValue2, ValValue1 < ValValue2

*Syntax:* float32 Mfl\_Min\_f32(

None

)

*Service ID[hex]:* 0x45

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00117]**⌈

**[SWS\_Mfl\_00118]** ⌈

*Service ID[hex]:* 0x46

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

Min = Value1, Value1 ≤ Value2 Min = Value2, Value1 > Value2

*Service name:* Mfl\_RateLimiter\_f32

)

*Syntax:* float32 Mfl\_RateLimiter\_f32(

float32 newval, float32 oldval, float32 maxdif

**[SWS\_Mfl\_00119]**⌈

**[SWS\_Mfl\_00120]** ⌈

*Service ID[hex]:* 0x47

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

*Service name:* Mfl\_Min\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

55 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Description:* Returns the value of the smaller of the two arguments (Min), determined according

maxdif Absolute maximum difference allowed between previous value (oldval) and

*Parameters (in):*

*out):*

⌋ ()

else

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

Result = oldval + maxdif

Result = oldval - maxdif

Result = newval

**[SWS\_Mfl\_00122]** ⌈

*Service ID[hex]:* 0x48

*Parameters (in):*

*out):*

⌋ ()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

newVal = lowLim, val ≤ lowLim newVal = upLim, val ≥ upLim

newVal = val, lowLim < val < upLim

<span id="page-55-0"></span>**8.5.7 Logarithms and Exponentials**

**[SWS\_Mfl\_00123]**⌈

**[SWS\_Mfl\_00130]** ⌈

*Service name:* Mfl\_Pow\_f32

*Service name:* Mfl\_Limit\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Mfl\_Limit\_f32(

)

None

*Return value:* float32 Limited value.

tion.

**[SWS\_Mfl\_00121]**⌈

None

*Return value:* float32 Limited value.

newvalVariable to be limited. oldval Previous value of newval.

if ( newval > oldval ) and (( newval - oldval ) > maxdif )

else if ( newval < oldval ) and (( oldval - newval ) > maxdif )

float32 val, float32 lowLim, float32 upLim

val Quantity to be bounded.

the current value (newval).

*Description:* An increasing value and decreasing value is rate limited by maxdif

56 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

lowLim Lower bound. lowLim shall not be strictly greater than upLim. upLim Upper bound. upLim shall not be strictly lower than lowLim.

*Description:* Returns the bounded value (newVal), determined according to the following equa-

*Syntax:* float32 Mfl\_Pow\_f32(

None

ing equation.

If ValExp = 0, and ValBase = 0, ValResult = 1, ( 0<sup>0</sup>

If ValBase = 0 and ValExp <> 0, ValResult = 0, ( 0ValExp = 0)

float32 ValValue

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 Square root of ValValue

following equation

)

*Service ID[hex]:* 0x50

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

ValResult = ValBaseValExp

**[SWS\_Mfl\_00131]**⌈

**[SWS\_Mfl\_00132]**⌈

**[SWS\_Mfl\_00133]**⌈

**[SWS\_Mfl\_00135]** ⌈

*Service ID[hex]:* 0x51

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00136]**⌈ ValSqrt = ValValue1/2

*Parameters (in-*

*out):*

⌋ ()

will be toward positive infinity.

*Service name:* Mfl\_Sqrt\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Mfl\_Sqrt\_f32(

)

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

float32 ValBase, float32 ValExp

*Return value:* float32 ValBase raised to ValExp power.

ValBase Base to be raised to an exponent.

Valid range:ValBase > 0.0 ValExp Exponent by which to raise the base.

*Description:* Returns the ValBase raised to ValExp power, determined according to the follow-

If ValBase and ValExp are having maximum value of type float32, the return value

= 1)

57 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Description:* Returns the square root of the operand (ValSqrt), determined according to the

⌋()

⌋()

**[SWS\_Mfl\_00137]**⌈

**[SWS\_Mfl\_00140]** ⌈

*Service ID[hex]:* 0x53

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00141]**⌈ ValExp = eValValue

**[SWS\_Mfl\_00142]**⌈

**[SWS\_Mfl\_00145]** ⌈

*Service ID[hex]:* 0x54

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00146]**⌈ ValLog = loge(ValValue)

*out):*

⌋ ()

*Service name:* Mfl\_Log\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

*Service name:* Mfl\_Exp\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Mfl\_Exp\_f32(

None

ValValue Range shall be [-24PI, +24PI]

*Syntax:* float32 Mfl\_Log\_f32(

None

*Description:* Returns the natural (base-e

)

)

ValValue shall be passed as positive value. (ValValue ≥ 0)

float32 ValValue

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 e raised to ValValue power

float32 ValValue

*Parameters (in):* ValValue Floating-point operand.

*Return value:* float32 Natural log of ValValue

ing to the following equation.

following equation.

*Description:* Returns the exponential of the operand (ValExp), determined according to the

58 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Valid range: ValValue > 0.0

) logarithm of the operand (ValLog), determined accord-

⌋()

⌋()

**[SWS\_Mfl\_00147]**⌈

<span id="page-58-0"></span>**8.5.8 Trigonometry**

**[SWS\_Mfl\_00150]** ⌈

*Service ID[hex]:* 0x55

*Parameters (out):* None

*Available via:* Mfl.h

Result: result = sine ( value )

*Service name:* Mfl\_Cos\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Range of value shall be [-24PI, +24PI]

*Syntax:* float32 Mfl\_Cos\_f32(

None

*Parameters (in):* value angle in radians

*Return value:* float32 result = cosine ( value ) *Description:* Calculates the cosine of the argument.

)

float32 value

**[SWS\_Mfl\_00151]**⌈

**[SWS\_Mfl\_00152]**⌈

**[SWS\_Mfl\_00155]** ⌈

*Service ID[hex]:* 0x56

*Parameters (out):* None

*Available via:* Mfl.h

*Parameters (in-*

*out):*

⌋ ()

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

*Service name:* Mfl\_Sin\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

ValValue shall be passed as > 0 value.

*Syntax:* float32 Mfl\_Sin\_f32(

None

*Parameters (in):* value angle in radians

*Return value:* float32 result = sine ( value ) *Description:* Calculates the sine of the argument.

)

float32 value

59 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**[SWS\_Mfl\_00156]**⌈

**[SWS\_Mfl\_00157]**⌈

**[SWS\_Mfl\_00160]** ⌈

*Service ID[hex]:* 0x57

*Parameters (out):* None

*Available via:* Mfl.h

Result: result = tangent( value )

*Service name:* Mfl\_arcSin\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

If the argument is zero, then the result is a zero.

Range of the value shall be [-24PI, +24PI]

*Syntax:* float32 Mfl\_arcSin\_f32(

float32 value

*Parameters (in):* value The value whose arc sine is to be returned

*Return value:* float32 The arc sine of the argument, in radians

*Description:* Returns the arc sine of an angle, in the range of -pi/2 through pi/2.

**[SWS\_Mfl\_00161]**⌈

**[SWS\_Mfl\_00163]**⌈

**[SWS\_Mfl\_00165]** ⌈

*Service ID[hex]:* 0x58

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00167]**⌈

*Parameters (in-*

*out):*

⌋ ()

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

*Service name:* Mfl\_Tan\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋()

⌋()

Result: result = cosine ( value )

Range of value shall be [-24PI, +24PI]

*Syntax:* float32 Mfl\_Tan\_f32(

None

*Parameters (in):* value angle in radians

*Return value:* float32 result = tangent( value ) *Description:* Calculates the tangent of the argument.

)

float32 value

60 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

⌋()

⌋()

ture release

**[SWS\_Mfl\_00168]**⌈

**[SWS\_Mfl\_00350]** ⌈

*Service ID[hex]:* 0xBC

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00352]**⌈

**[SWS\_Mfl\_00353]**⌈

**[SWS\_Mfl\_00170]** ⌈

*Service ID[hex]:* 0x59

*Parameters (out):* None

*Available via:* Mfl.h

*Parameters (in-*

*out):*

⌋ ()

Range of the value shall be [-1, +1]

*Service name:* Mfl\_arcCos\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

Range of the value shall be [-1, +1]

Replacement routine : Mfl\_ArcSin\_f32"

)

None

If the argument is zero, then the result is a zero.

*Syntax:* float32 Mfl\_arcCos\_f32(

float32 value

*Parameters (in):* value The value whose arc cosine is to be returned

*Return value:* float32 The arc cosine of the argument, in radians

*Description:* Returns the arc cosine of an angle, in the range of 0.0 through pi.

*Syntax:* float32 Mfl\_ArcSin\_f32(

float32 value

*Parameters (in):* value The value whose arc sine is to be returned

*Return value:* float32 The arc sine of the argument, in radians

*Description:* Returns the arc sine of an angle, in the range of -pi/2 through pi/2.

*Service name:* Mfl\_ArcSin\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

61 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Note : "This routine (Mfl\_arcSin\_f32) is depreciated and will not be supported in fu-

Note : "This routine (Mfl\_arcCos\_f32) is depreciated and will not be supported in fu-

**[SWS\_Mfl\_00172]**⌈

**[SWS\_Mfl\_00354]** ⌈

*Service ID[hex]:* 0xBD

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00356]**⌈

**[SWS\_Mfl\_00175]** ⌈

*Service ID[hex]:* 0x5A

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00177]**⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

ture release

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

ture release

Range of the value shall be [-1, +1]

Replacement routine : Mfl\_ArcCos\_f32"

*Syntax:* float32 Mfl\_ArcCos\_f32(

float32 value

*Parameters (in):* value The value whose arc cosine is to be returned

*Return value:* float32 The arc cosine of the argument, in radians

float32 value

*Parameters (in):* value The value whose arc tan is to be returned.

*Return value:* float32 the arc tan of the argument, in radians

*Description:* Returns the arc tangent of an angle, in the range of -pi/2 through pi/2.

*Description:* Returns the arc cosine of an angle, in the range of 0.0 through pi.

*Service name:* Mfl\_ArcCos\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

Range of the value shall be [-1, +1]

*Service name:* Mfl\_arcTan\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

*Syntax:* float32 Mfl\_arcTan\_f32(

62 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

If the argument is zero, then the result is a zero with the same sign as the argument.

Note : "This routine (Mfl\_arcTan\_f32) is depreciated and will not be supported in fu-

Replacement routine : Mfl\_ArcTan\_f32"

*Syntax:* float32 Mfl\_ArcTan\_f32(

float32 value

*Parameters (in):* value The value whose arc tan is to be returned.

*Return value:* float32 the arc tan of the argument, in radians

float32 X1\_f32, float32 X2\_f32

X2\_f32 Input value 2

*Return value:* float32 Returns arctan for inputs X1\_f32 & X2\_f32 *Description:* Returns the arc tangent of an angle, in the range of [-pi to pi]

*Description:* Returns the arc tangent of an angle, in the range of -pi/2 through pi/2.

If the argument is zero, then the result is a zero with the same sign as the argument.

*Service name:* Mfl\_ArcTan\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

**[SWS\_Mfl\_00357]** ⌈

*Service ID[hex]:* 0xBE

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00359]**⌈

**[SWS\_Mfl\_00180]** ⌈

*Service ID[hex]:* 0x5B

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00182]**⌈

**[SWS\_Mfl\_00183]**⌈ Z = X2\_f32 / X1\_f32

Result = Z / (1.0 + (0.28 \* Z^2))

Result = (pi / 2) - (Z / (Z^2 + 0.28))

if (Z > 1) Then

if (Z < 1) Then

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfl\_arcTan2\_f32

)

*Parameters (in):* X1\_f32 Input value 1

None

*Syntax:* float32 Mfl\_arcTan2\_f32(

*Parameters (in-*

*out):*

⌋ ()

⌋()

63 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

If the argument is zero, then the result is a zero with the same sign as the argument.

Note : "This routine (Mfl\_arcTan2\_f32) is depreciated and will not be supported in

⌋()

future release

**[SWS\_Mfl\_00360]** ⌈

*Service ID[hex]:* 0xBF

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00362]**⌈

**[SWS\_Mfl\_00363]**⌈

Result = Z / (1.0 + (0.28 \* Z^2))

 Result = (pi / 2) - (Z / (Z^2 + 0.28)) if ( y < 0.0f ) Result = Result - PI;

*Service name:* Mfl\_Average\_f32\_f32

Result = (y < 0.0f) ? Result - PI : Result + PI

*Syntax:* float32 Mfl\_Average\_f32\_f32(

float32 value1, float32 value2

if (|Z| < 1) Then

**8.5.9 Average**

**[SWS\_Mfl\_00190]** ⌈

if (x < 0.0f) Then

if(y > 0.0) then Return PI/2 if(y = 0.0) then Return Zero if(y < 0.0) then Return -PI/2

*out):*

⌋ ()

⌋()

Z = y / x

Else

<span id="page-63-0"></span>⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Replacement routine : Mfl\_ArcTan2\_f32"

*Syntax:* float32 Mfl\_ArcTan2\_f32(

float32 y, float32 x

x x coordinate

*Return value:* float32 Returns arctan for inputs y and x

*Description:* Returns the arc tangent of an angle, in the range of [-pi to pi]

*Service name:* Mfl\_ArcTan2\_f32

)

*Parameters (in):* <sup>y</sup> y coordinate

None

If the x coordinate is zero, then check

64 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

)

*Parameters (in):* value1 Input value1

*Description:* The routine returns average value.

None

*Service name:* Mfl\_ArrayAverage\_f32\_f32

)

None

value2 Input value2

*Return value:* float32 Return value of the function

*Syntax:* float32 Mfl\_ArrayAverage\_f32\_f32(

*Parameters (in):* Array Pointer to an array

Output = (Array[0] + Array[1]+\_ \_ Array[N-1] ) / N

*Syntax:* float32 Mfl\_Hypot\_f32f32\_f32(

float32 x\_value, float32 y\_value

uint32 Count

*Return value:* float32 Return value of the function *Description:* The routine returns average value of an array.

const float32\* Array,

Count Number of array elements

*Service ID[hex]:* 0x61

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

Output = (Value1 + Value2 ) / 2

**[SWS\_Mfl\_00191]**⌈

<span id="page-64-0"></span>**8.5.10 Array Average [SWS\_Mfl\_00192]** ⌈

*Service ID[hex]:* 0x65

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00193]**⌈

<span id="page-64-1"></span>**8.5.11 Hypotenuse**

**[SWS\_Mfl\_00195]** ⌈

*Service ID[hex]:* 0x70

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfl\_Hypot\_f32f32\_f32

)

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

65 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Parameters (in):*

*out):*

⌋ ()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00196]**⌈

<span id="page-65-0"></span>**8.5.12 Ramp routines**

with a specified limited slope.

• Mfl\_RampCalcSwitch • Mfl\_RampCalcJump

*Type:* Structure

*Available via:* Mfl.h

*Available via:* Mfl.h

*Type:* Structure

**[SWS\_Mfl\_00833]** ⌈

⌋ ()

⌋ ()

Structure definition for function argument

*Name:* Mfl\_ParamRamp\_Type

*Name:* Mfl\_StateRamp\_Type

*Description:* Structure definition for Ramp routine

*Description:* Structure definition for Ramp routine

*Element:* float32 State\_f32 State of the ramp

• Mfl\_RampCalc • Mfl\_RampOut\_f32

**[SWS\_Mfl\_00200]** ⌈

None

This service computes the length of a vector:

x\_value First argument

*Return value:* float32 Return value of the function *Description:* This service computes the length of a vector

y\_value Second argument

Result = square\_root ( x\_value \* x\_value + y\_value \* y\_value)

Recommended input range: [-24PI, +24PI]

Recommended input range [-24PI, +24PI]

In case of a change of the input value, the ramp output value follows the input value

Mfl\_ParamRamp\_Type and Mfl\_StateRamp\_Type are the data types for storing ramp parameters. Usage of Switch-Routine and Jump-Routine is optional based on the functionality requirement. Usage of Switch-Routine, Jump-Routine, Calc-Routine and Out-Method have the following precondition concerning the sequence of the calls.

*Element:* float32 SlopePos\_f32 Positive slope for ramp in absolute value

float32 SlopeNeg\_f32 Negative slope for ramp in absolute value

66 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

sint8 Dir\_s8 Ramp direction sint8 Switch\_s8 Position of switch

**8.5.12.1 Ramp routine**

*Service name:* Mfl\_RampCalc

*Syntax:* void Mfl\_RampCalc(

)

float32 X\_f32,

float32 dT\_f32

Mfl\_StateRamp\_Type\* State\_cpst,

State\_cpst Pointer to state structure

*Description:* The ramp output value increases or decreases a value with slope \* dT\_f32 de-

If the ramp state State\_cpst->State\_f32 has reached or crossed the target value X\_f32 while the direction of the ramp had been RISING/FALLING, then set

State\_cpst->State\_f32 = State\_cpst->State\_f32 + (Param\_cpcst->SlopePos\_f32 \*

State\_cpst->State\_f32 = State\_cpst->State\_f32 - (Param\_cpcst->SlopeNeg\_f32 \*

Direction of the ramp is stored so that a change of the target can be recognized and

If ramp direction is rising then ramp increases a value with slope \* dT\_f32

If ramp direction is falling then ramp decreases a value with slope \* dT\_f32

the output will follow immediately to the new target value. State\_cpst->Dir\_s8 states are: RISING, FALLING, END.

Comparison of State and Target decides ramp direction.

pending if (State\_cpst->State\_f32 > X\_f32) or (State\_cpst->State\_f32 < X\_f32).

dT\_f32 Sample Time

const Mfl\_ParamRamp\_Type\* Param\_cpcst,

X\_f32 Target value for the ramp to reach Param\_cpcst Pointer to parameter structure

**[SWS\_Mfl\_00201]** ⌈

*Service ID[hex]:* 0x90

*Parameters (in):*

*out):*

⌋ ()

⌋ ()

dT\_f32)

dT\_f32)

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

State\_cpst->State\_f32 = X\_f32.

if (State\_cpst->Dir\_s8 == RISING)

if (State\_cpst->Dir\_s8 == FALLING)

**[SWS\_Mfl\_00835]**⌈

**[SWS\_Mfl\_00202]**⌈

**[SWS\_Mfl\_00203]**⌈

**[SWS\_Mfl\_00204]**⌈

**[SWS\_Mfl\_00205]**⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

67 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

If(State\_cpst->State\_f32 > X\_f32) then State\_cpst->Dir\_s8 = FALLING If(State\_cpst->State\_f32 < X\_f32) then State\_cpst->Dir\_s8 = RISING If(State\_cpst->State\_f32 == X\_f32) then State\_cpst->Dir\_s8 = END

Mfl\_StateRamp\_Type\* State\_cpst,

State\_cpst Pointer to the state structure

Ramp direction is initialised with END value. User has no possibility to change or

Initialisation of switch variable. User has no possibility to change or modify switch

float32 Val\_f32

*Parameters (in):* Val\_f32 Initial value for state variable

ramp direction states: RISING = 1, FALLING = -1, END = 0

switch states: TARGET\_A = 1, TARGET\_B = -1, OFF = 0

*Description:* Initializes the state, direction and switch parameters for the ramp.

⌋()

**8.5.12.2 Ramp Initialisation**

*Service name:* Mfl\_RampInitState

)

*Syntax:* void Mfl\_RampInitState(

**[SWS\_Mfl\_00208]** ⌈

*Service ID[hex]:* 0x91

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00209]**⌈

**[SWS\_Mfl\_00275]**⌈

**[SWS\_Mfl\_00276]**⌈

initialization value.

**[SWS\_Mfl\_00210]** ⌈

For example:

Initialisation of state variable State\_cpst ->State\_f32 = Val\_f32

State\_cpst->Switch\_s8 = OFF

**8.5.12.3 Ramp Set Slope**

For example:

modify ramp direction. State\_cpst->Dir\_s8 = END

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

68 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Service name:* Mfl\_RampSetParam

)

None

Sets positive and negative ramp slopes.

**8.5.12.4 Ramp Out routine**

*Service name:* Mfl\_RampOut\_f32

)

None

Return Value = State\_cpcst->State\_f32

**8.5.12.5 Ramp Jump routine**

*Service name:* Mfl\_RampCalcJump

*Syntax:* void Mfl\_RampCalcJump(

Param\_cpst->SlopePos\_f32 = SlopePosVal\_f32 Param\_cpst->SlopeNeg\_f32 = SlopeNegVal\_f32

*Syntax:* float32 Mfl\_RampOut\_f32(

*Parameters (in):* State\_cpcst Pointer to the state value

*Description:* Returns the internal state of the ramp element.

*Return value:* float32 Internal state of the ramp element

*Service ID[hex]:* 0x92

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00211]**⌈

**[SWS\_Mfl\_00212]** ⌈

*Service ID[hex]:* 0x93

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00213]**⌈

**[SWS\_Mfl\_00214]** ⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Mfl\_RampSetParam(

Mfl\_ParamRamp\_Type\* Param\_cpst,

SlopeNegVal\_f32 Negative slope value

float32 SlopePosVal\_f32, float32 SlopeNegVal\_f32

*Parameters (out):* Param\_cpst Pointer to parameter structure

*Description:* Sets the slope parameter for the ramp provided by the structure

*Parameters (in):* SlopePosVal\_f32 Positive slope value

Mfl\_ParamRamp\_Type.

69 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

const Mfl\_StateRamp\_Type\* State\_cpcst

float32 X\_f32,

*Parameters (in):* X\_f32 Target value for ramp to jump

ramp functionality is untouched.

called to execute the standard ramp behaviour.

If target value changes to a value contrary to current ramp direction and ramp has not reached its old target value then ramp state jumps to new target value immedi-

Otherwise the previous values of State\_cpst->Dir\_s8 and State\_cpst->State\_f32

Mfl\_StateRamp\_Type\* State\_cpst,

const Mfl\_ParamRamp\_Type\* Param\_cpcst,

Xa\_f32 Target value for the ramp to reach if switch is in position 'A' Xb\_f32 Target value for the ramp to reach if switch is in position 'B'

Param\_cpcstPointer to the parameter structure which contains the positive and

)

*Service ID[hex]:* 0x94

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

State\_cpst->State\_f32 = X\_f32 State\_cpst->Dir\_s8 = END

**8.5.12.6 Ramp switch routine**

*Service name:* Mfl\_RampCalcSwitch\_f32

)

*Syntax:* float32 Mfl\_RampCalcSwitch\_f32(

float32 Xa\_f32, float32 Xb\_f32,

float32 dT\_f32

dT\_f32 Sample Time

**[SWS\_Mfl\_00215]**⌈

should be kept.

**[SWS\_Mfl\_00216]** ⌈

*Service ID[hex]:* 0x95

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-*

*out):*

⌋ ()

ately.

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Mfl\_StateRamp\_Type\* State\_cpst

State\_cpst Pointer to the state value

*Description:* This routine works in addition to main ramp function Mfl\_RampCalc to provide a

faster adaption to target value. If ramp is still rising (or falling) and target value is not reached, then input value of ramp jumps to a lower (or higher) value of current ramp state, ramp will jump to that value immediately. This functionality is helpful if input target value of ramp changes its direction often and significantly and ramp should reach target value faster than without that functionality. If the target is reached or the target does not change its direction, the standard behaviour of

In general, this routine decides whether a jump has to be done or not, if there is a change in the target. After a call to this function, Mfl\_RampCalc function shall be

70 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

negative slope of the ramp

State\_cpst Pointer to actual value of the ramp

*Description:* This routine switches ramp between two target values based on the Switch value.

If ramp is active then ramp will change to reach selected target with defined slope.

then State\_cpst->State\_f32 = State\_cpst->State\_f32 + (Param\_cpcst->SlopePos\_f32

then State\_cpst->State\_f32 = State\_cpst->State\_f32 - (Param\_cpcst->SlopeNeg\_f32

State\_cpst->State\_f32 = target value which is decided by State\_cpst->Switch\_s8.

Once ramp value reaches the selected target value, the ramp direction status is

If the ramp has reached its destination and no change of switch occurs, the output

Return\_value = Xa\_f32 (if State\_cpst->Switch\_s8 is TARGET\_A) Return\_value = Xb\_f32 (if State\_cpst->Switch\_s8 is TARGET\_B)

Calculated ramp value shall be stored to State\_cpst->State\_f32 variable.

*Return value:* float32 Returns the actual state of the ramp

If (State\_cpst->Switch\_s8 == TARGET\_A), target = Xa\_f32 If (State\_cpst->Switch\_s8 == TARGET\_B), target = Xb\_f32

State\_cpst->Dir\_s8 holds direction information Ramp direction status: RISING, FALLING, END

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

Switch decides target to select.

if (State\_cpst->Dir\_s8 == RISING)

else if (State\_cpst->Dir\_s8 == FALLING)

else if (State\_cpst->Dir\_s8 == END)

value follows the actual target value. If(State\_cpst->State\_f32 == target value)

**[SWS\_Mfl\_00217]**⌈

**[SWS\_Mfl\_00218]**⌈

**[SWS\_Mfl\_00219]**⌈

**[SWS\_Mfl\_00220]**⌈

**[SWS\_Mfl\_00221]**⌈

**[SWS\_Mfl\_00222]**⌈

State\_cpst->Dir\_s8 == END

switched to END.

*out):*

⌋ ()

⌋()

⌋()

\* dT\_f32)

\* dT\_f32)

⌋()

⌋()

⌋()

⌋()

71 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Note : "This routine (Mfl\_RampCalcSwitch\_f32) is depreciated and will not be sup-

Mfl\_StateRamp\_Type\* State\_cpst

Switch Switch to decide target value

State\_cpst Pointer to StateRamp structure

*Description:* This routine switches between two target values for a ramp service based on a

Xa\_f32 Target value for the ramp to reach if switch is in position 'A' Xb\_f32 Target value for the ramp to reach if switch is in position 'B'

ported in future release.

**[SWS\_Mfl\_00369]** ⌈

*Service ID[hex]:* 0xCA

*Parameters (in):*

*out):*

⌋ ()

⌋()

switch. ⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00370]**⌈

Return value = Xa\_f32

Return value = Xb\_f32

**[SWS\_Mfl\_00371]**⌈

**[SWS\_Mfl\_00372]**⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Replacement routine : Mfl\_RampCalcSwitch "

*Syntax:* float32 Mfl\_RampCalcSwitch(

float32 Xa\_f32, float32 Xb\_f32, boolean Switch,

*Return value:* float32 Returns the selected target value

Parameter Switch decides which target value is selected.

Switch parameter.

If Switch = TRUE, then Xa\_f32 is selected. State\_cpst->Switch\_s8 is set to TARGET\_A

If Swtich = FALSE, then Xb\_f32 is selected. State\_cpst->Switch\_s8 is set to TARGET\_B

State\_cpst->Dir\_s8 hold direction information

*Service name:* Mfl\_RampCalcSwitch

)

72 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

State\_cpst->Dir\_s8 shall be set to END to reset direction information in case of target

Mfl\_RampCalcSwitch has to be called before Mfl\_RampCalc routine

**8.5.12.7 Get Ramp Switch position**

*Service name:* Mfl\_RampGetSwitchPos

)

None

*Syntax:* boolean Mfl\_RampGetSwitchPos(

function "Mfl\_RampCalcSwitch" or "Mfl\_RampCalc".

*Syntax:* boolean Mfl\_RampCheckActivity(

*Parameters (in):* State\_cpst Pointer to the state structure

*Return value:* boolean return value TRUE or FALSE

return value = TRUE, if Ramp is active (State\_cpst->Dir\_s8 != END) return value = FALSE, if Ramp is inactive (State\_cpst->Dir\_s8 == END)

tive, otherwise it returns FALSE.

**8.5.12.8 Check Ramp Activity**

*Service name:* Mfl\_RampCheckActivity

)

None

*Parameters (in):* State\_cpst Pointer to the state structure

*Return value:* boolean return value TRUE or FALSE *Description:* Gets the current switch position of ramp switch function.

Return value = TRUE if Switch position State\_cpst->Switch\_s8 = TARGET\_A Return value = FALSE if Switch position State\_cpst->Switch\_s8 = TARGET\_B

Note: The function "Mfl\_RampGetSwitchPos" should be called only after calling the

const Mfl\_StateRamp\_Type\* State\_cpst

*Description:* This routine checks the status of the ramp and returns a TRUE if the ramp is ac-

const Mfl\_StateRamp\_Type\* State\_cpst

**[SWS\_Mfl\_00223]** ⌈

*Service ID[hex]:* 0x96

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00224]**⌈

**[SWS\_Mfl\_00225]** ⌈

*Service ID[hex]:* 0x97

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00226]**⌈

*Parameters (in-*

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-*

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

73 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-73-0"></span>**8.5.13 Hysteresis routines**

**[SWS\_Mfl\_00236]** ⌈

*Service ID[hex]:* 0xA0

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00237]**⌈

**[SWS\_Mfl\_00238]**⌈

**[SWS\_Mfl\_00239]**⌈

ter switching point

**[SWS\_Mfl\_00241]** ⌈

*Service ID[hex]:* 0xA3

**8.5.13.2 Hysteresis left right**

*Service name:* Mfl\_HystLeftRight\_f32\_u8

)

*Syntax:* boolean Mfl\_HystLeftRight\_f32\_u8( float32 X, float32 Lsp, float32 Rsp, uint8\* State

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.5.13.1 Hysteresis center half delta**

)

*Service name:* Mfl\_HystCenterHalfDelta\_f32\_u8

*Syntax:* boolean Mfl\_HystCenterHalfDelta\_f32\_u8(

center Center of hysteresis range halfDelta Half width of hysteresis range

*Return value:* boolean Returns TRUE or FALSE depending of input value and state value *Description:* Hysteresis with center and left and right side halfDelta switching point.

Return value is TRUE if input is greater then center plus halfDelta switching point.

Return value is FALSE if input is less then center minus halfDelta switching point.

Return value is former state value if input is in the range of halfDelta around the cen-

State Pointer to state value

float32 X, float32 center, float32 halfDelta,

uint8\* State

X Input value

74 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

X Input value

*Description:* Hysteresis with left and right switching point.

Lsp Left switching point Rsp Right switching point

State Pointer to state value

Return value is TRUE if input is greater then right switching point.

Return value is FALSE if input is less then left switching point.

*Return value:* boolean Returns TRUE or FALSE depending of input value and state value

Return value is former state value if input is between left and right switching points

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00242]**⌈

**[SWS\_Mfl\_00243]**⌈

**[SWS\_Mfl\_00244]**⌈

**[SWS\_Mfl\_00246]** ⌈

*Service ID[hex]:* 0xA5

*Parameters (in):*

*out):*

⌋ ()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.5.13.3 Hysteresis delta right**

)

None

*Service name:* Mfl\_HystDeltaRight\_f32\_u8

*Syntax:* boolean Mfl\_HystDeltaRight\_f32\_u8( float32 X, float32 Delta, float32 Rsp,

X Input value

Rsp Right switching point State Pointer to state value

const uint8\* State

Delta Left switching point = rsp - delta

75 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Return value:* boolean Returns TRUE or FALSE depending of input value and state value

*Description:* Hysteresis with right switching point and delta to left switching point

**[SWS\_Mfl\_00247]**⌈

**[SWS\_Mfl\_00248]**⌈

**[SWS\_Mfl\_00249]**⌈

**[SWS\_Mfl\_00251]** ⌈

*Service ID[hex]:* 0xA7

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00252]**⌈

**[SWS\_Mfl\_00253]**⌈

**[SWS\_Mfl\_00254]**⌈

plus delta.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.5.13.4 Hysteresis left delta**

*Service name:* Mfl\_HystLeftDelta\_f32\_u8

)

*Syntax:* boolean Mfl\_HystLeftDelta\_f32\_u8( float32 X, float32 Lsp, float32 Delta, uint8\* State

X Input value

Lsp Left switching point

State Pointer to state value

Return value is FALSE if input is less then left switching point.

Delta Right switching point = lsp + delta

*Return value:* boolean Returns TRUE or FALSE depending of input value and state value

*Description:* Hysteresis with left switching point and delta to right switching point.

Return value is TRUE if input is greater then left switching point plus delta.

minus delta.

⌋()

⌋()

⌋()

Return value is TRUE if input is greater then right switching point.

Return value is FALSE if input is less then right switching point minus delta.

Return value is former state value if input is between right switching points and right

76 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Return value is former state value if input is between left switching points and left

⌋()

<span id="page-76-0"></span>**8.5.14 Mfl\_DeadTime**

**[SWS\_Mfl\_00256]** ⌈

*Service ID[hex]:* 0xAA

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋ ()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

in case high delay time.

Structure definition for function argument

*Name:* Mfl\_DeadTimeParam\_Type

*Description:* Structure definition for Dead Time routine

**[SWS\_Mfl\_00257]**⌈

**[SWS\_Mfl\_00258]**⌈

**[SWS\_Mfl\_00259]** ⌈

*Type:* Structure

*Available via:* Mfl.h

in future release."

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfl\_DeadTime\_f32\_f32

)

*Syntax:* float32 Mfl\_DeadTime\_f32\_f32( float32 X,

X Input value

DelayTime Time to be delayed StepTime Sample time

*Description:* This routine returns input value with specified delay time.

Buffer size shall be configured as per the delay time range requirement.

float32 DelayTime, float32 StepTime,

Mfl\_DeadTimeParam\_Type\* Param

*Return value:* float32 Returns the actual state of the dead time element as sint16 value

Buffer data stores input samples hence reproduced output signal will reduce samples

*Element:* float32 dsintStatic Time since the last pack was written

float32 \*lszStatic Pointer to actual buffer position float32 \*dtbufBegStatic Pointer to begin of buffer float32 \*dtbufEndStatic Pointer to end of buffer

Param Pointer to parameter structure of type Mfl\_DeadTimeParam\_Type

77 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

"Note: This routine (Mfl\_DeadTime\_f32\_f32) is depreciated and will not be supported

<span id="page-77-0"></span>**8.5.15 Debounce routines**

**8.5.15.1 Mfl\_Debounce**

*Service name:* Mfl\_Debounce\_u8\_u8

)

*Syntax:* boolean Mfl\_Debounce\_u8\_u8(

boolean X,

float32 dT

X Input value

dT Sample Time

*Return value:* boolean Returns the debounced input value

a boolean value.

If(X != State->XOld) then check start debouncing.

otherwise use Param->TimeHighLow

Mfl\_DebounceState\_Type\* State,

const Mfl\_DebounceParam\_Type\* Param,

Param Pointer to state structure of type Mfl\_DebounceState\_Type

State Pointer to structure for debouncing state variables

*Description:* This routine debounces a digital input signal and returns the state of the signal as

If transition is from Low to High, then use Param->TimeLowHigh as debouncing time

State->Timer is incremented with sample time for debouncing input signal.

where TimePeriod = Param->TimeLowHigh or Param->TimeHighLow

Once reached to the set period, old state is updated with X.

State->XOld = X, and stop the timer, State->Timer = 0

**[SWS\_Mfl\_00260]** ⌈

*Service ID[hex]:* 0xB0

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00261]**⌈

**[SWS\_Mfl\_00262]**⌈

**[SWS\_Mfl\_00263]**⌈

State->Timer += dT;

**[SWS\_Mfl\_00264]**⌈

State->XOld = X

If(State ->Timer ≥ TimePeriod)

Return value = State->XOld

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

78 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Old value shall be returned as a output value. Current input is stored to old state.

in 10ms steps

in 10ms steps

float32 TimeLowHigh Time for a Low to High transition, given

Structure definition for function argument

*Name:* Mfl\_DebounceParam\_Type

*Name:* Mfl\_DebounceState\_Type

*Description:* Structure definition for Debouncing parameters

*Description:* Structure definition for Debouncing state variables

*Element:* float32 TimeHighLow Time for a High to Low transition, given

*Element:* boolean XOld Old input value from last call

Mfl\_DebounceState\_Type\* State,

float32 Timer Timer for internal state

**[SWS\_Mfl\_00265]** ⌈

*Type:* Structure

*Available via:* Mfl.h

*Type:* Structure

**8.5.15.2 Mfl\_DebounceInit**

*Service name:* Mfl\_DebounceInit

)

None

Sets the input state to the given init value.

*Syntax:* void Mfl\_DebounceInit(

boolean X

*Parameters (out):* State Pointer to structure for debouncing state variables

*Description:* This routine call shall stop the debouncing timer.

*Parameters (in):* X Initial value for the input state

*Available via:* Mfl.h

**[SWS\_Mfl\_00266]** ⌈

*Service ID[hex]:* 0xB1

*Return value:* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00267]**⌈ State->Timer = 0

**[SWS\_Mfl\_00268]**⌈

State->XOld = X

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Mfl\_00834]** ⌈

⌋ ()

⌋ ()

79 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**8.5.15.3 Mfl\_DebounceSetParam**

*Service name:* Mfl\_DebounceSetparam

)

None

Param-> TimeHighLow = THighLow Param-> TimeLowHigh = TLowHigh

*Service name:* Mfl\_DebounceSetParam

)

None

to high for debouncing.

to high for debouncing.

Replacement routine : Mfl\_DebounceSetParam "

*Syntax:* void Mfl\_DebounceSetParam(

*Syntax:* void Mfl\_DebounceSetparam(

Mfl\_DebounceParam\_Type\* Param,

*Parameters (in):* THighLow Value for TimeHighLow of Mfl\_DebounceParam\_Type

*Parameters (out):* Param Pointer to state structure of type Mfl\_DebounceParam\_Type

*Description:* This routine sets timing parameters, time for high to low transition and time for low

Note : "This routine (Mfl\_DebounceSetparam) is depreciated and will not be support-

Mfl\_DebounceParam\_Type\* Param,

*Parameters (in):* THighLow Value for TimeHighLow of Mfl\_DebounceParam\_Type

*Parameters (out):* Param Pointer to state structure of type Mfl\_DebounceParam\_Type

float32 THighLow, float32 TLowHigh

TLowHigh Value for TimeLowHigh of Mfl\_DebounceParam\_Type

float32 THighLow, float32 TLowHigh

**[SWS\_Mfl\_00269]** ⌈

*Service ID[hex]:* 0xB2

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00270]**⌈

ed in future release

**[SWS\_Mfl\_00365]** ⌈

*Service ID[hex]:* 0xC8

*Parameters (in-*

*Return value:* None

*Available via:* Mfl.h

*out):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*out):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

80 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Description:* This routine sets timing parameters, time for high to low transition and time for low

TLowHigh Value for TimeLowHigh of Mfl\_DebounceParam\_Type

**[SWS\_Mfl\_00366]**⌈

**[SWS\_Mfl\_00271]** ⌈

*Service ID[hex]:* 0xB5

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

Example for signed array:

**[SWS\_Mfl\_00273]** ⌈

*Service ID[hex]:* 0xBA

*Parameters (out):* None *Return value:* None

*Available via:* Mfl.h

Example for signed array:

*Parameters (in-*

*out):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-80-1"></span>**8.5.17 Descending Sort Routine** 

*Service name:* Mfl\_SortDescend\_f32

)

*Syntax:* void Mfl\_SortDescend\_f32(

*Parameters (in):* Num Size of an data array

*Parameters (in-*

*out):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋()

Param-> TimeHighLow = THighLow Param-> TimeLowHigh = TLowHigh

<span id="page-80-0"></span>**8.5.16 Ascending Sort Routine** 

*Service name:* Mfl\_SortAscend\_f32

)

*Syntax:* void Mfl\_SortAscend\_f32(

*Parameters (in):* Num Size of an data array

float32\* Array, uint16 Num

sorted array result via pointer

Input array : float32 Array [5] = {-42.0, -10.0, 88.0, 8.0, 15.0}; Result : Array will be sorted to [-42.0, -10.0, 8.0, 15.0, 88.0]

> float32\* Array, uint16 Num

sorted array result via pointer

Input array : float32 Array [5] = {-42.0, -10.0, 88.0, 8.0, 15.0}; Result : Array will be sorted to [88.0, 15.0, 8.0, -10.0, -42.0]

Array Pointer to an data array

Array Pointer to an data array

*Description:* The sorting algorithm modifies the given input array in ascending order & returns

81 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

*Description:* The sorting algorithm modifies the given input array in descending order & returns

<span id="page-81-0"></span>**8.5.18 Median sort routine**

*Service name:* Mfl\_MedianSort\_f32\_f32

)

*Syntax:* float32 Mfl\_MedianSort\_f32\_f32(

uint8 N

*Parameters (in):* N Size of an array

Input array [5] = [42.0, 10.0, 88.0, 8.0, 15.0] Sorted array[5] = [8.0, 10.0, 15.0, 42.0, 88.0]

Sorted\_array[4] = [8.0, 10.0, 15.0, 42.0]

Return\_Value = Sorted\_array [N/2] = 15

Sorted\_array[5] = [8.0, 10.0, 15.0, 42.0, 88.0]

Result = (15.0 + 10.0) / 2.0 = 12.5

float32\* Array,

Array Pointer to an array

*Description:* This routine sorts values of an array in ascending order. Input array passed by the

pointer shall have sorted values after this routine call.

*Return value:* float32 Return value of the function

Returns the median value of sorted array in case of N is even. Result = (Sorted\_array[N/2] + Sorted\_array[(N/2) - 1] ) / 2

Returns the median value of sorted array in case of N is odd.

In above calculation, N/2 shall be rounded off towards 0.

*Syntax:* float32 Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32( <InType> ValInteger

*Service name:* Mfl\_IntToFloatCvrt\_<InTypeMn>\_f32

**[SWS\_Mfl\_00285]** ⌈

*Service ID[hex]:* 0xBB

*Parameters (out):* None

*Available via:* Mfl.h

*Parameters (in-*

*out):*

⌋ ()

⌋()

⌋()

⌋()

For example:

For example:

For example:

Result = 15.0

**[SWS\_Mfl\_00289]**⌈

**[SWS\_Mfl\_00836]** ⌈

**[SWS\_Mfl\_00287]**⌈

**[SWS\_Mfl\_00288]**⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

82 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

)

None

The result shall be round ties to even.

*Parameters (in):* ValInteger Integer value to be converted

*Description:* Returns the Float value for the corresponding Integer input.

*Function ID[hex] Function prototype* 0xD1 float32 Mfl\_IntToFloatCvrt\_u8\_f32(uint8) 0xD2 float32 Mfl\_IntToFloatCvrt\_s8\_f32(sint8) 0xD3 float32 Mfl\_IntToFloatCvrt\_u16\_f32(uint16) 0xD4 float32 Mfl\_IntToFloatCvrt\_s16\_f32(sint16) 0xD5 float32 Mfl\_IntToFloatCvrt\_u32\_f32(uint32) 0xD6 float32 Mfl\_IntToFloatCvrt\_s32\_f32(sint32)

*Syntax:* <OutType> Mfl\_FloatToIntCvrt\_f32\_<OutTypeMn>(

*Parameters (in):* ValFloat Floating-point value to be converted

*Description:* Returns the Integer value for the corresponding floating point input.

*Return value:* <OutType> Returns the integer value

float32 ValFloat

*Service name:* Mfl\_FloatToIntCvrt\_f32\_<OutTypeMn>

)

None

*Service ID[hex]:* 0xCB to 0xD0 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Return value:* float32 Returns the float value

*Service ID[hex]:* 0xD1 to 0xD6 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

Function ID and prototypes

**[SWS\_Mfl\_00837]**⌈

**[SWS\_Mfl\_00838]**⌈

**[SWS\_Mfl\_00839]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00840]**⌈

overflow or underflow.

*out):*

⌋ ()

⌋()

*out):*

⌋ ()

⌋()

⌋()

83 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

The return value shall be saturated to the return type boundary values in the event of

**[SWS\_Mfl\_00841]**⌈

**[SWS\_Mfl\_00842]**⌈

⌋()

⌋()

None

*out):*

Module Id Vendor Id

<span id="page-83-1"></span>**8.7 Version API**

**[SWS\_Mfl\_00815]** ⌈

*Service ID[hex]:* 0xff

*Return value:* None

*Available via:* Mfl.h

**[SWS\_Mfl\_00816]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None *Parameters (in-*

<span id="page-83-2"></span>**8.7.1 Mfl\_GetVersionInfo**

*Service name:* Mfl\_GetVersionInfo

)

None

*Description:* Returns the version information of this library.

Vendor specific version numbers (SRS\_BSW\_00407).

The version information of a BSW module generally contains:

*Syntax:* void Mfl\_GetVersionInfo(

The result shall be rounded toward zero.

<span id="page-83-0"></span>**8.6 Examples of use of functions**

*Function ID[hex] Function prototype* 0xCB uint8 Mfl\_FloatToIntCvrt\_f32\_u8(float32) 0xCC sint8 Mfl\_FloatToIntCvrt\_f32\_s8(float32) 0xCD uint16 Mfl\_FloatToIntCvrt\_f32\_u16(float32) 0xCE sint16 Mfl\_FloatToIntCvrt\_f32\_s16(float32) 0xCF uint32 Mfl\_FloatToIntCvrt\_f32\_u32(float32) 0xD0 sint32 Mfl\_FloatToIntCvrt\_f32\_s32(float32)

84 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module. Format according [BSW00321]

⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003, SRS\_BSW\_00318, SRS\_BSW\_00321)

If source code for caller and callee of Mfl\_GetVersionInfo is available, the Mfl library should realize Mfl\_GetVersionInfo as a macro defined in the module's header file. ⌋

(SRS\_BSW\_00407, SRS\_BSW\_00411)

The Mfl library does not have scheduled functions.

<span id="page-84-0"></span>**8.8 Call-back notifications**

<span id="page-84-1"></span>**8.9 Scheduled functions**

<span id="page-84-2"></span>**8.10 Expected Interfaces**

<span id="page-84-3"></span>**8.10.1 Mandatory Interfaces**

<span id="page-84-4"></span>**8.10.2 Optional Interfaces**

<span id="page-84-5"></span>**8.10.3 Configurable interfaces**

None

None

None

None

None

85 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-85-0"></span>**9 Sequence diagrams**

Not applicable.

86 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

<span id="page-86-0"></span>**10 Configuration specification**

<span id="page-86-1"></span>**10.1Published Information**

<span id="page-86-2"></span>**10.2Configuration option**

ror shall not be configurable. ⌋ (SRS\_LIBS\_00001)

SRS\_BSW\_00379)

87 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -

**[SWS\_Mfl\_00814]** ⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-10-3) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modules [\[1\].](#page-10-4) ⌋ (SRS\_BSW\_00402, SRS\_BSW\_00374,

**[SWS\_Mfl\_00818]** ⌈The Mfl library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of er-

However, a library vendor is allowed to add specific configuration options concerning

library implementation, e.g. for resources consumption optimization.

Additional module-specific published parameters are listed below if applicable.

<span id="page-87-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification.

**[SWS\_Mfl\_00822]**⌈

⌋(SRS\_BSW\_00448)

88 of 88 Document ID 397: AUTOSAR\_SWS\_MFLLibrary - AUTOSAR confidential -