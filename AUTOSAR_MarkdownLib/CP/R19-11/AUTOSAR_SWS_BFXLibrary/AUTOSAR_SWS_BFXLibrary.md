1 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Bit Handling

Routines

Editorial changes

Editorial changes

ment format

ShiftCnt Clarifications

SWS\_Bfx\_00204

Removal of the requirement

Updation of MISRA violation com-

 Updation of unspecified value range for BitPn, BitStartPn, BitLn and

ment

"u8".

Final to published

Changed Document Status from

Addition of 64bit handling require-

Addition on mnemonic for boolean as

**Date Release Changed by Change Description**

Release Management

Release

Release

Release

Management

Management

Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 399

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

 Updated SWS\_Bfx\_00017 for the return type of Bfx\_GetBit function from

 Updated chapter 8.1 for the definition of bit addressing and updated the examples of Bfx\_SetBit, Bfx\_ClrBit,

Bfx\_CopyBit, Bfx\_PutBits, Bfx\_PutBit Updated SWS\_Bfx\_00017 for the return type of Bfx\_GetBit function from 1 and 0 to TRUE and FALSE without

comments provided for the examples

1 and 0 to TRUE and FALSE

Bfx\_GetBit, Bfx\_SetBits,

changing the formula

boolean

declarations Editoral changes

Editoral changes

fication

Bit Api.

Editorial changes

to boolean.

functions to C-files

 Updated SWS\_Bfx\_00011 and SWS\_Bfx\_00022 for the review

In Table 2, replaced Boolean with

 In SWS\_Bfx\_00029, in example replaced BFX\_GetBits\_u16u8u8\_u16 with Bfx\_GetBits\_u16u8u8\_u16

Correct usage of const in function

Improve description of how to map

Improve the definition of error classi-

Change return value of Test Bit API

Change number of parameter in Put

Improve memory map handling.

**Document Change History**

**Date Release Changed by Change Description**

Management

Release

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Release

Release

Release

Management

Management

Management

Administration

2 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

 Requirements described with more clarity for 'Bit Shift and Rotate' op-

 Table correction for PutBit routines. 'Copy Bit routine' interfaces correct-

 Error classification support and definition removed as DET call not sup-

Configuration parameter description /

abbreviation to "Default Error Tracer"

 Signature for necessary Bit handling functions optimized for easy usage Bit handling on all signed variables

Additional bit handling functions in-

XXX\_GetVersionInfo routine. Renaming of the term DET in the

**Document Change History**

erations

ported by library

eliminated

troduced

Initial Release

support removed for

ed.

**Date Release Changed by Change Description**

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

4 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

7 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

.

**A U T O S A R**

**L I B**

the application.

AUTOSAR Library routines are the part of system services in AUTOSAR architecture

**Basic Software**

**Runtime Environment (RTE)**

**Application Layer**

**Figure: Layered Architecture**

**ECU Hardware**

Bfx routines specification specifies the functionality, API and the configuration of the AUTOSAR library for BIT functionality dedicated to fixed-point arithmetic routines

All bit functions are re-entrant and can handle several simultaneous requests from

and below figure shows position of AUTOSAR library in layered architecture.

8 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

DET Default Error Tracer

Bfx Short name for Bitfield functions for fixed point

*Abbreviation / Acronym:*

Acronyms and abbreviations, which have a local scope and therefore are not con-

tained in the AUTOSAR glossary, must appear in a local glossary.

u8 Short name for uint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Short name for uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Short name for uint32, specified in AUTOSAR\_SWS\_PlatformTypes s8 Short name for sint8, specified in AUTOSAR\_SWS\_PlatformTypes s16 Short name for sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Short name for sint32, specified in AUTOSAR\_SWS\_PlatformTypes boolean Boolean data type, specified in AUTOSAR\_SWS\_PlatformTypes

9 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-4"></span>[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

[4] Specification of ECU Configuration,

[6] Specification of Platform Types,

[7] Specification of Standard Types,

AUTOSAR\_SRS\_Libraries.pdf

[9] Specification of Memory Mapping, AUTOSAR\_SWS\_MemoryMapping

[10] Software Component Template,

[11] Specification of C Implementation Rules, AUTOSAR\_TR\_CImplementationRules.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

[10] ISO/IEC 9899:1990 Programming Language – C

[8] Requirement on Libraries,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[5] AUTOSAR Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplateSoftware

<span id="page-8-3"></span>[3] General Requirements on Basic Software Modules,

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-9-1"></span>**4.1 Limitations**

<span id="page-9-2"></span>No limitations

No restrictions

11 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

ing to one of the options described below.⌋()

2.1 Group by object family: eg.:Bfx\_set.c, Bfx\_get.c 2.2 Group by routine family: eg.: Bfx\_bit8.c,Bfx\_bit16.c etc.

**[SWS\_Bfx\_00220]** ⌈ The Bfx module shall provide the following files:

the BFX library specification ⌋(SRS\_LIBS\_00005)

C files, Bfx\_<name>.c used to implement the library. All C files shall be pre-

⌈ Implementation & grouping of routines with respect to C files shall be done accord-

Option 3 : <Name> can be removed so that single C file shall contain all Bfx func-

Using above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Depending on the tool-chain linking on demand can be pos-

Option 1 : <Name> can be function name providing one C file per function,

Option 2 : <Name> can have common name of group of functions:

2.4 Group by other methods: (individual grouping allowed)

Header file Bfx.h provides all public function prototypes and types defined by

<span id="page-10-1"></span>**5.1 File structure**

**[SWS\_Bfx\_00222]** 

eg.: Bfx\_setbit.c etc.

tions, eg.: Bfx.c.

sible or not.

fixed with 'Bfx'.

SWS\_Bfx\_00209

SWS\_Bfx\_00212

SWS\_Bfx\_00213

SWS\_Bfx\_00302

SWS\_Bfx\_00302

SWS\_Bfx\_00999

SWS\_Bfx\_00314

SWS\_Bfx\_00200

SWS\_Bfx\_00220

SWS\_Bfx\_00216

SWS\_Bfx\_00206

SWS\_Bfx\_00208, SWS\_Bfx\_00217

12 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-11-0"></span>**6 Requirements traceability**

types

file

implementation

Other Modules

public interface

SWS

ers

of the API

**Requirement Description Satisfied by**

the following data types instead of native C data

be placed and organized in a standard type header

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Bfx\_00212

out the version information of a dedicated module

a naming rule for enabling/disabling the existence

SRS\_LIBS\_00003 A library shall be operational until the shutdown SWS\_Bfx\_00201

SRS\_LIBS\_00007 Using a library should be documented SWS\_Bfx\_00205

of the value of input parameters, shall be listed in

so that the library code is shared between all call-

SRS\_LIBS\_00017 Usage of macros should be avoided SWS\_Bfx\_00207 SRS\_LIBS\_00018 A library function may only call library functions SWS\_Bfx\_00203,

SRS\_BSW\_00007 All Basic SW Modules written in C language shall

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall

SRS\_BSW\_00407 Each BSW module shall provide a function to read

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply

SRS\_BSW\_00448 Module SWS shall not contain requirements from

SRS\_LIBS\_00001 The functional behavior of each library functions shall not be configurable

SRS\_LIBS\_00002 A library shall be operational before all BSW modules and application SW-Cs

SRS\_LIBS\_00005 Each library shall provide one header file with its

SRS\_LIBS\_00013 The error cases, resulting in the check at runtime

SRS\_LIBS\_00015 It shall be possible to configure the microcontroller

conform to the MISRA C 2012 Standard.

13 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

**[SWS\_Bfx\_00203]** ⌈ Bfx API can be directly called from BSW modules or SWC. No

port definition is required. It is a pure function call. ⌋(SRS\_LIBS\_00018)

**[SWS\_Bfx\_00223]**: ⌈ No error classification definition – like Det error IDs – shall be

**[SWS\_Bfx\_00216]** ⌈ Error detection: Function should check at runtime (both in production and in development code) the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the function specification. All the error cases shall be listed in SWS and the function should return a specified value (in SWS) that is not configurable. This value is dependant of the function and the error case so it is determined case by

If values passed to the library routines are not in valid range, out of boundary condition and out of the function specification, then such error are not detected in the li-

**[SWS\_Bfx\_00217]** ⌈ A library function can only call library functions: The functions

**[SWS\_Bfx\_00200]** ⌈ Bfx library shall not require initialization phase. A library function may be called at the very first step of ECU initialization, e.g. even by the OS or

**[SWS\_Bfx\_00201]** ⌈ Bfx library shall not require a shutdown operation phase.

<span id="page-12-4"></span>shall not call the DET in case of error. ⌋(SRS\_LIBS\_00018)

EcuM, thus the library shall be ready. ⌋(SRS\_LIBS\_00002)

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-1"></span>**7.1 Error classification**

<span id="page-12-2"></span>supported by library.⌋ ()

**7.2 Error detection** 

<span id="page-12-3"></span>brary routines ⌋(SRS\_LIBS\_00013)

**7.4 Initialization and shutdown**

**7.3 Error notification** 

<span id="page-12-5"></span>⌋(SRS\_LIBS\_00003)

**7.5 Using Library API**

case.

**[SWS\_Bfx\_00205]** ⌈ Using a library should be documented. if a BSW module or a SWC uses a Library, the developer should add an Implementation-

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where

**[SWS\_Bfx\_00206]** ⌈ The Bfx library shall be implemented in a way that the code

**[SWS\_Bfx\_00207]** ⌈ Usage of macros must be avoided in the context of Library. The library function must be declared as function or as inline function and Macro #de-

**[SWS\_Bfx\_00208]** ⌈ A library function shall not call any BSW module functions, e.g. the DET. A library function can call any other library functions since all library functions are re-entrant but not BSW module functions, as they may not be re-entrant

**[SWS\_Bfx\_00209]** ⌈ The library, written in C programming language, should confirm

**[SWS\_Bfx\_00212]** ⌈ All AUTOSAR library Modules should use the AUTOSAR data types (Integers, Boolean) instead of native C data types, unless this library is clearly identified to be compliant only with a platform. ⌋(SRS\_BSW\_00304,

**[SWS\_Bfx\_00213]** ⌈ All AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library clearly identified to be compli-

**[SWS\_Bfx\_00214]** ⌈ All Bit Library modules shall avoid handling user faults and val-

can be shared among callers in different memory partitions. ⌋(SRS\_LIBS\_00015)

DependencyOnArtifact in the BSW/SWC template.

<span id="page-13-0"></span>they are integrated. ⌋(SRS\_LIBS\_00007)

fine should not be used. ⌋( SRS\_LIBS\_00017)

Please refer to SWS\_BSW\_00115 for more details.

ant only with a platform. ⌋(SRS\_BSW\_00348)

ues outside specified range. ⌋()

**7.6 Library implementation**

⌋(SRS\_LIBS\_00018)

⌋(SRS\_BSW\_00007)

SRS\_BSW\_00378)

to the MISRA C Standard.

14 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

15 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

Mnemonics will be used in the name of the routines (using <InTypeMn1> that

**sint32** [ -2147483648, 2147483647 ]

**Table 2: Ranges for Base Types**

<span id="page-14-0"></span>**8 API specification**

*Header file Imported Type*

shall be interpreted as \_u8 only.

In this chapter, all types included from the following modules are listed:

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software, these types are defined in Platform\_Types.h [6]. The following mnemonic are used in the library routine names.

The naming convention for the api's with boolean return type/parameter type is given

If there is no boolean data type present in the return type/parameter type then \_u8

**Size Platform Type Mnemonic**

**Table 1: Base Types**

As described in [6], the ranges for each of the base types are shown in Table 2.

**Base Type Range**

**boolean** [TRUE,FALSE]

**sint16** [ -32768, 32767 ] **uint32** [ 0, 4294967295 ]

**uint8** [ 0, 255 ] **sint8** [ -128, 127 ] **uint16** [ 0, 65535 ]

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

unsigned 8-Bit boolean u8 signed 8-Bit sint8 s8 signed 16-Bit sint16 s16 signed 32-Bit sint32 s32 unsigned 8-Bit uint8 u8 unsigned 16-Bit uint16 u16 unsigned 32-Bit uint32 u32

Std\_Types.h boolean, sint8, uint8, sint16, uint16, sint32, uint32

the integer types will vary between implementations.

as \_u8 which shall be interpreted as \_b. (Boolean)

<span id="page-14-1"></span>**8.1 Imported types** 

**Note:** 

The real type will be used in the description of the prototypes of the routines

The functions described in this library may be realized as regular functions or as a ,

The bit position of the lowest significant bit is defined as 0(zero)

<span id="page-15-0"></span>The bit field length is defined as the number of bits.

**8.3 Comment about functions optimized for target**

void Bfx\_SetBit\_<TypeMn>u8 (

<Type>\* Data, uint8 BitPn

(using <InType> or <OutType>).

The bit addressing for the document is

**8.4 Bit functions definitions**

*Service Name* Bfx\_SetBit\_<TypeMn>u8

)

*Parameters (in)* BitPn Bit position

position.

*out)* Data Pointer to input data

*Service ID [hex]* 0x01 to 0x03

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (out)* None

*Return value* None

*Available via* Bfx.h

*Parameters (in-*

⌋()

**8.2 Type definitions**

<span id="page-15-1"></span>None

<span id="page-15-2"></span>inline functions

<span id="page-15-3"></span>**8.4.1 Bfx\_SetBit**

**[SWS\_Bfx\_00001]**⌈

*Syntax*

16 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Description* This function shall set the logical status of input data as '1' at the requested bit

**[SWS\_Bfx\_00002]**⌈ Expected functionality:

For Example: Data = 10001010b

⌋()

<span id="page-16-0"></span>⌋

*Syntax*

\*Data = \*Data | (0x01 << BitPn)

The Data will be updated to 10001110b

*Service Name* Bfx\_ClrBit\_<TypeMn>u8

)

*Parameters (in)* BitPn Bit position

bit position.

*out)* Data Pointer to input data

*Service ID [hex]* 0x06 to 0x08

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (out)* None

*Return value* None

*Available via* Bfx.h

⌋()

*Parameters (in-*

Bfx\_SetBit\_u8u8(&Data, 2)

List of implemented functions

**[SWS\_Bfx\_00008]** ⌈

**8.4.2 Bfx\_ClrBit**

**[SWS\_Bfx\_00010]**⌈

*Function ID[hex]*

17 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Description* This function shall clear the logical status of the input data to '0' at the requested

**Function prototype Maximum value of BitPn**

0x001 void Bfx\_SetBit\_u8u8(uint8\*, uint8) 7 0x002 void Bfx\_SetBit\_u16u8(uint16\*, uint8) 15 0x003 void Bfx\_SetBit\_u32u8(uint32\*, uint8) 31 0x004 void Bfx\_SetBit\_u64u8(uint64\*, uint8) 63

void Bfx\_ClrBit\_<TypeMn>u8 (

<Type>\* Data, uint8 BitPn

*Function prototype Maximum value of BitPn*

**[SWS\_Bfx\_00011]**⌈ Expected functionality:

For Example: Data = 10001010b

⌋()

<span id="page-17-0"></span>⌋()

*Syntax*

\*Data = (\*Data & ~(0x01 << BitPn))

The Data will be updated to 10001000b

*Service Name* Bfx\_GetBit\_<InTypeMn>u8\_u8

)

*Service ID [hex]* 0x0a to 0x0c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (in-*

*out)* None

*Parameters (out)* None

*Available via* Bfx.h

⌋()

<InType> Data, uint8 BitPn

*Return value* boolean Bit Status

position.

0x006 void Bfx\_ClrBit\_u8u8(uint8\*, uint8) 7 0x007 void Bfx\_ClrBit\_u16u8(uint16\*, uint8) 15 0x008 void Bfx\_ClrBit\_u32u8(uint32\*, uint8) 31 0x009 void Bfx\_ClrBit\_u64u8(uint64\*, uint8) 63

boolean Bfx\_GetBit\_<InTypeMn>u8\_u8 (

Data Input data

BitPn Bit position

Bfx\_ClrBit\_u8u8(&Data, 1)

List of implemented functions

**[SWS\_Bfx\_00015]** ⌈

**8.4.3 Bfx\_GetBit**

**[SWS\_Bfx\_00016]**⌈

*Function ID[hex]*

18 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Description* This function shall return the logical status of the input data for the requested bit

*Function prototype maximum value of BitPn*

19 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

**[SWS\_Bfx\_00017]**⌈

Result = FALSE, else

**[SWS\_Bfx\_00020]** ⌈

<span id="page-18-0"></span>**8.4.4 Bfx\_SetBits**

*Service Name* Bfx\_SetBits\_<TypeMn>u8u8u8

)

*Service ID [hex]* 0x20 to 0x22

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

<Type>\* Data, uint8 BitStartPn, uint8 BitLn, uint8 Status

**[SWS\_Bfx\_00021]**⌈

*Syntax*

*Function ID[hex]*

Bfx\_GetBit\_u8u8(10001010b, 1)

List of implemented functions

For Example:

returns TRUE

⌋()

⌋()

Result = TRUE, ((Data & (0x01 << BitPn)) != 0)

0x00A boolean Bfx\_GetBit\_u8u8\_u8(uint8,uint8) 7 0x00B boolean Bfx\_GetBit\_u16u8\_u8(uint16,uint8) 15 0x00C boolean Bfx\_GetBit\_u32u8\_u8(uint32,uint8) 31 0x00D boolean Bfx\_GetBit\_u64u8\_u8(uint64,uint8) 63

void Bfx\_SetBits\_<TypeMn>u8u8u8 (

BitStartPn Start bit position

BitLn Bit field length

Status Status value

*(inout)* Data Pointer to input data

*Parameters* 

⌋()

*(out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00022]**⌈

**[SWS\_Bfx\_00025]**⌈

0x021 void

0x022 void

0x023 void

<span id="page-19-0"></span>⌋()

**Bfx\_GetBits**

*Syntax*

**[SWS\_Bfx\_00028]**⌈

*Function ID[hex]*

Data = 1110100000000111b

List of implemented functions:

Bfx\_SetBits\_u16u8u8u8(&Data, 5, 5, 1)

The Data will be updated to 1110101111100111b

< BitLn >

15 14 13 12 11 10 9 - 2 1 0 1 1 1 0 1 0 0 0 0 0 0

0x020 void Bfx\_SetBits\_u8u8u8u8(uint8\*,

Bfx\_SetBits\_u16u8u8u8(uint16\*,

Bfx\_SetBits\_u32u8u8u8(uint32\*,

Bfx\_SetBits\_u64u8u8u8(uint64\*,

*Service Name* Bfx\_GetBits\_<TypeMn>u8u8\_<TypeMn>

<Type> Data, uint8 BitStartPn,

uint8 BitLn

)

uint8, uint8, uint8)

uint8, uint8, uint8)

uint8, uint8, uint8)

uint8, uint8, uint8)

*Function prototype Maximum* 

For Example:

20 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<Type> Bfx\_GetBits\_<TypeMn>u8u8\_<TypeMn> (

*Description* This function shall set the input data as '1' or '0' as per 'Status' value starting from

⌋()

*value of BitLn*

*Maximum value of BitStartPn*

8 7 8

16 15 16

32 31 32

64 63 64

*Maximum value for BitStartPn + BitLn*

'BitStartPn' for the length 'BitLn'.

<BitStartPn>

*Service ID [hex]* 0x26 to 0x28

*Sync/Async* Synchronous

Data Input data

*Return value* <Type> Bit field sequence

the length of 'BitLn'.

15 14 13 12 11 10 9 - 2 1 0 1 1 1 0 1 0 0 0 1 1 1

Bfx\_GetBits\_u16u8u8\_u16(1110100000000111b, 9, 5)

BitStartPn < BitLn >

Bfx\_GetBits\_u16u8u8\_u16(uint16,uint8,uint8)

Bfx\_GetBits\_u32u8u8\_u32(uint32,uint8,uint8)

Bfx\_GetBits\_u64u8u8\_u64(uint64,uint8,uint8)

BitStartPn Start bit position

BitLn Bit field length

*Description* This function shall return the Bits of the input data starting from 'BitStartPn' for

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (in-*

*out)* None

*Parameters (out)* None

*Available via* Bfx.h

**[SWS\_Bfx\_00029]**⌈

For Example:

returns 0000000000010100b

List of implemented functions:

**[SWS\_Bfx\_00034]** ⌈

0x027 uint16

0x028 uint32

0x029 uint64

*Function ID[hex]*

⌋()

⌋()

⌋()

21 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Function prototype Maximum* 

0x026 uint8 Bfx\_GetBits\_u8u8u8\_u8(uint8,uint8,uint8) 8 7 8

*value of BitLn*

*Maximum value of BitStartPn*

16 15 16

32 31 32

64 63 64

*Maximum value for BitStartPn + BitLn*

22 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Description* This function shall set the data to logical status '1' as per the corresponding Mask

bits when set to value 1 and remaining bits will retain their original values.

*Function prototype*

<span id="page-21-0"></span>**8.4.5 Bfx\_SetBitMask**

)

*[hex]* 0x2a to 0x2c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Bfx\_SetBitMask\_<TypeMn><TypeMn>

<Type>\* Data, <Type> Mask

*(in)* Mask Mask used to set bits

*(inout)* Data Pointer to input data

0X02A void Bfx\_SetBitMask\_u8u8(uint8\*, uint8) 0X02B void Bfx\_SetBitMask\_u16u16(uint16\*, uint16) 0X02C void Bfx\_SetBitMask\_u32u32(uint32\*, uint32) 0x02D void Bfx\_SetBitMask\_u64u64(uint64\*, uint64)

void Bfx\_SetBitMask\_<TypeMn><TypeMn> (

**[SWS\_Bfx\_00035]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

*(out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00036]**⌈ Expected functionality: \*Data = \*Data | Mask

**[SWS\_Bfx\_00038]**⌈

*Function ID[hex]*

List of implemented functions:

23 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Description* This function shall clear the logical status to '0' for the input data for all the bit

This function shall clear the data to logical status '0' as per the corresponding mask

bits value when set to 1. The remaining bits shall retain their original values.

<span id="page-22-0"></span>**8.4.6 Bfx\_ClrBitMask**

*Service Name* Bfx\_ClrBitMask\_<TypeMn><TypeMn>

*Parameters (in)* Mask Mask value

*out)* Data Pointer to input data

positions as per the mask.

*Function prototype*

0x030 void Bfx\_ClrBitMask\_u8u8(uint8\*, uint8)

)

*Service ID [hex]* 0x30 to 0x32

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00040]**⌈

Expected functionality: \*Data = \*Data & ~Mask

**[SWS\_Bfx\_00045]** ⌈

*Function ID[hex]*

List of implemented functions:

*Parameters (in-*

*Parameters* 

⌋()

⌋()

<Type>\* Data, <Type> Mask

void Bfx\_ClrBitMask\_<TypeMn><TypeMn> (

**[SWS\_Bfx\_00039]**⌈

*Syntax*

0x031 void Bfx\_ClrBitMask\_u16u16(uint16\*, uint16) 0x032 void Bfx\_ClrBitMask\_u32u32(uint32\*, uint32) 0x033 void Bfx\_ClrBitMask\_u64u64(uint64\*, uint64)

⌋()

24 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

25 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Function prototype*

<span id="page-24-0"></span>**8.4.7 Bfx\_TstBitMask**

)

*[hex]* 0x36 to 0x38

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* Bfx.h

**[SWS\_Bfx\_00047]**⌈

**[SWS\_Bfx\_00050]** ⌈

*Function ID[hex]*

For example:

*Service Name* Bfx\_TstBitMask\_<InTypeMn><InTypeMn>\_u8

<InType> Data, <InType> Mask

*Return value* boolean Value

Bfx\_TstBitMask\_u8u8\_u8(10010011b,10010000b) returns TRUE.

0x036 boolean Bfx\_TstBitMask\_u8u8\_u8(uint8,uint8) 0x037 boolean Bfx\_TstBitMask\_u16u16\_u8(uint16,uint16) 0x038 boolean Bfx\_TstBitMask\_u32u32\_u8(uint32,uint32) 0x039 boolean Bfx\_TstBitMask\_u64u64\_u8(uint64,uint64)

Result = TRUE, ((Data & Mask) == Mask)

Result = FALSE, all other case

List of implemented functions:

boolean Bfx\_TstBitMask\_<InTypeMn><InTypeMn>\_u8 (

*Description* This function shall return TRUE, if all bits defined in Mask value are set in the input Data value. In all other cases this function shall return FALSE.

Data Input data

Mask Mask value

**[SWS\_Bfx\_00046]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

⌋()

⌋()

⌋()

26 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

27 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-26-0"></span>**8.4.8 Bfx\_TstBitLnMask**

)

*[hex]* 0x3a to 0x3c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* Bfx.h

**[SWS\_Bfx\_00055]** ⌈

*Function ID[hex]*

List of implemented functions:

*Service Name* Bfx\_TstBitLnMask\_<InTypeMn><InTypeMn>\_u8

Data Input data

Mask Mask value

*Description* This function makes a test on the input data and if at least one bit is set as per the

mask, then the function shall return TRUE, otherwise it shall return FALSE.

*Function prototype*

<InType> Data, <InType> Mask

*Return value* boolean Data

0x03A boolean Bfx\_TstBitLnMask\_u8u8\_u8(uint8,uint8) 0x03B boolean Bfx\_TstBitLnMask\_u16u16\_u8(uint16,uint16) 0x03C boolean Bfx\_TstBitLnMask\_u32u32\_u8(uint32,uint32) 0x03D boolean Bfx\_TstBitLnMask\_u64u64\_u8(uint64,uint64)

boolean Bfx\_TstBitLnMask\_<InTypeMn><InTypeMn>\_u8 (

**[SWS\_Bfx\_00051]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

⌋()

⌋()

28 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

29 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-28-0"></span>**8.4.9 Bfx\_TstParityEven**

)

*Service ID [hex]* 0x40 to 0x42

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* Bfx.h

**[SWS\_Bfx\_00060]** ⌈

*Function ID[hex]*

List of implemented functions:

*Service Name* Bfx\_TstParityEven\_<InTypeMn>\_u8

<InTypeMn> Data

*Parameters (in)* Data Input Data

*Return value* boolean Status

0x040 boolean Bfx\_TstParityEven\_u8\_u8(uint8) 0x041 boolean Bfx\_TstParityEven\_u16\_u8(uint16) 0x042 boolean Bfx\_TstParityEven\_u32\_u8(uint32) 0x043 boolean Bfx\_TstParityEven\_u64\_u8(uint64)

turn TRUE, otherwise it returns FALSE.

boolean Bfx\_TstParityEven\_<InTypeMn>\_u8 (

*Description* This function tests the number of bits set to 1. If this number is even, it shall re-

*Function prototype*

**[SWS\_Bfx\_00056]**⌈

*Syntax*

*Parameters* 

*Parameters* 

⌋()

⌋()

30 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

31 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-30-0"></span>**8.4.10 Bfx\_ToggleBits**

*Service Name* Bfx\_ToggleBits\_<TypeMn>

)

*Service ID [hex]* 0x46 to 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (out)* None

*Return value* None

*Available via* Bfx.h

List of implemented functions:

0x046 void Bfx\_ToggleBits\_u8(uint8\*) 0x047 void Bfx\_ToggleBits\_u16(uint16\*) 0x048 void Bfx\_ToggleBits\_u32(uint32\*) 0x049 void Bfx\_ToggleBits\_u64(uint64\*)

**[SWS\_Bfx\_00065]** ⌈

*Function ID[hex]*

void Bfx\_ToggleBits\_<TypeMn> (

*Description* This function toggles all the bits of data (1's Complement Data).

*Function prototype*

<Type>\* Data

*Parameters (inout)* Data Pointer to input data

**[SWS\_Bfx\_00061]**⌈

*Syntax*

⌋()

⌋()

32 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

33 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-32-0"></span>**8.4.11 Bfx\_ToggleBitMask**

)

*Parameters (in)* Mask Mask

*Service ID [hex]* 0x4a to 0x4c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00069]** ⌈

*Function ID[hex]*

List of implemented functions:

⌋()

⌋()

*Parameters (in-*

*Service Name* Bfx\_ToggleBitMask\_<TypeMn><TypeMn>

<Type>\* Data, <Type> Mask

*out)* Data Pointer to input data

enabled and set to 1.

0x04A void Bfx\_ToggleBitMask\_u8u8(uint8\*, uint8) 0x04B void Bfx\_ToggleBitMask\_u16u16(uint16\*, uint16) 0x04C void Bfx\_ToggleBitMask\_u32u32(uint32\*, uint32) 0x04D void Bfx\_ToggleBitMask\_u64u64(uint64\*, uint64)

void Bfx\_ToggleBitMask\_<TypeMn><TypeMn> (

*Description* This function toggles the bits of data when the corresponding bit of the mask is

*Function prototype*

**[SWS\_Bfx\_00066]**⌈

*Syntax*

34 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

35 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

This function shall shift data to the right by ShiftCnt. The most significant bit (leftmost bit) is replaced by a '0' bit and the least significant bit (right-most bit) is dis-

*Function prototype Maximum value of ShiftCnt*

<span id="page-34-0"></span>**8.4.12 Bfx\_ShiftBitRt**

*Service Name* Bfx\_ShiftBitRt\_<TypeMn>u8

)

*[hex]* 0x50 to 0x52

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<Type>\* Data, uint8 ShiftCnt

*(in)* ShiftCnt Shift right count

*(inout)* Data Pointer to input data

carded for every single bit shift cycle.

0X050 void Bfx\_ShiftBitRt\_u8u8(uint8\*, uint8) 7 0X051 void Bfx\_ShiftBitRt\_u16u8(uint16\*, uint8) 15 0X052 void Bfx\_ShiftBitRt\_u32u8(uint32\*, uint8) 31 0x053 void Bfx\_ShiftBitRt\_u64u8(uint64\*, uint8) 63

void Bfx\_ShiftBitRt\_<TypeMn>u8 (

**[SWS\_Bfx\_00070]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋()

*(out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00075]** ⌈

*Function ID[hex]*

List of implemented functions:

36 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

37 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

This function shall shift data to the left by ShiftCnt. The least significant bit (rightmost bit) is replaced by a '0' bit and the most significant bit (left-most bit) is dis-

*Function prototype Maximum value of ShiftCnt*

<span id="page-36-0"></span>**8.4.13 Bfx\_ShiftBitLt**

**[SWS\_Bfx\_00076]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋()

*(out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00080]**

*Function ID[hex]*

⌈ List of implemented functions:

*Service Name* Bfx\_ShiftBitLt\_<TypeMn>u8

)

*[hex]* 0x56 to 0x58

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<Type>\* Data, uint8 ShiftCnt

*(in)* ShiftCnt Shift left count

*(inout)* Data Pointer to input data

carded for every single bit shift cycle.

0X056 void Bfx\_ShiftBitLt\_u8u8(uint8\*, uint8) 7 0X057 void Bfx\_ShiftBitLt\_u16u8(uint16\*, uint8) 15 0X058 void Bfx\_ShiftBitLt\_u32u8(uint32\*, uint8) 31 0x059 void Bfx\_ShiftBitLt\_u64u8(uint64\*, uint8) 63

void Bfx\_ShiftBitLt\_<TypeMn>u8 (

38 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

39 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Function prototype Maximum value of ShiftCnt*

*Description* This function shall rotate data to the right by ShiftCnt. The least significant bit is

rotated to the most significant bit location for every single bit shift cycle.

<span id="page-38-0"></span>**8.4.14 Bfx\_RotBitRt**

**[SWS\_Bfx\_00086]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(out)* None

*Return value* None

*Available via* Bfx.h

If ShiftCnt = 1 then,

If ShiftCnt = 3 then,

**[SWS\_Bfx\_00090]** ⌈

*Function ID[hex]*

⌋()

For example:

*Service Name* Bfx\_RotBitRt\_<TypeMn>u8

)

*[hex]* 0x5a to 0x5c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<Type>\* Data, uint8 ShiftCnt

*(in)* ShiftCnt Shift count

uint8 Data = 0001 0111 (before rotate right)

uint8 Data = 0001 0111 (before rotate right)

0X05A void Bfx\_RotBitRt\_u8u8(uint8\*, uint8) 7 0X05B void Bfx\_RotBitRt\_u16u8(uint16\*, uint8) 15 0X05C void Bfx\_RotBitRt\_u32u8(uint32\*, uint8) 31 0x05D void Bfx\_RotBitRt\_u64u8(uint64\*, uint8) 63

Data = 1000 1011 (after rotate right)

Data = 1110 0010 (after rotate right)

List of implemented functions:

*(inout)* Data Pointer to input data

void Bfx\_RotBitRt\_<TypeMn>u8 (

40 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

41 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Function prototype Maximum value of ShiftCnt*

*Description* This function shall rotate data to the left by ShiftCnt. The most significant bit is

rotated to the least significant bit location for every single bit shift cycle.

<span id="page-40-0"></span>**8.4.15 Bfx\_RotBitLt**

**[SWS\_Bfx\_00095]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(out)* None

*Return value* None

*Available via* Bfx.h

If ShiftCnt = 1 then,

If ShiftCnt = 3 then,

**[SWS\_Bfx\_00098]** ⌈

*Function ID[hex]*

⌋()

uint8 Data = 1011 0111 (before rotate left)

uint8 Data = 1011 0111 (before rotate left)

0X060 void Bfx\_RotBitLt\_u8u8(uint8\*, uint8) 7 0X061 void Bfx\_RotBitLt\_u16u8(uint16\*, uint8) 15 0X062 void Bfx\_RotBitLt\_u32u8(uint32\*, uint8) 31 0x063 void Bfx\_RotBitLt\_u64u8(uint64\*, uint8) 63

Data = 0110 1111 (after rotate left)

Data = 1011 1101 (after rotate left)

List of implemented functions:

For example:

*Service Name* Bfx\_RotBitLt\_<TypeMn>u8

)

*[hex]* 0x60 to 0x62

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<Type>\* Data, uint8 ShiftCnt

*(in)* ShiftCnt Shift count

*(inout)* Data Pointer to input data

void Bfx\_RotBitLt\_<TypeMn>u8 (

42 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

43 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

0X066 void Bfx\_CopyBit\_u8u8u8u8(uint8\*, uint8, uint8, uint8) 7 0X067 void Bfx\_CopyBit\_u16u8u16u8(uint16\*, uint8, uint16, uint8) 15 0X068 void Bfx\_CopyBit\_u32u8u32u8(uint32\*, uint8, uint32, uint8) 31 0x069 void Bfx\_CopyBit\_u64u8u64u8(uint64\*, uint8, uint64, uint8) 63

*Function prototype Maximum value for* 

*SourcePosition and DestinationPosition*

<span id="page-42-0"></span>**8.4.16 Bfx\_CopyBit**

**[SWS\_Bfx\_00101]**⌈

*Syntax*

*Service Name* Bfx\_CopyBit\_<TypeMn>u8<TypeMn>u8

data at bit position.

BFX\_CopyBit\_u8u8u8u8(&DestinationData, 6, 11011010, 1)

)

*Service ID [hex]* 0x66 to 0x68

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (in-*

*Parameters (out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00108]** ⌈

*Function ID[hex]*

DestinationData = 10100001b

List of implemented functions:

The DestinationData will have 11100001b

⌋()

⌋()

For Example:

void Bfx\_CopyBit\_<TypeMn>u8<TypeMn>u8 (

DestinationPosition Destination position

*Description* This function shall copy a bit from source data from bit position to destination

SourceData Source data

*out)* DestinationData Pointer to destination data

SourcePosition Source position

<Type>\* DestinationData, uint8 DestinationPosition,

<Type> SourceData, uint8 SourcePosition

44 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

45 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*value of BitLn* 

*Maximum value of BitStartPn*

8 7 8

16 15 16

*Maximum value for BitStartPn + BitLn*

*Function prototype Maximum* 

<span id="page-44-0"></span>**8.4.17 Bfx\_PutBits**

**[SWS\_Bfx\_00110]**⌈

*Syntax*

*Service Name* Bfx\_PutBits\_<TypeMn>u8u8<TypeMn>

)

*Service ID [hex]* 0x70 to 0x72

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (in-*

*Parameters (out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00112]** ⌈

0x071 void

*Function ID[hex]*

The Data will have 11110110b

List of implemented functions:

⌋()

For Example: Data = 11110000b <Type>\* Data, uint8 BitStartPn, uint8 BitLn, <Type> Pattern

void Bfx\_PutBits\_<TypeMn>u8u8<TypeMn> (

BitStartPn Start bit position

Pattern Pattern to be set

*Description* This function shall put bits as mentioned in Pattern to the input Data from the

BitLn Bit field length

*out)* Data Pointer to input data

specified bit position.

Bfx\_PutBits\_u8u8u8u8(&Data, 1, 3, 00000011b)

0x070 void Bfx\_PutBits\_u8u8u8u8(uint8\*,

Bfx\_PutBits\_u16u8u8u16(uint16\*,

uint8, uint8, uint8)

uint8, uint8, uint16)

32 31 32

64 63 64

0x072 void

0x073 void

⌋()

Bfx\_PutBits\_u32u8u8u32(uint32\*,

Bfx\_PutBits\_u64u8u8u64(uint64\*,

uint8, uint8, uint32)

uint8, uint8, uint64)

46 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

47 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-46-0"></span>**8.4.18 Bfx\_PutBitsMask**

)

*Service ID [hex]* 0x80 to 0x82

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

For Example:

⌋()

⌋()

*(out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00124]** ⌈

*Function ID[hex]*

results in \*Data = 11101101b

List of implemented functions:

*Service Name* Bfx\_PutBitsMask\_<TypeMn><TypeMn><TypeMn>

Pattern Pattern to be set

Mask Mask value

Mask bit is set to 1 in the input Data.

Bfx\_PutBitsMask\_u8u8u8(11100000b, 11001101b, 00001111b)

*Function prototype*

0x080 void Bfx\_PutBitsMask\_u8u8u8(uint8\*, uint8, uint8)

0x081 void Bfx\_PutBitsMask\_u16u16u16(uint16\*, uint16, uint16) 0x082 void Bfx\_PutBitsMask\_u32u32u32(uint32\*, uint32, uint32) 0x083 void Bfx\_PutBitsMask\_u64u64u64(uint64\*, uint64, uint64)

*(inout)* Data Pointer to input data

<Type>\* Data, <Type> Pattern, <Type> Mask

void Bfx\_PutBitsMask\_<TypeMn><TypeMn><TypeMn> (

*Description* This function shall put all bits defined in Pattern and for which the corresponding

**[SWS\_Bfx\_00120]**⌈

*Syntax*

48 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

49 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

*Function prototype Maximum value of BitPn*

<span id="page-48-0"></span>**8.4.19 Bfx\_PutBit**

**[SWS\_Bfx\_00130]**⌈

*Syntax*

*Service Name* Bfx\_PutBit\_<TypeMn>u8u8

)

*Service ID [hex]* 0x85 to 0x87

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters (in-*

*Parameters (out)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00132]** ⌈

*Function ID[hex]*

uint8 InputData = 11100111b;

List of implemented functions:

results in InputData = 11110111b

Bfx\_PutBit\_u8u8u8(&InputData, 4, TRUE);

⌋()

⌋()

For Example:

void Bfx\_PutBit\_<TypeMn>u8u8 (

BitPn Bit position

Status Status value

0x085 void Bfx\_PutBit\_u8u8u8(uint8\*, uint8, boolean) 7 0x086 void Bfx\_PutBit\_u16u8u8(uint16\*, uint8, boolean) 15 0x087 void Bfx\_PutBit\_u32u8u8(uint32\*, uint8, boolean) 31 0x088 void Bfx\_PutBit\_u64u8u8(uint64\*, uint8, boolean) 63

*Description* This function shall update the bit specified by BitPn of input data as '1' or '0' as

*out)* Data Pointer to input data

per 'Status' value.

<Type>\* Data, uint8 BitPn, boolean Status

50 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

51 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-50-0"></span>**8.5 Call-back notifications**

**8.6 Scheduled functions**

**8.7 Expected Interfaces**

**8.7.1 Mandatory Interfaces**

**8.7.2 Optional Interfaces**

**8.7.3 Configurable interfaces**

<span id="page-50-2"></span>The Bfx library does not have scheduled functions

<span id="page-50-1"></span>None

<span id="page-50-3"></span>None

<span id="page-50-4"></span>None

<span id="page-50-5"></span>None

None

<span id="page-51-0"></span>**8.8 Version API**

**[SWS\_Bfx\_00301]**⌈

*Service ID [hex]* 0xff

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* Bfx.h

**[SWS\_Bfx\_00302]** 

Vendor specific version numbers

file. ⌋( SRS\_BSW\_00407, SRS\_BSW\_00411)

*Parameters* 

*Parameters* 

⌋()

Module Id Vendor Id

*Syntax*

<span id="page-51-1"></span>**8.8.1 Bfx\_GetVersionInfo**

*Service Name* Bfx\_GetVersionInfo

)

void Bfx\_GetVersionInfo (

*Description* Returns the version information of this library.

The version information of a BSW module generally contains:

Std\_VersionInfoType\* Versioninfo

*(out)* Versioninfo Pointer to where to store the version information of this module. Format according [BSW00321]

52 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

⌈ If source code for caller and callee of Bfx\_GetVersionInfo is available, the Bfx library should realize Bfx\_GetVersionInfo as a macro defined in the module's header

53 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-52-0"></span>**9 Sequence diagrams**

Not applicable

54 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

**[SWS\_Bfx\_00133]** ⌈ The standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-8-3) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the

**[SWS\_Bfx\_00314]** ⌈ The Bfx library shall not have any configuration options that may affect the functional behavior of the routines. i.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case

However, a library vendor is allowed to add specific configuration options concerning

<span id="page-53-2"></span>Additional module-specific published parameters are listed below if applicable.

<span id="page-53-0"></span>**10 Configuration specification**

<span id="page-53-1"></span>**10.1Published Information**

List of Basic Software Modules [\[1\].](#page-8-4) ⌋()

of error shall not be configurable. ⌋(SRS\_LIBS\_00001)

library implementation, e.g. for resources consumption optimization.

**10.2Configuration option**

55 of 55 Document ID 399: AUTOSAR\_SWS\_BFXLibrary - AUTOSAR confidential -

<span id="page-54-0"></span>**11 Not applicable requirements**

(SRS\_BSW\_00448)

**[SWS\_Bfx\_00999]** ⌈ These requirements are not applicable to this specification. ⌋