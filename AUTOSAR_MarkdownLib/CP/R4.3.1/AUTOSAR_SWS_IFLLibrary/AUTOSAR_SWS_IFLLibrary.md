Editorial changes

 Section 2 has been revisited to update Default Error Tracer instead of

SWS\_Ifl\_00209 which already exist

SWS\_Ifl\_00210 & SWS\_Ifl\_00224

Updated Record layouts definitions

 Updated SWS\_Ifl\_00001 for naming convention under Section 5.1, File

Updated valid range for float32 in

Development Error tracer. Updated IFL document to support MISRA 2012 standard. (Removed

redundant statements in

SWS\_SRS document)

SRS\_BSW\_General (SRS\_BSW\_00437) & (SRS\_BSW\_00448) for

requirements.

Structure

for SWS\_Ifx\_00170

Table 1 of Section 8.1

in SWS\_BSW document and

Updated the correct reference to

1 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

**Document Change History**

Document Title Specification of Floating Point

Interpolation Routines

**Modified:**

**Modified:**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 398

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

ence in section 3.1

SWS\_Ifl\_00025

Ifl\_IpoMap function

curve interpolation

eterDataPrototype

ported by library

structure pointer

corrected.

Initial Release

/ support removed for

Editorial changes

lation

fact'

ma version

IFL RecordLayout Blueprint refer-

The usage of const is updated in

SWS\_Ifl\_00010, SWS\_Ifl\_00021 &

IFL Blueprint modified for the sche-

Corrected array-out-of-bounds for

 Corrected the formula for integrated map interpolation and map interpo-

Corrected array out-of-bounds for

Corrected for 'DependencyOnArti-

 Error classification support and definition removed as DET call not sup-

Configuration parameter description

XXX\_GetVersionInfo routine. XXX\_GetVersionInfo routine name

DPSearch function optimised using

Removal of normalised functions

CalprmElementPrototype to Param-

 Modified the reference to nonexistant metamodel element-

function parameters for

Serial numbers in Section 3.2

**Document Change History**

**Added:**

**Modified:**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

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

3 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

8.10.2 [Optional Interfaces..................................................................................](#page-26-4) 27 8.10.3 [Configurable interfaces...........................................................................](#page-26-5) 27

9 Sequence diagrams [..........................................................................................](#page-27-0) 28

10 [Configuration specification.............................................................................](#page-28-0) 29

11 Not applicable requirements [..........................................................................](#page-29-0) 30

10.1 Published Information [................................................................................](#page-28-1) 29 10.2 [Configuration option...................................................................................](#page-28-2) 29

5 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

The interpolation library contains the following routines:

time.

**A U T O S A R**

**L I B**

> Distributed data point search and interpolation Integrated data point search and interpolation

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Basic Software**

**Runtime Environment (RTE)**

**Application Layer**

**Figure : Layered architecture**

**ECU Hardware**

This specification specifies the functionality, API and the configuration of the AU-TOSAR library dedicated to interpolation and lookup routines for floating point values.

All routines are re-entrant. They may be used by multiple runnables at the same

and below figure shows position of AUTOSAR library in layered architecture.

6 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

Acronyms and abbreviations, which have a local scope and therefore are not con-

f32 Mnemonic for the float32, specified in AUTOSAR\_SWS\_PlatformTypes

s16 Mnemonic for the sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for the sint32, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for the sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for the uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for the uint32, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for the uint8, specified in AUTOSAR\_SWS\_PlatformTypes

tained in the AUTOSAR glossary, must appear in a local glossary.

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description*

IFL Interpolation Floating point Library

DET Default Error Tracer ROM Read only memory hex Hexadecimal Rev Revision

Mn Mnemonic Lib Library

*Abbreviation /* 

*Acronym*

7 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

<span id="page-7-1"></span><span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-4"></span>[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_MemoryMapping.pdf

**3.2 Related standards and norms**

[5] Basic Software Module Description Template,

[4] Specification of ECU Configuration,

[6] Specification of Platform Types,

[7] Specification of Standard Types,

AUTOSAR\_SRS\_Libraries.pdf

[9] Specification of Memory Mapping,

[10] IFL\_RecordLayout\_Blueprint,

[8] Requirement on Libraries,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-7-2"></span>AUTOSAR\_MOD\_IFL\_RecordLayout\_Blueprint.arxml

[11] ISO/IEC 9899:1990 Programming Language – C

<span id="page-7-3"></span>[3] General Requirements on Basic Software Modules,

**3.1 Input documents** 

8 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

<span id="page-8-1"></span><span id="page-8-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

**4.1 Limitations**

<span id="page-8-2"></span>No limitations.

No restrictions.

9 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

<span id="page-9-1"></span><span id="page-9-0"></span>**5 Dependencies to other modules**

**[SWS\_Ifl\_00001]** ⌈The Ifl module shall provide the following files:

the Ifl library specification ⌋ (SRS\_LIBS\_00005)

below options and there is no restriction to follow the same.

2.2 Group by routine family: eg.: Ifl\_IpoMap.c 2.3 Group by method family: eg.: Ifl\_Ipo.c etc.

eg.: Ifl\_IntIpoMap\_f32f32\_f32.c etc.

eg.: Ifl.c.

options.

C files, Ifl\_<name>.c used to implement the library. All C files shall be prefixed

Header file Ifl.h provides all public function prototypes and types defined by

**5.1 File structure**

with 'Ifl\_'.

10 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

Option 3 : <Name> can be removed so that single C file shall contain all Ifl functions,

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in case of some

**Figure : File structure**

Implementation & grouping of routines with respect to C files is recommended as per

Option 1 : <Name> can be function name providing one C file per function,

2.1 Group by object family: eg.:Ifl\_IpoCur.c, Ifl\_DPSearch.c

2.4 Group by other methods: (individual grouping allowed)

Option 2 : <Name> can have common name of group of functions:

**Requirement Description Satisfied by**

SRS\_BSW\_00003 All software modules shall provide version and identifica-

SRS\_BSW\_00007 All Basic SW Modules written in C language shall conform to the MISRA C 2012 Standard.

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the fol-

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler and

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file shall provide version numbers in the header file

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software Mod-

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00374 All Basic Software Modules shall provide a readable

SRS\_BSW\_00379 All software modules shall provide a module identifier in

SRS\_BSW\_00407 Each BSW module shall provide a function to read out the

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a nam-

SRS\_BSW\_00437 Memory mapping shall provide the possibility to define

SRS\_BSW\_00448 Module SWS shall not contain requirements from Other

SRS\_LIBS\_00001 The functional behavior of each library functions shall not

SRS\_LIBS\_00002 A library shall be operational before all BSW modules and

SRS\_LIBS\_00005 Each library shall provide one header file with its public

SRS\_LIBS\_00013 The error cases, resulting in the check at runtime of the

SRS\_LIBS\_00015 It shall be possible to configure the microcontroller so that the library code is shared between all callers

value of input parameters, shall be listed in SWS

startup

Modules

interface

be configurable

application SW-Cs

module vendor identification

lowing data types instead of native C data types

ules shall be enumerated according specific rules

placed and organized in a standard type header file

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Ifl\_00212

the header file and in the module XML description file.

SRS\_BSW\_00402 Each module shall provide version information SWS\_Ifl\_00214

ing rule for enabling/disabling the existence of the API

version information of a dedicated module implementation

RAM segments which are not to be initialized during

SRS\_LIBS\_00003 A library shall be operational until the shutdown SWS\_Ifl\_00201

SRS\_LIBS\_00017 Usage of macros should be avoided SWS\_Ifl\_00207 SRS\_LIBS\_00018 A library function may only call library functions SWS\_Ifl\_00208

<span id="page-10-0"></span>**6 Requirements traceability**

tion information

platform independent

11 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_Ifl\_00215

SWS\_Ifl\_00209

SWS\_Ifl\_00212

SWS\_Ifl\_00213

SWS\_Ifl\_00215

SWS\_Ifl\_00215

SWS\_Ifl\_00211

SWS\_Ifl\_00214

SWS\_Ifl\_00214

SWS\_Ifl\_00215, SWS\_Ifl\_00216

SWS\_Ifl\_00216

SWS\_Ifl\_00210

SWS\_Ifl\_00224

SWS\_Ifl\_00218

SWS\_Ifl\_00200

SWS\_Ifl\_00001

SWS\_Ifl\_00217, SWS\_Ifl\_00219

SWS\_Ifl\_00206

12 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

**[SWS\_Ifl\_00223]** ⌈No error classification definition as DET call not supported by li-

**[SWS\_Ifl\_00219]** ⌈Error detection: Function should check at runtime (both in production and development code) the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the function specification. All the error cases shall be listed in SWS and the function should return a specified value (in SWS) that is not configurable. This value is dependant of the function and the error case so it is determined case by

If values passed to the routines are not valid and out of the function specification,

<span id="page-12-3"></span>or a negative number of samples of an axis distribution is passed to a routine.

**[SWS\_Ifl\_00217]** ⌈The functions shall not call the DET for error notification. ⌋

**[SWS\_Ifl\_00200]** ⌈Ifl library shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or

**[SWS\_Ifl\_00201]** ⌈Ifl library shall not require a shutdown operation phase. ⌋

Ifl API can be directly called from BSW modules or SWC. No port definition is re-

The statement 'Ifl.h' shall be placed by the developer or an application code genera-

then such error are not detected. ⌋ (SRS\_LIBS\_00013)

EcuM, thus the library shall be ready. ⌋ (SRS\_LIBS\_00002)

E.g. If passed value > 32 for a bit-position

**7.4 Initialization and shutdown**

<span id="page-12-1"></span><span id="page-12-0"></span>**7 Functional specification**

**7.1 Error classification**

**7.2 Error detection** 

**7.3 Error notification** 

<span id="page-12-4"></span>(SRS\_LIBS\_00013)

<span id="page-12-5"></span>(SRS\_LIBS\_00003)

**7.5 Using Library API**

quired. It is a pure function call.

tor but not by the RTE generator

<span id="page-12-2"></span>brary⌋ ( )

case.

13 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-DependencyOnArtifact in the

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where

**[SWS\_Ifl\_00206]** ⌈The Ifl library shall be implemented in a way that the code can be

**[SWS\_Ifl\_00207]** ⌈Usage of macros should be avoided. The function should be declared as function or inline function. Macro #define should not be used. ⌋

**[SWS\_Ifl\_00208]** ⌈A library function can call other library functions because all library functions shall be re-entrant. A library function shall not call any BSW modules

**[SWS\_Ifl\_00209]** ⌈The library, written in C programming language, should conform

**[SWS\_Ifl\_00210]** ⌈Each AUTOSAR library Module implementation <library>\*.c and <library>\*.h shall map their code to memory sections using the AUTOSAR memory

**[SWS\_Ifl\_00211]** ⌈Each AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR integer data types and/or the standard return, shall include the

**[SWS\_Ifl\_00212]** ⌈All AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be compliant only with a platform. ⌋ (SRS\_BSW\_00304,

**[SWS\_Ifl\_00213]** ⌈All AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be compliant

only with a platform. eg. #pragma, typeof etc. ⌋ (SRS\_BSW\_00306)

shared among callers in different memory partitions. ⌋ (SRS\_LIBS\_00015)

BSW/SWC template.

<span id="page-13-0"></span>they are integrated.

(SRS\_LIBS\_00017)

to the MISRA C Standard.

⌋ (SRS\_BSW\_00007)

SRS\_BSW\_00378)

**7.6 Library implementation**

functions, e.g. the DET. ⌋ (SRS\_LIBS\_00018)

mapping mechanism. ⌋ (SRS\_BSW\_00437)

header file Std\_Types.h. ⌋ (SRS\_BSW\_00348)

Please refer to SWS\_BSW\_00115 for more details.

14 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

**[SWS\_Ifl\_00220]** ⌈If input value is less than first distribution entry then first value of the distribution array shall be returned or used in the interpolation routines. If input value is greater than last distribution entry then last value of the distribution array

**[SWS\_Ifl\_00221]** ⌈Axis distribution passed to Ifl routines shall have strong monoto-

shall be returned or used in the interpolation routines. ⌋ ( )

ny sequence. ⌋ ( )

15 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

<span id="page-15-1"></span><span id="page-15-0"></span>**8 Routine specification**

*Header file Imported Type*

used in the library routine names.

As a convention in the rest of the document:

*Name:* Ifl\_DPResultF32\_Type

<span id="page-15-2"></span>**8.2 Type definitions**

*Type:* Structure

Structure definition: **[SWS\_Ifl\_00005]** ⌈

⌋ ()

means Type Mnemonic for Input )

(using <InTypeMn1> or <OutType>).

In this chapter, all types included from the following files are listed:

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus in order to improve the portability of the software these types are defined in PlatformTypes.h [AUTOSAR\_SWS\_PlatformTypes]. The following mnemonic are

signed 32-Bit sint32 s32 [ -2147483648, 2147483647 ]

32-Bit float32 f32 [-3.4028235E38,

**Table 1: Mnemonic for Base Types**

mnemonics will be used in the name of the routines (using <InType> that

The real type will be used in the description of the prototypes of the routines

**Size Platform Type Mnemonic Range** unsigned 8-Bit boolean NA [ TRUE, FALSE ] signed 8-Bit sint8 s8 [ -128, 127 ] signed 16-Bit sint16 s16 [ -32768, 32767 ]

unsigned 8-Bit uint8 u8 [ 0, 255 ] unsigned 16-Bit uint16 u16 [ 0, 65535 ] unsigned 32-Bit uint32 u32 [ 0, 4294967295 ]

Std\_Types.h sint8, uint8, sint16, uint16, sint32, uint32, float32

the integer types will vary between implementations.

**8.1 Imported types** 

16 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

float32 Ratio Data point ratio

*Element:* uint32 Index Data point index

*Description:* Structure used for data point search for index and ratio

AUTOSAR CP Release 4.3.1

3.4028235E38]

Ifl\_DPResultF32\_Type structure shall not be read/write/modified by the user directly.

The routines described in this library may be realized as regular routines or inline functions. For ROM optimization purposes, it is recommended that the c routines be realized as individual source files so they may be linked in on an as-needed basis.

Some routines can be replaced by the combination of a limiting routine and a rou-

For example, depending on the target, two types of optimization can be done: Some routines can be replaced by another routine using integer promotion.

**[SWS\_Ifl\_00006]**⌈

<span id="page-16-0"></span>⌋()

Only Ifl routines shall have access to this structure.

**8.3 Comment about rounding**

Two types of rounding can be applied: Results are 'rounded off', it means:

Results are rounded towards zero. 0 <= X < 1 rounded to 0 -1 < X <= 0 rounded to 0

tine with a different signature.

 0 <= X < 0.5 rounded to 0 0.5 <= X < 1 rounded to 1 -0.5 < X <= 0 rounded to 0 -1 < X <= -0.5 rounded to -1

<span id="page-16-1"></span>**8.4 Comment about routines optimized for target**

17 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

1 0

*x x x x*

0

<span id="page-17-0"></span>**8.5 Interpolation routines definitions**

where: X is the input value x0 = data point before X x1 = data point after X

Val Data points

Original curve

Linear interpolation

y0 = value at x0 y1 = value at x1

shown below.

struct

Example :

one array for all elements :

{ uint32 N = 5;

} Curve\_f32;

one structure for all elements :

where, number of samples = 5

 float32 X[] ={0.0,10.0,26.0,36.0,64.0}; float32 Y[] ={1.0,12.0,17.0,11.0,6.0};

X axis distribution = 0.0 to 64.0 Y axis distribution = 1.0 to 6.0

Interpolation between two given points is calculated as shown below.

*result y y y*

0 1 0 ( )

**Figure : Linear interpolation**

Data point arrays can be grouped as one array or one structure for all elements as

float32 Curve\_f32 []={5,0.0,10.0,26.0,36.0,64.0,1.0,12.0,17.0,11.0,6.0};

18 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

float32 Ifl\_IntIpoCur\_f32\_f32 (15, Curve\_f32[0], &Curve\_f32[1], &Curve\_f32[6]); float32 Ifl\_IntIpoCur\_f32\_f32 (15, Curve\_f32.N, &Curve\_f32.X, &Curve\_f32.Y);

Interpolation routines accepts arguments separately to support above scenarios. Routine call example is given below for array and structure grouping respectively.

AUTOSAR CP Release 4.3.1

X

Interpolation can be calculated in two ways as shown below: 1. Distributed data point search and interpolation 2. Integrated data point search and interpolation

<span id="page-18-0"></span>**8.5.1 Distributed data point search and interpolation**

float32 Xin, uint32 N,

and map interpolation.

**[SWS\_Ifl\_00010]** ⌈

*Service ID[hex]:* 0x001

*Parameters (in):*

*out):*

⌋ ()

⌋()

*Parameters (in-*

**[SWS\_Ifl\_00011]**⌈

X\_array[index + 1]).

If Xin = 20.0 then dpResult ->Index = 1

**[SWS\_Ifl\_00012]**⌈

dpResult ->Index = index

*Return value:* None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-18-1"></span>**8.5.1.1 Data Point Search**

*Service name:* Ifl\_DPSearch\_f32

)

None

*Syntax:* void Ifl\_DPSearch\_f32(

In this interpolation method data point search (e.g. index and ratio) is calculated using routine Ifl\_DPSearch\_f32 which returns result structure Ifl\_DPResultF32\_Type. It contains index and ratio information. This result can be used by curve interpolation

Ifl\_DPResultF32\_Type\* dpResult,

const float32\* X\_array

Xin Input value

*Parameters (out):* dpResult Pointer to the result structure

For a given array float32 X[] ={0.0,10.0,26.0,36.0,64.0};

dpResult ->Ratio = (20.0 - 10.0) / (26.0 - 10.0) = 0.625

return respective index and ratio as 0.0.

N Number of samples

Returned Index shall be the lowest index for which (X\_array[index] < Xin <

If the input value matches with one of the distribution array values, then

dpResult ->Ratio = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index])

X\_array Pointer to distribution array

*Description:* This routine searches the position of input Xin within the given distribution array X\_array, and returns index and ratio necessary for interpolation.

19 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

If Input Xin == X\_array[index], then

dpResult ->Ratio = 0.0

**[SWS\_Ifl\_00013]**⌈

**[SWS\_Ifl\_00014]**⌈

**[SWS\_Ifl\_00015]**⌈

**[SWS\_Ifl\_00016]**⌈

**[SWS\_Ifl\_00017]**⌈

**[SWS\_Ifl\_00021]** ⌈

*Service ID[hex]:* 0x004

*Parameters (in-*

*Parameters (out):* None

*out):*

⌋ ()

dpResult->Ratio = 0.0

Ifl\_DPResultF32\_Type

<span id="page-19-0"></span>**8.5.1.2 Curve interpolation**

*Service name:* Ifl\_IpoCur\_f32

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

*Syntax:* float32 Ifl\_IpoCur\_f32(

*Parameters (in):* dpResult Data point search result

*Return value:* float32 Result of the Interpolation

interpolation for curve.

dpResult ->Index = N - 1 dpResult ->Ratio = 0.0

The minimum value of N shall be 1

dpResult ->Index = 0 dpResult ->Ratio = 0.0

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

dpResult ->Index = index (Index of the set point)

If (Xin < X\_array[0]), then return first index of an array and ratio = 0.0

If (Xin > X\_array[N-1]), then return last index of an array and ratio = 0.0

If X\_array[Index+1] == X\_array[Index], then the Ratio shall be zero.

This routine returns index and ratio through the structure of type

20 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

*Description:* Based on searched index and ratio information, this routine calculates and returns

const Ifl\_DPResultF32\_Type\* dpResult,

Val\_array Pointer to the result distribution array

const float32\* Val\_array

Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index]) \* dpResult->Ratio

Do not call this routine until you have searched the axis using the Ifl\_DPSearch routine. Only then it is ensured that the search result (Ifl\_DPResultF32\_Type) contains

> const Ifl\_DPResultF32\_Type\* dpResultX, const Ifl\_DPResultF32\_Type\* dpResultY,

dpResultX Data point search result for x axis dpResultY Data point search result for y axis

Val\_array Pointer to result distribution array

*Description:* Based on searched indices and ratios information using the Ifl\_DPSearch\_f32

Based on searched indices and ratios information using the Ifl\_DPSearch\_f32 rou-

tine, this routine calculates and returns the interpolation result for map.

BaseIndex = dpResultX->Index \* num\_value + dpResultY->Index

Result = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

routine, this routine calculates and returns the interpolation result for map.

num\_value Number of y axis points

**[SWS\_Ifl\_00022]**⌈

**[SWS\_Ifl\_00180]**⌈

**[SWS\_Ifl\_00025]** ⌈

valid data and is not used uninitialized.

*Syntax:* float32 Ifl\_IpoMap\_f32(

uint32 num\_value,

*Return value:* float32 Result of the Interpolation

const float32\* Val\_array

<span id="page-20-0"></span>**8.5.1.3 Map interpolation**

*Service ID[hex]:* 0x005

*Parameters (in):*

*out):*

⌋ ()

else

*Parameters (in-*

**[SWS\_Ifl\_00026]**⌈

if (dpResultX->Ratio == 0) if (dpResultY->Ratio == 0)

Result = Val\_array [BaseIndex]

 LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

*Parameters (out):* None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Ifl\_IpoMap\_f32

)

None

else

⌋()

⌋()

index = dPResult->Index if dPResult->Ratio == 0.0 Result = Val\_array[index]

21 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

else

else

⌋()

⌋()

**[SWS\_Ifl\_00181]**⌈

**[SWS\_Ifl\_00030]** ⌈

*Service ID[hex]:* 0x006

*Parameters (in):*

*out):*

⌋ ()

<span id="page-21-1"></span>⌋()

*Parameters (in-*

**[SWS\_Ifl\_00031]**⌈

*Parameters (out):* None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

if (dpResultY->Ratio == 0)

LowerX = Val\_array [BaseIndex]

 LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

valid data and is not used uninitialized.

<span id="page-21-0"></span>**8.5.1.4 Single point interpolation**

*Service name:* Ifl\_Interpolate\_f32

)

None

*Return value:* float32 Iterpolated value

Result = Value1 + (Coef \* (Value2 - Value1))

ratio) and interpolation for curve, map.

following equation.

**8.5.2 Integrated data point search and interpolation**

UpperX = Val\_array [BaseIndex + num\_value]

 LowerY = Val\_array [BaseIndex + num\_value] UpperY = Val\_array [BaseIndex + num\_value + 1]

*Syntax:* float32 Ifl\_Interpolate\_f32(

float32 Value1, float32 Value2, float32 Coef

Coef Interpolation coefficient.

Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

LowerX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio

 UpperX = LowerY + (UpperY - LowerY) \* dpResultY->Ratio Result = LowerX + (UpperX - LowerX) \* dpResultX->Ratio

Do not call this routine until you have searched the axis using the Ifl\_DPSearch routine. Only then it is ensured that the search result (Ifl\_DPResultF32\_Type) contains

> Value1 First value to be used in the interpolation. Value2 Second value to be used in the interpolation.

*Description:* Returns the result of the linear interpolation (Result), determined according to the

22 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

In this method of interpolation, single routine does data point search (e.g. Index and

<span id="page-22-0"></span>**8.5.2.1 Integrated curve interpolation** 

*Syntax:* float32 Ifl\_IntIpoCur\_f32\_f32(

float32 X\_in, uint32 N,

const float32\* X\_array, const float32\* Val\_array

X\_in Input value

*Return value:* float32 Result of the Interpolation

the respective Y array element indicated by the index.

RatioX = (Xin - X\_array[index]) / (X\_array [index+1] - X\_array [index]) Result = Val\_array[index] + (Val\_array[index+1] - Val\_array[index])\*RatioX

N Number of samples X\_array Pointer to X distribution Val\_array Pointer to Y values

*Description:* This routine calculates interpolation of a curve at position Xin using below equa-

index = minimum value of integer index if (X\_array[index] < Xin < X\_array[index+1])

If the input value matches with one of the distribution array values, then result will be

*Service name:* Ifl\_IntIpoCur\_f32\_f32

)

None

tion.

**[SWS\_Ifl\_00035]** ⌈

*Service ID[hex]:* 0x010

*Parameters (in):*

*out):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

⌋()

*Parameters (in-*

**[SWS\_Ifl\_00036]**⌈

**[SWS\_Ifl\_00037]**⌈

**[SWS\_Ifl\_00038]**⌈

**[SWS\_Ifl\_00039]**⌈

**[SWS\_Ifl\_00040]**⌈

If Xin < X\_array[0], then Result = Val\_array[0]

If Xin > X\_array[N-1], then Result = Val\_array[N-1]

The minimum value of N shall be 1

If (Xin == X\_array[index]), Result = Val\_array[index]

*Parameters (out):* None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

23 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

<span id="page-23-0"></span>**8.5.2.2 Integrated map interpolation** 

*Service name:* Ifl\_IntIpoMap\_f32f32\_f32

)

None

equations.

LowerX = LowerY + (UpperY - LowerY) \* RatioY

UpperX = LowerY + (UpperY - LowerY) \* RatioY

Result = LowerX + (UpperX - LowerX) \* RatioX

BaseIndex = IndexX \* Ny + indexY LowerY = Val\_array [BaseIndex] UpperY = Val\_array [BaseIndex + 1]

LowerY = Val\_array [BaseIndex + Ny] UpperY = Val\_array [BaseIndex + Ny + 1]

*Service ID[hex]:* 0x011

*Parameters (in):*

*Parameters (in-*

**[SWS\_Ifl\_00042]**⌈

*Parameters (out):* None

*out):*

⌋ ()

⌋()

**[SWS\_Ifl\_00043]**⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* float32 Ifl\_IntIpoMap\_f32f32\_f32( float32 Xin, float32 Yin, uint32 Nx, uint32 Ny,

> const float32\* X\_array, const float32\* Y\_array, const float32\* Val\_array

Xin Input value for X axis Yin Input value for Y axis Nx Number of X axis intervals Ny Number of Y axis intervals

*Return value:* float32 Result of the Map Interpolation

X\_array Pointer to the X axis distribution array Y\_array Pointer to the Y axis distribution array Val\_array Pointer to the result axis distribution array

*Description:* This routine calculates Interpolation of a map at position X and Y using below

indexX = minimum value of index if (X\_array[indexX] < Xin < X\_array[indexX+1]) indexY = minimum value of index if (Y\_array[indexY] < Yin < Y\_array[indexY+1])

RatioX = (Xin - X\_array[indexX]) / (X\_array [indexX+1] - X\_array [indexX]) RatioY = (Yin - Y\_array[indexY]) / (Y\_array [indexY+1] - Y\_array [indexY])

**[SWS\_Ifl\_00041]** ⌈

24 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+1] - Val\_array[BaseIndex]) \*

If (Xin == X\_array[indexX]) and (Y\_array[indexY] < Yin < Y\_array[indexY+1])

If (Yin == Y\_array[indexY]) and (X\_array[indexX] < Xin < X\_array[indexX+1])

If (Xin == X\_array[indexX]) and (Yin == Y\_array[indexY])

Result = Val\_array [BaseIndex] + (Val\_array [BaseIndex+Ny] - Val\_array[BaseIndex])

RatioY ⌋()

\* RatioX

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

<span id="page-24-0"></span>⌋()

**[SWS\_Ifl\_00044]**⌈

**[SWS\_Ifl\_00045]**⌈

**[SWS\_Ifl\_00046]**⌈

**[SWS\_Ifl\_00047]**⌈

**[SWS\_Ifl\_00048]**⌈

**[SWS\_Ifl\_00049]**⌈

**[SWS\_Ifl\_00050]**⌈

indexY = Ny - 1, RatioY = 0.0

indexY = 0, RatioY = 0.0

If Yin < Y\_array[0], then

If Yin > Y\_array[Ny-1], then

The minimum value of N shall be 1

**8.5.3 Record layouts for interpolation routines**

erties of record layouts it is possible to specify complex objects.

indexX = Nx - 1, RatioX = 0.0

indexX = 0, RatioX = 0.0

If Xin < X\_array[0], then

If Xin > X\_array[Nx-1], then

Result = Val\_array [BaseIndex]

25 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

Record layout specifies calibration data serialization in the ECU memory which describes the shape of the characteristics. Single record layout can be referred by multiple instances of interpolation ParameterDataPrototype. Record layouts can be nested particular values refer to the particular property of the object. With different prop-

<span id="page-25-0"></span>**8.5.3.1 Record layout definitions**

Curve\_f32 float32 Val[] Map\_f32 float32 Val[]

Distr\_f32 uint32 N float32 X[]

<span id="page-25-1"></span>**8.6 Examples of use of functions**

IntCurve\_f32\_f32 uint32 N float32 X[] float32 Val[]

**[SWS\_Ifl\_00170]** ⌈

<span id="page-25-3"></span><span id="page-25-2"></span>**8.7 Version API**

**[SWS\_Ifl\_00215]** ⌈

*Service ID[hex]:* 0xff

*Return value:* None

**8.7.1 Ifl\_GetVersionInfo**

*Service name:* Ifl\_GetVersionInfo

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None *Parameters (in-*

)

None

(SRS\_BSW\_00407, SRS\_BSW\_00411)

*Description:* Returns the version information of this library.

Vendor specific version numbers (SRS\_BSW\_00407).

The version information of a BSW module generally contains:

*Syntax:* void Ifl\_GetVersionInfo(

⌋ ( )

None

*out):*

Module Id Vendor Id

**[SWS\_Ifl\_00216]** ⌈

Below table specifies record layouts supported for interpolation routines.

**Record layout Name Element1 Element2 Element3 Element4 Element5**

IntMap\_f32f32\_f32 uint32 Nx uint32 Ny float32 X[] float32 Y[] float32 Val[]

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module. Format according [BSW00321]

⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003, SRS\_BSW\_00318, SRS\_BSW\_00321)

26 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

If source code for caller and callee of Ifl\_GetVersionInfo is available, the Ifl library should realize Ifl\_GetVersionInfo as a macro defined in the module's header file. ⌋

<span id="page-26-0"></span>**8.8 Call-back notifications**

**8.9 Scheduled routines**

**8.10Expected Interfaces**

**8.10.1 Mandatory Interfaces**

**8.10.2 Optional Interfaces**

**8.10.3 Configurable interfaces**

<span id="page-26-2"></span>The Ifl library does not have scheduled routines.

<span id="page-26-1"></span>None

<span id="page-26-3"></span>None

<span id="page-26-4"></span>None

<span id="page-26-5"></span>None

None

27 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

<span id="page-27-0"></span>**9 Sequence diagrams**

Not applicable.

28 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

**[SWS\_Ifl\_00214]** ⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-7-3) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modules [\[1\].](#page-7-4) ⌋ (SRS\_BSW\_00402, SRS\_BSW\_00374,

**[SWS\_Ifl\_00218]** ⌈The Ifl library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of er-

However, a library vendor is allowed to add specific configuration options concerning

library implementation, e.g. for resources consumption optimization.

<span id="page-28-2"></span>Additional module-specific published parameters are listed below if applicable.

<span id="page-28-1"></span><span id="page-28-0"></span>**10 Configuration specification**

**10.1Published Information**

**10.2Configuration option**

ror shall not be configurable. ⌋ (SRS\_LIBS\_00001)

SRS\_BSW\_00379)

29 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -

**[SWS\_Ifl\_00224]** ⌈These requirements are not applicable to this specification.⌋

<span id="page-29-0"></span>**11 Not applicable requirements**

(SRS\_BSW\_00448 )

30 of 30 Document ID 398: AUTOSAR\_SWS\_IFLLibrary - AUTOSAR confidential -