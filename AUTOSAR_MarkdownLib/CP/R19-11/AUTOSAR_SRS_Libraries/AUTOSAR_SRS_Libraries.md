1 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on Libraries

No content changes

Final to published

Editorial changes

Editorial changes

section

Editorial changes

current element

tracing

table

Reduced the scope of

Changed Document Status from

Removal of the requirement

Removed the section "5.1.7

Addition of Requirements Tracing

Addition of details about 64-bit CRC

Added polynomial to CRC Library

Formal rework of Requirements

Fixed inconsistent Requirements

Formal updates according to TPS

Standardization Template Link SRS requirements to new

feature documents

SRS\_LIBS\_08535: only provide the

SRS\_LIBS\_00006

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 314

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Typo's correction: E2E instead of

 Enlargement of the scope of the initial document to general library

 Introduction of Error handling Introduction of E2E profiles Legal disclaimer revised

Rename from "Requirements on

CRC Routines" to "Requirements on

Requirements on Memory Services

Legal disclaimer revised

Initial Release: Split from

E2e ( Chapter1, Page 6)

requirement

Libraries"

2 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

5 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of Document**

the libraries specified by AUTOSAR:

**Library short name Description**

Bfx Library of **B**it handling

Crc Library of CRC routines

not needed in an ECU (BSW or SW-C).

to all libraries.

This document specifies requirements on the **AUTOSAR Libraries**. It applies to all

Mfx Library of **M**athematical **F**i**X**ed point calculations

Ifx Library of **I**nterpolation functions of **F**i**X**ed point

Efx Library of **E**xtended functions on **F**ixed point

the CRC requirements are still present but in a dedicated chapter.

Ifl Library of **I**nterpolation functions of **FL**oating point

E2E SW-C End-to-End Communication Protection Library

Each of these libraries has its own independent SWS but this SRS document applies

Conformance to all requirements is mandatory for all implementations. "Configurable" also means, the requirement must be met, but such functionality can be disabled, if

This document was initially dedicated to CRC routines. In order to keep traceability,

Mfl Library of **M**athematical **FL**oating point point calculations

6 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Conventions to be used**

specified in [TPS\_STDT\_00078].

Internet Engineering Task Force IETF).

this document are to be interpreted as:

prohibition of the specification.

the specification due to legal issues.

before choosing a different course.

any behavior described with this label.

the specification.

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

SHALL: This word means that the definition is an absolute requirement of

MUST: This word means that the definition is an absolute requirement of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation,

interoperate with another implementation, which does include the option,

implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the

which does not include a particular option, MUST be prepared to

though perhaps with reduced functionality. In the same vein an

option (except, of course, for the feature the option provides.)

7 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

*Abbreviation / Acronym:*

AR AR\_

can be found in the official AUTOSAR glossary [].

*Description:*

EFX Extended function on Fixed point

IFL Interpolation function s of FLoating point IFX Interpolation function s of FiXed point

(BSW modules or SW-C) MFL Mathematical FLoating point calculation MFX Mathematical FiXed point calculation

BFX Library of Bit handling CRC Cyclic Redundancy check

DET Default Error Tracer

OS Operating System

E2E End to End EcuM ECU Manager

in the AUTOSAR glossary, appear in the glossary below.

All technical terms used in this document, except the ones listed in the table below,

Acronyms and abbreviations that have a local scope and therefore are not contained

API Application Programming Interface. Preferred term is "function".

Library Set of APIs (i.e. functions) that may be called from any modules

Abbreviation used in place of AUTOSAR

8 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-7-0"></span>**4 Functional Overview**

mathematical services.

**4.1 CRC library**

<span id="page-7-2"></span>microcontrollers.

The AUTOSAR libraries provide other BSW modules and application SW-Cs with

The libraries offer C functions that can be called from source code, i.e. from BSW

The CRC Library provides functions for 8 bit, 16 bit, 32 bit and 64 bit CRC (cyclic

redundancy check) calculations. The CRC library can be scaled in terms of

Hardware supported CRC calculation is already supported by automotive

**4.2 SW-C End-to-End Communication Protection Library**

The SW-C End-to-End Communication Protection Library (in short: E2E library) provides functions for detecting errors in (safety-related) communication between safety-related SW-Cs. The protection is done by means of protecting of safety-related data elements exchanged between SW-Cs, and the responsibility to protect/check the signal is given to the SW-Cs (application), which call directly the E2E library. The library is supposed to work over a priori any communication stack used for inter-SW-C communication, which are currently FlexRay, CAN and LIN. In future, when further communication stacks are added, there might be a need to add further E2E profiles.

<span id="page-7-1"></span>modules, from SW-C, from RTE or from Complex Drivers.

 Table based calculation (fast, but higher code size) Runtime calculation (slow, but smaller code size) Different standard CRC generator polynomials

SRS\_LIBS\_00011

SRS\_LIBS\_00002

SRS\_LIBS\_00007

SRS\_LIBS\_00003

SRS\_LIBS\_00013

SRS\_LIBS\_00015

SRS\_LIBS\_00001, SRS\_LIBS\_00004, SRS\_LIBS\_00005, SRS\_LIBS\_00012

SRS\_LIBS\_00003, SRS\_LIBS\_00009

SRS\_LIBS\_00008, SRS\_LIBS\_00016, SRS\_LIBS\_08518, SRS\_LIBS\_08521, SRS\_LIBS\_08525, SRS\_LIBS\_08526

9 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-8-0"></span>**5 Requirements Tracing**

RS\_BRF\_01024 AUTOSAR shall provide naming rules for public symbols

components to be started before all

architectural constraints which exist to

BSW modules are initialized

use the RTE and the BSW

communication between

system diagnostic functionality

functionality which is in wide use in the automotive domain as libraries

computation of cyclic redundancy

RS\_BRF\_01128 AUTOSAR shall allow software

RS\_BRF\_01192 AUTOSAR shall document all

RS\_BRF\_01240 AUTOSAR OS shall support

OSApplications

RS\_BRF\_01440 AUTOSAR services shall support

RS\_BRF\_02072 AUTOSAR shall provide generic

RS\_BRF\_02080 AUTOSAR libraries shall use C interfaces

RS\_BRF\_02088 AUTOSAR library functionality shall be reentrant

RS\_BRF\_02096 AUTOSAR shall provide checksum

check sums as a library

**Requirement Description Satisfied by**

10 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-9-0"></span>**6 Requirements Specification**

**shall not be configurable** 

**6.1.1.1 [SRS\_LIBS\_00001] The functional behavior of each library functions** 

*Description:* The functional behavior of library functions shall not be configurable. For

*Rationale:* A SW-C that uses a library function expects a deterministic and standardized

behavior, the SW-C may react unexpectedly. *Use Case:* Division function. In case of division by zero, the function shall always return

**6.1.1.2 [SRS\_LIBS\_00015] It shall be possible to configure the microcontroller** 

*Description:* In case memory partitioning is enabled on a given microcontroller, then it

*Use Case:* In a partitioned system, SW-Cs in different partitions access the same

shared between all callers of the shared library.

**so that the library code is shared between all callers** 

*Rationale:* This enables to reduce the Flash memory consumption.

library.

for other SW-Cs.

some given inputs (c function parameters), a function shall return always the same outputs, as defined with the function specification. However, the internal behavior can be configurable. For examples: choose resource consumption strategy e.g. priority to CPU/RAM/ROM. But this is implementation specific and not standardized by AUTOSAR

behavior. It the SW integrator has the possibility to configure and change the

the same value. If the SW integrator has the possibility to configure this return value, it may be right for some SW-Cs but it may also be catastrophic

shall be possible to configure the microcontroller so that the library code is

<span id="page-9-1"></span>**6.1 Functional Requirements**

<span id="page-9-2"></span>**6.1.1 Configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02072)

⌋(RS\_BRF\_02080)

⌈

11 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-10-0"></span>**6.1.2 Initialization**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-10-1"></span>**6.1.3 Normal Operation**

**interface** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02080)

⌋( RS\_BRF\_01128)

⌈

⌈

*Description:*

**6.1.2.1 [SRS\_LIBS\_00002] A library shall be operational before all BSW** 

*Use Case:* AUTOSAR OS initialization may call bit handling function

**6.1.3.1 [SRS\_LIBS\_00004] Using libraries shall not pass through a port** 

the library header file.

client/server operation

way

*Description:* SW-Cs shall directly invoke library functions, without passing through port

*Rationale:* The SW developer should be free to use libraries without having to change

*Use Case:* Application includes floating point arithmetic library header, and calls floating

implementation, not to SW-C interface.

runnables, without using RTE API.

RTE interface. To access the library API, the SW-Cs shall directly include

The port+RTE mechanism is not required for library calls: no consistency

- because, they are often used, library function shall be called in an efficient

- Using library functions is a software designer decision. It is related to

- Calling a library function is an elemental operation. It is not like a

Thus, the function can be directly called from the source code, e.g.

point routines in control loop calculations, without crossing RTE.

the SW-C interface description: reduce effort and inconsistencies

check, no queuing, no communication outside ECU, etc.

*Rationale:* A Library function may be called at the very first step of ECU initialization,

e.g. even by the OS or EcuM, thus the library shall be ready.

**modules and application SW-Cs** 

12 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**6.1.3.2 [SRS\_LIBS\_00005] Each library shall provide one header file with its** 

*Description:* Each library shall provide one header file with its public interface. This

The header file shall be named like:

Standardization of header file name

**6.1.3.3 [SRS\_LIBS\_00009] All library functions shall be re-entrant** 

them as function parameters.

*Rationale:* Avoid consistency mechanisms which bring to weak efficiency

*Description:* All library functions shall be re-entrant, which means that they shall be able

called, in the same protection environment. A library function can only call library functions.

the library specification.

<library short name>.h

*Rationale:* Access to function prototypes and types

*Use Case:* #include "AR\_MFX.h" *Dependencies:* [SRS\_LIBS\_00004]

*Use Case:* Multitasking environments

header shall declare all the public function prototypes and types defined by

to handle several simultaneous, interleaved or/and concurrent requests.. A function, in order to be re-entrant, it (1) shall not call any non-re-entrant functions, (2) shall not write any global nor static variables. If some kind of data shall be handled, the callers have to create (define) them and pass

A library function only runs in the context of the caller, on the core where it is

Every BSW modules and SW-C will use the same functions in different tasks

A library function is synchronous, e.g. it does not have wait points.

**public interface** 

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_02080)

*Dependencies:*

*Supporting Material:* --

⌋( RS\_BRF\_02088)

⌈

13 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**6.1.3.4 [SRS\_LIBS\_00010] A library shall define its own specific types in the** 

⌈

⌋()

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01024)

**"Library short name\_"**

**library header file if and only if they are not yet defined by AUTOSAR** 

*Description:* A library shall define (typedef) its own specific types in the library header file

shall not be present.

*Use Case:* Types u64, S64 for the 64bits data math library

*Rationale:* Avoid collision with already existing library

specific types is forbidden.

*Rationale:* A library may handle some specific types not defined by AUTOSAR

**6.1.3.5 [SRS\_LIBS\_00011] All function names and type names shall start with** 

*Description:* All function names and type names shall start with "Library short name\_"

Quickly identified AUTOSAR library calls in the code

if and only if they are not yet defined by AUTOSAR in std\_types.h and platform\_types.h. These types shall be identified in the corresponding SWS

No new implementation-specific types are allowed in the implementation of the public library interface, i.e. other types that are not specified in the SWS

The implementation (typedef) can be different, e.g. according the platform. The caller shall not rely on any implementation. Using C operators on these

Only SWS specified type are allowed in order to insure code portability independent from any specific AUTOSAR library implementation

by the name and the description, but not the actual implementation.

14 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**6.1.3.6 [SRS\_LIBS\_00012] Passing parameters with structure shall be allowed** ⌈

structure and may be used several times.

into one of few structures:

*Use Case:* sint16 EFX\_PGOV\_WIN ( sint32 X,

If a set of fixed parameters is required. They can be defined once in a

functionality

sint16 EFX\_PGOV\_WIN (sint32 X, const PWin\_Type \* Struct)

new structure field would be forgotten in case of library evolution.

*Dependencies:* [SRS\_LIBS\_00008]: if a parameter is added to the structure, a new structure

**6.1.4.1 [SRS\_LIBS\_00003] A library shall be operational until the shutdown** 

modules shutdown operations

*Use Case:* AUTOSAR OS shutdown operation may call bit handling function

*Description:* A library shall be operational until the shutdown .A library should not require

*Rationale:* A Library function may be called at the very latest step of ECU shutdown,

In some circumstances, it makes sense to group several function parameters

- when there are many parameters,

sint32 Kp, sint32 KpPos, sint32 KpNeg, sint32 WinPos, sint32 WinNeg )

name and a new function name shall be defined. So there is no risk that a

a shutdown operation phase. If so, it shall occur after all AUTOSAR BSW

e.g. even by the OS, thus the library shall be ready until the end

- when some parameters can be grouped by

*Type:* Valid

*Supporting Material:* --

<span id="page-13-0"></span>**6.1.4 Shutdown Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01240,RS\_BRF\_02088)

⌋( RS\_BRF\_02080)

⌈

*Rationale:* Function calls become simpler.

15 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**6.1.5.1 [SRS\_LIBS\_00013] The error cases, resulting in the check at runtime of** 

*Description:* Function should check at runtime (both in production and development code)

*Use Case:* Division by zero, negative number of a square root, out of range, overflow,

the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by

All the error cases shall be listed in SWS and the function should return a specified value (in SWS) that is not configurable. This value is dependant of

the function and the error case so it is determined case by case.

**the value of input parameters, shall be listed in SWS**

the function specification.

underflow, etc.

provide standardized behaviour

**6.1.6.1 [SRS\_LIBS\_08525] The CRC library shall support the standard** 

*Description:* The CRC library shall support the following generator polynomials:

CRC 32-bit Ethernet IEEE-802 (0x04C11DB7)

CRC16 and 32-bit : Detect errors/inconsistent data in NVRAM/RAM and

CRC64: Detect errors/inconsistent data in NVRAM/RAM and

CRC 64-bit ECMA 0x42F0E1EBA9EA3693

*Use Case:* CRC 8-bit : Detect errors/inconsistent data in CAN/LIN/FlexRay

FlexRay/Ethernet communication

ethernet/wireless communication

CRC 8-bit SAE-J850 (0x1D) CRC 16-bit CRC-CCITT

CRC 32-bit 0xF4ACFB13

*Rationale:* These polynomials are considered to be standard.

Communication

<span id="page-14-0"></span>**6.1.5 Fault Operation**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* -- ⌋( RS\_BRF\_02096)

⌋( RS\_BRF\_01440)

<span id="page-14-1"></span>**6.1.6 CRC library**

*Rationale:* Avoid fatal error,

*Dependencies:* [SRS\_LIBS\_00001]

**generator polynomials** 

⌈

16 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

would not be triggered anymore and cause a reset.

<span id="page-15-0"></span>**6.2 Non-Functional Requirements** 

calculation).

ECU requirements.

**6.2.1.1 [SRS\_LIBS\_08518] The CRC Library shall provide different calculation methods, optimizing either performance or memory usage** 

*Description:* The CRC Library shall provide different calculation methods (algorithm),

*Rationale:* Allow for optimization of code size or execution time depending on specific

**6.2.1.2 [SRS\_LIBS\_08526] The CRC Library shall support current standards of** 

*Description:* The CRC Library shall support current standards of CRC calculation:

**6.2.1.3 [SRS\_LIBS\_08521] All CRC routines shall allow step-by-step-wise** 

*Description:* All CRC routines shall allow step-by-step-wise calculation of a large data

*Rationale:* CRC calculation of large data blocks without blocking the whole system.

block that is passed by start address, length and start value.

The CRC calculation of a 4k ROM data block shall be performed. If the CRC routine would calculate the WHOLE block within one call, the watchdog

Thus, the calculation has to be done in several steps (e.g. 16 byte wise)

*Rationale:* Allow for optimization of code size or execution time depending on specific

hardware based (may be supported in the future)

 table based runtime calculated

ECU requirements.

**calculation of a large data block** 

optimizing either performance or memory usage (e.g. for runtime

<span id="page-15-1"></span>**6.2.1 General**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**CRC calculation** 

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* Example:

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02096)

⌋( RS\_BRF\_02096)

⌈

⌈

17 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**6.2.2.1.1 [SRS\_LIBS\_00008] For a given function prototype name, the behavior and** 

*Description:* For a given function prototype name, the behavior and the parameters shall

and the previous one shall be retained.

kept unchanged.

*Rationale:* Avoid SW-C re-developing in case of library evolution.

name.

function.

added.

**the parameters shall not evolve once it is a part of an AUTOSAR final release** 

not evolve once it is a part of an AUTOSAR final release. For any reasons, if the specification of a behavior has to be changed in AUTOSAR release N+1, e.g. the WP LIBRARIES decides of a new feature, or a parameter/type has

prototype shall be created. The previous one (AUTOSAR release N) shall be

implementation changes, a new type name and API name shall be created

In case of a type implementation is not defined in SWS, then the library developer is free to change the implementation without creating new type

Avoid having to integrate new library releases if SW-C do not require new

libraries(AUTOSAR specification) versions, he can (has to) purchase the

C that use this library. On a next V cycle, a new library release compatible with AR4.1 is integrated. With the ascending compatibility rule, it is ensured that the SW-C will react in the same way even if new functions have been

to be added/removed/modified from the specification, and if library implementations might be already in production, then a new function

In case of a type implementation is specified in SWS, then if this

if an integrator has to add different SW-C which rely on different

latest library version since the ascending compatibility is insured.

*Use Case:* On a project, the integrator uses a library compatible with AR4.0, and a SW-

⌋( RS\_BRF\_02096)

<span id="page-16-0"></span>**6.2.2 CRC library**

⌈

**6.2.2.1 Compatibility**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02096)

18 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**6.2.2.1.2 [SRS\_LIBS\_00016] A SW-C may use a non-AUTOSAR library available on the** 

*Description:* A SW-C may use a non-AUTOSAR library available on the market. In this

get this library to be able to integrate the SW-C.

*Description:* If a BSW module or a SW-C uses a Library, the developer should add an

*Rationale:* SW integrator to checks the AUTOSAR platform compatibilities while integrating a BSW module or a SW-C

with the AUTOSAR platform where they are integrated.

Implementation-DependencyOnLibrary in the BSW/SW-C template.

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SW-C or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SW-C or BSW modules shall be compatible

document.

prefix

*Rationale:* Allows freedom of implementation.

*Use Case:* Supplier specific libraries. *Dependencies:* [SRS\_LIBS\_00011]

Avoid name collisions.

**6.2.2.2.1 [SRS\_LIBS\_00007] Using a library should be documented** 

case, the developer may not deliver this library but just mention it in the SW-C template (DependencyOnLibrary). It is the responsibility of the integrator to

It is recommended that non-AUTOSAR functions start with a specific vendor

This non-AUTOSAR library should respect the requirements of this

**market** 

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01192)

⌋( RS\_BRF\_02096)

**6.2.2.2 Others**

⌈

19 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

**6.2.2.2.2 [SRS\_LIBS\_00017] Usage of macros should be avoided** 

should not be used

be re-entrant.

Memory protection scheme

*Use Case:* Multi-core architecture

*Dependencies:* [SRS\_LIBS\_00009]

chance of improper use

*Description:* The function should be declared as function or inline function. Macro #define

*Rationale:* Macros do not specify argument type and return type so there is more

**6.2.2.2.3 [SRS\_LIBS\_00018] A library function may only call library functions** 

*Description:* A library function shall not call any BSW modules functions, e.g. the DET. A library function can call other library functions. *Rationale:* A library function shall be re-entrant. Other BSW modules functions may not

⌈

⌋()

⌈

⌋()

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

20 of 20 Document ID 314: AUTOSAR\_SRS\_Libraries - AUTOSAR confidential -

<span id="page-19-0"></span>**7 References**

[1] Standardisation Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf.