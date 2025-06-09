**Document Title** Specification of Basic Software

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

1 of 24

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 946

Multicore Library

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 24

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-4-1) 5

[3 Related documentation](#page-5-0) 6

[4 Constraints and assumptions](#page-5-3) 6

[5 Dependencies to other modules](#page-6-0) 7

[6 Requirements Tracing](#page-6-1) 7

[7 Functional specification](#page-7-0) 8

[8 API specification](#page-9-1) 10

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[8.1 Imported types](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [8.2 Type definitions](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [8.3 Macro definitions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [8.4 Function definitions](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.4.1 Flag Routines](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.4.1.1 Bmc\\_FlagTestAndSet](#page-11-2) . . . . . . . . . . . . . . . . . 12 [8.4.1.2 Bmc\\_FlagClear](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [8.4.2 Load and Store Routines](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [8.4.2.1 Bmc\\_Load](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.4.2.2 Bmc\\_Store](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [8.4.2.3 Bmc\\_Exchange](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [8.4.2.4 Bmc\\_CompareExchange](#page-15-0) . . . . . . . . . . . . . . . 16 [8.4.3 Fetch Routines](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.4.3.1 Bmc\\_FetchAdd](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [8.4.3.2 Bmc\\_FetchSub](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [8.4.3.3 Bmc\\_FetchOr](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [8.4.3.4 Bmc\\_FetchXor](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [8.4.3.5 Bmc\\_FetchAnd](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [8.4.4 Fence Routines](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.4.1 Bmc\\_ThreadFence](#page-21-1) . . . . . . . . . . . . . . . . . . . 22

[7.1 Error Classification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [7.2 Error Detection](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.3 Error Notification](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.4 Initialization and Shutdown](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.5 Using Library API](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.6 Library Implementation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . 6 [3.2 Related specification](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[4.1 Limitations](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Applicability to car domains](#page-5-5) . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 24

[8.4.5 Version API](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.4.5.1 Bmc\\_GetVersionInfo](#page-22-1) . . . . . . . . . . . . . . . . . . 23

[8.5 Callback notifications](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.6 Scheduled functions](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.7 Expected interfaces](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.7.1 Mandatory interfaces](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . 23 [8.7.2 Optional interfaces](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.7.3 Configurable interfaces](#page-23-1) . . . . . . . . . . . . . . . . . . . . . 24

[9 Sequence diagrams](#page-23-2) 24

[10 Configuration specification](#page-23-3) 24

[A Not applicable requirements](#page-23-6) 24

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

4 of 24

[10.1 Published Information](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [10.2 Configuration Option](#page-23-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR library for atomic routines.

• flag test and set

• flag clear

• exchange

• fetch and add

• fetch and or

• fetch and xor

• fetch and and

• thread fence

• fetch and subtract

• compare and exchange

• store

• load

This library (Bmc) contains the following routines:

<span id="page-4-1"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-5-6) AUTOSAR glossary].

Bmc Basic Software Multicore Library

**Abbreviation/Acronym: Description:**

**Terms: Description:**

5 of 24

Term Description of Term...

DET Default Error Tracer

This specification describes the functionality, API and the configuration of the

All routines are re-entrant and can be used by multiple runnables at the same time.

The glossary below includes acronyms and abbreviations relevant to the Bmc module

s16 Mnemonic for sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for sint32, specified in AUTOSAR\_SWS\_PlatformTypes s64 Mnemonic forsint64, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for uint32, specified in AUTOSAR\_SWS\_PlatformTypes u64 Mnemonic for uint64, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for uint8, specified in AUTOSAR\_SWS\_PlatformTypes

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-5-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-5-9"></span>[4] Requirements on Libraries AUTOSAR\_SRS\_Libraries

<span id="page-5-11"></span>[6] ISO/IEC 9899:2011 <http://www.iso.org>

<span id="page-5-4"></span>**4.1 Limitations**

No limitations.

No restrictions.

6 of 24

<span id="page-5-10"></span>[5] Specification of Platform Types

<span id="page-5-2"></span>**3.2 Related specification**

also valid for BSWMulticoreLibrary.

quired specification for BSWMulticoreLibrary.

<span id="page-5-5"></span>**4.2 Applicability to car domains**

<span id="page-5-3"></span>**4 Constraints and assumptions**

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-5-6"></span>[1] Glossary

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-5-7), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-5-7"></span>[2] General Specification of Basic Software Modules

<span id="page-5-8"></span>[3] General Requirements on Basic Software Modules

<span id="page-6-0"></span>**5 Dependencies to other modules**

options below and there is no restriction to follow these proposals.

Option 2: <Name> can be a common name of a group of functions:

2.3 Group by other methods (individual grouping allowed)

Bmc library specification.c*[\(SRS\\_LIBS\\_00005\)](#page-7-2)*

Bmc\_FlagClear.c etc.

2.1 Group by object family: e.g.: Bmc\_u32.c, Bmc\_u16.c 2.2 Group by routine family:

case of some options.

e.g.: Bmc\_Flag.c, Bmc\_Fetch.c

<span id="page-6-1"></span>**6 Requirements Tracing**

<span id="page-6-4"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

data types

boolean type

XML description file.

version information

<span id="page-6-7"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-6-3"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-6-8"></span>**[SRS\_BSW\_00379]** All software modules shall

<span id="page-6-6"></span>**[SRS\_BSW\_00402]** Each module shall provide

7 of 24

<span id="page-6-2"></span>**[SWS\_BMC\_00001] DRAFT** dThe Bmc module shall provide the following files: C files Bmc\_<name>.c used to implement the library. All C files shall be pre-fixed with 'Bmc\_'. The header file Bmc.h provides all public function prototypes and types defined by the

Implementation and grouping of routines with respect to C files is recommended as per

Option 1: <Name> can be a function name providing one C file per function, e.g.:

Option 3: <Name> can be removed so that a single C file shall contain all Bmc functions, e.g.: Bmc.c. Using one of the above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in

The following tables reference the requirements specified in [\[3\]](#page-5-8), [\[4\]](#page-5-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_BMC\\_00015\]](#page-9-4)

[\[SWS\\_BMC\\_00044\]](#page-23-7)

[\[SWS\\_BMC\\_00015\]](#page-9-4)

[\[SWS\\_BMC\\_00044\]](#page-23-7)

[\[SWS\\_BMC\\_00044\]](#page-23-7)

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

<span id="page-6-5"></span>**[SRS\_BSW\_00303]** No description [\[SWS\\_BMC\\_00016\]](#page-9-3)

Modules shall use the following data types instead of native C

provide a module identifier in the header file and in the module

provide a readable module vendor identification

[\[SWS\\_BMC\\_00043\]](#page-22-6)

[\[SWS\\_BMC\\_00043\]](#page-22-6)

[\[SWS\\_BMC\\_00999\]](#page-23-8)

[\[SWS\\_BMC\\_00045\]](#page-23-9)

[\[SWS\\_BMC\\_00005\]](#page-8-4)

[\[SWS\\_BMC\\_00006\]](#page-8-5)

[\[SWS\\_BMC\\_00007\]](#page-8-6)

[\[SWS\\_BMC\\_00001\]](#page-6-2)

[\[SWS\\_BMC\\_00008\]](#page-8-7) [\[SWS\\_BMC\\_00012\]](#page-9-5)

[\[SWS\\_BMC\\_00003\]](#page-8-8) [\[SWS\\_BMC\\_00004\]](#page-8-9)

[\[SWS\\_BMC\\_00009\]](#page-9-6)

[\[SWS\\_BMC\\_00010\]](#page-9-7)

[\[SWS\\_BMC\\_00011\]](#page-9-8)

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

**Requirement Description Satisfied by**

a function to read out the version information of a dedicated module implementation

Modules shall apply a naming rule for enabling/disabling the

existence of the API

requirements from Other

library functions shall not be

before all BSW modules and

<span id="page-7-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-7-14"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-7-16"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

Modules

<span id="page-7-15"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

<span id="page-7-4"></span>**[SRS\_LIBS\_00002]** A library shall be operational

<span id="page-7-5"></span>**[SRS\_LIBS\_00003]** A library shall be operational

<span id="page-7-6"></span>**[SRS\_LIBS\_00004]** Using libraries shall not pass

<span id="page-7-2"></span>**[SRS\_LIBS\_00005]** Each library shall provide one

<span id="page-7-7"></span>**[SRS\_LIBS\_00007]** Using a library should be

interface

<span id="page-7-3"></span>**[SRS\_LIBS\_00013]** The error cases, resulting in the

in SWS

<span id="page-7-8"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure

all callers

<span id="page-7-9"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided

<span id="page-7-0"></span>**7 Functional specification**

<span id="page-7-1"></span>**7.1 Error Classification**

shall be supported by library.c*()*

8 of 24

<span id="page-7-10"></span>**[SRS\_LIBS\_00018]** A library function may only call

library functions

documented

configurable

application SW-Cs

until the shutdown

through a port interface

header file with its public

check at runtime of the value of input parameters, shall be listed

the microcontroller so that the library code is shared between

<span id="page-7-12"></span><span id="page-7-11"></span>**[SRS\_LIBS\_00348]** No description [\[SWS\\_BMC\\_00014\]](#page-9-9) **[SRS\_LIBS\_00437]** No description [\[SWS\\_BMC\\_00013\]](#page-9-10)

**[SWS\_BMC\_00002] DRAFT** dNo error classification definition – like DET error IDs –

— AUTOSAR CONFIDENTIAL —

<span id="page-8-8"></span>**[SWS\_BMC\_00003] DRAFT** dError detection: Functions should check at runtime (both in production and in development code) the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the function specification. All the error cases shall be listed in SWS and the function should return a specified value (in SWS) that is not configurable. This value is dependent of the function and the error case so it is determined case by case.

If values passed to the library routines are not in valid range, out of boundary condition and out of the function specification, then such errors are not detected in the library

<span id="page-8-9"></span>**[SWS\_BMC\_00004] DRAFT** dThe functions shall not call the DET for error notifica-

<span id="page-8-4"></span>**[SWS\_BMC\_00005] DRAFT** dThe Bmc library shall not require an initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by

<span id="page-8-5"></span>**[SWS\_BMC\_00006] DRAFT** dThe Bmc library shall not require a shutdown operation

<span id="page-8-6"></span>**[SWS\_BMC\_00007] DRAFT** dThe Bmc API can be directly called from BSW modules or SWCs. No port definition is required. It is a pure function call.c*[\(SRS\\_LIBS\\_00004\)](#page-7-6)*

<span id="page-8-7"></span>**[SWS\_BMC\_00008] DRAFT** dUsing a library should be documented. If a BSW module or a SWC uses a library, the developer should add an ImplementationDependency-OnArtifact in the BSW/SWC template. minVersion and maxVersion parameters correspond to the supplier version. In case of an AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behavior, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

the OS or EcuM, thus the library shall be ready.c*[\(SRS\\_LIBS\\_00002\)](#page-7-4)*

the AUTOSAR platform where they are integrated.c*[\(SRS\\_LIBS\\_00007\)](#page-7-7)*

<span id="page-8-0"></span>**7.2 Error Detection**

routines.c*[\(SRS\\_LIBS\\_00013\)](#page-7-3)*

<span id="page-8-1"></span>**7.3 Error Notification**

<span id="page-8-2"></span>**7.4 Initialization and Shutdown**

tion.c*[\(SRS\\_LIBS\\_00013\)](#page-7-3)*

phase.c*[\(SRS\\_LIBS\\_00003\)](#page-7-5)*

<span id="page-8-3"></span>**7.5 Using Library API**

9 of 24

<span id="page-9-6"></span>**[SWS\_BMC\_00009] DRAFT** dThe Bmc library shall be implemented in a way that the code can be shared among callers in different memory partitions.c*[\(SRS\\_LIBS\\_00015\)](#page-7-8)*

<span id="page-9-7"></span>**[SWS\_BMC\_00010] DRAFT** dUsage of macros should be avoided. The functions

<span id="page-9-8"></span>**[SWS\_BMC\_00011] DRAFT** dA library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions because a library function shall be re-entrant. But other BSW modules functions may not be re-entrant.c

**[SWS\_BMC\_00012] DRAFT** dThe library, written in the C programming language, should conform to the MISRA C Standard. Please refer to SWS\_BSW\_00115 for more

<span id="page-9-10"></span>**[SWS\_BMC\_00013] DRAFT** dEach AUTOSAR library Module implementation <library>\*.c and <library>\*.h shall map their code to memory sections using

**[SWS\_BMC\_00014] DRAFT** dEach AUTOSAR library Module implementation <library>\*.c that uses AUTOSAR integer data types and/or the standard return

<span id="page-9-4"></span>**[SWS\_BMC\_00015] DRAFT** dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types unless this library is clearly identified to be compliant only with one platform.c*[\(SRS\\_BSW\\_00378,](#page-6-3) [SRS\\_BSW\\_-](#page-6-4)*

**[SWS\_BMC\_00016] DRAFT** dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keywords unless this library is clearly identified to be

Std\_Types.h boolean, sint8, uint8, sint16, uint16, sint32, uint32, sint64, uint64

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

should be declared as functions or inline functions.c*[\(SRS\\_LIBS\\_00017\)](#page-7-9)*

<span id="page-9-9"></span>the AUTOSAR memory mapping mechanism.c*[\(SRS\\_LIBS\\_00437\)](#page-7-11)*

type, shall include the header file Std\_Types.h.c*[\(SRS\\_LIBS\\_00348\)](#page-7-12)*

compliant only with one platform.c*[\(SRS\\_BSW\\_00303\)](#page-6-5)*

**Header file Imported Type**

the integer types will vary between implementations.

In this chapter, all types included from the following files are listed.

<span id="page-9-0"></span>**7.6 Library Implementation**

<span id="page-9-5"></span>*[\(SRS\\_LIBS\\_00018\)](#page-7-10)*

<span id="page-9-3"></span>*[00304\)](#page-6-4)*

10 of 24

details.c*[\(SRS\\_LIBS\\_00007\)](#page-7-7)*

<span id="page-9-1"></span>**8 API specification**

<span id="page-9-2"></span>**8.1 Imported types**

Thus, in order to improve the portability of the software, these types are defined in Platform\_Types.h [\[5\]](#page-5-10). The following mnemonics are used in the library routine names.

**Size Platform Type Mnemonic**

**Table 8.1: Base types**

As described in [\[5\]](#page-5-10), the ranges for each of the base types are shown in the table below:

sint64 [-9223372036854775808, 9223372036854775807]

**Table 8.2: Ranges for base types**

• mnemonics will be used in the name of the routines and macros (using <TypeMn> means Type Mnemonic and <TYPEMN> means Type Mnemonic in uppercase

• the real type will be used in the description of the prototypes of the routines (using

**[SWS\_BMC\_00017] DRAFT** dThe Bmc module shall provide the C macros ATOMIC\_<TYPEMN>\_LOCK\_FREE which shall expand to constant expressions suitable

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

**Base Type Range**

uint8 [0, 255] sint8 [-128, 127] uint16 [0, 65535] sint16 [-32768, 32767] uint32 [0, 429496729 ]

As a convention in the rest of the document:

letters)

<Type>).

None.

11 of 24

<span id="page-10-0"></span>**8.2 Type definitions**

<span id="page-10-1"></span>**8.3 Macro definitions**

boolean [TRUE, FALSE]

sint32 [-2147483648, 2147483647] uint64 [0, 18446744073709551615]

signed 8-Bit sint8 s8 signed 16-Bit sint16 s16 signed 32-Bit sint32 s32 signed 64-Bit sint64 s64 unsigned 8-Bit uint8 u8 unsigned 16-Bit uint16 u16 unsigned 32-Bit uint32 u32 unsigned 64-Bit uint64 u64

for use in #if preprocessing directives and which indicate the lock-free property of the

ATOMIC\_BOOLEAN\_LOCK\_FREE

**Table 8.3: Atomic lock free macros**

Note: All atomic operations will provide sequentially consistent ordering (see https://en.cppreference.com/w/c/atomic/memory\_order#Sequentially-

Note: For all APIs which provide different API instances for different argument types (e.g. u8/16/32/64 and s8/16/32/64 variants), the implementation (for reasons of alignment) may access memory locations up to N-1 bytes before or after the pointed to memory location (where N is some platform specific constant (basically depending on

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

the platform's alignment requirements when performing atomic operations)).

<span id="page-11-3"></span>corresponding atomic types. The implemented macros are listed in [Table](#page-11-3) [8.3.](#page-11-3)c*()*

ATOMIC\_U8\_LOCK\_FREE ATOMIC\_U16\_LOCK\_FREE ATOMIC\_U32\_LOCK\_FREE ATOMIC\_U64\_LOCK\_FREE ATOMIC\_S8\_LOCK\_FREE ATOMIC\_S16\_LOCK\_FREE ATOMIC\_S32\_LOCK\_FREE ATOMIC\_S64\_LOCK\_FREE

**Macro**

Example: Date type uint32 is lock free, uint64 not. Then

#define ATOMIC\_U32\_LOCK\_FREE 1 #define ATOMIC\_U64\_LOCK\_FREE 0

<span id="page-11-0"></span>**8.4 Function definitions**

consistent\_ordering).

<span id="page-11-1"></span>**8.4.1 Flag Routines**

12 of 24

<span id="page-11-2"></span>**8.4.1.1 Bmc\_FlagTestAndSet**

**[SWS\_Bmc\_91003]**{DRAFT} d

Note: This definition is similar to the one in [\[6\]](#page-5-11).

*Service Name* Bmc\_FlagTestAndSet (draft)

**)**

*Service ID [hex]* 0x01

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-12-0"></span>**8.4.1.2 Bmc\_FlagClear**

*Service ID [hex]* 0x02

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

pointed to by Object to FALSE.c*()*

c*()*

13 of 24

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

**[SWS\_Bmc\_91004]**{DRAFT} d

*Service Name* Bmc\_FlagClear (draft) *Syntax* void Bmc\_FlagClear **(**

**)**

*Parameters (inout)* Object Object

*Description* Atomically sets the value pointed to by Object to false. **Tags:**atp.Status=draft

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Syntax* boolean Bmc\_FlagTestAndSet **(**

*Parameters (inout)* Object Object

TRUE, if it was already set and FALSE otherwise.c*()*

volatile boolean**\*** Object

*Description* Atomically sets the value pointed to by Object to true. **Tags:**atp.Status=draft

volatile boolean**\*** Object

*Return value* boolean The value pointed to by Object immediately before the effects

**[SWS\_BMC\_00019] DRAFT** dThe function Bmc\_FlagTestAndSet atomically sets the value pointed to by Object to TRUE. It returns this value before the operation, i.e.,

**[SWS\_BMC\_00021] DRAFT** dThe function Bmc\_FlagClear atomically sets the value

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-13-0"></span>**8.4.2 Load and Store Routines**

**[SWS\_Bmc\_91005]**{DRAFT} d

*Service ID [hex]* 0x10 to 0x17 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None

*Available via* Bmc.h

c*()*

<span id="page-13-3"></span>in [Table](#page-13-3) [8.4.](#page-13-3)c*()*

<span id="page-13-2"></span>**8.4.2.2 Bmc\_Store**

14 of 24

**[SWS\_Bmc\_91006]**{DRAFT} d

*Service Name* Bmc\_Load\_<TypeMn> (draft) *Syntax* <Type> Bmc\_Load\_<TypeMn> **(**

**)**

*Parameters (inout)* Object –

const volatile <Type>**\*** Object

**[SWS\_BMC\_00023] DRAFT** dThe Bmc\_Load\_<TypeMn> functions atomically load the value pointed to by Object and return it. The implemented functions are listed

> 0x10 uint8 Bmc\_Load\_u8(const volatile uint8\*); 0x11 uint16 Bmc\_Load\_u16(const volatile uint16\*); 0x12 uint32 Bmc\_Load\_u32(const volatile uint32\*); 0x13 uint64 Bmc\_Load\_u64(const volatile uint64\*); 0x14 sint8 Bmc\_Load\_s8(const volatile sint8\*); 0x15 sint16 Bmc\_Load\_s16(const volatile sint16\*); 0x16 sint32 Bmc\_Load\_s32(const volatile sint32\*); 0x17 sint64 Bmc\_Load\_s64(const volatile sint64\*);

**Table 8.4: List of implemented functions for Bmc\_Load\_<TypeMn>**

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

*Service ID[hex] Function prototype*

*Return value* <Type> The value pointed to by Object *Description* Atomically loads the value pointed to by Object and returns it.

**Tags:**atp.Status=draft

<span id="page-13-1"></span>**8.4.2.1 Bmc\_Load**

*Service Name* Bmc\_Store\_<TypeMn> (draft) *Syntax* void Bmc\_Store\_<TypeMn> **(**

**)**

*Service ID [hex]* 0x20 to 0x27 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

<span id="page-14-0"></span>**8.4.2.3 Bmc\_Exchange**

**[SWS\_Bmc\_91007]**{DRAFT} d

*Service ID [hex]* 0x30 to 0x37 *Sync/Async* Synchronous

15 of 24

*Service Name* Bmc\_Exchange\_<TypeMn> (draft) *Syntax* <Type> Bmc\_Exchange\_<TypeMn> **(**

**)**

<span id="page-14-1"></span>functions are listed in [Table](#page-14-1) [8.5.](#page-14-1)c*()*

c*()*

volatile <Type>**\*** Object,

*Description* Atomically replaces the value pointed to by Object with the value of Desired.

*Service ID[hex] Function prototype*

const volatile <Type>**\*** Object,

<Type> Desired

**[SWS\_BMC\_00025] DRAFT** dThe Bmc\_Store\_<TypeMn> functions atomically replace the value pointed to by Object with the value of Desired. The implemented

> 0x20 uint8 Bmc\_Store\_u8(const volatile uint8\*, uint8); 0x21 uint16 Bmc\_Store\_u16(const volatile uint16\*, uint16); 0x22 uint32 Bmc\_Store\_u32(const volatile uint32\*, uint32); 0x23 uint64 Bmc\_Store\_u64(const volatile uint64\*, uint64); 0x24 sint8 Bmc\_Store\_s8(const volatile sint8\*, sint8); 0x25 sint16 Bmc\_Store\_s16(const volatile sint16\*, sint16); 0x26 sint32 Bmc\_Store\_s32(const volatile sint32\*, sint32); 0x27 sint64 Bmc\_Store\_s64(const volatile sint64\*, sint64);

**Table 8.5: List of implemented functions for Bmc\_Store\_<TypeMn>**

5

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<Type> Desired

*Parameters (in)* Desired Value to be stored

**Tags:**atp.Status=draft

*Parameters (inout)* Object Object

4

*Return value* <Type> The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the value of Desired and returns the value pointed to by Object immediately before the effects.

**[SWS\_BMC\_00027] DRAFT** dThe Bmc\_Exchange\_<TypeMn> functions atomically replace the value pointed to by Object with the value of Desired and return the value pointed to by Object immediately before the effects. The implemented functions are

> 0x30 uint8 Bmc\_Exchange\_u8(volatile uint8\*, uint8); 0x31 uint16 Bmc\_Exchange\_u16(volatile uint16\*, uint16); 0x32 uint32 Bmc\_Exchange\_u32(volatile uint32\*, uint32); 0x33 uint64 Bmc\_Exchange\_u64(volatile uint64\*, uint64); 0x34 sint8 Bmc\_Exchange\_s8(volatile sint8\*, sint8); 0x35 sint16 Bmc\_Exchange\_s16(volatile sint16\*, sint16); 0x36 sint32 Bmc\_Exchange\_s32(volatile sint32\*, sint32); 0x37 sint64 Bmc\_Exchange\_s64(volatile sint64\*, sint64);

**Table 8.6: List of implemented functions for Bmc\_Exchange\_<TypeMn>**

5

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

*Service ID[hex] Function prototype*

*Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-15-1"></span>listed in [Table](#page-15-1) [8.6.](#page-15-1)c*()*

<span id="page-15-0"></span>**8.4.2.4 Bmc\_CompareExchange**

*Service Name* Bmc\_CompareExchange\_<TypeMn> (draft)

**)**

*Syntax* boolean Bmc\_CompareExchange\_<TypeMn> **(**

*Parameters (in)* Desired Value to be stored

*Parameters (inout)* Object Object

volatile <Type>**\*** Object, <Type>**\*** Expected, <Type> Desired

**[SWS\_Bmc\_91008]**{DRAFT} d

*Service ID [hex]* 0x40 to 0x47 *Sync/Async* Synchronous *Reentrancy* Reentrant

16 of 24

c*()*

*Parameters (in)* Desired Value to be stored

**Tags:**atp.Status=draft

*Parameters (inout)* Object Object

4

*Description* Atomically compares the value pointed to by Object for equality with that in Expected, and if

**[SWS\_BMC\_00029] DRAFT** dThe Bmc\_CompareExchange\_<TypeMn> functions atomically compare the value pointed to by Object for equality with that in Expected, and if true, replace the value pointed to by Object with Desired, and if false, update the value in Expected with the value pointed to by Object. The implemented functions are

> 0x40 boolean Bmc\_CompareExchange\_u8(volatile uint8\*, uint8\*, uint8); 0x41 boolean Bmc\_CompareExchange\_u16(volatile uint16\*, uint16\*, uint16); 0x42 boolean Bmc\_CompareExchange\_u32(volatile uint32\*, uint32\*, uint32); 0x43 boolean Bmc\_CompareExchange\_u64(volatile uint64\*, uint64\*, uint64); 0x44 boolean Bmc\_CompareExchange\_s8(volatile sint8\*, sint8\*, sint8); 0x45 boolean Bmc\_CompareExchange\_s16(volatile sint16\*, sint16\*, sint16); 0x46 boolean Bmc\_CompareExchange\_s32(volatile sint32\*, sint32\*, sint32); 0x47 boolean Bmc\_CompareExchange\_s64(volatile sint64\*,sint64\*,sint64);

**Table 8.7: List of implemented functions for Bmc\_CompareExchange\_<TypeMn>**

5

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

true, replaces the value pointed to by Object with Desired, and if false, updates the value in

Expected Value to be stored

Expected with the value pointed to by Object.

*Return value* boolean The result of the comparison

*Service ID[hex] Function prototype*

volatile <Type>**\*** Object,

<Type> Operand

**Tags:**atp.Status=draft

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-16-2"></span>listed in [Table](#page-16-2) [8.7.](#page-16-2)c*()*

<span id="page-16-0"></span>**8.4.3 Fetch Routines**

<span id="page-16-1"></span>**8.4.3.1 Bmc\_FetchAdd**

**[SWS\_Bmc\_91009]**{DRAFT} d

*Service ID [hex]* 0x50 to 0x57 *Sync/Async* Synchronous *Reentrancy* Reentrant

17 of 24

*Service Name* Bmc\_FetchAdd\_<TypeMn> (draft) *Syntax* <Type> Bmc\_FetchAdd\_<TypeMn> **(**

**)**

c*()*

4

*Return value* <Type> The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the addition applied to the

<span id="page-17-1"></span>**[SWS\_BMC\_00031] DRAFT** dThe Bmc\_FetchAdd\_<TypeMn> functions atomically replace the value pointed to by Object with the result of the addition applied to the value pointed to by Object and the given Operand and return the value pointed to by Object immediately before the effects. The implemented functions are listed in [Table](#page-17-1) [8.8.](#page-17-1)c*()*

> 0x50 uint8 Bmc\_FetchAdd\_u8(volatile uint8\*, uint8); 0x51 uint16 Bmc\_FetchAdd\_u16(volatile uint16\*, uint16); 0x52 uint32 Bmc\_FetchAdd\_u32(volatile uint32\*, uint32); 0x53 uint64 Bmc\_FetchAdd\_u64(volatile uint64\*, uint64); 0x54 sint8 Bmc\_FetchAdd\_u8(volatile sint8\*, sint8); 0x55 sint16 Bmc\_FetchAdd\_u16(volatile sint16\*, sint16); 0x56 sint32 Bmc\_FetchAdd\_u32(volatile sint32\*, sint32); 0x57 sint64 Bmc\_FetchAdd\_u64(volatile sint64\*, sint64);

**Table 8.8: List of implemented functions for Bmc\_FetchAdd\_<TypeMn>**

*Return value* <Type> The value pointed to by Object immediately before the effects 5

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

value pointed to by Object and the given Operand.

*Service ID[hex] Function prototype*

volatile <Type>**\*** Object,

<Type> Operand

*Parameters (in)* Operand Value for the operation

*Parameters (in)* Operand Value for the operation

**Tags:**atp.Status=draft

*Parameters (inout)* Object Object

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-17-0"></span>**8.4.3.2 Bmc\_FetchSub**

**[SWS\_Bmc\_91010]**{DRAFT} d

*Service ID [hex]* 0x60 to 0x67 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

18 of 24

*Service Name* Bmc\_FetchSub\_<TypeMn> (draft) *Syntax* <Type> Bmc\_FetchSub\_<TypeMn> **(**

**)**

*Parameters (inout)* Object Object

c*()*

4 *Description* Atomically replaces the value pointed to by Object with the result of the subtraction applied to the value pointed to by Object and the given Operand.

**[SWS\_BMC\_00033] DRAFT** dThe Bmc\_FetchSub\_<TypeMn> functions atomically replace the value pointed to by Object with the result of the subtraction applied to the value pointed to by Object and the given Operand and return the value pointed to by Object immediately before the effects. The implemented functions are listed in

> 0x60 uint8 Bmc\_FetchSub\_u8(volatile uint8\*, uint8); 0x61 uint16 Bmc\_FetchSub\_u16(volatile uint16\*, uint16); 0x62 uint32 Bmc\_FetchSub\_u32(volatile uint32\*, uint32); 0x63 uint64 Bmc\_FetchSub\_u64(volatile uint64\*, uint64); 0x64 sint8 Bmc\_FetchSub\_u8(volatile sint8\*, sint8); 0x65 sint16 Bmc\_FetchSub\_u16(volatile sint16\*, sint16); 0x66 sint32 Bmc\_FetchSub\_u32(volatile sint32\*, sint32); 0x67 sint64 Bmc\_FetchSub\_u64(volatile sint64\*, sint64);

**Table 8.9: List of implemented functions for Bmc\_FetchSub\_<TypeMn>**

*Return value* <Type> The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the or-operation applied to

5

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

the value pointed to by Object and the given Operand.

*Service ID[hex] Function prototype*

**Tags:**atp.Status=draft

*Available via* Bmc.h

<span id="page-18-0"></span>**8.4.3.3 Bmc\_FetchOr**

**[SWS\_Bmc\_91011]**{DRAFT} d

*Service ID [hex]* 0x70 to 0x77 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

19 of 24

*Service Name* Bmc\_FetchOr\_<TypeMn> (draft)

**)**

*Parameters (inout)* Object Object

*Syntax* <Type> Bmc\_FetchOr\_<TypeMn> **(**

volatile <Type>**\*** Object,

<Type> Operand

*Parameters (in)* Operand Value for the operation

**Tags:**atp.Status=draft

c*()*

<span id="page-18-1"></span>[Table](#page-18-1) [8.9.](#page-18-1)c*()*

4

**[SWS\_BMC\_00035] DRAFT** dThe Bmc\_FetchOr\_<TypeMn> functions atomically replace the value pointed to by Object with the result of the or-operation applied to the value pointed to by Object and the given Operand and return the value pointed to by Object immediately before the effects. The implemented functions are listed in

> 0x70 uint8 Bmc\_FetchOr\_u8(volatile uint8\*, uint8); 0x71 uint16 Bmc\_FetchOr\_u16(volatile uint16\*, uint16); 0x72 uint32 Bmc\_FetchOr\_u32(volatile uint32\*, uint32); 0x73 uint64 Bmc\_FetchOr\_u64(volatile uint64\*, uint64); 0x74 sint8 Bmc\_FetchOr\_u8(volatile sint8\*, sint8); 0x75 sint16 Bmc\_FetchOr\_u16(volatile sint16\*, sint16); 0x76 sint32 Bmc\_FetchOr\_u32(volatile sint32\*, sint32); 0x77 sint64 Bmc\_FetchOr\_u64(volatile sint64\*, sint64);

**Table 8.10: List of implemented functions for Bmc\_FetchOr\_<TypeMn>**

*Return value* <Type> The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the xor-operation applied to

**[SWS\_BMC\_00037] DRAFT** dThe Bmc\_FetchXor\_<TypeMn> functions atomically replace the value pointed to by Object with the result of the xor-operation applied to

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

the value pointed to by Object and the given Operand.

*Service ID[hex] Function prototype*

*Available via* Bmc.h

<span id="page-19-0"></span>**8.4.3.4 Bmc\_FetchXor**

**[SWS\_Bmc\_91012]**{DRAFT} d

*Service ID [hex]* 0x80 to 0x87 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

c*()*

20 of 24

*Service Name* Bmc\_FetchXor\_<TypeMn> (draft)

**)**

*Parameters (inout)* Object Object

*Syntax* <Type> Bmc\_FetchXor\_<TypeMn> **(**

volatile <Type>**\*** Object,

<Type> Operand

*Parameters (in)* Operand Value for the operation

**Tags:**atp.Status=draft

c*()*

<span id="page-19-1"></span>[Table](#page-19-1) [8.10.](#page-19-1)c*()*

the value pointed to by Object and the given Operand and return the value pointed to by Object immediately before the effects. The implemented functions are listed in

> 0x80 uint8 Bmc\_FetchXor\_u8(volatile uint8\*, uint8); 0x81 uint16 Bmc\_FetchXor\_u16(volatile uint16\*, uint16); 0x82 uint32 Bmc\_FetchXor\_u32(volatile uint32\*, uint32); 0x83 uint64 Bmc\_FetchXor\_u64(volatile uint64\*, uint64); 0x84 sint8 Bmc\_FetchXor\_u8(volatile sint8\*, sint8); 0x85 sint16 Bmc\_FetchXor\_u16(volatile sint16\*, sint16); 0x86 sint32 Bmc\_FetchXor\_u32(volatile sint32\*, sint32); 0x87 sint64 Bmc\_FetchXor\_u64(volatile sint64\*, sint64);

**Table 8.11: List of implemented functions for Bmc\_FetchXor\_<TypeMn>**

*Service ID[hex] Function prototype*

volatile <Type>**\*** Object,

Operand Value for the operation

*Return value* <Type> The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the and-operation applied to the value pointed to by Object and the given Operand.

**[SWS\_BMC\_00039] DRAFT** dThe Bmc\_FetchAnd\_<TypeMn> functions atomically replace the value pointed to by Object with the result of the and-operation applied to the value pointed to by Object and the given Operand and return the value pointed to by Object immediately before the effects. The implemented functions are listed in

> 0x90 uint8 Bmc\_FetchAnd\_u8(volatile uint8\*, uint8); 0x91 uint16 Bmc\_FetchAnd\_u16(volatile uint16\*, uint16);

> > Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

— AUTOSAR CONFIDENTIAL —

*Service ID[hex] Function prototype*

<Type> Operand

**Tags:**atp.Status=draft

<span id="page-20-1"></span>[Table](#page-20-1) [8.11.](#page-20-1)c*()*

<span id="page-20-0"></span>**8.4.3.5 Bmc\_FetchAnd**

**[SWS\_Bmc\_91013]**{DRAFT} d

*Service ID [hex]* 0x90 to 0x97 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None

*Available via* Bmc.h

c*()*

<span id="page-20-2"></span>[Table](#page-20-2) [8.12.](#page-20-2)c*()*

21 of 24

*Service Name* Bmc\_FetchAnd\_<TypeMn> (draft) *Syntax* <Type> Bmc\_FetchAnd\_<TypeMn> **(**

**)**

*Parameters (inout)* Object Object

0x92 uint32 Bmc\_FetchAnd\_u32(volatile uint32\*, uint32); 0x93 uint64 Bmc\_FetchAnd\_u64(volatile uint64\*, uint64); 0x94 sint8 Bmc\_FetchAnd\_u8(volatile sint8\*, sint8); 0x95 sint16 Bmc\_FetchAnd\_u16(volatile sint16\*, sint16); 0x96 sint32 Bmc\_FetchAnd\_u32(volatile sint32\*, sint32); 0x97 sint64 Bmc\_FetchAnd\_u64(volatile sint64\*, sint64);

**Table 8.12: List of implemented functions for Bmc\_FetchAnd\_<TypeMn>**

An acquire and release fence instruction prevents the memory reordering of any read or write which precedes it in program order with any read or write which follows it in program order.

**[SWS\_BMC\_00041] DRAFT** dThe function Bmc\_ThreadFence creates a sequentially

Note: It may also serve as a compiler barrier which stops the compiler from moving instructions across it either way for optimization purposes. Any instruction that occurs in program order before this instruction will not be reordered after this instruction. Every instruction that occurs after this instruction will not be reordered before this instruction.

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-21-0"></span>**8.4.4 Fence Routines**

*Service ID [hex]* 0x03

*Available via* Bmc.h

consistent acquire and release fence.c*()*

c*()*

22 of 24

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-21-1"></span>**8.4.4.1 Bmc\_ThreadFence**

**[SWS\_Bmc\_91014]**{DRAFT} d

*Service Name* Bmc\_ThreadFence (draft) *Syntax* void Bmc\_ThreadFence **(**

> void **)**

*Description* Creates a sequentially consistent acquire and release fence.

**Tags:**atp.Status=draft

<span id="page-22-0"></span>**8.4.5 Version API**

<span id="page-22-1"></span>**8.4.5.1 Bmc\_GetVersionInfo**

**[SWS\_Bmc\_91015]**{DRAFT} d

*Service ID [hex]* 0xFF *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* Bmc.h

<span id="page-22-2"></span>**8.5 Callback notifications**

<span id="page-22-3"></span>**8.6 Scheduled functions**

<span id="page-22-4"></span>**8.7 Expected interfaces**

<span id="page-22-5"></span>**8.7.1 Mandatory interfaces**

The Bmc library does not have scheduled functions.

c*()*

None.

None.

None.

23 of 24

*Service Name* Bmc\_GetVersionInfo (draft) *Syntax* void Bmc\_GetVersionInfo **(**

**)**

*Description* Returns the version information of this library. **Tags:**atp.Status=draft

Std\_VersionInfoType**\*** Versioninfo

*Parameters (out)* Versioninfo Pointer to where to store the version information of this module.

<span id="page-22-6"></span>**[SWS\_BMC\_00043] DRAFT** dIf source code for caller and callee of Bmc\_GetVersionInfo is available, the Bmc library should realize Bmc\_GetVersionInfo as a macro defined in the module's header file.c*[\(SRS\\_BSW\\_00407,](#page-7-13) [SRS\\_BSW\\_00411\)](#page-7-14)*

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

Format according [BSW00321]

<span id="page-23-0"></span>**8.7.2 Optional interfaces**

<span id="page-23-1"></span>**8.7.3 Configurable interfaces**

<span id="page-23-2"></span>**9 Sequence diagrams**

<span id="page-23-4"></span>**10.1 Published Information**

<span id="page-23-5"></span>**10.2 Configuration Option**

tion.c*[\(SRS\\_BSW\\_00448\)](#page-7-16)*

24 of 24

<span id="page-23-3"></span>**10 Configuration specification**

<span id="page-23-7"></span>**[SWS\_BMC\_00044] DRAFT** dThe standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-5-8) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modulesc*[\(SRS\\_BSW\\_00402,](#page-6-6) [SRS\\_BSW\\_00374,](#page-6-7) [SRS\\_BSW\\_-](#page-6-8)*

<span id="page-23-9"></span>**[SWS\_BMC\_00045] DRAFT** dThe Bmc library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in

However, a library vendor is allowed to add specific configuration options concerning

<span id="page-23-8"></span>**[SWS\_BMC\_00999] DRAFT** dThese requirements are not applicable to this specifica-

— AUTOSAR CONFIDENTIAL —

Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

Additional module-specific published parameters are listed below if applicable.

case of error shall not be configurable.c*[\(SRS\\_LIBS\\_00001\)](#page-7-15)*

<span id="page-23-6"></span>**A Not applicable requirements**

library implementation, e.g. for resource consumption optimization.

None.

None.

*[00379\)](#page-6-8)*

Not applicable.