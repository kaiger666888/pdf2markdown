• Service IDs cleaned up

• Bugfixes

Datatypes

finalized

1 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

• Initial release

• Cleaned up library

• No content changes

• Added note for MemoryAllocation

• Introduced BMC Atomic Datatypes

• Improved the structure of the 'error sections' of the SWS documents

• CONC\_643 "BSW Multicore Distribution"

• Reworked APIs to make use of Atomic

**Document Title** Specification of Basic Software

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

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

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 946

Multicore Library

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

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

3 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.1 Bmc\\_AtomicUType](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.2 Bmc\\_AtomicSType](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2.3 Bmc\\_AtomicFlagType](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3 Macro definitions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.4 Function definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.4.1 Flag Routines](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.4.1.1 Bmc\\_FlagTestAndSet](#page-16-2) . . . . . . . . . . . . . . . . . . 17 [8.4.1.2 Bmc\\_FlagClear](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . 17 [8.4.2 Load and Store Routines](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [8.4.2.1 Bmc\\_Load](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4.2.2 Bmc\\_Store](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.4.2.3 Bmc\\_Exchange](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [8.4.2.4 Bmc\\_CompareExchange](#page-20-0) . . . . . . . . . . . . . . . . 21 [8.4.3 Fetch Routines](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.3.1 Bmc\\_FetchAdd](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.3.2 Bmc\\_FetchSub](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 Error Classification](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 Development Errors](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 Runtime Errors](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.3 Production Errors](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.4 Extended Production Errors](#page-11-5) . . . . . . . . . . . . . . . . . . . . 12 [7.2 Initialization and Shutdown](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.3 Using Library API](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.4 Library Implementation](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[8.4.3.3 Bmc\\_FetchOr](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4.3.4 Bmc\\_FetchXor](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [8.4.3.5 Bmc\\_FetchAnd](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.4 Fence Routines](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.4.1 Bmc\\_ThreadFence](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 [8.4.5 Version API](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.5.1 Bmc\\_GetVersionInfo](#page-27-1) . . . . . . . . . . . . . . . . . . . 28

[8.5 Callback notifications](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.6 Scheduled functions](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.7 Expected Interfaces](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.7.1 Mandatory Interfaces](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.7.2 Optional Interfaces](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.7.3 Configurable interfaces](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . 29

[9 Sequence diagrams](#page-29-0) 30

[10 Configuration specification](#page-30-0) 31

[A History of Constraints and Specification Items](#page-31-0) 32

[A.1 Constraint and Specification Item History of this Document According](#page-31-1)

[A.2 Constraint and Specification Item History of this Document According](#page-31-5)

[A.3 Constraint and Specification Item History of this Document According](#page-32-2)

[B Not applicable requirements](#page-33-0) 34

4 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

[10.1 Published Information](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [10.2 Configuration Option](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[to AUTOSAR Release R22-11](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [A.1.1 Added Specification Items in R22-11](#page-31-2) . . . . . . . . . . . . . . . 32 [A.1.2 Changed Specification Items in R22-11](#page-31-3) . . . . . . . . . . . . . 32 [A.1.3 Deleted Specification Items in R22-11](#page-31-4) . . . . . . . . . . . . . . 32

[to AUTOSAR Release R23-11](#page-31-5) . . . . . . . . . . . . . . . . . . . . . . . . 32 [A.2.1 Added Specification Items in R23-11](#page-31-6) . . . . . . . . . . . . . . . 32 [A.2.2 Changed Specification Items in R23-11](#page-32-0) . . . . . . . . . . . . . 33 [A.2.3 Deleted Specification Items in R23-11](#page-32-1) . . . . . . . . . . . . . . 33

[to AUTOSAR Release R24-11](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.3.1 Added Specification Items in R24-11](#page-32-3) . . . . . . . . . . . . . . . 33 [A.3.2 Changed Specification Items in R24-11](#page-32-4) . . . . . . . . . . . . . 33 [A.3.3 Deleted Specification Items in R24-11](#page-32-5) . . . . . . . . . . . . . . 33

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

5 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-6-3) AUTOSAR glossary].

Bmc Basic Software Multicore Library

**Abbreviation/Acronym: Description:**

DET Default Error Tracer

The glossary below includes acronyms and abbreviations relevant to the Bmc module

s16 Mnemonic for sint16, specified in AUTOSAR\_SWS\_PlatformTypes s32 Mnemonic for sint32, specified in AUTOSAR\_SWS\_PlatformTypes s64 Mnemonic forsint64, specified in AUTOSAR\_SWS\_PlatformTypes s8 Mnemonic for sint8, specified in AUTOSAR\_SWS\_PlatformTypes u16 Mnemonic for uint16, specified in AUTOSAR\_SWS\_PlatformTypes u32 Mnemonic for uint32, specified in AUTOSAR\_SWS\_PlatformTypes u64 Mnemonic for uint64, specified in AUTOSAR\_SWS\_PlatformTypes u8 Mnemonic for uint8, specified in AUTOSAR\_SWS\_PlatformTypes

6 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_Libraries

<span id="page-6-6"></span>[4] Requirements on Libraries

<span id="page-6-2"></span>**3.2 Related specification**

also valid for BSWMulticoreLibrary.

quired specification for BSWMulticoreLibrary.

<span id="page-6-4"></span>[2] General Specification of Basic Software Modules

<span id="page-6-5"></span>[3] General Requirements on Basic Software Modules

<span id="page-6-3"></span>[1] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-6-4), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

7 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

8 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-7-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-8-0"></span>**5 Dependencies to other modules**

dThe Bmc module shall provide the following files: C files Bmc\_<name>.c used to implement the library. All C files shall be pre-fixed with 'Bmc\_'. The header file Bmc.h provides all public function prototypes and types defined by the Bmc library specifica-

Implementation and grouping of routines with respect to C files is recommended as per

Option 1: <Name> can be a function name providing one C file per function, e.g.:

Option 3: <Name> can be removed so that a single C file shall contain all Bmc functions, e.g.: Bmc.c. Using one of the above options gives certain flexibility of choosing suitable granularity with reduced number of C files. Linking only on-demand is also possible in

9 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

options below and there is no restriction to follow these proposals.

Option 2: <Name> can be a common name of a group of functions:

2.2 Group by other methods (individual grouping allowed)

*Upstream requirements:* [SRS\\_LIBS\\_00005](#page-9-1)

<span id="page-8-1"></span>**[SWS\_BMC\_00001]**

Bmc\_FlagClear.c etc.

case of some options.

2.1 Group by routine family:

e.g.: Bmc\_Flag.c, Bmc\_Fetch.c

tion.c

[\[SWS\\_BMC\\_00015\]](#page-13-0)

[\[SWS\\_BMC\\_00016\]](#page-13-1)

[\[SWS\\_BMC\\_00014\]](#page-13-2)

[\[SWS\\_BMC\\_00044\]](#page-30-3)

[\[SWS\\_BMC\\_00015\]](#page-13-0)

[\[SWS\\_BMC\\_00044\]](#page-30-3)

[\[SWS\\_BMC\\_00044\]](#page-30-3)

[\[SWS\\_BMC\\_00043\]](#page-27-4)

[\[SWS\\_BMC\\_00043\]](#page-27-4)

[\[SWS\\_BMC\\_00013\]](#page-13-3)

[\[SWS\\_BMC\\_00999\]](#page-33-1)

[\[SWS\\_BMC\\_00045\]](#page-30-4)

[\[SWS\\_BMC\\_00005\]](#page-11-7)

[\[SWS\\_BMC\\_00006\]](#page-12-2)

[\[SWS\\_BMC\\_00007\]](#page-12-3)

[\[SWS\\_BMC\\_00001\]](#page-8-1)

The following tables reference the requirements specified in [\[3\]](#page-6-5), [\[4\]](#page-6-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Modules shall use only AUTOSAR data types instead of native C data

shall be compiler and platform

constants shall be placed and organized in a standard type header

provide a readable module vendor

module identifier in the header file and in the module XML description

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

possibility to define RAM segments which are not to be initialized during

requirements from other modules

all BSW modules and application

library functions shall not be

file with its public interface

<span id="page-9-5"></span>**[SRS\_LIBS\_00007]** Using a library should be documented [\[SWS\\_BMC\\_00008\]](#page-12-4) [\[SWS\\_BMC\\_00012\]](#page-13-4)

5

10 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-9"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

types

<span id="page-9-7"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-9-14"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-9-8"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-9-15"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-9-13"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-9-11"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-9-12"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-9-6"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-9-17"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-9-16"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

configurable

<span id="page-9-2"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-9-3"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

<span id="page-9-4"></span>**[SRS\_LIBS\_00004]** Using libraries shall not pass through a port interface

<span id="page-9-1"></span>**[SRS\_LIBS\_00005]** Each library shall provide one header

implementation

<span id="page-9-10"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

independent

identification

[\[SWS\\_BMC\\_00009\]](#page-12-5)

[\[SWS\\_BMC\\_00011\]](#page-13-6)

4

**Table 6.1: Requirements Tracing**

11 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

**Requirement Description Satisfied by**

microcontroller so that the library code is shared between all callers

<span id="page-10-1"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_BMC\\_00010\]](#page-13-5)

<span id="page-10-0"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-10-2"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

Section "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

dThe Bmc library shall not require an initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM, thus the

12 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-11-2"></span>**7.1.1 Development Errors**

<span id="page-11-3"></span>**7.1.2 Runtime Errors**

There are no runtime errors.

<span id="page-11-4"></span>**7.1.3 Production Errors**

<span id="page-11-7"></span>**[SWS\_BMC\_00005]**

library shall be ready.c

There are no production errors.

<span id="page-11-5"></span>**7.1.4 Extended Production Errors**

There are no extended production errors.

<span id="page-11-6"></span>**7.2 Initialization and Shutdown**

*Upstream requirements:* [SRS\\_LIBS\\_00002](#page-9-2)

BSW modules.

<span id="page-12-2"></span>**[SWS\_BMC\_00006]**

<span id="page-12-3"></span>**[SWS\_BMC\_00007]**

<span id="page-12-4"></span>**[SWS\_BMC\_00008]**

they are integrated.c

<span id="page-12-5"></span>**[SWS\_BMC\_00009]**

<span id="page-12-0"></span>**7.3 Using Library API**

*Upstream requirements:* [SRS\\_LIBS\\_00003](#page-9-3)

*Upstream requirements:* [SRS\\_LIBS\\_00004](#page-9-4)

*Upstream requirements:* [SRS\\_LIBS\\_00007](#page-9-5)

options for the purpose of mapping.

<span id="page-12-1"></span>**7.4 Library Implementation**

*Upstream requirements:* [SRS\\_LIBS\\_00015](#page-10-0)

callers in different memory partitions.c

is required. It is a pure function call.c

dThe Bmc library shall not require a shutdown operation phase.c

dThe Bmc API can be directly called from BSW modules or SWCs. No port definition

dUsing a library should be documented. If a BSW module or a SWC uses a library, the developer should add an ImplementationDependencyOnArtifact in the BSW/SWC template. minVersion and maxVersion parameters correspond to the supplier version. In case of an AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behavior, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where

The user has to ensure that atomic data are allocated in a memory which allows atomic access. Hence it might be useful to use a vendor specific but unique {refinement} keyword in the memory allocation keyword (MAKW) or respective software addressing methods (SwAddrMethod) which can be used to derive according MemoryAllocation

dThe Bmc library shall be implemented in a way that the code can be shared among

13 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

dUsage of macros should be avoided. The functions should be declared as functions

dA library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions because a library function shall be re-entrant.

dThe library, written in the C programming language, should conform to the MISRA C

dEach AUTOSAR library Module implementation <library>\*.c and <library>\*.h shall map their code to memory sections using the AUTOSAR memory mapping mech-

dEach AUTOSAR library Module implementation <library>\*.c that uses AUTOSAR integer data types and/or the standard return type, shall include the header file

dAll AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types unless this library is clearly identified to be

dAll AUTOSAR library Modules should avoid direct use of compiler and platform specific keywords unless this library is clearly identified to be compliant only with one

14 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-13-5"></span>**[SWS\_BMC\_00010]**

or inline functions.c

<span id="page-13-6"></span>**[SWS\_BMC\_00011]**

<span id="page-13-4"></span>**[SWS\_BMC\_00012]**

<span id="page-13-3"></span>**[SWS\_BMC\_00013]**

<span id="page-13-2"></span>**[SWS\_BMC\_00014]**

Std\_Types.h.c

<span id="page-13-0"></span>**[SWS\_BMC\_00015]**

<span id="page-13-1"></span>**[SWS\_BMC\_00016]**

platform.c

anism.c

*Upstream requirements:* [SRS\\_LIBS\\_00017](#page-10-1)

*Upstream requirements:* [SRS\\_LIBS\\_00018](#page-10-2)

*Upstream requirements:* [SRS\\_LIBS\\_00007](#page-9-5)

*Upstream requirements:* [SRS\\_BSW\\_00437](#page-9-6)

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-9-7)

compliant only with one platform.c

*Upstream requirements:* [SRS\\_BSW\\_00306](#page-9-10)

*Upstream requirements:* [SRS\\_BSW\\_00378,](#page-9-8) [SRS\\_BSW\\_00304](#page-9-9)

But other BSW modules functions may not be re-entrant.c

Standard. Please refer to SWS\_BSW\_00115 for more details.c

<span id="page-14-0"></span>**8 API specification**

In this chapter, all types included from the following files are listed.

<span id="page-14-5"></span>**[SWS\_Bmc\_91016] Definition of datatype Bmc\_AtomicUType** d

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

(e.g. uint32/sint32 for a 32 bit microcontroller).

<span id="page-14-6"></span>**[SWS\_Bmc\_91000] Definition of imported datatypes of module Bmc** d

Note: Most likely the Bmc AtomicTypes will be the native datatype of the microcontroller

*Range* - – The Bmc\_AtomicUType shall

*Description* The type shall be used for all unsigned data items, which are used for Bmc library functions.

15 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-14-1"></span>**8.1 Imported types**

<span id="page-14-2"></span>**8.2 Type definitions**

<span id="page-14-3"></span>**8.2.1 Bmc\_AtomicUType**

<span id="page-14-4"></span>*Name* Bmc\_AtomicUType

*Kind* Type *Derived from* uint

*Available via* Bmc.h

c

c

AUTOSAR CP R24-11

always be mapped to a platform specific type where atomic operations can be realized by the respective HW platform, to ensure that all the operations performed on this type are lock-free

<span id="page-15-0"></span>**8.2.2 Bmc\_AtomicSType**

<span id="page-15-4"></span>*Name* Bmc\_AtomicSType

*Kind* Type *Derived from* sint

*Available via* Bmc.h

<span id="page-15-1"></span>**8.2.3 Bmc\_AtomicFlagType**

*Name* Bmc\_AtomicFlagType

*Kind* Type *Derived from* boolean

*Available via* Bmc.h

<span id="page-15-2"></span>**8.3 Macro definitions**

No Macro definitions.

c

c

<span id="page-15-5"></span>**[SWS\_Bmc\_91017] Definition of datatype Bmc\_AtomicSType** d

*Range* - – The Bmc\_AtomicSType shall

*Description* The type shall be used for all signed data items, which are used for Bmc library functions.

<span id="page-15-6"></span>**[SWS\_Bmc\_91018] Definition of datatype Bmc\_AtomicFlagType** d

*Range* - – The Bmc\_AtomicFlagType shall

16 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

*Description* The type shall be used for all Flag data items, which are used for Bmc library functions.

AUTOSAR CP R24-11

always be mapped to a platform specific type where atomic operations can be realized by the respective HW platform, to ensure that all the operations performed on this type are lock-free

<span id="page-15-3"></span>always be mapped to a platform specific type where atomic operations can be realized by the respective HW platform, to insure that all the operations performed on this type are lock-free

Note: All atomic operations will provide sequentially consistent ordering (see https://en.cppreference.com/w/c/atomic/memory\_order#Sequentially-

<span id="page-16-6"></span>**[SWS\_Bmc\_91003] Definition of API function Bmc\_FlagTestAndSet** d

<span id="page-16-4"></span>[volatile Bmc\\_AtomicFlagType\\*](#page-15-3) Object

*Return value* boolean The value pointed to by Object immediately before the effects

**[SWS\_BMC\_00019]** dThe function [Bmc\\_FlagTestAndSet](#page-16-4) atomically sets the value pointed to by Object to TRUE. It returns this value before the operation, i.e., TRUE, if it

<span id="page-16-0"></span>**8.4 Function definitions**

<span id="page-16-2"></span>**8.4.1.1 Bmc\_FlagTestAndSet**

*Service Name* Bmc\_FlagTestAndSet

*Syntax* boolean Bmc\_FlagTestAndSet (

*Parameters (inout)* Object Object

was already set and FALSE otherwise.c

*Description* Atomically sets the value pointed to by Object to true.

<span id="page-16-7"></span>**[SWS\_Bmc\_91004] Definition of API function Bmc\_FlagClear** d

<span id="page-16-5"></span>[volatile Bmc\\_AtomicFlagType\\*](#page-15-3) Object

5

17 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

)

consistent\_ordering).

<span id="page-16-1"></span>**8.4.1 Flag Routines**

*Service ID [hex]* 0x01

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-16-3"></span>**8.4.1.2 Bmc\_FlagClear**

*Service ID [hex]* 0x02

*Service Name* Bmc\_FlagClear

*Syntax* void Bmc\_FlagClear (

)

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

4

**[SWS\_BMC\_00021]** dThe function [Bmc\\_FlagClear](#page-16-5) atomically sets the value pointed

<span id="page-17-2"></span>**[SWS\_BMC\_00046]** dAll load and store routines shall implicitly make use of the feature

[const volatile Bmc\\_AtomicUType\\*](#page-14-4) Object

18 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

to by Object to FALSE.c

<span id="page-17-1"></span>**8.4.2.1 Bmc\_Load**

*Service Name* Bmc\_Load\_u

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Service ID [hex]* 0x10

*Parameters (out)* None

*Available via* Bmc.h

c

<span id="page-17-0"></span>**8.4.2 Load and Store Routines**

explicitly introduced by [Bmc\\_ThreadFence](#page-26-2).c

*Syntax* [Bmc\\_AtomicUType](#page-14-4) Bmc\_Load\_u (

)

*Parameters (inout)* Object –

<span id="page-17-3"></span>**[SWS\_Bmc\_91019] Definition of API function Bmc\_Load\_u** d

*Return value* [Bmc\\_AtomicUType](#page-14-4) The value pointed to by Object *Description* Atomically loads the value pointed to by Object and returns it.

c

*Parameters (inout)* Object Object

*Description* Atomically sets the value pointed to by Object to false.

<span id="page-18-1"></span>**[SWS\_Bmc\_91020] Definition of API function Bmc\_Load\_s** d

*Return value* [Bmc\\_AtomicSType](#page-15-4) The value pointed to by Object *Description* Atomically loads the value pointed to by Object and returns it.

<span id="page-18-2"></span>**[SWS\_Bmc\_91021] Definition of API function Bmc\_Store\_u** d

[Bmc\\_AtomicUType](#page-14-4) Desired

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object,

*Description* Atomically replaces the value pointed to by Object with the value of Desired.

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object,

5

19 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-18-3"></span>**[SWS\_Bmc\_91022] Definition of API function Bmc\_Store\_s** d

[Bmc\\_AtomicSType](#page-15-4) Desired

[const volatile Bmc\\_AtomicSType\\*](#page-15-4) Object

*Service Name* Bmc\_Load\_s

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Service ID [hex]* 0x14

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-18-0"></span>**8.4.2.2 Bmc\_Store**

*Service Name* Bmc\_Store\_u

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x20

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

*Service Name* Bmc\_Store\_s

*Syntax* void Bmc\_Store\_s (

)

*Syntax* void Bmc\_Store\_u (

)

*Parameters (inout)* Object Object

*Parameters (in)* Desired Value to be stored

c

c

*Syntax* [Bmc\\_AtomicSType](#page-15-4) Bmc\_Load\_s (

)

*Parameters (inout)* Object –

4

*Description* Atomically replaces the value pointed to by Object with the value of Desired.

<span id="page-19-1"></span>**[SWS\_Bmc\_91025] Definition of API function Bmc\_Exchange\_u** d

[Bmc\\_AtomicUType](#page-14-4) Desired

<span id="page-19-2"></span>**[SWS\_Bmc\_91026] Definition of API function Bmc\_Exchange\_s** d

[Bmc\\_AtomicSType](#page-15-4) Desired

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object,

5

20 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the value of Desired and returns the value pointed to by Object immediately before the effects.

*Service ID [hex]* 0x24

*Parameters (out)* None *Return value* None

*Available via* Bmc.h

<span id="page-19-0"></span>**8.4.2.3 Bmc\_Exchange**

*Service ID [hex]* 0x30

*Parameters (out)* None

*Available via* Bmc.h

*Service ID [hex]* 0x34

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Bmc\_Exchange\_s

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Bmc\_Exchange\_u

*Syntax* [Bmc\\_AtomicUType](#page-14-4) Bmc\_Exchange\_u (

*Parameters (in)* Desired Value to be stored

*Syntax* [Bmc\\_AtomicSType](#page-15-4) Bmc\_Exchange\_s (

)

)

*Parameters (inout)* Object Object

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (in)* Desired Value to be stored

*Parameters (inout)* Object Object

4

*Return value* [Bmc\\_AtomicSType](#page-15-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the value of Desired and returns the value pointed to by Object immediately before the effects.

<span id="page-20-1"></span>**[SWS\_Bmc\_91023] Definition of API function Bmc\_CompareExchange\_u** d

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object, [Bmc\\_AtomicUType\\*](#page-14-4) Expected, [Bmc\\_AtomicUType](#page-14-4) Desired

Expected Value to be stored

Expected with the value pointed to by Object.

*Description* Atomically compares the value pointed to by Object for equality with that in Expected, and if

<span id="page-20-2"></span>**[SWS\_Bmc\_91024] Definition of API function Bmc\_CompareExchange\_s** d

5

21 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object, [Bmc\\_AtomicSType\\*](#page-15-4) Expected, [Bmc\\_AtomicSType](#page-15-4) Desired

true, replaces the value pointed to by Object with Desired, and if false, updates the value in

*Parameters (in)* Desired Value to be stored

*Parameters (inout)* Object Object

*Parameters (out)* None

*Available via* Bmc.h

*Service ID [hex]* 0x40

*Parameters (out)* None

*Available via* Bmc.h

*Service ID [hex]* 0x44

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-20-0"></span>**8.4.2.4 Bmc\_CompareExchange**

*Service Name* Bmc\_CompareExchange\_u

)

*Parameters (inout)* Object Object

*Service Name* Bmc\_CompareExchange\_s

)

*Syntax* boolean Bmc\_CompareExchange\_s (

*Syntax* boolean Bmc\_CompareExchange\_u (

*Parameters (in)* Desired Value to be stored

*Return value* boolean The result of the comparison

c

c

4

*Description* Atomically compares the value pointed to by Object for equality with that in Expected, and if

<span id="page-21-2"></span>**[SWS\_BMC\_00047]** dAll fetch routines shall implicitly make use of the feature explicitly

true, replaces the value pointed to by Object with Desired, and if false, updates the value in

Expected Value to be stored

Expected with the value pointed to by Object.

<span id="page-21-3"></span>**[SWS\_Bmc\_91027] Definition of API function Bmc\_FetchAdd\_u** d

[Bmc\\_AtomicUType](#page-14-4) Operand

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the addition applied to the

22 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

value pointed to by Object and the given Operand.

*Reentrancy* Reentrant

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-21-0"></span>**8.4.3 Fetch Routines**

<span id="page-21-1"></span>**8.4.3.1 Bmc\_FetchAdd**

*Service ID [hex]* 0x50

*Parameters (out)* None

*Available via* Bmc.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

introduced by [Bmc\\_ThreadFence](#page-26-2).c

*Service Name* Bmc\_FetchAdd\_u

*Syntax* [Bmc\\_AtomicUType](#page-14-4) Bmc\_FetchAdd\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

c

*Parameters (in)* Desired Value to be stored

*Return value* boolean The result of the comparison

*Parameters (inout)* Object Object

<span id="page-22-1"></span>**[SWS\_Bmc\_91028] Definition of API function Bmc\_FetchAdd\_s** d

[Bmc\\_AtomicSType](#page-15-4) Operand

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object,

*Return value* [Bmc\\_AtomicSType](#page-15-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the addition applied to the

value pointed to by Object and the given Operand.

<span id="page-22-2"></span>**[SWS\_Bmc\_91033] Definition of API function Bmc\_FetchSub\_u** d

[Bmc\\_AtomicUType](#page-14-4) Operand

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the subtraction applied to the value pointed to by Object and the given Operand.

23 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

*Service Name* Bmc\_FetchAdd\_s

*Service ID [hex]* 0x54

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-22-0"></span>**8.4.3.2 Bmc\_FetchSub**

*Service ID [hex]* 0x60

*Parameters (out)* None

*Available via* Bmc.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Bmc\_FetchSub\_u

*Syntax* [Bmc\\_AtomicUType](#page-14-4) Bmc\_FetchSub\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Bmc\\_AtomicSType](#page-15-4) Bmc\_FetchAdd\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

<span id="page-23-2"></span>**[SWS\_Bmc\_91034] Definition of API function Bmc\_FetchSub\_s** d

[Bmc\\_AtomicSType](#page-15-4) Operand

<span id="page-23-1"></span>**[SWS\_Bmc\_91031] Definition of API function Bmc\_FetchOr\_u** d

[Bmc\\_AtomicUType](#page-14-4) Operand

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the or-operation applied to

24 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

the value pointed to by Object and the given Operand.

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object,

*Return value* [Bmc\\_AtomicSType](#page-15-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the subtraction applied to the value pointed to by Object and the given Operand.

*Service Name* Bmc\_FetchSub\_s

*Service ID [hex]* 0x64

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-23-0"></span>**8.4.3.3 Bmc\_FetchOr**

*Service ID [hex]* 0x70

*Parameters (out)* None

*Available via* Bmc.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Bmc\_FetchOr\_u

*Syntax* [Bmc\\_AtomicUType](#page-14-4) Bmc\_FetchOr\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Bmc\\_AtomicSType](#page-15-4) Bmc\_FetchSub\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

<span id="page-24-1"></span>**[SWS\_Bmc\_91032] Definition of API function Bmc\_FetchOr\_s** d

[Bmc\\_AtomicSType](#page-15-4) Operand

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object,

*Return value* [Bmc\\_AtomicSType](#page-15-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the or-operation applied to

the value pointed to by Object and the given Operand.

<span id="page-24-2"></span>**[SWS\_Bmc\_91035] Definition of API function Bmc\_FetchXor\_u** d

[Bmc\\_AtomicUType](#page-14-4) Operand

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object,

*Return value* [Bmc\\_AtomicUType](#page-14-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the xor-operation applied to

25 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

the value pointed to by Object and the given Operand.

*Service Name* Bmc\_FetchOr\_s

*Service ID [hex]* 0x74

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-24-0"></span>**8.4.3.4 Bmc\_FetchXor**

*Service ID [hex]* 0x84

*Parameters (out)* None

*Available via* Bmc.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Bmc\_FetchXor\_u

*Syntax* [Bmc\\_AtomicUType](#page-14-4) Bmc\_FetchXor\_u (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Bmc\\_AtomicSType](#page-15-4) Bmc\_FetchOr\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

<span id="page-25-2"></span>**[SWS\_Bmc\_91036] Definition of API function Bmc\_FetchXor\_s** d

[Bmc\\_AtomicSType](#page-15-4) Operand

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object,

*Return value* [Bmc\\_AtomicSType](#page-15-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the xor-operation applied to

the value pointed to by Object and the given Operand.

<span id="page-25-1"></span>**[SWS\_Bmc\_91029] Definition of API function Bmc\_FetchAnd\_u** d

[Bmc\\_AtomicUType](#page-14-4) Operand

[volatile Bmc\\_AtomicUType\\*](#page-14-4) Object,

Operand Value for the operation

*Return value* [Bmc\\_AtomicUType](#page-14-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the and-operation applied to the value pointed to by Object and the given Operand.

26 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

*Service Name* Bmc\_FetchXor\_s

*Service ID [hex]* 0x80

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-25-0"></span>**8.4.3.5 Bmc\_FetchAnd**

*Service ID [hex]* 0x90

*Parameters (out)* None

*Available via* Bmc.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Service Name* Bmc\_FetchAnd\_u

*Syntax* [Bmc\\_AtomicUType](#page-14-4) Bmc\_FetchAnd\_u (

)

*Parameters (inout)* Object Object

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Bmc\\_AtomicSType](#page-15-4) Bmc\_FetchXor\_s (

*Parameters (in)* Operand Value for the operation

)

*Parameters (inout)* Object Object

<span id="page-26-3"></span>**[SWS\_Bmc\_91030] Definition of API function Bmc\_FetchAnd\_s** d

[Bmc\\_AtomicSType](#page-15-4) Operand

[volatile Bmc\\_AtomicSType\\*](#page-15-4) Object,

Operand Value for the operation

<span id="page-26-4"></span>**[SWS\_Bmc\_91014] Definition of API function Bmc\_ThreadFence** d

*Description* Creates a sequentially consistent acquire and release fence.

An acquire and release fence instruction prevents the memory reordering of any read or write which precedes it in program order with any read or write which follows it in program order.

**[SWS\_BMC\_00041]** dThe function [Bmc\\_ThreadFence](#page-26-2) creates a sequentially consis-

27 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

*Return value* [Bmc\\_AtomicSType](#page-15-4) The value pointed to by Object immediately before the effects *Description* Atomically replaces the value pointed to by Object with the result of the and-operation applied to the value pointed to by Object and the given Operand.

*Service Name* Bmc\_FetchAnd\_s

*Service ID [hex]* 0x94

*Parameters (out)* None

*Available via* Bmc.h

<span id="page-26-0"></span>**8.4.4 Fence Routines**

*Service ID [hex]* 0x03

*Available via* Bmc.h

tent acquire and release fence.c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-26-1"></span>**8.4.4.1 Bmc\_ThreadFence**

*Service Name* Bmc\_ThreadFence

*Syntax* void Bmc\_ThreadFence (

<span id="page-26-2"></span>void )

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Syntax* [Bmc\\_AtomicSType](#page-15-4) Bmc\_FetchAnd\_s (

)

*Parameters (inout)* Object Object

Note: It may also serve as a compiler barrier which stops the compiler from moving instructions across it either way for optimization purposes. Any instruction that occurs in program order before this instruction will not be reordered after this instruction. Every instruction that occurs after this instruction will not be reordered before this instruction.

<span id="page-27-6"></span>**[SWS\_Bmc\_91015] Definition of API function Bmc\_GetVersionInfo** d

<span id="page-27-5"></span>Std\_VersionInfoType\* Versioninfo

*Parameters (out)* Versioninfo Pointer to where to store the version information of this module.

dIf source code for caller and callee of [Bmc\\_GetVersionInfo](#page-27-5) is available, the Bmc library should realize [Bmc\\_GetVersionInfo](#page-27-5) as a macro defined in the module's

28 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

Format according [BSW00321]

<span id="page-27-0"></span>**8.4.5 Version API**

<span id="page-27-1"></span>**8.4.5.1 Bmc\_GetVersionInfo**

*Service Name* Bmc\_GetVersionInfo

*Service ID [hex]* 0xFF *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* Bmc.h

<span id="page-27-2"></span>**8.5 Callback notifications**

<span id="page-27-3"></span>**8.6 Scheduled functions**

The Bmc library does not have scheduled functions.

<span id="page-27-4"></span>**[SWS\_BMC\_00043]**

header file.c

None.

c

*Syntax* void Bmc\_GetVersionInfo (

*Description* Returns the version information of this library.

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-9-11) [SRS\\_BSW\\_00411](#page-9-12)

)

<span id="page-28-0"></span>**8.7 Expected Interfaces**

<span id="page-28-1"></span>**8.7.1 Mandatory Interfaces**

There are no mandatory interfaces.

<span id="page-28-2"></span>**8.7.2 Optional Interfaces**

There are no optional interfaces.

<span id="page-28-3"></span>**8.7.3 Configurable interfaces**

module.

d

c

c

None.

the module.

In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

This section defines all interfaces that are required to fulfill the core functionality of the

<span id="page-28-4"></span>**[SWS\_Bmc\_91001] Definition of mandatory interfaces required by module Bmc**

This section defines all interfaces that are required to fulfill an optional functionality of

<span id="page-28-5"></span>**[SWS\_Bmc\_91002] Definition of optional interfaces requested by module Bmc** d

29 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

30 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-29-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-30-0"></span>**10 Configuration specification**

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-9-13) [SRS\\_BSW\\_00374,](#page-9-14) [SRS\\_BSW\\_00379](#page-9-15)

Additional module-specific published parameters are listed below if applicable.

dThe standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-6-5) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modulesc

dThe Bmc library shall not have any configuration options that may affect the functional behavior of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error shall not be

However, a library vendor is allowed to add specific configuration options concerning

31 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

library implementation, e.g. for resource consumption optimization.

<span id="page-30-1"></span>**10.1 Published Information**

<span id="page-30-2"></span>**10.2 Configuration Option**

*Upstream requirements:* [SRS\\_LIBS\\_00001](#page-9-16)

<span id="page-30-3"></span>**[SWS\_BMC\_00044]**

<span id="page-30-4"></span>**[SWS\_BMC\_00045]**

configurable.c

<span id="page-31-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release R22-11**

[\[SWS\\_Bmc\\_91034\]](#page-23-2) [\[SWS\\_Bmc\\_91035\]](#page-24-2) [\[SWS\\_Bmc\\_91036\]](#page-25-2)

[\[SWS\\_Bmc\\_91004\]](#page-16-7) [\[SWS\\_Bmc\\_91014\]](#page-26-4) [\[SWS\\_Bmc\\_91015\]](#page-27-6)

[SWS\_Bmc\_91011] [SWS\_Bmc\_91012] [SWS\_Bmc\_91013]

**According to AUTOSAR Release R23-11**

[\[SWS\\_Bmc\\_91000\]](#page-14-6) [\[SWS\\_Bmc\\_91001\]](#page-28-4) [\[SWS\\_Bmc\\_91002\]](#page-28-5)

<span id="page-31-2"></span>**A.1.1 Added Specification Items in R22-11**

<span id="page-31-3"></span>**A.1.2 Changed Specification Items in R22-11**

<span id="page-31-4"></span>**A.1.3 Deleted Specification Items in R22-11**

<span id="page-31-6"></span>**A.2.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-31-1"></span>**A.1 Constraint and Specification Item History of this Document**

[\[SWS\\_BMC\\_00046\]](#page-17-2) [\[SWS\\_BMC\\_00047\]](#page-21-2) [\[SWS\\_Bmc\\_91016\]](#page-14-5) [\[SWS\\_Bmc\\_91017\]](#page-15-5) [\[SWS\\_Bmc\\_91018\]](#page-15-6) [\[SWS\\_Bmc\\_91019\]](#page-17-3) [\[SWS\\_Bmc\\_91020\]](#page-18-1) [\[SWS\\_Bmc\\_91021\]](#page-18-2) [\[SWS\\_Bmc\\_91022\]](#page-18-3) [\[SWS\\_Bmc\\_91023\]](#page-20-1) [\[SWS\\_Bmc\\_91024\]](#page-20-2) [\[SWS\\_Bmc\\_91025\]](#page-19-1) [\[SWS\\_Bmc\\_91026\]](#page-19-2) [\[SWS\\_Bmc\\_91027\]](#page-21-3) [\[SWS\\_Bmc\\_91028\]](#page-22-1) [\[SWS\\_Bmc\\_91029\]](#page-25-1) [\[SWS\\_Bmc\\_91030\]](#page-26-3) [\[SWS\\_Bmc\\_91031\]](#page-23-1) [\[SWS\\_Bmc\\_91032\]](#page-24-1) [\[SWS\\_Bmc\\_91033\]](#page-22-2)

[\[SWS\\_BMC\\_00013\]](#page-13-3) [\[SWS\\_BMC\\_00014\]](#page-13-2) [\[SWS\\_BMC\\_00016\]](#page-13-1) [\[SWS\\_Bmc\\_91003\]](#page-16-6)

[SWS\_BMC\_00017] [SWS\_BMC\_00023] [SWS\_BMC\_00025] [SWS\_BMC\_00027] [SWS\_BMC\_00029] [SWS\_BMC\_00031] [SWS\_BMC\_00033] [SWS\_BMC\_00035] [SWS\_BMC\_00037] [SWS\_BMC\_00039] [SWS\_Bmc\_91005] [SWS\_Bmc\_91006] [SWS\_Bmc\_91007] [SWS\_Bmc\_91008] [SWS\_Bmc\_91009] [SWS\_Bmc\_91010]

<span id="page-31-5"></span>**A.2 Constraint and Specification Item History of this Document**

32 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

<span id="page-32-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-32-1"></span>**A.2.3 Deleted Specification Items in R23-11**

<span id="page-32-3"></span>**A.3.1 Added Specification Items in R24-11**

<span id="page-32-4"></span>**A.3.2 Changed Specification Items in R24-11**

[\[SWS\\_Bmc\\_91035\]](#page-24-2) [\[SWS\\_Bmc\\_91036\]](#page-25-2)

<span id="page-32-5"></span>**A.3.3 Deleted Specification Items in R24-11**

<span id="page-32-2"></span>**A.3 Constraint and Specification Item History of this Document**

[\[SWS\\_Bmc\\_91019\]](#page-17-3) [\[SWS\\_Bmc\\_91020\]](#page-18-1) [\[SWS\\_Bmc\\_91021\]](#page-18-2) [\[SWS\\_Bmc\\_91022\]](#page-18-3) [\[SWS\\_Bmc\\_91023\]](#page-20-1) [\[SWS\\_Bmc\\_91024\]](#page-20-2) [\[SWS\\_Bmc\\_91025\]](#page-19-1) [\[SWS\\_Bmc\\_91026\]](#page-19-2) [\[SWS\\_Bmc\\_91027\]](#page-21-3) [\[SWS\\_Bmc\\_91028\]](#page-22-1) [\[SWS\\_Bmc\\_91029\]](#page-25-1) [\[SWS\\_Bmc\\_91030\]](#page-26-3) [\[SWS\\_Bmc\\_91031\]](#page-23-1) [\[SWS\\_Bmc\\_91032\]](#page-24-1) [\[SWS\\_Bmc\\_91033\]](#page-22-2) [\[SWS\\_Bmc\\_91034\]](#page-23-2)

33 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

**According to AUTOSAR Release R24-11**

[\[SWS\\_Bmc\\_91025\]](#page-19-1) [\[SWS\\_Bmc\\_91026\]](#page-19-2)

none

none

none

<span id="page-33-0"></span>**B Not applicable requirements**

dThese requirements are not applicable to this specification.c

34 of 34 Document ID 946: AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary

*Upstream requirements:* [SRS\\_BSW\\_00448](#page-9-17)

<span id="page-33-1"></span>**[SWS\_BMC\_00999]**