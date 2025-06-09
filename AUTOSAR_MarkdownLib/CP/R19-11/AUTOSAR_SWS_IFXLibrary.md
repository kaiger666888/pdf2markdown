1 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Fixed Point In-

terpolation Routines

Editorial changes

to published

Editorial changes

A new requirement

**Added:**

**Removed:**

Changed Document Status from Final

(SWS\_Ifx\_00251) has been added under Section 7.6 to provide clarity on the rounding mechanism for in-

termediate result calculation.

A requirement (SWS\_Ifx\_00250)

izable for all the scenarios.

has been removed as it is not real-

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 396

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

Added a new requirement

A note has been added in

(SWS\_Ifx\_00250) to provide info on symmetricity for interpolation ser-

SWS\_Ifx\_00016 as a suggestion to provide hardware independent solu-

clude abbreviation for (DET) Default

SWS\_Ifx\_00809 which already exist

SWS\_Ifx\_00436 & SWS\_Ifx\_00999

 Added a new statement in Section 8.5 below the formula to provide

Updated the "Requirements tracea-

 Updated Record layouts for distributed interpolation routines in

Updated SWS\_Ifx\_00001 for nam-

ing convetion under Section 5.1, File

more clarity to the users

Section 2 has been updated to in-

 Updated IFX document to support MISRA 2012 standard. (Removed

in SWS\_BSW document and

redundant statements in

SWS\_SRS document) Modified the reference to SRS\_BSW\_General (SRS\_BSW\_00437) & (SRS\_BSW\_00448) for

**Document Change History**

**Added:**

**Modified:**

**Added:**

**Modified:**

vices.

tion too.

Error tracer.

requirements.

bility" section

SWS\_Ifx\_00185

Structure

**Date Release Changed by Change Description**

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Release Management

2 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

ence in section 3.1

function parameters for

Serial numbers in Section 3.2

of SWS\_Ifx\_00186.

Corrections made for

Ifx\_IpoMap function

DPRatio calculation

Editorial changes

lation

rounding

fact'

DataPrototype

 Removed columns Element6 & Element7 in the Record Layout table

IntMap\_s16u8\_s8 function in Record Layout Table of SWS\_Ifx\_00186

Corrected array-out-of-bounds for

Rounding mechanism specified for

 Corrected the formula for integrated map interpolation and map interpo-

 Removed unwanted Ratio calculation for integrated fix-I map look up with rounding and Integrated fixmap look up without rounding and integrated map look-up without

Modified the reference to non-

existant metamodel elementCalprmElementPrototype to Parameter-

Corrected for 'DependencyOnArti-

 Removal of rounding off feature from 'MAP lookup routines'

IFX RecordLayout Blueprint refer-

The usage of const is corrected in

SWS\_Ifx\_00004, SWS\_Ifx\_00014, SWS\_Ifx\_00015, SWS\_Ifx\_00017, SWS\_Ifx\_00020, SWS\_Ifx\_00022, SWS\_Ifx\_00025, SWS\_Ifx\_00027, SWS\_Ifx\_00030, SWS\_Ifx\_00032, SWS\_Ifx\_00205 & SWS\_Ifx\_00209.

**Document Change History**

**Added:**

**Modified:**

**Modified:**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

3 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

structure pointer

Initial Release

DPSearch function optimised using

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

4 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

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

5 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

10.1 [Published Information.................................................................................](#page-69-1) 70 10.2 Configuration option [...................................................................................](#page-69-2) 70

11 Not applicable requirements [..........................................................................](#page-70-0) 71

7 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Basic Software**

**Runtime Environment (RTE)**

**Application Layer**

**Figure : Layered architecture**

**ECU Hardware**

Ifx routines specification specifies the functionality, API and the configuration of the

All routines are re-entrant and can be used by multiple applications at the same time.

AUTOSAR library dedicated to interpolation routines for fixed point values.

 Distributed data point search and interpolation Integrated data point search and interpolation

The interpolation library contains the following routines:

**A U T O S A R**

**L I B**

and below figure shows position of AUTOSAR library in layered architecture.

8 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Acronyms and abbreviations, which have a local scope and therefore are not con-

tained in the AUTOSAR glossary, must appear in a local glossary.

IpoCur Interpolation of curve used for distributed search and interpolation LkUpCur Curve look-up used for distributed search and interpolation IpoMap Interpolation of map used for distributed search and interpolation

s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_PlatformTypes s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_PlatformTypes

LkUpMap Map look-up used for distributed search and interpolation

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

Cur Curve for Interpolation DET Default Error Tracer DPSearch Data point search DPResult Data point result

Ifx Interpolation Fixed point

IntLkUpCur Integrated curve look-up

IntLkUpMap Integrated map look-up

Map Map for Interpolation

Lib Library

IntLkUpFixMap Integrated fixed map look-up

IntIpoCur Integrated interpolation of curve

IntLkUpFixCur Integrated fixed curve look-up

IntIpoFixCur Integrated interpolation of fixed curve

IntLkUpFixICur Integrated fixed interval curve look-up IntIpoMap Integrated interpolation of map

IntIpoFixMap Integrated interpolation of fixed map

IntLkUpFixIMap Integrated fixed interval map look-up

IntIpoFixICur Integrated interpolation of fixed interval curve

IntIpoFixIMap Integrated interpolation of fixed interval map

*Abbreviation /* 

*Acronym:*

9 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-4"></span>[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_MemoryMapping.pdf

[11] Specification of C Implementation Rules, AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml

[13] ISO/IEC 9899:1990 Programming Language – C

[5] Basic Software Module Description Template,

[4] Specification of ECU Configuration,

[6] Specification of Platform Types,

[7] Specification of Standard Types,

AUTOSAR\_SRS\_Libraries.pdf

[10] Software Component Template,

[12] IFX\_RecordLayout\_Blueprint,

and Measuring Systems.

<span id="page-9-2"></span>**3.2 Related standards and norms**

[9] Memory mapping mechanism,

[8] Requirement on Libraries,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-9-3"></span>[3] General Requirements on Basic Software Modules,

<span id="page-9-1"></span>**3.1 Input documents** 

10 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

[14] ASAM MCD-2MC Version 1.6 : Association for Standardisation of Automation

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

11 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

**[SWS\_Ifx\_00001]** ⌈ The Ifx module shall provide the following files:

Option 2 : <Name> can have common name of group of functions:

eg.: Ifx\_IpoMap.c, Ifx\_IntIpoMap.c, Ifx\_IpoCur.c etc.

eg.: Ifx\_Ipo.c, Ifx\_IntIpo.c, Ifx\_Lkup.c, Ifx\_IntLkup.c, etc.

2.5 Group by other methods: (individual grouping allowed)

Option 3 : <Name> can be removed so that single C file shall contain all Ifx functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

eg.:Ifx\_IpoMap.c, Ifx\_IpoCur.c, Ifx\_DPSearch.c

Option 1 : <Name> can be function name providing one C file per function,

below options and there is no restriction to follow the same.

C files, Ifx\_<name>.c used to implement the library. All C files shall be pre-

Implementation & grouping of routines with respect to C files is recommended as per

<span id="page-11-1"></span>**5.1 File structure**

fixed with 'Ifx\_'.

eg.: Ifx\_IntIpoMap\_u16u8\_u8.c etc.

2.1 Group by object family:

2.2 Group by routine family:

2.3 Group by method family:

eg.: Ifx\_IpoMap8.c, Ifx\_IpoMap16.c

2.4 Group by architecture:

eg.: Ifx.c.

options.

12 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

**Requirement Description Satisfied by**

SRS\_BSW\_00003 All software modules shall provide version and identifica-

SRS\_BSW\_00007 All Basic SW Modules written in C language shall conform to the MISRA C 2012 Standard.

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file shall provide version numbers in the header file

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software Mo-

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00374 All Basic Software Modules shall provide a readable

SRS\_BSW\_00379 All software modules shall provide a module identifier in

SRS\_BSW\_00407 Each BSW module shall provide a function to read out

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a

SRS\_BSW\_00437 Memory mapping shall provide the possibility to define

SRS\_BSW\_00448 Module SWS shall not contain requirements from Other

SRS\_LIBS\_00001 The functional behavior of each library functions shall not

SRS\_LIBS\_00002 A library shall be operational before all BSW modules

SRS\_LIBS\_00013 The error cases, resulting in the check at runtime of the

SRS\_LIBS\_00015 It shall be possible to configure the microcontroller so

module vendor identification

tation

API

startup

Modules

be configurable

and application SW-Cs

and platform independent

following data types instead of native C data types

dules shall be enumerated according specific rules

placed and organized in a standard type header file

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Ifx\_00812

the header file and in the module XML description file.

SRS\_BSW\_00402 Each module shall provide version information SWS\_Ifx\_00814

the version information of a dedicated module implemen-

naming rule for enabling/disabling the existence of the

RAM segments which are not to be initialized during

SRS\_LIBS\_00003 A library shall be operational until the shutdown SWS\_Ifx\_00801

SRS\_LIBS\_00017 Usage of macros should be avoided SWS\_Ifx\_00807 SRS\_LIBS\_00018 A library function may only call library functions SWS\_Ifx\_00808

value of input parameters, shall be listed in SWS

that the library code is shared between all callers

<span id="page-12-0"></span>**6 Requirements traceability**

tion information

13 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

AUTOSAR CP R19-11

SWS\_Ifx\_00815

SWS\_Ifx\_00809

SWS\_Ifx\_00812

SWS\_Ifx\_00813

SWS\_Ifx\_00815

SWS\_Ifx\_00815

SWS\_Ifx\_00811

SWS\_Ifx\_00814

SWS\_Ifx\_00814

SWS\_Ifx\_00815, SWS\_Ifx\_00816

SWS\_Ifx\_00816

SWS\_Ifx\_00810

SWS\_Ifx\_00999

SWS\_Ifx\_00818

SWS\_Ifx\_00800

SWS\_Ifx\_00817, SWS\_Ifx\_00819

SWS\_Ifx\_00806

<span id="page-13-0"></span>**7 Functional specification**

No error classification definition as DET call not supported by library

**[SWS\_Ifx\_00819]** ⌈ Error detection: Function should check at runtime (both in production and development code) the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the function specification. All the error cases shall be listed in SWS and the function should return a specified value (in SWS) that is not configurable. This value is dependant of the function and the error case so it is determined case by

If values passed to the routines are not valid and out of the function specification,

or a negative number of samples of an axis distribution is passed to a routine.⌋

**[SWS\_Ifx\_00817]** ⌈ The functions shall not call the DET for error notification. ⌋

**[SWS\_Ifx\_00800]** ⌈ Ifx library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or

**[SWS\_Ifx\_00801]** ⌈ Ifx library shall not require a shutdown operation phase.⌋

<span id="page-13-1"></span>**7.1 Error classification**

**[SWS\_Ifx\_00823]**⌈

<span id="page-13-2"></span>**7.2 Error detection** 

then such error are not detected.

(SRS\_LIBS\_00013)

(SRS\_LIBS\_00013)

(SRS\_LIBS\_00003)

<span id="page-13-5"></span>**7.5 Using Library API**

quired. It is a pure function call.

tor but not by the RTE generator

<span id="page-13-3"></span>**7.3 Error notification** 

E.g. If passed value > 32 for a bit-position

<span id="page-13-4"></span>**7.4 Initialization and shutdown**

EcuM, thus the library shall be ready.⌋ (SRS\_LIBS\_00002)

⌋()

case.

14 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

The statement 'Ifx.h' shall be placed by the developer or an application code genera-

Ifx API can be directly called from BSW modules or SWC. No port definition is re-

Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where

**[SWS\_Ifx\_00806]** ⌈ The Ifx library shall be implemented in a way that the code can

**[SWS\_Ifx\_00807]** ⌈ Usage of macros should be avoided. The function should be declared as function or inline function. Macro #define should not be used. ⌋

**[SWS\_Ifx\_00808]** ⌈ A library function can call other library functions because all library functions shall be re-entrant. A library function shall not call any BSW modules

**[SWS\_Ifx\_00809]** ⌈ The library, written in C programming language, should con-

**[SWS\_Ifx\_00810]** ⌈ Each AUTOSAR library Module implementation <library>\*.c

<library>\*.h shall map their code to memory sections using the AUTOSAR memory

**[SWS\_Ifx\_00811]** ⌈ Each AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the

**[SWS\_Ifx\_00812]** ⌈ All AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be compliant only with a platform. ⌋ (SRS\_BSW\_00304,

**[SWS\_Ifx\_00813]** ⌈ All AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be com-

pliant only with a platform. eg. #pragma, typeof etc.⌋ (SRS\_BSW\_00306)

be shared among callers in different memory partitions.⌋ (SRS\_LIBS\_00015)

BSW/SWC template.

they are integrated.

(SRS\_LIBS\_00017)

<span id="page-14-0"></span>**7.6 library implementation**

form to the MISRA C Standard.

⌋ (SRS\_BSW\_00007)

SRS\_BSW\_00378)

and

functions, e.g. the DET. ⌋ (SRS\_LIBS\_00018)

mapping mechanism.⌋ (SRS\_BSW\_00437)

header file Std\_Types.h.⌋ (SRS\_BSW\_00348)

Please refer to SWS\_BSW\_00115 for more details.

15 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

**[SWS\_Ifx\_00820]** ⌈ If input value is less than first distribution entry then first value of the distribution array shall be returned or used in the interpolation routines. If input

value is greater than last distribution entry then last value of the distribution array

**[SWS\_Ifx\_00821]** ⌈ Axis distribution passed to Ifx routines shall have strong mo-

**[SWS\_Ifx\_00251]** ⌈ The intermediate results during unscaling in interpolation cal-

shall be returned or used in the interpolation routines.⌋ ()

culation shall be Rounded towards zero.⌋ ()

notony sequence.⌋ ()

16 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<span id="page-16-0"></span>**8 Routine specification**

*Header file Imported Type*

used in the library routine names.

As a convention in the rest of the document:

means Type Mnemonic for Input )

(using <InType> or <OutType>).

*Name* Ifx\_DPResultU16\_Type

Index

Ratio

<span id="page-16-2"></span>**8.2 Type definitions**

*Kind* Structure

Structure definition : **[SWS\_Ifx\_00002]**⌈

*Elements*

In this chapter, all types included from the following modules are listed :

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software these types are defined in Platform\_Types.h [AUTOSAR\_SWS\_PlatformTypes]. The following mnemonic are

signed 32-Bit sint32 s32 [ -2147483648, 2147483647 ]

**Table 1: Mnemonic for Base Types**

mnemonics will be used in the name of the routines (using <InTypeMn1> that

the real type will be used in the description of the prototypes of the routines

**Size Platform Type Mnemonic Range** unsigned 8-Bit boolean NA [ TRUE, FALSE ] signed 8-Bit sint8 s8 [ -128, 127 ] signed 16-Bit sint16 s16 [ -32768, 32767 ]

unsigned 8-Bit uint8 u8 [ 0, 255 ] unsigned 16-Bit uint16 u16 [ 0, 65535 ] unsigned 32-Bit uint32 u32 [ 0, 4294967295 ]

Std\_Types.h boolean, sint8, uint8, sint16, uint16, sint32, uint32

the integer types will vary between implementations.

<span id="page-16-1"></span>**8.1 Imported types** 

17 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Type* uint16

*Type* uint16

*Comment* Data point index

*Comment* Data point ratio

Ifx\_DPResultU16\_Type structure shall not be read/write/modified by the user directly.

*Description* Structure used for data point search for index and ratio

*Available via* Ifx.h

Ratio shall have resolution of 2-16

Ratio shall be rounded towards zero

<span id="page-17-0"></span>**8.3 Comment about rounding**

Two types of rounding can be applied: Results are 'rounded off', it means:

Results are rounded towards zero. 0 <= X < 1 rounded to 0 -1 < X <= 0 rounded to 0

<span id="page-17-2"></span>**8.4.1 Target optimization** 

tine with a different signature.

 0 <= X < 0.5 rounded to 0 0.5 <= X < 1 rounded to 1 -0.5 < X <= 0 rounded to 0 -1 < X <= -0.5 rounded to -1

Only Ifx routines shall have access to this structure.

<span id="page-17-1"></span>**8.4 Comment about routines optimization** 

**[SWS\_Ifx\_00003]**⌈

**[SWS\_Ifx\_00248]**⌈

**[SWS\_Ifx\_00200]**⌈

⌋()

⌋()

⌋()

⌋()

18 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Some routines can be replaced by the combination of a limiting routine and a rou-

The routines described in this library may be realized as regular routines or inline functions. For ROM optimization purposes, it is recommended that the c routines be realized as individual source files so they may be linked in on an as-needed basis.

For example, depending on the target, two types of optimization can be done: Some routines can be replaced by another routine using integer promotion

Many routines can be omitted by exchanging 'X' and 'Y' data types. With this method, reduction in total number of routines is possible in case of Map interpolation routines.

Ifx\_IntIpoMap\_**s8u16**\_u16 With Ifx\_IntIpoMap\_**u16s8**\_u16 Note: swapped inputs need another map value order in memory, see [record layout](#page-63-0) 

This optimization of routine numbers is done based on below mentioned rules. Rule 1: Bigger data type of 'X' and 'Y' comes first . (16 Bit before 8 Bit)

<span id="page-18-0"></span>**8.4.2 Optimization for routine numbers**

Order: u32, s32, u16, s16, u8, s8

[section](#page-63-0)

Rule 2: unsigned before signed (u16 before s16)

In this case, below routine can be replaced as :

19 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

1 0

*x x x x*

0

<span id="page-19-0"></span>**8.5 Interpolation routines definitions**

where: X is the input value x0 = data point before X x1 = data point after X

There are two interpolation methods.

Data points original curve

on

Linear interpolation Lookup interpolati-

entry data point.

one array for all elements :

{ sint16 N = 5;

} Curve\_u8;

one structure for all elements :

where, number of samples = 5

 uint8 X[] ={0,10,26,36,64}; uint8 Y[] ={1,12,17,11,6};

shown below.

struct

- Linear interpolation - Lookup interpolation

y0 = value at x0 y1 = value at x1

Y

Interpolation between two given points is calculated as shown below.

*result y y y*

0 1 0 ( )

Quantization error is by design and shall not be compensated in implementation.

**Figure : Linear and lookup interpolation**

Above figure differentiates linear and lookup integration method. Linear method interpolates result considering two data points, whereas lookup interpolation returns

Data point arrays can be grouped as one array or one structure for all elements as

uint8 Curve\_u8 []={5,0,10,26,36,64,1,12,17,11,6};

20 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

AUTOSAR CP R19-11

X

Interpolation routines accepts arguments separately to support above scenarios. Routine call example is given below for array and structure grouping respectively.

In this interpolation method data point search (e.g. index and ratio) is calculated using routine Ifx\_DPSearch\_<InTypeMn> which returns result structure Ifx\_DPResultU16\_Type. It contains index and ratio information. This result can be used by curve interpolation, curve look-up interpolation, map interpolation and map

uint8 Ifx\_IntIpoCur\_u8\_u8 (15, Curve\_u8[0], &Curve\_u8[1], &Curve\_u8[6]); uint8 Ifx\_IntIpoCur\_u8\_u8 (15, Curve\_u8.N, &Curve\_u8.X, &Curve\_u8.Y);

Interpolation can be calculated in two ways as shown below: 1. Distributed data point search and interpolation 2. Integrated data point search and interpolation

<span id="page-20-0"></span>**8.5.1 Distributed data point search and interpolation**

void Ifx\_DPSearch\_<InTypeMn> ( Ifx\_DPResultU16\_Type\* dpResult,

const <InType>\* X\_array

Xin Input value

*(out)* dpResult Pointer to the result structure

N Number of samples

X axis distribution = 0 to 64 Y axis distribution = 1 to 6

Example :

look-up interpolation.

**[SWS\_Ifx\_00004]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* None

*(in)*

**8.5.1.1 Data Point Search**

*Service Name* Ifx\_DPSearch\_<InTypeMn>

)

*[hex]* 0x001 to 0x004

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<InType> Xin, <InType> N,

21 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

X\_array Pointer to the X axis distribution array

Ifx\_DPSearch\_<InTypeMn> routine searches the position of input Xin within the given distribution array X\_array, and returns index and ratio necessary for

If (X\_array[0] < Xin < X\_array[N-1]), then returned Index shall be the lowest index for

dpResult ->Ratio = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

If the input value matches with one of the distribution array values, then return the

If (Xin < X\_array[0]), then return first index of an array and ratio = 0

If (Xin > X\_array[N-1]), then return last index of an array and ratio = 0

This routine returns index and ratio through the structure of type

*Description*

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*Available via* Ifx.h

**[SWS\_Ifx\_00006]**⌈

**[SWS\_Ifx\_00008]**⌈

**[SWS\_Ifx\_00009]**⌈

**[SWS\_Ifx\_00010]**⌈

**[SWS\_Ifx\_00011]**⌈

**[SWS\_Ifx\_00013]**⌈

**[SWS\_Ifx\_00014]**⌈

*Service ID[hex]*

Ifx\_DPResultU16\_Type

dpResult ->Index = N - 1 dpResult ->Ratio = 0

The minimum value of N shall be 1

Here is the list of implemented routines.

dpResult ->Index = 0 dpResult ->Ratio = 0

which (Xin < X\_array[index + 1]).

respective index and ratio = 0. If (Xin == X\_array[index]), then dpResult ->Index = index dpResult ->Ratio = 0

dpResult ->Index = index

interpolation.

22 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

0x001 void Ifx\_DPSearch\_u8 (Ifx\_DPResultU16\_Type\*, uint8, uint8, const uint8 \*)

*Service prototype*

0x002 void Ifx\_DPSearch\_s8 (Ifx\_DPResultU16\_Type\*, sint8, sint8, const sint8 \*) 0x003 void Ifx\_DPSearch\_u16 (Ifx\_DPResultU16\_Type\*, uint16, uint16, const uint16 \* ) 0x004 void Ifx\_DPSearch\_s16 (Ifx\_DPResultU16\_Type\*, sint16, sint16, const sint16 \*)

<OutType> Ifx\_IpoCur\_<OutTypeMn> (

dpResult Data point search result

*Return value* <OutType> Result of the Interpolation

returns interpolation for curve.

const <InType>\* Val\_array

const Ifx\_DPResultU16\_Type\* dpResult,

Val\_array Pointer to the result axis distribution array

*Description* Based on searched index and ratio information, this routine calculates and

⌋()

*Syntax*

**8.5.1.2 Curve interpolation**

*Service Name* Ifx\_IpoCur\_<OutTypeMn>

)

*Service ID [hex]* 0x005 to 0x008

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00016]**⌈

index = dpResult->Index if dPResult->Ratio == 0 Result = Val\_array[index]

used to avoid 64-bit arithmetic operation.

if (Val\_array[index] <= Val\_array[index+1]) then

if (Val\_array[index] > Val\_array[index+1]) then

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

else

**Note:**

**[SWS\_Ifx\_00015]**⌈

23 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* dpResult->Ratio

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* dpResult->Ratio

In case of missing HW support the Software solution mentioned below could also be

Result = Val\_array[index] - (Val\_array[index] - Val\_array[index+1]) \* dpResult->Ratio

Do not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResultU16\_Type) contains

0x005 sint8 Ifx\_IpoCur\_s8 (const Ifx\_DPResultU16\_Type\*, const sint8 \*) 0x006 sint16 Ifx\_IpoCur\_s16 (const Ifx\_DPResultU16\_Type\*, const sint16 \*) 0x007 uint16 Ifx\_IpoCur\_u16 (const Ifx\_DPResultU16\_Type\*, const uint16 \*) 0x008 uint8 Ifx\_IpoCur\_u8 (const Ifx\_DPResultU16\_Type\*, const uint8 \*)

<OutType> Ifx\_LkUpCur\_<OutTypeMn> (

dpResult Data point search result

*Return value* <OutType> Entry point of the result array

returns entry point of the result array.

const <InType>\* Val\_array

const Ifx\_DPResultU16\_Type\* dpResult,

Val\_array Pointer to the result axis distribution array

*Description* Based on searched index and ratio information, this routine calculates and

*Routine prototype*

⌋()

⌋()

⌋()

*Syntax*

*Routine ID[hex]*

**[SWS\_Ifx\_00201]**⌈

**[SWS\_Ifx\_00017]**⌈

**8.5.1.3 Curve look-up** 

**[SWS\_Ifx\_00020]**⌈

valid data and is not used uninitialized.

Here is the list of implemented routines.

*Service Name* Ifx\_LkUpCur\_<OutTypeMn>

)

*Service ID [hex]* 0x00A to 0x00D

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* Ifx.h

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

24 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Do not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResultU16\_Type) contains

0x00A sint8 Ifx\_LkUpCur\_s8 (const Ifx\_DPResultU16\_Type\*, const sint8 \*) 0x00B sint16 Ifx\_LkUpCur\_s16 (const Ifx\_DPResultU16\_Type\*, const sint16 \*) 0x00C uint16 Ifx\_LkUpCur\_u16 (const Ifx\_DPResultU16\_Type\*, const uint16 \*) 0x00D uint8 Ifx\_LkUpCur\_u8 (const Ifx\_DPResultU16\_Type\*, const uint8 \*)

<OutType> Ifx\_IpoMap\_<OutTypeMn> (

const <InType>\* Val\_array

uint16 num\_value,

const Ifx\_DPResultU16\_Type\* dpResultX, const Ifx\_DPResultU16\_Type\* dpResultY,

dpResultX Data point search result for x axis

dpResultY Data point search result for y axis

num\_value Number of y axis points

*Return value* <OutType> Result of the Interpolation

*Routine prototype*

**[SWS\_Ifx\_00021]**⌈

**[SWS\_Ifx\_00202]**⌈

**[SWS\_Ifx\_00022]**⌈

**8.5.1.4 Map interpolation**

**[SWS\_Ifx\_00025]**⌈

⌋()

⌋()

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*Routine ID[hex]*

Result = Val\_array[dpResult->Index]

valid data and is not used uninitialized.

Here is the list of implemented routines.

*Service Name* Ifx\_IpoMap\_<OutTypeMn>

)

*[hex]* 0x010 to 0x013

*Sync/Async* Synchronous

*Reentrancy* Reentrant

25 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Val\_array Pointer to the result axis distribution array

*Description* Based on searched indices and ratios information using the relevant Ifx\_DPSearch routine, this routine calculates and returns the interpolation result for map.

Based on searched indices and ratios information using the relevant Ifx\_DPSearch

routine, this routine calculates and returns the interpolation result for map.

BaseIndex = dpResultX->Index \* num\_value + dpResultY->Index

Result = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

LowerX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

 UpperX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

> uint8 Ifx\_IpoMap\_u8 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*, uint16,

uint16 Ifx\_IpoMap\_u16 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*, uint16,

const uint8 \*)

*Available via* Ifx.h

**[SWS\_Ifx\_00026]**⌈

if (dpResultX->Ratio == 0) if (dpResultY->Ratio == 0)

if (dpResultY->Ratio == 0)

Result = Val\_array [BaseIndex]

 LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

LowerX = Val\_array[BaseIndex]

 LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

valid data and is not used uninitialized.

Here is the list of implemented routines.

UpperX = Val\_array[BaseIndex + num\_value]

 LowerY = Val\_array[BaseIndex + num\_value] UpperY = Val\_array[BaseIndex + num\_value + 1]

⌋()

else

else

else

⌋()

⌋()

**[SWS\_Ifx\_00203]**⌈

**[SWS\_Ifx\_00027]**⌈

*Routine ID[hex]*

0x010

0x011

26 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Do not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResultU16\_Type) contains

*Routine prototype*

const uint16 \*)

uint16 num\_value,

const <InType>\* Val\_array

sint8 Ifx\_IpoMap\_s8 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*, uint16, const sint8 \*)

sint16 Ifx\_IpoMap\_s16 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*, uint16, const sint16 \*)

<OutType> Ifx\_LkUpMap\_<OutTypeMn> (

const Ifx\_DPResultU16\_Type\* dpResultX, const Ifx\_DPResultU16\_Type\* dpResultY,

dpResultX Data point search result for x axis

dpResultY Data point search result for y axis

Val\_array Pointer to the result axis distribution array

*Description* Based on searched index and ratio information, this routine calculates and returns

num\_value Number of y axis points

*Return value* <OutType> Entry point of the result array

entry value of the result distribution array.

BaseIndex = dpResultX->Index \* num\_value + dpResultY->Index

0x012

0x013

**8.5.1.5 Map look-up**

*Service Name* Ifx\_LkUpMap\_<OutTypeMn>

)

*Service ID [hex]* 0x015 to 0x018

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00031]**⌈

**[SWS\_Ifx\_00033]**⌈

**[SWS\_Ifx\_00030]**⌈

⌋()

*Syntax*

27 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

if(dpResultX->Ratio < 0.5 && dpResultY->Ratio < 0.5) then

if(dpResultX->Ratio ≥ 0.5 && dpResultY->Ratio < 0.5) then

if(dpResultX->Ratio < 0.5 && dpResultY->Ratio ≥ 0.5) then

if(dpResultX->Ratio ≥ 0.5 && dpResultY->Ratio ≥ 0.5) then

Do not call this routine until you have searched the axis to ensure the search result

uint8 Ifx\_LkUpMap\_u8 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*,

const uint8 \*)

uint16 Ifx\_LkUpMap\_u16 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*,

sint8 Ifx\_LkUpMap\_s8 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*,

const sint8 \*)

<OutType> Ifx\_LkUpBaseMap\_<OutTypeMn> ( const Ifx\_DPResultU16\_Type\* dpResultX, const Ifx\_DPResultU16\_Type\* dpResultY,

sint16 Ifx\_LkUpMap\_s16 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*, uint16, const sint16 \*)

*Routine prototype*

return Val\_array [BaseIndex]

return Val\_array [BaseIndex + 1]

⌋()

⌋()

**[SWS\_Ifx\_00204]**⌈

**[SWS\_Ifx\_00032]**⌈

*Routine ID[hex]*

0x015

0x016

0x017

0x018

**[SWS\_Ifx\_00205]**⌈

⌋()

*Syntax*

return Val\_array [BaseIndex + num\_value]

return Val\_array [BaseIndex + num\_value + 1]

contains valid data and is not used uninitialized.

uint16,

 uint16, const uint16 \*)

uint16,

**8.5.1.6 Map look-up without rounding**

)

*Service ID [hex]* 0x0A5 to 0x0A8

*Service Name* Ifx\_LkUpBaseMap\_<OutTypeMn>

uint16 num\_value,

const <InType>\* Val\_array

Here is the list of implemented routines.

28 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

dpResultX Data point search result for x axis

dpResultY Data point search result for y axis

Val\_array Pointer to the result axis distribution array

*Description* Based on searched index and ratio information, this routine calculates and returns

Do not call this routine until you have searched the axis using the Ifx\_DPSearch routine. Only then it is ensured that the search result (Ifx\_DPResultU16\_Type) contains

> uint8 Ifx\_LkUpBaseMap\_u8 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*, uint16, const uint8 \*)

uint16 Ifx\_LkUpBaseMap\_u16 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*, uint16, const uint16 \*)

sint8 Ifx\_LkUpBaseMap\_s8 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*,

*Routine prototype*

num\_value Number of y axis points

*Return value* <OutType> Entry point of the result array

entry value of the result distribution array.

BaseIndex = dpResultX->Index \* num\_value + dpResultY->Index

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

*Available via* Ifx.h

**[SWS\_Ifx\_00206]**⌈

**[SWS\_Ifx\_00207]**⌈

**[SWS\_Ifx\_00208]**⌈

**[SWS\_Ifx\_00209]**⌈

*Routine ID[hex]*

0x0A5

0x0A6

0x0A7

Return Value = Val\_array [BaseIndex]

valid data and is not used uninitialized.

Here is the list of implemented routines.

29 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

uint16,

uint16,

<span id="page-29-0"></span>**8.5.2 Integrated data point search and interpolation**

ratio) and interpolation for curve, map or look-up table.

*Service Name* Ifx\_IntIpoCur\_<InTypeMn>\_<OutTypeMn>

<InType> Xin, <InType> N,

const <InType>\* X\_array, const <InType>\* Val\_array

Xin Input value

*Return value* <OutType> Result of the Interpolation

index = lowest index for which (Xin < X\_array[index + 1]).

equation.

If (X\_array[0] < Xin < X\_array[N -1]), then

N Number of samples

X\_array Pointer to the X axis distribution array

Val\_array Pointer to the result axis distribution array

*Description* This routine calculates interpolation of a curve at position Xin using below

**8.5.2.1 Integrated curve interpolation** 

)

*Service ID [hex]* 0x01A to 0x029

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00036]**⌈

0x0A8

**[SWS\_Ifx\_00035]**⌈

*Syntax*

⌋()

const sint8 \*)

sint16 Ifx\_LkUpBaseMap\_s16 ( const Ifx\_DPResultU16\_Type\*, const Ifx\_DPResultU16\_Type\*,

const sint16 \*)

In this method of interpolation, single routine does data point search (e.g. Index and

<OutType> Ifx\_IntIpoCur\_<InTypeMn>\_<OutTypeMn> (

30 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index]) Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index])\*RatioX

Input value matches with one of the distribution array value then result shall be re-

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_Ifx\_00037]**⌈

**[SWS\_Ifx\_00038]**⌈

**[SWS\_Ifx\_00039]**⌈

**[SWS\_Ifx\_00040]**⌈

**[SWS\_Ifx\_00041]**⌈

spective Y array element indicated by index.

If (Xin == X\_array[index]) then,

Result = Val\_array[index]

If (Xin < X\_array[0]) then, Result = Val\_array[0]

If (Xin > X\_array[N-1]) then, Result = Val\_array[N-1]

The minimum value of N shall be 1

**8.5.2.2 Integrated curve look-up** 

*Service Name* Ifx\_IntLkUpCur\_<InTypeMn>\_<OutTypeMn>

**[SWS\_Ifx\_00045]**⌈

Here is the list of implemented routines.

*Routine ID[hex] Routine prototype*

0x01A uint8 Ifx\_IntIpoCur\_u8\_u8 ( uint8, uint8, const uint8 \*, const uint8 \*) 0x01B uint16 Ifx\_IntIpoCur\_u8\_u16 ( uint8, uint8, const uint8 \*, const uint16 \*) 0x01C sint8 Ifx\_IntIpoCur\_u8\_s8 ( uint8, uint8, const uint8 \*, const sint8 \*) 0x01D sint16 Ifx\_IntIpoCur\_u8\_s16 ( uint8, uint8, const uint8 \*, const sint16 \*) 0x01E uint8 Ifx\_IntIpoCur\_u16\_u8 ( uint16, uint16, const uint16 \*, const uint8 \*) 0x01F uint16 Ifx\_IntIpoCur\_u16\_u16 ( uint16, uint16, const uint16 \*, const uint16 \*) 0x020 sint8 Ifx\_IntIpoCur\_u16\_s8 ( uint16, uint16, const uint16 \*, const sint8 \*) 0x021 sint16 Ifx\_IntIpoCur\_u16\_s16 ( uint16, uint16, const uint16 \*, const sint16 \*)

0x022 uint8 Ifx\_IntIpoCur\_s8\_u8 ( sint8, sint8, const sint8 \*, const uint8 \*) 0x023 uint16 Ifx\_IntIpoCur\_s8\_u16 ( sint8, sint8, const sint8 \*, const uint16 \*) 0x024 sint8 Ifx\_IntIpoCur\_s8\_s8 ( sint8, sint8, const sint8 \*, const sint8 \*) 0x025 sint16 Ifx\_IntIpoCur\_s8\_s16 ( sint8, sint8, const sint8 \*, const sint16 \*) 0x026 uint8 Ifx\_IntIpoCur\_s16\_u8 ( sint16, sint16, const sint16 \*, const uint8 \*) 0x027 uint16 Ifx\_IntIpoCur\_s16\_u16 ( sint16, sint16, const sint16 \*, const uint16 \*) 0x028 sint8 Ifx\_IntIpoCur\_s16\_s8 ( sint16, sint16, const sint16 \*, const sint8 \*) 0x029 sint16 Ifx\_IntIpoCur\_s16\_s16 ( sint16, sint16, const sint16 \*, const sint16 \*)

31 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<OutType> Ifx\_IntLkUpCur\_<InTypeMn>\_<OutTypeMn> (

<InType> Xin, <InType> N,

)

*Service ID [hex]* 0x030 to 0x03F

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00046]**⌈

**[SWS\_Ifx\_00047]**⌈

**[SWS\_Ifx\_00048]**⌈

**[SWS\_Ifx\_00049]**⌈

Result = Val\_array[index]

If (Xin == X\_array[index]) then,

Result = Val\_array[index]

If (Xin < X\_array[0]) then, Result = Val\_array[0]

const <InType>\* X\_array, const <InType>\* Val\_array

Xin Input value

*Return value* <OutType> Entry point of the result array

index = lowest index for which (Xin < X\_array[index + 1]).

below equations.

If (X\_array[0] < Xin < X\_array[N -1]), then

spective Y array element indicated by index.

N Number of samples

X\_array Pointer to the X axis distribution array

Val\_array Pointer to the result axis distribution array

*Description* This routine returns respective entry value of the result at position Xin based on

*Syntax*

32 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Input value matches with one of the distribution array value then result shall be re-

If (Xin > X\_array[N-1]) then, Result = Val\_array[N-1]

The minimum value of N shall be 1

Here is the list of implemented routines.

**8.5.2.3 Integrated fix-curve interpolation** 

)

*Service ID [hex]* 0x040 to 0x043

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Service Name* Ifx\_IntIpoFixCur\_<InTypeMn>\_<OutTypeMn>

<InType> Xin, <InType> N,

<InType> Offset, <InType> Shift

Xin Input value

N Number of samples

const <InType>\* Val\_array,

*Routine ID[hex] Routine prototype*

0x030 uint8 Ifx\_IntLkUpCur\_u8\_u8 ( uint8 , uint8, const uint8 \*, const uint8 \* ) 0x031 uint16 Ifx\_IntLkUpCur\_u8\_u16 ( uint8 , uint8, const uint8 \*, const uint16 \* ) 0x032 sint8 Ifx\_IntLkUpCur\_u8\_s8 ( uint8 , uint8, const uint8 \*, const sint8 \* ) 0x033 sint16 Ifx\_IntLkUpCur\_u8\_s16 ( uint8 , uint8, const uint8 \*, const sint16 \* ) 0x034 uint8 Ifx\_IntLkUpCur\_u16\_u8 ( uint16 , uint16, const uint16 \*, const uint8 \* ) 0x035 uint16 Ifx\_IntLkUpCur\_u16\_u16 ( uint16 , uint16, const uint16 \*, const uint16 \* ) 0x036 sint8 Ifx\_IntLkUpCur\_u16\_s8 ( uint16 , uint16, const uint16 \*, const sint8 \* ) 0x037 sint16 Ifx\_IntLkUpCur\_u16\_s16 ( uint16 , uint16, const uint16 \*, const sint16 \* )

0x038 uint8 Ifx\_IntLkUpCur\_s8\_u8 ( sint8 , sint8, const sint8 \*, const uint8 \* ) 0x039 uint16 Ifx\_IntLkUpCur\_s8\_u16 ( sint8 , sint8, const sint8 \*, const uint16 \* ) 0x03A sint8 Ifx\_IntLkUpCur\_s8\_s8 ( sint8, sint8, const sint8 \*, const sint8 \* ) 0x03B sint16 Ifx\_IntLkUpCur\_s8\_s16 ( sint8, sint8, const sint8 \*, const sint16 \* ) 0x03C uint8 Ifx\_IntLkUpCur\_s16\_u8 ( sint16, sint16, const sint16 \*, const uint8 \* ) 0x03D uint16 Ifx\_IntLkUpCur\_s16\_u16 ( sint16, sint16, const sint16 \*, const uint16 \* ) 0x03E sint8 Ifx\_IntLkUpCur\_s16\_s8 ( sint16, sint16, const sint16 \*, const sint8 \* ) 0x03F sint16 Ifx\_IntLkUpCur\_s16\_s16 ( sint16, sint16, const sint16 \*, const sint16 \* )

<OutType> Ifx\_IntIpoFixCur\_<InTypeMn>\_<OutTypeMn> (

**[SWS\_Ifx\_00050]**⌈

**[SWS\_Ifx\_00051]**⌈

⌋()

⌋()

⌋()

*Syntax*

**[SWS\_Ifx\_00055]**⌈

33 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Val\_array Pointer to the result axis distribution array

Offset Offset of the first sampling value for X-axis

Shift 'Shift' is the power of 2, (2^Shift) represents X-axis distribution

point interval

Type> Result of the Interpolation

*Description* This routine calculates interpolation of a curve at position Xin using below

X axis distribution points shall be calculated based on Offset and Shift values.

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* <Out

*Available via* Ifx.h

**[SWS\_Ifx\_00056]**⌈

**[SWS\_Ifx\_00057]**⌈

**[SWS\_Ifx\_00058]**⌈

**[SWS\_Ifx\_00059]**⌈

**[SWS\_Ifx\_00060]**⌈

**[SWS\_Ifx\_00061]**⌈

If (Xin == X\_array[index]) Result = Val\_array[index]

If (Xin < X\_array[0]) then, Result = Val\_array[0]

If (Xin > X\_array[N-1]) then, Result = Val\_array[N-1]

The minimum value of N shall be 1

equations.

X\_array [index] = Offset + index \* 2Shift

If Offset = 10, Shift = 2 and N = 5 then,

If (X\_array[0] < Xin < X\_array[N -1]), then

spective Y array element indicated by index.

index = lowest index for which (Xin < X\_array[index + 1]).

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* RatioX

Input value matches with one of the distribution array value then result shall be re-

X\_array[5] = {10, 14, 18, 22, 26}

34 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Here is the list of implemented routines.

**8.5.2.4 Integrated fix-curve look up** 

)

*Service ID [hex]* 0x045 to 0x048

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00071]**⌈

*Routine ID[hex] Routine prototype*

*Service Name* Ifx\_IntLkUpFixCur\_<InTypeMn>\_<OutTypeMn>

<InType> Offset, <InType> Shift

Xin Input value

*Return value* <OutType> Entry point of the result array

N Number of samples

point interval

position Xin based on below equations.

Val\_array Pointer to the result axis distribution array

Offset Offset of the first sampling value for X-axis

Shift 'Shift' is the power of 2, (2^Shift) represents X-axis distribution

const <InType>\* Val\_array,

<InType> Xin, <InType> N,

0x040 uint8 Ifx\_IntIpoFixCur\_u8\_u8 ( uint8, uint8, const uint8 \*, uint8, uint8)

0x042 sint8 Ifx\_IntIpoFixCur\_s8\_s8 ( sint8, sint8, const sint8 \*, sint8, sint8)

0x041 uint16 Ifx\_IntIpoFixCur\_u16\_u16 (uint16, uint16, const uint16 \*, uint16, uint16)

0x043 sint16 Ifx\_IntIpoFixCur\_s16\_s16 ( sint16, sint16, const sint16 \*, sint16, sint16)

<OutType> Ifx\_IntLkUpFixCur\_<InTypeMn>\_<OutTypeMn> (

**[SWS\_Ifx\_00062]**⌈

**[SWS\_Ifx\_00070]**⌈

⌋()

*Syntax*

35 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

X axis distribution points shall be calculated based on Offset and Shift values.

*Description* This routine returns respective entry value of the result distribution array at

X\_array [index] = Offset + index \* 2Shift

If Offset = 10, Shift = 2 and N = 5 then,

If (X\_array[0] < Xin < X\_array[N -1]), then

spective Y array element indicated by index.

index = lowest index for which (Xin < X\_array[index + 1]).

Input value matches with one of the distribution array value then result shall be re-

X\_array[5] = {10, 14, 18, 22, 26}

**[SWS\_Ifx\_00072]**⌈

**[SWS\_Ifx\_00073]**⌈

**[SWS\_Ifx\_00074]**⌈

**[SWS\_Ifx\_00075]**⌈

**[SWS\_Ifx\_00076]**⌈

**[SWS\_Ifx\_00077]**⌈

**[SWS\_Ifx\_00080]**⌈

*Routine ID[hex]*

Result = Val\_array[index]

If (Xin == X\_array[index]) then,

Result = Val\_array[index]

If (Xin < X\_array[0]) then, Result = Val\_array[0]

If (Xin > X\_array[N-1]) then, Result = Val\_array[N-1]

The minimum value of N shall be 1

Here is the list of implemented routines.

**8.5.2.5 Integrated fix- I curve interpolation** 

*Service Name* Ifx\_IntIpoFixICur\_<InTypeMn>\_<OutTypeMn>

<InType> Xin,

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

36 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Syntax* <OutType> Ifx\_IntIpoFixICur\_<InTypeMn>\_<OutTypeMn> (

*Routine prototype*

0x045 uint8 Ifx\_IntLkUpFixCur\_u8\_u8 (uint8, uint8, const uint8 \*, uint8, uint8)

0x047 sint8 Ifx\_IntLkUpFixCur\_s8\_s8 (sint8, sint8, const sint8 \*, sint8, sint8)

0x046 uint16 Ifx\_IntLkUpFixCur\_u16\_u16 (uint16, uint16, const uint16 \*, uint16, uint16)

0x048 sint16 Ifx\_IntLkUpFixCur\_s16\_s16 (sint16, sint16, const sint16 \*, sint16, sint16)

<InType> N,

)

*Service ID [hex]* 0x04A to 0x04D

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

⌋()

⌋()

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00081]**⌈

**[SWS\_Ifx\_00082]**⌈

**[SWS\_Ifx\_00083]**⌈

If (Xin == X\_array[index]) Result = Val\_array[index]

<InType> Offset, <InType> Interval

Xin Input value

*Return value* <OutType> Result of the Interpolation

equations.

X\_array [index] = offset + index \* Interval

If Offset = 5, Interval = 12 and N = 5 then,

If (X\_array[0] < Xin < X\_array[N -1]), then

spective Y array element indicated by index.

index = lowest index for which (Xin < X\_array[index + 1]).

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* RatioX

X\_array[5] = {5, 17, 29, 41, 53}

N Number of samples

Val\_array Pointer to the result axis distribution array

Offset Offset of the first sampling value for X-axis

*Description* This routine calculates interpolation of a curve at position Xin using below

X axis distribution points shall be calculated based on Offset and Interval values.

Interval represents X-axis distribution point fix interval

const <InType>\* Val\_array,

37 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Input value matches with one of the distribution array value then result shall be re-

⌋()

⌋()

⌋()

⌋()

⌋()

*Syntax*

**[SWS\_Ifx\_00084]**⌈

**[SWS\_Ifx\_00085]**⌈

**[SWS\_Ifx\_00086]**⌈

**[SWS\_Ifx\_00087]**⌈

**[SWS\_Ifx\_00090]**⌈

If (Xin < X\_array[0]) then, Result = Val\_array[0]

If (Xin > X\_array[N-1]) then, Result = Val\_array[N-1]

The minimum value of N shall be 1

Here is the list of implemented routines.

**8.5.2.6 Integrated fix- I curve look up** 

)

*Service ID [hex]* 0x050 to 0x053

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Routine ID[hex] Routine prototype*

*Service Name* Ifx\_IntLkUpFixICur\_<InTypeMn>\_<OutTypeMnt>

const <InType>\* Val\_array,

<InType> Xin, <InType> N,

<InType> Offset, <InType> Interval

Xin Input value

N Number of samples

0x04A uint8 Ifx\_IntIpoFixICur\_u8\_u8 ( uint8, uint8, const uint8 \*, uint8, uint8)

0x04C sint8 Ifx\_IntIpoFixICur\_s8\_s8 ( sint8, sint8, const sint8 \*, sint8, sint8)

0x04B uint16 Ifx\_IntIpoFixICur\_u16\_u16 (uint16, uint16, const uint16 \*, uint16, uint16)

0x04D sint16 Ifx\_IntIpoFixICur\_s16\_s16 ( sint16, sint16, const sint16 \*, sint16, sint16)

<OutType> Ifx\_IntLkUpFixICur\_<InTypeMn>\_<OutTypeMnt> (

38 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Val\_array Pointer to the result axis distribution array

Offset Offset of the first sampling value for X-axis

Interval represents X-axis distribution point fix interval

*Description* This routine returns respective entry value of the result distribution array at

X axis distribution points shall be calculated based on Offset and Interval values.

Input value matches with one of the distribution array value then result shall be re-

*Return value* <OutType> Entry point of the result array

position Xin based on below equations.

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00091]**⌈

**[SWS\_Ifx\_00092]**⌈

**[SWS\_Ifx\_00093]**⌈

**[SWS\_Ifx\_00094]**⌈

**[SWS\_Ifx\_00095]**⌈

**[SWS\_Ifx\_00096]**⌈

Result = Val\_array[index]

If (Xin == X\_array[index]) Result = Val\_array[index]

If (Xin < X\_array[0]) then, Result = Val\_array[0]

If (Xin > X\_array[N-1]) then, Result = Val\_array[N-1]

The minimum value of N shall be 1

X\_array [index] = offset + index \* Interval

If Offset = 5, Interval = 12 and N = 5 then,

If (X\_array[0] < Xin < X\_array[N -1]), then

spective Y array element indicated by index.

index = lowest index for which (Xin < X\_array[index + 1]).

X\_array[5] = {5, 17, 29, 41, 53}

39 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

<OutType> Ifx\_IntIpoMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

0x050 uint8 Ifx\_IntLkUpFixICur\_u8\_u8 ( uint8, uint8, const uint8 \*, uint8, uint8)

0x052 sint8 Ifx\_IntLkUpFixICur\_s8\_s8 ( sint8, sint8, const sint8 \*, sint8, sint8)

*Service Name* Ifx\_IntIpoMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* X\_array, const <InType>\* Y\_array, const <InType>\* Val\_array

Xin Input value for X axis

Yin Input value for Y axis

*Return value* <OutType> Result of the Map Interpolation

equations.

Nx Number of X axis samples

Ny Number of Y axis samples

X\_array Pointer to the X axis distribution array

Y\_array Pointer to the Y axis distribution array

Val\_array Pointer to the result axis distribution array

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

0x051 uint16 Ifx\_IntLkUpFixICur\_u16\_u16 (uint16, uint16, const uint16 \*, uint16, uint16)

0x053 sint16 Ifx\_IntLkUpFixICur\_s16\_s16 ( sint16, sint16, const sint16 \*, sint16, sint16)

Here is the list of implemented routines.

**8.5.2.7 Integrated map interpolation** 

)

*Service ID [hex]* 0x060 to 0x087

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00097]**⌈

**[SWS\_Ifx\_00098]**⌈

*Routine ID[hex]*

⌋()

*Syntax*

40 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Description* This routine calculates Interpolation of a map at position X and Y using below

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX]) RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

If (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_array[indexY+1])

If (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_array[indexX+1])

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex])

**[SWS\_Ifx\_00099]**⌈ Index calculation :

**[SWS\_Ifx\_00100]**⌈ Ratio calculation :

**[SWS\_Ifx\_00101]**⌈

**[SWS\_Ifx\_00102]**⌈

**[SWS\_Ifx\_00103]**⌈

**[SWS\_Ifx\_00104]**⌈

**[SWS\_Ifx\_00105]**⌈ If Xin < X\_array[0], then

indexX = 0, RatioX = 0

Result = Val\_array [BaseIndex]

⌋()

⌋()

⌋()

RatioY ⌋()

\* RatioX

⌋()

⌋()

⌋()

BaseIndex = IndexX \* Ny + indexY

LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + Ny] UpperY = Val\_array [BaseIndex + Ny + 1]

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioX

41 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

**[SWS\_Ifx\_00106]**⌈

**[SWS\_Ifx\_00107]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00108]**⌈

**[SWS\_Ifx\_00109]**⌈

**[SWS\_Ifx\_00110]**⌈

const uint8 \* )

const uint16 \* )

const sint8 \* )

const sint16 \* )

\*, const uint8 \* )

\*, const sint8 \* )

const uint8 \* )

const uint16 \* )

const sint8 \* )

const sint16 \* )

\*, const uint8 \* )

uint16 \*, const uint16 \* )

uint16 \*, const sint16 \* )

indexY = Ny - 1,

RatioY = 0

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

Here is the list of implemented routines.

indexX = Nx - 1,

RatioX = 0

indexY = 0, RatioY = 0

⌋()

⌋()

⌋()

⌋()

*Routine ID[hex]*

If Xin > X\_array[Nx-1], then

42 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

0x060 uint8 Ifx\_IntIpoMap\_u16u8\_u8 (uint16, uint8, uint16, uint16, const uint16 \*, const uint8 \*,

0x061 uint16 Ifx\_IntIpoMap\_u16u8\_u16 (uint16, uint8, uint16, uint16, const uint16 \*, const uint8 \*,

0x062 sint8 Ifx\_IntIpoMap\_u16u8\_s8 (uint16, uint8, uint16, uint16, const uint16 \*, const uint8 \*,

0x063 sint16 Ifx\_IntIpoMap\_u16u8\_s16 (uint16, uint8, uint16, uint16, const uint16 \*, const uint8 \*,

0x064 uint8 Ifx\_IntIpoMap\_u16u16\_u8 (uint16, uint16, uint16, uint16, const uint16 \*, const uint16

0x065 uint16 Ifx\_IntIpoMap\_u16u16\_u16 (uint16, uint16, uint16, uint16, const uint16 \*, const

0x066 sint8 Ifx\_IntIpoMap\_u16u16\_s8 (uint16, uint16, uint16, uint16, const uint16 \*, const uint16

0x067 sint16 Ifx\_IntIpoMap\_u16u16\_s16 (uint16, uint16, uint16, uint16, const uint16 \*, const

0x068 uint8 Ifx\_IntIpoMap\_u16s8\_u8 (uint16, sint8, uint16, uint16, const uint16 \*, const sint8 \*,

0x069 uint16 Ifx\_IntIpoMap\_u16s8\_u16 (uint16, sint8, uint16, uint16, const uint16 \*, const sint8 \*,

0x06A sint8 Ifx\_IntIpoMap\_u16s8\_s8 (uint16, sint8, uint16, uint16, const uint16 \*, const sint8 \*,

0x06B sint16 Ifx\_IntIpoMap\_u16s8\_s16 (uint16, sint8, uint16, uint16, const uint16 \*, const sint8 \*,

0x06C uint8 Ifx\_IntIpoMap\_u16s16\_u8 (uint16, sint16, uint16, uint16, const uint16 \*, const sint16

0x06D uint16 Ifx\_IntIpoMap\_u16s16\_u16 (uint16, sint16, uint16, uint16, const uint16 \*, const

0x06E sint8 Ifx\_IntIpoMap\_u16s16\_s8 (uint16, sint16, uint16, uint16, const uint16 \*, const sint16

0x06F sint16 Ifx\_IntIpoMap\_u16s16\_s16 (uint16, sint16, uint16, uint16, const uint16 \*, const

0x070 uint8 Ifx\_IntIpoMap\_s16u8\_u8 (sint16, uint8, sint16, sint16, const sint16 \*, const uint8 \*,

0x071 uint16 Ifx\_IntIpoMap\_s16u8\_u16 (sint16, uint8, sint16, sint16, const sint16 \*, const uint8 \*,

0x072 sint8 Ifx\_IntIpoMap\_s16u8\_s8 (sint16, uint8, sint16, sint16, const sint16 \*, const uint8 \*,

0x073 sint16 Ifx\_IntIpoMap\_s16u8\_s16 (sint16, uint8, sint16, sint16, const sint16 \*, const uint8 \*,

0x074 uint8 Ifx\_IntIpoMap\_s16s8\_u8 (sint16, sint8, sint16, sint16, const sint16 \*, const sint8 \*,

0x075 uint16 Ifx\_IntIpoMap\_s16s8\_u16 (sint16, sint8, sint16, sint16, const sint16 \*, const sint8 \*,

0x076 sint8 Ifx\_IntIpoMap\_s16s8\_s8 (sint16, sint8, sint16, sint16, const sint16 \*, const sint8 \*,

0x077 sint16 Ifx\_IntIpoMap\_s16s8\_s16 (sint16, sint8, sint16, sint16, const sint16 \*, const sint8 \*,

0x078 uint8 Ifx\_IntIpoMap\_s16s16\_u8 (sint16, sint16, sint16, sint16, const sint16 \*, const sint16

0x079 uint16 Ifx\_IntIpoMap\_s16s16\_u16 (sint16, sint16, sint16, sint16, const sint16 \*, const

0x07A sint8 Ifx\_IntIpoMap\_s16s16\_s8 (sint16, sint16, sint16, sint16, const sint16 \*, const sint16

0x07B sint16 Ifx\_IntIpoMap\_s16s16\_s16 (sint16, sint16, sint16, sint16, const sint16 \*, const

0x07C uint8 Ifx\_IntIpoMap\_u8u8\_u8 (uint8, uint8, uint8, uint8, const uint8 \*, const uint8 \*, const

0x07D uint16 Ifx\_IntIpoMap\_u8u8\_u16 (uint8, uint8, uint8, uint8, const uint8 \*, const uint8 \*,

0x07E sint8 Ifx\_IntIpoMap\_u8u8\_s8 (uint8, uint8, uint8, uint8, const uint8 \*, const uint8 \*, const

0x07F sint16 Ifx\_IntIpoMap\_u8u8\_s16 (uint8, uint8, uint8, uint8, const uint8 \*, const uint8 \*,

0x080 uint8 Ifx\_IntIpoMap\_u8s8\_u8 (uint8, sint8, uint8, uint8, const uint8 \*, const sint8 \*, const

0x081 uint16 Ifx\_IntIpoMap\_u8s8\_u16 (uint8, sint8, uint8, uint8, const uint8 \*, const sint8 \*,

0x082 sint8 Ifx\_IntIpoMap\_u8s8\_s8 (uint8, sint8, uint8, uint8, const uint8 \*, const sint8 \*, const

0x083 sint16 Ifx\_IntIpoMap\_u8s8\_s16 (uint8, sint8, uint8, uint8, const uint8 \*, const sint8 \*,

0x084 uint8 Ifx\_IntIpoMap\_s8s8\_u8 (sint8, sint8, sint8, sint8, const sint8 \*, const sint8 \*, const

0x085 uint16 Ifx\_IntIpoMap\_s8s8\_u16 (sint8, sint8, sint8, sint8, const sint8 \*, const sint8 \*,

0x086 sint8 Ifx\_IntIpoMap\_s8s8\_s8 (sint8, sint8, sint8, sint8, const sint8 \*, const sint8 \*, const

0x087 sint16 Ifx\_IntIpoMap\_s8s8\_s16 (sint8, sint8, sint8, sint8, const sint8 \*, const sint8 \*, const

sint16 \*, const uint16 \* )

sint16 \*, const sint16 \* )

\*, const sint8 \* )

const uint8 \* )

const uint16 \* )

const sint8 \* )

const sint16 \* )

const uint8 \* )

const uint16 \* )

const sint8 \* )

const sint16 \* )

\*, const uint8 \* )

\*, const sint8 \* )

const uint16 \* )

const sint16 \* )

const uint16 \* )

const sint16 \* )

const uint16 \* )

uint8 \* )

sint8 \* )

uint8 \* )

sint8 \* )

uint8 \* )

sint8 \* )

sint16 \* )

⌋()

sint16 \*, const uint16 \* )

sint16 \*, const sint16 \* )

43 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<OutType> Ifx\_IntLkUpMap\_<InTypeMn><InTypeMn>\_<OutTypeMn> (

**8.5.2.8 Integrated map look-up** 

)

*Service ID [hex]* 0x08A to 0x08D

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00112]**⌈ Index calculation:

**[SWS\_Ifx\_00113]**⌈

BaseIndex = IndexX \* Ny + indexY

*Service Name* Ifx\_IntLkUpMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* X\_array, const <InType>\* Y\_array, const <InType>\* Val\_array

Xin Input value for X axis

Yin Input value for Y axis

*Return value* <OutType> Entry point of the result array

Nx Number of X axis samples

Ny Number of Y axis samples

X\_array Pointer to the X axis distribution array

Y\_array Pointer to the Y axis distribution array

Val\_array Pointer to the result axis distribution array

*Description* This routine returns respective entry value of the result distribution array at

position Xin and Yin based on below equations.

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

**[SWS\_Ifx\_00111]**⌈

*Syntax*

44 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

Ratio calculation: if (indexX < (Nx - 1))

if (indexY < (Ny - 1))

**[SWS\_Ifx\_00114]**⌈

**[SWS\_Ifx\_00116]**⌈

**[SWS\_Ifx\_00117]**⌈ If Xin < X\_array[0], then

**[SWS\_Ifx\_00118]**⌈

**[SWS\_Ifx\_00119]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00120]**⌈

indexY = Ny - 1

If Yin > Y\_array[Ny-1], then

indexX = Nx - 1

indexY = 0

If Xin > X\_array[Nx-1], then

indexX = 0

if(RatioX < 0.5 && RatioY < 0.5) then

if(RatioX ≥ 0.5 && RatioY < 0.5) then Result = Val\_array [BaseIndex + Ny]

if(RatioX < 0.5 && RatioY ≥ 0.5) then Result = Val\_array [BaseIndex + 1]

if(RatioX ≥ 0.5 && RatioY ≥ 0.5) then Result = Val\_array [BaseIndex + Ny + 1]

Result = Val\_array [BaseIndex]

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

Result = Val\_array [BaseIndex]

else

else

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

RatioX = 0

RatioY = 0

45 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

0x08A uint8 Ifx\_IntLkUpMap\_u8u8\_u8(uint8, uint8, uint8, uint8, const uint8 \*, const uint8 \*, const

0x08B sint8 Ifx\_IntLkUpMap\_s8s8\_s8 (sint8, sint8, sint8, sint8, const sint8 \*, const sint8 \*, const

0x08C uint16 Ifx\_IntLkUpMap\_u16u16\_u16 (uint16, uint16, uint16, uint16, const uint16 \*, const

0x08D sint16 Ifx\_IntLkUpMap\_s16s16\_s16 (sint16, sint16, sint16, sint16, const sint16 \*, const

<OutType> Ifx\_IntLkUpBaseMap\_<InTypeMn><InTypeMn>\_<OutType

**[SWS\_Ifx\_00121]**⌈

**[SWS\_Ifx\_00122]**⌈

uint8 \*)

sint8 \*)

**[SWS\_Ifx\_00211]**⌈

⌋()

⌋()

*Syntax*

*Routine ID[hex]*

The minimum value of Nx and Ny shall be 1

Here is the list of implemented routines.

uint16 \*, const uint16 \*)

sint16 \*, const sint16 \*)

Mn> (

)

*Service ID [hex]* 0x0AA to 0x0AD

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*(inout)* None

**8.5.2.9 Integrated map look-up without rounding**

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

*Service Name* Ifx\_IntLkUpBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* X\_array, const <InType>\* Y\_array, const <InType>\* Val\_array

Xin Input value for X axis

Yin Input value for Y axis

Nx Number of X axis samples

Ny Number of Y axis samples

X\_array Pointer to the X axis distribution array

Y\_array Pointer to the Y axis distribution array

Val\_array Pointer to the result axis distribution array

46 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00212]**⌈ Index calculation:

**[SWS\_Ifx\_00214]**⌈

**[SWS\_Ifx\_00216]**⌈

**[SWS\_Ifx\_00217]**⌈ If Xin < X\_array[0], then

**[SWS\_Ifx\_00218]**⌈

**[SWS\_Ifx\_00219]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00220]**⌈

**[SWS\_Ifx\_00221]**⌈

indexY = Ny - 1

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

indexX = Nx - 1

indexY = 0

If Xin > X\_array[Nx-1], then

indexX = 0

BaseIndex = IndexX \* Ny + indexY

Return Value = Val\_array [BaseIndex]

Result = Val\_array [BaseIndex]

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

*Return value* <OutType> Entry point of the result array

*Description* This routine returns respective entry value of the result distribution array at

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

position Xin and Yin based on below equations.

47 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

0x0AA uint8 Ifx\_IntLkUpBaseMap\_u8u8\_u8(uint8, uint8, uint8, uint8, const uint8 \*, const uint8 \*,

0x0AB sint8 Ifx\_IntLkUpBaseMap\_s8s8\_s8 (sint8, sint8, sint8, sint8, const sint8 \*, const sint8 \*,

0x0AC uint16 Ifx\_IntLkUpBaseMap\_u16u16\_u16 (uint16, uint16, uint16, uint16, const uint16 \*,

0x0AD sint16 Ifx\_IntLkUpBaseMap\_s16s16\_s16 (sint16, sint16, sint16, sint16, const sint16 \*, const

<OutType> Ifx\_IntIpoFixMap\_<InTypeMn><InTypeMn>\_<OutType

Here is the list of implemented routines.

const uint16 \*, const uint16 \*)

**8.5.2.10 Integrated fix- map interpolation** 

<InType> Xin, <InType> Yin, <InType> Nx, <inType> Ny,

<InType> OffsetX, <InType> ShiftX, <InType> OffsetY, <InType> ShiftY

Xin Input value for X axis

Yin Input value for Y axis

Nx Number to X axis samples

Ny Number to Y axis samples

point interval

point interval

Mn> (

)

ShiftX

ShiftY

*Service ID [hex]* 0x090 to 0x093

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Service Name* Ifx\_IntIpoFixMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

sint16 \*, const sint16 \*)

**[SWS\_Ifx\_00222]**⌈

**[SWS\_Ifx\_00123]**⌈

const uint8 \*)

const sint8 \*)

*Routine ID[hex]*

⌋()

*Syntax*

48 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Val\_array Pointer to the result axis distribution array

OffsetX Offset of the first sampling value for X-axis

OffsetY Offset of the first sampling value for Y-axis

'Shift' is the power of 2, (2^ShiftX) represents X-axis distribution

'Shift' is the power of 2, (2^ShiftY) represents Y-axis distribution

*Parameters* 

⌋()

⌋()

⌋()

⌋()

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* <Out

*Available via* Ifx.h

**[SWS\_Ifx\_00124]**⌈

**[SWS\_Ifx\_00125]**⌈ Index calculation :

**[SWS\_Ifx\_00126]**⌈ Ratio calculation :

**[SWS\_Ifx\_00127]**⌈

**[SWS\_Ifx\_00128]**⌈

equations.

X\_array[index] = OffsetX + index \* 2ShiftX Y\_array[index] = OffsetY + index \* 2ShiftY

If Offset = 10, Shift = 2 and N = 5 then,

BaseIndex = IndexX \* Ny + indexY

LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + Ny] UpperY = Val\_array [BaseIndex + Ny + 1]

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioX

axis = {10, 14, 18, 22, 26} (applicable to X and Y axis)

Type> Result of the Interpolation

*Description* This routine calculates Interpolation of a map at position X and Y using below

X and Y axis distribution points shall be calculated based on Offset and Shift values.

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX]) RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

49 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

If (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_array[indexY+1])

If (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_array[indexX+1])

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

RatioY ⌋()

\* RatioX

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_Ifx\_00129]**⌈

**[SWS\_Ifx\_00130]**⌈

**[SWS\_Ifx\_00131]**⌈ If Xin < X\_array[0], then

**[SWS\_Ifx\_00132]**⌈

**[SWS\_Ifx\_00133]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00134]**⌈

**[SWS\_Ifx\_00135]**⌈

**[SWS\_Ifx\_00136]**⌈

*Routine ID[hex]*

indexY = Ny - 1,

RatioY = 0

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

Here is the list of implemented routines.

uint8, uint8)

indexX = Nx - 1,

RatioX = 0

indexY = 0, RatioY = 0

If Xin > X\_array[Nx-1], then

indexX = 0, RatioX = 0

Result = Val\_array [BaseIndex]

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex])

50 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

0x090 uint8 Ifx\_IntIpoFixMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8, const uint8 \*, uint8, uint8,

*Routine prototype*

0x091 uint16 Ifx\_IntIpoFixMap\_u16u16\_u16 ( uint16, uint16, uint16, uint16, const uint16 \*,

0x092 sint8 Ifx\_IntIpoFixMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8, const sint8 \*, sint8, sint8,

0x093 sint16 Ifx\_IntIpoFixMap\_s16s16\_s16 ( sint16, sint16, sint16, sint16, const sint16 \*,

<OutType> Ifx\_IntLkUpFixMap\_<InTypeMn><InTypeMn>\_<OutType

*Service Name* Ifx\_IntLkUpFixMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

Xin Input value for X axis

Yin Input value for Y axis

Nx Number to X axis samples

Ny Number to Y axis samples

point interval

point interval

Val\_array Pointer to the result axis distribution array

OffsetX Offset of the first sampling value for X-axis

OffsetY Offset of the first sampling value for Y-axis

'Shift' is the power of 2, (2^ShiftX) represents X-axis distribution

'Shift' is the power of 2, (2^ShiftY) represents Y-axis distribution

uint16, uint16, uint16, uint16)

sint16, sint16, sint16, sint16)

**8.5.2.11 Integrated fix- map look up** 

Mn> (

)

ShiftX

ShiftY

*Service ID [hex]* 0x095 to 0x098

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

<InType> OffsetX, <InType> ShiftX, <InType> OffsetY, <InType> ShiftY

sint8, sint8)

⌋()

*Syntax*

**[SWS\_Ifx\_00139]**⌈

51 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Return value* <OutType> Entry point of the result array

axis = {10, 14, 18, 22, 26} (applicable to X and Y axis)

*Available via* Ifx.h

**[SWS\_Ifx\_00140]**⌈

**[SWS\_Ifx\_00141]**⌈ Index calculation:

**[SWS\_Ifx\_00143]**⌈ Ratio calculation: if (indexX < (Nx - 1))

if (indexY < (Ny - 1))

**[SWS\_Ifx\_00144]**⌈

if(RatioX < 0.5 && RatioY < 0.5) then

if(RatioX ≥ 0.5 && RatioY < 0.5) then Result = Val\_array [BaseIndex + Ny]

if(RatioX < 0.5 && RatioY ≥ 0.5) then Result = Val\_array [BaseIndex + 1]

Result = Val\_array [BaseIndex]

X\_array[index] = offsetX + index \* 2ShiftX Y\_array[index] = offsetY + index \* 2ShiftY

If Offset = 10, shift = 2 and N = 5 then,

BaseIndex = IndexX \* Ny + indexY

⌋()

⌋()

⌋()

else

else

⌋()

RatioX = 0

RatioY = 0

*Description* This routine returns respective entry value of the result distribution array at

X and Y axis distribution points shall be calculated based on Offset and Shift values.

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

position Xin and Yin based on below equations.

52 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

if(RatioX ≥ 0.5 && RatioY ≥ 0.5) then Result = Val\_array [BaseIndex + Ny + 1]

Result = Val\_array [BaseIndex]

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_Ifx\_00145]**⌈

**[SWS\_Ifx\_00146]**⌈ If Xin < X\_array[0], then

**[SWS\_Ifx\_00147]**⌈

**[SWS\_Ifx\_00148]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00149]**⌈

**[SWS\_Ifx\_00150]**⌈

**[SWS\_Ifx\_00151]**⌈

**[SWS\_Ifx\_00225]**⌈

*Routine ID[hex]*

indexY = Ny - 1

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

uint16, uint16, uint16, uint16)

sint16, sint16, sint16, sint16)

**8.5.2.12 Integrated fix- map look up without rounding**

Here is the list of implemented routines.

uint8, uint8)

sint8, sint8)

indexX = Nx - 1

indexY = 0

If Xin > X\_array[Nx-1], then

indexX = 0

53 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

0x095 uint8 Ifx\_IntLkUpFixMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8, const uint8 \*, uint8, uint8,

0x096 uint16 Ifx\_IntLkUpFixMap\_u16u16\_u16 ( uint16, uint16, uint16, uint16, const uint16 \*,

0x097 sint8 Ifx\_IntLkUpFixMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8, const sint8 \*, sint8, sint8,

0x098 sint16 Ifx\_IntLkUpFixMap\_s16s16\_s16 ( sint16, sint16, sint16, sint16, const sint16 \*,

*Service Name* Ifx\_IntLkUpFixBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

Xin Input value for X axis

Yin Input value for Y axis

Nx Number to X axis samples

Ny Number to Y axis samples

point interval

point interval

*Return value* <OutType> Entry point of the result array

Val\_array Pointer to the result axis distribution array

OffsetX Offset of the first sampling value for X-axis

OffsetY Offset of the first sampling value for Y-axis

'Shift' is the power of 2, (2^ShiftX) represents X-axis distribution

'Shift' is the power of 2, (2^ShiftY) represents Y-axis distribution

TypeMn> (

)

ShiftX

ShiftY

*Service ID [hex]* 0x0B0 to 0x0B3

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00226]**⌈

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

<InType> OffsetX, <InType> ShiftX, <InType> OffsetY, <InType> ShiftY

<OutType> Ifx\_IntLkUpFixBaseMap\_<InTypeMn><InTypeMn>\_<Out

*Syntax*

54 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

X and Y axis distribution points shall be calculated based on Offset and Shift values.

*Description* This routine returns respective entry value of the result distribution array at

position Xin and Yin based on below equations.

X\_array[index] = offsetX + index \* 2ShiftX Y\_array[index] = offsetY + index \* 2

If Offset = 10, shift = 2 and N = 5 then,

BaseIndex = IndexX \* Ny + indexY

Return Value = Val\_array [BaseIndex]

Result = Val\_array [BaseIndex]

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_Ifx\_00227]**⌈ Index calculation:

**[SWS\_Ifx\_00229]**⌈

**[SWS\_Ifx\_00230]**⌈

**[SWS\_Ifx\_00231]**⌈ If Xin < X\_array[0], then

**[SWS\_Ifx\_00232]**⌈

**[SWS\_Ifx\_00233]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00234]**⌈

**[SWS\_Ifx\_00235]**⌈

**[SWS\_Ifx\_00236]**⌈

indexY = Ny - 1

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

*Routine Routine prototype*

Here is the list of implemented routines.

indexX = Nx - 1

indexY = 0

If Xin > X\_array[Nx-1], then

indexX = 0

axis = {10, 14, 18, 22, 26} (applicable to X and Y axis)

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

ShiftY

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

55 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

0x0B0 uint8 Ifx\_IntLkUpFixBaseMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8, const uint8 \*, uint8,

0x0B1 uint16 Ifx\_IntLkUpFixBaseMap\_u16u16\_u16 ( uint16, uint16, uint16, uint16, const

0x0B2 sint8 Ifx\_IntLkUpFixBaseMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8, const sint8 \*, sint8,

0x0B3 sint16 Ifx\_IntLkUpFixBaseMap\_s16s16\_s16 ( sint16, sint16, sint16, sint16, const sint16

<OutType> Ifx\_IntIpoFixIMap\_<InTypeMn><InTypeMn>\_<OutType

*ID[hex]*

**[SWS\_Ifx\_00153]**⌈

⌋()

*Syntax*

uint8, uint8, uint8)

sint8, sint8, sint8)

uint16 \*, uint16, uint16, uint16, uint16)

\*, sint16, sint16, sint16, sint16)

**8.5.2.13 Integrated fix- I map interpolation** 

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

<InType> OffsetX, <InType> IntervalX, <InType> OffsetY, <InType> IntervalY

Mn> (

)

*Service ID [hex]* 0x09A to 0x09D

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Service Name* Ifx\_IntIpoFixIMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

Xin Input value for X axis

Yin Input value for Y axis

Nx Number to X axis samples

Ny Number to Y axis samples

Val\_array Pointer to the result axis distribution array

OffsetX Offset of the first sampling value for X-axis

IntervalX represents X-axis distribution point interval

OffsetY Offset of the first sampling value for Y-axis

IntervalY represents Y-axis distribution point interval

56 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Return value* <OutType> Result of the Interpolation

*Description* This routine calculates Interpolation of a map at position X and Y using below

X and Y axis distribution points shall be calculated based on Offset and Interval val-

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX]) RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

equations.

X\_array[index] = offsetX + index \* IntervalX Y\_array[index] = offsetY + index \* IntervalY

If Offset = 10, Interval = 2 and N = 5 then,

BaseIndex = IndexX \* Ny + indexY

LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + Ny] UpperY = Val\_array [BaseIndex + Ny + 1]

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioX

axis = {10, 12, 14, 16, 18} (applicable to X and Y axis)

*Available via* Ifx.h

**[SWS\_Ifx\_00154]**⌈

**[SWS\_Ifx\_00155]**⌈ Index calculation :

**[SWS\_Ifx\_00156]**⌈ Ratio Calculation :

**[SWS\_Ifx\_00157]**⌈

**[SWS\_Ifx\_00158]**⌈

**[SWS\_Ifx\_00159]**⌈

⌋()

ues.

⌋()

⌋()

⌋()

⌋()

RatioY ⌋()

57 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

If (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_array[indexY+1])

If (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_array[indexX+1])

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

\* RatioX

**[SWS\_Ifx\_00160]**⌈

**[SWS\_Ifx\_00161]**⌈ If Xin < X\_array[0], then

**[SWS\_Ifx\_00162]**⌈

**[SWS\_Ifx\_00163]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00164]**⌈

**[SWS\_Ifx\_00165]**⌈

**[SWS\_Ifx\_00166]**⌈

uint8)

sint8)

indexY = Ny - 1,

RatioY = 0

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

Here is the list of implemented routines.

uint16, uint16, uint16)

sint16, sint16, sint16)

indexX = Nx - 1,

RatioX = 0

indexY = 0, RatioY = 0

If Xin > X\_array[Nx-1], then

indexX = 0, RatioX = 0

Result = Val\_array [BaseIndex]

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*Routine ID[hex]*

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex])

58 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

0x09A uint8 Ifx\_IntIpoFixIMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8, const uint8 \*, uint8, uint8, uint8,

0x09B uint16 Ifx\_IntIpoFixIMap\_u16u16\_u16 ( uint16, uint16, uint16, uint16, const uint16 \*, uint16,

0x09C sint8 Ifx\_IntIpoFixIMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8, const sint8 \*, sint8, sint8, sint8,

0x09D sint16 Ifx\_IntIpoFixIMap\_s16s16\_s16 ( sint16, sint16, sint16, sint16, const sint16 \*, sint16,

**8.5.2.14 Integrated fix- I map look up** 

Mn> (

)

*Service ID [hex]* 0x0A0 to 0x0A3

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00170]**⌈

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

<InType> OffsetX, <InType> IntervalX, <InType> OffsetY, <InType> IntervalY

*Service Name* Ifx\_IntLkUpFixIMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

Xin Input value for X axis

Yin Input value for Y axis

*Return value* <OutType> Entry point of the result array

Nx Number to X axis samples

Ny Number to Y axis samples

Val\_array Pointer to the result axis distribution array

OffsetX Offset of the first sampling value for X-axis

IntervalX represents X-axis distribution point interval

OffsetY Offset of the first sampling value for Y-axis

IntervalY represents Y-axis distribution point interval

*Description* This routine returns respective entry value of the result distribution array at

position Xin and Yin based on below equations.

<OutType> Ifx\_IntLkUpFixIMap\_<InTypeMn><InTypeMn>\_<OutType

**[SWS\_Ifx\_00169]**⌈

*Syntax*

59 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

X and Y axis distribution points shall be calculated based on Offset and Interval val-

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX])

RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

ues.

⌋()

⌋()

else

else

⌋()

⌋()

⌋()

RatioX = 0

RatioY = 0

**[SWS\_Ifx\_00171]**⌈ Index calculation:

**[SWS\_Ifx\_00173]**⌈ Ratio calculation: if (indexX < (Nx - 1))

if (indexY < (Ny - 1))

**[SWS\_Ifx\_00174]**⌈

**[SWS\_Ifx\_00175]**⌈

**[SWS\_Ifx\_00176]**⌈

X\_array[index] = offsetX + index \* IntervalX Y\_array[index] = offsetY + index \* IntervalY

If Offset = 10, Interval = 2 and N = 5 then,

BaseIndex = IndexX \* Ny + indexY

if(RatioX < 0.5 && RatioY < 0.5) then

if(RatioX ≥ 0.5 && RatioY < 0.5) then Result = Val\_array [BaseIndex + Ny]

if(RatioX < 0.5 && RatioY ≥ 0.5) then Result = Val\_array [BaseIndex + 1]

if(RatioX ≥ 0.5 && RatioY ≥ 0.5) then Result = Val\_array [BaseIndex + Ny + 1]

Result = Val\_array [BaseIndex]

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

Result = Val\_array [BaseIndex]

axis = {10, 12, 14, 16, 18} (applicable to X and Y axis)

60 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

If Xin < X\_array[0], then

If Xin > X\_array[Nx-1], then

**[SWS\_Ifx\_00177]**⌈

**[SWS\_Ifx\_00178]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00179]**⌈

**[SWS\_Ifx\_00180]**⌈

**[SWS\_Ifx\_00181]**⌈

**[SWS\_Ifx\_00249]**⌈

*Routine ID[hex]*

indexY = Ny - 1

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

uint16, uint16, uint16, uint16)

sint16, sint16, sint16, sint16)

TypeMn> (

<InType> Xin, <InType> Yin, <InType> Nx, <InType> Ny,

<InType> OffsetX, <InType> IntervalX, <InType> OffsetY, <InType> IntervalY

**8.5.2.15 Integrated fix- I map look up without rounding**

*Service Name* Ifx\_IntLkUpFixIBaseMap\_<InTypeMn><InTypeMn>\_<OutTypeMn>

const <InType>\* Val\_array,

Here is the list of implemented routines.

uint8, uint8)

sint8, sint8)

indexX = Nx - 1

indexY = 0

indexX = 0

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*Syntax*

61 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

<OutType> Ifx\_IntLkUpFixIBaseMap\_<InTypeMn><InTypeMn>\_<Out

0x0A0 uint8 Ifx\_IntLkUpFixIMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8, const uint8 \*, uint8, uint8,

0x0A1 uint16 Ifx\_IntLkUpFixIMap\_u16u16\_u16 ( uint16, uint16, uint16, uint16, const uint16 \*,

0x0A2 sint8 Ifx\_IntLkUpFixIMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8, const sint8 \*, sint8, sint8,

0x0A3 sint16 Ifx\_IntLkUpFixIMap\_s16s16\_s16 ( sint16, sint16, sint16, sint16, const sint16 \*,

)

Xin Input value for X axis

Yin Input value for Y axis

*Return value* <OutType> Entry point of the result array

Nx Number to X axis samples

Ny Number to Y axis samples

Val\_array Pointer to the result axis distribution array

OffsetX Offset of the first sampling value for X-axis

IntervalX represents X-axis distribution point interval

OffsetY Offset of the first sampling value for Y-axis

IntervalY represents Y-axis distribution point interval

*Description* This routine returns respective entry value of the result distribution array at

X and Y axis distribution points shall be calculated based on Offset and Interval val-

position Xin and Yin based on below equations.

*Service ID [hex]* 0x0B4 to 0x0B7

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

ues.

⌋()

*(inout)* None

*(out)* None

*Available via* Ifx.h

**[SWS\_Ifx\_00237]**⌈

**[SWS\_Ifx\_00238]**⌈ Index calculation:

X\_array[index] = offsetX + index \* IntervalX Y\_array[index] = offsetY + index \* IntervalY

If Offset = 10, Interval = 2 and N = 5 then,

BaseIndex = IndexX \* Ny + indexY

axis = {10, 12, 14, 16, 18} (applicable to X and Y axis)

62 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*Routine ID[hex]*

**[SWS\_Ifx\_00240]**⌈

**[SWS\_Ifx\_00241]**⌈

**[SWS\_Ifx\_00242]**⌈ If Xin < X\_array[0], then

**[SWS\_Ifx\_00243]**⌈

**[SWS\_Ifx\_00244]**⌈ If Yin < Y\_array[0], then

**[SWS\_Ifx\_00245]**⌈

**[SWS\_Ifx\_00246]**⌈

**[SWS\_Ifx\_00247]**⌈

indexY = Ny - 1

If Yin > Y\_array[Ny-1], then

The minimum value of Nx and Ny shall be 1

Here is the list of implemented routines.

uint8, uint8, uint8)

sint8, sint8)

\*, uint16, uint16, uint16, uint16)

sint16, sint16, sint16, sint16)

<span id="page-62-0"></span>**8.5.3 Record layouts for interpolation routines**

indexX = Nx - 1

indexY = 0

If Xin > X\_array[Nx-1], then

indexX = 0

Return Value = Val\_array [BaseIndex]

Result = Val\_array [BaseIndex]

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

63 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

*Routine prototype*

0x0B4 uint8 Ifx\_IntLkUpFixIBaseMap\_u8u8\_u8 ( uint8, uint8, uint8, uint8, const uint8 \*, uint8,

0x0B5 uint16 Ifx\_IntLkUpFixIBaseMap\_u16u16\_u16 ( uint16, uint16, uint16, uint16, const uint16

0x0B6 sint8 Ifx\_IntLkUpFixIBaseMap\_s8s8\_s8 ( sint8, sint8, sint8, sint8, const sint8 \*, sint8, sint8,

0x0B7 sint16 Ifx\_IntLkUpFixIBaseMap\_s16s16\_s16 ( sint16, sint16, sint16, sint16, const sint16 \*,

Record layout specifies calibration data serialization in the ECU memory which describes the shape of the characteristics. Single record layout can be referred by multiple instances of interpolation ParameterDataPrototype. Record layouts can be nested particular values refer to the particular property of the object. With different properties of

Due to optimization, the orientation of map values in memory is different depending

1. If the "X" and "Y" inputs are not swapped then, values "Val" of maps have to be in

2. If the "X" and "Y" inputs are swapped then, values "Val" of maps have to be in

According to ASAM standard [ASAM MCD-2MC Version 1.5.1 and 1.6], COL-UMN\_DIR and ROW\_DIR are formats of storing map values (Val[]) and more infor-

Below table specifies record layouts supported for distributed interpolation routines.

**Record layout Name Element1 Element2** Distr\_s8 sint8 N sint8 X[] Distr\_u8 uint8 N uint8 X[] Distr\_s16 sint16 N sint16 X[] Distr\_u16 uint16 N uint16 X[]

**Table: Record layouts for distributed interpolation routines**⌋ ()

Below table specifies record layouts supported for integrated interpolation routines.

**Name Element1 Element2 Element3 Element4 Element5**

 IntCur\_u8\_u8 uint8 N uint8 X[] uint8 Val[] IntCur\_u8\_u16 uint8 N uint8 X[] uint16 Val[] IntCur\_u8\_s8 uint8 N uint8 X[] sint8 Val[] IntCur\_u8\_s16 uint8 N uint8 X[] sint16 Val[] IntCur\_u16\_u8 uint16 N uint16 X[] uint8 Val[] IntCur\_u16\_u16 uint16 N uint16 X[] uint16 Val[] IntCur\_u16\_s8 uint16 N uint16 X[] sint8 Val[]

Cur\_u8 uint8 Val[] Cur\_u16 uint16 Val[] Cur\_s8 sint8 Val[] Cur\_s16 sint16 Val[] Map\_u8 uint8 Val[] Map\_u16 uint16 Val[] Map\_s8 sint8 Val[] Map\_s16 sint16 Val[]

record layouts it is possible to specify complex objects.

<span id="page-63-0"></span>**8.5.3.1 Record layouts for map values**

mation can be found in ASAM standard.

**8.5.3.2 Record layout definitions**

COLUMN\_DIR order.

ROW\_DIR order.

**[SWS\_Ifx\_00185]** ⌈

**[SWS\_Ifx\_00186]** ⌈ **S.No Record Layout** 

on the usage of the inputs. See [section 8.4.2.](#page-18-0)

64 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

 IntCur\_u16\_s16 uint16 N uint16 X[] sint16 Val[] IntCur\_s8\_u8 sint8 N sint8 X[] uint8 Val[] IntCur\_s8\_u16 sint8 N sint8 X[] uint16 Val[] IntCur\_s8\_s8 sint8 N sint8 X[] sint8 Val[] IntCur\_s8\_s16 sint8 N sint8 X[] sint16 Val[] IntCur\_s16\_u8 sint16 N sint16 X[] uint8 Val[] IntCur\_s16\_u16 sint16 N sint16 X[] uint16 Val[] IntCur\_s16\_s8 sint16 N sint16 X[] sint8 Val[] IntCur\_s16\_s16 sint16 N sint16 X[] sint16 Val[]

 IntMap\_u8u8\_u8 uint8 Nx uint8 Ny uint8 X[] uint8 Y[] uint8 Val[] IntMap\_u8u8\_u16 uint8 Nx uint8 Ny uint8 X[] uint8 Y[] uint16 Val[] IntMap\_u8u8\_s8 uint8 Nx uint8 Ny uint8 X[] uint8 Y[] sint8 Val[] IntMap\_u8u8\_s16 uint8 Nx uint8 Ny uint8 X[] uint8 Y[] sint16 Val[] IntMap\_u8s8\_u8 uint8 Nx uint8 Ny uint8 X[] sint8 Y[] uint8 Val[] IntMap\_u8s8\_u16 uint8 Nx uint8 Ny uint8 X[] sint8 Y[] uint16 Val[] IntMap\_u8s8\_s8 uint8 Nx uint8 Ny uint8 X[] sint8 Y[] sint8 Val[] IntMap\_u8s8\_s16 uint8 Nx uint8 Ny uint8 X[] sint8 Y[] sint16 Val[] IntMap\_u16u8\_u8 uint16 Nx uint16 Ny uint16 X[] uint8 Y[] uint8 Val[] IntMap\_u16u8\_u16 uint16 Nx uint16 Ny uint16 X[] uint8 Y[] uint16 Val[] IntMap\_u16u8\_s8 uint16 Nx uint16 Ny uint16 X[] uint8 Y[] sint8 Val[] IntMap\_u16u8\_s16 uint16 Nx uint16 Ny uint16 X[] uint8 Y[] sint16 Val[] IntMap\_u16u16\_u8 uint16 Nx uint16 Ny uint16 X[] uint16 Y[] uint8 Val[] IntMap\_u16u16\_u16 uint16 Nx uint16 Ny uint16 X[] uint16 Y[] uint16 Val[] IntMap\_u16u16\_s8 uint16 Nx uint16 Ny uint16 X[] uint16 Y[] sint8 Val[] IntMap\_u16u16\_s16 uint16 Nx uint16 Ny uint16 X[] uint16 Y[] sint16 Val[] IntMap\_u16s8\_u8 uint16 Nx uint16 Ny uint16 X[] sint8 Y[] uint8 Val[] IntMap\_u16s8\_u16 uint16 Nx uint16 Ny uint16 X[] sint8 Y[] uint16 Val[] IntMap\_u16s8\_s8 uint16 Nx uint16 Ny uint16 X[] sint8 Y[] sint8 Val[] IntMap\_u16s8\_s16 uint16 Nx uint16 Ny uint16 X[] sint8 Y[] sint16 Val[] IntMap\_u16s16\_u8 uint16 Nx uint16 Ny uint16 X[] sint16 Y[] uint8 Val[] IntMap\_u16s16\_u16 uint16 Nx uint16 Ny uint16 X[] sint16 Y[] uint16 Val[] IntMap\_u16s16\_s8 uint16 Nx uint16 Ny uint16 X[] sint16 Y[] sint8 Val[] IntMap\_u16s16\_s16 uint16 Nx uint16 Ny uint16 X[] sint16 Y[] sint16 Val[] IntMap\_s8s8\_u8 sint8 Nx sint8 Ny sint8 X[] sint8 Y[] uint8 Val[] IntMap\_s8s8\_u16 sint8 Nx sint8 Ny sint8 X[] sint8 Y[] uint16 Val[] IntMap\_s8s8\_s8 sint8 Nx sint8 Ny sint8 X[] sint8 Y[] sint8 Val[] IntMap\_s8s8\_s16 sint8 Nx sint8 Ny sint8 X[] sint8 Y[] sint16 Val[] IntMap\_s16u8\_u8 sint16 Nx sint16 Ny sint16 X[] uint8 Y[] uint8 Val[] IntMap\_s16u8\_s8 sint16 Nx sint16 Ny sint16 X[] uint8 Y[] sint8 Val[] IntMap\_s16u8\_u16 sint16 Nx sint16 Ny sint16 X[] uint8 Y[] uint16 Val[] IntMap\_s16u8\_s16 sint16 Nx sint16 Ny sint16 X[] uint8 Y[] sint16 Val[] IntMap\_s16s8\_u8 sint16 Nx sint16 Ny sint16 X[] sint8 Y[] uint8 Val[] IntMap\_s16s8\_u16 sint16 Nx sint16 Ny sint16 X[] sint8 Y[] uint16 Val[] IntMap\_s16s8\_s8 sint16 Nx sint16 Ny sint16 X[] sint8 Y[] sint8 Val[] IntMap\_s16s8\_s16 sint16 Nx sint16 Ny sint16 X[] sint8 Y[] sint16 Val[] IntMap\_s16s16\_u8 sint16 Nx sint16 Ny sint16 X[] sint16 Y[] uint8 Val[] IntMap\_s16s16\_u16 sint16 Nx sint16 Ny sint16 X[] sint16 Y[] uint16 Val[] IntMap\_s16s16\_s8 sint16 Nx sint16 Ny sint16 X[] sint16 Y[] sint8 Val[]

 FixIntCur\_u8\_u8 uint8 N uint8 Val[] FixIntCur\_u16\_u16 uint16 N uint16 Val[] FixIntCur\_s8\_s8 sint8 N sint8 Val[] FixIntCur\_s16\_s16 sint16 N sint16 Val[]

 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

 IntMap\_s16s16\_s16 sint16 Nx sint16 Ny sint16 X[] sint16 Y[] sint16 Val[] IntMap\_u8u16\_u8 uint8 Nx uint8 Ny uint8 X[] uint16 Y[] uint8 Val[] IntMap\_u8u16\_u16 uint8 Nx uint8 Ny uint8 X[] uint16 Y[] uint16 Val[] IntMap\_u8u16\_s8 uint8 Nx uint8 Ny uint8 X[] uint16 Y[] sint8 Val[] IntMap\_u8u16\_s16 uint8 Nx uint8 Ny uint8 X[] uint16 Y[] sint16 Val[] IntMap\_u8s16\_u8 uint8 Nx uint8 Ny uint8 X[] sint16 Y[] uint8 Val[] IntMap\_u8s16\_u16 uint8 Nx uint8 Ny uint8 X[] sint16 Y[] uint16 Val[] IntMap\_u8s16\_s8 uint8 Nx uint8 Ny uint8 X[] sint16 Y[] sint8 Val[] IntMap\_u8s16\_s16 uint8 Nx uint8 Ny uint8 X[] sint16 Y[] sint16 Val[] IntMap\_s8u8\_u8 sint8 Nx sint8 Ny sint8 X[] uint8 Y[] uint8 Val[] IntMap\_s8u8\_u16 sint8 Nx sint8 Ny sint8 X[] uint8 Y[] uint16 Val[] IntMap\_s8u8\_s8 sint8 Nx sint8 Ny sint8 X[] uint8 Y[] sint8 Val[] IntMap\_s8u8\_s16 sint8 Nx sint8 Ny sint8 X[] uint8 Y[] sint16 Val[] IntMap\_s8s16\_u8 sint8 Nx sint8 Ny sint8 X[] sint16 Y[] uint8 Val[] IntMap\_s8s16\_u16 sint8 Nx sint8 Ny sint8 X[] sint16 Y[] uint16 Val[] IntMap\_s8s16\_s8 sint8 Nx sint8 Ny sint8 X[] sint16 Y[] sint8 Val[] IntMap\_s8s16\_s16 sint8 Nx sint8 Ny sint8 X[] sint16 Y[] sint16 Val[] IntMap\_s8u16\_u8 sint8 Nx sint8 Ny sint8 X[] uint16 Y[] uint8 Val[] IntMap\_s8u16\_u16 sint8 Nx sint8 Ny sint8 X[] uint16 Y[] uint16 Val[] IntMap\_s8u16\_s8 sint8 Nx sint8 Ny sint8 X[] uint16 Y[] sint8 Val[] IntMap\_s8u16\_s16 sint8 Nx sint8 Ny sint8 X[] uint16 Y[] sint16 Val[] IntMap\_s16u16\_u8 sint16 Nx sint16 Ny sint16 X[] uint16 Y[] uint8 Val[] IntMap\_s16u16\_u16 sint16 Nx sint16 Ny sint16 X[] uint16 Y[] uint16 Val[] IntMap\_s16u16\_s8 sint16 Nx sint16 Ny sint16 X[] uint16 Y[] sint8 Val[] IntMap\_s16u16\_s16 sint16 Nx sint16 Ny sint16 X[] uint16 Y[] sint16 Val[]

 FixIntMap\_u8\_u8 uint8 Nx uint8 Ny uint8 Val[] FixIntMap\_u16\_u16 uint16 Nx uint16 Ny uint16 Val[] FixIntMap\_s8\_s8 sint8 Nx sint8 Ny sint8 Val[] FixIntMap\_s16\_s16 sint16 Nx sint16 Ny sint16 Val[]

<span id="page-65-0"></span>**8.6 Examples of use of functions**

mentioned record layouts.

<span id="page-65-2"></span><span id="page-65-1"></span>**8.7 Version API**

**[SWS\_Ifx\_00815]**⌈

**8.7.1 Ifx\_GetVersionInfo**

*Service Name* Ifx\_GetVersionInfo

*Syntax* void Ifx\_GetVersionInfo (

None

 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

**Table: Record layouts for integrated interpolation routines**⌋ ()

Note: As mentioned in in [chapter 8.4,](#page-17-1) interpolation routines optimization is achieved by swaping X and Y axis during function call for Call-back notifications for below

From Map\_u8u16\_u8 (S. No 61) to Map\_s16u16\_s16 (S. No 84)

Std\_VersionInfoType\* versioninfo

*(out)* versioninfo Pointer to where to store the version information of this module. Format according [BSW00321]

⌋(SRS\_BSW\_00407, SRS\_BSW\_00003, SRS\_BSW\_00318, SRS\_BSW\_00321)

If source code for caller and callee of Ifx\_GetVersionInfo is available, the Ifx library should realize Ifx\_GetVersionInfo as a macro defined in the module's header file.⌋

*Description* Returns the version information of this library.

Vendor specific version numbers (SRS\_BSW\_00407).

(SRS\_BSW\_00407, SRS\_BSW\_00411)

The Ifx library does not have scheduled routines.

<span id="page-66-0"></span>**8.8 Call-back notifications**

<span id="page-66-1"></span>**8.9 Scheduled routines**

<span id="page-66-2"></span>**8.10Expected Interfaces**

<span id="page-66-3"></span>**8.10.1 Mandatory Interfaces**

The version information of a BSW module generally contains:

)

*Service ID [hex]* 0xff

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* Ifx.h

**[SWS\_Ifx\_00816]** ⌈

*Parameters* 

*Parameters* 

Module Id Vendor Id

None.

None

None

67 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<span id="page-67-0"></span>**8.10.2 Optional Interfaces**

<span id="page-67-1"></span>**8.10.3 Configurable interfaces**

None

None

68 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<span id="page-68-0"></span>**9 Sequence diagrams**

Not applicable.

69 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

**[SWS\_Ifx\_00814]** ⌈ The standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-9-3) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modules [\[1\].](#page-9-4) ⌋ (SRS\_BSW\_00402, SRS\_BSW\_00374,

**[SWS\_Ifx\_00818]** ⌈ The Ifx library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of er-

However, a library vendor is allowed to add specific configuration options concerning

library implementation, e.g. for resources consumption optimization.

Additional module-specific published parameters are listed below if applicable.

<span id="page-69-0"></span>**10 Configuration specification**

<span id="page-69-1"></span>**10.1Published Information**

<span id="page-69-2"></span>**10.2Configuration option**

ror shall not be configurable.⌋ (SRS\_LIBS\_00001)

SRS\_BSW\_00379)

70 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -

<span id="page-70-0"></span>**11 Not applicable requirements**

(SRS\_BSW\_00448)

**[SWS\_Ifx\_00999]** ⌈ These requirements are not applicable to this specification. ⌋

71 of 71 Document ID 396: AUTOSAR\_SWS\_IFXLibrary - AUTOSAR confidential -