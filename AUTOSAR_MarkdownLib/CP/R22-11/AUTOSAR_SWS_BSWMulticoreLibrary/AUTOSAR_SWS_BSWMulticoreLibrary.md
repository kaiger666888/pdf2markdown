• Introduced BMC Atomic Datatypes • Reworked APIs to make use of

• Improved the structure of the 'error sections' of the SWS documents

• CONC\_643 "BSW Multicore Distribution" finalized

Atomic Datatypes • Cleaned up library

• No content changes

• Initial release

**Document Title** Specification of Basic Software

**Document Change History**

1 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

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

**Document Identification No** 946

Multicore Library

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-14-0) 15

3 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.1 Bmc\\_AtomicUType](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.2 Bmc\\_AtomicSType](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.3 Bmc\\_AtomicFlagType](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [8.3 Macro definitions](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.4 Function definitions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.4.1 Flag Routines](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.4.1.1 Bmc\\_FlagTestAndSet](#page-16-1) . . . . . . . . . . . . . . . . . 17 [8.4.1.2 Bmc\\_FlagClear](#page-16-2) . . . . . . . . . . . . . . . . . . . . . 17 [8.4.2 Load and Store Routines](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [8.4.2.1 Bmc\\_Load](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4.2.2 Bmc\\_Store](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [8.4.2.3 Bmc\\_Exchange](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [8.4.2.4 Bmc\\_CompareExchange](#page-19-0) . . . . . . . . . . . . . . . 20 [8.4.3 Fetch Routines](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.4.3.1 Bmc\\_FetchAdd](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22

[7.1 Error Classification](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 Development Errors](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 Runtime Errors](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.3 Transient Faults](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.4 Production Errors](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.5 Extended Production Errors](#page-11-6) . . . . . . . . . . . . . . . . . . . 12 [7.2 Initialization and Shutdown](#page-11-7) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.3 Using Library API](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.4 Library Implementation](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[8.4.3.2 Bmc\\_FetchSub](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.4.3.3 Bmc\\_FetchOr](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [8.4.3.4 Bmc\\_FetchXor](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [8.4.3.5 Bmc\\_FetchAnd](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [8.4.4 Fence Routines](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.4.1 Bmc\\_ThreadFence](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [8.4.5 Version API](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.5.1 Bmc\\_GetVersionInfo](#page-26-3) . . . . . . . . . . . . . . . . . . 27

[8.5 Callback notifications](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.6 Scheduled functions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.7 Expected interfaces](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.7.1 Mandatory interfaces](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . 28 [8.7.2 Optional interfaces](#page-27-4) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.7.3 Configurable interfaces](#page-27-5) . . . . . . . . . . . . . . . . . . . . . 28

[9 Sequence diagrams](#page-28-0) 29

[10 Configuration specification](#page-29-0) 30

[A Not applicable requirements](#page-30-0) 31

4 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[10.1 Published Information](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [10.2 Configuration Option](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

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

This specification describes the functionality, API and the configuration of the

All routines are re-entrant and can be used by multiple runnables at the same time.

5 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-6-3) AUTOSAR glossary].

Bmc Basic Software Multicore Library

**Abbreviation/Acronym: Description:**

DET Default Error Tracer

The glossary below includes acronyms and abbreviations relevant to the Bmc module

s16 Mnemonic for sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for sint32, specified in AUTOSAR\_SWS\_PlatformTypes s64 Mnemonic forsint64, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for uint32, specified in AUTOSAR\_SWS\_PlatformTypes u64 Mnemonic for uint64, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for uint8, specified in AUTOSAR\_SWS\_PlatformTypes

6 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-6-6"></span>[4] Requirements on Libraries AUTOSAR\_SRS\_Libraries

<span id="page-6-2"></span>**3.2 Related specification**

also valid for BSWMulticoreLibrary.

quired specification for BSWMulticoreLibrary.

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-6-3"></span>[1] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-6-4), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

7 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-6-4"></span>[2] General Specification of Basic Software Modules

<span id="page-6-5"></span>[3] General Requirements on Basic Software Modules

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

8 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-7-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-8-0"></span>**5 Dependencies to other modules**

options below and there is no restriction to follow these proposals.

Option 2: <Name> can be a common name of a group of functions:

2.2 Group by other methods (individual grouping allowed)

Bmc library specification.c*[\(SRS\\_LIBS\\_00005\)](#page-10-0)*

Bmc\_FlagClear.c etc.

case of some options.

2.1 Group by routine family:

e.g.: Bmc\_Flag.c, Bmc\_Fetch.c

<span id="page-8-1"></span>**[SWS\_BMC\_00001]** dThe Bmc module shall provide the following files: C files Bmc\_<name>.c used to implement the library. All C files shall be pre-fixed with 'Bmc\_'. The header file Bmc.h provides all public function prototypes and types defined by the

Implementation and grouping of routines with respect to C files is recommended as per

Option 1: <Name> can be a function name providing one C file per function, e.g.:

Option 3: <Name> can be removed so that a single C file shall contain all Bmc functions, e.g.: Bmc.c. Using one of the above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in

9 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[\[SWS\\_BMC\\_00015\]](#page-12-2)

[\[SWS\\_BMC\\_00016\]](#page-13-0)

[\[SWS\\_BMC\\_00014\]](#page-12-3)

[\[SWS\\_BMC\\_00044\]](#page-29-3)

[\[SWS\\_BMC\\_00015\]](#page-12-2)

[\[SWS\\_BMC\\_00044\]](#page-29-3)

[\[SWS\\_BMC\\_00044\]](#page-29-3)

[\[SWS\\_BMC\\_00043\]](#page-27-6)

[\[SWS\\_BMC\\_00043\]](#page-27-6)

[\[SWS\\_BMC\\_00013\]](#page-12-4)

[\[SWS\\_BMC\\_00999\]](#page-30-1)

[\[SWS\\_BMC\\_00045\]](#page-29-4)

[\[SWS\\_BMC\\_00005\]](#page-11-8)

[\[SWS\\_BMC\\_00006\]](#page-12-5)

[\[SWS\\_BMC\\_00007\]](#page-12-6)

The following tables reference the requirements specified in [\[3\]](#page-6-5), [\[4\]](#page-6-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Modules shall use only

native C data types

platform independent

AUTOSAR data types instead of

Modules shall be compiler and

and constants shall be placed and organized in a standard type

provide a readable module vendor identification

provide a module identifier in the header file and in the module

a function to read out the version information of a dedicated module implementation

Modules shall apply a naming rule for enabling/disabling the

the possibility to define RAM segments which are not to be initialized during startup

requirements from other

library functions shall not be

before all BSW modules and

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-7"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-9-8"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-9-5"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

header file

boolean type

XML description file.

version information

existence of the API

<span id="page-9-12"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-9-6"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-9-13"></span>**[SRS\_BSW\_00379]** All software modules shall

<span id="page-9-11"></span>**[SRS\_BSW\_00402]** Each module shall provide

<span id="page-9-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-9-10"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-9-4"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide

<span id="page-9-15"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

modules

<span id="page-9-14"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

<span id="page-9-1"></span>**[SRS\_LIBS\_00002]** A library shall be operational

<span id="page-9-2"></span>**[SRS\_LIBS\_00003]** A library shall be operational

<span id="page-9-3"></span>**[SRS\_LIBS\_00004]** Using libraries shall not pass

configurable

application SW-Cs

until the shutdown

through a port interface

10 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[\[SWS\\_BMC\\_00001\]](#page-8-1)

[\[SWS\\_BMC\\_00008\]](#page-12-7) [\[SWS\\_BMC\\_00012\]](#page-12-8)

[\[SWS\\_BMC\\_00009\]](#page-12-9)

[\[SWS\\_BMC\\_00010\]](#page-12-10)

[\[SWS\\_BMC\\_00011\]](#page-12-11)

**Requirement Description Satisfied by**

header file with its public

the microcontroller so that the library code is shared between

11 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-10-0"></span>**[SRS\_LIBS\_00005]** Each library shall provide one

<span id="page-10-1"></span>**[SRS\_LIBS\_00007]** Using a library should be

interface

<span id="page-10-2"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure

all callers

<span id="page-10-3"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided

<span id="page-10-4"></span>**[SRS\_LIBS\_00018]** A library function may only call

library functions

documented

Section "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-11-8"></span>**[SWS\_BMC\_00005]** dThe Bmc library shall not require an initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the

12 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

OS or EcuM, thus the library shall be ready.c*[\(SRS\\_LIBS\\_00002\)](#page-9-1)*

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-11-2"></span>**7.1.1 Development Errors**

<span id="page-11-3"></span>**7.1.2 Runtime Errors**

<span id="page-11-4"></span>**7.1.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-11-5"></span>**7.1.4 Production Errors**

There are no production errors.

<span id="page-11-6"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

<span id="page-11-7"></span>**7.2 Initialization and Shutdown**

BSW modules.

<span id="page-12-5"></span>**[SWS\_BMC\_00006]** dThe Bmc library shall not require a shutdown operation phase.c

<span id="page-12-6"></span>**[SWS\_BMC\_00007]** dThe Bmc API can be directly called from BSW modules or SWCs. No port definition is required. It is a pure function call.c*[\(SRS\\_LIBS\\_00004\)](#page-9-3)*

<span id="page-12-7"></span>**[SWS\_BMC\_00008]** dUsing a library should be documented. If a BSW module or a SWC uses a library, the developer should add an ImplementationDependencyOnArtifact in the BSW/SWC template. minVersion and maxVersion parameters correspond to the supplier version. In case of an AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behavior, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the

<span id="page-12-9"></span>**[SWS\_BMC\_00009]** dThe Bmc library shall be implemented in a way that the code can

<span id="page-12-10"></span>**[SWS\_BMC\_00010]** dUsage of macros should be avoided. The functions should be

<span id="page-12-11"></span>**[SWS\_BMC\_00011]** dA library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions because a library function shall be re-entrant. But other BSW modules functions may not be re-entrant.c*[\(SRS\\_-](#page-10-4)*

<span id="page-12-8"></span>**[SWS\_BMC\_00012]** dThe library, written in the C programming language, should conform to the MISRA C Standard. Please refer to SWS\_BSW\_00115 for more details.c

<span id="page-12-4"></span>**[SWS\_BMC\_00013]** dEach AUTOSAR library Module implementation <library>\*.c and <library>\*.h shall map their code to memory sections using the AUTOSAR

<span id="page-12-3"></span>**[SWS\_BMC\_00014]** dEach AUTOSAR library Module implementation <library>\*.c that uses AUTOSAR integer data types and/or the standard return type, shall include

<span id="page-12-2"></span>**[SWS\_BMC\_00015]** dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types unless this library is clearly identified to be compliant only with one platform.c*[\(SRS\\_BSW\\_00378,](#page-9-6) [SRS\\_BSW\\_-](#page-9-7)*

13 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

be shared among callers in different memory partitions.c*[\(SRS\\_LIBS\\_00015\)](#page-10-2)*

AUTOSAR platform where they are integrated.c*[\(SRS\\_LIBS\\_00007\)](#page-10-1)*

declared as functions or inline functions.c*[\(SRS\\_LIBS\\_00017\)](#page-10-3)*

memory mapping mechanism.c*[\(SRS\\_BSW\\_00437\)](#page-9-4)*

the header file Std\_Types.h.c*[\(SRS\\_BSW\\_00348\)](#page-9-5)*

*[\(SRS\\_LIBS\\_00003\)](#page-9-2)*

<span id="page-12-0"></span>**7.3 Using Library API**

<span id="page-12-1"></span>**7.4 Library Implementation**

*[LIBS\\_00018\)](#page-10-4)*

*[00304\)](#page-9-7)*

*[\(SRS\\_LIBS\\_00007\)](#page-10-1)*

<span id="page-13-0"></span>**[SWS\_BMC\_00016]** dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keywords unless this library is clearly identified to be com-

14 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

pliant only with one platform.c*[\(SRS\\_BSW\\_00306\)](#page-9-8)*

<span id="page-14-0"></span>**8 API specification**

**Header file Imported Type**

(e.g. uint32/sint32 for a 32 bit microcontroller).

Std\_Types.h boolean

In this chapter, all types included from the following files are listed.

Note: Most likely the Bmc AtomicTypes will be the native datatype of the microcontroller

*Range* - – The Bmc\_AtomicUType shall

*Description* The type shall be used for all unsigned data items, which are used for Bmc library functions.

<span id="page-14-6"></span>5

15 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-14-1"></span>**8.1 Imported types**

<span id="page-14-2"></span>**8.2 Type definitions**

<span id="page-14-3"></span>**8.2.1 Bmc\_AtomicUType**

<span id="page-14-5"></span>*Name* Bmc\_AtomicUType

**[SWS\_Bmc\_91016]** d

*Kind* Type *Derived from* uint

*Available via* Bmc.h

<span id="page-14-4"></span>**8.2.2 Bmc\_AtomicSType**

*Name* Bmc\_AtomicSType

**[SWS\_Bmc\_91017]** d

*Kind* Type *Derived from* sint

c*()*

AUTOSAR CP R22-11

always be mapped to a platform specific type where atomic operations can be realized by the respective HW platform, to ensure that all the operations performed on this type are lock-free

4 *Range* - – The Bmc\_AtomicSType shall

*Description* The type shall be used for all signed data items, which are used for Bmc library functions.

*Range* - – The Bmc\_AtomicFlagType shall

Note: All atomic operations will provide sequentially consistent ordering (see https://en.cppreference.com/w/c/atomic/memory\_order#Sequentially-

16 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

*Description* The type shall be used for all Flag data items, which are used for Bmc library functions.

*Available via* Bmc.h

**[SWS\_Bmc\_91018]** d

*Kind* Type *Derived from* boolean

*Available via* Bmc.h

<span id="page-15-1"></span>**8.3 Macro definitions**

<span id="page-15-2"></span>**8.4 Function definitions**

No Macro definitions.

consistent\_ordering).

<span id="page-15-0"></span>**8.2.3 Bmc\_AtomicFlagType**

*Name* Bmc\_AtomicFlagType

c*()*

c*()*

AUTOSAR CP R22-11

always be mapped to a platform specific type where atomic operations can be realized by the respective HW platform, to ensure that all the operations performed on this type are lock-free

<span id="page-15-3"></span>always be mapped to a platform specific type where atomic operations can be realized by the respective HW platform, to insure that all the operations performed on this type are lock-free

<span id="page-16-0"></span>**8.4.1 Flag Routines**

**[SWS\_Bmc\_91003]** d

*Service ID [hex]* 0x01

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-16-2"></span>**8.4.1.2 Bmc\_FlagClear**

*Service ID [hex]* 0x02

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

to by Object to FALSE.c*()*

*Service Name* Bmc\_FlagClear

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

**[SWS\_Bmc\_91004]** d

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

<span id="page-16-1"></span>**8.4.1.1 Bmc\_FlagTestAndSet**

*Service Name* Bmc\_FlagTestAndSet

*Syntax* boolean Bmc\_FlagTestAndSet (

*Parameters (inout)* Object Object

was already set and FALSE otherwise.c*()*

*Syntax* void Bmc\_FlagClear (

)

*Parameters (inout)* Object Object

*Description* Atomically sets the value pointed to by Object to false.

*Description* Atomically sets the value pointed to by Object to true.

)

[volatile Bmc\\_AtomicFlagType\\*](#page-15-3) Object

*Return value* boolean The value pointed to by Object immediately before the effects

**[SWS\_BMC\_00019]** dThe function Bmc\_FlagTestAndSet atomically sets the value pointed to by Object to TRUE. It returns this value before the operation, i.e., TRUE, if it

[volatile Bmc\\_AtomicFlagType\\*](#page-15-3) Object

**[SWS\_BMC\_00021]** dThe function Bmc\_FlagClear atomically sets the value pointed

17 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

**[SWS\_BMC\_00046]** dAll load and store routines shall implicitly make use of the feature

[const volatile Bmc\\_AtomicUType\\*](#page-14-5) Object

[const volatile Bmc\\_AtomicSType\\*](#page-14-6) Object

18 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-17-0"></span>**8.4.2 Load and Store Routines**

<span id="page-17-1"></span>**8.4.2.1 Bmc\_Load**

**[SWS\_Bmc\_91019]** d

*Service Name* Bmc\_Load\_u

*Service ID [hex]* 0x10 to 0x13 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None

*Available via* Bmc.h

*Service Name* Bmc\_Load\_s

*Service ID [hex]* 0x14 to 0x17 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91020]** d

c*()*

c*()*

explicitly introduced by Bmc\_ThreadFence.c*()*

*Syntax* [Bmc\\_AtomicUType](#page-14-5) Bmc\_Load\_u (

)

*Parameters (inout)* Object –

*Syntax* [Bmc\\_AtomicSType](#page-14-6) Bmc\_Load\_s (

)

*Parameters (inout)* Object –

*Return value* [Bmc\\_AtomicUType](#page-14-5) The value pointed to by Object *Description* Atomically loads the value pointed to by Object and returns it.

*Return value* [Bmc\\_AtomicSType](#page-14-6) The value pointed to by Object *Description* Atomically loads the value pointed to by Object and returns it.

<span id="page-18-0"></span>**8.4.2.2 Bmc\_Store**

**[SWS\_Bmc\_91021]** d

*Service Name* Bmc\_Store\_u

*Service ID [hex]* 0x20 to 0x23 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

*Service Name* Bmc\_Store\_s

*Service ID [hex]* 0x24 to 0x27 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

<span id="page-18-1"></span>**8.4.2.3 Bmc\_Exchange**

*Service Name* Bmc\_Exchange\_u

*Syntax* [Bmc\\_AtomicUType](#page-14-5) Bmc\_Exchange\_u (

)

**[SWS\_Bmc\_91025]** d

*Syntax* void Bmc\_Store\_s (

)

*Parameters (inout)* Object Object

*Parameters (in)* Desired Value to be stored

**[SWS\_Bmc\_91022]** d

c*()*

c*()*

*Syntax* void Bmc\_Store\_u (

)

*Parameters (inout)* Object Object

*Parameters (in)* Desired Value to be stored

[volatile Bmc\\_AtomicUType\\*](#page-14-5) Object,

*Description* Atomically replaces the value pointed to by Object with the value of Desired.

[volatile Bmc\\_AtomicSType\\*](#page-14-6) Object,

*Description* Atomically replaces the value pointed to by Object with the value of Desired.

[const volatile Bmc\\_AtomicUType\\*](#page-14-5) Object,

5

19 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[Bmc\\_AtomicUType](#page-14-5) Desired

[Bmc\\_AtomicSType](#page-14-6) Desired

[Bmc\\_AtomicUType](#page-14-5) Desired

4

*Return value* [Bmc\\_AtomicUType](#page-14-5) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the value of Desired and returns the value pointed to by Object immediately before the effects.

[const volatile Bmc\\_AtomicSType\\*](#page-14-6) Object,

*Return value* [Bmc\\_AtomicSType](#page-14-6) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the value of Desired and returns the value pointed to by Object immediately before the effects.

> [volatile Bmc\\_AtomicUType\\*](#page-14-5) Object, [Bmc\\_AtomicUType\\*](#page-14-5) Expected, [Bmc\\_AtomicUType](#page-14-5) Desired

> > 5

20 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[Bmc\\_AtomicSType](#page-14-6) Desired

*Service ID [hex]* 0x30 to 0x33 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

*Service Name* Bmc\_Exchange\_s

*Service ID [hex]* 0x34 to 0x37 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91023]** d

<span id="page-19-0"></span>**8.4.2.4 Bmc\_CompareExchange**

*Service Name* Bmc\_CompareExchange\_u

)

*Service ID [hex]* 0x40 to 0x43 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* boolean Bmc\_CompareExchange\_u (

*Parameters (in)* Desired Value to be stored

**[SWS\_Bmc\_91026]** d

c*()*

c*()*

*Parameters (in)* Desired Value to be stored

*Syntax* [Bmc\\_AtomicSType](#page-14-6) Bmc\_Exchange\_s (

*Parameters (in)* Desired Value to be stored

)

*Parameters (inout)* Object Object

*Parameters (inout)* Object Object

4

*Description* Atomically compares the value pointed to by Object for equality with that in Expected, and if

true, replaces the value pointed to by Object with Desired, and if false, updates the value in

Expected Value to be stored

Expected with the value pointed to by Object.

[volatile Bmc\\_AtomicSType\\*](#page-14-6) Object, [Bmc\\_AtomicSType\\*](#page-14-6) Expected, [Bmc\\_AtomicSType](#page-14-6) Desired

Expected Value to be stored

Expected with the value pointed to by Object.

*Description* Atomically compares the value pointed to by Object for equality with that in Expected, and if

**[SWS\_BMC\_00047]** dAll fetch routines shall implicitly make use of the feature explicitly

21 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

true, replaces the value pointed to by Object with Desired, and if false, updates the value in

*Return value* boolean The result of the comparison

*Parameters (inout)* Object Object

*Service Name* Bmc\_CompareExchange\_s

)

*Parameters (inout)* Object Object

*Service ID [hex]* 0x44 to 0x47 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-20-0"></span>**8.4.3 Fetch Routines**

introduced by Bmc\_ThreadFence.c*()*

*Syntax* boolean Bmc\_CompareExchange\_s (

*Parameters (in)* Desired Value to be stored

*Return value* boolean The result of the comparison

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91024]** d

c*()*

c*()*

<span id="page-21-0"></span>**8.4.3.1 Bmc\_FetchAdd**

*Service Name* Bmc\_FetchAdd\_u

*Service ID [hex]* 0x50 to 0x53 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

*Service Name* Bmc\_FetchAdd\_s

*Service ID [hex]* 0x54 to 0x57 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91028]** d

c*()*

c*()*

*Syntax* [Bmc\\_AtomicUType](#page-14-5) Bmc\_FetchAdd\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

*Syntax* [Bmc\\_AtomicSType](#page-14-6) Bmc\_FetchAdd\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

[volatile Bmc\\_AtomicUType\\*](#page-14-5) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-5) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the addition applied to the

value pointed to by Object and the given Operand.

[volatile Bmc\\_AtomicSType\\*](#page-14-6) Object,

*Return value* [Bmc\\_AtomicSType](#page-14-6) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the addition applied to the

22 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

value pointed to by Object and the given Operand.

[Bmc\\_AtomicSType](#page-14-6) Operand

[Bmc\\_AtomicUType](#page-14-5) Operand

**[SWS\_Bmc\_91027]** d

<span id="page-22-0"></span>**8.4.3.2 Bmc\_FetchSub**

*Service Name* Bmc\_FetchSub\_u

*Service ID [hex]* 0x60 to 0x63 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

*Service Name* Bmc\_FetchSub\_s

*Service ID [hex]* 0x64 to 0x67 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91034]** d

c*()*

c*()*

*Syntax* [Bmc\\_AtomicUType](#page-14-5) Bmc\_FetchSub\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

*Syntax* [Bmc\\_AtomicSType](#page-14-6) Bmc\_FetchSub\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

[volatile Bmc\\_AtomicUType\\*](#page-14-5) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-5) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the subtraction applied to the value pointed to by Object and the given Operand.

[volatile Bmc\\_AtomicSType\\*](#page-14-6) Object,

*Return value* [Bmc\\_AtomicSType](#page-14-6) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the subtraction applied to the value pointed to by Object and the given Operand.

23 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[Bmc\\_AtomicSType](#page-14-6) Operand

[Bmc\\_AtomicUType](#page-14-5) Operand

**[SWS\_Bmc\_91033]** d

<span id="page-23-0"></span>**8.4.3.3 Bmc\_FetchOr**

**[SWS\_Bmc\_91031]** d

*Service Name* Bmc\_FetchOr\_u

*Service ID [hex]* 0x70 to 0x73 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

*Service Name* Bmc\_FetchOr\_s

*Service ID [hex]* 0x74 to 0x77 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91032]** d

c*()*

c*()*

*Syntax* [Bmc\\_AtomicUType](#page-14-5) Bmc\_FetchOr\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

*Syntax* [Bmc\\_AtomicSType](#page-14-6) Bmc\_FetchOr\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

[volatile Bmc\\_AtomicUType\\*](#page-14-5) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-5) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the or-operation applied to

the value pointed to by Object and the given Operand.

[volatile Bmc\\_AtomicSType\\*](#page-14-6) Object,

*Return value* [Bmc\\_AtomicSType](#page-14-6) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the or-operation applied to

24 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

the value pointed to by Object and the given Operand.

[Bmc\\_AtomicSType](#page-14-6) Operand

[Bmc\\_AtomicUType](#page-14-5) Operand

<span id="page-24-0"></span>**8.4.3.4 Bmc\_FetchXor**

*Service Name* Bmc\_FetchXor\_u

*Service ID [hex]* 0x80 to 0x83 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

*Service Name* Bmc\_FetchXor\_s

*Service ID [hex]* 0x84 to 0x87 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91036]** d

c*()*

c*()*

*Syntax* [Bmc\\_AtomicUType](#page-14-5) Bmc\_FetchXor\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

*Syntax* [Bmc\\_AtomicSType](#page-14-6) Bmc\_FetchXor\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

[volatile Bmc\\_AtomicUType\\*](#page-14-5) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-5) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the xor-operation applied to

the value pointed to by Object and the given Operand.

[volatile Bmc\\_AtomicSType\\*](#page-14-6) Object,

*Return value* [Bmc\\_AtomicSType](#page-14-6) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the xor-operation applied to

25 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

the value pointed to by Object and the given Operand.

[Bmc\\_AtomicSType](#page-14-6) Operand

[Bmc\\_AtomicUType](#page-14-5) Operand

**[SWS\_Bmc\_91035]** d

<span id="page-25-0"></span>**8.4.3.5 Bmc\_FetchAnd**

*Service Name* Bmc\_FetchAnd\_u

*Service ID [hex]* 0x90 to 0x93 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None

*Available via* Bmc.h

*Service Name* Bmc\_FetchAnd\_s

*Service ID [hex]* 0x94 to 0x97 *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None

*Available via* Bmc.h

**[SWS\_Bmc\_91030]** d

c*()*

c*()*

*Syntax* [Bmc\\_AtomicUType](#page-14-5) Bmc\_FetchAnd\_u (

)

*Parameters (inout)* Object Object

*Syntax* [Bmc\\_AtomicSType](#page-14-6) Bmc\_FetchAnd\_s (

)

*Parameters (inout)* Object Object

[volatile Bmc\\_AtomicUType\\*](#page-14-5) Object,

Operand Value for the operation

[volatile Bmc\\_AtomicSType\\*](#page-14-6) Object,

Operand Value for the operation

*Return value* [Bmc\\_AtomicSType](#page-14-6) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the and-operation applied to the value pointed to by Object and the given Operand.

26 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

[Bmc\\_AtomicSType](#page-14-6) Operand

*Return value* [Bmc\\_AtomicUType](#page-14-5) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the and-operation applied to the value pointed to by Object and the given Operand.

[Bmc\\_AtomicUType](#page-14-5) Operand

**[SWS\_Bmc\_91029]** d

An acquire and release fence instruction prevents the memory reordering of any read or write which precedes it in program order with any read or write which follows it in program order.

**[SWS\_BMC\_00041]** dThe function Bmc\_ThreadFence creates a sequentially consis-

Note: It may also serve as a compiler barrier which stops the compiler from moving instructions across it either way for optimization purposes. Any instruction that occurs in program order before this instruction will not be reordered after this instruction. Every instruction that occurs after this instruction will not be reordered before this instruction.

Std\_VersionInfoType\* Versioninfo

5

27 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-26-0"></span>**8.4.4 Fence Routines**

**[SWS\_Bmc\_91014]** d

*Service ID [hex]* 0x03

*Available via* Bmc.h

<span id="page-26-2"></span>**8.4.5 Version API**

**[SWS\_Bmc\_91015]** d

*Service ID [hex]* 0xFF *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

tent acquire and release fence.c*()*

<span id="page-26-3"></span>**8.4.5.1 Bmc\_GetVersionInfo**

*Service Name* Bmc\_GetVersionInfo

*Syntax* void Bmc\_GetVersionInfo (

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-26-1"></span>**8.4.4.1 Bmc\_ThreadFence**

*Service Name* Bmc\_ThreadFence

*Syntax* void Bmc\_ThreadFence (

void )

*Description* Creates a sequentially consistent acquire and release fence.

4 *Parameters (out)* Versioninfo Pointer to where to store the version information of this module.

<span id="page-27-6"></span>**[SWS\_BMC\_00043]** dIf source code for caller and callee of Bmc\_GetVersionInfo is available, the Bmc library should realize Bmc\_GetVersionInfo as a macro defined

28 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

in the module's header file.c*[\(SRS\\_BSW\\_00407,](#page-9-9) [SRS\\_BSW\\_00411\)](#page-9-10)*

*Return value* None

*Available via* Bmc.h

<span id="page-27-0"></span>**8.5 Callback notifications**

<span id="page-27-1"></span>**8.6 Scheduled functions**

<span id="page-27-2"></span>**8.7 Expected interfaces**

<span id="page-27-3"></span>**8.7.1 Mandatory interfaces**

<span id="page-27-4"></span>**8.7.2 Optional interfaces**

<span id="page-27-5"></span>**8.7.3 Configurable interfaces**

c*()*

None.

None.

None.

None.

None.

*Description* Returns the version information of this library.

The Bmc library does not have scheduled functions.

Format according [BSW00321]

29 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

<span id="page-28-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-29-0"></span>**10 Configuration specification**

<span id="page-29-3"></span>**[SWS\_BMC\_00044]** dThe standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-6-5) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modulesc*[\(SRS\\_BSW\\_00402,](#page-9-11) [SRS\\_BSW\\_00374,](#page-9-12) [SRS\\_BSW\\_00379\)](#page-9-13)*

<span id="page-29-4"></span>**[SWS\_BMC\_00045]** dThe Bmc library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of

However, a library vendor is allowed to add specific configuration options concerning

30 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary

Additional module-specific published parameters are listed below if applicable.

<span id="page-29-1"></span>**10.1 Published Information**

<span id="page-29-2"></span>**10.2 Configuration Option**

error shall not be configurable.c*[\(SRS\\_LIBS\\_00001\)](#page-9-14)*

library implementation, e.g. for resource consumption optimization.

<span id="page-30-0"></span>**A Not applicable requirements**

*[\(SRS\\_BSW\\_00448\)](#page-9-15)*

<span id="page-30-1"></span>**[SWS\_BMC\_00999]** dThese requirements are not applicable to this specification.c

31 of 31 Document ID 946: AUTOSAR\_SWS\_BSWMulticoreLibrary