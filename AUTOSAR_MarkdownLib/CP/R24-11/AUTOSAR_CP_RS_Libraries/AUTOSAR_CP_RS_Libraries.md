**Document Title** Requirements on Libraries

**Document Change History**

• Addition of MSF library

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

published

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 314

• Removal of the requirement SRS\_LIBS\_

• Addition of Requirements Tracing

• Addition of details about 64-bit CRC

• Added polynomial to CRC Library

• Reduced the scope of SRS\_LIBS\_

08535: only provide the current element

• Formal rework of Requirements tracing

• Fixed inconsistent Requirements table

• Link SRS requirements to new feature

• Typos correction: E2E instead of E2e (

• Enlargement of the scope of the initial document to general library requirement

• Rename from "Requirements on CRC Routines" to "Requirements on Libraries"

• Initial Release: Split from Requirements

• Formal updates according to TPS

Standardization Template

• Introduction of Error handling

• Introduction of E2E profiles

• Legal disclaimer revised

• Legal disclaimer revised

on Memory Services

• Removed the section 5.1.7

• Editorial changes

documents

Chapter1, Page 6)

4

00006

section

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

2 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-19-0) 20

[6 References](#page-20-0) 21

4 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 CRC library](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.2 SW-C End-to-End Communication Protection Library](#page-7-3) . . . . . 8 [4.2 Functional Requirements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Configuration](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Initialization](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.3 Normal Operation](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.4 Shutdown Operation](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.5 Fault Operation](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.6 CRC library](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 Non-Functional Requirements \(Qualities\)](#page-14-0) . . . . . . . . . . . . . . . . . . 15 [4.3.1 General](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3.2 CRC library](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.2.1 Compatibility](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.2.2 Others](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

libraries specified by AUTOSAR:

*Library short name: Description:*

Bfx Library of **B**it handling

Crc Library of CRC routines

needed in an ECU (BSW or SW-C).

to all libraries.

Mfx Library of **M**athematical **F**i**X**ed point calculations

Ifx Library of **I**nterpolation functions of **F**i**X**ed point Ifl Library of **I**nterpolation functions of **FL**oating point

Msf Library of **M**emory **S**tandard **F**unctions Efx Library of **E**xtended functions on **F**ixed point

Mfl Library of **M**athematical **FL**oating point point calculations

E2E SW-C End-to-End Communication Protection Library

CRC requirements are still present but in a dedicated chapter.

This document specifies requirements on the **AUTOSAR Libraries**. It applies to all the

Each of these libraries has its own independent SWS but this SRS document applies

Conformance to all requirements is mandatory for all implementations. "Configurable" also means, the requirement must be met, but such functionality can be disabled, if not

This document was initially dedicated to CRC routines. In order to keep traceability, the

5 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[1\]](#page-20-1)).

Traceability ([\[1\]](#page-20-1)).

force of these words.

the specification.

different course.

this label.

provides.)

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

6 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

not included in the AUTOSAR Glossary [\[2\]](#page-20-2).

**Abbreviation / Acronym: Description:**

BFX Library of Bit handling CRC Cyclic Redundancy check DET Default Error Tracer E2E End to End EcuM ECU Manager

EFX Extended function on Fixed point IFL Interpolation function s of FLoating point IFX Interpolation function s of FiXed point

MFL Mathematical FLoating point calculation MFX Mathematical FiXed point calculation

MSF Memory Standard Functions

OS Operating System

or SW-C)

AR AR\_

The glossary below includes acronyms and abbreviations relevant to Libraries that are

Abbreviation used in place of AUTOSAR

Library Set of APIs (i.e. functions) that may be called from any modules (BSW modules

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

7 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

API Application Programming Interface. Preferred term is "function".

<span id="page-7-0"></span>**4 Requirements Specification**

modules, from SW-C, from RTE or from Complex Drivers.

• Table based calculation (fast, but higher code size)

<span id="page-7-3"></span>**4.1.2 SW-C End-to-End Communication Protection Library**

• Runtime calculation (slow, but smaller code size)

• Different standard CRC generator polynomials

<span id="page-7-1"></span>**4.1 Functional Overview**

ematical services.

<span id="page-7-2"></span>**4.1.1 CRC library**

trollers.

This chapter describes all requirements driving the work to define the Libraries.

The AUTOSAR libraries provide other BSW modules and application SW-Cs with math-

The libraries offer C functions that can be called from source code, i.e. from BSW

The CRC Library provides functions for 8 bit, 16 bit, 32 bit and 64 bit CRC (cyclic

Hardware supported CRC calculation is already supported by automotive microcon-

The SW-C End-to-End Communication Protection Library (in short: E2E library) provides functions for detecting errors in (safety-related) communication between safetyrelated SW-Cs. The protection is done by means of protecting of safety-related data elements exchanged between SW-Cs, and the responsibility to protect/check the signal is given to the SW-Cs (application), which call directly the E2E library. The library is supposed to work over a priori any communication stack used for inter-SW-C communication, which are currently FlexRay, CAN and LIN. In future, when further communi-

8 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

cation stacks are added, there might be a need to add further E2E profiles.

redundancy check) calculations. The CRC library can be scaled in terms of

<span id="page-8-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_02080](#page-19-1)

SW-Cs.

**the library code is shared between all callers**

–

*Upstream requirements:* [RS\\_BRF\\_02072](#page-19-2)

–

not standardized by AUTOSAR

behavior, the SW-C may react unexpectedly.

between all callers of the shared library. *Rationale:* This enables to reduce the Flash memory consumption.

<span id="page-8-2"></span>**[SRS\_LIBS\_00001] The functional behavior of each library functions shall not be**

The functional behavior of library functions shall not be configurable. For some given inputs (c function parameters), a function shall return always the same outputs, as defined with the function specification. However, the internal behavior can be configurable. For examples: choose resource consumption strategy e.g. priority to CPU/RAM/ROM. But this is implementation specific and

A SW-C that uses a library function expects a deterministic and standardized behavior. It the SW integrator has the possibility to configure and change the

Division function. In case of division by zero, the function shall always return the same value. If the SW integrator has the possibility to configure this return value, it may be right for some SW-Cs but it may also be catastrophic for other

In case memory partitioning is enabled on a given microcontroller, then it shall be possible to configure the microcontroller so that the library code is shared

<span id="page-8-3"></span>**[SRS\_LIBS\_00015] It shall be possible to configure the microcontroller so that**

*Use Case:* In a partitioned system, SW-Cs in different partitions access the same library.

9 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

<span id="page-8-1"></span>**4.2.1 Configuration**

**configurable**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

d

<span id="page-9-3"></span>**[SRS\_LIBS\_00002] A library shall be operational before all BSW modules and**

*Rationale:* A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM, thus the library shall be ready.

<span id="page-9-2"></span>**[SRS\_LIBS\_00004] Using libraries shall not pass through a port interface**

SW-Cs shall directly invoke library functions, without passing through port RTE interface. To access the library API, the SW-Cs shall directly include the library

The SW developer should be free to use libraries without having to change the

The port+RTE mechanism is not required for library calls: no consistency

• Using library functions is a software designer decision. It is related to

• because, they are often used, library function shall be called in an efficient

Thus, the function can be directly called from the source code, e.g. runnables,

• Calling a library function is an elemental operation. It is not like a

SW-C interface description: reduce effort and inconsistencies

check, no queuing, no communication outside ECU, etc.

*Use Case:* Application includes floating point arithmetic library header, and calls floating point routines in control loop calculations, without crossing RTE.

5

10 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

implementation, not to SW-C interface.

client/server operation

without using RTE API.

*Use Case:* AUTOSAR OS initialization may call bit handling function

<span id="page-9-0"></span>**4.2.2 Initialization**

**application SW-Cs**

*Dependencies:* –

<span id="page-9-1"></span>**4.2.3 Normal Operation**

*Supporting Material:*

d

c

d

*Description:*

*Rationale:*

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01128](#page-19-3)

–

*Upstream requirements:* [RS\\_BRF\\_02080](#page-19-1)

header file.

way

4

<span id="page-10-1"></span>**[SRS\_LIBS\_00005] Each library shall provide one header file with its public in-**

Each library shall provide one header file with its public interface. This header shall declare all the public function prototypes and types defined by the library

All library functions shall be re-entrant, which means that they shall be able to

A library function only runs in the context of the caller, on the core where it is

Every BSW modules and SW-C will use the same functions in different tasks

handle several simultaneous, interleaved or/and concurrent requests.. A function, in order to be re-entrant, it (1) shall not call any non-re-entrant functions, (2) shall not write any global nor static variables. If some kind of data shall be handled, the callers have to create (define) them and pass them as

A library function is synchronous, e.g. it does not have wait points.

5

11 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

*Supporting Material:*

c

d

**terface**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

c

d

–

*Upstream requirements:* [RS\\_BRF\\_02080](#page-19-1)

*Use Case:* #include "AR\_MFX.h" *Dependencies:* [\[SRS\\_LIBS\\_00004\]](#page-9-2)

–

*Upstream requirements:* [RS\\_BRF\\_02088](#page-19-4)

specification.

<library short name>.h

The header file shall be named like:

Standardization of header file name

<span id="page-10-0"></span>**[SRS\_LIBS\_00009] All library functions shall be re-entrant**

function parameters.

Multitasking environments

called, in the same protection environment. A library function can only call library functions.

*Rationale:* Avoid consistency mechanisms which bring to weak efficiency

Access to function prototypes and types

4

**[SRS\_LIBS\_00010] A library shall define its own specific types in the library**

A library shall define (typedef) its own specific types in the library header file if

platform\_types.h. These types shall be identified in the corresponding SWS by

No new implementation-specific types are allowed in the implementation of the public library interface, i.e. other types that are not specified in the SWS shall

The implementation (typedef) can be different, e.g. according the platform. The caller shall not rely on any implementation. Using C operators on these specific

and only if they are not yet defined by AUTOSAR in std\_types.h and

the name and the description, but not the actual implementation.

A library may handle some specific types not defined by AUTOSAR Only SWS specified type are allowed in order to insure code portability independent from any specific AUTOSAR library implementation

<span id="page-11-0"></span>**[SRS\_LIBS\_00011] All function names and type names shall start with "Library**

*Description:* All function names and type names shall start with "Library short name\_"

Quickly identified AUTOSAR library calls in the code

12 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

Avoid collision with already existing library

**header file if and only if they are not yet defined by AUTOSAR** d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**short name\_"**

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c

d

c

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-19-5)

–

c

–

not be present.

types is forbidden.

*Use Case:* Types u64, S64 for the 64bits data math library

<span id="page-12-2"></span>**[SRS\_LIBS\_00012] Passing parameters with structure shall be allowed**

If a set of fixed parameters is required. They can be defined once in a structure

In some circumstances, it makes sense to group several function parameters

sint32 Kp, sint32 KpPos, sint32 KpNeg, sint32 WinPos, sint32 WinNeg )

sint16 EFX\_PGOV\_WIN (sint32 X, const PWin\_Type \* Struct)

[\[SRS\\_LIBS\\_00008\]](#page-16-2): if a parameter is added to the structure, a new structure name and a new function name shall be defined. So there is no risk that a new

A library shall be operational until the shutdown .A library should not require a shutdown operation phase. If so, it shall occur after all AUTOSAR BSW

• when some parameters can be grouped by functionality

structure field would be forgotten in case of library evolution.

Function calls become simpler.

and may be used several times.

• when there are many parameters,

sint16 EFX\_PGOV\_WIN ( sint32 X,

<span id="page-12-1"></span>**[SRS\_LIBS\_00003] A library shall be operational until the shutdown**

*Use Case:* AUTOSAR OS shutdown operation may call bit handling function

*Rationale:* A Library function may be called at the very latest step of ECU shutdown, e.g. even by the OS, thus the library shall be ready until the end

13 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

*Upstream requirements:* [RS\\_BRF\\_01240,](#page-19-6) [RS\\_BRF\\_02088](#page-19-4)

modules shutdown operations

into one of few structures:

*Upstream requirements:* [RS\\_BRF\\_02080](#page-19-1)

d

*Rationale:*

*Use Case:*

*Dependencies:*

–

<span id="page-12-0"></span>**4.2.4 Shutdown Operation**

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

–

<span id="page-13-0"></span>**4.2.5 Fault Operation**

d

*Description:*

*Rationale:*

*Supporting Material:*

**nomials**

*Description:*

d

<span id="page-13-1"></span>**4.2.6 CRC library**

c

**of input parameters, shall be listed in SWS**

function specification.

provide standardized behaviour

CRC 8-bit SAE-J850 (0x1D)

CRC 32-bit Ethernet IEEE-802 (0x04C11DB7)

CRC 64-bit ECMA 0x42F0E1EBA9EA3693

CRC 16-bit CRC-CCITT

CRC 32-bit 0xF4ACFB13

*Rationale:* These polynomials are considered to be standard.

Avoid fatal error,

underflow, etc.

*Dependencies:* [\[SRS\\_LIBS\\_00001\]](#page-8-2)

–

*Upstream requirements:* [RS\\_BRF\\_02096](#page-19-8)

*Upstream requirements:* [RS\\_BRF\\_01440](#page-19-7)

<span id="page-13-2"></span>**[SRS\_LIBS\_00013] The error cases, resulting in the check at runtime of the value**

function and the error case so it is determined case by case.

<span id="page-13-3"></span>**[SRS\_LIBS\_08525] The CRC library shall support the standard generator poly-**

The CRC library shall support the following generator polynomials:

5

14 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

*Use Case:* Division by zero, negative number of a square root, out of range, overflow,

Function should check at runtime (both in production and development code) the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the

All the error cases shall be listed in SWS and the function should return a specified value (in SWS) that is not configurable. This value is dependant of the

4

<span id="page-14-2"></span>**[SRS\_LIBS\_08518] The CRC Library shall provide different calculation methods,**

optimizing either performance or memory usage (e.g. for runtime calculation).

*Description:* The CRC Library shall provide different calculation methods (algorithm),

*Rationale:* Allow for optimization of code size or execution time depending on specific

15 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

FlexRay/Ethernet communication

<span id="page-14-0"></span>**4.3 Non-Functional Requirements (Qualities)**

**optimizing either performance or memory usage**

ECU requirements.

*Upstream requirements:* [RS\\_BRF\\_02096](#page-19-8)

–

communication

–

CRC 8-bit : Detect errors/inconsistent data in CAN/LIN/FlexRay Communication

CRC64: Detect errors/inconsistent data in NVRAM/RAM and ethernet/wireless

CRC16 and 32-bit : Detect errors/inconsistent data in NVRAM/RAM and

*Use Case:*

*Supporting Material:*

<span id="page-14-1"></span>**4.3.1 General**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

d

c

*Dependencies:* –

<span id="page-15-1"></span>**[SRS\_LIBS\_08526] The CRC Library shall support current standards of CRC cal-**

• hardware based (may be supported in the future) *Rationale:* Allow for optimization of code size or execution time depending on specific

<span id="page-15-0"></span>**[SRS\_LIBS\_08521] All CRC routines shall allow step-by-step-wise calculation of**

*Description:* All CRC routines shall allow step-by-step-wise calculation of a large data block that is passed by start address, length and start value. *Rationale:* CRC calculation of large data blocks without blocking the whole system.

16 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

not be triggered anymore and cause a reset.

The CRC calculation of a 4k ROM data block shall be performed. If the CRC routine would calculate the WHOLE block within one call, the watchdog would

Thus, the calculation has to be done in several steps (e.g. 16 byte wise)

The CRC Library shall support current standards of CRC calculation:

**culation**

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Use Case:* – *Dependencies:* –

**a large data block**

d

c

d

*Upstream requirements:* [RS\\_BRF\\_02096](#page-19-8)

–

*Upstream requirements:* [RS\\_BRF\\_02096](#page-19-8)

Example:

–

• table based

• runtime calculated

ECU requirements.

<span id="page-16-0"></span>**4.3.2 CRC library**

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-16-1"></span>**4.3.2.1 Compatibility**

*Upstream requirements:* [RS\\_BRF\\_02096](#page-19-8)

name.

function.

–

<span id="page-16-2"></span>**[SRS\_LIBS\_00008] For a given function prototype name, the behavior and the**

For a given function prototype name, the behavior and the parameters shall not evolve once it is a part of an AUTOSAR final release. For any reasons, if the specification of a behavior has to be changed in AUTOSAR release N+1, e.g. the WP LIBRARIES decides of a new feature, or a parameter/type has to be added/removed/modified from the specification, and if library implementations might be already in production, then a new function prototype shall be created.

implementation changes, a new type name and API name shall be created and

The previous one (AUTOSAR release N) shall be kept unchanged. In case of a type implementation is specified in SWS, then if this

In case of a type implementation is not defined in SWS, then the library developer is free to change the implementation without creating new type

Avoid having to integrate new library releases if SW-C do not require new

libraries(AUTOSAR specification) versions, he can (has to) purchase the latest

On a project, the integrator uses a library compatible with AR4.0, and a SW-C that use this library. On a next V cycle, a new library release compatible with AR4.1 is integrated. With the ascending compatibility rule, it is ensured that the SW-C will react in the same way even if new functions have been added.

if an integrator has to add different SW-C which rely on different

library version since the ascending compatibility is insured.

17 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

Avoid SW-C re-developing in case of library evolution.

**parameters shall not evolve once it is a part of an AUTOSAR final release**

the previous one shall be retained.

<span id="page-17-2"></span>**[SRS\_LIBS\_00016] A SW-C may use a non-AUTOSAR library available on the**

this library to be able to integrate the SW-C.

Allows freedom of implementation.

<span id="page-17-1"></span>**[SRS\_LIBS\_00007] Using a library should be documented**

Avoid name collisions.

A SW-C may use a non-AUTOSAR library available on the market. In this case,

This non-AUTOSAR library should respect the requirements of this document. It is recommended that non-AUTOSAR functions start with a specific vendor

the developer may not deliver this library but just mention it in the SW-C template (DependencyOnLibrary). It is the responsibility of the integrator to get

If a BSW module or a SW-C uses a Library, the developer should add an Implementation-DependencyOnLibrary in the BSW/SW-C template.

the AUTOSAR platform where they are integrated. *Rationale:* SW integrator to checks the AUTOSAR platform compatibilities while

18 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

integrating a BSW module or a SW-C

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SW-C or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SW-C or BSW modules shall be compatible with

**market**

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-17-0"></span>**4.3.2.2 Others**

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

d

d

*Upstream requirements:* [RS\\_BRF\\_02096](#page-19-8)

prefix

*Use Case:* Supplier specific libraries.

*Dependencies:* [\[SRS\\_LIBS\\_00011\]](#page-11-0)

–

*Upstream requirements:* [RS\\_BRF\\_01192](#page-19-9)

–

**[SRS\_LIBS\_00017] Usage of macros should be avoided** d

should not be used

of improper use

–

re-entrant.

<span id="page-18-0"></span>**[RS\_LIBS\_00019] Memory handling library**

standard C libraries.

*Dependencies:* [\[SRS\\_LIBS\\_00009\]](#page-10-0)

–

*Upstream requirements:* [RS\\_BRF\\_02072](#page-19-2)

*Dependencies:* [\[SRS\\_LIBS\\_00009\]](#page-10-0)

–

Multi-core architecture

Memory protection scheme

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

c

d

c

c

*Description:* The function should be declared as function or inline function. Macro #define

*Rationale:* Macros do not specify argument type and return type so there is more chance

A library function shall not call any BSW modules functions, e.g. the DET.

**[SRS\_LIBS\_00018] A library function may only call library functions** d

A library function can call other library functions.

*Rationale:* A library function shall be re-entrant. Other BSW modules functions may not be

*Description:* AUTOSAR shall offer memory handling functions similar to those found in

Standard C libraries are available as part of C compiler environments.

E.g. standard C types like size\_t or int shall be avoided in AUTOSAR.

19 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

Unfortunetally such libraries may interfere with the AUTOSAR environment and cannot be used in all situations. Therefore, AUTOSAR offers own variants of it.

<span id="page-19-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

communication between OSApplications

system diagnostic functionality

functionality which is in wide use in the automotive domain as libraries

computation of cyclic redundancy check sums as a library

components to be started before all BSW modules are initialized

architectural constraints which exist to use the RTE and the BSW

<span id="page-19-5"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

<span id="page-19-3"></span>**[RS\_BRF\_01128]** AUTOSAR shall allow software

<span id="page-19-9"></span>**[RS\_BRF\_01192]** AUTOSAR shall document all

<span id="page-19-6"></span>**[RS\_BRF\_01240]** AUTOSAR OS shall support

<span id="page-19-7"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support

<span id="page-19-2"></span>**[RS\_BRF\_02072]** AUTOSAR shall provide generic

<span id="page-19-1"></span>**[RS\_BRF\_02080]** AUTOSAR libraries shall use C interfaces

<span id="page-19-4"></span>**[RS\_BRF\_02088]** AUTOSAR library functionality shall be reentrant

<span id="page-19-8"></span>**[RS\_BRF\_02096]** AUTOSAR shall provide checksum

of these.

The following table references the features specified in [\[3\]](#page-20-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

20 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries

[\[SRS\\_LIBS\\_00011\]](#page-11-0)

[\[SRS\\_LIBS\\_00002\]](#page-9-3)

[\[SRS\\_LIBS\\_00007\]](#page-17-1)

[\[SRS\\_LIBS\\_00003\]](#page-12-1)

[\[SRS\\_LIBS\\_00013\]](#page-13-2)

[\[RS\\_LIBS\\_00019\]](#page-18-0) [\[SRS\\_LIBS\\_00015\]](#page-8-3)

[\[SRS\\_LIBS\\_00001\]](#page-8-2) [\[SRS\\_LIBS\\_00004\]](#page-9-2) [\[SRS\\_LIBS\\_00005\]](#page-10-1) [\[SRS\\_LIBS\\_00012\]](#page-12-2)

[\[SRS\\_LIBS\\_00003\]](#page-12-1) [\[SRS\\_LIBS\\_00009\]](#page-10-0)

[\[SRS\\_LIBS\\_00008\]](#page-16-2) [\[SRS\\_LIBS\\_00016\]](#page-17-2) [\[SRS\\_LIBS\\_08518\]](#page-14-2) [\[SRS\\_LIBS\\_08521\]](#page-15-0) [\[SRS\\_LIBS\\_08525\]](#page-13-3) [\[SRS\\_LIBS\\_08526\]](#page-15-1)

<span id="page-20-0"></span>**6 References**

<span id="page-20-2"></span>[2] Glossary

<span id="page-20-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-20-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

21 of 21 Document ID 314: AUTOSAR\_CP\_RS\_Libraries