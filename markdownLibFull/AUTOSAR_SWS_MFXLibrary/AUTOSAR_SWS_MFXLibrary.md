Added requirement tracing information for SWS\_Mfx\_00024 Removal of (\*\*) from Mul variants in

 Renamed "Development Error Tracer" to "Default Error Tracer" in

 The renaming of "Development Error Tracer" to "Default Error Tracer"

Maximum shift value updated for

Updated SWS\_Mfx\_00073 for clarity

 Updated SWS\_Mfx\_00017 for shift value of Function ID 0x200 to 0x205

 Updated SWS\_Mfx\_00001 under Section 5.1 File Structure.

Minor corrections and clarifications

is done in abbreviations Removal of the requirement

SWS\_Mfx\_00204

SWS\_Mfx\_00064

Clarifications

from 64 to 63

in min/max handling

SWS\_Mfx\_00024 Addition of (\*) for 0x078

abbreviations

1 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Fixed Point

Math Routines

Editorial changes

Modified

Modified

Modified

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 394

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Corrections and removals of dupli-

 Addition to the list of function for consistency and completeness

New API created to achieve comple-

 File structure has been detailed for what concerns naming conventions

Fix typing errors in document

Editorial Changes

cate functions Editorial changes

Editorial Changes

tion of the need

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Management

Administration

Administration

Administration

Administration

Release

Release Management

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

3 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

 addition subtraction absolute value

division

 modulo limitation

 addition subtraction absolute value

division

multiplication

multiplication

absolute value of differences

absolute value of differences

 combination of multiplication and division combination of multiplication and shift right

conversion (specific to 2<sup>n</sup> Scaled Integers)

combination of division and shift left

TOSAR library dedicated to arithmetic routines for fixed point values.

This mathematical library (MFX) contains the following routines :

Some of these functions are proposed too for 2<sup>n</sup> Scaled Integers :

This specification specifies the functionality, API and the configuration of the AU-

6 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

All routines are re-entrant and can be used by multiple runnables at the same time.

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

DivShLeft Combination of division and shift left

Minmax Limitation with only one value for min and max

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_PlatformTypes

u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_PlatformTypes

MulDiv Combination of multiplication and division MulShRight Combination of multiplication and shift right

AbsDiff Absolute value of a difference

*Abbreviation / Acronym:*

Abs Absolute value

BSW Basic Software DET Default Error Tracer

ECU Electronic Control Unit Limit Limitation routine

MFX/Mfx Math – Fixed Point library

Add Addition AR Autosar

Div Division

Max Maximum

Min Minimum

Mod Modulo routine Mul Multiplication

Sub Subtraction

SWS Software Specification

Acronyms and abbreviations, which have a local scope and therefore are not con-

tained in the AUTOSAR glossary, must appear in a local glossary.

7 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-4"></span>[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

[8] Specification of C Implementation Rules,

AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

AUTOSAR\_TR\_CImplementationRules.pdf

[10] ISO/IEC 9899:1990 Programming Language – C

[4] Specification of ECU Configuration,

[6] Specification of Platform Types,

AUTOSAR\_SRS\_Libraries.pdf

[9] Specification of Standard Types,

[7] Requirement on Libraries,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[5] AUTOSAR Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-7-3"></span>[3] General Requirements on Basic Software Modules,

<span id="page-7-1"></span>**3.1 Input documents** 

8 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

 No requirements on Service library can be implemented in multiple ways. Many small routines can be combined into one implementation file. For bigger routines, one file shall contain one routine implementation. Generally one routine per object file is recommended from linker optimization point of view. For Bit handling routines more routines can contribute to form one object file. This kind of grouping is

not achieved in Release 4.0, Rev001 and will be addressed in Release 4.0,

<span id="page-8-1"></span>**4.1 Limitations**

rev002

No restrictions.

9 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

**[SWS\_Mfx\_00001]** ⌈The MFX module shall provide the following files:

below options and there is no restriction to follow the same.

eg.: Mfx\_NomMath.c, Mfx\_ScaledMath.c

2.3 Group by method family: if it makes sense

C files, Mfx\_<name>.c used to implement the library. All C files shall be pre-

Implementation & grouping of routines with respect to C files is recommended as per

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

2.5 Group by other methods: (individual grouping allowed)

Option 3 : <Name> can be removed so that single C file shall contain all MFX func-

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

<span id="page-9-1"></span>**5.1 File structure**

fixed with 'Mfx'. ⌋ (SRS\_LIBS\_00005)

eg.: Mfx\_Add\_u8u8\_u8.c etc.

eg.: Mfx\_Add.c

eg.: Mfx\_Add8.c

tions, eg.: Mfx.c.

options.

2.1 Group by object family:

2.2 Group by routine family:

2.4 Group by architecture:

10 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirements traceability**

cation information

**Requirement Description Satisfied by**

following data types instead of native C data types

SRS\_BSW\_00305 Data types naming convention SWS\_Mfx\_00024

Modules shall be enumerated according specific rules

placed and organized in a standard type header file

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Mfx\_00212

the header file and in the module XML description file.

SRS\_BSW\_00402 Each module shall provide version information SWS\_Mfx\_00214

the version information of a dedicated module imple-

naming rule for enabling/disabling the existence of the

RAM segments which are not to be initialized during

SRS\_LIBS\_00003 A library shall be operational until the shutdown SWS\_Mfx\_00201 SRS\_LIBS\_00004 Using libraries shall not pass through a port interface SWS\_Mfx\_00203

SRS\_LIBS\_00007 Using a library should be documented SWS\_Mfx\_00205

SRS\_LIBS\_00017 Usage of macros should be avoided SWS\_Mfx\_00207

value of input parameters, shall be listed in SWS

that the library code is shared between all callers

SRS\_BSW\_00003 All software modules shall provide version and identifi-

SRS\_BSW\_00007 All Basic SW Modules written in C language shall conform to the MISRA C 2012 Standard.

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file shall provide version numbers in the header file

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00374 All Basic Software Modules shall provide a readable module vendor identification

SRS\_BSW\_00379 All software modules shall provide a module identifier in

SRS\_BSW\_00407 Each BSW module shall provide a function to read out

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a

SRS\_BSW\_00437 Memory mapping shall provide the possibility to define

SRS\_LIBS\_00001 The functional behavior of each library functions shall

SRS\_LIBS\_00002 A library shall be operational before all BSW modules

SRS\_LIBS\_00005 Each library shall provide one header file with its public

SRS\_LIBS\_00013 The error cases, resulting in the check at runtime of the

SRS\_LIBS\_00015 It shall be possible to configure the microcontroller so

mentation

API

startup

interface

not be configurable

and application SW-Cs

and platform independent

11 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

SWS\_Mfx\_00215

SWS\_Mfx\_00209

SWS\_Mfx\_00212

SWS\_Mfx\_00213

SWS\_Mfx\_00215

SWS\_Mfx\_00215

SWS\_Mfx\_00211

SWS\_Mfx\_00214

SWS\_Mfx\_00214

SWS\_Mfx\_00215, SWS\_Mfx\_00216

SWS\_Mfx\_00216

SWS\_Mfx\_00210

SWS\_Mfx\_00218

SWS\_Mfx\_00200

SWS\_Mfx\_00001

SWS\_Mfx\_00217, SWS\_Mfx\_00220

SWS\_Mfx\_00206

SRS\_LIBS\_00018 A library function may only call library functions SWS\_Mfx\_00208

12 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-12-0"></span>**7 Functional specification**

**[SWS\_Mfx\_00227]** ⌈No error classification definition as DET call not supported by li-

**[SWS\_Mfx\_00220]** ⌈Error detection: Function should check at runtime (both in production and development code) the value of input parameters, especially cases

where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the function specification. All the error cases shall be listed in SWS and the function should return a specified value (in SWS) that is not configurable. This value is dependant of the function and the error case so it is determined case by

If values passed to the routines are not valid and out of the function specification,

or a negative number of samples of an axis distribution is passed to a routine. ⌋

**[SWS\_Mfx\_00217]** ⌈The functions shall not call the DET for error notification. ⌋

**[SWS\_Mfx\_00200]** ⌈MFX library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or

**[SWS\_Mfx\_00201]** ⌈MFX library shall not require a shutdown operation phase. ⌋

<span id="page-12-1"></span>**7.1 Error classification**

<span id="page-12-2"></span>**7.2 Error detection** 

then such error are not detected.

<span id="page-12-3"></span>**7.3 Error notification** 

E.g. If passed value > 32 for a bit-position

<span id="page-12-4"></span>**7.4 Initialization and shutdown**

EcuM, thus the library shall be ready. ⌋ (SRS\_LIBS\_00002)

brary ⌋ ( )

case.

(SRS\_LIBS\_00013)

(SRS\_LIBS\_00013)

(SRS\_LIBS\_00003)

<span id="page-12-5"></span>**7.5 Using Library API**

13 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

**[SWS\_Mfx\_00203]** ⌈MFX API can be directly called from BSW modules or SWC. No

port definition is required. It is a pure function call. ⌋ (SRS\_LIBS\_00004)

**[SWS\_Mfx\_00205]** ⌈Using a library should be documented. if a BSW module or a

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where

**[SWS\_Mfx\_00206]** ⌈The MFX library shall be implemented in a way that the code

**[SWS\_Mfx\_00207]** ⌈Usage of macros should be avoided. The function should be

**[SWS\_Mfx\_00208]** ⌈A library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions. Because a library function shall be re-entrant. But other BSW modules functions may not be re-entrant.

**[SWS\_Mfx\_00209]** ⌈The library, written in C programming language, should con-

**[SWS\_Mfx\_00210]** ⌈Each AUTOSAR library Module implementation <library>\*.c

<library>\*.h shall map their code to memory sections using the AUTOSAR memory

**[SWS\_Mfx\_00211]** ⌈Each AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the

**[SWS\_Mfx\_00212]** ⌈All AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be compliant only with a platform. ⌋ (SRS\_BSW\_00378, SRS\_BSW\_00304)

**[SWS\_Mfx\_00213]** ⌈All AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be com-

can be shared among callers in different memory partitions. ⌋ (SRS\_LIBS\_00015)

declared as function or inline function. Macro #define should not be used. ⌋

SWC uses a Library, the developer should add an Implementation-

DependencyOnArtifact in the BSW/SWC template.

they are integrated. ⌋ (SRS\_LIBS\_00007)

<span id="page-13-0"></span>**7.6 Library implementation**

(SRS\_LIBS\_00017)

⌋ (SRS\_LIBS\_00018)

⌋ (SRS\_BSW\_00007)

and

form to the MISRA C Standard.

Please refer to SWS\_BSW\_00115 for more details.

mapping mechanism. ⌋ (SRS\_BSW\_00437)

header file StandardTypes.h. ⌋ (SRS\_BSW\_00348)

pliant only with a platform. ⌋ (SRS\_BSW\_00306)

14 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

**[SWS\_Mfx\_00225]** ⌈ Integral promotion has to be adhered to when implementing Mfx services. Thus, to obtain maximal precision, intermediate results shall not be lim-

ited. ⌋ ()

15 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-15-0"></span>**8 API specification**

*Module Imported Type*

In this chapter, all types included from the following modules are listed:

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software, these types are defined in PlatformTypes.h [6]. The following mnemonics are used in the library routine names.

> **signed 8-Bit** sint8 s8 **signed 16-Bit** sint16 s16 **signed 32-Bit** sint32 s32 **unsigned 8-Bit** uint8 u8 **unsigned 16-Bit** uint16 u16 **unsigned 32-Bit** uint32 u32

> > **Table 1: Base Types**

As described in [6], the ranges for each of the base types are shown in Table 2.

**Base Type Range**

**sint16** [ -32768, 32767 ] **uint32** [ 0, 4294967295 ]

**Table 2: Ranges for Base Types**

mnemonics will be used in the name of the routines (using <InTypeMn1> that

the real type will be used in the description of the prototypes of the routines

**sint32** [ -2147483648, 2147483647 ]

**uint8** [ 0, 255 ] **sint8** [ -128, 127 ] **uint16** [ 0, 65535 ]

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

(using <InType1> or <OutType>).

**Size Platform Type Mnemonic**

Std\_Types sint8, uint8, sint16, uint16, sint32, uint32

the integer types will vary between implementations.

<span id="page-15-1"></span>**8.1 Imported types** 

16 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-16-0"></span>**8.2 Type definitions**

<span id="page-16-1"></span>**8.3 Comment about rounding**

Two types of rounding can be applied:

 0 <= X < 0.5 rounded to 0 0.5 <= X < 1 rounded to 1 -0.5 < X <= 0 rounded to 0 -1 < X <= -0.5 rounded to -1

<span id="page-16-2"></span>**8.4 Comment about routines optimization**

compile time. It may not contain a variable or function call.

<span id="page-16-4"></span>**8.5 Mathematical routines definitions**

)

*Service ID[hex]:* 0x01 to 0x18 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

ROM/throughput penalty when constant expressions are not used.

*Service name:* Mfx\_Add\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

Results are "rounded off", it means:

Results are rounded towards zero: 0 <= X < 1 rounded to 0 -1 < X <= 0 rounded to 0

<span id="page-16-3"></span>**8.4.1 Optimized with constants**

function "must be constant".

<span id="page-16-5"></span>**8.5.1 Additions**

**[SWS\_Mfx\_00002]** ⌈

None.

17 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Syntax:* <OutType> Mfx\_Add\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

For optimization purpose, in some routines, it is mandatory that an argument of the

The requirement is that the expression must be fully evaluated at compile time. It may be a constant literal, macro, or arithmetic expression that can be computed at

For example, the parameters for the radix points are constant expressions so that they may be eliminated after the pre-process phase of compilation. When implemented properly as an inline function or macro, the calculations for the number of shifts necessary are done at compile time, not at run time. There is a

*Parameters (in):* x\_value First argument

This routine makes an addition between the two arguments:

*Return value:* <OutType> Result of the calculation *Description:* This routine makes an addition between the two arguments.

None

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

Return-value = x\_value + y\_value

Here is the list of implemented functions.

**[SWS\_Mfx\_00006]**⌈

**[SWS\_Mfx\_00007]**⌈

**[SWS\_Mfx\_00008]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

y\_value Second argument

Return-value shall be saturated to boundary values in the event of negative or posi-

0x001 uint8 Mfx\_Add\_u8u8\_u8( uint8 , uint8); 0x002 uint8 Mfx\_Add\_u8s8\_u8( uint8 , sint8); 0x003 sint8 Mfx\_Add\_u8s8\_s8( uint8 , sint8); 0x004 uint8 Mfx\_Add\_s8s8\_u8( sint8 , sint8); 0x005 sint8 Mfx\_Add\_s8s8\_s8( sint8 , sint8); 0x006 uint16 Mfx\_Add\_u16u16\_u16( uint16 , uint16); 0x007 uint16 Mfx\_Add\_u16s16\_u16( uint16 , sint16); 0x008 sint16 Mfx\_Add\_u16s16\_s16( uint16 , sint16); 0x009 uint8 Mfx\_Add\_s16s16\_u8( sint16 , sint16); 0x00A sint8 Mfx\_Add\_s16s16\_s8( sint16 , sint16); 0x00B uint16 Mfx\_Add\_s16s16\_u16( sint16 , sint16); 0x00C sint16 Mfx\_Add\_s16s16\_s16( sint16 , sint16); 0x00D sint8 Mfx\_Add\_u32u32\_s8( uint32 , uint32); 0x00E sint16 Mfx\_Add\_u32u32\_s16( uint32 , uint32); 0x00F uint32 Mfx\_Add\_u32u32\_u32( uint32 , uint32); 0x010 sint32 Mfx\_Add\_u32u32\_s32( uint32 , uint32); 0x011 uint32 Mfx\_Add\_u32s32\_u32( uint32 , sint32); 0x012 sint32 Mfx\_Add\_u32s32\_s32( uint32 , sint32); 0x013 uint32 Mfx\_Add\_s32s32\_u32( sint32 , sint32); 0x014 sint32 Mfx\_Add\_s32s32\_s32( sint32 , sint32); 0x015 uint8 Mfx\_Add\_s32s32\_u8( sint32 , sint32); 0x016 sint8 Mfx\_Add\_s32s32\_s8( sint32 , sint32); 0x017 uint16 Mfx\_Add\_s32s32\_u16( sint32 , sint32); 0x018 sint16 Mfx\_Add\_s32s32\_s16( sint32 , sint32); 0xA01 sint16 Mfx\_Add\_u32s32\_s16( uint32 , sint32); 0xA02 sint8 Mfx\_Add\_u32s32\_s8( uint32 , sint32); 0xA03 uint16 Mfx\_Add\_u32s32\_u16( uint32 , sint32); 0xA04 unit8 Mfx\_Add\_u32s32\_u8( uint32 , sint32);

*Function ID[hex] Function prototype*

18 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0xA05 uint16 Mfx\_Add\_u32u32\_u16( uint32 , uint32); 0xA06 uint8 Mfx\_Add\_u32u32\_u8( uint32 , uint32); 0xA07 sint16 Mfx\_Add\_u16u16\_s16( uint16 , uint16); 0xA08 uint8 Mfx\_Add\_u16u16\_u8( uint16 , uint16); 0xA09 uint8 Mfx\_Add\_u16s16\_u8( uint16 , sint16); 0xA0A sint8 Mfx\_Add\_u16u16\_s8( uint16 , uint16); 0xA0B sint8 Mfx\_Add\_u16s16\_s8( uint16 , sint16); 0xA0C sint8 Mfx\_Add\_u8u8\_s8( uint8 , uint8);

*Service name:* Mfx\_Sub\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Parameters (in):* x\_value First argument

<InType1> x\_value, <InType2> y\_value

*Return value:* <OutType> Result of the calculation *Description:* This routine makes a subtraction between the two arguments.

This routine makes a subtraction between the two arguments:

*Syntax:* <OutType> Mfx\_Sub\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

y\_value Second argument

⌋ ( )

<span id="page-18-0"></span>**8.5.2 Subtractions**

**[SWS\_Mfx\_00009]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

Return-value = x\_value - y\_value

Here is the list of implemented functions.

**[SWS\_Mfx\_00010]**⌈

**[SWS\_Mfx\_00011]**⌈

**[SWS\_Mfx\_00012]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

)

None

*Service ID[hex]:* 0x20 to 0x40 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

19 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x020 uint8 Mfx\_Sub\_u8u8\_u8( uint8 , uint8); 0x021 sint8 Mfx\_Sub\_u8u8\_s8( uint8 , uint8); 0x022 uint8 Mfx\_Sub\_u8s8\_u8( uint8 , sint8); 0x023 sint8 Mfx\_Sub\_s8u8\_s8( sint8 , uint8); 0x024 sint8 Mfx\_Sub\_s8s8\_s8( sint8 , sint8); 0x025 uint8 Mfx\_Sub\_u16u16\_u8( uint16 , uint16); 0x026 sint8 Mfx\_Sub\_u16u16\_s8( uint16 , uint16);

Return-value shall be saturated to boundary values in the event of negative or posi-

*Function ID[hex] Function prototype*

0x027 uint8 Mfx\_Sub\_s16s16\_u8( sint16 , sint16); 0x028 sint8 Mfx\_Sub\_s16s16\_s8( sint16 , sint16); 0x029 uint8 Mfx\_Sub\_s32s32\_u8( sint32 , sint32); 0x02A sint8 Mfx\_Sub\_s32s32\_s8( sint32 , sint32); 0x02B uint16 Mfx\_Sub\_u16u16\_u16( uint16 , uint16); 0x02C uint16 Mfx\_Sub\_u16s16\_u16( uint16 , sint16); 0x02D sint16 Mfx\_Sub\_s16u16\_s16( sint16 , uint16); 0x02E sint16 Mfx\_Sub\_u16s16\_s16( uint16 , sint16); 0x02F uint16 Mfx\_Sub\_s16s16\_u16( sint16 , sint16); 0x030 sint16 Mfx\_Sub\_u16u16\_s16( uint16 , uint16); 0x031 sint16 Mfx\_Sub\_s16s16\_s16( sint16 , sint16); 0x032 uint8 Mfx\_Sub\_s32u32\_u8( sint32 , uint32); 0x033 sint8 Mfx\_Sub\_u32s32\_s8( uint32 , sint32); 0x034 uint16 Mfx\_Sub\_s32u32\_u16( sint32 , uint32); 0x035 uint16 Mfx\_Sub\_u32u32\_u16( uint32 , uint32); 0x036 sint16 Mfx\_Sub\_u32u32\_s16( uint32 , uint32); 0x037 uint16 Mfx\_Sub\_s32s32\_u16( sint32 , sint32); 0x038 sint16 Mfx\_Sub\_s32s32\_s16( sint32 , sint32); 0x039 uint32 Mfx\_Sub\_u32u32\_u32( uint32 , uint32); 0x03A uint32 Mfx\_Sub\_u32s32\_u32( uint32 , sint32); 0x03B uint32 Mfx\_Sub\_s32u32\_u32( sint32 , uint32); 0x03C sint32 Mfx\_Sub\_u32u32\_s32( uint32 , uint32); 0x03D sint32 Mfx\_Sub\_s32u32\_s32( sint32 , uint32); 0x03E sint32 Mfx\_Sub\_u32s32\_s32( uint32 , sint32); 0x03F uint32 Mfx\_Sub\_s32s32\_u32( sint32 , sint32); 0x040 sint32 Mfx\_Sub\_s32s32\_s32( sint32 , sint32); 0x043 sint16 Mfx\_Sub\_s32u32\_s16( sint32 , uint32); 0x044 sint8 Mfx\_Sub\_s32u32\_s8( sint32 , uint32); 0x045 sint16 Mfx\_Sub\_u32s32\_s16( uint32 , sint32); 0x046 uint16 Mfx\_Sub\_u32s32\_u16( uint32 , sint32); 0x047 uint8 Mfx\_Sub\_u32s32\_u8( uint32 , sint32); 0x048 sint8 Mfx\_Sub\_u32u32\_s8( uint32 , uint32); 0x049 uint8 Mfx\_Sub\_u32u32\_u8( uint32 , uint32); 0x04A uint16 Mfx\_Sub\_s16u16\_u16( sint16 , uint16); 0x04B uint8 Mfx\_Sub\_u16s16\_u8( uint16 , sint16); 0x04C uint8 Mfx\_Sub\_s16u16\_u8( sint16 , uint16); 0x04D sint8 Mfx\_Sub\_u16s16\_s8( uint16 , sint16); 0x04E sint8 Mfx\_Sub\_s16u16\_s8( sint16 , uint16); 0x04F uint8 Mfx\_Sub\_s8u8\_u8( sint8 , uint8); 0xA15 uint8 Mfx\_Sub\_s8s8\_u8( sint8 , sint8); 0xA16 sint8 Mfx\_Sub\_u8s8\_s8( uint8 , sint8);

20 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

⌋ ( )

<span id="page-19-0"></span>**8.5.3 Absolute value**

**[SWS\_Mfx\_00013]** ⌈

*Service name:* Mfx\_Abs\_<InTypeMn1>\_<OutTypeMn>

)

*Service ID[hex]:* 0x50 to 0x57 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* <OutType> Mfx\_Abs\_<InTypeMn1>\_<OutTypeMn>( <InType1> x\_value

*Parameters (in):* x\_value First argument

This routine computes the absolute value of a signed value:

*Return value:* <OutType> Result of the calculation *Description:* This routine computes the absolute value of a signed value.

Return-value shall be saturated to boundary values in the event of negative or posi-

0x050 uint8 Mfx\_Abs\_s8\_u8( sint8 ); 0x051 sint8 Mfx\_Abs\_s8\_s8( sint8 ); 0x052 uint8 Mfx\_Abs\_s32\_u8( sint32 ); 0x053 uint16 Mfx\_Abs\_s16\_u16( sint16 ); 0x054 sint16 Mfx\_Abs\_s16\_s16( sint16 ); 0x055 sint16 Mfx\_Abs\_s32\_s16( sint32 ); 0x056 uint32 Mfx\_Abs\_s32\_u32( sint32 ); 0x057 sint32 Mfx\_Abs\_s32\_s32( sint32 ); 0x058 sint8 Mfx\_Abs\_s32\_s8( sint32 ); 0x059 uint16 Mfx\_Abs\_s32\_u16( sint32 );

*Function ID[hex] Function prototype*

*Service name:* Mfx\_AbsDiff\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

*Return value:* <OutType> Result of the calculation

*Parameters (in):* x\_value First argument

None

Here is the list of implemented functions.

<span id="page-20-0"></span>**8.5.4 Absolute value of a difference**

)

None

*Service ID[hex]:* 0x60 to 0x6a *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

Return-value = | x\_value |

**[SWS\_Mfx\_00014]**⌈

**[SWS\_Mfx\_00015]**⌈

**[SWS\_Mfx\_00016]** ⌈

**[SWS\_Mfx\_00017]** ⌈

*Parameters (in-*

*Parameters (out):* None

*out):*

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

⌋ ( )

21 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

y\_value Second argument

*Syntax:* <OutType> Mfx\_AbsDiff\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

*Description:* This routine computes the absolute value of a difference between 2 values.

This routine computes the absolute value of a difference between 2 values:

Return-value shall be saturated to boundary values in the event of overflow.

*Available via:* Mfx.h

Return-value = | x\_value - y\_value |

Here is the list of implemented functions.

**[SWS\_Mfx\_00018]**⌈

**[SWS\_Mfx\_00019]**⌈

**[SWS\_Mfx\_00020]** ⌈

⌋ ()

⌋()

⌋()

22 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Function ID[hex] Function prototype*

0x060 uint8 Mfx\_AbsDiff\_u8u8\_u8( uint8 , uint8); 0x061 uint16 Mfx\_AbsDiff\_u16u16\_u16( uint16 , uint16); 0x062 uint8 Mfx\_AbsDiff\_s16s16\_u8( sint16 , sint16); 0x063 uint16 Mfx\_AbsDiff\_s16s16\_u16( sint16 , sint16); 0x064 uint8 Mfx\_AbsDiff\_u32s32\_u8( uint32 , sint32); 0x065 uint16 Mfx\_AbsDiff\_u32s32\_u16( uint32 , sint32); 0x066 uint32 Mfx\_AbsDiff\_u32s32\_u32( uint32 , sint32); 0x067 uint32 Mfx\_AbsDiff\_u32u32\_u32( uint32 , uint32); 0x068 uint8 Mfx\_AbsDiff\_s32s32\_u8( sint32 , sint32); 0x069 sint16 Mfx\_AbsDiff\_s32s32\_s16( sint32 , sint32); 0x06A sint32 Mfx\_AbsDiff\_s32s32\_s32( sint32 , sint32); 0x06B sint8 Mfx\_AbsDiff\_s32s32\_s8( sint32 , sint32); 0x06C uint16 Mfx\_AbsDiff\_s32s32\_u16( sint32 , sint32); 0x06D uint32 Mfx\_AbsDiff\_s32s32\_u32( sint32 , sint32); 0x06E uint16 Mfx\_AbsDiff\_u32u32\_u16( uint32 , uint32); 0x06F uint8 Mfx\_AbsDiff\_u32u32\_u8( uint32 , uint32); 0xA50 sint8 Mfx\_Absdiff\_u32u32\_s8( uint32 , uint32); 0xA51 sint16 Mfx\_Absdiff\_u32u32\_s16( uint32 , uint32); 0xA52 sint32 Mfx\_Absdiff\_u32u32\_s32( uint32 , uint32); 0xA53 sint8 Mfx\_Absdiff\_u32s32\_s8( uint32 , sint32); 0xA54 sint16 Mfx\_Absdiff\_u32s32\_s16( uint32 , sint32); 0xA55 sint32 Mfx\_Absdiff\_u32s32\_s32( uint32 , sint32); 0xA56 uint16 Mfx\_AbsDiff\_u16s16\_u16( uint16 , sint16); 0xA57 sint16 Mfx\_AbsDiff\_u16u16\_s16( uint16 , uint16); 0xA58 sint16 Mfx\_AbsDiff\_u16s16\_s16( uint16 , sint16); 0xA59 sint16 Mfx\_AbsDiff\_s16s16\_s16( sint16 , sint16); 0xA5A uint8 Mfx\_AbsDiff\_u16u16\_u8( uint16 , uint16); 0xA5B uint8 Mfx\_AbsDiff\_u16s16\_u8( uint16 , sint16); 0xA5C sint8 Mfx\_AbsDiff\_u16u16\_s8( uint16 , uint16); 0xA5D sint8 Mfx\_AbsDiff\_u16s16\_s8( uint16 , sint16); 0xA5E sint8 Mfx\_AbsDiff\_s16s16\_s8( sint16 , sint16); 0xA5F uint8 Mfx\_AbsDiff\_u8s8\_u8( uint8 , sint8); 0xA60 uint8 Mfx\_AbsDiff\_s8s8\_u8( sint8 , sint8); 0xA61 sint8 Mfx\_AbsDiff\_u8u8\_s8( uint8 , uint8); 0xA62 sint8 Mfx\_AbsDiff\_u8s8\_s8( uint8 , sint8); 0xA62 sint8 Mfx\_AbsDiff\_s8s8\_s8( sint8 , sint8);

23 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Service name:* Mfx\_Mul\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Parameters (in):* x\_value First argument

<InType1> x\_value, <InType2> y\_value

*Syntax:* <OutType> Mfx\_Mul\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

y\_value Second argument

⌋ ( )

<span id="page-22-0"></span>**8.5.5 Multiplications**

**[SWS\_Mfx\_00021]** ⌈

)

*Service ID[hex]:* 0x70 to 0x08d *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in-* None

*out):*

⌋ ()

⌋()

⌋()

*Parameters (out):* None

*Available via:* Mfx.h

Return-value = x\_value \* y\_value

Here is the list of implemented functions.

**[SWS\_Mfx\_00022]**⌈

**[SWS\_Mfx\_00023]**⌈

**[SWS\_Mfx\_00024]** ⌈

tive overflow.

*Return value:* <OutType> Result of the calculation *Description:* This routine makes a multiplication between the two arguments.

This routine makes a multiplication between the two arguments:

*Function ID[hex] Function prototype*

Return-value shall be saturated to boundary values in the event of negative or posi-

0x070 uint8 Mfx\_Mul\_u8u8\_u8( uint8 , uint8); 0x071 uint8 Mfx\_Mul\_s8s8\_u8( sint8 , sint8); 0x072**(\*)** uint8 Mfx\_Mul\_s8u8\_u8( sint8 , uint8); 0x073**(\*)** sint8 Mfx\_Mul\_s8u8\_s8( sint8 , uint8); 0x074 sint8 Mfx\_Mul\_s8s8\_s8( sint8 , sint8); 0x075 uint16 Mfx\_Mul\_u16u16\_u16( uint16 , uint16); 0x076**(\*)** uint16 Mfx\_Mul\_s16u16\_u16( sint16 , uint16); 0x077**(\*)** sint16 Mfx\_Mul\_s16u16\_s16( sint16 , uint16); 0x078**(\*)** sint32 Mfx\_Mul\_s16u16\_s32( sint16 , uint16); 0x079 sint32 Mfx\_Mul\_s16s16\_s32( sint16 , sint16); 0x07A**(\*)** sint32 Mfx\_Mul\_s32u16\_s32( sint32 , uint16); 0x07B uint32 Mfx\_Mul\_u16u16\_u32( uint16 , uint16); 0x07C uint32 Mfx\_Mul\_u32u16\_u32( uint32 , uint16); 0x07D uint16 Mfx\_Mul\_s16s16\_u16( sint16 , sint16); 0x07E uint8 Mfx\_Mul\_s16s16\_u8( sint16 , sint16); 0x07F sint8 Mfx\_Mul\_s16s16\_s8( sint16 , sint16); 0x080 sint16 Mfx\_Mul\_s16s16\_s16( sint16 , sint16); 0x081 uint32 Mfx\_Mul\_u32u32\_u32( uint32 , uint32); 0x082 sint32 Mfx\_Mul\_u32u32\_s32( uint32 , uint32); 0x083(\*) uint16 Mfx\_Mul\_s32u32\_u16( sint32 , uint32); 0x084(\*) uint32 Mfx\_Mul\_s32u32\_u32( sint32 , uint32); 0x085(\*) sint32 Mfx\_Mul\_s32u32\_s32( sint32 , uint32); 0x086 uint32 Mfx\_Mul\_s32s32\_u32( sint32 , sint32); 0x087 uint8 Mfx\_Mul\_s32s32\_u8( sint32 , sint32); 0x088 sint8 Mfx\_Mul\_u32u32\_s8( uint32 , uint32); 0x089 sint8 Mfx\_Mul\_s32s32\_s8( sint32 , sint32); 0x08A sint16 Mfx\_Mul\_u32u32\_s16( uint32 , uint32); 0x08B sint16 Mfx\_Mul\_s32s32\_s16( sint32 , sint32); 0x08C uint16 Mfx\_Mul\_s32s32\_u16( sint32 , sint32); 0x08D sint32 Mfx\_Mul\_s32s32\_s32( sint32 , sint32); 0xA21 sint16 Mfx\_Mul\_u32s32\_s16( uint32 , sint32);

24 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0xA22 sint8 Mfx\_Mul\_u32s32\_s8( uint32 , sint32); 0xA23 uint8 Mfx\_Mul\_u32s32\_u8( uint32 , sint32); 0xA24 uint16 Mfx\_Mul\_u32u32\_u16( uint32 , uint32); 0xA25 uint8 Mfx\_Mul\_u32u32\_u8( uint32 , uint32); 0xA26 uint8 Mfx\_Mul\_u8s8\_u8( uint8 , sint8); 0xA27 sint8 Mfx\_Mul\_u8s8\_s8( uint8 , sint8); 0xA28 uint16 Mfx\_Mul\_u16s16\_u16( uint16 , sint16); 0xA29 sint16 Mfx\_Mul\_u16s16\_s16( uint16 , sint16); 0xA2A sint32 Mfx\_Mul\_u16s16\_s32( uint16 , sint16); 0xA2B uint16 Mfx\_Mul\_u32s32\_u16( uint32 , sint32); 0xA2C uint32 Mfx\_Mul\_u32s32\_u32( uint32 , sint32); 0xA2D sint32 Mfx\_Mul\_u32s32\_s32( uint32 , sint32); 0xA2E sint16 Mfx\_Mul\_u16u16\_s16( uint16 , uint16); 0xA2F uint8 Mfx\_Mul\_u16u16\_u8( uint16 , uint16); 0xA70 uint8 Mfx\_Mul\_u16s16\_u8( uint16 , sint16); 0xA71 sint8 Mfx\_Mul\_u16u16\_s8( uint16 , uint16); 0xA72 sint8 Mfx\_Mul\_u16s16\_s8( uint16 , sint16); 0xA74 sint8 Mfx\_Mul\_u8u8\_s8( uint8 , uint8);

 The function prototypes with the (\*) in the above table, do not follow the common requirement that with mixed data type the first parameter is the unsigned one and then comes the signed one. The new added function prototypes are

Therefore, all these marked function prototypes will be removed in a major future re-

*Syntax:* <OutType> Mfx\_Div\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

y\_value Second argument

Note:

lease.

correcting this.

<span id="page-24-0"></span>**8.5.6 Divisions rounded towards 0**

)

None

*Service ID[hex]:* 0x90 to 0x112 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfx\_Div\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Parameters (in):* x\_value First argument

These routines make a division between the two arguments:

<InType1> x\_value, <InType2> y\_value

*Return value:* <OutType> Result of the calculation *Description:* These routines make a division between the two arguments.

⌋ (**SRS\_BSW\_00305**)

**[SWS\_Mfx\_00025]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00026]**⌈

*out):*

⌋ ()

25 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value = x\_value / y\_value

The result after division by zero is defined by:

**[SWS\_Mfx\_00027]**⌈

**[SWS\_Mfx\_00028]**⌈

**[SWS\_Mfx\_00030]**⌈

**[SWS\_Mfx\_00031]** ⌈

The result is rounded towards 0.

Here is the list of implemented functions.

tive overflow.

⌋()

⌋()

⌋()

⌋()

26 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value ≥ 0 then the function returns the maximum value of the output type \* If x\_value < 0 then the function returns the minimum value of the output type

*Function ID[hex] Function prototype*

0x090 uint8 Mfx\_Div\_u8u8\_u8( uint8 , uint8); 0x091 uint8 Mfx\_Div\_s8u8\_u8( sint8 , uint8); 0x092 uint8 Mfx\_Div\_u8s8\_u8( uint8 , sint8); 0x093 uint8 Mfx\_Div\_s8s8\_u8( sint8 , sint8); 0x094 sint8 Mfx\_Div\_u8s8\_s8( uint8 , sint8); 0x095 sint8 Mfx\_Div\_s8u8\_s8( sint8 , uint8); 0x096 sint8 Mfx\_Div\_s8s8\_s8( sint8 , sint8); 0x097 uint16 Mfx\_Div\_u16u16\_u16( uint16 , uint16); 0x098 uint16 Mfx\_Div\_s16u16\_u16( sint16 , uint16); 0x099 uint16 Mfx\_Div\_u16s16\_u16( uint16 , sint16); 0x09A sint16 Mfx\_Div\_u16s16\_s16( uint16 , sint16); 0x09B sint16 Mfx\_Div\_s16u16\_s16( sint16 , uint16); 0x09C uint16 Mfx\_Div\_s16s16\_u16( sint16 , sint16); 0x09D uint8 Mfx\_Div\_s16s16\_u8( sint16 , sint16); 0x09E sint8 Mfx\_Div\_s16s16\_s8( sint16 , sint16); 0x09F sint16 Mfx\_Div\_s16s16\_s16( sint16 , sint16); 0x100**(\*)** uint16 Mfx\_Div\_s32u16\_u16( sint32 , uint16); 0x101**(\*)** sint16 Mfx\_Div\_s32s16\_s16( sint32 , sint16); 0x102 sint16 Mfx\_Div\_s32u32\_s16( sint32 , uint32); 0x103**(\*)** uint32 Mfx\_Div\_u32u16\_u32( uint32 , uint16); 0x104**(\*)** uint16 Mfx\_Div\_u32u16\_u16( uint32 , uint16); 0x105 uint32 Mfx\_Div\_u32u32\_u32( uint32 , uint32); 0x106 uint32 Mfx\_Div\_s32u32\_u32( sint32 , uint32); 0x107 uint32 Mfx\_Div\_u32s32\_u32( uint32 , sint32); 0x108 sint32 Mfx\_Div\_u32s32\_s32( uint32 , sint32); 0x109 sint32 Mfx\_Div\_s32u32\_s32( sint32 , uint32); 0x10A uint32 Mfx\_Div\_s32s32\_u32( sint32 , sint32); 0x10B uint8 Mfx\_Div\_s32s32\_u8( sint32 , sint32); 0x10C sint8 Mfx\_Div\_s32s32\_s8( sint32 , sint32);

0x10D uint16 Mfx\_Div\_s32s32\_u16( sint32 , sint32); 0x10E sint16 Mfx\_Div\_s32s32\_s16( sint32 , sint32); 0x10F sint32 Mfx\_Div\_s32s32\_s32( sint32 , sint32); 0x110 sint8 Mfx\_Div\_u32u32\_s8( uint32 , uint32); 0x111 sint16 Mfx\_Div\_u32u32\_s16( uint32 , uint32); 0x112 sint32 Mfx\_Div\_u32u32\_s32( uint32 , uint32); 0x113 sint8 Mfx\_Div\_s32u32\_s8( sint32 , uint32); 0x114 uint16 Mfx\_Div\_s32u32\_u16( sint32 , uint32); 0x115 uint8 Mfx\_Div\_s32u32\_u8( sint32 , uint32); 0x116 sint16 Mfx\_Div\_u32s32\_s16( uint32 , sint32); 0x117 sint8 Mfx\_Div\_u32s32\_s8( uint32 , sint32); 0x118 uint16 Mfx\_Div\_u32s32\_u16( uint32 , sint32); 0x119 uint8 Mfx\_Div\_u32s32\_u8( uint32 , sint32); 0x11A uint16 Mfx\_Div\_u32u32\_u16( uint32 , uint32); 0x11B uint8 Mfx\_Div\_u32u32\_u8( uint32 , uint32); 0x11C sint16 Mfx\_Div\_u16u16\_s16( uint16 , uint16); 0x11D uint8 Mfx\_Div\_u16u16\_u8( uint16 , uint16); 0x11E uint8 Mfx\_Div\_u16s16\_u8( uint16 , sint16); 0x11F uint8 Mfx\_Div\_s16u16\_u8( sint16 , uint16); 0xA80 sint8 Mfx\_Div\_u16u16\_s8( uint16 , uint16); 0xA81 sint8 Mfx\_Div\_u16s16\_s8( uint16 , sint16); 0xA82 sint8 Mfx\_Div\_s16u16\_s8( sint16 , uint16); 0xA83 sint8 Mfx\_Div\_u8u8\_s8( uint8 , uint8);

Note: The function prototypes with the (\*) in the above table, are already covered by the 32 bit services function prototypes (e;g; Mfx\_Div\_s32u16\_u16 --> Mfx\_Div\_s32u32\_u16). Therefore, these functions will be removed in a major future

release ⌋ ( )

27 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-27-0"></span>**8.5.7 Divisions rounded off**

)

None

*Service ID[hex]:* 0x120 to 0x142 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfx\_RDiv\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

*Return value:* <OutType> Result of the calculation *Description:* These routines make a division between the two arguments.

*Parameters (in):* x\_value First argument

These routines make a division between the two arguments:

*Syntax:* <OutType> Mfx\_RDiv\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

y\_value Second argument

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value ≥ 0 then the function returns the maximum value of the output type \* If x\_value < 0 then the function returns the minimum value of the output type

*Function ID[hex] Function prototype : RDiv*

**[SWS\_Mfx\_00032]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

Return-value = x\_value / y\_value

The result after division by zero is defined by:

Here is the list of implemented functions.

**[SWS\_Mfx\_00033]**⌈

**[SWS\_Mfx\_00034]**⌈

**[SWS\_Mfx\_00035]**⌈

**[SWS\_Mfx\_00037]**⌈ The result is rounded off.

**[SWS\_Mfx\_00038]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

28 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x120 uint8 Mfx\_RDiv\_u8u8\_u8( uint8 , uint8); 0x121 uint8 Mfx\_RDiv\_s8u8\_u8( sint8 , uint8); 0x122 uint8 Mfx\_RDiv\_u8s8\_u8( uint8 , sint8); 0x123 uint8 Mfx\_RDiv\_s8s8\_u8( sint8 , sint8); 0x124 sint8 Mfx\_RDiv\_u8s8\_s8( uint8 , sint8); 0x125 sint8 Mfx\_RDiv\_s8u8\_s8( sint8 , uint8);

0x126 sint8 Mfx\_RDiv\_s8s8\_s8( sint8 , sint8); 0x127 uint16 Mfx\_RDiv\_u16u16\_u16( uint16 , uint16); 0x128 uint16 Mfx\_RDiv\_s16u16\_u16( sint16 , uint16); 0x129 uint16 Mfx\_RDiv\_u16s16\_u16( uint16 , sint16); 0x12A sint16 Mfx\_RDiv\_u16s16\_s16( uint16 , sint16); 0x12B sint16 Mfx\_RDiv\_s16u16\_s16( sint16 , uint16); 0x12C uint16 Mfx\_RDiv\_s16s16\_u16( sint16 , sint16); 0x12D uint8 Mfx\_RDiv\_s16s16\_u8( sint16 , sint16); 0x12E sint8 Mfx\_RDiv\_s16s16\_s8( sint16 , sint16); 0x12F sint16 Mfx\_RDiv\_s16s16\_s16( sint16 , sint16); 0x130**(\*)** uint16 Mfx\_RDiv\_s32u16\_u16( sint32 , uint16); 0x131**(\*)** sint16 Mfx\_RDiv\_s32s16\_s16( sint32 , sint16); 0x132 sint16 Mfx\_RDiv\_s32u32\_s16( sint32 , uint32); 0x133**(\*)** uint32 Mfx\_RDiv\_u32u16\_u32( uint32 , uint16); 0x134**(\*)** uint16 Mfx\_RDiv\_u32u16\_u16( uint32 , uint16); 0x135 uint32 Mfx\_RDiv\_u32u32\_u32( uint32 , uint32); 0x136 uint32 Mfx\_RDiv\_s32u32\_u32( sint32 , uint32); 0x137 uint32 Mfx\_RDiv\_u32s32\_u32( uint32 , sint32); 0x138 sint32 Mfx\_RDiv\_u32s32\_s32( uint32 , sint32); 0x139 sint32 Mfx\_RDiv\_s32u32\_s32( sint32 , uint32); 0x13A uint32 Mfx\_RDiv\_s32s32\_u32( sint32 , sint32); 0x13B uint8 Mfx\_RDiv\_s32s32\_u8( sint32 , sint32); 0x13C sint8 Mfx\_RDiv\_s32s32\_s8( sint32 , sint32); 0x13D uint16 Mfx\_RDiv\_s32s32\_u16( sint32 , sint32); 0x13E sint16 Mfx\_RDiv\_s32s32\_s16( sint32 , sint32); 0x13F sint32 Mfx\_RDiv\_s32s32\_s32( sint32 , sint32); 0x140 sint8 Mfx\_RDiv\_u32u32\_s8( uint32 , uint32); 0x141 sint16 Mfx\_RDiv\_u32u32\_s16( uint32 , uint32); 0x142 sint32 Mfx\_RDiv\_u32u32\_s32( uint32 , uint32); 0x143 sint8 Mfx\_RDiv\_s32u32\_s8( sint32 , uint32); 0x144 uint16 Mfx\_RDiv\_s32u32\_u16( sint32 , uint32); 0x145 uint8 Mfx\_RDiv\_s32u32\_u8( sint32 , uint32); 0x146 sint16 Mfx\_RDiv\_u32s32\_s16( uint32 , sint32); 0x147 sint8 Mfx\_RDiv\_u32s32\_s8( uint32 , sint32); 0x148 uint16 Mfx\_RDiv\_u32s32\_u16( uint32 , sint32); 0x149 uint8 Mfx\_RDiv\_u32s32\_u8( uint32 , sint32); 0x14A uint16 Mfx\_RDiv\_u32u32\_u16( uint32 , uint32); 0x14B uint8 Mfx\_RDiv\_u32u32\_u8( uint32 , uint32); 0x14C sint16 Mfx\_RDiv\_u16u16\_s16( uint16 , uint16); 0x14D uint8 Mfx\_RDiv\_u16u16\_u8( uint16 , uint16); 0x14E uint8 Mfx\_RDiv\_u16s16\_u8( uint16 , sint16); 0x14F uint8 Mfx\_RDiv\_s16u16\_u8( sint16 , uint16); 0xA70 sint8 Mfx\_RDiv\_u16u16\_s8( uint16 , uint16); 0xA71 sint8 Mfx\_RDiv\_u16s16\_s8( uint16 , sint16); 0xA72 sint8 Mfx\_RDiv\_s16u16\_s8( sint16 , uint16); 0xA73 sint8 Mfx\_RDiv\_u8u8\_s8( uint8 , uint8);

29 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Note:The function prototypes with the (\*) in the above table, are already covered by

Mfx\_RDiv\_s32u32\_u16). Therefore, these functions will be removed in a major future

the 32 bit services function prototypes (e;g; Mfx\_RDiv\_s32u16\_u16 -->

release.

⌋ ( )

<span id="page-29-0"></span>**8.5.8 Combinations of multiplication and division rounded towards 0**

*Service name:* Mfx\_MulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>

x\_value First argument y\_value Second argument z\_value Third argument

*Description:* These routines make a multiplication between the two arguments and a division by

These routines make a multiplication between the two arguments and a division by

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value\*y\_value ≥ 0 then the function returns the maximum value of the output

\* If x\_value\*y\_value < 0 then the function returns the minimum value of the output

<InType1> x\_value, <InType2> y\_value, <InType3> z\_value

*Return value:* <OutType> Result of the calculation

the third argument.

Mfx\_MulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>(

**[SWS\_Mfx\_00039]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00040]**⌈

the third argument:

**[SWS\_Mfx\_00041]**⌈

**[SWS\_Mfx\_00042]**⌈

**[SWS\_Mfx\_00044]**⌈

**[SWS\_Mfx\_00045]** ⌈

The result is rounded towards 0.

Here is the list of implemented functions.

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

type

type ⌋()

⌋()

*Syntax:* <OutType>

)

None

Return-value = x\_value \* y\_value / z\_value

The result after division by zero is defined by:

*Service ID[hex]:* 0x150 to 0x162 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

30 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Function ID[hex] Function prototype : Div*

0x150 uint16 Mfx\_MulDiv\_s32s32s32\_u16( sint32 , sint32 , sint32); 0x151 sint16 Mfx\_MulDiv\_s32s32s32\_s16( sint32 , sint32 , sint32); 0x152 uint16 Mfx\_MulDiv\_u32u32u16\_u16( uint32 , uint32 , uint16); 0x153 sint16 Mfx\_MulDiv\_s32s32s16\_s16( sint32 , sint32 , sint16); 0x154 uint16 Mfx\_MulDiv\_s16u16s16\_u16( sint16 , uint16 , sint16); 0x155 uint16 Mfx\_MulDiv\_s16u16u16\_u16( sint16 , uint16 , uint16); 0x156 uint16 Mfx\_MulDiv\_u16u16u16\_u16( uint16 , uint16 , uint16); 0x157 sint16 Mfx\_MulDiv\_s16u16s16\_s16( sint16 , uint16 , sint16); 0x158 sint16 Mfx\_MulDiv\_s16s16u16\_s16( sint16 , sint16 , uint16); 0x159 sint16 Mfx\_MulDiv\_s16u16u16\_s16( sint16 , uint16 , uint16); 0x15A sint16 Mfx\_MulDiv\_s16s16s16\_s16( sint16 , sint16 , sint16); 0x15B uint32 Mfx\_MulDiv\_u32u32u32\_u32( uint32 , uint32 , uint32); 0x15C uint32 Mfx\_MulDiv\_u32u32s32\_u32( uint32 , uint32 , sint32); 0x15D uint32 Mfx\_MulDiv\_u32s32u32\_u32( uint32 , sint32 , uint32); 0x15E uint32 Mfx\_MulDiv\_u32s32s32\_u32( uint32 , sint32 , sint32); 0x15F sint32 Mfx\_MulDiv\_s32s32u32\_s32( sint32 , sint32 , uint32); 0x160 sint32 Mfx\_MulDiv\_s32u32s32\_s32( sint32 , uint32 , sint32); 0x161 sint32 Mfx\_MulDiv\_s32u32u32\_s32( sint32 , uint32 , uint32); 0x162 sint32 Mfx\_MulDiv\_s32s32s32\_s32( sint32 , sint32 , sint32); 0x163 uint16 Mfx\_MulDiv\_u32u32u32\_u16( uint32 , uint32 , uint32); 0x164 uint16 Mfx\_MulDiv\_u16s16s16\_u16( uint16 , sint16 , sint16); 0x165 uint16 Mfx\_MulDiv\_u16s16u16\_u16( uint16 , sint16 , uint16); 0x166 sint16 Mfx\_MulDiv\_u16s16s16\_s16( uint16 , sint16 , sint16); 0x167 sint16 Mfx\_MulDiv\_u16s16u16\_s16( uint16 , sint16 , uint16); 0x168 sint32 Mfx\_MulDiv\_u32s32s32\_s32( uint32 , sint32 , sint32); 0x169 sint32 Mfx\_MulDiv\_u32s32u32\_s32( uint32 , sint32 , uint32);

31 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description:* These routines make a multiplication between the two arguments and a division by

Note : The redundancy due to commutativity will be reduced in the next version

*Service name:* Mfx\_RMulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>

x\_value First argument y\_value Second argument z\_value Third argument

Mfx\_RMulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>(

<span id="page-30-0"></span>**8.5.9 Combinations of multiplication and division rounded off**

<InType1> x\_value, <InType2> y\_value, <InType3> z\_value

*Return value:* <OutType> Result of the calculation

the third argument.

⌋ ( )

**[SWS\_Mfx\_00046]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*out):*

*Syntax:* <OutType>

)

None

*Service ID[hex]:* 0x170 to 0x182 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* Mfx.h

Return-value = x\_value \* y\_value / z\_value

The result after division by zero is defined by:

Here is the list of implemented functions.

**[SWS\_Mfx\_00047]**⌈

the third argument:

**[SWS\_Mfx\_00048]**⌈

**[SWS\_Mfx\_00049]**⌈

**[SWS\_Mfx\_00051]**⌈ The result is rounded off.

**[SWS\_Mfx\_00052]** ⌈

tive overflow.

⌋ ()

⌋()

⌋()

type

type ⌋()

⌋()

32 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

These routines make a multiplication between the two arguments and a division by

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value\*y\_value ≥ 0 then the function returns the maximum value of the output

\* If x\_value\*y\_value < 0 then the function returns the minimum value of the output

0x170 uint16 Mfx\_RMulDiv\_s32s32s32\_u16( sint32 , sint32 , sint32); 0x171 sint16 Mfx\_RMulDiv\_s32s32s32\_s16( sint32 , sint32 , sint32); 0x172 uint16 Mfx\_RMulDiv\_u32u32u16\_u16( uint32 , uint32 , uint16); 0x173 sint16 Mfx\_RMulDiv\_s32s32s16\_s16( sint32 , sint32 , sint16); 0x174 uint16 Mfx\_RMulDiv\_s16u16s16\_u16( sint16 , uint16 , sint16); 0x175 uint16 Mfx\_RMulDiv\_s16u16u16\_u16( sint16 , uint16 , uint16); 0x176 uint16 Mfx\_RMulDiv\_u16u16u16\_u16( uint16 , uint16 , uint16); 0x177 sint16 Mfx\_RMulDiv\_s16u16s16\_s16( sint16 , uint16 , sint16); 0x178 sint16 Mfx\_RMulDiv\_s16s16u16\_s16( sint16 , sint16 , uint16); 0x179 sint16 Mfx\_RMulDiv\_s16u16u16\_s16( sint16 , uint16 , uint16); 0x17A sint16 Mfx\_RMulDiv\_s16s16s16\_s16( sint16 , sint16 , sint16); 0x17B uint32 Mfx\_RMulDiv\_u32u32u32\_u32( uint32 , uint32 , uint32); 0x17C uint32 Mfx\_RMulDiv\_u32u32s32\_u32( uint32 , uint32 , sint32); 0x17D uint32 Mfx\_RMulDiv\_u32s32u32\_u32( uint32 , sint32 , uint32); 0x17E uint32 Mfx\_RMulDiv\_u32s32s32\_u32( uint32 , sint32 , sint32); 0x17F sint32 Mfx\_RMulDiv\_s32s32u32\_s32( sint32 , sint32 , uint32); 0x180 sint32 Mfx\_RMulDiv\_s32u32s32\_s32( sint32 , uint32 , sint32); 0x181 sint32 Mfx\_RMulDiv\_s32u32u32\_s32( sint32 , uint32 , uint32); 0x182 sint32 Mfx\_RMulDiv\_s32s32s32\_s32( sint32 , sint32 , sint32); 0x183 uint16 Mfx\_RMulDiv\_u32u32u32\_u16( uint32 , uint32 , uint32); 0x184 uint16 Mfx\_RMulDiv\_u16s16s16\_u16( uint16 , sint16 , sint16); 0x185 uint16 Mfx\_RMulDiv\_u16s16u16\_u16( uint16 , sint16 , uint16);

*Function ID[hex] Function prototype : RDiv*

0x186 sint16 Mfx\_RMulDiv\_u16s16s16\_s16( uint16 , sint16 , sint16); 0x187 sint16 Mfx\_RMulDiv\_u16s16u16\_s16( uint16 , sint16 , uint16); 0x188 sint32 Mfx\_RMulDiv\_u32s32s32\_s32( uint32 , sint32 , sint32); 0x189 sint32 Mfx\_RMulDiv\_u32s32u32\_s32( uint32 , sint32 , uint32);

*Syntax:* <OutType> Mfx\_MulShRight\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

*Description:* This routine makes a multiplication between the two arguments and applies a shift

This routine makes a multiplication between the two arguments and applies a shift

We precise that for the shift right of a negative number, we always keep the bit of

Return-value shall be saturated to boundary values in the event of negative or posi-

Note : The redundancy due to commutativity will be reduced in the next version

*Service name:* Mfx\_MulShRight\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

x\_value First argument y\_value Second argument shift Third argument

<InType1> x\_value, <InType2> y\_value,

*Return value:* <OutType> Result of the calculation

right defined by the third argument.

<span id="page-32-0"></span>**8.5.10 Combinations of multiplication and shift right**

uint8 shift

)

None

*Service ID[hex]:* 0x190 to 0x205 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ( )

**[SWS\_Mfx\_00053]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

right defined by the third argument:

Return-value = (x\_value \* y\_value) >> shift

Here is the list of implemented functions.

**[SWS\_Mfx\_00054]**⌈

**[SWS\_Mfx\_00055]**⌈

**[SWS\_Mfx\_00056]**⌈

**[SWS\_Mfx\_00057]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

sign. ⌋()

⌋()

33 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Function Function prototype Associated* 

*ID[hex] maximum shift*

0x190 uint8 Mfx\_MulShRight\_s16s16u8\_u8( sint16 , sint16 , uint8 ); 30 0x191 sint8 Mfx\_MulShRight\_s16s16u8\_s8( sint16 , sint16 , uint8 ); 30 0x192 sint16 Mfx\_MulShRight\_s16s16u8\_s16( sint16 , sint16 , uint8 ); 30 0x193 uint16 Mfx\_MulShRight\_s16s16u8\_u16( sint16 , sint16 , uint8 ); 30 0x194 uint8 Mfx\_MulShRight\_u32s32u8\_u8( uint32 , sint32 , uint8 ); 63 0x195 sint8 Mfx\_MulShRight\_u32s32u8\_s8( uint32 , sint32 , uint8 ); 63 0x196 uint16 Mfx\_MulShRight\_u32s32u8\_u16( uint32 , sint32 , uint8 ); 63 0x197 sint16 Mfx\_MulShRight\_u32s32u8\_s16( uint32 , sint32 , uint8 ); 63 0x198 uint32 Mfx\_MulShRight\_u32s32u8\_u32( uint32 , sint32 , uint8 ); 63 0x199 sint32 Mfx\_MulShRight\_u32s32u8\_s32( uint32 , sint32 , uint8 ); 63 0x19A sint8 Mfx\_MulShRight\_s32s32u8\_s8( sint32 , sint32 , uint8 ); 62 0x19B uint8 Mfx\_MulShRight\_s32s32u8\_u8( sint32 , sint32 , uint8 ); 62 0x19C sint16 Mfx\_MulShRight\_s32s32u8\_s16( sint32 , sint32 , uint8 ); 62 0x19D uint16 Mfx\_MulShRight\_s32s32u8\_u16( sint32 , sint32 , uint8 ); 62 0x19E uint32 Mfx\_MulShRight\_s32s32u8\_u32( sint32 , sint32 , uint8 ); 62 0x19F sint32 Mfx\_MulShRight\_s32s32u8\_s32( sint32 , sint32 , uint8 ); 62 0x200 uint8 Mfx\_MulShRight\_u32u32u8\_u8( uint32 , uint32 , uint8 ); 63 0x201 sint8 Mfx\_MulShRight\_u32u32u8\_s8( uint32 , uint32 , uint8 ); 63 0x202 uint16 Mfx\_MulShRight\_u32u32u8\_u16( uint32 , uint32 , uint8 ); 63 0x203 sint16 Mfx\_MulShRight\_u32u32u8\_s16( uint32 , uint32 , uint8 ); 63 0x204 uint32 Mfx\_MulShRight\_u32u32u8\_u32( uint32 , uint32 , uint8 ); 63 0x205 sint32 Mfx\_MulShRight\_u32u32u8\_s32( uint32 , uint32 , uint8 ); 63

If you want to see an example of the use of these functions, see [8.7.1](#page-56-0) .

*Service name:* Mfx\_DivShLeft\_<InTypeMn1><InTypeMn2>u8\_<OutTypeMn>

x\_value First argument y\_value Second argument shift Third argument

<InType1> x\_value, <InType2> y\_value,

*Return value:* <OutType> Result of the calculation

uint8 shift

<span id="page-33-0"></span>**8.5.11 Combinations of division and shift left**

⌋ ( )

**[SWS\_Mfx\_00058]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*out):*

*Syntax:* <OutType>

)

None

*Service ID[hex]:* 0x210 to 0x218 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

34 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description:* This routine applies a shift left defined by the third argument to the first argument,

Mfx\_DivShLeft\_<InTypeMn1><InTypeMn2>u8\_<OutTypeMn>(

and then makes a division by the second argument.

This routine applies a shift left defined by the third argument to the first argument,

We precise that for the shift left of a negative number, we always keep the bit of sign.

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value ≥ 0 then the function returns the maximum value of the output type \* If x\_value < 0 then the function returns the minimum value of the output type

0x210 uint8 Mfx\_DivShLeft\_u8u8u8\_u8( uint8 , uint8 , uint8 ); 7 0x211 uint8 Mfx\_DivShLeft\_u16u16u8\_u8( uint16 , uint16 , uint8 ); 15 0x212 uint16 Mfx\_DivShLeft\_u16u16u8\_u16( uint16 , uint16 , uint8 ); 15 0x213 sint16 Mfx\_DivShLeft\_s16s16u8\_s16( sint16 , sint16 , uint8 ); 15 0x214 sint16 Mfx\_DivShLeft\_s16u16u8\_s16( sint16 , uint16 , uint8 ); 15 0x215 uint16 Mfx\_DivShLeft\_u32u32u8\_u16( uint32 , uint32 , uint8 ); 31 0x216 uint32 Mfx\_DivShLeft\_u32u32u8\_u32( uint32 , uint32 , uint8 ); 31 0x217 sint32 Mfx\_DivShLeft\_s32s32u8\_s32( sint32 , sint32 , uint8 ); 31 0x218 sint32 Mfx\_DivShLeft\_s32u32u8\_s32( sint32 , uint32 , uint8 ); 31 0xA30 uint8 Mfx\_DivShLeft\_u32s32u8\_u8( uint32 , sint32 , uint8 ); 31 0xA31 sint8 Mfx\_DivShLeft\_u32s32u8\_s8( uint32 , sint32 , uint8 ); 31 0xA32 uint16 Mfx\_DivShLeft\_u32s32u8\_u16( uint32 , sint32 , uint8 ); 31 0xA33 sint16 Mfx\_DivShLeft\_u32s32u8\_s16( uint32 , sint32 , uint8 ); 31 0xA34 uint32 Mfx\_DivShLeft\_u32s32u8\_u32( uint32 , sint32 , uint8 ); 31 0xA35 sint32 Mfx\_DivShLeft\_u32s32u8\_s32( uint32 , sint32 , uint8 ); 31 0xA36 sint8 Mfx\_DivShLeft\_s32s32u8\_s8( sint32 , sint32 , uint8 ); 31 0xA37 uint8 Mfx\_DivShLeft\_s32s32u8\_u8( sint32 , sint32 , uint8 ); 31 0xA38 sint16 Mfx\_DivShLeft\_s32s32u8\_s16( sint32 , sint32 , uint8 ); 31 0xA39 uint16 Mfx\_DivShLeft\_s32s32u8\_u16( sint32 , sint32 , uint8 ); 31 0xA3A uint32 Mfx\_DivShLeft\_s32s32u8\_u32( sint32 , sint32 , uint8 ); 31 0xA3B uint8 Mfx\_DivShLeft\_u32u32u8\_u8( uint32 , uint32 , uint8 ); 31

*Function prototype Associated* 

*maximum shift*

and then makes a division by the second argument:

Return-value = (x\_value << shift) / y\_value

The result after division by zero is defined by:

Here is the list of implemented functions.

*Available via:* Mfx.h

**[SWS\_Mfx\_00059]**⌈

**[SWS\_Mfx\_00060]**⌈

**[SWS\_Mfx\_00061]**⌈

**[SWS\_Mfx\_00062]**⌈

**[SWS\_Mfx\_00064]** ⌈

tive overflow.

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Function ID[hex]*

35 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0xA3C sint8 Mfx\_DivShLeft\_u32u32u8\_s8( uint32 , uint32 , uint8 ); 31 0xA3D sint16 Mfx\_DivShLeft\_u32u32u8\_s16( uint32 , uint32 , uint8 ); 31 0xA3E sint32 Mfx\_DivShLeft\_u32u32u8\_s32( uint32 , uint32 , uint8 ); 31 0xA3F uint8 Mfx\_DivShLeft\_s32u32u8\_u8( sint32 , uint32 , uint8 ); 31 0xA40 sint8 Mfx\_DivShLeft\_s32u32u8\_s8( sint32 , uint32 , uint8 ); 31 0xA41 uint16 Mfx\_DivShLeft\_s32u32u8\_u16( sint32 , uint32 , uint8 ); 31 0xA42 sint16 Mfx\_DivShLeft\_s32u32u8\_s16( sint32 , uint32 , uint8 ); 31 0xA43 uint32 Mfx\_DivShLeft\_s32u32u8\_u32( sint32 , uint32 , uint8 ); 31

If you want to see an example of the use of these functions, see [8.7.2.](#page-56-1)

<Type> x\_value, <Type> y\_value

y\_value Second argument

*Description:* This routine returns the remainder of the division x\_value / y\_value if y\_value is

⌋ ( )

<span id="page-35-0"></span>**8.5.12 Modulo**

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00066]**⌈

**[SWS\_Mfx\_00068]**⌈

**[SWS\_Mfx\_00069]**⌈

**[SWS\_Mfx\_00070]**⌈

*out):*

⌋ ()

⌋()

⌋()

⌋()

**[SWS\_Mfx\_00065]** ⌈

*Service name:* Mfx\_Mod\_<TypeMn>

)

None

not zero.

If y\_value is zero, the result is zero.

Here is the list of implemented functions.

*Service ID[hex]:* 0x220 to 0x225 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* <Type> Mfx\_Mod\_<TypeMn>(

*Parameters (in):* x\_value First argument

*Return value:* <Type> Result of the calculation

In other cases, Return-value = x\_value mod y\_value

The sign of the remainder is the same than the sign of x\_value.

36 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x220 uint8 Mfx\_Mod\_u8( uint8 , uint8); 0x221 sint8 Mfx\_Mod\_s8( sint8 , sint8); 0x222 uint16 Mfx\_Mod\_u16( uint16 , uint16);

*Function ID[hex] Function prototype*

0x223 sint16 Mfx\_Mod\_s16( sint16 , sint16); 0x224 uint32 Mfx\_Mod\_u32( uint32 , uint32); 0x225 sint32 Mfx\_Mod\_s32( sint32 , sint32); 0x226 uint8 Mfx\_Mod\_u32u32\_u8( uint32 , uint32) 0x227 sint8 Mfx\_Mod\_s32s32\_s8( sint32 , sint32) 0x228 uint16 Mfx\_Mod\_u32u32\_u16( uint32 , uint32) 0x229 sint16 Mfx\_Mod\_s32s32\_s16( sint32 , sint32)

min\_value Lower Bound. min\_value shall not be strictly greater than max\_value. max\_value Upper Bound. max\_value shall not be strictly lower than min\_value.

*Description:* This routine limits the input value between Lower Bound and Upper Bound.

⌋ ()

<span id="page-36-0"></span>**8.5.13 Limiting**

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00074]**⌈

**[SWS\_Mfx\_00075]**⌈

**[SWS\_Mfx\_00076]**⌈

**[SWS\_Mfx\_00079]**⌈

*out):*

⌋ ()

⌋()

⌋()

⌋()

**[SWS\_Mfx\_00073]** ⌈

*Service name:* Mfx\_Limit\_<TypeMn>

)

None

*Return value:* <Type> Result of the calculation

Return-value = min\_value if value < min\_value

Return-value = max\_value if value > max\_value

Return-value = value in the other cases

Here is the list of implemented functions.

*Service ID[hex]:* 0x230 to 0x235 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* <Type> Mfx\_Limit\_<TypeMn>(

<Type> value, <Type> min\_value, <Type> max\_value

value input value.

37 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x230 uint8 Mfx\_Limit\_u8( uint8 , uint8, uint8); 0x231 sint8 Mfx\_Limit\_s8( sint8 , sint8, sint8); 0x232 uint16 Mfx\_Limit\_u16( uint16 , uint16, uint16); 0x233 sint16 Mfx\_Limit\_s16( sint16 , sint16, sint16); 0x234 uint32 Mfx\_Limit\_u32( uint32 , uint32, uint32); 0x235 sint32 Mfx\_Limit\_s32( sint32 , sint32, sint32);

*Function ID[hex] Function prototype*

<span id="page-37-0"></span>**8.5.14 Limitations with only one value for minimum and maximum**

⌋ ()

**[SWS\_Mfx\_00082]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

The result value is : **[SWS\_Mfx\_00083]**⌈

**[SWS\_Mfx\_00084]**⌈

**[SWS\_Mfx\_00085]**⌈ value in the other cases

**[SWS\_Mfx\_00086]** ⌈

Here is the list of implemented functions.

<span id="page-37-1"></span>**8.5.15 Minimum and maximum**

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋ ( )

*Service name:* Mfx\_Minmax\_<TypeMn>

)

None

*Service ID[hex]:* 0x240 to 0x245 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* <Type> Mfx\_Minmax\_<TypeMn>(

<Type> value,

*Parameters (in):* value First argument

the minmax\_value.

<Type> minmax\_value

*Return value:* <Type> Result of the calculation

minmax\_value if minmax\_value ≥ 0 and value > minmax\_value

minmax\_value if minmax\_value < 0 and value < minmax\_value

minmax\_value Second argument

*Description:* The routine limits a value to a minimum or a maximum that depends on the sign of

38 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Function ID[hex] Function prototype*

0x240 uint8 Mfx\_Minmax\_u8( uint8 , uint8); 0x241 sint8 Mfx\_Minmax\_s8( sint8 , sint8); 0x242 uint16 Mfx\_Minmax\_u16( uint16 , uint16); 0x243 sint16 Mfx\_Minmax\_s16( sint16 , sint16); 0x244 uint32 Mfx\_Minmax\_u32( uint32 , uint32); 0x245 sint32 Mfx\_Minmax\_s32( sint32 , sint32);

**[SWS\_Mfx\_00090]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00091]**⌈

**[SWS\_Mfx\_00092]**⌈

**[SWS\_Mfx\_00093]** ⌈

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00094]**⌈

**[SWS\_Mfx\_00095]**⌈

*out):*

⌋ ()

⌋()

*out):*

⌋ ()

⌋()

⌋()

*Service name:* Mfx\_Min\_<TypeMn>

)

None

Return-value = x\_value if x\_value < y\_value

Return-value = y\_value in the other case

*Syntax:* <Type> Mfx\_Max\_<TypeMn>(

*Parameters (in):* x\_value First argument

*Return value:* <Type> Result of the calculation

*Description:* This routine returns the maximum between two values.

<Type> x\_value, <Type> y\_value

y\_value Second argument

*Service name:* Mfx\_Max\_<TypeMn>

)

None

Return-value = x\_value if x\_value > y\_value

Return-value = y\_value in the other case

*Service ID[hex]:* 0x256 to 0x25b *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x250 to 0x255 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* <Type> Mfx\_Min\_<TypeMn>(

*Parameters (in):* x\_value First argument

*Return value:* <Type> Result of the calculation

*Description:* This routine returns the minimum between two values.

<Type> x\_value, <Type> y\_value

y\_value Second argument

39 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

⌋()

⌋ ()

<span id="page-39-0"></span>**8.6 2**

names.

For example :

<span id="page-39-1"></span>**8.6.1 Conversion**

**[SWS\_Mfx\_00100]** ⌈

**[SWS\_Mfx\_00096]** ⌈

Here is the list of implemented functions.

**<sup>n</sup> Scaled Integer Math Functions**

"C" is the result, "c" is the parameter for its radix.

**8.6.1.1 16-Bit to 8-Bit 2<sup>n</sup> Scaled Integer Conversion** 

*Service name:* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

*Syntax:* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>(

case letters will be used for radix.

type. It can help for optimization purpose.

)

*Service ID[hex]:* 0x260 to 0x261 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

40 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

For all the following functions, upper case letters will be used for operands, and lower

"x" is the operand, "a" is the parameter that represents its radix,

*Function ID[hex] Function prototype*

0x250 uint8 Mfx\_Min\_u8( uint8 , uint8); 0x251 sint8 Mfx\_Min\_s8( sint8 , sint8); 0x252 uint16 Mfx\_Min\_u16( uint16 , uint16); 0x253 sint16 Mfx\_Min\_s16( sint16 , sint16); 0x254 uint32 Mfx\_Min\_u32( uint32 , uint32); 0x255 sint32 Mfx\_Min\_s32( sint32 , sint32); 0x256 uint8 Mfx\_Max\_u8( uint8 , uint8); 0x257 sint8 Mfx\_Max\_s8( sint8 , sint8); 0x258 uint16 Mfx\_Max\_u16( uint16 , uint16); 0x259 sint16 Mfx\_Max\_s16( sint16 , sint16); 0x25A uint32 Mfx\_Max\_u32( uint32 , uint32); 0x25B sint32 Mfx\_Max\_s32( sint32 , sint32);

A Radix will always be a signed integer on 16 bits (sint16). For that reason, the mnemonic will not appear in the name of the functions in order to have shorter

For all operations, the valid range is given for information. Indeed, operations with parameters outside of the valid range will be saturated within the range of the output

x Integer value of the fixed-point operand. a Radix point position of the fixed point operand. Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -15 ≤ (c - a) ≤ 7

*Description:* The routine converts a scaled 16-bit integer to a scaled 8-bit integer.

The function returns the integer value of the fixed point conversion (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

0x260 uint8 Mfx\_ConvertP2\_u16\_u8(uint16 x, sint16 a, sint16 c) 0x261 sint8 Mfx\_ConvertP2\_s16\_s8(sint16 x, sint16 a, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00101]**⌈

**[SWS\_Mfx\_00102]**⌈

**[SWS\_Mfx\_00103]**⌈

**[SWS\_Mfx\_00104]**⌈

**[SWS\_Mfx\_00106]** ⌈

*Parameters (in):*

*Parameters (in-* None

Here is the list of implemented functions.

)

*Service ID[hex]:* 0x26a to 0x26b *Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.6.1.2 8-Bit to 16-Bit 2<sup>n</sup> Scaled Integer Conversion**

*Service name:* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

*Syntax:* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>(

*Function ID[hex] Function prototype*

tive overflow.

by C = 2^(c-a) \* x.

None

*Return value:* <OutType> =2^(c-a) \* x

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋ **()**

41 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

x Integer value of the fixed-point operand. a Radix point position of the fixed point operand. Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -7 ≤ (c - a) ≤ 15

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋ ()

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00107]**⌈

**[SWS\_Mfx\_00108]**⌈

**[SWS\_Mfx\_00109]**⌈

**[SWS\_Mfx\_00110]** ⌈

**[SWS\_Mfx\_00112]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

*out):*

tive overflow.

by C = 2^(c-a) \* x.

*Return value:* <OutType> =2^(c-a) \* x

Here is the list of implemented functions.

)

None

*Return value:* <OutType> =2^(c-a) \* x

*Service ID[hex]:* 0x270 to 0x271 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.6.1.3 32-Bit to 16-Bit 2<sup>n</sup> Scaled Integer Conversion**

*Function ID[hex] Function prototype*

*Service name:* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

*Syntax:* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>(

*Description:* The routine converts a scaled 8-bit integer to a scaled 16-bit integer.

The function returns the integer value of the fixed point conversion (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

0x26A uint16 Mfx\_ConvertP2\_u8\_u16(uint8 x, sint16 a, sint16 c) 0x26B sint16 Mfx\_ConvertP2\_s8\_s16 (sint8 x, sint16 a, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

42 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description:* The routine converts a scaled 32-bit integer to a scaled 16-bit integer.

x Integer value of the fixed-point operand. a Radix point position of the fixed point operand. Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -31 ≤ (c - a) ≤ 15

The function returns the integer value of the fixed point conversion (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

0x270 uint16 Mfx\_ConvertP2\_u32\_u16 (uint32 x, sint16 a, sint16 c) 0x271 sint16 Mfx\_ConvertP2\_s32\_s16 (sint32 x, sint16 a, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

⌋ ()

⌋()

⌋()

⌋()

⌋ ()

**[SWS\_Mfx\_00113]**⌈

**[SWS\_Mfx\_00114]**⌈

**[SWS\_Mfx\_00115]**⌈

**[SWS\_Mfx\_00116]** ⌈

**[SWS\_Mfx\_00118]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00119]**⌈

by C = 2^(c-a) \* x.

*out):*

⌋ ()

⌋()

Here is the list of implemented functions.

)

None

*Return value:* <OutType> =2^(c-a) \* x

*Service ID[hex]:* 0x27a to 0x27b *Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.6.1.4 16-Bit to 32-Bit 2<sup>n</sup> Scaled Integer Conversion**

*Function ID[hex] Function prototype*

*Service name:* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

*Syntax:* <OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>(

tive overflow.

by C = 2^(c-a) \* x.

43 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

The function returns the integer value of the fixed point conversion (C), determined

x Integer value of the fixed-point operand. a Radix point position of the fixed point operand. Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -15 ≤ (c - a) ≤ 31

*Description:* The routine converts a scaled 16-bit integer to a scaled 32-bit integer.

Return-value shall be saturated to boundary values in the event of negative or posi-

0x27A uint32 Mfx\_ConvertP2\_u16\_u32(uint16 x, sint16 a, sint16 c) 0x27B sint32 Mfx\_ConvertP2\_s16\_s32(sint16 x, sint16 a, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

**[SWS\_Mfx\_00120]**⌈

**[SWS\_Mfx\_00121]**⌈

**[SWS\_Mfx\_00122]** ⌈

<span id="page-43-0"></span>**8.6.2 Multiplication**

**[SWS\_Mfx\_00124]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

by C = 2^(c-b-a) \* [x \* y].

**[SWS\_Mfx\_00125]**⌈

*out):*

⌋ ()

Here is the list of implemented functions.

)

None

ters.

*Return value:* <OutType> = 2^(c-b-a) \* [x \* y]

*Service ID[hex]:* 0x280 to 0x285 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.6.2.1 16-Bit Multiplication of 2<sup>n</sup> Scaled Integer**

*Service name:* Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Function ID[hex] Function prototype*

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Syntax:* <OutType> Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -31 ≤ (c - b - a) ≤ 15

b Radix point position of the second fixed point operand.

tive overflow.

⌋()

⌋()

⌋ **()**

44 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

The function returns the integer value of the fixed point multiplication (C), determined

*Description:* The routine multiplies two 16-bit integers with scaling factors set by input parame-

⌋()

⌋()

⌋()

⌋ ()

**[SWS\_Mfx\_00126]**⌈

**[SWS\_Mfx\_00127]**⌈

**[SWS\_Mfx\_00128]** ⌈

**[SWS\_Mfx\_00130]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

*out):*

)

None

ters.

*Return value:* <OutType> = 2^(c-b-a) \* [x \* y]

*Service ID[hex]:* 0x290 to 0x295 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

Here is the list of implemented functions.

**8.6.2.2 32-Bit Multiplication of 2<sup>n</sup> Scaled Integer**

*Service name:* Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Function ID[hex] Function prototype*

*Syntax:* <OutType> Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -63 ≤ (c - b - a) ≤ 31

b Radix point position of the second fixed point operand.

tive overflow.

45 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description:* The routine multiplies two 32-bit integers with scaling factors set by input parame-

Return-value shall be saturated to boundary values in the event of negative or posi-

0x280 uint16 Mfx\_MulP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x281 uint16 Mfx\_MulP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x282 uint16 Mfx\_MulP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x283 sint16 Mfx\_MulP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x284 sint16 Mfx\_MulP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x285 sint16 Mfx\_MulP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

The function returns the integer value of the fixed point multiplication (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

0x290 uint32 Mfx\_MulP2\_u32u32\_u32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x291 uint32 Mfx\_MulP2\_u32s32\_u32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x292 uint32 Mfx\_MulP2\_s32s32\_u32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x293 sint32 Mfx\_MulP2\_u32u32\_s32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x294 sint32 Mfx\_MulP2\_u32s32\_s32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x295 sint32 Mfx\_MulP2\_s32s32\_s32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

⌋ ()

⌋()

⌋()

⌋()

⌋ **()**

<span id="page-45-0"></span>**8.6.3 Division**

*Parameters (in):*

*Parameters (in-*

*out):*

**[SWS\_Mfx\_00136]** ⌈

**[SWS\_Mfx\_00131]**⌈

**[SWS\_Mfx\_00132]**⌈

**[SWS\_Mfx\_00133]**⌈

**[SWS\_Mfx\_00134]** ⌈

Here is the list of implemented functions.

**8.6.3.1 16-Bit Division of 2<sup>n</sup> Scaled Integer**

)

None

*Service ID[hex]:* 0x300 to 0x307 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Function ID[hex] Function prototype*

*Syntax:* <OutType> Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -15 ≤ (c + b - a) ≤ 31

b Radix point position of the second fixed point operand.

tive overflow.

by C = 2^(c-b-a) \* [x \* y].

46 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00137]**⌈

C = [2^(c+b-a) \* x] / y.

**[SWS\_Mfx\_00138]**⌈

**[SWS\_Mfx\_00139]**⌈

**[SWS\_Mfx\_00141]**⌈

**[SWS\_Mfx\_00142]** ⌈

**[SWS\_Mfx\_00144]** ⌈

tive overflow**.**

⌋ ()

⌋()

⌋()

⌋()

⌋()

⌋ **()**

*Return value:* <OutType> = [2^(c+b-a) \* x] / y

If the divisor, y, is zero, the result is defined by:

Here is the list of implemented functions.

**8.6.3.2 32-Bit Division of 2<sup>n</sup> Scaled Integer**

)

*Service ID[hex]:* 0x310 to 0x317

*Service name:* Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Function ID[hex] Function prototype*

ters.

*Description:* The routine divides two 16-bit integers with scaling factors set by input parame-

The function returns the integer value of the fixed point quotient (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x ≥ 0 then the function returns the maximum value of the output type \* If x < 0 then the function returns the minimum value of the output type

If it is necessary to round the result of this equation, it is rounded toward zero.

0x300 uint16 Mfx\_DivP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x301 uint16 Mfx\_DivP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x302 uint16 Mfx\_DivP2\_s16u16\_u16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x303 uint16 Mfx\_DivP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x304 sint16 Mfx\_DivP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x305 sint16 Mfx\_DivP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x306 sint16 Mfx\_DivP2\_s16u16\_s16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x307 sint16 Mfx\_DivP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

47 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Syntax:* <OutType> Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -31 ≤ (c + b - a) ≤ 63

*Description:* The routine divides two 32-bit integers with scaling factors set by input parame-

The function returns the integer value of the fixed point quotient (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x ≥ 0 then the function returns the maximum value of the output type \* If x < 0 then the function returns the minimum value of the output type

If it is necessary to round the result of this equation, it is rounded toward zero.

b Radix point position of the second fixed point operand.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

ters.

*Return value:* <OutType> = [2^(c+b-a) \* x] / y

If the divisor, y, is zero, the result is defined by:

Here is the list of implemented functions.

*Function ID[hex] Function prototype*

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00145]**⌈

C = [2^(c+b-a) \* x] / y.

**[SWS\_Mfx\_00146]**⌈

**[SWS\_Mfx\_00147]**⌈

**[SWS\_Mfx\_00149]**⌈

**[SWS\_Mfx\_00150]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

⌋ ()

48 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x310 uint32 Mfx\_DivP2\_u32u32\_u32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x311 uint32 Mfx\_DivP2\_u32s32\_u32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x312 uint32 Mfx\_DivP2\_s32u32\_u32(sint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x313 uint32 Mfx\_DivP2\_s32s32\_u32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x314 sint32 Mfx\_DivP2\_u32u32\_s32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x315 sint32 Mfx\_DivP2\_u32s32\_s32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x316 sint32 Mfx\_DivP2\_s32u32\_s32(sint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x317 sint32 Mfx\_DivP2\_s32s32\_s32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c)

<span id="page-48-0"></span>**8.6.4 Addition**

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00153]**⌈

**[SWS\_Mfx\_00154]**⌈

**[SWS\_Mfx\_00155]**⌈

**[SWS\_Mfx\_00156]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

⌋()

**[SWS\_Mfx\_00152]** ⌈

**8.6.4.1 16-Bit Addition of 2<sup>n</sup> Scaled Integer**

)

None

a ≥ b: C = 2^(c-a) \* [x + (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) + y].

Here is the list of implemented functions.

*Return value:* <OutType> a ≥ b: 2^(c-a) \* [x + (y \* 2^(a-b))],

*Service ID[hex]:* 0x320 to 0x325 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Syntax:* <OutType> Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 ≤ |a - b| ≤ 15 (c - b) ≤ 15, (a - c) ≤ 15, a ≥ b (c - a) ≤ 15, (b - c) ≤ 15, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) + y] *Description:* The routine adds two 16-bit integers with scaling factors set by input parameters.

The function returns the integer value of the fixed point sum (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

b Radix point position of the second fixed point operand.

49 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

50 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value shall be saturated to boundary values in the event of negative or posi-

⌋ ()

**[SWS\_Mfx\_00158]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00159]**⌈

**[SWS\_Mfx\_00160]**⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

**8.6.4.2 32-Bit Addition of 2<sup>n</sup> Scaled Integer**

)

None

a ≥ b: C = 2^(c-a) \* [x + (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) + y]

*Return value:* <OutType> a ≥ b: 2^(c-a) \* [x + (y \* 2^(a-b))],

*Service ID[hex]:* 0x330 to 0x335 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Function ID[hex] Function prototype*

*Syntax:* <OutType> Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

0x320 uint16 Mfx\_AddP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x321 uint16 Mfx\_AddP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x322 uint16 Mfx\_AddP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x323 sint16 Mfx\_AddP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x324 sint16 Mfx\_AddP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x325 sint16 Mfx\_AddP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

> x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 ≤ |a - b| ≤ 31 (c - b) ≤ 31, (a - c) ≤ 31, a ≥ b (c - a) ≤ 31, (b - c) ≤ 31, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) + y] *Description:* The routine adds two 32-bit integers with scaling factors set by input parameters.

The function returns the integer value of the fixed point sum (C), determined by

b Radix point position of the second fixed point operand.

If it is necessary to round the result of this equation, it is rounded toward zero.

0x330 uint32 Mfx\_AddP2\_u32u32\_u32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x331 uint32 Mfx\_AddP2\_u32s32\_u32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x332 uint32 Mfx\_AddP2\_s32s32\_u32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x333 sint32 Mfx\_AddP2\_u32u32\_s32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x334 sint32 Mfx\_AddP2\_u32s32\_s32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x335 sint32 Mfx\_AddP2\_s32s32\_s32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c)

**[SWS\_Mfx\_00161]**⌈

**[SWS\_Mfx\_00162]** ⌈

<span id="page-50-0"></span>**8.6.5 Subtraction**

**[SWS\_Mfx\_00164]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

*out):*

⌋ ()

Here is the list of implemented functions.

**8.6.5.1 16-Bit Subtraction of 2<sup>n</sup> Scaled Integer**

)

None

ters.

*Return value:* <OutType> a ≥ b: 2^(c-a) \* [x - (y \* 2^(a-b))]

*Service ID[hex]:* 0x340 to 0x347 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Function ID[hex] Function prototype*

*Syntax:* <OutType> Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

> Valid range: 0 ≤ |a - b| ≤ 15

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression.

> (c - b) ≤ 15, (a - c) ≤ 15, a ≥ b (c - a) ≤ 15, (b - c) ≤ 15, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) - y] *Description:* The routine subtracts two 16-bit integers with scaling factors set by input parame-

b Radix point position of the second fixed point operand.

⌋()

⌋ ()

51 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

The function returns the integer value of the fixed point difference (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

0x340 uint16 Mfx\_SubP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x341 uint16 Mfx\_SubP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x342 uint16 Mfx\_SubP2\_s16u16\_u16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x343 uint16 Mfx\_SubP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x344 sint16 Mfx\_SubP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x345 sint16 Mfx\_SubP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x346 sint16 Mfx\_SubP2\_s16u16\_s16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x347 sint16 Mfx\_SubP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

**[SWS\_Mfx\_00165]**⌈

**[SWS\_Mfx\_00166]**⌈

**[SWS\_Mfx\_00167]**⌈

**[SWS\_Mfx\_00168]** ⌈

**[SWS\_Mfx\_00170]** ⌈

*Parameters (in):*

tive overflow.

⌋()

⌋()

⌋()

⌋ ( )

a ≥ b: C = 2^(c-a) \* [x - (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) - y]

Here is the list of implemented functions.

**8.6.5.2 32-Bit Subtraction of 2<sup>n</sup> Scaled Integer**

)

*Service ID[hex]:* 0x350 to 0x357 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Function ID[hex] Function prototype*

*Syntax:* <OutType> Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

a Radix point position of the first fixed point operand. Must be a constant expression.

Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 ≤ |a - b| ≤ 31

b Radix point position of the second fixed point operand.

52 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

(c - b) ≤ 31, (a - c) ≤ 31, a ≥ b (c - a) ≤ 31, (b - c) ≤ 31, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) - y] *Description:* The routine subtracts two 32-bit integers with scaling factors set by input parame-

The function returns the integer value of the fixed point difference (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00171]**⌈

**[SWS\_Mfx\_00172]**⌈

**[SWS\_Mfx\_00173]**⌈

**[SWS\_Mfx\_00174]** ⌈

**[SWS\_Mfx\_00176]** ⌈

tive overflow.

None

ters.

a ≥ b: C = 2^(c-a) \* [x - (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) - y].

Here is the list of implemented functions.

<span id="page-52-0"></span>**8.6.6 Absolute Difference of 2<sup>n</sup> Scaled Integer**

) *Service ID[hex]:* 0x360 to 0x365

*Service name:* Mfx\_AbsDiffP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Function ID[hex] Function prototype*

*Return value:* <OutType> a ≥ b: 2^(c-a) \* [x - (y \* 2^(a-b))]

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋ ()

53 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Syntax:* <OutType> Mfx\_AbsDiffP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>(

0x350 uint32 Mfx\_SubP2\_u32u32\_u32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x351 uint32 Mfx\_SubP2\_u32s32\_u32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x352 uint32 Mfx\_SubP2\_s32u32\_u32(sint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x353 uint32 Mfx\_SubP2\_s32s32\_u32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x354 sint32 Mfx\_SubP2\_u32u32\_s32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x355 sint32 Mfx\_SubP2\_u32s32\_s32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x356 sint32 Mfx\_SubP2\_s32u32\_s32(sint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x357 sint32 Mfx\_SubP2\_s32s32\_s32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c)

x Integer value of the fixed point operand. y Integer value of the fixed point operand.

> Valid range: 0 ≤ |a - b| ≤ 15

a Radix point position of the first fixed point operand. Must be a constant expression.

> (c - b) ≤ 15, (a - c) ≤ 15, a ≥ b (c - a) ≤ 15, (b - c) ≤ 15, a < b

a < b: 2^(c-b) \* |(x \* 2^(b-a)) - y| *Description:* The routine subtracts and takes the absolute value of two 16-bit integers with scal-

The function returns the integer value of the fixed point absolute difference (C), de-

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

b Radix point position of the second fixed point operand. Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

a ≥ b: C = 2^(c-a) \* |x - (y \* 2^(a-b))|, a < b: C = 2^(c-b) \* |(x \* 2^(b-a)) - y|.

Here is the list of implemented functions.

*Return value:* <OutType> a ≥ b: 2^(c-a) \* |x - (y \* 2^(a-b))|

ing factors set by input parameters.

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

**[SWS\_Mfx\_00177]**⌈

**[SWS\_Mfx\_00178]**⌈

**[SWS\_Mfx\_00179]**⌈

**[SWS\_Mfx\_00180]** ⌈

*Function ID[hex]*

<span id="page-53-0"></span>**8.6.7 Absolute Value**

tive overflow.

termined by

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋ ()

54 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x360 uint16 Mfx\_AbsDiffP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x361 uint16 Mfx\_AbsDiffP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x362 uint16 Mfx\_AbsDiffP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x363 sint16 Mfx\_AbsDiffP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x364 sint16 Mfx\_AbsDiffP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x365 sint16 Mfx\_AbsDiffP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

*Function prototype*

**8.6.7.1 16-Bit Absolute Value of 2<sup>n</sup> Scaled Integer**

*Syntax:* <OutType> Mfx\_AbsP2\_s16\_<OutTypeMn>( <InType1> x, sint16 a, sint16 c

x Integer value of the fixed point operand.

*Description:* The routine takes the absolute value of a 16-bit integer with scaling factors set by

The function returns the integer value of the fixed point absolute value (C), deter-

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

*Function ID[hex] Function prototype*

a Radix point position of the first fixed point operand. Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -15 ≤ (c - a) ≤ 15

*Service name:* Mfx\_AbsP2\_s16\_<OutTypeMn>

)

None

*Return value:* <OutType> 2^(c-a) \* |x|

Here is the list of implemented functions.

input parameters.

*Service ID[hex]:* 0x370 to 0x371 *Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Mfx\_00182]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

mined by C = 2^(c-a) \* |x|.

**[SWS\_Mfx\_00183]**⌈

**[SWS\_Mfx\_00184]**⌈

**[SWS\_Mfx\_00185]**⌈

**[SWS\_Mfx\_00186]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋ ()

55 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x370 uint16 Mfx\_AbsP2\_s16\_u16(sint16 x, sint16 a, sint16 c) 0x371 sint16 Mfx\_AbsP2\_s16\_s16(sint16 x, sint16 a, sint16 c)

⌋*()*

⌋*()*

**8.6.7.2 32-Bit Absolute Value of 2n Scaled Integer**

*Syntax:* <OutType> Mfx\_AbsP2\_s32\_<OutTypeMn>( <InType1> x, sint16 a, sint16 c

x Integer value of the fixed point operand.

*Description:* The routine takes the absolute value of a 32-bit integer with scaling factors set by

The function returns the integer value of the fixed point absolute value (C), deter-

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

*Function ID[hex] Function prototype*

a Radix point position of the first fixed point operand. Must be a constant expression. c Radix point position of the fixed point result. Must be a constant expression. Valid range: -31 ≤ (c - a) ≤ 31

*Service name:* Mfx\_AbsP2\_s32\_<OutTypeMn>

)

None

*Return value:* <OutType> 2^(c-a) \* |x|

Here is the list of implemented functions.

<span id="page-55-0"></span>**8.7 Examples of use of functions**

input parameters.

*Service ID[hex]:* 0x37a to 0x37b *Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Mfx\_00188]** ⌈

*Parameters (in):*

*Parameters (in-*

*Parameters (out):* None

*Available via:* Mfx.h

mined by C = 2^(c-a) \* |x|.

**[SWS\_Mfx\_00189]**⌈

**[SWS\_Mfx\_00190]**⌈

**[SWS\_Mfx\_00191]**⌈

**[SWS\_Mfx\_00192]** ⌈

tive overflow.

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋ ()

56 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x37A uint32 Mfx\_AbsP2\_s32\_u32(sint32 x, sint16 a, sint16 c) 0x37B sint32 Mfx\_AbsP2\_s32\_s32(sint32 x, sint16 a, sint16 c)

<span id="page-56-0"></span>**8.7.1 Combinations of multiplication and shift right**

preted as the combination of multiplication and shift right.

If we consider the maximum of the type used to code the factor : 2n2

For example, we multiply a s8 value (argument1) by a factor of 1 (2<sup>0</sup>

Mfx\_MulShRight\_s16s16u8\_s8(argument1, factor, 8)

If we consider the factor that is a power of two : 2n1

(n2-n1)

of 1 (2<sup>0</sup>

The result is :

<span id="page-56-3"></span><span id="page-56-2"></span>**8.8 Version API**

**[SWS\_Mfx\_00215]** ⌈

*Service ID[hex]:* 0x400

*Return value:* None

*Parameters (in-*

*out):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.8.1 Mfx\_GetVersionInfo**

*Service name:* Mfx\_GetVersionInfo

)

None

*Syntax:* void Mfx\_GetVersionInfo(

u8 (Max(u8)=2<sup>8</sup>

The result is :

-1).

The physical range of the factor is [0 , 0.996]

<span id="page-56-1"></span>**8.7.2 Combinations of division and shift left**

If we consider the factor that is a power of two : 2n1

) coded with an u16 (Max(u16)=2<sup>16</sup>

The physical range of the result is [0 , 0.999985]

The function that multiplies an argument by a factor of a given range can be inter-

In the domain of power train, the function that divides two arguments to compute a factor of a given range can be interpreted as the combination of division and shift left.

For example, we divide two u16 values (argument1 and argument2) to obtain a factor

-1).

If we consider the maximum of the type used to code the result (factor) : 2n2

Mfx\_DivShLeft\_u16u16u8\_u16(argument1, argument2, 16)

Then, the shift left we shall apply to the result of the division is given by : (n2-n1)

Then, the shift right we shall apply to the result of the multiplication is given by :

57 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Parameters (out):* versioninfo Pointer to where to store the version information of this module. Format according [BSW00321]

Std\_VersionInfoType\* versioninfo

AUTOSAR CP Release 4.4.0

-1

) coded with an

-1

*Description:* Returns the version information of this library.

Vendor specific version numbers (SRS\_BSW\_00407).

The MFX library does not have scheduled functions.

file. ⌋ (SRS\_BSW\_00407, SRS\_BSW\_00411)

<span id="page-57-0"></span>**8.9 Call-back notifications**

<span id="page-57-1"></span>**8.10Scheduled functions**

<span id="page-57-2"></span>**8.11 Expected Interfaces**

<span id="page-57-3"></span>**8.11.1 Mandatory Interfaces**

<span id="page-57-4"></span>**8.11.2 Optional Interfaces**

<span id="page-57-5"></span>**8.11.3 Configurable interfaces**

The version information of a BSW module generally contains:

⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003, SRS\_BSW\_00318, SRS\_BSW\_00321)

If source code for caller and callee of Mfx\_ GetVersionInfo is available, the Mfx library should realize Mfx\_ GetVersionInfo as a macro defined in the module's header

*Available via:* Mfx.h

**[SWS\_Mfx\_00216]** ⌈

Module Id Vendor Id

None.

None.

None.

None.

None.

58 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-58-0"></span>**9 Sequence diagrams**

Not applicable.

59 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-59-0"></span>**10 Configuration specification**

<span id="page-59-1"></span>**10.1Published Information**

<span id="page-59-2"></span>**10.2Configuration option**

of error shall not be configurable. ⌋ (SRS\_LIBS\_00001)

lished

60 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

**[SWS\_Mfx\_00214]** ⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the SRS General on Basic Software Modules [\[3\]](#page-7-3) shall be pub-

within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Soft-

ware Modules [\[1\].](#page-7-4) ⌋ (SRS\_BSW\_00402, SRS\_BSW\_00374, SRS\_BSW\_00379)

library implementation, e.g. for resources consumption optimization.

Additional module-specific published parameters are listed below if applicable.

**[SWS\_Mfx\_00218]** ⌈The MFX library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case

However, a library vendor is allowed to add specific configuration options concerning

<span id="page-60-0"></span>**11 Not applicable requirements**

**[SWS\_Mfx\_00222]** ⌈These requirements are not applicable to this specification.⌋ ()

61 of 61 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -