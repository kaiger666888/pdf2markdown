1 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Fixed Point

Math Routines

Modified

Modified

Modified

Editorial changes

nal to published

SWS\_Mfx\_00024 Addition of (\*) for 0x078

abbreviations

Editorial changes

Changed Document Status from Fi-

 Added requirement tracing information for SWS\_Mfx\_00024 Removal of (\*\*) from Mul variants in

 Renamed "Development Error Tracer" to "Default Error Tracer" in

 The renaming of "Development Error Tracer" to "Default Error Tracer"

Maximum shift value updated for

Updated SWS\_Mfx\_00073 for clarity

 Updated SWS\_Mfx\_00017 for shift value of Function ID 0x200 to 0x205

 Updated SWS\_Mfx\_00001 under Section 5.1 File Structure.

is done in abbreviations Removal of the requirement

SWS\_Mfx\_00204

SWS\_Mfx\_00064

Clarifications

from 64 to 63

in min/max handling

**Date Release Changed by Change Description**

lease Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR Re-

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 394

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Minor corrections and clarifications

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

Release Management

Release

Release Management

Management

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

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

3 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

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

6 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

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

7 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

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

8 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

 No requirements on Service library can be implemented in multiple ways. Many small routines can be combined into one implementation file. For bigger routines, one file shall contain one routine implementation. Generally one routine per object file is recommended from linker optimization point of view. For Bit handling routines more routines can contribute to form one object file. This kind of grouping is

not achieved in Release 4.0, Rev001 and will be addressed in Release 4.0,

<span id="page-8-1"></span>**4.1 Limitations**

rev002

No restrictions.

9 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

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

10 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirements traceability**

cation information

**Requirement Description Satisfied by**

following data types instead of native C data types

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

SRS\_LIBS\_00017 Usage of macros should be avoided SWS\_Mfx\_00207 SRS\_LIBS\_00018 A library function may only call library functions SWS\_Mfx\_00208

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

11 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

AUTOSAR CP R19-11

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

12 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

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

13 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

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

header file Std\_Types.h. ⌋ (SRS\_BSW\_00348)

pliant only with a platform. ⌋ (SRS\_BSW\_00306)

14 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

**[SWS\_Mfx\_00225]** ⌈ Integral promotion has to be adhered to when implementing Mfx services. Thus, to obtain maximal precision, intermediate results shall not be lim-

ited. ⌋ ()

15 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-15-0"></span>**8 API specification**

*Module Imported Type*

In this chapter, all types included from the following modules are listed:

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software, these types are defined in Platform\_Types.h [6].The following mnemonics are used in the library routine names.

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

Std\_Types.h sint8, uint8, sint16, uint16, sint32, uint32

the integer types will vary between implementations.

<span id="page-15-1"></span>**8.1 Imported types** 

16 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-16-0"></span>**8.2 Type definitions**

<span id="page-16-1"></span>**8.3 Comment about rounding**

Two types of rounding can be applied:

 0 <= X < 0.5 rounded to 0 0.5 <= X < 1 rounded to 1 -0.5 < X <= 0 rounded to 0 -1 < X <= -0.5 rounded to -1

<span id="page-16-2"></span>**8.4 Comment about routines optimization**

compile time. It may not contain a variable or function call.

<span id="page-16-4"></span>**8.5 Mathematical routines definitions**

)

*Service ID [hex]* 0x001 to 0x024

ROM/throughput penalty when constant expressions are not used.

*Service Name* Mfx\_Add\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

Results are "rounded off", it means:

Results are rounded towards zero: 0 <= X < 1 rounded to 0 -1 < X <= 0 rounded to 0

<span id="page-16-3"></span>**8.4.1 Optimized with constants**

function "must be constant".

<span id="page-16-5"></span>**8.5.1 Additions**

*Syntax*

**[SWS\_Mfx\_00002]**⌈

None.

17 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<OutType> Mfx\_Add\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

For optimization purpose, in some routines, it is mandatory that an argument of the

The requirement is that the expression must be fully evaluated at compile time. It may be a constant literal, macro, or arithmetic expression that can be computed at

For example, the parameters for the radix points are constant expressions so that they may be eliminated after the pre-process phase of compilation. When implemented properly as an inline function or macro, the calculations for the number of shifts necessary are done at compile time, not at run time. There is a

*Sync/Async* Synchronous

x\_value First argument

*Return value* <OutType> Result of the calculation

This routine makes an addition between the two arguments:

*Description* This routine makes an addition between the two arguments.

y\_value Second argument

Return-value shall be saturated to boundary values in the event of negative or posi-

0x001 uint8 Mfx\_Add\_u8u8\_u8( uint8 , uint8); 0x002 uint8 Mfx\_Add\_u8s8\_u8( uint8 , sint8); 0x003 sint8 Mfx\_Add\_u8s8\_s8( uint8 , sint8); 0x004 uint8 Mfx\_Add\_s8s8\_u8( sint8 , sint8); 0x005 sint8 Mfx\_Add\_s8s8\_s8( sint8 , sint8); 0x006 uint16 Mfx\_Add\_u16u16\_u16( uint16 , uint16); 0x007 uint16 Mfx\_Add\_u16s16\_u16( uint16 , sint16); 0x008 sint16 Mfx\_Add\_u16s16\_s16( uint16 , sint16); 0x009 uint8 Mfx\_Add\_s16s16\_u8( sint16 , sint16); 0x00A sint8 Mfx\_Add\_s16s16\_s8( sint16 , sint16); 0x00B uint16 Mfx\_Add\_s16s16\_u16( sint16 , sint16); 0x00C sint16 Mfx\_Add\_s16s16\_s16( sint16 , sint16); 0x00D sint8 Mfx\_Add\_u32u32\_s8( uint32 , uint32); 0x00E sint16 Mfx\_Add\_u32u32\_s16( uint32 , uint32); 0x00F uint32 Mfx\_Add\_u32u32\_u32( uint32 , uint32); 0x010 sint32 Mfx\_Add\_u32u32\_s32( uint32 , uint32); 0x011 uint32 Mfx\_Add\_u32s32\_u32( uint32 , sint32); 0x012 sint32 Mfx\_Add\_u32s32\_s32( uint32 , sint32); 0x013 uint32 Mfx\_Add\_s32s32\_u32( sint32 , sint32); 0x014 sint32 Mfx\_Add\_s32s32\_s32( sint32 , sint32);

*Function ID[hex] Function prototype*

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value + y\_value

Here is the list of implemented functions.

**[SWS\_Mfx\_00006]**⌈

**[SWS\_Mfx\_00007]**⌈

**[SWS\_Mfx\_00008]** ⌈

tive overflow.

*Parameters (in)*

⌋()

⌋()

⌋()

18 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x015 uint8 Mfx\_Add\_s32s32\_u8( sint32 , sint32); 0x016 sint8 Mfx\_Add\_s32s32\_s8( sint32 , sint32); 0x017 uint16 Mfx\_Add\_s32s32\_u16( sint32 , sint32); 0x018 sint16 Mfx\_Add\_s32s32\_s16( sint32 , sint32); 0x019 sint16 Mfx\_Add\_u32s32\_s16( uint32 , sint32); 0x01A sint8 Mfx\_Add\_u32s32\_s8( uint32 , sint32); 0x01B uint16 Mfx\_Add\_u32s32\_u16( uint32 , sint32); 0x01C unit8 Mfx\_Add\_u32s32\_u8( uint32 , sint32); 0x01D uint16 Mfx\_Add\_u32u32\_u16( uint32 , uint32); 0x01E uint8 Mfx\_Add\_u32u32\_u8( uint32 , uint32); 0x01F sint16 Mfx\_Add\_u16u16\_s16( uint16 , uint16); 0x020 uint8 Mfx\_Add\_u16u16\_u8( uint16 , uint16); 0x021 uint8 Mfx\_Add\_u16s16\_u8( uint16 , sint16); 0x022 sint8 Mfx\_Add\_u16u16\_s8( uint16 , uint16); 0x023 sint8 Mfx\_Add\_u16s16\_s8( uint16 , sint16); 0x024 sint8 Mfx\_Add\_u8u8\_s8( uint8 , uint8);

*Service Name* Mfx\_Sub\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

*Return value* <OutType> Result of the calculation

This routine makes a subtraction between the two arguments:

*Description* This routine makes a subtraction between the two arguments.

x\_value First argument

y\_value Second argument

)

*Service ID [hex]* 0x025 to 0x054

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value - y\_value

**[SWS\_Mfx\_00010]**⌈

<OutType> Mfx\_Sub\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

⌋ ( )

*Syntax*

*Parameters (in)*

⌋()

⌋()

<span id="page-18-0"></span>**8.5.2 Subtractions**

**[SWS\_Mfx\_00009]**⌈

19 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value shall be saturated to boundary values in the event of negative or posi-

0x025 uint8 Mfx\_Sub\_u8u8\_u8( uint8 , uint8); 0x026 sint8 Mfx\_Sub\_u8u8\_s8( uint8 , uint8); 0x027 uint8 Mfx\_Sub\_u8s8\_u8( uint8 , sint8); 0x028 sint8 Mfx\_Sub\_s8u8\_s8( sint8 , uint8); 0x029 sint8 Mfx\_Sub\_s8s8\_s8( sint8 , sint8); 0x02A uint8 Mfx\_Sub\_u16u16\_u8( uint16 , uint16); 0x02B sint8 Mfx\_Sub\_u16u16\_s8( uint16 , uint16); 0x02C uint8 Mfx\_Sub\_s16s16\_u8( sint16 , sint16); 0x02D sint8 Mfx\_Sub\_s16s16\_s8( sint16 , sint16); 0x02E uint8 Mfx\_Sub\_s32s32\_u8( sint32 , sint32); 0x02F sint8 Mfx\_Sub\_s32s32\_s8( sint32 , sint32); 0x030 uint16 Mfx\_Sub\_u16u16\_u16( uint16 , uint16); 0x031 uint16 Mfx\_Sub\_u16s16\_u16( uint16 , sint16); 0x032 sint16 Mfx\_Sub\_s16u16\_s16( sint16 , uint16); 0x033 sint16 Mfx\_Sub\_u16s16\_s16( uint16 , sint16); 0x034 uint16 Mfx\_Sub\_s16s16\_u16( sint16 , sint16); 0x035 sint16 Mfx\_Sub\_u16u16\_s16( uint16 , uint16); 0x036 sint16 Mfx\_Sub\_s16s16\_s16( sint16 , sint16); 0x037 uint8 Mfx\_Sub\_s32u32\_u8( sint32 , uint32); 0x038 sint8 Mfx\_Sub\_u32s32\_s8( uint32 , sint32); 0x039 uint16 Mfx\_Sub\_s32u32\_u16( sint32 , uint32); 0x03A uint16 Mfx\_Sub\_u32u32\_u16( uint32 , uint32); 0x03B sint16 Mfx\_Sub\_u32u32\_s16( uint32 , uint32); 0x03C uint16 Mfx\_Sub\_s32s32\_u16( sint32 , sint32); 0x03D sint16 Mfx\_Sub\_s32s32\_s16( sint32 , sint32); 0x03E uint32 Mfx\_Sub\_u32u32\_u32( uint32 , uint32); 0x03F uint32 Mfx\_Sub\_u32s32\_u32( uint32 , sint32); 0x040 uint32 Mfx\_Sub\_s32u32\_u32( sint32 , uint32); 0x041 sint32 Mfx\_Sub\_u32u32\_s32( uint32 , uint32); 0x042 sint32 Mfx\_Sub\_s32u32\_s32( sint32 , uint32); 0x043 sint32 Mfx\_Sub\_u32s32\_s32( uint32 , sint32); 0x044 uint32 Mfx\_Sub\_s32s32\_u32( sint32 , sint32); 0x045 sint32 Mfx\_Sub\_s32s32\_s32( sint32 , sint32); 0x046 sint16 Mfx\_Sub\_s32u32\_s16( sint32 , uint32); 0x047 sint8 Mfx\_Sub\_s32u32\_s8( sint32 , uint32); 0x048 sint16 Mfx\_Sub\_u32s32\_s16( uint32 , sint32); 0x049 uint16 Mfx\_Sub\_u32s32\_u16( uint32 , sint32); 0x04A uint8 Mfx\_Sub\_u32s32\_u8( uint32 , sint32); 0x04B sint8 Mfx\_Sub\_u32u32\_s8( uint32 , uint32); 0x04C uint8 Mfx\_Sub\_u32u32\_u8( uint32 , uint32); 0x04D uint16 Mfx\_Sub\_s16u16\_u16( sint16 , uint16); 0x04E uint8 Mfx\_Sub\_u16s16\_u8( uint16 , sint16); 0x04F uint8 Mfx\_Sub\_s16u16\_u8( sint16 , uint16);

*Function ID[hex] Function prototype*

**[SWS\_Mfx\_00011]**⌈

**[SWS\_Mfx\_00012]** ⌈

Here is the list of implemented functions.

tive overflow.

⌋()

20 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x050 sint8 Mfx\_Sub\_u16s16\_s8( uint16 , sint16); 0x051 sint8 Mfx\_Sub\_s16u16\_s8( sint16 , uint16); 0x052 uint8 Mfx\_Sub\_s8u8\_u8( sint8 , uint8); 0x053 uint8 Mfx\_Sub\_s8s8\_u8( sint8 , sint8); 0x054 sint8 Mfx\_Sub\_u8s8\_s8( uint8 , sint8);

<OutType> Mfx\_Abs\_<InTypeMn1>\_<OutTypeMn> (

⌋ ( )

*Syntax*

⌋()

⌋()

⌋()

<span id="page-20-0"></span>**8.5.3 Absolute value**

*Service Name* Mfx\_Abs\_<InTypeMn1>\_<OutTypeMn>

*Parameters (in)* x\_value First argument

*Return value* <OutType> Result of the calculation

This routine computes the absolute value of a signed value:

*Description* This routine computes the absolute value of a signed value.

)

*Service ID [hex]* 0x055 to 0x05E

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

**[SWS\_Mfx\_00014]**⌈

**[SWS\_Mfx\_00015]**⌈

**[SWS\_Mfx\_00016]** ⌈

Here is the list of implemented functions.

tive overflow.

Return-value = | x\_value |

<InType1> x\_value

**[SWS\_Mfx\_00013]**⌈

21 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x055 uint8 Mfx\_Abs\_s8\_u8( sint8 ); 0x056 sint8 Mfx\_Abs\_s8\_s8( sint8 ); 0x057 uint8 Mfx\_Abs\_s32\_u8( sint32 );

*Function ID[hex] Function prototype*

Return-value shall be saturated to boundary values in the event of negative or posi-

0x058 uint16 Mfx\_Abs\_s16\_u16( sint16 ); 0x059 sint16 Mfx\_Abs\_s16\_s16( sint16 ); 0x05A sint16 Mfx\_Abs\_s32\_s16( sint32 ); 0x05B uint32 Mfx\_Abs\_s32\_u32( sint32 ); 0x05C sint32 Mfx\_Abs\_s32\_s32( sint32 ); 0x05D sint8 Mfx\_Abs\_s32\_s8( sint32 ); 0x05E uint16 Mfx\_Abs\_s32\_u16( sint32 );

<OutType> Mfx\_AbsDiff\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

*Service Name* Mfx\_AbsDiff\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

x\_value First argument

y\_value Second argument

*Description* This routine computes the absolute value of a difference between 2 values.

This routine computes the absolute value of a difference between 2 values:

Return-value shall be saturated to boundary values in the event of overflow.

<InType1> x\_value, <InType2> y\_value

*Return value* <OutType> Result of the calculation

⌋ ( )

*Syntax*

<span id="page-21-0"></span>**8.5.4 Absolute value of a difference**

)

*Service ID [hex]* 0x05F to 0x082

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

**[SWS\_Mfx\_00018]**⌈

**[SWS\_Mfx\_00019]**⌈

**[SWS\_Mfx\_00020]** ⌈

Return-value = | x\_value - y\_value |

Here is the list of implemented functions.

*Parameters (in)*

⌋()

⌋()

⌋()

**[SWS\_Mfx\_00017]**⌈

22 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Function ID[hex] Function prototype*

0x05F uint8 Mfx\_AbsDiff\_u8u8\_u8( uint8 , uint8); 0x060 uint16 Mfx\_AbsDiff\_u16u16\_u16( uint16 , uint16); 0x061 uint8 Mfx\_AbsDiff\_s16s16\_u8( sint16 , sint16); 0x062 uint16 Mfx\_AbsDiff\_s16s16\_u16( sint16 , sint16); 0x063 uint8 Mfx\_AbsDiff\_u32s32\_u8( uint32 , sint32); 0x064 uint16 Mfx\_AbsDiff\_u32s32\_u16( uint32 , sint32); 0x065 uint32 Mfx\_AbsDiff\_u32s32\_u32( uint32 , sint32); 0x066 uint32 Mfx\_AbsDiff\_u32u32\_u32( uint32 , uint32); 0x067 uint8 Mfx\_AbsDiff\_s32s32\_u8( sint32 , sint32); 0x068 sint16 Mfx\_AbsDiff\_s32s32\_s16( sint32 , sint32); 0x069 sint32 Mfx\_AbsDiff\_s32s32\_s32( sint32 , sint32); 0x06A sint8 Mfx\_AbsDiff\_s32s32\_s8( sint32 , sint32); 0x06B uint16 Mfx\_AbsDiff\_s32s32\_u16( sint32 , sint32); 0x06C uint32 Mfx\_AbsDiff\_s32s32\_u32( sint32 , sint32); 0x06D uint16 Mfx\_AbsDiff\_u32u32\_u16( uint32 , uint32); 0x06E uint8 Mfx\_AbsDiff\_u32u32\_u8( uint32 , uint32); 0x06F sint8 Mfx\_Absdiff\_u32u32\_s8( uint32 , uint32); 0x070 sint16 Mfx\_Absdiff\_u32u32\_s16( uint32 , uint32); 0x071 sint32 Mfx\_Absdiff\_u32u32\_s32( uint32 , uint32); 0x072 sint8 Mfx\_Absdiff\_u32s32\_s8( uint32 , sint32); 0x073 sint16 Mfx\_Absdiff\_u32s32\_s16( uint32 , sint32); 0x074 sint32 Mfx\_Absdiff\_u32s32\_s32( uint32 , sint32); 0x075 uint16 Mfx\_AbsDiff\_u16s16\_u16( uint16 , sint16); 0x076 sint16 Mfx\_AbsDiff\_u16u16\_s16( uint16 , uint16); 0x077 sint16 Mfx\_AbsDiff\_u16s16\_s16( uint16 , sint16); 0x078 sint16 Mfx\_AbsDiff\_s16s16\_s16( sint16 , sint16); 0x079 uint8 Mfx\_AbsDiff\_u16u16\_u8( uint16 , uint16); 0x07A uint8 Mfx\_AbsDiff\_u16s16\_u8( uint16 , sint16); 0x07B sint8 Mfx\_AbsDiff\_u16u16\_s8( uint16 , uint16); 0x07C sint8 Mfx\_AbsDiff\_u16s16\_s8( uint16 , sint16); 0x07D sint8 Mfx\_AbsDiff\_s16s16\_s8( sint16 , sint16); 0x07E uint8 Mfx\_AbsDiff\_u8s8\_u8( uint8 , sint8); 0x07F uint8 Mfx\_AbsDiff\_s8s8\_u8( sint8 , sint8); 0x080 sint8 Mfx\_AbsDiff\_u8u8\_s8( uint8 , uint8); 0x081 sint8 Mfx\_AbsDiff\_u8s8\_s8( uint8 , sint8); 0x082 sint8 Mfx\_AbsDiff\_s8s8\_s8( sint8 , sint8);

23 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<OutType> Mfx\_Mul\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

*Service Name* Mfx\_Mul\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

)

*Service ID [hex]* 0x083 to 0x0A7

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋ ( )

*Syntax*

<span id="page-22-0"></span>**8.5.5 Multiplications**

**[SWS\_Mfx\_00021]**⌈

x\_value First argument

*Description* This routine makes a multiplication between the two arguments.

Return-value shall be saturated to boundary values in the event of negative or posi-

0x083 uint8 Mfx\_Mul\_u8u8\_u8( uint8 , uint8); 0x084 uint8 Mfx\_Mul\_s8s8\_u8( sint8 , sint8); 0x085 sint8 Mfx\_Mul\_s8s8\_s8( sint8 , sint8); 0x086 uint16 Mfx\_Mul\_u16u16\_u16( uint16 , uint16); 0x087 uint16 Mfx\_Mul\_s16s16\_u16( sint16 , sint16); 0x088 uint8 Mfx\_Mul\_s16s16\_u8( sint16 , sint16); 0x089 sint8 Mfx\_Mul\_s16s16\_s8( sint16 , sint16); 0x08A sint16 Mfx\_Mul\_s16s16\_s16( sint16 , sint16); 0x08B uint32 Mfx\_Mul\_u32u32\_u32( uint32 , uint32); 0x08C sint32 Mfx\_Mul\_u32u32\_s32( uint32 , uint32); 0x08D uint32 Mfx\_Mul\_s32s32\_u32( sint32 , sint32); 0x08E uint8 Mfx\_Mul\_s32s32\_u8( sint32 , sint32); 0x08F sint8 Mfx\_Mul\_u32u32\_s8( uint32 , uint32); 0x090 sint8 Mfx\_Mul\_s32s32\_s8( sint32 , sint32); 0x091 sint16 Mfx\_Mul\_u32u32\_s16( uint32 , uint32); 0x092 sint16 Mfx\_Mul\_s32s32\_s16( sint32 , sint32); 0x093 uint16 Mfx\_Mul\_s32s32\_u16( sint32 , sint32); 0x094 sint32 Mfx\_Mul\_s32s32\_s32( sint32 , sint32); 0x095 sint16 Mfx\_Mul\_u32s32\_s16( uint32 , sint32); 0x096 sint8 Mfx\_Mul\_u32s32\_s8( uint32 , sint32); 0x097 uint8 Mfx\_Mul\_u32s32\_u8( uint32 , sint32); 0x098 uint16 Mfx\_Mul\_u32u32\_u16( uint32 , uint32); 0x099 uint8 Mfx\_Mul\_u32u32\_u8( uint32 , uint32);

*Return value* <OutType> Result of the calculation

This routine makes a multiplication between the two arguments:

*Function ID[hex] Function prototype*

y\_value Second argument

*Parameters (in)*

⌋()

⌋()

⌋()

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value \* y\_value

Here is the list of implemented functions.

**[SWS\_Mfx\_00022]**⌈

**[SWS\_Mfx\_00023]**⌈

**[SWS\_Mfx\_00024]** ⌈

tive overflow.

24 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x09A uint8 Mfx\_Mul\_u8s8\_u8( uint8 , sint8); 0x09B sint8 Mfx\_Mul\_u8s8\_s8( uint8 , sint8); 0x09C uint16 Mfx\_Mul\_u16s16\_u16( uint16 , sint16); 0x09D sint16 Mfx\_Mul\_u16s16\_s16( uint16 , sint16); 0x09E sint32 Mfx\_Mul\_u16s16\_s32( uint16 , sint16); 0x09F uint16 Mfx\_Mul\_u32s32\_u16( uint32 , sint32); 0x0A0 uint32 Mfx\_Mul\_u32s32\_u32( uint32 , sint32); 0x0A1 sint32 Mfx\_Mul\_u32s32\_s32( uint32 , sint32); 0x0A2 sint16 Mfx\_Mul\_u16u16\_s16( uint16 , uint16); 0x0A3 uint8 Mfx\_Mul\_u16u16\_u8( uint16 , uint16); 0x0A4 uint8 Mfx\_Mul\_u16s16\_u8( uint16 , sint16); 0x0A5 sint8 Mfx\_Mul\_u16u16\_s8( uint16 , uint16); 0x0A6 sint8 Mfx\_Mul\_u16s16\_s8( uint16 , sint16); 0x0A7 sint8 Mfx\_Mul\_u8u8\_s8( uint8 , uint8);

⌋

*Syntax*

*Parameters (in)*

⌋()

⌋()

<span id="page-24-0"></span>**8.5.6 Divisions rounded towards 0**

)

*Service ID [hex]* 0x0A8 to 0x0D7

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value / y\_value

**[SWS\_Mfx\_00026]**⌈

*Service Name* Mfx\_Div\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

*Return value* <OutType> Result of the calculation

These routines make a division between the two arguments:

*Description* These routines make a division between the two arguments.

x\_value First argument

y\_value Second argument

<OutType> Mfx\_Div\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

**[SWS\_Mfx\_00025]**⌈

25 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value ≥ 0 then the function returns the maximum value of the output type \* If x\_value < 0 then the function returns the minimum value of the output type

*Function ID[hex] Function prototype*

0x0A8 uint8 Mfx\_Div\_u8u8\_u8( uint8 , uint8); 0x0A9 uint8 Mfx\_Div\_s8u8\_u8( sint8 , uint8); 0x0AA uint8 Mfx\_Div\_u8s8\_u8( uint8 , sint8); 0x0AB uint8 Mfx\_Div\_s8s8\_u8( sint8 , sint8); 0x0AC sint8 Mfx\_Div\_u8s8\_s8( uint8 , sint8); 0x0AD sint8 Mfx\_Div\_s8u8\_s8( sint8 , uint8); 0x0AE sint8 Mfx\_Div\_s8s8\_s8( sint8 , sint8); 0x0AF uint16 Mfx\_Div\_u16u16\_u16( uint16 , uint16); 0x0B0 uint16 Mfx\_Div\_s16u16\_u16( sint16 , uint16); 0x0B1 uint16 Mfx\_Div\_u16s16\_u16( uint16 , sint16); 0x0B2 sint16 Mfx\_Div\_u16s16\_s16( uint16 , sint16); 0x0B3 sint16 Mfx\_Div\_s16u16\_s16( sint16 , uint16); 0x0B4 uint16 Mfx\_Div\_s16s16\_u16( sint16 , sint16); 0x0B5 uint8 Mfx\_Div\_s16s16\_u8( sint16 , sint16); 0x0B6 sint8 Mfx\_Div\_s16s16\_s8( sint16 , sint16); 0x0B7 sint16 Mfx\_Div\_s16s16\_s16( sint16 , sint16); 0x0B8 sint16 Mfx\_Div\_s32u32\_s16( sint32 , uint32); 0x0B9 uint32 Mfx\_Div\_u32u32\_u32( uint32 , uint32); 0x0BA uint32 Mfx\_Div\_s32u32\_u32( sint32 , uint32); 0x0BB uint32 Mfx\_Div\_u32s32\_u32( uint32 , sint32); 0x0BC sint32 Mfx\_Div\_u32s32\_s32( uint32 , sint32); 0x0BD sint32 Mfx\_Div\_s32u32\_s32( sint32 , uint32); 0x0BE uint32 Mfx\_Div\_s32s32\_u32( sint32 , sint32); 0x0BF uint8 Mfx\_Div\_s32s32\_u8( sint32 , sint32); 0x0C0 sint8 Mfx\_Div\_s32s32\_s8( sint32 , sint32); 0x0C1 uint16 Mfx\_Div\_s32s32\_u16( sint32 , sint32); 0x0C2 sint16 Mfx\_Div\_s32s32\_s16( sint32 , sint32); 0x0C3 sint32 Mfx\_Div\_s32s32\_s32( sint32 , sint32); 0x0C4 sint8 Mfx\_Div\_u32u32\_s8( uint32 , uint32); 0x0C5 sint16 Mfx\_Div\_u32u32\_s16( uint32 , uint32); 0x0C6 sint32 Mfx\_Div\_u32u32\_s32( uint32 , uint32); 0x0C7 sint8 Mfx\_Div\_s32u32\_s8( sint32 , uint32);

**[SWS\_Mfx\_00027]**⌈

**[SWS\_Mfx\_00028]**⌈

**[SWS\_Mfx\_00030]**⌈

**[SWS\_Mfx\_00031]** ⌈

The result is rounded towards 0.

Here is the list of implemented functions.

The result after division by zero is defined by:

tive overflow.

⌋()

⌋()

⌋()

26 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x0C8 uint16 Mfx\_Div\_s32u32\_u16( sint32 , uint32); 0x0C9 uint8 Mfx\_Div\_s32u32\_u8( sint32 , uint32); 0x0CA sint16 Mfx\_Div\_u32s32\_s16( uint32 , sint32); 0x0CB sint8 Mfx\_Div\_u32s32\_s8( uint32 , sint32); 0x0CC uint16 Mfx\_Div\_u32s32\_u16( uint32 , sint32); 0x0CD uint8 Mfx\_Div\_u32s32\_u8( uint32 , sint32); 0x0CE uint16 Mfx\_Div\_u32u32\_u16( uint32 , uint32); 0x0CF uint8 Mfx\_Div\_u32u32\_u8( uint32 , uint32); 0x0D0 sint16 Mfx\_Div\_u16u16\_s16( uint16 , uint16); 0x0D1 uint8 Mfx\_Div\_u16u16\_u8( uint16 , uint16); 0x0D2 uint8 Mfx\_Div\_u16s16\_u8( uint16 , sint16); 0x0D3 uint8 Mfx\_Div\_s16u16\_u8( sint16 , uint16); 0x0D4 sint8 Mfx\_Div\_u16u16\_s8( uint16 , uint16); 0x0D5 sint8 Mfx\_Div\_u16s16\_s8( uint16 , sint16); 0x0D6 sint8 Mfx\_Div\_s16u16\_s8( sint16 , uint16); 0x0D7 sint8 Mfx\_Div\_u8u8\_s8( uint8 , uint8);

<OutType> Mfx\_RDiv\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

<span id="page-26-0"></span>**8.5.7 Divisions rounded off**

)

*Service ID [hex]* 0x0D8 to 0x107

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value / y\_value

**[SWS\_Mfx\_00033]**⌈

*Service Name* Mfx\_RDiv\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

<InType1> x\_value, <InType2> y\_value

*Return value* <OutType> Result of the calculation

These routines make a division between the two arguments:

*Description* These routines make a division between the two arguments.

x\_value First argument

y\_value Second argument

**[SWS\_Mfx\_00032]**⌈

*Syntax*

*Parameters (in)*

⌋()

⌋()

27 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value ≥ 0 then the function returns the maximum value of the output type \* If x\_value < 0 then the function returns the minimum value of the output type

*Function ID[hex] Function prototype : RDiv*

0x0D8 uint8 Mfx\_RDiv\_u8u8\_u8( uint8 , uint8); 0x0D9 uint8 Mfx\_RDiv\_s8u8\_u8( sint8 , uint8); 0x0DA uint8 Mfx\_RDiv\_u8s8\_u8( uint8 , sint8); 0x0DB uint8 Mfx\_RDiv\_s8s8\_u8( sint8 , sint8); 0x0DC sint8 Mfx\_RDiv\_u8s8\_s8( uint8 , sint8); 0x0DD sint8 Mfx\_RDiv\_s8u8\_s8( sint8 , uint8); 0x0DE sint8 Mfx\_RDiv\_s8s8\_s8( sint8 , sint8); 0x0DF uint16 Mfx\_RDiv\_u16u16\_u16( uint16 , uint16); 0x0E0 uint16 Mfx\_RDiv\_s16u16\_u16( sint16 , uint16); 0x0E1 uint16 Mfx\_RDiv\_u16s16\_u16( uint16 , sint16); 0x0E2 sint16 Mfx\_RDiv\_u16s16\_s16( uint16 , sint16); 0x0E3 sint16 Mfx\_RDiv\_s16u16\_s16( sint16 , uint16); 0x0E4 uint16 Mfx\_RDiv\_s16s16\_u16( sint16 , sint16); 0x0E5 uint8 Mfx\_RDiv\_s16s16\_u8( sint16 , sint16); 0x0E6 sint8 Mfx\_RDiv\_s16s16\_s8( sint16 , sint16); 0x0E7 sint16 Mfx\_RDiv\_s16s16\_s16( sint16 , sint16); 0x0E8 sint16 Mfx\_RDiv\_s32u32\_s16( sint32 , uint32); 0x0E9 uint32 Mfx\_RDiv\_u32u32\_u32( uint32 , uint32); 0x0EA uint32 Mfx\_RDiv\_s32u32\_u32( sint32 , uint32); 0x0EB uint32 Mfx\_RDiv\_u32s32\_u32( uint32 , sint32); 0x0EC sint32 Mfx\_RDiv\_u32s32\_s32( uint32 , sint32); 0x0ED sint32 Mfx\_RDiv\_s32u32\_s32( sint32 , uint32); 0x0EE uint32 Mfx\_RDiv\_s32s32\_u32( sint32 , sint32); 0x0EF uint8 Mfx\_RDiv\_s32s32\_u8( sint32 , sint32); 0x0F0 sint8 Mfx\_RDiv\_s32s32\_s8( sint32 , sint32); 0x0F1 uint16 Mfx\_RDiv\_s32s32\_u16( sint32 , sint32); 0x0F2 sint16 Mfx\_RDiv\_s32s32\_s16( sint32 , sint32); 0x0F3 sint32 Mfx\_RDiv\_s32s32\_s32( sint32 , sint32); 0x0F4 sint8 Mfx\_RDiv\_u32u32\_s8( uint32 , uint32); 0x0F5 sint16 Mfx\_RDiv\_u32u32\_s16( uint32 , uint32); 0x0F6 sint32 Mfx\_RDiv\_u32u32\_s32( uint32 , uint32); 0x0F7 sint8 Mfx\_RDiv\_s32u32\_s8( sint32 , uint32); 0x0F8 uint16 Mfx\_RDiv\_s32u32\_u16( sint32 , uint32);

**[SWS\_Mfx\_00034]**⌈

**[SWS\_Mfx\_00035]**⌈

**[SWS\_Mfx\_00037]**⌈ The result is rounded off.

**[SWS\_Mfx\_00038]** ⌈

The result after division by zero is defined by:

Here is the list of implemented functions.

tive overflow.

⌋()

⌋()

⌋()

28 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x0F9 uint8 Mfx\_RDiv\_s32u32\_u8( sint32 , uint32); 0x0FA sint16 Mfx\_RDiv\_u32s32\_s16( uint32 , sint32); 0xoFB sint8 Mfx\_RDiv\_u32s32\_s8( uint32 , sint32); 0x0FC uint16 Mfx\_RDiv\_u32s32\_u16( uint32 , sint32); 0x0FD uint8 Mfx\_RDiv\_u32s32\_u8( uint32 , sint32); 0x0FE uint16 Mfx\_RDiv\_u32u32\_u16( uint32 , uint32); 0x0FF uint8 Mfx\_RDiv\_u32u32\_u8( uint32 , uint32); 0x100 sint16 Mfx\_RDiv\_u16u16\_s16( uint16 , uint16); 0x101 uint8 Mfx\_RDiv\_u16u16\_u8( uint16 , uint16); 0x102 uint8 Mfx\_RDiv\_u16s16\_u8( uint16 , sint16); 0x103 uint8 Mfx\_RDiv\_s16u16\_u8( sint16 , uint16); 0x104 sint8 Mfx\_RDiv\_u16u16\_s8( uint16 , uint16); 0x105 sint8 Mfx\_RDiv\_u16s16\_s8( uint16 , sint16); 0x106 sint8 Mfx\_RDiv\_s16u16\_s8( sint16 , uint16); 0x107 sint8 Mfx\_RDiv\_u8u8\_s8( uint8 , uint8);

<span id="page-28-0"></span>**8.5.8 Combinations of multiplication and division rounded towards 0**

*Service Name* Mfx\_MulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>

x\_value First argument

y\_value Second argument

z\_value Third argument

*Return value* <OutType> Result of the calculation

by the third argument.

<OutType> Mfx\_MulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<Out

⌋

*Syntax*

**[SWS\_Mfx\_00039]**⌈

TypeMn> (

)

*Service ID [hex]* 0x108 to 0x121

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

⌋()

<InType1> x\_value, <InType2> y\_value, <InType3> z\_value

29 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description* These routines make a multiplication between the two arguments and a division

These routines make a multiplication between the two arguments and a division by

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value\*y\_value ≥ 0 then the function returns the maximum value of the output

\* If x\_value\*y\_value < 0 then the function returns the minimum value of the output

0x108 uint16 Mfx\_MulDiv\_s32s32s32\_u16( sint32 , sint32 , sint32); 0x109 sint16 Mfx\_MulDiv\_s32s32s32\_s16( sint32 , sint32 , sint32); 0x10A uint16 Mfx\_MulDiv\_u32u32u16\_u16( uint32 , uint32 , uint16); 0x10B sint16 Mfx\_MulDiv\_s32s32s16\_s16( sint32 , sint32 , sint16); 0x10C uint16 Mfx\_MulDiv\_s16u16s16\_u16( sint16 , uint16 , sint16); 0x10D uint16 Mfx\_MulDiv\_s16u16u16\_u16( sint16 , uint16 , uint16); 0x10E uint16 Mfx\_MulDiv\_u16u16u16\_u16( uint16 , uint16 , uint16); 0x10F sint16 Mfx\_MulDiv\_s16u16s16\_s16( sint16 , uint16 , sint16); 0x110 sint16 Mfx\_MulDiv\_s16s16u16\_s16( sint16 , sint16 , uint16); 0x111 sint16 Mfx\_MulDiv\_s16u16u16\_s16( sint16 , uint16 , uint16); 0x112 sint16 Mfx\_MulDiv\_s16s16s16\_s16( sint16 , sint16 , sint16); 0x113 uint32 Mfx\_MulDiv\_u32u32u32\_u32( uint32 , uint32 , uint32); 0x114 uint32 Mfx\_MulDiv\_u32u32s32\_u32( uint32 , uint32 , sint32); 0x115 uint32 Mfx\_MulDiv\_u32s32u32\_u32( uint32 , sint32 , uint32); 0x116 uint32 Mfx\_MulDiv\_u32s32s32\_u32( uint32 , sint32 , sint32); 0x117 sint32 Mfx\_MulDiv\_s32s32u32\_s32( sint32 , sint32 , uint32); 0x118 sint32 Mfx\_MulDiv\_s32u32s32\_s32( sint32 , uint32 , sint32); 0x119 sint32 Mfx\_MulDiv\_s32u32u32\_s32( sint32 , uint32 , uint32); 0x11A sint32 Mfx\_MulDiv\_s32s32s32\_s32( sint32 , sint32 , sint32); 0x11B uint16 Mfx\_MulDiv\_u32u32u32\_u16( uint32 , uint32 , uint32); 0x11C uint16 Mfx\_MulDiv\_u16s16s16\_u16( uint16 , sint16 , sint16); 0x11D uint16 Mfx\_MulDiv\_u16s16u16\_u16( uint16 , sint16 , uint16); 0x11E sint16 Mfx\_MulDiv\_u16s16s16\_s16( uint16 , sint16 , sint16); 0x11F sint16 Mfx\_MulDiv\_u16s16u16\_s16( uint16 , sint16 , uint16);

**[SWS\_Mfx\_00040]**⌈

the third argument:

**[SWS\_Mfx\_00041]**⌈

**[SWS\_Mfx\_00042]**⌈

**[SWS\_Mfx\_00044]**⌈

**[SWS\_Mfx\_00045]** ⌈

The result is rounded towards 0.

Here is the list of implemented functions.

*Function ID[hex] Function prototype : Div*

tive overflow.

⌋()

⌋()

type

type ⌋()

⌋()

Return-value = x\_value \* y\_value / z\_value

The result after division by zero is defined by:

30 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x120 sint32 Mfx\_MulDiv\_u32s32s32\_s32( uint32 , sint32 , sint32); 0x121 sint32 Mfx\_MulDiv\_u32s32u32\_s32( uint32 , sint32 , uint32);

Note : The redundancy due to commutativity will be reduced in the next version

*Service Name* Mfx\_RMulDiv\_<InTypeMn1><InTypeMn2><InTypeMn3>\_<OutTypeMn>

x\_value First argument

y\_value Second argument

z\_value Third argument

*Return value* <OutType> Result of the calculation

by the third argument.

Return-value = x\_value \* y\_value / z\_value

<OutType> Mfx\_RMulDiv\_<InTypeMn1><InTypeMn2><InType

<span id="page-30-0"></span>**8.5.9 Combinations of multiplication and division rounded off**

Mn3>\_<OutTypeMn> ( <InType1> x\_value, <InType2> y\_value, <InType3> z\_value

)

*Service ID [hex]* 0x122 to 0x13B

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

**[SWS\_Mfx\_00047]**⌈

the third argument:

**[SWS\_Mfx\_00048]**⌈

tive overflow.

⌋()

⌋()

⌋()

⌋ ( )

*Syntax*

**[SWS\_Mfx\_00046]**⌈

31 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description* These routines make a multiplication between the two arguments and a division

These routines make a multiplication between the two arguments and a division by

Return-value shall be saturated to boundary values in the event of negative or posi-

**[SWS\_Mfx\_00049]**⌈

**[SWS\_Mfx\_00051]**⌈ The result is rounded off.

**[SWS\_Mfx\_00052]** ⌈

type

type ⌋()

⌋()

⌋ ( )

**[SWS\_Mfx\_00053]**⌈

The result after division by zero is defined by:

Here is the list of implemented functions.

\* If x\_value\*y\_value ≥ 0 then the function returns the maximum value of the output

\* If x\_value\*y\_value < 0 then the function returns the minimum value of the output

0x122 uint16 Mfx\_RMulDiv\_s32s32s32\_u16( sint32 , sint32 , sint32); 0x123 sint16 Mfx\_RMulDiv\_s32s32s32\_s16( sint32 , sint32 , sint32); 0x124 uint16 Mfx\_RMulDiv\_u32u32u16\_u16( uint32 , uint32 , uint16); 0x125 sint16 Mfx\_RMulDiv\_s32s32s16\_s16( sint32 , sint32 , sint16); 0x126 uint16 Mfx\_RMulDiv\_s16u16s16\_u16( sint16 , uint16 , sint16); 0x127 uint16 Mfx\_RMulDiv\_s16u16u16\_u16( sint16 , uint16 , uint16); 0x128 uint16 Mfx\_RMulDiv\_u16u16u16\_u16( uint16 , uint16 , uint16); 0x129 sint16 Mfx\_RMulDiv\_s16u16s16\_s16( sint16 , uint16 , sint16); 0x12A sint16 Mfx\_RMulDiv\_s16s16u16\_s16( sint16 , sint16 , uint16); 0x12B sint16 Mfx\_RMulDiv\_s16u16u16\_s16( sint16 , uint16 , uint16); 0x12C sint16 Mfx\_RMulDiv\_s16s16s16\_s16( sint16 , sint16 , sint16); 0x12D uint32 Mfx\_RMulDiv\_u32u32u32\_u32( uint32 , uint32 , uint32); 0x12E uint32 Mfx\_RMulDiv\_u32u32s32\_u32( uint32 , uint32 , sint32); 0x12F uint32 Mfx\_RMulDiv\_u32s32u32\_u32( uint32 , sint32 , uint32); 0x130 uint32 Mfx\_RMulDiv\_u32s32s32\_u32( uint32 , sint32 , sint32); 0x131 sint32 Mfx\_RMulDiv\_s32s32u32\_s32( sint32 , sint32 , uint32); 0x132 sint32 Mfx\_RMulDiv\_s32u32s32\_s32( sint32 , uint32 , sint32); 0x133 sint32 Mfx\_RMulDiv\_s32u32u32\_s32( sint32 , uint32 , uint32); 0x134 sint32 Mfx\_RMulDiv\_s32s32s32\_s32( sint32 , sint32 , sint32); 0x135 uint16 Mfx\_RMulDiv\_u32u32u32\_u16( uint32 , uint32 , uint32); 0x136 uint16 Mfx\_RMulDiv\_u16s16s16\_u16( uint16 , sint16 , sint16); 0x137 uint16 Mfx\_RMulDiv\_u16s16u16\_u16( uint16 , sint16 , uint16); 0x138 sint16 Mfx\_RMulDiv\_u16s16s16\_s16( uint16 , sint16 , sint16); 0x139 sint16 Mfx\_RMulDiv\_u16s16u16\_s16( uint16 , sint16 , uint16); 0x13A sint32 Mfx\_RMulDiv\_u32s32s32\_s32( uint32 , sint32 , sint32); 0x13B sint32 Mfx\_RMulDiv\_u32s32u32\_s32( uint32 , sint32 , uint32);

*Function ID[hex] Function prototype : RDiv*

32 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Syntax* <OutType> Mfx\_MulShRight\_<InTypeMn1><InTypeMn2>\_<OutType

Note : The redundancy due to commutativity will be reduced in the next version

<span id="page-31-0"></span>**8.5.10 Combinations of multiplication and shift right**

*Service Name* Mfx\_MulShRight\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

Mn> (

)

*Service ID [hex]* 0x13C to 0x151

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

sign. ⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* Mfx.h

**[SWS\_Mfx\_00054]**⌈

**[SWS\_Mfx\_00055]**⌈

**[SWS\_Mfx\_00056]**⌈

**[SWS\_Mfx\_00057]** ⌈

tive overflow.

*Function ID[hex]*

right defined by the third argument:

Return-value = (x\_value \* y\_value) >> shift

Here is the list of implemented functions.

<InType1> x\_value, <InType2> y\_value,

x\_value First argument

y\_value Second argument

*Description* This routine makes a multiplication between the two arguments and applies a shift

This routine makes a multiplication between the two arguments and applies a shift

We precise that for the shift right of a negative number, we always keep the bit of

Return-value shall be saturated to boundary values in the event of negative or posi-

shift Third argument

*Return value* <OutType> Result of the calculation

right defined by the third argument.

uint8 shift

33 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x13C uint8 Mfx\_MulShRight\_s16s16u8\_u8( sint16 , sint16 , uint8 ); 30

*Function prototype Associated* 

*maximum shift*

0x13D sint8 Mfx\_MulShRight\_s16s16u8\_s8( sint16 , sint16 , uint8 ); 30 0x13E sint16 Mfx\_MulShRight\_s16s16u8\_s16( sint16 , sint16 , uint8 ); 30 0x13F uint16 Mfx\_MulShRight\_s16s16u8\_u16( sint16 , sint16 , uint8 ); 30 0x140 uint8 Mfx\_MulShRight\_u32s32u8\_u8( uint32 , sint32 , uint8 ); 63 0x141 sint8 Mfx\_MulShRight\_u32s32u8\_s8( uint32 , sint32 , uint8 ); 63 0x142 uint16 Mfx\_MulShRight\_u32s32u8\_u16( uint32 , sint32 , uint8 ); 63 0x143 sint16 Mfx\_MulShRight\_u32s32u8\_s16( uint32 , sint32 , uint8 ); 63 0x144 uint32 Mfx\_MulShRight\_u32s32u8\_u32( uint32 , sint32 , uint8 ); 63 0x145 sint32 Mfx\_MulShRight\_u32s32u8\_s32( uint32 , sint32 , uint8 ); 63 0x146 sint8 Mfx\_MulShRight\_s32s32u8\_s8( sint32 , sint32 , uint8 ); 62 0x147 uint8 Mfx\_MulShRight\_s32s32u8\_u8( sint32 , sint32 , uint8 ); 62 0x148 sint16 Mfx\_MulShRight\_s32s32u8\_s16( sint32 , sint32 , uint8 ); 62 0x149 uint16 Mfx\_MulShRight\_s32s32u8\_u16( sint32 , sint32 , uint8 ); 62 0x14A uint32 Mfx\_MulShRight\_s32s32u8\_u32( sint32 , sint32 , uint8 ); 62 0x14B sint32 Mfx\_MulShRight\_s32s32u8\_s32( sint32 , sint32 , uint8 ); 62 0x14C uint8 Mfx\_MulShRight\_u32u32u8\_u8( uint32 , uint32 , uint8 ); 63 0x14D sint8 Mfx\_MulShRight\_u32u32u8\_s8( uint32 , uint32 , uint8 ); 63 0x14E uint16 Mfx\_MulShRight\_u32u32u8\_u16( uint32 , uint32 , uint8 ); 63 0x14F sint16 Mfx\_MulShRight\_u32u32u8\_s16( uint32 , uint32 , uint8 ); 63 0x150 uint32 Mfx\_MulShRight\_u32u32u8\_u32( uint32 , uint32 , uint8 ); 63 0x151 sint32 Mfx\_MulShRight\_u32u32u8\_s32( uint32 , uint32 , uint8 ); 63

If you want to see an example of the use of these functions, see [8.7.1](#page-61-1) .

*Service Name* Mfx\_DivShLeft\_<InTypeMn1><InTypeMn2>u8\_<OutTypeMn>

x\_value First argument

y\_value Second argument

shift Third argument

<InType1> x\_value, <InType2> y\_value,

uint8 shift

<span id="page-33-0"></span>**8.5.11 Combinations of division and shift left**

Mn> (

)

*[hex]* 0x152 to 0x16E

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋ ( )

*Syntax*

*Service ID* 

*Parameters (in)*

**[SWS\_Mfx\_00058]**⌈

34 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<OutType> Mfx\_DivShLeft\_<InTypeMn1><InTypeMn2>u8\_<OutType

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋()

*Function ID[hex]*

*(inout)* None

*(out)* None

*Available via* Mfx.h

**[SWS\_Mfx\_00059]**⌈

**[SWS\_Mfx\_00060]**⌈

**[SWS\_Mfx\_00061]**⌈

**[SWS\_Mfx\_00062]**⌈

**[SWS\_Mfx\_00064]** ⌈

tive overflow.

*Return value* <OutType> Result of the calculation

and then makes a division by the second argument:

Return-value = (x\_value << shift) / y\_value

The result after division by zero is defined by:

Here is the list of implemented functions.

*Description* This routine applies a shift left defined by the third argument to the first argument,

This routine applies a shift left defined by the third argument to the first argument,

We precise that for the shift left of a negative number, we always keep the bit of sign.

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x\_value ≥ 0 then the function returns the maximum value of the output type \* If x\_value < 0 then the function returns the minimum value of the output type

0x152 uint8 Mfx\_DivShLeft\_u8u8u8\_u8( uint8 , uint8 , uint8 ); 7 0x153 uint8 Mfx\_DivShLeft\_u16u16u8\_u8( uint16 , uint16 , uint8 ); 15 0x154 uint16 Mfx\_DivShLeft\_u16u16u8\_u16( uint16 , uint16 , uint8 ); 15 0x155 sint16 Mfx\_DivShLeft\_s16s16u8\_s16( sint16 , sint16 , uint8 ); 15 0x156 sint16 Mfx\_DivShLeft\_s16u16u8\_s16( sint16 , uint16 , uint8 ); 15 0x157 uint16 Mfx\_DivShLeft\_u32u32u8\_u16( uint32 , uint32 , uint8 ); 31 0x158 uint32 Mfx\_DivShLeft\_u32u32u8\_u32( uint32 , uint32 , uint8 ); 31 0x159 sint32 Mfx\_DivShLeft\_s32s32u8\_s32( sint32 , sint32 , uint8 ); 31 0x15A sint32 Mfx\_DivShLeft\_s32u32u8\_s32( sint32 , uint32 , uint8 ); 31 0x15B uint8 Mfx\_DivShLeft\_u32s32u8\_u8( uint32 , sint32 , uint8 ); 31

and then makes a division by the second argument.

35 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Function prototype Associated* 

*maximum shift*

0x15C sint8 Mfx\_DivShLeft\_u32s32u8\_s8( uint32 , sint32 , uint8 ); 31 0x15D uint16 Mfx\_DivShLeft\_u32s32u8\_u16( uint32 , sint32 , uint8 ); 31 0x15E sint16 Mfx\_DivShLeft\_u32s32u8\_s16( uint32 , sint32 , uint8 ); 31 0x15F uint32 Mfx\_DivShLeft\_u32s32u8\_u32( uint32 , sint32 , uint8 ); 31 0x160 sint32 Mfx\_DivShLeft\_u32s32u8\_s32( uint32 , sint32 , uint8 ); 31 0x161 sint8 Mfx\_DivShLeft\_s32s32u8\_s8( sint32 , sint32 , uint8 ); 31 0x162 uint8 Mfx\_DivShLeft\_s32s32u8\_u8( sint32 , sint32 , uint8 ); 31 0x163 sint16 Mfx\_DivShLeft\_s32s32u8\_s16( sint32 , sint32 , uint8 ); 31 0x164 uint16 Mfx\_DivShLeft\_s32s32u8\_u16( sint32 , sint32 , uint8 ); 31 0x165 uint32 Mfx\_DivShLeft\_s32s32u8\_u32( sint32 , sint32 , uint8 ); 31 0x166 uint8 Mfx\_DivShLeft\_u32u32u8\_u8( uint32 , uint32 , uint8 ); 31 0x167 sint8 Mfx\_DivShLeft\_u32u32u8\_s8( uint32 , uint32 , uint8 ); 31 0x168 sint16 Mfx\_DivShLeft\_u32u32u8\_s16( uint32 , uint32 , uint8 ); 31 0x169 sint32 Mfx\_DivShLeft\_u32u32u8\_s32( uint32 , uint32 , uint8 ); 31 0x16A uint8 Mfx\_DivShLeft\_s32u32u8\_u8( sint32 , uint32 , uint8 ); 31 0x16B sint8 Mfx\_DivShLeft\_s32u32u8\_s8( sint32 , uint32 , uint8 ); 31 0x16C uint16 Mfx\_DivShLeft\_s32u32u8\_u16( sint32 , uint32 , uint8 ); 31 0x16D sint16 Mfx\_DivShLeft\_s32u32u8\_s16( sint32 , uint32 , uint8 ); 31 0x16E uint32 Mfx\_DivShLeft\_s32u32u8\_u32( sint32 , uint32 , uint8 ); 31

If you want to see an example of the use of these functions, see [8.7.2.](#page-61-2)

<Type> Mfx\_Mod\_<TypeMn> (

x\_value First argument

y\_value Second argument

<Type> x\_value, <Type> y\_value

*Return value* <Type> Result of the calculation

not zero.

⌋ ( )

*Syntax*

<span id="page-35-0"></span>**8.5.12 Modulo**

**[SWS\_Mfx\_00065]**⌈

*Service Name* Mfx\_Mod\_<TypeMn>

)

*Service ID [hex]* 0x16F to 0x178

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

36 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description* This routine returns the remainder of the division x\_value / y\_value if y\_value is

⌋()

⌋()

⌋()

⌋()

⌋ ()

*Syntax*

<span id="page-36-0"></span>**8.5.13 Limiting**

**[SWS\_Mfx\_00073]**⌈

*Service Name* Mfx\_Limit\_<TypeMn>

)

*Service ID [hex]* 0x179 to 0x17E

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

**[SWS\_Mfx\_00066]**⌈

**[SWS\_Mfx\_00068]**⌈

**[SWS\_Mfx\_00069]**⌈

**[SWS\_Mfx\_00070]**⌈

If y\_value is zero, the result is zero.

Here is the list of implemented functions.

In other cases, Return-value = x\_value mod y\_value

The sign of the remainder is the same than the sign of x\_value.

*Function ID[hex] Function prototype*

<Type> Mfx\_Limit\_<TypeMn> (

<Type> value, <Type> min\_value, <Type> max\_value

value input value.

value.

0x16F uint8 Mfx\_Mod\_u8( uint8 , uint8); 0x170 sint8 Mfx\_Mod\_s8( sint8 , sint8); 0x171 uint16 Mfx\_Mod\_u16( uint16 , uint16); 0x172 sint16 Mfx\_Mod\_s16( sint16 , sint16); 0x173 uint32 Mfx\_Mod\_u32( uint32 , uint32); 0x174 sint32 Mfx\_Mod\_s32( sint32 , sint32); 0x175 uint8 Mfx\_Mod\_u32u32\_u8( uint32 , uint32) 0x176 sint8 Mfx\_Mod\_s32s32\_s8( sint32 , sint32) 0x177 uint16 Mfx\_Mod\_u32u32\_u16( uint32 , uint32) 0x178 sint16 Mfx\_Mod\_s32s32\_s16( sint32 , sint32)

37 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

min\_value Lower Bound. min\_value shall not be strictly greater than max\_

max\_ Upper Bound. max\_value shall not be strictly lower than min\_

value value.

*Return value* <Type> Result of the calculation

Return-value = min\_value if value < min\_value

Return-value = max\_value if value > max\_value

Return-value = value in the other cases

Here is the list of implemented functions.

*Service Name* Mfx\_Minmax\_<TypeMn>

)

*Service ID [hex]* 0x17F to 0x184

*Sync/Async* Synchronous

*Function ID[hex] Function prototype*

<span id="page-37-0"></span>**8.5.14 Limitations with only one value for minimum and maximum**

<Type> Mfx\_Minmax\_<TypeMn> (

<Type> minmax\_value

<Type> value,

0x179 uint8 Mfx\_Limit\_u8( uint8 , uint8, uint8); 0x17A sint8 Mfx\_Limit\_s8( sint8 , sint8, sint8); 0x17B uint16 Mfx\_Limit\_u16( uint16 , uint16, uint16); 0x17C sint16 Mfx\_Limit\_s16( sint16 , sint16, sint16); 0x17D uint32 Mfx\_Limit\_u32( uint32 , uint32, uint32); 0x17E sint32 Mfx\_Limit\_s32( sint32 , sint32, sint32);

*Description* This routine limits the input value between Lower Bound and Upper Bound.

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

**[SWS\_Mfx\_00074]**⌈

**[SWS\_Mfx\_00075]**⌈

**[SWS\_Mfx\_00076]**⌈

**[SWS\_Mfx\_00079]**⌈

**[SWS\_Mfx\_00082]**⌈

⌋()

⌋()

⌋()

⌋()

⌋ ()

*Syntax*

38 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Reentrancy* Reentrant

value First argument

*Return value* <Type> Result of the calculation

minmax\_value if minmax\_value ≥ 0 and value > minmax\_value

minmax\_value if minmax\_value < 0 and value < minmax\_value

*Function ID[hex] Function prototype*

0x17F uint8 Mfx\_Minmax\_u8( uint8 , uint8); 0x180 sint8 Mfx\_Minmax\_s8( sint8 , sint8); 0x181 uint16 Mfx\_Minmax\_u16( uint16 , uint16); 0x182 sint16 Mfx\_Minmax\_s16( sint16 , sint16); 0x183 uint32 Mfx\_Minmax\_u32( uint32 , uint32); 0x184 sint32 Mfx\_Minmax\_s32( sint32 , sint32);

of the minmax\_value.

minmax\_value Second argument

*Description* The routine limits a value to a minimum or a maximum that depends on the sign

*Parameters (in)*

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

The result value is : **[SWS\_Mfx\_00083]**⌈

**[SWS\_Mfx\_00084]**⌈

**[SWS\_Mfx\_00085]**⌈ value in the other cases

**[SWS\_Mfx\_00086]** ⌈

Here is the list of implemented functions.

<span id="page-38-0"></span>**8.5.15 Minimum and maximum**

**[SWS\_Mfx\_00090]**⌈

⌋()

⌋()

⌋()

⌋()

⌋ ( )

39 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Service Name* Mfx\_Min\_<TypeMn>

*Service ID [hex]* 0x185 to 0x18A

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value if x\_value < y\_value

Return-value = y\_value in the other case

*Service Name* Mfx\_Max\_<TypeMn>

*Service ID [hex]* 0x18B to 0x190

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

)

**[SWS\_Mfx\_00091]**⌈

**[SWS\_Mfx\_00092]**⌈

**[SWS\_Mfx\_00093]**⌈

)

<Type> Mfx\_Min\_<TypeMn> (

x\_value First argument

*Return value* <Type> Result of the calculation

*Description* This routine returns the minimum between two values.

y\_value Second argument

<Type> x\_value, <Type> y\_value

*Syntax*

*Parameters (in)*

⌋()

⌋()

⌋()

*Syntax*

*Parameters (in)*

40 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<Type> Mfx\_Max\_<TypeMn> (

x\_value First argument

y\_value Second argument

<Type> x\_value, <Type> y\_value

*Parameters (out)* None

*Available via* Mfx.h

Return-value = x\_value if x\_value > y\_value

Return-value = y\_value in the other case

Here is the list of implemented functions.

**<sup>n</sup> Scaled Integer Math Functions**

"C" is the result, "c" is the parameter for its radix.

case letters will be used for radix.

**[SWS\_Mfx\_00094]**⌈

**[SWS\_Mfx\_00095]**⌈

**[SWS\_Mfx\_00096]** ⌈

⌋()

⌋()

⌋()

⌋ ()

<span id="page-40-0"></span>**8.6 2**

names.

For example :

*Return value* <Type> Result of the calculation

*Description* This routine returns the maximum between two values.

41 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

For all the following functions, upper case letters will be used for operands, and lower

"x" is the operand, "a" is the parameter that represents its radix,

*Function ID[hex] Function prototype*

0x185 uint8 Mfx\_Min\_u8( uint8 , uint8); 0x186 sint8 Mfx\_Min\_s8( sint8 , sint8); 0x187 uint16 Mfx\_Min\_u16( uint16 , uint16); 0x188 sint16 Mfx\_Min\_s16( sint16 , sint16); 0x189 uint32 Mfx\_Min\_u32( uint32 , uint32); 0x18A sint32 Mfx\_Min\_s32( sint32 , sint32); 0x18B uint8 Mfx\_Max\_u8( uint8 , uint8); 0x18C sint8 Mfx\_Max\_s8( sint8 , sint8); 0x18D uint16 Mfx\_Max\_u16( uint16 , uint16); 0x18E sint16 Mfx\_Max\_s16( sint16 , sint16); 0x18F uint32 Mfx\_Max\_u32( uint32 , uint32); 0x190 sint32 Mfx\_Max\_s32( sint32 , sint32);

A Radix will always be a signed integer on 16 bits (sint16). For that reason, the mnemonic will not appear in the name of the functions in order to have shorter

For all operations, the valid range is given for information. Indeed, operations with parameters outside of the valid range will be saturated within the range of the output

<OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

Radix point position of the fixed point operand. Must be a constant

Radix point position of the fixed point result. Must be a constant ex-

x Integer value of the fixed-point operand.

*Description* The routine converts a scaled 16-bit integer to a scaled 8-bit integer.

pression. Valid range: -15 <= (c - a) <= 7

expression.

Type> =2^(c-a) \* x

type. It can help for optimization purpose.

**8.6.1.1 16-Bit to 8-Bit 2<sup>n</sup> Scaled Integer Conversion** 

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

)

a

c

*Service ID [hex]* 0x191 to 0x192

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00101]**⌈

**[SWS\_Mfx\_00102]**⌈

tive overflow.

by C = 2^(c-a) \* x.

<span id="page-41-0"></span>**8.6.1 Conversion**

**[SWS\_Mfx\_00100]**⌈

*Syntax*

42 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value shall be saturated to boundary values in the event of negative or posi-

The function returns the integer value of the fixed point conversion (C), determined

If it is necessary to round the result of this equation, it is rounded toward zero.

<OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

0x191 uint8 Mfx\_ConvertP2\_u16\_u8(uint16 x, sint16 a, sint16 c) 0x192 sint8 Mfx\_ConvertP2\_s16\_s8(sint16 x, sint16 a, sint16 c)

Radix point position of the fixed point operand. Must be a constant

Radix point position of the fixed point result. Must be a constant ex-

x Integer value of the fixed-point operand.

*Description* The routine converts a scaled 8-bit integer to a scaled 16-bit integer.

pression. Valid range: -7 <= (c - a) <= 15

expression.

Type> =2^(c-a) \* x

**[SWS\_Mfx\_00103]**⌈

**[SWS\_Mfx\_00104]**⌈

**[SWS\_Mfx\_00106]**⌈

Here is the list of implemented functions.

**8.6.1.2 8-Bit to 16-Bit 2<sup>n</sup> Scaled Integer Conversion**

*Function ID[hex] Function prototype*

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

)

a

c

*Service ID [hex]* 0x193 to 0x194

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00107]**⌈

by C = 2^(c-a) \* x.

⌋()

⌋ **()**

*Syntax*

43 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

The function returns the integer value of the fixed point conversion (C), determined

⌋()

⌋()

⌋()

⌋ ()

*Syntax*

**[SWS\_Mfx\_00108]**⌈

**[SWS\_Mfx\_00109]**⌈

**[SWS\_Mfx\_00110]** ⌈

**[SWS\_Mfx\_00112]**⌈

Here is the list of implemented functions.

**8.6.1.3 32-Bit to 16-Bit 2<sup>n</sup> Scaled Integer Conversion**

*Function ID[hex] Function prototype*

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

)

a

c

*Service ID [hex]* 0x195 to 0x196

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* <Out

tive overflow.

44 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description* The routine converts a scaled 32-bit integer to a scaled 16-bit integer.

pression. Valid range: -31 <= (c - a) <= 15

Return-value shall be saturated to boundary values in the event of negative or posi-

<OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

0x193 uint16 Mfx\_ConvertP2\_u8\_u16(uint8 x, sint16 a, sint16 c) 0x194 sint16 Mfx\_ConvertP2\_s8\_s16 (sint8 x, sint16 a, sint16 c)

Radix point position of the fixed point operand. Must be a constant

Radix point position of the fixed point result. Must be a constant ex-

x Integer value of the fixed-point operand.

expression.

Type> =2^(c-a) \* x

If it is necessary to round the result of this equation, it is rounded toward zero.

*Available via* Mfx.h

**[SWS\_Mfx\_00113]**⌈

**[SWS\_Mfx\_00114]**⌈

**[SWS\_Mfx\_00115]**⌈

**[SWS\_Mfx\_00116]** ⌈

**[SWS\_Mfx\_00118]**⌈

Here is the list of implemented functions.

**8.6.1.4 16-Bit to 32-Bit 2<sup>n</sup> Scaled Integer Conversion**

*Function ID[hex] Function prototype*

*Service Name* Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn>

<InType> x, sint16 a, sint16 c

)

a

c

*Service ID [hex]* 0x197 to 0x198

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*(inout)* None

tive overflow.

by C = 2^(c-a) \* x.

⌋()

⌋()

⌋()

⌋()

⌋ ()

*Syntax*

45 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

pression. Valid range: -15 <= (c - a) <= 31

Radix point position of the fixed point operand. Must be a constant

Radix point position of the fixed point result. Must be a constant ex-

x Integer value of the fixed-point operand.

expression.

<OutType> Mfx\_ConvertP2\_<InTypeMn>\_<OutTypeMn> (

0x195 uint16 Mfx\_ConvertP2\_u32\_u16 (uint32 x, sint16 a, sint16 c) 0x196 sint16 Mfx\_ConvertP2\_s32\_s16 (sint32 x, sint16 a, sint16 c)

The function returns the integer value of the fixed point conversion (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋ **()**

*Syntax*

*Service ID* 

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00119]**⌈

**[SWS\_Mfx\_00120]**⌈

**[SWS\_Mfx\_00121]**⌈

**[SWS\_Mfx\_00122]** ⌈

<span id="page-45-0"></span>**8.6.2 Multiplication**

**[SWS\_Mfx\_00124]**⌈

Here is the list of implemented functions.

**8.6.2.1 16-Bit Multiplication of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

)

*[hex]* 0x199 to 0x19E

*Service Name* Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Function ID[hex] Function prototype*

tive overflow.

by C = 2^(c-a) \* x.

Type> =2^(c-a) \* x

*Description* The routine converts a scaled 16-bit integer to a scaled 32-bit integer.

The function returns the integer value of the fixed point conversion (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

0x197 uint32 Mfx\_ConvertP2\_u16\_u32(uint16 x, sint16 a, sint16 c) 0x198 sint32 Mfx\_ConvertP2\_s16\_s32(sint16 x, sint16 a, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

46 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<OutType> Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant ex-

*Sync/Async* Synchronous

a

b

c

ters.

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

pression. Valid range: -31 <= (c - b - a) <= 15

*Description* The routine multiplies two 16-bit integers with scaling factors set by input parame-

The function returns the integer value of the fixed point multiplication (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

expression.

Type> = 2^(c-b-a) \* [x \* y]

constant expression.

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00125]**⌈

**[SWS\_Mfx\_00126]**⌈

**[SWS\_Mfx\_00127]**⌈

**[SWS\_Mfx\_00128]** ⌈

Here is the list of implemented functions.

tive overflow.

by C = 2^(c-b-a) \* [x \* y].

47 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

48 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description* The routine multiplies two 32-bit integers with scaling factors set by input parame-

pression. Valid range: -63 <= (c - b - a) <= 31

⌋ ()

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00130]**⌈

**8.6.2.2 32-Bit Multiplication of 2<sup>n</sup> Scaled Integer**

*Function ID[hex] Function prototype*

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

)

a

b

c

ters.

*[hex]* 0x19F to 0x1A4

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

expression.

Type> = 2^(c-b-a) \* [x \* y]

constant expression.

<OutType> Mfx\_MulP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

0x199 uint16 Mfx\_MulP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x19A uint16 Mfx\_MulP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x19B uint16 Mfx\_MulP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x19C sint16 Mfx\_MulP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x19D sint16 Mfx\_MulP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x19E sint16 Mfx\_MulP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant ex-

The function returns the integer value of the fixed point multiplication (C), determined

Return-value shall be saturated to boundary values in the event of negative or posi-

0x19F uint32 Mfx\_MulP2\_u32u32\_u32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x1A0 uint32 Mfx\_MulP2\_u32s32\_u32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x1A1 uint32 Mfx\_MulP2\_s32s32\_u32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x1A2 sint32 Mfx\_MulP2\_u32u32\_s32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x1A3 sint32 Mfx\_MulP2\_u32s32\_s32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x1A4 sint32 Mfx\_MulP2\_s32s32\_s32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

**[SWS\_Mfx\_00131]**⌈

**[SWS\_Mfx\_00132]**⌈

**[SWS\_Mfx\_00133]**⌈

**[SWS\_Mfx\_00134]** ⌈

Here is the list of implemented functions.

**8.6.3.1 16-Bit Division of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

)

a

*[hex]* 0x1A5 to 0x1AC

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Function ID[hex] Function prototype*

tive overflow.

⌋()

⌋()

⌋()

⌋ **()**

*Syntax*

*Service ID* 

*Parameters (in)*

<span id="page-48-0"></span>**8.6.3 Division**

**[SWS\_Mfx\_00136]**⌈

by C = 2^(c-b-a) \* [x \* y].

49 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Radix point position of the first fixed point operand. Must be a constant

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

expression.

<OutType> Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant ex-

pression. Valid range: -15 <= (c + b - a) <= 31

*Description* The routine divides two 16-bit integers with scaling factors set by input parame-

The function returns the integer value of the fixed point quotient (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x ≥ 0 then the function returns the maximum value of the output type \* If x < 0 then the function returns the minimum value of the output type

If it is necessary to round the result of this equation, it is rounded toward zero.

b

c

ters.

If the divisor, y, is zero, the result is defined by:

Here is the list of implemented functions.

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00137]**⌈

C = [2^(c+b-a) \* x] / y.

**[SWS\_Mfx\_00138]**⌈

**[SWS\_Mfx\_00139]**⌈

**[SWS\_Mfx\_00141]**⌈

**[SWS\_Mfx\_00142]** ⌈

tive overflow**.**

constant expression.

Type> = [2^(c+b-a) \* x] / y

50 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

51 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description* The routine divides two 32-bit integers with scaling factors set by input parame-

pression. Valid range: -31 <= (c + b - a) <= 63

⌋ **()**

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00144]**⌈

**8.6.3.2 32-Bit Division of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

)

a

b

c

ters.

*[hex]* 0x1AD to 0x1B4

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Function ID[hex] Function prototype*

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

expression.

Type> = [2^(c+b-a) \* x] / y

constant expression.

<OutType> Mfx\_DivP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

0x1A5 uint16 Mfx\_DivP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1A6 uint16 Mfx\_DivP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1A7 uint16 Mfx\_DivP2\_s16u16\_u16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1A8 uint16 Mfx\_DivP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1A9 sint16 Mfx\_DivP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1AA sint16 Mfx\_DivP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1AB sint16 Mfx\_DivP2\_s16u16\_s16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1AC sint16 Mfx\_DivP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant ex-

⌋()

⌋()

⌋()

⌋()

⌋()

⌋ ()

*Syntax*

<span id="page-51-0"></span>**8.6.4 Addition**

**[SWS\_Mfx\_00152]**⌈

**[SWS\_Mfx\_00145]**⌈

C = [2^(c+b-a) \* x] / y.

**[SWS\_Mfx\_00146]**⌈

**[SWS\_Mfx\_00147]**⌈

**[SWS\_Mfx\_00149]**⌈

**[SWS\_Mfx\_00150]** ⌈

If the divisor, y, is zero, the result is defined by:

Here is the list of implemented functions.

*Function ID[hex] Function prototype*

**8.6.4.1 16-Bit Addition of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Service Name* Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

tive overflow.

52 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<OutType> Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

The function returns the integer value of the fixed point quotient (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

\* If x ≥ 0 then the function returns the maximum value of the output type \* If x < 0 then the function returns the minimum value of the output type

If it is necessary to round the result of this equation, it is rounded toward zero.

0x1AD uint32 Mfx\_DivP2\_u32u32\_u32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x1AE uint32 Mfx\_DivP2\_u32s32\_u32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x1AF uint32 Mfx\_DivP2\_s32u32\_u32(sint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x1B0 uint32 Mfx\_DivP2\_s32s32\_u32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x1B1 sint32 Mfx\_DivP2\_u32u32\_s32(uint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x1B2 sint32 Mfx\_DivP2\_u32s32\_s32(uint32 x, sint32 y, sint16 a, sint16 b, sint16 c) 0x1B3 sint32 Mfx\_DivP2\_s32u32\_s32(sint32 x, uint32 y, sint16 a, sint16 b, sint16 c) 0x1B4 sint32 Mfx\_DivP2\_s32s32\_s32(sint32 x, sint32 y, sint16 a, sint16 b, sint16 c)

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 <= |a - b| <= 15 (c - b) <= 15, (a - c) <= 15, a >= b (c

a >= b: 2^(c-a) \* [x + (y \* 2^(a-b))],

)

*[hex]* 0x1B5 to 0x1BA

a

b

c

Type>

a ≥ b: C = 2^(c-a) \* [x + (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) + y].

Here is the list of implemented functions.

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

- a) <= 15, (b - c) <= 15, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) + y]

*Description* The routine adds two 16-bit integers with scaling factors set by input parameters.

The function returns the integer value of the fixed point sum (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

expression.

constant expression.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00153]**⌈

**[SWS\_Mfx\_00154]**⌈

**[SWS\_Mfx\_00155]**⌈

**[SWS\_Mfx\_00156]** ⌈

tive overflow.

*(in)*

53 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

54 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

*Description* The routine adds two 32-bit integers with scaling factors set by input parameters.

⌋ ()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

*(in)*

**[SWS\_Mfx\_00158]**⌈

)

*[hex]* 0x1BB to 0x1C0

a

b

c

Type>

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**8.6.4.2 32-Bit Addition of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Service Name* Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Function ID[hex] Function prototype*

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

- a) <= 31, (b - c) <= 31, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) + y]

expression.

constant expression.

<OutType> Mfx\_AddP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

0x1B5 uint16 Mfx\_AddP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1B6 uint16 Mfx\_AddP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1B7 uint16 Mfx\_AddP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1B8 sint16 Mfx\_AddP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1B9 sint16 Mfx\_AddP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1BA sint16 Mfx\_AddP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 <= |a - b| <= 31 (c - b) <= 31, (a - c) <= 31, a >= b (c

a >= b: 2^(c-a) \* [x + (y \* 2^(a-b))],

The function returns the integer value of the fixed point sum (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

0x1BB uint32 Mfx\_AddP2\_u32u32\_u32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x1BC uint32 Mfx\_AddP2\_u32s32\_u32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x1BD uint32 Mfx\_AddP2\_s32s32\_u32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x1BE sint32 Mfx\_AddP2\_u32u32\_s32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x1BF sint32 Mfx\_AddP2\_u32s32\_s32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x1C0 sint32 Mfx\_AddP2\_s32s32\_s32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c)

If it is necessary to round the result of this equation, it is rounded toward zero.

**[SWS\_Mfx\_00159]**⌈

**[SWS\_Mfx\_00160]**⌈

**[SWS\_Mfx\_00161]**⌈

**[SWS\_Mfx\_00162]** ⌈

<span id="page-54-0"></span>**8.6.5 Subtraction**

**[SWS\_Mfx\_00164]**⌈

)

*[hex]* 0x1C1 to 0x1C8

a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

tive overflow.

⌋()

⌋()

⌋()

⌋ ()

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

a ≥ b: C = 2^(c-a) \* [x + (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) + y]

Here is the list of implemented functions.

**8.6.5.1 16-Bit Subtraction of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Service Name* Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

*Function ID[hex] Function prototype*

55 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Radix point position of the first fixed point operand. Must be a constant

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

expression.

<OutType> Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 <= |a - b| <= 15 (c - b) <= 15, (a - c) <= 15, a >= b (c

a >= b: 2^(c-a) \* [x - (y \* 2^(a-b))]

b

c

Type>

ters.

a ≥ b: C = 2^(c-a) \* [x - (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) - y]

Here is the list of implemented functions.

*Function ID[hex] Function prototype*

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋ ( )

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00165]**⌈

**[SWS\_Mfx\_00166]**⌈

**[SWS\_Mfx\_00167]**⌈

**[SWS\_Mfx\_00168]** ⌈

tive overflow.

constant expression.

- a) <= 15, (b - c) <= 15, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) - y]

*Description* The routine subtracts two 16-bit integers with scaling factors set by input parame-

The function returns the integer value of the fixed point difference (C), determined by

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

56 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

0x1C1 uint16 Mfx\_SubP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1C2 uint16 Mfx\_SubP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1C3 uint16 Mfx\_SubP2\_s16u16\_u16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1C4 uint16 Mfx\_SubP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1C5 sint16 Mfx\_SubP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1C6 sint16 Mfx\_SubP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1C7 sint16 Mfx\_SubP2\_s16u16\_s16(sint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1C8 sint16 Mfx\_SubP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

**8.6.5.2 32-Bit Subtraction of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Service Name* Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

- a) <= 31, (b - c) <= 31, a < b

a < b: 2^(c-b) \* [(x \* 2^(b-a)) - y]

*Description* The routine subtracts two 32-bit integers with scaling factors set by input parame-

The function returns the integer value of the fixed point difference (C), determined by

expression.

constant expression.

<OutType> Mfx\_SubP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 <= |a - b| <= 31 (c - b) <= 31, (a - c) <= 31, a >= b (c

a >= b: 2^(c-a) \* [x - (y \* 2^(a-b))]

**[SWS\_Mfx\_00170]**⌈

)

*[hex]* 0x1C9 to 0x1D0

a

b

c

Type>

ters.

a ≥ b: C = 2^(c-a) \* [x - (y \* 2^(a-b))], a < b: C = 2^(c-b) \* [(x \* 2^(b-a)) - y].

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00171]**⌈

**[SWS\_Mfx\_00172]**⌈

*(in)*

57 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Return-value shall be saturated to boundary values in the event of negative or posi-

tive overflow.

**[SWS\_Mfx\_00173]**⌈

**[SWS\_Mfx\_00174]** ⌈

**[SWS\_Mfx\_00176]**⌈

)

*[hex]* 0x1D1 to 0x1D6

a

b

c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Here is the list of implemented functions.

*Function ID[hex] Function prototype*

<span id="page-57-0"></span>**8.6.6 Absolute Difference of 2<sup>n</sup> Scaled Integer**

<InType1> x, <InType2> y, sint16 a, sint16 b, sint16 c

*Service Name* Mfx\_AbsDiffP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn>

x Integer value of the fixed point operand.

y Integer value of the fixed point operand.

- a) <= 15, (b - c) <= 15, a < b

expression.

constant expression.

<OutType> Mfx\_AbsDiffP2\_<InTypeMn1><InTypeMn2>\_<OutTypeMn> (

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the second fixed point operand. Must be a

Radix point position of the fixed point result. Must be a constant expression. Valid range: 0 <= |a - b| <= 15 (c - b) <= 15, (a - c) <= 15, a >= b (c

⌋()

⌋()

⌋ ()

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

58 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

If it is necessary to round the result of this equation, it is rounded toward zero.

0x1C9 uint32 Mfx\_SubP2\_u32u32\_u32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x1CA uint32 Mfx\_SubP2\_u32s32\_u32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x1CB uint32 Mfx\_SubP2\_s32u32\_u32(sint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x1CC uint32 Mfx\_SubP2\_s32s32\_u32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x1CD sint32 Mfx\_SubP2\_u32u32\_s32(uint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x1CE sint32 Mfx\_SubP2\_u32s32\_s32(uint32 x, sint32 y, sint32 a, sint32 b, sint32 c) 0x1CF sint32 Mfx\_SubP2\_s32u32\_s32(sint32 x, uint32 y, sint32 a, sint32 b, sint32 c) 0x1D0 sint32 Mfx\_SubP2\_s32s32\_s32(sint32 x, sint32 y, sint32 a, sint32 b, sint32 c)

a >= b: 2^(c-a) \* |x - (y \* 2^(a-b))|

a < b: 2^(c-b) \* |(x \* 2^(b-a)) - y|

scaling factors set by input parameters.

*Description* The routine subtracts and takes the absolute value of two 16-bit integers with

The function returns the integer value of the fixed point absolute difference (C), de-

Return-value shall be saturated to boundary values in the event of negative or posi-

*Function prototype*

If it is necessary to round the result of this equation, it is rounded toward zero.

0x1D1 uint16 Mfx\_AbsDiffP2\_u16u16\_u16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1D2 uint16 Mfx\_AbsDiffP2\_u16s16\_u16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1D3 uint16 Mfx\_AbsDiffP2\_s16s16\_u16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1D4 sint16 Mfx\_AbsDiffP2\_u16u16\_s16(uint16 x, uint16 y, sint16 a, sint16 b, sint16 c) 0x1D5 sint16 Mfx\_AbsDiffP2\_u16s16\_s16(uint16 x, sint16 y, sint16 a, sint16 b, sint16 c) 0x1D6 sint16 Mfx\_AbsDiffP2\_s16s16\_s16(sint16 x, sint16 y, sint16 a, sint16 b, sint16 c)

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋ ()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00177]**⌈

**[SWS\_Mfx\_00178]**⌈

**[SWS\_Mfx\_00179]**⌈

**[SWS\_Mfx\_00180]** ⌈

*Function ID[hex]*

<span id="page-58-0"></span>**8.6.7 Absolute Value**

**[SWS\_Mfx\_00182]**⌈

tive overflow.

termined by

Type>

a ≥ b: C = 2^(c-a) \* |x - (y \* 2^(a-b))|, a < b: C = 2^(c-b) \* |(x \* 2^(b-a)) - y|.

Here is the list of implemented functions.

**8.6.7.1 16-Bit Absolute Value of 2<sup>n</sup> Scaled Integer**

*Syntax* <OutType> Mfx\_AbsP2\_s16\_<OutTypeMn> (

*Service Name* Mfx\_AbsP2\_s16\_<OutTypeMn>

59 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the fixed point result. Must be a constant ex-

<InType1> x, sint16 a, sint16 c

x Integer value of the fixed point operand.

pression. Valid range: -15 <= (c - a) <= 15

*Description* The routine takes the absolute value of a 16-bit integer with scaling factors set by

The function returns the integer value of the fixed point absolute value (C), deter-

Return-value shall be saturated to boundary values in the event of negative or posi-

If it is necessary to round the result of this equation, it is rounded toward zero.

expression.

Type> 2^(c-a) \* |x|

input parameters.

)

a

c

*Service ID [hex]* 0x1D7 to 0x1D8

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00183]**⌈

**[SWS\_Mfx\_00184]**⌈

**[SWS\_Mfx\_00185]**⌈

**[SWS\_Mfx\_00186]** ⌈

Here is the list of implemented functions.

tive overflow.

mined by C = 2^(c-a) \* |x|.

60 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

⌋*()*

⌋*()*

0x1D7 uint16 Mfx\_AbsP2\_s16\_u16(sint16 x, sint16 a, sint16 c) 0x1D8 sint16 Mfx\_AbsP2\_s16\_s16(sint16 x, sint16 a, sint16 c)

61 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

The function returns the integer value of the fixed point absolute value (C), deter-

⌋ ()

*Syntax*

**[SWS\_Mfx\_00188]**⌈

**8.6.7.2 32-Bit Absolute Value of 2n Scaled Integer**

*Function ID[hex] Function prototype*

<InType1> x, sint16 a, sint16 c

<OutType> Mfx\_AbsP2\_s32\_<OutTypeMn> (

x Integer value of the fixed point operand.

pression. Valid range: -31 <= (c - a) <= 31

*Description* The routine takes the absolute value of a 32-bit integer with scaling factors set by

expression.

Type> 2^(c-a) \* |x|

input parameters.

Radix point position of the first fixed point operand. Must be a constant

Radix point position of the fixed point result. Must be a constant ex-

*Service Name* Mfx\_AbsP2\_s32\_<OutTypeMn>

)

a

c

*Service ID [hex]* 0x1D9 to 0x1DA

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* <Out

*Available via* Mfx.h

**[SWS\_Mfx\_00189]**⌈

**[SWS\_Mfx\_00190]**⌈

mined by C = 2^(c-a) \* |x|.

-1

) coded with an

-1

Return-value shall be saturated to boundary values in the event of negative or posi-

The function that multiplies an argument by a factor of a given range can be inter-

0x1D9 uint32 Mfx\_AbsP2\_s32\_u32(sint32 x, sint16 a, sint16 c) 0x1DA sint32 Mfx\_AbsP2\_s32\_s32(sint32 x, sint16 a, sint16 c)

Then, the shift right we shall apply to the result of the multiplication is given by :

If it is necessary to round the result of this equation, it is rounded toward zero.

tive overflow.

**[SWS\_Mfx\_00191]**⌈

**[SWS\_Mfx\_00192]** ⌈

Here is the list of implemented functions.

<span id="page-61-0"></span>**8.7 Examples of use of functions**

<span id="page-61-1"></span>**8.7.1 Combinations of multiplication and shift right**

preted as the combination of multiplication and shift right.

If we consider the maximum of the type used to code the factor : 2n2

*Function ID[hex] Function prototype*

For example, we multiply a s8 value (argument1) by a factor of 1 (2<sup>0</sup>

Mfx\_MulShRight\_s16s16u8\_s8(argument1, factor, 8)

If we consider the factor that is a power of two : 2n1

⌋()

⌋()

⌋ ()

(n2-n1)

of 1 (2<sup>0</sup>

The result is :

u8 (Max(u8)=2<sup>8</sup>

The result is :

-1).

The physical range of the factor is [0 , 0.996]

<span id="page-61-2"></span>**8.7.2 Combinations of division and shift left**

If we consider the factor that is a power of two : 2n1

) coded with an u16 (Max(u16)=2<sup>16</sup>

The physical range of the result is [0 , 0.999985]

62 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

For example, we divide two u16 values (argument1 and argument2) to obtain a factor

-1).

In the domain of power train, the function that divides two arguments to compute a factor of a given range can be interpreted as the combination of division and shift left.

If we consider the maximum of the type used to code the result (factor) : 2n2

Then, the shift left we shall apply to the result of the division is given by : (n2-n1)

Mfx\_DivShLeft\_u16u16u8\_u16(argument1, argument2, 16)

void Mfx\_GetVersionInfo (

*Description* Returns the version information of this library.

version information of a BSW module generally contains:

Vendor specific version numbers (SRS\_BSW\_00407).

Std\_VersionInfoType\* versioninfo

*(out)* versioninfo Pointer to where to store the version information of this module. Format according [BSW00321]

⌋(SRS\_BSW\_00407, SRS\_BSW\_00003, SRS\_BSW\_00318, SRS\_BSW\_00321)The

If source code for caller and callee of Mfx\_ GetVersionInfo is available, the Mfx library should realize Mfx\_ GetVersionInfo as a macro defined in the module's header

<span id="page-62-1"></span><span id="page-62-0"></span>**8.8 Version API**

**[SWS\_Mfx\_00215]**⌈

*Service ID [hex]* 0x1DB

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* Mfx.h

**[SWS\_Mfx\_00216]** ⌈

file. ⌋ (SRS\_BSW\_00407, SRS\_BSW\_00411)

<span id="page-62-2"></span>**8.9 Call-back notifications**

*Parameters* 

*Parameters* 

Module Id Vendor Id

None.

*Syntax*

**8.8.1 Mfx\_GetVersionInfo**

*Service Name* Mfx\_GetVersionInfo

)

63 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-63-0"></span>**8.10Scheduled functions**

<span id="page-63-1"></span>**8.11 Expected Interfaces**

<span id="page-63-2"></span>**8.11.1 Mandatory Interfaces**

<span id="page-63-3"></span>**8.11.2 Optional Interfaces**

<span id="page-63-4"></span>**8.11.3 Configurable interfaces**

None.

None.

None.

None.

The MFX library does not have scheduled functions.

64 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-64-0"></span>**9 Sequence diagrams**

Not applicable.

65 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

<span id="page-65-0"></span>**10 Configuration specification**

<span id="page-65-1"></span>**10.1Published Information**

<span id="page-65-2"></span>**10.2Configuration option**

of error shall not be configurable. ⌋ (SRS\_LIBS\_00001)

lished

66 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -

**[SWS\_Mfx\_00214]** ⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the SRS General on Basic Software Modules [\[3\]](#page-7-3) shall be pub-

within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Soft-

ware Modules [\[1\].](#page-7-4) ⌋ (SRS\_BSW\_00402, SRS\_BSW\_00374, SRS\_BSW\_00379)

library implementation, e.g. for resources consumption optimization.

Additional module-specific published parameters are listed below if applicable.

**[SWS\_Mfx\_00218]** ⌈The MFX library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case

However, a library vendor is allowed to add specific configuration options concerning

<span id="page-66-0"></span>**11 Not applicable requirements**

**[SWS\_Mfx\_00222]** ⌈These requirements are not applicable to this specification.⌋ ()

67 of 67 Document ID 394: AUTOSAR\_SWS\_MFXLibrary - AUTOSAR confidential -