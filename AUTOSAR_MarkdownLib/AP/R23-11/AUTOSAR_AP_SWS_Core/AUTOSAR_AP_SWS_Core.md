**Document Title** Specification of Adaptive Platform

**Document Change History**

5

1 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

• Add specification of

initialization

C++ data types

to other modules

• Remove specification of

ara::core::MemoryResource

ara::core::ScaleLinearAndTexttable

• Refine specification about platform

• Refine specification of Future, and Promise with regards to error handling

• Make undefined behavior explicit by mandating Violations across various

• Extend Array specification with accessor functions performing checked access

• Rework of chapter 5 with dependencies

Core

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 903

• Extend ara::core::Abort to allow multiple

• Add support for registering multiple

• Merge header files of ara::core::Future and ara::core:Promise into a single one

• Add full specification of ara::core::String

• Forbid user extensions of standardized

ScaleLinearAndTexttable, taken over from SWS\_CommunicationManagement

• Adapt some APIs to C++14's enhanced

• Refine scope of ara::core::Initialize

• Align Span with std::span from the

• Reduce requirements imposed on

• Rename document into "Adaptive

• Add specifications about "Explicit

• Add specification about reserved symbol

• Add specification of class SteadyClock

• Add section about async signal safety of

• Add specifications about defining own

5

• Extend error domain scope with vendor-defined error domains

• Add spec items for error handling

and ara::core::BasicString

AUTOSAR namespaces

• Add specifications for

4

arguments

definitions

capabilities

C++20 standard

handling Violations

Operation Abortion"

Platform Core"

prefixes

ARA APIs

error domains

5

2 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

AbortHandlers

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

4 • Various extensions and fixes to the C++

• Incorporate contents of SWS\_General

• Rename document into "Adaptive Core"

• Add specifications of BasicString and Byte, and add overloads and template specializations for ErrorCode, Result,

InstanceSpecifier arguments, and rework the specification of its construction mechanism

• Rework ErrorCode to get rid of "User Message" and make "SupportDataType"

• Rename FutureErrorDomain accessor

• Changed Document Status from Final to

• Rework error handling definitions

Future, and Promise

• Add bits about validity of

implementation-defined

CoreErrorDomain

function

published

• Replace PosixErrorDomain with

• Add specification of the template specialization Result<void, E>

• Add chapter 4 with limitations of the

• Add chapter 5 with dependencies to

• Add classes representing the approach

• Adapt classes Future and Promise to the

5

to error handling to chapter 8

error handling approach

• Add chapter 2 with acronyms

current specifications

other modules

• Add chapter 7

5

3 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

4

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management data types

4 • Add global functions for initialization and

• Add class InstanceSpecifier to chapter 8

• Add more types and functions from the

shutdown of the framework

C++ standard

• Initial Release

4

4 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

AUTOSAR Release Management

2018-03-29 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Requirements Specification](#page-20-0) 21

[7.1 General requirements for all Functional Clusters](#page-20-1) . . . . . . . . . . . . . 21 [7.1.1 Initialize/Deinitialize](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 Functional Specification](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1 Error handling](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1.1 Types of unsuccessful operations](#page-23-2) . . . . . . . . . . . 24 [7.2.1.2 Traditional error handling in C and C++](#page-23-3) . . . . . . . . 24

[7.2.1.3 Handling of unsuccessful operations in the Adaptive](#page-24-0)

[7.2.1.4 Facilities for Error Handling](#page-25-0) . . . . . . . . . . . . . . 26

[7.2.1.5 Duality of ErrorCode and exceptions](#page-29-0) . . . . . . . . . 30 [7.2.1.6 Exception hierarchy](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [7.2.1.7 Creating new error domains](#page-30-1) . . . . . . . . . . . . . . 31

[Platform](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.2.1.4.1 ErrorCode](#page-25-1) . . . . . . . . . . . . . . . . . . . . 26 [7.2.1.4.2 ErrorDomain](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [7.2.1.4.3 Result](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.1.4.4 Future and Promise](#page-28-1) . . . . . . . . . . . . . . . 29

[7.2.1.7.1 Error condition enumeration](#page-31-0) . . . . . . . . . . 32 [7.2.1.7.2 Exception base class](#page-31-1) . . . . . . . . . . . . . . 32 [7.2.1.7.3 ErrorDomain subclass](#page-31-2) . . . . . . . . . . . . . . 32

[7.2.1.7.5 Non-member MakeErrorCode overload](#page-33-1) . . . . 34 [7.2.1.7.6 C++ pseudo code example](#page-34-0) . . . . . . . . . . . 35

[function](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34

[7.2.1.7.4 Non-member ErrorDomain subclass accessor](#page-33-0)

[7.2.1.8 AUTOSAR error domains](#page-34-1) . . . . . . . . . . . . . . . 35 [7.2.2 Async signal safety](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.3 Explicit Operation Abortion](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [7.2.3.1 AbortHandler](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37

6 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Provided Interfaces](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Required Interfaces](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.2.3.2 SIGABRT handler](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [7.2.4 Advanced data types](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.4.1 AUTOSAR types](#page-38-1) . . . . . . . . . . . . . . . . . . . . 39

[7.2.4.2 Types derived from the base C++ standard](#page-39-0) . . . . . 40

[7.2.4.3 Types derived from newer C++ standards](#page-42-0) . . . . . . 43

[7.2.5 Initialization and Shutdown](#page-45-0) . . . . . . . . . . . . . . . . . . . 46

[8 API specification](#page-48-0) 49

[8.1 C++ language binding](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 8.1.1 [ErrorDomain](#page-48-2) data type . . . . . . . . . . . . . . . . . . . . 49 8.1.2 [ErrorCode](#page-53-0) data type . . . . . . . . . . . . . . . . . . . . . . 54 8.1.2.1 ErrorCode [non-member operators](#page-55-0) . . . . . . . . . 56 8.1.3 [Exception](#page-56-0) data type . . . . . . . . . . . . . . . . . . . . . . 57 8.1.4 Result [data type](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 8.1.4.1 Result<void, E> [template specialization](#page-74-0) . . . . . 75 [8.1.4.2 Non-member function overloads](#page-86-0) . . . . . . . . . . . 87 [8.1.5 Core Error Domain](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.1.5.1 CORE error codes](#page-90-1) . . . . . . . . . . . . . . . . . . . 91 8.1.5.2 [CoreException](#page-91-0) type . . . . . . . . . . . . . . . . . 92 8.1.5.3 [CoreErrorDomain](#page-91-1) type . . . . . . . . . . . . . . . 92 8.1.5.4 [GetCoreErrorDomain](#page-93-0) accessor function . . . . . 94 8.1.5.5 MakeErrorCode overload for [CoreErrorDomain](#page-94-0) . 95 8.1.6 Future and Promise [data types](#page-94-1) . . . . . . . . . . . . . . . 95 8.1.6.1 [future\\_errc](#page-95-0) enumeration . . . . . . . . . . . . . . 96 8.1.6.2 [FutureException](#page-95-1) type . . . . . . . . . . . . . . . 96 8.1.6.3 [FutureErrorDomain](#page-96-0) type . . . . . . . . . . . . . . 97 8.1.6.4 [FutureErrorDomain](#page-98-0) accessor function . . . . . . 99 8.1.6.5 MakeErrorCode overload for [FutureErrorDomain](#page-99-0) 100 8.1.6.6 [future\\_status](#page-99-1) enumeration . . . . . . . . . . . . 100 8.1.6.7 Future [data type](#page-100-0) . . . . . . . . . . . . . . . . . . . 101

[7.2.4.1.1 InstanceSpecifier](#page-38-2) . . . . . . . . . . . . . . . . 39

[7.2.4.2.1 Array](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2.4.2.2 Vector](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.4.2.3 Map](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.4.2.4 String and BasicString](#page-40-2) . . . . . . . . . . . . . 41 [7.2.4.2.5 SteadyClock](#page-40-3) . . . . . . . . . . . . . . . . . . . 41 [7.2.4.2.5.1 Definitions of terms](#page-40-4) . . . . . . . . . . . 41 [7.2.4.2.5.2 Clocks in the Adaptive Platform](#page-41-0) . . . . . 42

[7.2.4.3.1 Optional](#page-42-1) . . . . . . . . . . . . . . . . . . . . . 43 [7.2.4.3.2 Variant](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . 43 [7.2.4.3.3 StringView](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [7.2.4.3.4 Span](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [7.2.4.3.5 Byte](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.2.4.3.6 MemoryResource](#page-44-0) . . . . . . . . . . . . . . . . 45

8.1.6.7.1 Future<void, E> [template specialization](#page-106-0) . 107

8.1.6.8 Promise [data type](#page-113-0) . . . . . . . . . . . . . . . . . . . 114

7 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

8.1.6.8.1 Promise<void, E> [template specialization](#page-118-0) . 119

8.1.7 Array [data type](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . 124

[8.1.18 Generic helpers](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . 198 [8.1.18.1 ara::core::Byte](#page-197-1) . . . . . . . . . . . . . . . . . . . . . 198 [8.1.18.2 In-place disambiguation tags](#page-197-2) . . . . . . . . . . . . . 198

[8.1.18.3 Non-member container access](#page-200-1) . . . . . . . . . . . . 201 [8.1.19 Initialization and Shutdown](#page-204-0) . . . . . . . . . . . . . . . . . . . 205 [8.1.20 Abnormal process termination](#page-204-1) . . . . . . . . . . . . . . . . . 205

[A Mentioned Manifest Elements](#page-207-0) 208

[B Interfaces to other Functional Clusters \(informative\)](#page-209-0) 210

[C History of Specification Items](#page-210-0) 211

[R22-11.](#page-210-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [C.1.1 Added Specification Items in R23-11](#page-210-2) . . . . . . . . . . . . . . 211 [C.1.2 Changed Specification Items in R23-11](#page-212-0) . . . . . . . . . . . . 213 [C.1.3 Deleted Specification Items in R23-11](#page-214-0) . . . . . . . . . . . . . 215

[R21-11.](#page-215-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 216 [C.2.1 Added Specification Items in R22-11](#page-215-1) . . . . . . . . . . . . . . 216 [C.2.2 Changed Specification Items in R22-11](#page-216-0) . . . . . . . . . . . . 217 [C.2.3 Deleted Specification Items in R22-11](#page-218-0) . . . . . . . . . . . . . 219

[C.1 Specification Item History of this document compared to AUTOSAR](#page-210-1)

[C.2 Specification Item History of this document compared to AUTOSAR](#page-215-0)

8 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[B.1 Overview](#page-209-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 210 [B.2 Interface Tables](#page-209-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 210 [B.2.1 Functional Cluster initialization](#page-209-3) . . . . . . . . . . . . . . . . . 210

8.1.18.2.1 [in\\_place\\_t](#page-198-0) tag . . . . . . . . . . . . . . . . 199 8.1.18.2.2 [in\\_place\\_type\\_t](#page-199-0) tag . . . . . . . . . . . . . 200 8.1.18.2.3 [in\\_place\\_index\\_t](#page-200-0) tag . . . . . . . . . . . . 201

[8.1.7.1 Class Array](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . 124 [8.1.7.2 Non-member functions](#page-134-0) . . . . . . . . . . . . . . . . . 135 [8.1.7.3 Tuple interface](#page-137-0) . . . . . . . . . . . . . . . . . . . . . 138 8.1.8 Vector [data type](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . 140 8.1.9 Map [data type](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 144 8.1.10 [Optional](#page-143-1) data type . . . . . . . . . . . . . . . . . . . . . . . 144 8.1.11 Variant [data type](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . 145 8.1.12 [StringView](#page-145-0) data type . . . . . . . . . . . . . . . . . . . . . 146 [8.1.13 String data types](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . 146 8.1.14 Span [data type](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 156 8.1.15 [SteadyClock](#page-174-0) data type . . . . . . . . . . . . . . . . . . . . 175 8.1.16 [InstanceSpecifier](#page-176-0) data type . . . . . . . . . . . . . . . . 177 [8.1.17 Polymorphic Memory Resources](#page-182-0) . . . . . . . . . . . . . . . . 183 8.1.17.1 [MemoryResource](#page-184-0) data type . . . . . . . . . . . . . 185 8.1.17.2 [MonotonicBufferResource](#page-186-0) data type . . . . . . 187 8.1.17.3 [PolymorphicAllocator](#page-191-0) data type . . . . . . . . . 192

[C.3 Specification Item History of this document compared to AUTOSAR](#page-219-0)

[C.4 Specification Item History of this document compared to AUTOSAR](#page-231-1)

[C.5 Specification Item History of this document compared to AUTOSAR](#page-242-1)

9 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[R20-11.](#page-219-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 220 [C.3.1 Added Specification Items in R21-11](#page-219-1) . . . . . . . . . . . . . . 220 [C.3.2 Changed Specification Items in R21-11](#page-220-0) . . . . . . . . . . . . 221 [C.3.3 Deleted Specification Items in R21-11](#page-231-0) . . . . . . . . . . . . . 232

[R19-11.](#page-231-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 232 [C.4.1 Added Specification Items in R20-11](#page-231-2) . . . . . . . . . . . . . . 232 [C.4.2 Changed Specification Items in R20-11](#page-234-0) . . . . . . . . . . . . 235 [C.4.3 Deleted Specification Items in R20-11](#page-242-0) . . . . . . . . . . . . . 243

[R19-03.](#page-242-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 243 [C.5.1 Added Specification Items in R19-11](#page-242-2) . . . . . . . . . . . . . . 243 [C.5.2 Changed Specification Items in R19-11](#page-248-0) . . . . . . . . . . . . 249 [C.5.3 Deleted Specification Items in R19-11](#page-249-0) . . . . . . . . . . . . . 250

This document defines basic requirements that apply to all Functional Clusters of the

To aid in this, it also defines functionality that applies to the entire framework, including a set of common data types used by multiple Functional Clusters as part of their public

10 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-9-0"></span>**1 Introduction**

Adaptive Platform.

interfaces.

[ara::core::Abort](#page-206-0), usually as a consequence of the detection

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-11-2) AUTOSAR glossary].

**Term Description**

The glossary below includes acronyms and abbreviations relevant to Adaptive Core

<span id="page-10-1"></span>Explicit Operation Abortion Immediate abortion of an API call, which is initiated by calling

UUID *Universally Unique Identifier*, a 128-bit number used to identify information in computer systems

11 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

of a [Violation](#page-23-4).

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<https://www.iso.org>

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-11-6"></span>[5] ValueOrError and ValueOrNone types

<span id="page-11-4"></span>[3] List of Adaptive Platform Functional Clusters AUTOSAR\_AP\_TR\_FunctionalClusterList

(POSIX(R)) Base Specifications, Issue 7

<span id="page-11-8"></span>[7] Specification of Execution Management

AUTOSAR\_AP\_EXP\_ARAComAPI

<span id="page-11-9"></span>[8] Explanation of ara::com API

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-11-10"></span>[9] N4659:Working Draft, Standard for ProgrammingLanguage C++

<span id="page-11-11"></span>[10] N4820:Working Draft, Standard for Programming Language C++

<span id="page-11-12"></span>[11] N3857:Improvements to std::future<T> and Related APIs

<https://isocpp.org/files/papers/N3857.pdf>

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<http://www.open-std.org/JTC1/SC22/WG21/docs/papers/2019/n4820.pdf>

12 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-11-2"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-5"></span>[4] ISO/IEC 14882:2014, Information technology – Programming languages – C++

<span id="page-11-7"></span>[6] Standard for Information Technology–Portable Operating System Interface

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2018/p0786r1.pdf>

<span id="page-11-3"></span>[2] Explanation of Adaptive Platform Software Architecture

<span id="page-12-0"></span>**4 Constraints and assumptions**

should rather be given as specification items.

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter [7.2](#page-23-0) (["Functional Specification"](#page-23-0)) describes some behavior informally that

13 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-12-1"></span>**4.1 Limitations**

this term.

"implementation-defined".

<span id="page-12-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

<span id="page-13-0"></span>**5 Dependencies to other modules**

the interfaces required by Core.

<span id="page-13-1"></span>**5.1 Provided Interfaces**

<span id="page-13-2"></span>**5.2 Required Interfaces**

within the AUTOSAR Adaptive Platform.

within the AUTOSAR Adaptive Platform.

<span id="page-13-3"></span>*Interface Functional Cluster Purpose*

<span id="page-13-4"></span>*Functional Cluster Interface Purpose*

provided in [\[2\]](#page-11-3).

No provided interfaces

No required interfaces

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-13-1) ["Provided Interfaces"](#page-13-1) lists the interfaces provided by Core to other Functional Clusters. Section [5.2](#page-13-2) ["Required Interfaces"](#page-13-2) lists

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

[Table](#page-13-3) [5.1](#page-13-3) provides a complete list of interfaces provided to other Functional Clusters

**Table 5.1: Interfaces provided to other Functional Clusters**

[Table](#page-13-4) [5.2](#page-13-4) provides a complete list of required interfaces from other Functional Clusters

**Table 5.2: Interfaces required from other Functional Clusters**

14 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_15005\]](#page-46-0) [\[SWS\\_CORE\\_90001\]](#page-20-2) [\[SWS\\_CORE\\_90002\]](#page-20-3) [\[SWS\\_CORE\\_90003\]](#page-21-0) [\[SWS\\_CORE\\_90004\]](#page-21-1) [\[SWS\\_CORE\\_90005\]](#page-21-2) [\[SWS\\_CORE\\_90006\]](#page-21-3) [\[SWS\\_CORE\\_90021\]](#page-22-1)

[\[SWS\\_CORE\\_10303\]](#page-27-1) [\[SWS\\_CORE\\_10401\]](#page-27-2)

[\[SWS\\_CORE\\_00010\]](#page-35-2) [\[SWS\\_CORE\\_00011\]](#page-35-3) [\[SWS\\_CORE\\_00013\]](#page-35-4) [\[SWS\\_CORE\\_00014\]](#page-35-5) [\[SWS\\_CORE\\_00016\]](#page-35-6) [\[SWS\\_CORE\\_00040\]](#page-39-2) [\[SWS\\_CORE\\_00110\]](#page-48-3) [\[SWS\\_CORE\\_00121\]](#page-48-4) [\[SWS\\_CORE\\_00122\]](#page-48-5) [\[SWS\\_CORE\\_00123\]](#page-49-0) [\[SWS\\_CORE\\_00131\]](#page-49-1) [\[SWS\\_CORE\\_00132\]](#page-49-2) [\[SWS\\_CORE\\_00133\]](#page-50-0) [\[SWS\\_CORE\\_00134\]](#page-50-1) [\[SWS\\_CORE\\_00135\]](#page-49-3) [\[SWS\\_CORE\\_00136\]](#page-50-2) [\[SWS\\_CORE\\_00137\]](#page-51-0) [\[SWS\\_CORE\\_00138\]](#page-51-1) [\[SWS\\_CORE\\_00151\]](#page-51-2) [\[SWS\\_CORE\\_00152\]](#page-52-0) [\[SWS\\_CORE\\_00153\]](#page-52-1) [\[SWS\\_CORE\\_00154\]](#page-52-2) [\[SWS\\_CORE\\_00321\]](#page-100-1) [\[SWS\\_CORE\\_00322\]](#page-100-2) [\[SWS\\_CORE\\_00323\]](#page-100-3) [\[SWS\\_CORE\\_00325\]](#page-101-0) [\[SWS\\_CORE\\_00326\]](#page-102-0) [\[SWS\\_CORE\\_00327\]](#page-103-0) [\[SWS\\_CORE\\_00328\]](#page-103-1) [\[SWS\\_CORE\\_00329\]](#page-103-2) [\[SWS\\_CORE\\_00330\]](#page-104-0) [\[SWS\\_CORE\\_00331\]](#page-104-1) [\[SWS\\_CORE\\_00332\]](#page-106-1) [\[SWS\\_CORE\\_00333\]](#page-101-1) [\[SWS\\_CORE\\_00334\]](#page-100-4) [\[SWS\\_CORE\\_00335\]](#page-101-2) [\[SWS\\_CORE\\_00336\]](#page-102-1) [\[SWS\\_CORE\\_00337\]](#page-105-0) [\[SWS\\_CORE\\_00340\]](#page-113-1) [\[SWS\\_CORE\\_00341\]](#page-113-2) [\[SWS\\_CORE\\_00342\]](#page-113-3) [\[SWS\\_CORE\\_00343\]](#page-114-0) [\[SWS\\_CORE\\_00344\]](#page-115-0) [\[SWS\\_CORE\\_00345\]](#page-115-1) [\[SWS\\_CORE\\_00346\]](#page-116-0) [\[SWS\\_CORE\\_00349\]](#page-114-1) [\[SWS\\_CORE\\_00350\]](#page-114-2) [\[SWS\\_CORE\\_00351\]](#page-114-3) [\[SWS\\_CORE\\_00352\]](#page-115-2) [\[SWS\\_CORE\\_00353\]](#page-116-1) [\[SWS\\_CORE\\_00354\]](#page-117-0) [\[SWS\\_CORE\\_00355\]](#page-117-1) [\[SWS\\_CORE\\_00356\]](#page-118-1) [\[SWS\\_CORE\\_00361\]](#page-99-2) [\[SWS\\_CORE\\_00400\]](#page-95-2) [\[SWS\\_CORE\\_00411\]](#page-95-3) [\[SWS\\_CORE\\_00412\]](#page-96-1) [\[SWS\\_CORE\\_00421\]](#page-96-2) [\[SWS\\_CORE\\_00431\]](#page-96-3) [\[SWS\\_CORE\\_00432\]](#page-97-0) [\[SWS\\_CORE\\_00441\]](#page-97-1) [\[SWS\\_CORE\\_00442\]](#page-97-2) [\[SWS\\_CORE\\_00443\]](#page-97-3) [\[SWS\\_CORE\\_00444\]](#page-98-1) [\[SWS\\_CORE\\_00480\]](#page-98-2) [\[SWS\\_CORE\\_00490\]](#page-99-3) [\[SWS\\_CORE\\_00501\]](#page-53-1) [\[SWS\\_CORE\\_00512\]](#page-53-2) [\[SWS\\_CORE\\_00513\]](#page-53-3) [\[SWS\\_CORE\\_00514\]](#page-54-0) [\[SWS\\_CORE\\_00515\]](#page-54-1) [\[SWS\\_CORE\\_00516\]](#page-54-2) [\[SWS\\_CORE\\_00518\]](#page-55-1) [\[SWS\\_CORE\\_00519\]](#page-55-2) [\[SWS\\_CORE\\_00571\]](#page-55-3) [\[SWS\\_CORE\\_00572\]](#page-56-1) [\[SWS\\_CORE\\_00601\]](#page-56-2) [\[SWS\\_CORE\\_00611\]](#page-57-0) [\[SWS\\_CORE\\_00612\]](#page-58-0) [\[SWS\\_CORE\\_00613\]](#page-58-1) 5

[\[SWS\\_CORE\\_90022\]](#page-22-2)

[\[SWS\\_CORE\\_10600\]](#page-28-2)

[\[SWS\\_CORE\\_10800\]](#page-29-1)

<span id="page-14-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-14-2"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform

<span id="page-14-5"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

**Requirement Description Satisfied by**

shall support source code portability for AUTOSAR Adaptive applications.

<span id="page-14-1"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_CORE\\_90001\]](#page-20-2)

<span id="page-14-6"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_CORE\\_00052\]](#page-206-1)

represent a rich and modern programming environment.

<span id="page-14-4"></span>**[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_CORE\\_10301\]](#page-26-0) [\[SWS\\_CORE\\_10302\]](#page-26-1)

<span id="page-14-3"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_CORE\\_00002\]](#page-25-2) [\[SWS\\_CORE\\_10600\]](#page-28-2)

5

15 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

4

[\[SWS\\_CORE\\_00614\]](#page-58-2) [\[SWS\\_CORE\\_00615](#page-57-1)

[\[SWS\\_CORE\\_00616\]](#page-57-2) [\[SWS\\_CORE\\_00617](#page-57-3)

[\[SWS\\_CORE\\_00618\]](#page-59-1) [\[SWS\\_CORE\\_00701](#page-59-2)

[\[SWS\\_CORE\\_00711\]](#page-59-3) [\[SWS\\_CORE\\_00712](#page-60-0)

[\[SWS\\_CORE\\_00721\]](#page-60-1) [\[SWS\\_CORE\\_00722](#page-60-2)

[\[SWS\\_CORE\\_00723\]](#page-60-3) [\[SWS\\_CORE\\_00724](#page-61-0)

[\[SWS\\_CORE\\_00725\]](#page-61-1) [\[SWS\\_CORE\\_00726](#page-61-2)

[\[SWS\\_CORE\\_00727\]](#page-61-3) [\[SWS\\_CORE\\_00731](#page-62-0)

[\[SWS\\_CORE\\_00732\]](#page-62-1) [\[SWS\\_CORE\\_00733](#page-62-2)

[\[SWS\\_CORE\\_00734\]](#page-63-0) [\[SWS\\_CORE\\_00735](#page-63-1)

[\[SWS\\_CORE\\_00736\]](#page-63-2) [\[SWS\\_CORE\\_00741](#page-64-0)

[\[SWS\\_CORE\\_00742\]](#page-64-1) [\[SWS\\_CORE\\_00743](#page-64-2)

[\[SWS\\_CORE\\_00744\]](#page-65-0) [\[SWS\\_CORE\\_00745](#page-65-1)

[\[SWS\\_CORE\\_00751\]](#page-65-2) [\[SWS\\_CORE\\_00752](#page-66-0)

[\[SWS\\_CORE\\_00753\]](#page-66-1) [\[SWS\\_CORE\\_00754](#page-67-0)

[\[SWS\\_CORE\\_00755\]](#page-67-1) [\[SWS\\_CORE\\_00756](#page-68-0)

[\[SWS\\_CORE\\_00757\]](#page-68-1) [\[SWS\\_CORE\\_00758](#page-69-0)

[\[SWS\\_CORE\\_00759\]](#page-67-2) [\[SWS\\_CORE\\_00761](#page-70-0)

[\[SWS\\_CORE\\_00762\]](#page-71-0) [\[SWS\\_CORE\\_00763](#page-71-1)

[\[SWS\\_CORE\\_00764\]](#page-71-2) [\[SWS\\_CORE\\_00765](#page-72-0)

[\[SWS\\_CORE\\_00766\]](#page-72-1) [\[SWS\\_CORE\\_00767](#page-73-0)

[\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769](#page-72-2)

[\[SWS\\_CORE\\_00770\]](#page-69-1) [\[SWS\\_CORE\\_00771](#page-69-2)

[\[SWS\\_CORE\\_00772\]](#page-70-1) [\[SWS\\_CORE\\_00773](#page-70-2)

[\[SWS\\_CORE\\_00774\]](#page-66-2) [\[SWS\\_CORE\\_00775](#page-68-2)

[\[SWS\\_CORE\\_00776\]](#page-69-3) [\[SWS\\_CORE\\_00780](#page-86-1)

[\[SWS\\_CORE\\_00781\]](#page-86-2) [\[SWS\\_CORE\\_00782](#page-87-0)

[\[SWS\\_CORE\\_00783\]](#page-87-1) [\[SWS\\_CORE\\_00784](#page-87-2)

[\[SWS\\_CORE\\_00785\]](#page-88-0) [\[SWS\\_CORE\\_00786](#page-88-1)

[\[SWS\\_CORE\\_00787\]](#page-89-0) [\[SWS\\_CORE\\_00788](#page-89-1)

[\[SWS\\_CORE\\_00789\]](#page-89-2) [\[SWS\\_CORE\\_00796](#page-90-2)

[\[SWS\\_CORE\\_00801\]](#page-74-1) [\[SWS\\_CORE\\_00811](#page-75-0)

[\[SWS\\_CORE\\_00812\]](#page-75-1) [\[SWS\\_CORE\\_00821](#page-75-2)

[\[SWS\\_CORE\\_00823\]](#page-75-3) [\[SWS\\_CORE\\_00824](#page-76-0)

[\[SWS\\_CORE\\_00825\]](#page-76-1) [\[SWS\\_CORE\\_00826](#page-76-2)

[\[SWS\\_CORE\\_00827\]](#page-76-3) [\[SWS\\_CORE\\_00831](#page-77-0)

[\[SWS\\_CORE\\_00834\]](#page-77-1) [\[SWS\\_CORE\\_00835](#page-77-2)

[\[SWS\\_CORE\\_00836\]](#page-78-0) [\[SWS\\_CORE\\_00841](#page-78-1)

[\[SWS\\_CORE\\_00842\]](#page-78-2) [\[SWS\\_CORE\\_00843](#page-79-0)

[\[SWS\\_CORE\\_00844\]](#page-79-1) [\[SWS\\_CORE\\_00845](#page-80-0)

[\[SWS\\_CORE\\_00851\]](#page-80-1) [\[SWS\\_CORE\\_00852](#page-80-2)

[\[SWS\\_CORE\\_00853\]](#page-81-0) [\[SWS\\_CORE\\_00855](#page-81-1)

[\[SWS\\_CORE\\_00857\]](#page-81-2) [\[SWS\\_CORE\\_00858](#page-82-0)

[\[SWS\\_CORE\\_00861\]](#page-83-0) [\[SWS\\_CORE\\_00863](#page-83-1)

[\[SWS\\_CORE\\_00864\]](#page-84-0) [\[SWS\\_CORE\\_00865](#page-84-1)

[\[SWS\\_CORE\\_00866\]](#page-84-2) [\[SWS\\_CORE\\_00867](#page-85-0)

[\[SWS\\_CORE\\_00868\]](#page-82-1) [\[SWS\\_CORE\\_00869](#page-83-2)

[\[SWS\\_CORE\\_00870\]](#page-85-1) [\[SWS\\_CORE\\_00876](#page-82-2)

[\[SWS\\_CORE\\_01030\]](#page-42-3) [\[SWS\\_CORE\\_01031](#page-42-4)

[\[SWS\\_CORE\\_01033\]](#page-144-1) [\[SWS\\_CORE\\_01096](#page-144-2)

[\[SWS\\_CORE\\_01201\]](#page-123-2) [\[SWS\\_CORE\\_01210](#page-124-0)

[\[SWS\\_CORE\\_01211\]](#page-124-1) [\[SWS\\_CORE\\_01212](#page-124-2)

[\[SWS\\_CORE\\_01213\]](#page-124-3) [\[SWS\\_CORE\\_01214](#page-125-0)

[\[SWS\\_CORE\\_01215\]](#page-125-1) [\[SWS\\_CORE\\_01216](#page-125-2)

[\[SWS\\_CORE\\_01217\]](#page-125-3) [\[SWS\\_CORE\\_01218](#page-126-0)

[\[SWS\\_CORE\\_01219\]](#page-126-1) [\[SWS\\_CORE\\_01220](#page-126-2)

[\[SWS\\_CORE\\_01241\]](#page-126-3) [\[SWS\\_CORE\\_01242](#page-127-0)

[\[SWS\\_CORE\\_01250\]](#page-127-1) [\[SWS\\_CORE\\_01251](#page-127-2)

[\[SWS\\_CORE\\_01252\]](#page-127-3) [\[SWS\\_CORE\\_01253](#page-128-0)

[\[SWS\\_CORE\\_01254\]](#page-128-1) [\[SWS\\_CORE\\_01255](#page-128-2)

[\[SWS\\_CORE\\_01256\]](#page-129-0) [\[SWS\\_CORE\\_01257](#page-129-1)

[\[SWS\\_CORE\\_01258\]](#page-129-2) [\[SWS\\_CORE\\_01259](#page-129-3)

5

16 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

5

4

**Requirement Description Satisfied by**

AUTOSAR AP R23-11

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

4

[\[SWS\\_CORE\\_01260\]](#page-130-0) [\[SWS\\_CORE\\_01261](#page-130-1)

[\[SWS\\_CORE\\_01262\]](#page-130-2) [\[SWS\\_CORE\\_01263](#page-130-3)

[\[SWS\\_CORE\\_01264\]](#page-131-0) [\[SWS\\_CORE\\_01265](#page-131-1)

[\[SWS\\_CORE\\_01266\]](#page-131-2) [\[SWS\\_CORE\\_01267](#page-132-0)

[\[SWS\\_CORE\\_01268\]](#page-133-0) [\[SWS\\_CORE\\_01269](#page-133-1)

[\[SWS\\_CORE\\_01270\]](#page-133-2) [\[SWS\\_CORE\\_01271](#page-133-3)

[\[SWS\\_CORE\\_01272\]](#page-134-1) [\[SWS\\_CORE\\_01273](#page-132-1)

[\[SWS\\_CORE\\_01274\]](#page-132-2) [\[SWS\\_CORE\\_01280](#page-137-1)

[\[SWS\\_CORE\\_01281\]](#page-137-2) [\[SWS\\_CORE\\_01282](#page-138-0)

[\[SWS\\_CORE\\_01283\]](#page-139-1) [\[SWS\\_CORE\\_01284](#page-139-2)

[\[SWS\\_CORE\\_01285\]](#page-138-1) [\[SWS\\_CORE\\_01290](#page-134-2)

[\[SWS\\_CORE\\_01291\]](#page-134-3) [\[SWS\\_CORE\\_01292](#page-135-0)

[\[SWS\\_CORE\\_01293\]](#page-135-1) [\[SWS\\_CORE\\_01294](#page-136-0)

[\[SWS\\_CORE\\_01295\]](#page-136-1) [\[SWS\\_CORE\\_01296](#page-136-2)

[\[SWS\\_CORE\\_01301\]](#page-140-0) [\[SWS\\_CORE\\_01390](#page-140-1)

[\[SWS\\_CORE\\_01391\]](#page-140-2) [\[SWS\\_CORE\\_01392](#page-141-0)

[\[SWS\\_CORE\\_01393\]](#page-141-1) [\[SWS\\_CORE\\_01394](#page-141-2)

[\[SWS\\_CORE\\_01395\]](#page-142-0) [\[SWS\\_CORE\\_01396](#page-142-1)

[\[SWS\\_CORE\\_01400\]](#page-143-2) [\[SWS\\_CORE\\_01496](#page-143-3)

[\[SWS\\_CORE\\_01601\]](#page-144-3) [\[SWS\\_CORE\\_01696](#page-145-2)

[\[SWS\\_CORE\\_01900\]](#page-156-0) [\[SWS\\_CORE\\_01901](#page-156-1)

[\[SWS\\_CORE\\_01911\]](#page-156-2) [\[SWS\\_CORE\\_01912](#page-157-0)

[\[SWS\\_CORE\\_01914\]](#page-157-1) [\[SWS\\_CORE\\_01915](#page-157-2)

[\[SWS\\_CORE\\_01916\]](#page-158-0) [\[SWS\\_CORE\\_01917](#page-158-1)

[\[SWS\\_CORE\\_01918\]](#page-159-0) [\[SWS\\_CORE\\_01919](#page-159-1)

[\[SWS\\_CORE\\_01920\]](#page-159-2) [\[SWS\\_CORE\\_01921](#page-157-3)

[\[SWS\\_CORE\\_01922\]](#page-158-2) [\[SWS\\_CORE\\_01923](#page-158-3)

[\[SWS\\_CORE\\_01931\]](#page-159-3) [\[SWS\\_CORE\\_01941](#page-160-0)

[\[SWS\\_CORE\\_01942\]](#page-160-1) [\[SWS\\_CORE\\_01943](#page-160-2)

[\[SWS\\_CORE\\_01944\]](#page-161-0) [\[SWS\\_CORE\\_01945](#page-162-0)

[\[SWS\\_CORE\\_01946\]](#page-162-1) [\[SWS\\_CORE\\_01947](#page-163-0)

[\[SWS\\_CORE\\_01948\]](#page-163-1) [\[SWS\\_CORE\\_01949](#page-164-0)

[\[SWS\\_CORE\\_01950\]](#page-164-1) [\[SWS\\_CORE\\_01951](#page-164-2)

[\[SWS\\_CORE\\_01952\]](#page-165-0) [\[SWS\\_CORE\\_01953](#page-161-1)

[\[SWS\\_CORE\\_01954\]](#page-161-2) [\[SWS\\_CORE\\_01959](#page-168-0)

[\[SWS\\_CORE\\_01960\]](#page-169-0) [\[SWS\\_CORE\\_01961](#page-165-1)

[\[SWS\\_CORE\\_01962\]](#page-165-2) [\[SWS\\_CORE\\_01963](#page-166-0)

[\[SWS\\_CORE\\_01964\]](#page-166-1) [\[SWS\\_CORE\\_01965](#page-166-2)

[\[SWS\\_CORE\\_01966\]](#page-167-0) [\[SWS\\_CORE\\_01967](#page-167-1)

[\[SWS\\_CORE\\_01968\]](#page-168-1) [\[SWS\\_CORE\\_01969](#page-168-2)

[\[SWS\\_CORE\\_01970\]](#page-168-3) [\[SWS\\_CORE\\_01971](#page-169-1)

[\[SWS\\_CORE\\_01972\]](#page-169-2) [\[SWS\\_CORE\\_01973](#page-170-0)

[\[SWS\\_CORE\\_01974\]](#page-170-1) [\[SWS\\_CORE\\_01975](#page-170-2)

[\[SWS\\_CORE\\_01976\]](#page-170-3) [\[SWS\\_CORE\\_01977](#page-171-0)

[\[SWS\\_CORE\\_01978\]](#page-171-1) [\[SWS\\_CORE\\_01979](#page-171-2)

[\[SWS\\_CORE\\_01980\]](#page-174-1) [\[SWS\\_CORE\\_01981](#page-174-2)

[\[SWS\\_CORE\\_01990\]](#page-172-0) [\[SWS\\_CORE\\_01991](#page-172-1)

[\[SWS\\_CORE\\_01992\]](#page-172-2) [\[SWS\\_CORE\\_01993](#page-173-0)

[\[SWS\\_CORE\\_01994\]](#page-173-1) [\[SWS\\_CORE\\_02001](#page-145-3)

[\[SWS\\_CORE\\_03000\]](#page-146-0) [\[SWS\\_CORE\\_03001](#page-155-1)

[\[SWS\\_CORE\\_03012\]](#page-146-1) [\[SWS\\_CORE\\_03296](#page-154-0)

[\[SWS\\_CORE\\_03301\]](#page-151-0) [\[SWS\\_CORE\\_03302](#page-146-2)

[\[SWS\\_CORE\\_03303\]](#page-147-0) [\[SWS\\_CORE\\_03304](#page-147-1)

[\[SWS\\_CORE\\_03305\]](#page-148-0) [\[SWS\\_CORE\\_03306](#page-149-0)

[\[SWS\\_CORE\\_03307\]](#page-147-2) [\[SWS\\_CORE\\_03308](#page-148-1)

[\[SWS\\_CORE\\_03309\]](#page-148-2) [\[SWS\\_CORE\\_03310](#page-149-1)

[\[SWS\\_CORE\\_03311\]](#page-149-2) [\[SWS\\_CORE\\_03312](#page-150-0)

[\[SWS\\_CORE\\_03313\]](#page-150-1) [\[SWS\\_CORE\\_03314](#page-151-1)

[\[SWS\\_CORE\\_03315\]](#page-151-2) [\[SWS\\_CORE\\_03316](#page-152-0)

[\[SWS\\_CORE\\_03317\]](#page-152-1) [\[SWS\\_CORE\\_03318](#page-152-2)

[\[SWS\\_CORE\\_03319\]](#page-153-0) [\[SWS\\_CORE\\_03320](#page-153-1)

[\[SWS\\_CORE\\_03321\]](#page-153-2) [\[SWS\\_CORE\\_03322](#page-154-1)

5

17 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

5

4

**Requirement Description Satisfied by**

AUTOSAR AP R23-11

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

4

[\[SWS\\_CORE\\_03323\]](#page-154-2) [\[SWS\\_CORE\\_04011](#page-198-1)

[\[SWS\\_CORE\\_04012\]](#page-198-2) [\[SWS\\_CORE\\_04013](#page-198-3)

[\[SWS\\_CORE\\_04021\]](#page-199-1) [\[SWS\\_CORE\\_04022](#page-199-2)

[\[SWS\\_CORE\\_04023\]](#page-199-3) [\[SWS\\_CORE\\_04031](#page-200-2)

[\[SWS\\_CORE\\_04032\]](#page-200-3) [\[SWS\\_CORE\\_04033](#page-200-4)

[\[SWS\\_CORE\\_04110\]](#page-201-0) [\[SWS\\_CORE\\_04111](#page-201-1)

[\[SWS\\_CORE\\_04112\]](#page-201-2) [\[SWS\\_CORE\\_04113](#page-202-0)

[\[SWS\\_CORE\\_04120\]](#page-202-1) [\[SWS\\_CORE\\_04121](#page-202-2)

[\[SWS\\_CORE\\_04130\]](#page-203-0) [\[SWS\\_CORE\\_04131](#page-203-1)

[\[SWS\\_CORE\\_04132\]](#page-203-2) [\[SWS\\_CORE\\_04200](#page-197-3)

[\[SWS\\_CORE\\_05200\]](#page-90-3) [\[SWS\\_CORE\\_05211](#page-91-2)

[\[SWS\\_CORE\\_05212\]](#page-91-3) [\[SWS\\_CORE\\_05221](#page-91-4)

[\[SWS\\_CORE\\_05231\]](#page-92-0) [\[SWS\\_CORE\\_05232](#page-92-1)

[\[SWS\\_CORE\\_05241\]](#page-92-2) [\[SWS\\_CORE\\_05242](#page-92-3)

[\[SWS\\_CORE\\_05243\]](#page-93-1) [\[SWS\\_CORE\\_05244](#page-93-2)

[\[SWS\\_CORE\\_05280\]](#page-93-3) [\[SWS\\_CORE\\_05290](#page-94-2)

[\[SWS\\_CORE\\_06221\]](#page-106-2) [\[SWS\\_CORE\\_06222](#page-106-3)

[\[SWS\\_CORE\\_06223\]](#page-107-0) [\[SWS\\_CORE\\_06225](#page-108-0)

[\[SWS\\_CORE\\_06226\]](#page-108-1) [\[SWS\\_CORE\\_06227](#page-109-0)

[\[SWS\\_CORE\\_06228\]](#page-109-1) [\[SWS\\_CORE\\_06229](#page-110-0)

[\[SWS\\_CORE\\_06230\]](#page-110-1) [\[SWS\\_CORE\\_06231](#page-111-0)

[\[SWS\\_CORE\\_06232\]](#page-112-0) [\[SWS\\_CORE\\_06233](#page-107-1)

[\[SWS\\_CORE\\_06234\]](#page-107-2) [\[SWS\\_CORE\\_06235](#page-107-3)

[\[SWS\\_CORE\\_06236\]](#page-109-2) [\[SWS\\_CORE\\_06237](#page-111-1)

[\[SWS\\_CORE\\_06340\]](#page-118-2) [\[SWS\\_CORE\\_06341](#page-118-3)

[\[SWS\\_CORE\\_06342\]](#page-119-0) [\[SWS\\_CORE\\_06343](#page-120-0)

[\[SWS\\_CORE\\_06344\]](#page-121-0) [\[SWS\\_CORE\\_06345](#page-121-1)

[\[SWS\\_CORE\\_06349\]](#page-119-1) [\[SWS\\_CORE\\_06350](#page-119-2)

[\[SWS\\_CORE\\_06351\]](#page-120-1) [\[SWS\\_CORE\\_06352](#page-120-2)

[\[SWS\\_CORE\\_06353\]](#page-121-2) [\[SWS\\_CORE\\_06354](#page-122-0)

[\[SWS\\_CORE\\_06355\]](#page-122-1) [\[SWS\\_CORE\\_06356](#page-123-3)

[\[SWS\\_CORE\\_06401\]](#page-174-3) [\[SWS\\_CORE\\_06411](#page-175-0)

[\[SWS\\_CORE\\_06412\]](#page-175-1) [\[SWS\\_CORE\\_06413](#page-175-2)

[\[SWS\\_CORE\\_06414\]](#page-175-3) [\[SWS\\_CORE\\_06431](#page-176-1)

[\[SWS\\_CORE\\_06432\]](#page-176-2) [\[SWS\\_CORE\\_06500](#page-184-1)

[\[SWS\\_CORE\\_06501\]](#page-184-2) [\[SWS\\_CORE\\_06502](#page-184-3)

[\[SWS\\_CORE\\_06503\]](#page-185-0) [\[SWS\\_CORE\\_06504](#page-186-1)

[\[SWS\\_CORE\\_06505\]](#page-186-2) [\[SWS\\_CORE\\_06506](#page-185-1)

[\[SWS\\_CORE\\_06507\]](#page-185-2) [\[SWS\\_CORE\\_06520](#page-186-3)

[\[SWS\\_CORE\\_06521\]](#page-187-0) [\[SWS\\_CORE\\_06522](#page-187-1)

[\[SWS\\_CORE\\_06523\]](#page-187-2) [\[SWS\\_CORE\\_06524](#page-188-0)

[\[SWS\\_CORE\\_06525\]](#page-188-1) [\[SWS\\_CORE\\_06526](#page-189-0)

[\[SWS\\_CORE\\_06527\]](#page-189-1) [\[SWS\\_CORE\\_06528](#page-189-2)

[\[SWS\\_CORE\\_06529\]](#page-190-0) [\[SWS\\_CORE\\_06530](#page-190-1)

[\[SWS\\_CORE\\_06531\]](#page-190-2) [\[SWS\\_CORE\\_06540](#page-191-1)

[\[SWS\\_CORE\\_06541\]](#page-191-2) [\[SWS\\_CORE\\_06542](#page-191-3)

[\[SWS\\_CORE\\_06543\]](#page-192-0) [\[SWS\\_CORE\\_06544](#page-192-1)

[\[SWS\\_CORE\\_06545\]](#page-196-0) [\[SWS\\_CORE\\_06546](#page-192-2)

[\[SWS\\_CORE\\_06547\]](#page-193-0) [\[SWS\\_CORE\\_06548](#page-194-0)

[\[SWS\\_CORE\\_06549\]](#page-193-1) [\[SWS\\_CORE\\_06550](#page-194-1)

[\[SWS\\_CORE\\_06551\]](#page-193-2) [\[SWS\\_CORE\\_06552](#page-195-0)

[\[SWS\\_CORE\\_06553\]](#page-196-1) [\[SWS\\_CORE\\_06554](#page-195-1)

[\[SWS\\_CORE\\_06555\]](#page-194-2) [\[SWS\\_CORE\\_06556](#page-196-2)

[\[SWS\\_CORE\\_06557\]](#page-197-4) [\[SWS\\_CORE\\_06560](#page-182-1)

[\[SWS\\_CORE\\_06561\]](#page-182-2) [\[SWS\\_CORE\\_06562](#page-182-3)

[\[SWS\\_CORE\\_06563\]](#page-183-0) [\[SWS\\_CORE\\_06564](#page-183-1)

[\[SWS\\_CORE\\_06565\]](#page-183-2) [\[SWS\\_CORE\\_10100](#page-43-3)

[\[SWS\\_CORE\\_10101\]](#page-44-1) [\[SWS\\_CORE\\_10102](#page-44-2)

[\[SWS\\_CORE\\_10103\]](#page-44-3) [\[SWS\\_CORE\\_10104](#page-44-4)

[\[SWS\\_CORE\\_10105\]](#page-44-5) [\[SWS\\_CORE\\_10106](#page-44-6)

[\[SWS\\_CORE\\_10107\]](#page-44-7) [\[SWS\\_CORE\\_10108](#page-44-8)

[\[SWS\\_CORE\\_10109\]](#page-44-9) [\[SWS\\_CORE\\_10110](#page-44-10)

5

18 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

5

4

**Requirement Description Satisfied by**

AUTOSAR AP R23-11

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

]

4 [\[SWS\\_CORE\\_10200\]](#page-38-3) [\[SWS\\_CORE\\_10201\]](#page-38-4) [\[SWS\\_CORE\\_10202\]](#page-39-3) [\[SWS\\_CORE\\_10203\]](#page-38-5) [\[SWS\\_CORE\\_10300\]](#page-26-2) [\[SWS\\_CORE\\_10400\]](#page-28-3) [\[SWS\\_CORE\\_10900\]](#page-31-3) [\[SWS\\_CORE\\_10901\]](#page-31-4) [\[SWS\\_CORE\\_10902\]](#page-31-5) [\[SWS\\_CORE\\_10903\]](#page-31-6) [\[SWS\\_CORE\\_10910\]](#page-31-7) [\[SWS\\_CORE\\_10911\]](#page-31-8) [\[SWS\\_CORE\\_10912\]](#page-31-9) [\[SWS\\_CORE\\_10930\]](#page-32-0) [\[SWS\\_CORE\\_10931\]](#page-32-1) [\[SWS\\_CORE\\_10932\]](#page-32-2) [\[SWS\\_CORE\\_10933\]](#page-32-3) [\[SWS\\_CORE\\_10934\]](#page-32-4) [\[SWS\\_CORE\\_10950\]](#page-32-5) [\[SWS\\_CORE\\_10951\]](#page-32-6) [\[SWS\\_CORE\\_10952\]](#page-32-7) [\[SWS\\_CORE\\_10953\]](#page-33-2) [\[SWS\\_CORE\\_10980\]](#page-33-3) [\[SWS\\_CORE\\_10981\]](#page-33-4) [\[SWS\\_CORE\\_10982\]](#page-33-5) [\[SWS\\_CORE\\_10990\]](#page-33-6) [\[SWS\\_CORE\\_10991\]](#page-33-7) [\[SWS\\_CORE\\_10999\]](#page-30-2) [\[SWS\\_CORE\\_11000\]](#page-42-5) [\[SWS\\_CORE\\_11200\]](#page-39-4) [\[SWS\\_CORE\\_11300\]](#page-40-5) [\[SWS\\_CORE\\_11400\]](#page-40-6) [\[SWS\\_CORE\\_11600\]](#page-42-6) [\[SWS\\_CORE\\_11800\]](#page-42-7) [\[SWS\\_CORE\\_11801\]](#page-42-8) [\[SWS\\_CORE\\_11900\]](#page-43-4) [\[SWS\\_CORE\\_11950\]](#page-45-1) [\[SWS\\_CORE\\_11951\]](#page-45-2) [\[SWS\\_CORE\\_11952\]](#page-45-3) [\[SWS\\_CORE\\_12000\]](#page-40-7) [\[SWS\\_CORE\\_12200\]](#page-43-5) [\[SWS\\_CORE\\_12402\]](#page-36-1) [\[SWS\\_CORE\\_12403\]](#page-36-2) [\[SWS\\_CORE\\_12404\]](#page-36-3) [\[SWS\\_CORE\\_12405\]](#page-37-1) [\[SWS\\_CORE\\_12406\]](#page-37-2)

[\[SWS\\_CORE\\_12407\]](#page-36-4)

[\[SWS\\_CORE\\_00054\]](#page-206-2)

[\[SWS\\_CORE\\_08029\]](#page-178-0)

[\[SWS\\_CORE\\_08032\]](#page-179-0)

[\[SWS\\_CORE\\_10800\]](#page-29-1)

[\[SWS\\_CORE\\_00002\]](#page-25-2)

[\[SWS\\_CORE\\_10932\]](#page-32-2)

[\[SWS\\_CORE\\_90021\]](#page-22-1)

[\[SWS\\_CORE\\_00617\]](#page-57-3)

[\[SWS\\_CORE\\_08032\]](#page-179-0)

[\[SWS\\_CORE\\_00052\]](#page-206-1) [\[SWS\\_CORE\\_00053\]](#page-205-2)

[\[SWS\\_CORE\\_00004\]](#page-25-4) [\[SWS\\_CORE\\_00005\]](#page-25-5) [\[SWS\\_CORE\\_00020\]](#page-23-5) [\[SWS\\_CORE\\_00021\]](#page-23-6) [\[SWS\\_CORE\\_00022\]](#page-23-7) [\[SWS\\_CORE\\_00023\]](#page-23-8) [\[SWS\\_CORE\\_10600\]](#page-28-2) [\[SWS\\_CORE\\_15002\]](#page-46-1)

[\[SWS\\_CORE\\_15003\]](#page-45-4) [\[SWS\\_CORE\\_15004\]](#page-46-2)

4

<span id="page-18-11"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_CORE\\_00050\]](#page-205-0) [\[SWS\\_CORE\\_00051\]](#page-205-1)

<span id="page-18-10"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_CORE\\_00052\]](#page-206-1) [\[SWS\\_CORE\\_08032\]](#page-179-0)

<span id="page-18-4"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types. [\[SWS\\_CORE\\_00501\]](#page-53-1) [\[SWS\\_CORE\\_08001\]](#page-176-3)

<span id="page-18-0"></span>**[RS\_AP\_00142]** Handling of unsuccessful operations. [\[SWS\\_CORE\\_00002\]](#page-25-2) [\[SWS\\_CORE\\_00003\]](#page-25-3)

<span id="page-18-5"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[SWS\\_CORE\\_10001\]](#page-204-2) [\[SWS\\_CORE\\_10002\]](#page-204-3)

5

19 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-18-1"></span>**[RS\_AP\_00149]** Guidance on error handling. [\[SWS\\_CORE\\_90021\]](#page-22-1)

deployment and reallocation of AUTOSAR Application Software

**Requirement Description Satisfied by**

<span id="page-18-7"></span>**[RS\_AP\_00134]** noexcept behavior of class

destructors

<span id="page-18-9"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-18-3"></span>**[RS\_AP\_00138]** Return type of asynchronous function calls.

<span id="page-18-2"></span>**[RS\_AP\_00139]** Return type of synchronous function calls.

<span id="page-18-6"></span>**[RS\_AP\_00145]** Availability of special member functions.

<span id="page-18-8"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

[\[SWS\\_CORE\\_08001\]](#page-176-3) [\[SWS\\_CORE\\_08021\]](#page-177-0) [\[SWS\\_CORE\\_08022\]](#page-177-1) [\[SWS\\_CORE\\_08023\]](#page-177-2) [\[SWS\\_CORE\\_08024\]](#page-178-1) [\[SWS\\_CORE\\_08025\]](#page-178-2) [\[SWS\\_CORE\\_08029\]](#page-178-0) [\[SWS\\_CORE\\_08041\]](#page-181-0) [\[SWS\\_CORE\\_08042\]](#page-179-1) [\[SWS\\_CORE\\_08043\]](#page-179-2) [\[SWS\\_CORE\\_08044\]](#page-180-0) [\[SWS\\_CORE\\_08045\]](#page-180-1) [\[SWS\\_CORE\\_08046\]](#page-180-2) [\[SWS\\_CORE\\_08081\]](#page-181-1)

[\[SWS\\_CORE\\_08082\]](#page-181-2)

4

**Table 6.1: RequirementsTracing**

20 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Requirement Description Satisfied by**

specify system development

<span id="page-19-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

<span id="page-20-0"></span>**7 Requirements Specification**

<span id="page-20-1"></span>**7.1 General requirements for all Functional Clusters**

specifications and it needs to be respected by platform vendors.

that refer to ARA libraries shall be written in the form

The Functional Cluster short names are defined in [\[3\]](#page-11-4).

#include "ara/exec/execution\_client.h"

use the #include guard symbol ARA\_LOG\_LOGGER\_H\_.

#include "ara/fc/header.h"

Client, which can be accessed with:

in [\[4,](#page-11-5) the C++14 standard] section 16.2.7.

system-wide unique.c*[\(RS\\_AP\\_00111\)](#page-14-2)*

therein:

ter set.

ARA\_<PATH>\_H\_

The goal of this section is to define a common set of basic requirements that apply to all Functional Clusters of the Adaptive Platform. It adds a common part to the

<span id="page-20-2"></span>**[SWS\_CORE\_90001] Include folder structure** dAll #include directives in header files

with "ara" as the first path element, "fc" being the remaining directory path of the implementation's *installed* header file, starting with the Functional Cluster short name, and "header.h" being the filename of the header file.c*[\(RS\\_AP\\_00116,](#page-14-1) [RS\\_AP\\_00111\)](#page-14-2)*

Example: Execution Management (short name "exec") provides class Execution-

The "..." form of #include statements shall be used, due to the recommendation given

<span id="page-20-3"></span>**[SWS\_CORE\_90002] Prevent multiple inclusion of header file** dAll public header files shall prevent multiple inclusion by using #include guards that are likely to be

While uniqueness can generally not be guaranteed, the likelihood of collisions can be decreased with a naming scheme that is regular and results in long symbol names.

The following #include guard naming scheme should be used by implementations for all header files that cover symbols within the ara namespace or a sub-namespace

where <PATH> is the relative path name of the header file within the location of the implementation's *installed* header files, starting with the Functional Cluster name (and omitting the file extension), and with all components of <PATH> separated by underscore ("\_") characters and containing only upper-case characters of the ASCII charac-

Example: The header file included with #include "ara/log/logger.h" should

21 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-21-0"></span>**[SWS\_CORE\_90003]**{DRAFT} dC/C++ preprocessor symbols that start with ARA are

The Adaptive Platform generally avoids the use of C/C++ preprocessor macros. However, in case macros are introduced at some later point in time, any such macro will start with the prefix ARA. Platform vendors should thus not define any symbols (both macros and C/C++ ones) with this prefix, lest they conflict with such future additions to

<span id="page-21-1"></span>**[SWS\_CORE\_90004]**{DRAFT} **Implementation-defined declaration classifiers** dAll APIs shall be implemented with the exact same declaration classifiers that are specified, except for inline and friend, which may be added as necessary.c*[\(RS\\_AP\\_-](#page-14-2)*

[\[4,](#page-11-5) The C++14 standard] defines in chapter 7.1 [dcl.spec] the specifiers that can be used in a declaration; these include, for instance, static, virtual, constexpr, inline and friend. An implementation that uses a different set of specifiers in its declaration of a specified API may be incompatible to the standard, or may allow non-

<span id="page-21-2"></span>**[SWS\_CORE\_90005]**{DRAFT} **Custom declarations and definitions** dImplementation shall not add public declarations or definitions that are not specified in an SWS to the namespace ara or any of its direct sub-namespaces.c*[\(RS\\_AP\\_00111\)](#page-14-2)*

The Adaptive Platform is designed for source code portability. Wherefore any conformant implementation of the Adaptive Platform allows a successful compilation and linking of an Adaptive Application that uses ARA only as specified in the standard. No changes to the source code, and no conditional compilation constructs will be necessary for this if the application only uses constructs from the designated minimum C++ language version. The implementation may provide proprietary, non-ARA interfaces,

<span id="page-21-3"></span>**[SWS\_CORE\_90006]**{DRAFT} dIf a constructor in the ara framework is called with wrong or invalid [ara::core::InstanceSpecifier](#page-176-4), the Functional Cluster implementation shall treat this as a [Violation](#page-23-4) with a standardized log message "Invalid InstanceSpecifer >passed InstanceSpecifier<

The rationale to treat this as a [Violation](#page-23-4) is that this is seen as an integration error which anyway cannot be handled by the caller of the API. Aborting execution is in line

Any other error check within the constructors is defined within the respective SWS.

22 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

reserved for use by AUTOSAR.c*[\(RS\\_AP\\_00111\)](#page-14-2)*

*Note: The order of declarations may be freely chosen.*

as long as they are not contradicting the AP standard.

in ctor >ctor.shortname<".c*[\(RS\\_AP\\_00111\)](#page-14-2)*

with the strategy to fail early.

standardized usage of that API, leading to portability concerns.

the standard.

*[00111\)](#page-14-2)*

[ara::core::Initialize](#page-204-4) allows a central initialization of all included shared libraries of the ARA framework. This could include static initializers or the setup of

The general advice for application developers is to call [ara::core::Initialize](#page-204-4)

<span id="page-22-1"></span>**[SWS\_CORE\_90021]**{DRAFT} dIf a constructor or function takes an [ara::core::](#page-176-4) [InstanceSpecifier](#page-176-4) as an argument it shall check for an initialized platform. That is: [ara::core::Initialize](#page-204-4) has been called successfully and [ara::core::](#page-204-5) [Deinitialize](#page-204-5) has not (yet) been executed. If such a constructor or function is called while the platform is not initialized it shall be treated as a [Violation](#page-23-4) with the message: "Platform not initialized! The platform needs to be initialized before the execution of >constructor or function

Note: Member functions of the constructed objects do not need to check for an initial-

Rationale: These constructors or functions are usually costly operations (connection to daemon established, etc.) and are called infrequently. Therefore, the performance impact of this check is considered insignificant. The rationale to treat this as a [Viola](#page-23-4)[tion](#page-23-4) is that such occurrences cannot be handled by the caller of the API at the point in time the error is detected. Aborting execution is the only way to signal this kind of

<span id="page-22-2"></span>**[SWS\_CORE\_90022]**{DRAFT} dIf a functionality (other than the ones mentioned in [\[SWS\\_CORE\\_15002\]](#page-46-1)) is called after [ara::core::Deinitialize](#page-204-5) has been called,

Rationale: A check for deinitialization would require runtime checks and semaphores to verify the platform state in each API call. Making this check mandatory would have

23 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-22-0"></span>**7.1.1 Initialize/Deinitialize**

ized platform afterwards.

daemon links (details are up to the platform vendor).

name<.".c*[\(RS\\_AP\\_00111,](#page-14-2) [RS\\_AP\\_00142,](#page-18-0) [RS\\_AP\\_00149\)](#page-18-1)*

the behavior is implementation-defined.c*[\(RS\\_AP\\_00111\)](#page-14-2)*

right at the entry point of the application.

systematic error and prevent later failures.

a significant negative performance impact.

<span id="page-23-0"></span>**7.2 Functional Specification**

<span id="page-23-1"></span>**7.2.1 Error handling**

the Adaptive Platform:

recoverable.c*[\(RS\\_AP\\_00142\)](#page-18-0)*

[tion](#page-23-10) is non-recoverable.c*[\(RS\\_AP\\_00142\)](#page-18-0)*

<span id="page-23-3"></span>**7.2.1.2 Traditional error handling in C and C++**

non-recoverable.c*[\(RS\\_AP\\_00142\)](#page-18-0)*

Particular emphasis is put on error handling.

<span id="page-23-2"></span>**7.2.1.1 Types of unsuccessful operations**

This section describes the concepts that are introduced with this Functional Cluster.

During execution of an implementation of Adaptive Platform APIs, different abnormal conditions might be detected and need to be handled and/or reported. Based on their nature, the following types of unsuccessful operations are distinguished within

<span id="page-23-9"></span><span id="page-23-5"></span>**[SWS\_CORE\_00020]**{DRAFT} **Semantics of an Error** dAn Error is the inability of an assumed-bug-free API function to fulfill its specified purpose; it is often a consequence of invalid and/or unexpected (i.e. possibly valid, but received in unexpected

<span id="page-23-6"></span><span id="page-23-4"></span>**[SWS\_CORE\_00021]**{DRAFT} **Semantics of a Violation** dA Violation is the consequence of failed pre- or post-conditions of internal state of the application framework. They are the Adaptive Platform's analog to a failed assertion. A [Violation](#page-23-4) is non-

<span id="page-23-10"></span><span id="page-23-7"></span>**[SWS\_CORE\_00022]**{DRAFT} **Semantics of a Corruption** dA Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (including even, for instance, a detected bit flip). A [Corrup-](#page-23-10)

<span id="page-23-11"></span><span id="page-23-8"></span>**[SWS\_CORE\_00023]**{DRAFT} **Semantics of a Failed Default Allocation** dA Failed Default Allocation is the inability of the framework's default memory allocation mechanism to satisfy an allocation request. A [Failed Default Allocation](#page-23-11) is

It is expected that a [Violation](#page-23-4) or [Corruption](#page-23-10) might occur during development of the framework, when new features are just coming together, but will not be experienced by a user (i.e. an application developer), unless there is something seriously wrong in the system's environment (e.g. faulty hardware: [Corruption](#page-23-10)), or basic assumptions about resource requirements are violated ([Violation](#page-23-4)), or possibly the user runs the

The C language largely relies on error codes for any kind of error handling. While it also has the setjmp/longjmp facility for performing "non-local gotos", its use for error

24 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

framework in a configuration that is not supported by its vendor ([Violation](#page-23-4)).

circumstances) input data. An [Error](#page-23-9) is recoverable.c*[\(RS\\_AP\\_00142\)](#page-18-0)*

handling is not widespread, mostly due to the difficulty of reliably avoiding resource

Typically, these error codes in C are plain int variables, making them a very low-level

C++ inherited these approaches to error handling from C (not least due to the inheritance of the C standard library as part of the C++ standard), but it also introduced exceptions as an alternative means of error propagation. There are many advantages of using exceptions for error propagation, which is why the C++ standard library gen-

Notwithstanding the advantages of exceptions, error codes are still in widespread use in C++, even within the standard library. Some of that can be explained with concerns about binary compatibility with C, but many new libraries still prefer error codes to

• with exceptions, it can be difficult to reason about a program's control flow

• exceptions have much higher runtime cost than error codes (either in general, or

The first of these reasons concerns both humans and code analysis tools. Because exceptions are, in effect, a kind of hidden control flow, a C++ function that seems to contain only a single return statement might in fact have many additional function returns due to exceptions. That can make such a function hard to review for humans,

The second one is even more critical in the context of developing safety-critical software. The specification of C++ exceptions pose significant problems for C++ compiler vendors that want their products be certified for development of safety-critical software. In fact, ASIL-certified C++ compilers generally do not support exceptions at all. One particular problem with exceptions is that exception handling, as specified for C++, implies the use of dynamic memory allocation, which generally has non-predictable or even unbounded execution time. This makes exceptions currently unsuitable for devel-

leaks.

• return values

• out parameters

Error codes in C come in several flavors:

• error singletons (e.g. errno)

erally relies on them for error propagation.

exceptions. Reasons for that include:

only in the exception-thrown case)

but also hard to analyze for static code analysis tools.

[operations"](#page-23-2)) are to be treated in different ways.

opment of certain safety-critical software in the automotive industry.

<span id="page-24-0"></span>**7.2.1.3 Handling of unsuccessful operations in the Adaptive Platform**

The types of unsuccessful operations defined in section [7.2.1.1](#page-23-2) (["Types of unsuccessful](#page-23-2)

25 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

facility without any type safety.

<span id="page-25-2"></span>**[SWS\_CORE\_00002] Handling of Errors** dAn [Error](#page-23-9) shall be returned from the function as an instance of [ara::core::Result](#page-59-4) or [ara::core::Future](#page-100-5).c*[\(RS\\_AP\\_-](#page-18-0)*

<span id="page-25-3"></span>**[SWS\_CORE\_00003] Handling of Violations** dIf a [Violation](#page-23-4) is detected, then the

• explicitly terminating the process abnormally via a call to [ara::core::Abort](#page-206-0)

<span id="page-25-4"></span>**[SWS\_CORE\_00004] Handling of Corruptions** dIf a [Corruption](#page-23-10) is detected, it shall result in unsuccessful process termination, in an implementation-defined way.c*[\(RS\\_-](#page-18-0)*

*Note: It can either be abnormal or normal unsuccessful termination, depending on the implementation's ability to detect the* [Corruption](#page-23-10) *and to react to it by cleaning up*

<span id="page-25-5"></span>**[SWS\_CORE\_00005] Handling of failed default allocations** dA [Failed Default](#page-23-11)

For handling [Errors](#page-23-9), there are a number of data types defined that help in dealing

As its name implies, [ara::core::ErrorCode](#page-53-4) is a form of error code; however, it is a class type, loosely modeled on std::error\_code, and thus allows much more sophisticated handling of errors than the simple error codes as used in typical C APIs. It always contains a low-level error code value and a reference to an error do-

The error code value is an enumeration, typically a scoped one. When stored into a [ara::core::ErrorCode](#page-53-4), it is type-erased into an integral type and thus handled similarly to a C-style error code. The error domain reference defines the context for which the error code value is applicable and thus provides some measure of type

An [ara::core::ErrorCode](#page-53-4) also contains a support data value, which *can* be defined by an implementation of the Adaptive Platform to give a vendor-specific addi-

26 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[Allocation](#page-23-11) shall be treated the same as a [Violation](#page-23-4).c*[\(RS\\_AP\\_00142\)](#page-18-0)*

*Note: An error of a custom allocator is not subject to this definition.*

with them. These are described in the following subsections.

• throwing an exception that is not a subclass of [ara::core::Exception](#page-56-3)

*[00142,](#page-18-0) [RS\\_AP\\_00139,](#page-18-2) [RS\\_AP\\_00128\)](#page-14-3)*

operation shall be terminated by either:

<span id="page-25-0"></span>**7.2.1.4 Facilities for Error Handling**

tional piece of data about the error.

<span id="page-25-1"></span>**7.2.1.4.1 ErrorCode**

main.

safety.

c*[\(RS\\_AP\\_00142\)](#page-18-0)*

*[AP\\_00142\)](#page-18-0)*

*resources.*

<span id="page-26-1"></span>**[SWS\_CORE\_10302]**{DRAFT} **Semantics of ErrorCode** dThe type [ara::core::](#page-53-4) [ErrorCode](#page-53-4) provides a class interface for storing an error condition. It shall contain

• error domain: reference to the context for which the *error code value* is applicable

• support data value: an optional vendor-specific additional piece of data about the

[ara::core::ErrorCode](#page-53-4) instances are usually not created directly, but only via the

An [ara::core::ErrorCode](#page-53-4) is not restricted to any known set of error domains. Its internal type erasure of the enumeration makes sure that it is a simple (i.e., non-

However, comparison of two [ara::core::ErrorCode](#page-53-4) instances only considers the error code value and the error domain reference; the support data value member is not considered for checking equality. This is due to the way [ara::core::](#page-53-4) [ErrorCode](#page-53-4) instances are usually compared against a known set of errors for which to

Each of these comparisons will create a temporary [ara::core::ErrorCode](#page-53-4) object for the right-hand side of the comparison, and then compare ec against that. Such automatically created instances naturally do not contain any meaningful support data

<span id="page-26-0"></span>**[SWS\_CORE\_10301]**{DRAFT} **Comparison of ara::core::ErrorCode instances** dAny comparison of two [ara::core::ErrorCode](#page-53-4) instances shall consider only the

This frequent creation of temporary [ara::core::ErrorCode](#page-53-4) instances is expected to be so fast as to induce no noticeable runtime cost. This is usually ensured by [ara::](#page-53-4)

<span id="page-26-2"></span>**[SWS\_CORE\_10300] ErrorCode type properties** dClass [ara::core::ErrorCode](#page-53-4) shall be a *literal type*, as defined in section 3.9-10 [basic.types] of [\[4,](#page-11-5) the C++14 stan-

27 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

• error code value: an integral representation of a low-level error code

forwarding form of the function [ara::core::Result::FromError](#page-63-3).

templated) type which can contain arbitrary errors from arbitrary domains.

these properties:

error

c*[\(RS\\_AP\\_00119\)](#page-14-4)*

check:

value.

<sup>1</sup> ErrorCode ec = ...

<sup>3</sup> // ...

<sup>5</sup> // ...

following members:

• error code value

• error domain

dard].c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00119\)](#page-14-4)*

<sup>2</sup> if (ec == MyEnum::some\_error)

[core::ErrorCode](#page-53-4) being a *literal type*.

<sup>4</sup> else if (ec == AnotherEnum::another\_error)

[ara::core::ErrorDomain](#page-48-6) is the abstract base class for concrete error domains that are defined within Functional Clusters or even Adaptive Applications. This class is

An error domain has an associated error code enumeration and an associated base exception type. Both these are usually defined in the same namespace as the [ara::](#page-48-6) [core::ErrorDomain](#page-48-6) subclass. For normalized access to these associated types, type aliases with standardized names are defined within the [ara::core::Error-](#page-48-6)[Domain](#page-48-6) subclass. This makes the ErrorDomain subclass the root of all data about

<span id="page-27-1"></span>**[SWS\_CORE\_10303]**{DRAFT} **Semantics of ErrorDomain** dThe type [ara::core::](#page-48-6)

Identity of error domains is defined in terms of unique identifiers. AUTOSAR-defined error domains are given standardized identifiers; user-defined error domains are also

The [ara::core::ErrorDomain](#page-48-6) class definition requires this unique identifier to be of unsigned 64 bit integer type (std::uint64\_t). The range of possible values is large enough to apply UUID-like generation patterns (for UID-64) even if typical UUIDs have 128 bits and are thus larger than that. When a new error domain is created (either an AUTOSAR defined or an user defined one) an according Id shall be randomly generated, which represents this error domain. The uniqueness and standardization of such an Id per error domain is mandatory, since the exchange of information on occured errors between callee and caller (potentially located at different ECUs) is based

<span id="page-27-2"></span>**[SWS\_CORE\_10401]**{DRAFT} **Identity of ErrorDomains** dTwo instances of [ara::](#page-48-6) [core::ErrorDomain](#page-48-6) shall compare equal if and only if their unique identifiers are

Given this definition of identity of error domains, it usually makes sense to have only one single instance of each [ara::core::ErrorDomain](#page-48-6) subclass. While new instances of these subclasses can be created by calling their constructors, the recommended way to gain access to these subclasses is to call their non-member accessor functions. For instance, the error domain class [ara::core::FutureErrorDomain](#page-96-4) is referenced by calling [ara::core::GetFutureErrorDomain](#page-98-3); within any process space, this will always return a reference to the same global instance of this class.

For error domains that are modeled in ARXML (as [ApApplicationErrorDomain](#page-207-1)), the C++ language binding will create a C++ class for each such [ApApplication-](#page-207-1)[ErrorDomain](#page-207-1). This C++ class will be a subclass of [ara::core::ErrorDomain](#page-48-6),

ara::core has two pre-defined error domains, called [ara::core::CoreErrorDo](#page-91-5)[main](#page-91-5) (containing the set of errors returned by non-Future/Promise facilities from the

28 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[ErrorDomain](#page-48-6) defines a context for a set of error conditions.c*[\(RS\\_AP\\_00119\)](#page-14-4)*

loosely based on std::error\_category, but differs significantly from it.

<span id="page-27-0"></span>**7.2.1.4.2 ErrorDomain**

required to define unique identifiers.

errors.

on this Id.

the same.c*[\(RS\\_AP\\_00119\)](#page-14-4)*

and its name will follow a standard scheme.

ara::core Functional Cluster) and [ara::core::FutureErrorDomain](#page-96-4) (containing

Application programmers usually do not interact with class [ara::core::ErrorDo](#page-48-6)[main](#page-48-6) or its subclasses directly; most access is done via [ara::core::ErrorCode](#page-53-4).

As [ara::core::ErrorDomain](#page-48-6) subclasses are expected to be implicitly referred to from within constant (i.e. compile-time) expressions (typically involving [ara::core::](#page-53-4)

<span id="page-28-3"></span>**[SWS\_CORE\_10400] ErrorDomain type properties** dClass [ara::core::Error-](#page-48-6)[Domain](#page-48-6) and all its subclasses shall be *literal types*, as defined in section 3.9-10 [ba-

The [ara::core::Result](#page-59-4) type follows the ValueOrError concept from the C++ proposal p0786 [\[5\]](#page-11-6). It either contains a value (of type ValueType), or an error (of type ErrorType). Both ValueType and ErrorType are template parameters of [ara::](#page-59-4) [core::Result](#page-59-4), and due to their templated nature, both value and error can be of any type. However, ErrorType is defaulted to [ara::core::ErrorCode](#page-53-4), and it is

[ara::core::Result](#page-59-4) acts as a "wrapper type" that connects the exception-less API approach using [ara::core::ErrorCode](#page-53-4) with C++ exceptions. As there is a direct mapping between [ara::core::ErrorCode](#page-53-4) and a domain-specific exception type, [ara::core::Result](#page-59-4) allows to "transform" its embedded [ara::core::Er](#page-53-4)[rorCode](#page-53-4) into the appropriate exception type, by calling [ara::core::Result::](#page-72-3)

<span id="page-28-2"></span>**[SWS\_CORE\_10600]**{DRAFT} **Semantics of ara::core::Result** dThe type [ara::](#page-59-4) [core::Result](#page-59-4) shall provide a means to handle both return values and errors from synchronous function calls in an exception-less way, by providing an encapsulated re-

• an error *E*, where *E* may be any C++ type; default is [ara::core::ErrorCode](#page-53-4).

Note: It is strongly recommended to use only [ara::core::ErrorCode](#page-53-4) for template

[ara::core::Future](#page-100-5) and its companion class [ara::core::Promise](#page-113-4) are closely modeled on std::future and std::promise, but have been adapted to interoper-

29 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

expected that this assignment is kept throughout the Adaptive Platform.

errors equivalent to those defined by std::future\_errc).

[ErrorCode](#page-53-4)), they are expected to be *literal types*.

<span id="page-28-0"></span>**7.2.1.4.3 Result**

[ValueOrThrow](#page-72-3).

parameter *E*.

turn type which may be either:

<span id="page-28-1"></span>**7.2.1.4.4 Future and Promise**

• a value *V*, where *V* may be any C++ type; or

c*[\(RS\\_AP\\_00119,](#page-14-4) [RS\\_AP\\_00142,](#page-18-0) [RS\\_AP\\_00128\)](#page-14-3)*

sic.types] of [\[4,](#page-11-5) the C++14 standard].c*[\(RS\\_AP\\_00130\)](#page-14-5)*

ate with [ara::core::Result](#page-59-4). Similar to [ara::core::Result](#page-59-4) described in section [7.2.1.4.3,](#page-28-0) the class [ara::core::Future](#page-100-5) either contains a value, or an error (the Future first has to be in "ready" state, though). Class [ara::core::Promise](#page-113-4) has been adapted in two aspects: std::promise::set\_exception has been removed, and [ara::core::Promise::SetError](#page-116-2) has been introduced in its stead. For [ara::](#page-100-5) [core::Future](#page-100-5), there is a new member function [ara::core::Future::GetRe](#page-102-2)[sult](#page-102-2) that is similar to [ara::core::Future::get](#page-102-3), but never throws an exception

Thus, [ara::core::Future](#page-100-5) as return type allows the same dual approach to error handling as [ara::core::Result](#page-59-4), in that it either works exception-based (with [ara::core::Future::get](#page-102-3)), or exception-free (with [ara::core::Future::Ge-](#page-102-2)

[ara::core::Result](#page-59-4) is a type used for returning values or errors from a *synchronous* function call, whereas [ara::core::Future](#page-100-5) is a type used for returning values or

<span id="page-29-1"></span>**[SWS\_CORE\_10800]**{DRAFT} **Semantics of ara::core::Future and ara::core::Promise** dThe types [ara::core::Future](#page-100-5) and [ara::core::Promise](#page-113-4) shall provide a means to handle both return values and errors from asynchronous function calls in an exception-less way. Together, they provide a means to store a value type *T* or an error type *E* which may be asynchronously retrieved in a thread-safe

Note: It is strongly recommended to use only [ara::core::ErrorCode](#page-53-4) for template

By using the classes listed above, all APIs of the Adaptive Platform can be used with either an exception-based or an exception-less error handling workflow. However, no API function will ever treat an [Error](#page-23-9) by throwing an exception directly; it will always return an error code in the form of a [ara::core::Result](#page-59-4) or [ara::core::Future](#page-100-5) return value instead. It is then possible for the caller to "transform" the [Error](#page-23-9) into an exception, typically via the member function [ara::core::Result::ValueOrThrow](#page-72-3).

When working with a C++ compiler that does not support exceptions at all (or one that has been configured to disable them with an option such as g++'s -fnoexceptions), all API functions still show the same behavior. What *does* differ then is that [ara::core::Result::ValueOrThrow](#page-72-3) is not defined – this member function is

30 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

manner at a later point in time.c*[\(RS\\_AP\\_00138,](#page-18-3) [RS\\_AP\\_00128\)](#page-14-3)*

and returns a [ara::core::Result](#page-59-4) instead.

errors from an *asynchronous* function call.

<span id="page-29-0"></span>**7.2.1.5 Duality of ErrorCode and exceptions**

only defined when the compiler does support exceptions.

[tResult](#page-102-2)).

parameter *E*.

The Adaptive Platform defines a base exception type [ara::core::Exception](#page-56-3) for all exceptions defined in the standard. This exception takes a [ara::core::ErrorCode](#page-53-4) object as mandatory constructor argument, similar to the way std::system\_error

Below this exception base type, there is an additional layer of exception base types,

For error domains that are modeled in ARXML, the C++ language binding will generate an exception class in addition to the ErrorDomain subclass (which is described in section [7.2.1.4.2\)](#page-27-0). This exception class also conforms to a standard naming scheme: <shortname> of [ApApplicationErrorDomain](#page-207-1) plus "Exception" suffix (this makes it distinguishable from the ErrorDomain subclass itself). It is located in the same

Any new software module with significant logical separation from all existing modules

of the Adaptive Platform should define one or more own error domains.

• a non-member ErrorDomain subclass accessor function

All these are to reside not in the ara::core namespace, but in the "target" one.

<span id="page-30-2"></span>**[SWS\_CORE\_10999] Custom error domain scope** dThe [ara::core::Error-](#page-48-6)[Domain](#page-48-6) subclass and the corresponding enumeration, exception base class, nonmember accessor function, and the MakeErrorCode overload shall be defined in the same namespace as the software module for which they are being specified.c*[\(RS\\_-](#page-14-5)*

*Note: This is to help making sure that the C++ ADL mechanism works as expected by*

An error domain defined in the way specified in this section is suitable to be used for

Throughout this section, the character sequence <SN> is a placeholder for the *short-*

31 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

• a non-member MakeErrorCode function overload

<span id="page-30-0"></span>**7.2.1.6 Exception hierarchy**

one for each error domain.

<span id="page-30-1"></span>**7.2.1.7 Creating new error domains**

• an error condition enumeration

• an [ara::core::ErrorDomain](#page-48-6) subclass

the [ApApplicationErrorDomain](#page-207-1) model element.

*name* of the [ApApplicationErrorDomain](#page-207-1).

An error domain consists of:

*[AP\\_00130\)](#page-14-5)*

*other parts of this standard.*

• an exception base class

takes a std::error\_code argument for construction.

namespace as the corresponding ErrorDomain subclass.

<span id="page-31-0"></span>**7.2.1.7.1 Error condition enumeration**

<span id="page-31-1"></span>**7.2.1.7.2 Exception base class**

derive from this base type.

[ErrorDomain](#page-207-1).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-31-2"></span>**7.2.1.7.3 ErrorDomain subclass**

*[AP\\_00130\)](#page-14-5)*

*[00130\)](#page-14-5)*

conditions that they might want to handle in different ways.

shortname of the [ApApplicationErrorDomain](#page-207-1).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

The error condition enumeration describes all known error conditions of the new software module. It should be reasonably fine-grained to allow users to differentiate error

<span id="page-31-3"></span>**[SWS\_CORE\_10900] Error condition enumeration type** dEach error domain shall define an error condition enum class with the base type [ara::core::ErrorDo](#page-48-7)[main::CodeType](#page-48-7) that holds all error conditions of that error domain.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-31-4"></span>**[SWS\_CORE\_10901] Error condition enumeration naming** dError domain error condition enumerations shall follow the naming scheme <SN>Errc, where <SN> is the

<span id="page-31-5"></span>**[SWS\_CORE\_10902] Error condition enumeration contents** dError domain error condition enumerations shall not contain any values that indicate success.c*[\(RS\\_AP\\_-](#page-14-5)*

<span id="page-31-6"></span>**[SWS\_CORE\_10903] Error condition enumeration numbers** dError domain error

As a complement to the error condition enumeration, an exception base class for this error domain also needs to be defined. This exception base class is used for the

Additional exception types can be defined by the software module, but all these then

<span id="page-31-7"></span>**[SWS\_CORE\_10910] ErrorDomain exception base type** dEach error domain shall define an exception base type that is a subclass of [ara::core::Exception](#page-56-3).c*[\(RS\\_-](#page-14-5)*

<span id="page-31-8"></span>**[SWS\_CORE\_10911] ErrorDomain exception base type naming** dAll error domain exception base types specified by [\[SWS\\_CORE\\_10910\]](#page-31-7) shall follow the naming scheme <SN>Exception, where <SN> is the shortname of the [ApApplication-](#page-207-1)

<span id="page-31-9"></span>**[SWS\_CORE\_10912]**{DRAFT} **ErrorDomain exception type hierarchy** dAll additional exception types defined by a software module shall have the exception base

Then, a new class is created that derives from [ara::core::ErrorDomain](#page-48-6) and overrides all the pure virtual member functions. In addition to that, it also needs to define

32 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

type specified by [\[SWS\\_CORE\\_10910\]](#page-31-7) as a base class.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

condition enumerations shall keep the number 0 unassigned.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

"transformation" of an [ara::core::ErrorCode](#page-53-4) object into an exception.

in its scope a type alias called Errc for the error condition enumeration, as well as another type alias called Exception for the exception base class for this new error

<span id="page-32-0"></span>**[SWS\_CORE\_10930] ErrorDomain subclass type** dEach error domain shall define a class type that derives publicly from [ara::core::ErrorDomain](#page-48-6).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-32-1"></span>**[SWS\_CORE\_10931] ErrorDomain subclass naming** dAll subclasses of [ara::](#page-48-6) [core::ErrorDomain](#page-48-6) shall follow the naming scheme <SN>ErrorDomain, where

<span id="page-32-2"></span>**[SWS\_CORE\_10932] ErrorDomain subclass non-extensibility** dAll subclasses of [ara::core::ErrorDomain](#page-48-6) shall be final.c*[\(RS\\_AP\\_00130,](#page-14-5) [RS\\_AP\\_00140\)](#page-18-4)*

<span id="page-32-3"></span>**[SWS\_CORE\_10933] ErrorDomain subclass Errc symbol** dAll subclasses of [ara::](#page-48-6) [core::ErrorDomain](#page-48-6) shall contain in their scope a type alias called Errc that refers to the error condition enumeration defined by [\[SWS\\_CORE\\_10900\]](#page-31-3).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-32-4"></span>**[SWS\_CORE\_10934] ErrorDomain subclass Exception symbol** dAll subclasses of [ara::core::ErrorDomain](#page-48-6) shall contain in their scope a type alias called Exception that refers to the exception base type defined by [\[SWS\\_CORE\\_10910\]](#page-31-7).c*[\(RS\\_-](#page-14-5)*

All ErrorDomain subclasses are usable from within constant expressions, see [\[SWS\\_CORE\\_10400\]](#page-28-3). In particular, this includes that ErrorDomain subclasses can

In order to further ease working with error domains, all member functions of the ErrorDomain subclass are required to be noexcept, with the obvious exception of

<span id="page-32-5"></span>**[SWS\_CORE\_10950] ErrorDomain subclass member function property** dWith the exception of [ara::core::ErrorDomain::ThrowAsException](#page-52-3), all public member

The virtual member function [ara::core::ErrorDomain::Name](#page-52-4) returns the short-

<span id="page-32-6"></span>**[SWS\_CORE\_10951] ErrorDomain subclass shortname retrieval** dThe return value of an error domain's [ara::core::ErrorDomain::Name](#page-52-4) member function shall be equal to the shortname of the [ApApplicationErrorDomain](#page-207-1).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

Each error domain has an identifier that is used to determine equality of error domains. The error domains that are pre-defined by the Adaptive Platform have standardized identifiers. Application-specific error domains should make sure their identifiers are

<span id="page-32-7"></span>**[SWS\_CORE\_10952] ErrorDomain subclass unique identifier retrieval** dThe return value of an error domain's [ara::core::ErrorDomain::Id](#page-51-3) member function shall be a unique identifier that follows the rules defined by [\[SWS\\_CORE\\_00010\]](#page-35-2).c*[\(RS\\_-](#page-14-5)*

33 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

functions of all ErrorDomain subclasses shall be noexcept.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

name of the [ApApplicationErrorDomain](#page-207-1), mostly for logging purposes.

<SN> is the shortname of the [ApApplicationErrorDomain](#page-207-1).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

domain.

*[AP\\_00130\)](#page-14-5)*

system-wide unique.

*[AP\\_00130\)](#page-14-5)*

be defined as constexpr global variables.

[ara::core::ErrorDomain::ThrowAsException](#page-52-3).

An ErrorDomain can "transform" an ErrorCode into an exception.

ception type alias defined by [\[SWS\\_CORE\\_10934\]](#page-32-4).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-33-0"></span>**7.2.1.7.4 Non-member ErrorDomain subclass accessor function**

[\[SWS\\_CORE\\_10400\]](#page-28-3)).

[ErrorDomain](#page-207-1).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-33-1"></span>**7.2.1.7.5 Non-member MakeErrorCode overload**

class's error condition range.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

SupportDataType data) noexcept;

Domain&.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

[ErrorCode](#page-53-4).

<span id="page-33-2"></span>**[SWS\_CORE\_10953] Throwing ErrorCodes as exceptions** dThe type of an exception thrown by the ErrorDomain subclass's implementation of [ara::core::Error-](#page-52-3)[Domain::ThrowAsException](#page-52-3) shall derive from that ErrorDomain subclass's Ex-

A non-member accessor function for the new error domain class is to be defined. For an error domain class MyErrorDomain, the accessor function is named GetMyErrorDomain. This accessor function returns a reference to a single global instance of that class. This accessor function shall be fully constexpr-capable; this in turn implies that the ErrorDomain subclass also shall be constexpr-constructible (see

<span id="page-33-3"></span>**[SWS\_CORE\_10980] ErrorDomain subclass accessor function** dFor all subclasses of [ara::core::ErrorDomain](#page-48-6), there shall be a non-member constexpr function

<span id="page-33-4"></span>**[SWS\_CORE\_10981] ErrorDomain subclass accessor function naming** dAll [ara::](#page-48-6) [core::ErrorDomain](#page-48-6) subclass accessor functions shall follow the naming scheme Get<SN>ErrorDomain, where <SN> is the shortname of the [ApApplication-](#page-207-1)

<span id="page-33-5"></span>**[SWS\_CORE\_10982] ErrorDomain subclass accessor function** dAll [ara::core::](#page-48-6) [ErrorDomain](#page-48-6) subclass accessor functions shall have a return type of const Error-

And finally, a non-member factory function MakeErrorCode needs to be defined, which is implicitly used by the convenience constructors of class [ara::core::Er](#page-53-4)[rorCode](#page-53-4). This factory function will make use of the non-member accessor function for the error domain subclass, and call the type-erased constructor of class [ara::core::](#page-53-4)

<span id="page-33-6"></span>**[SWS\_CORE\_10990] MakeErrorCode overload for new error domains** dFor all subclasses of [ara::core::ErrorDomain](#page-48-6), there shall be a constexpr overload of the non-member function MakeErrorCode that creates an [ara::core::ErrorCode](#page-53-4) instance for a given error condition value within the [ara::core::ErrorDomain](#page-48-6) sub-

<span id="page-33-7"></span>**[SWS\_CORE\_10991] MakeErrorCode overload signature** dAll overloads of the non-

34 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<sup>1</sup> constexpr ErrorCode MakeErrorCode(<SN>Errc code, ErrorDomain::

member function MakeErrorCode shall have the following signature:

that returns a reference-to-const to a singleton instance of it.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

where <SN> is the shortname of the [ApApplicationErrorDomain](#page-207-1).c*[\(RS\\_AP\\_-](#page-14-5)*

The following C++ pseudo code illustrates how these definitions come together:

enum class <SN>Errc : ara::core::ErrorDomain::CodeType

class <SN>Exception : public ara::core::Exception

<SN>Exception(ara::core::ErrorCode err) noexcept;

class <SN>ErrorDomain final : public ara::core::ErrorDomain

const char\* Message(ara::core::ErrorDomain::CodeType errorCode)

void ThrowAsException(const ara::core::ErrorCode& errorCode) const

constexpr const ara::core::ErrorDomain& Get<SN>ErrorDomain() noexcept;

constexpr ara::core::ErrorCode MakeErrorCode(<SN>Errc code, ara::core::

The full range of unique error domain identifiers is partitioned into a range of AUTOSAR-specified IDs, another range of vendor-defined IDs, and another range of

35 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*[00130\)](#page-14-5)*

 { 

{

 }; 

{

 }; 

{

 }; 

} // namespace my

user-defined IDs.

<span id="page-34-1"></span>**7.2.1.8 AUTOSAR error domains**

public:

public:

<span id="page-34-0"></span>**7.2.1.7.6 C++ pseudo code example**

using Errc = <SN>Errc;

using Exception = <SN>Exception;

constexpr <SN>ErrorDomain() noexcept;

const noexcept override;

noexcept(false) override;

const char\* Name() const noexcept override;

ErrorDomain::SupportDataType data) noexcept;

namespace my

// ...

User-defined IDs have their top-bit set to 0 and can use the remaining 63 bits to provide uniqueness. IDs with their top-bit set to 1 are reserved for AUTOSAR and stack vendor

<span id="page-35-2"></span>**[SWS\_CORE\_00010] Error domain identifier** dAll error domains shall have a systemwide unique identifier that is represented as a 64-bit unsigned integer value.c*[\(RS\\_AP\\_-](#page-14-5)*

<span id="page-35-3"></span>**[SWS\_CORE\_00011] AUTOSAR error domain range** dError domain identifiers where bit #63 is set to 1 and bit #62 is set to 0 are reserved for AUTOSAR-defined error

<span id="page-35-6"></span>**[SWS\_CORE\_00016]**{DRAFT} **Vendor-defined error domain range** dError domain identifiers where the top 32 bits (i.e. bit #63..#32) are equal to 0xc000'0000 are reserved for vendor-specific error domains. Bits #31..#16 hold the vendor's numerical identifier, and bits #15..#0 can be used by each vendor for error domain identifiers.c

<span id="page-35-4"></span>**[SWS\_CORE\_00013] The Future error domain** dThere shall be an error domain [ara::core::FutureErrorDomain](#page-96-4) for all errors originating from the interaction of the classes [ara::core::Future](#page-100-5) and [ara::core::Promise](#page-113-4). It shall have the

<span id="page-35-5"></span>**[SWS\_CORE\_00014] The Core error domain** dThere shall be an error domain [ara::core::CoreErrorDomain](#page-91-5) for errors originating from non-Future/Promise facilities of ara::core. It shall have the shortname Core and the identifier

An *async-signal-safe* function is one that can be safely called from within a POSIX

[\[6,](#page-11-7) The POSIX standard] defines a set of functions that are guaranteed to be asyncsignal-safe; all functions not on that list need to be assumed unsuitable to be called within a signal handler. This includes all ARA APIs, as it is not specified (and in general not possible to determine) which other functions (whether from POSIX or from other

Usage of any ARA API within a signal handler will result in undefined behavior of the

If a [Violation](#page-23-4) has been detected by the implementation of an API function, [\[SWS\\_CORE\\_00003\]](#page-25-3) mandates to abort this operation immediately. It allows two ways

36 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

shortname Future and the identifier 0x8000'0000'0000'0013.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

use.

*[00130\)](#page-14-5)*

domains.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

0x8000'0000'0000'0014.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

standards or implementations) are called within them.

application, unless otherwise specified.

<span id="page-35-1"></span>**7.2.3 Explicit Operation Abortion**

<span id="page-35-0"></span>**7.2.2 Async signal safety**

signal handler.

*[\(RS\\_AP\\_00130\)](#page-14-5)*

to do this; either by throwing certain kinds of exceptions (if the implementation supports

Calling [ara::core::Abort](#page-206-0) will result in an [Explicit Operation Abortion](#page-10-1), which usually leads to an Unexpected Termination as defined by [\[7\]](#page-11-8). This section

Like std::abort, calling [ara::core::Abort](#page-206-0) is meant to terminate the current process abnormally and immediately, without performing stack unwinding and without call-

<span id="page-36-1"></span>**[SWS\_CORE\_12402]**{DRAFT} **"Noreturn" property for Abort** dThe function [ara::](#page-206-0)

<span id="page-36-2"></span>**[SWS\_CORE\_12403]**{DRAFT} **Logging of Explicit Operation Abortion** dCalling [ara::core::Abort](#page-206-0) shall result in a log message, which shall contain the string that has been passed to the function as argument, being output to the process's standard

<span id="page-36-4"></span>**[SWS\_CORE\_12407]**{DRAFT} **Thread-safety of Explicit Operation Abortion** dWhile a call to [ara::core::Abort](#page-206-0) is in progress, other calls to this function shall block the

[ara::core::Abort](#page-206-0) provides a means to add a "hook" into the system, by calling [ara::core::SetAbortHandler](#page-205-3), similar to the way std::atexit allows to install

<span id="page-36-3"></span>**[SWS\_CORE\_12404]**{DRAFT} **AbortHandler invocation** dCalling [ara::core::](#page-206-0) [Abort](#page-206-0) shall invoke the AbortHandlers after the log message as per [\[SWS\\_CORE\\_12403\]](#page-36-2) has been output, in the reverse order of installation.c*[\(RS\\_AP\\_-](#page-14-5)*

This handler can be installed with [ara::core::SetAbortHandler](#page-205-3) or [ara::](#page-206-3) [core::AddAbortHandler](#page-206-3). It is invoked in turn when [ara::core::Abort](#page-206-0) is called, and it may perform arbitrary operations and then has these four principal choices for

37 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

C++ exceptions), or by calling [ara::core::Abort](#page-206-0).

[core::Abort](#page-206-0) shall not return to its caller.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

defines the behavior of this mechanism.

ing destructors of static objects.

error stream.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

calling threads.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*[00130\)](#page-14-5)*

<span id="page-36-0"></span>**7.2.3.1 AbortHandler**

its final statements: it can either

• terminate the process, or

• return from the function call, or

• defer function return by entering an infinite loop, or

• perform a non-local goto operation such as std::longjmp.

a callback for the std::exit mechanism.

The use of non-local goto operations, including std::longjmp, is strongly discouraged and also expressively prohibited by MISRA, and most other coding guidelines as

Similarly, deferring function return by entering an infinite loop is discouraged as well; while this still leads to the desired outcome that the *operation* which caused a [Viola](#page-23-4)[tion](#page-23-4) has been aborted, it will do so at the cost of "defunct'ing" the calling thread and risking the destabilization of the software, which already has encountered a [Viola-](#page-23-4)

An AbortHandler that terminates the process is strongly advised to do so by calling std::abort. This will make sure that the Unexpected Termination is properly

If all AbortHandlers return, or if no AbortHandler is defined at all, then the final

<span id="page-37-1"></span>**[SWS\_CORE\_12405]**{DRAFT} **Final action without AbortHandler** dIf there is no custom [ara::core::AbortHandler](#page-205-4) that has been installed with [ara::core::](#page-205-3) [SetAbortHandler](#page-205-3) or [ara::core::AddAbortHandler](#page-206-3), then the implementation

<span id="page-37-2"></span>**[SWS\_CORE\_12406]**{DRAFT} **Final action with returning AbortHandlers** dIf there are custom [ara::core::AbortHandler](#page-205-4)s that have been installed with [ara::](#page-205-3) [core::SetAbortHandler](#page-205-3) or [ara::core::AddAbortHandler](#page-206-3) and all of them return, then the implementation of [ara::core::Abort](#page-206-0) shall call std::abort().c

In addition to the [ara::core::AbortHandler](#page-205-4), or alternatively to it, the application

The signal handler for SIGABRT has the same choices of actions as the [ara::core::](#page-205-4) [AbortHandler](#page-205-4): it can terminate the process, return from the function call, defer function return by entering an infinite loop, or perform a non-local goto operation. The same caveats as for the [ara::core::AbortHandler](#page-205-4) apply here: non-local goto

If the SIGABRT handler does not return, it should in general terminate abnormally with SIGABRT. To do this without entering an infinite loop, it should restore the default disposition of SIGABRT with std::signal(SIGABRT, SIG\_DFL) and then re-raise

This "second step" of influence that the SIGABRT handler provides allows applications that are already handling other synchronous signals such as SIGSEGV or SIGFPE to

38 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

can also influence this mechanism by installing a signal handler for SIGABRT.

seen by Execution Management as an Abnormal Termination as well.

of [ara::core::Abort](#page-206-0) shall call std::abort().c*[\(RS\\_AP\\_00130\)](#page-14-5)*

action of [ara::core::Abort](#page-206-0) is to call std::abort.

well.

[tion](#page-23-4).

*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-37-0"></span>**7.2.3.2 SIGABRT handler**

treat SIGABRT the same way.

operations and infinite loops should be avoided.

SIGABRT with e.g. std::raise(SIGABORT).

Instances of [ara::core::InstanceSpecifier](#page-176-4) are used to identify service port prototype instances within the AUTOSAR meta-model and are therefore used in the ara::com API and elsewhere. A detailed description and background can be found in [\[8\]](#page-11-9) sections 6.1 ("Instance Identifiers") and 9.4.4 ("Usage of meta-model identifiers

[ara::core::InstanceSpecifier](#page-176-4) can conceptually be understood to be a wrapper for a string representation of a valid meta-model path. It is designed to be either constructed from a string representation via a factory method [ara::core::Instance-](#page-179-3)[Specifier::Create](#page-179-3), which provides an exception-free solution, or directly by using the constructor, which might throw an exception if the string representation is invalid.

<span id="page-38-3"></span>**[SWS\_CORE\_10200] Valid InstanceSpecifier representations - application interaction** dIn case of application interaction and thus in the presence of PortPrototypes the string representation of a valid [ara::core::InstanceSpecifier](#page-176-4) consists of a "/"-separated list of model element shortNames starting from an Executable via the RootSwComponentPrototype and several SwComponentPrototypes to the respective PortPrototype to which the [ara::core::Instance-](#page-176-4)

Thus, in case of application interaction the content of a valid [ara::core::In-](#page-176-4)

<span id="page-38-5"></span>**[SWS\_CORE\_10203] Valid InstanceSpecifier representations - functional cluster interaction** dIn case of functional cluster interaction and thus in the absence of PortPrototypes the string representation of a valid [ara::core::Instance-](#page-176-4)[Specifier](#page-176-4) consists of a "/"-separated list of model element shortNames starting from a top-level ARPackage via contained sub-packages to the respective mapping element that is derived from FunctionalClusterInteractsWithFunctional-

Executable.shortName/RootSwComponentPrototype.shortName

/SwComponentPrototype.shortName/.../PortPrototype.shortName

ClusterMapping (see TPS\_MANI\_03268 for further details).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

Thus, in case of functional cluster interaction the content of a valid [ara::core::](#page-176-4)

/FunctionalClusterInteractsWithFunctionalClusterMapping.shortName

<span id="page-38-4"></span>**[SWS\_CORE\_10201] Validation of meta-model paths** dThe construction mechanisms of class [ara::core::InstanceSpecifier](#page-176-4) shall reject meta-model paths that are syntactically invalid according to the syntax rules defined in

39 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-38-0"></span>**7.2.4 Advanced data types**

<span id="page-38-2"></span>**7.2.4.1.1 InstanceSpecifier**

within ara::com based application code").

[Specifier](#page-176-4) shall apply.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

[stanceSpecifier](#page-176-4) adheres to the following pattern:

[InstanceSpecifier](#page-176-4) adheres to the following pattern:

[\[SWS\\_CORE\\_10200\]](#page-38-3).c*[\(RS\\_AP\\_00130\)](#page-14-5)*

ARPackage.shortName/.../ARPackage.shortName

<span id="page-38-1"></span>**7.2.4.1 AUTOSAR types**

<span id="page-39-3"></span>**[SWS\_CORE\_10202] Construction of InstanceSpecifier objects** dAPIs for construction of [ara::core::InstanceSpecifier](#page-176-4) objects shall be available in both

In addition to AUTOSAR-devised data types, which are mentioned in the previous sections, the Adaptive Platform also contains a number of generic data types and helper

Some types are already contained in [\[4,](#page-11-5) the C++14 standard]; however, types with almost identical behavior are re-defined within the ara::core namespace. The reason for this is that the memory allocation behavior of the std:: types is often unsuitable for automotive purposes. Thus, the ara::core ones define their own memory allocation behavior, and perform some other necessary adaptions as well, including about

<span id="page-39-2"></span>**[SWS\_CORE\_00040]**{DRAFT} **Errors originating from C++ standard classes** dFor the classes in ara::core specified below by means of the corresponding classes of the C++ standard, all functions that are specified by [\[4,](#page-11-5) the C++14 standard], [\[9,](#page-11-10) the C++17 standard], or [\[10,](#page-11-11) the draft C++20 standard] to throw any exceptions, are instead

This section describes the [ara::core::Array](#page-123-4) type that represents a container

[ara::core::Array](#page-123-4) is an almost-equivalent of std::array, and most type proper-

• [ara::core::Array::at](#page-132-3) uses [Violations](#page-23-4) instead of exceptions as the error

<span id="page-39-4"></span>**[SWS\_CORE\_11200] Array base behavior** d[ara::core::Array](#page-123-4) and all its member functions and supporting constructs shall behave identical to those of std::array in header <array> from [\[4,](#page-11-5) the C++14 standard], except for the differences specified in

40 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

specified to be the cause of a [Violation](#page-23-4) when they do so.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

Examples for such data types are: Array, Vector, Map, and String.

ties of std::array apply to [ara::core::Array](#page-123-4) as well.

These differences to std::array are intended:

potentially-throwing and non-throwing form.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-39-0"></span>**7.2.4.2 Types derived from the base C++ standard**

functions.

the throwing of exceptions.

<span id="page-39-1"></span>**7.2.4.2.1 Array**

mechanism

this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

which encapsulates fixed size arrays.

This section describes the [ara::core::Vector](#page-140-3) type that represents a container of

<span id="page-40-5"></span>**[SWS\_CORE\_11300]**{DRAFT} **Vector base behavior** d[ara::core::Vector](#page-140-3) and all its member functions and supporting constructs shall behave identical to those of std::vector in header <vector> from [\[4,](#page-11-5) the C++14 standard], except for the dif-

This section describes the [ara::core::Map](#page-143-4) type that represents an associative con-

<span id="page-40-6"></span>**[SWS\_CORE\_11400]**{DRAFT} **Map base behavior** d[ara::core::Map](#page-143-4) and all its member functions and supporting constructs shall behave identical to those of std::map in header <map> from [\[4,](#page-11-5) the C++14 standard], except for the differences

This section describes the [ara::core::String](#page-155-2) and [ara::core::BasicString](#page-146-3)

<span id="page-40-7"></span>**[SWS\_CORE\_12000]**{DRAFT} **String base behavior** d[ara::core::String](#page-155-2), [ara::core::BasicString](#page-146-3) and all their member functions and supporting constructs shall behave identical to those of std::string and std::basic\_string in header <string> from [\[4,](#page-11-5) the C++14 standard], except for the differences specified

The C++ std::chrono library defines a number of concepts and types for handling time and durations. One of these concepts is that of a "clock" which is able to create snapshots of specific "time points". When talking about clocks and time points, the three qualities *resolution*, *precision*, and *accuracy* are distinguished within this docu-

• The resolution relates to the smallest increment that can be expressed with

41 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

ferences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

specified in this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-40-2"></span>**7.2.4.2.4 String and BasicString**

in this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-40-4"></span>**7.2.4.2.5.1 Definitions of terms**

<span id="page-40-8"></span>the clock's measurement data type.

<span id="page-40-3"></span>**7.2.4.2.5 SteadyClock**

ment as follows:

<span id="page-40-0"></span>**7.2.4.2.2 Vector**

variable size.

<span id="page-40-1"></span>**7.2.4.2.3 Map**

types.

tainer of variable size.

For clocks of the POSIX clock\_gettime API, the [resolution](#page-40-8) is implicitly defined as nanoseconds by the API's usage of struct timespec with its time-

<span id="page-41-1"></span>For C++ clocks of the std::chrono APIs, the [resolution](#page-40-8) is variable.

• The precision of a clock is the smallest time interval that its timer is able to measure. The [precision](#page-41-1) is implementation-defined and depends on the properties and capabilities of the physical machine as well as the operating system.

<span id="page-41-3"></span><span id="page-41-2"></span>• The accuracy of a clock is the relation between the reported value and the truth.

In addition to that, the epoch is an important property of a clock as well, as it defines the base of the time range that can originate from a clock. Clocks that measure calendar time often use "Unix time", which is given as number of seconds (without leap

Clocks that place more emphasis on high [precision](#page-41-1) often do not relate to calendar time at all, but generate timestamps as offsets from something like the power-up time

The C++ std::chrono library defines a number of standard clocks. Amongst these is std::chrono::steady\_clock, which represents a monotonic clock whose time

However, the C++ standard does not place any requirements on the [resolution](#page-40-8), [precision](#page-41-1), and [accuracy](#page-41-2) of this clock. The undefinedness of its [resolution](#page-40-8) can pose some difficulties for application programmers, but these can usually be solved by agreeing on a common – or minimum – [resolution](#page-40-8). The [precision](#page-41-1) and [ac](#page-41-2)[curacy](#page-41-2) are always dependent on the physical properties of the machine and of the

The Adaptive Platform defines [ara::core::SteadyClock](#page-175-4) as a std::chronocompatible clock with nanosecond [resolution](#page-40-8) and a std::int64\_t datatype. Its [precision](#page-41-1) and [accuracy](#page-41-2) are still implementation-defined and can be given as characteristic values of a concrete platform. Its [epoch](#page-41-3) is the power-up time of the ECU. With these properties, timestamps generated by [ara::core::SteadyClock](#page-175-4) will not

It is the standard clock of the Adaptive Platform and should be used for most timekeep-

The properties of [ara::core::SteadyClock](#page-175-4) imply that a type alias to std::chrono::steady\_clock is a conforming implementation of [ara::core::](#page-175-4) [SteadyClock](#page-175-4), if std::chrono::steady\_clock::period is equivalent to std::nano, and std::chrono::steady\_clock::rep is a 64-bit signed integer

42 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

seconds) since the "Unix Epoch", which is 1970-01-01, 00:00:00 UTC.

<span id="page-41-0"></span>**7.2.4.2.5.2 Clocks in the Adaptive Platform**

points are strictly increasing with a fixed interval.

overflow until 292 years after its [epoch](#page-41-3).

type such as std::int64\_t.

spec::tv\_nsec field.

of the system.

operating system.

ing purposes.

<span id="page-42-7"></span>**[SWS\_CORE\_11800] SteadyClock type requirements** dClass [ara::core::](#page-175-4) [SteadyClock](#page-175-4) shall meet the requirements of *TrivialClock* from [\[4,](#page-11-5) the C++14 stan-

<span id="page-42-8"></span>**[SWS\_CORE\_11801] Epoch of SteadyClock** dThe [epoch](#page-41-3) of [ara::core::Steady-](#page-175-4)

These types have been defined in or proposed for a newer C++ standard, and the Adaptive Platform includes them into the ara::core namespace, usually because

<span id="page-42-5"></span>**[SWS\_CORE\_11000]**{DRAFT} **Optional base behavior** d[ara::core::Optional](#page-144-4) and all its member functions and supporting constructs shall behave identical to those of std::optional in header <optional> from [\[9,](#page-11-10) the C++17 standard], except for

Note: The value() function and the bad\_optional\_access exception defined in the C++ standard library are left out of this specification to provide an API that does not make use of exceptions. Use either has\_value or operator bool() to check if the [ara::core::Optional](#page-144-4) contains a value before accessing the value with e.g., operator\*. Alternatively, use the value\_or functions to access the value and provide

<span id="page-42-3"></span>**[SWS\_CORE\_01030]**{DRAFT} **value member function overloads** dContrary to the description in [\[9\]](#page-11-10), no member functions with this name exist in ara::core::Op-

<span id="page-42-4"></span>**[SWS\_CORE\_01031]**{DRAFT} **class bad\_optional\_access** dNo class named bad\_optional\_access is defined in the ara::core namespace.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

This section describes the [ara::core::Variant](#page-145-4) type that represents a type-safe

<span id="page-42-6"></span>**[SWS\_CORE\_11600]**{DRAFT} **Variant base behavior** d[ara::core::Variant](#page-145-4) and all its member functions and supporting constructs shall behave identical to those of

43 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

Examples for such data types are: Optional, StringView, Span, and Variant.

dard].c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-42-1"></span>**7.2.4.3.1 Optional**

tional.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-42-2"></span>**7.2.4.3.2 Variant**

union.

[Clock](#page-175-4) shall be the system start-up.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-42-0"></span>**7.2.4.3 Types derived from newer C++ standards**

they are necessary for certain constructs of the Manifest.

This section describes the [ara::core::Optional](#page-144-4) type.

the differences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

a default value in case the [ara::core::Optional](#page-144-4) contains no value.

std::variant in header <variant> from [\[9,](#page-11-10) the C++17 standard], except for the

This section describes the [ara::core::StringView](#page-145-5) type that represents a readonly view over a contiguous sequence of characters whose storage is owned by an-

<span id="page-43-5"></span>**[SWS\_CORE\_12200]**{DRAFT} **StringView base behavior** d[ara::core::](#page-145-5) [StringView](#page-145-5) and all its member functions and supporting constructs shall behave identical to those of std::string\_view in header <string\_view> from [\[9,](#page-11-10) the C++17 standard], except for the differences specified in this document.c

[ara::core::Span](#page-156-3) is a type that represents an abstraction over a linear sequence of values of a certain type. It is closely modeled on std::span from C++20, with

<span id="page-43-4"></span>**[SWS\_CORE\_11900]**{DRAFT} **Span base behavior** d[ara::core::Span](#page-156-3) and all its member functions and supporting constructs shall behave identical to those of std::span in header <span> from [\[10,](#page-11-11) the draft C++20 standard], except for the

[ara::core::Byte](#page-197-5) is a type that is able to hold a "byte" of the machine. It is an own

The definitions of this section have been carefully set up in a way to make std::byte from [\[9,](#page-11-10) the C++17 standard] a conforming implementation, but also allow a class-

Unlike std::byte from [\[9,](#page-11-10) the C++17 standard], it is implementation-defined whether [ara::core::Byte](#page-197-5) can be used for type aliasing without triggering Undefined Behav-

<span id="page-43-3"></span>**[SWS\_CORE\_10100] Type property of ara::core::Byte** dThe type [ara::core::Byte](#page-197-5) shall not be an integral type. In particular, the value std::is\_integral<ara::core::Byte>::value shall be 0.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

44 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

deviations mostly coming from the lack of C++20's "ranges" feature.

differences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

differences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-43-0"></span>**7.2.4.3.3 StringView**

other object.

*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-43-1"></span>**7.2.4.3.4 Span**

<span id="page-43-2"></span>**7.2.4.3.5 Byte**

ior.

type distinct from any other type.

based implementation with only C++14 means.

<span id="page-44-1"></span>**[SWS\_CORE\_10101] Size of type ara::core::Byte** dThe size (in bytes) of an instance of type [ara::core::Byte](#page-197-5) (determined with sizeof(ara::core::Byte)) shall be

<span id="page-44-2"></span>**[SWS\_CORE\_10102] Value range of type ara::core::Byte** dThe value of an instance of type [ara::core::Byte](#page-197-5) shall be constrained to the range

<span id="page-44-3"></span>**[SWS\_CORE\_10103] Creation of ara::core::Byte instances** dAn instance of type [ara::core::Byte](#page-197-5) shall be creatable from an integral type with brace-initialization syntax. This initialization shall also be possible when called in a constant expression. If the initializer value is outside the value range of type [ara::core::Byte](#page-197-5) (see

<span id="page-44-4"></span>**[SWS\_CORE\_10104] Default-constructed ara::core::Byte instances** dAn instance of type [ara::core::Byte](#page-197-5) shall be constructible without giving an initializer value. Such a variable definition shall incur no runtime cost, and the value of the instance

<span id="page-44-5"></span>**[SWS\_CORE\_10105] Destructor of type ara::core::Byte** dThe destructor of type

<span id="page-44-6"></span>**[SWS\_CORE\_10106] Implicit conversion from other types** dThe type [ara::](#page-197-5) [core::Byte](#page-197-5) shall not be implicitly convertible from any other type.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-44-7"></span>**[SWS\_CORE\_10107] Implicit conversion to other types** dThe type [ara::core::](#page-197-5) [Byte](#page-197-5) shall allow no implicit conversion to any other type, including bool.c*[\(RS\\_AP\\_-](#page-14-5)*

<span id="page-44-8"></span>**[SWS\_CORE\_10108] Conversion to unsigned char** dThe type [ara::core::Byte](#page-197-5) shall allow conversion to unsigned char with a static\_cast<> expression. This conversion shall also be possible when called in a constant expression.c*[\(RS\\_AP\\_-](#page-14-5)*

<span id="page-44-9"></span>**[SWS\_CORE\_10109] Equality comparison for ara::core::Byte** dThe type [ara::](#page-197-5) [core::Byte](#page-197-5) shall be comparable for equality with other instances of type [ara::](#page-197-5) [core::Byte](#page-197-5). This comparison shall also be possible when called in a constant ex-

<span id="page-44-10"></span>**[SWS\_CORE\_10110] Non-equality comparison for ara::core::Byte** dThe type [ara::core::Byte](#page-197-5) shall be comparable for non-equality with other instances of type [ara::core::Byte](#page-197-5). This comparison shall also be possible when called in a constant

[ara::core::MemoryResource](#page-184-4) is an abstract interface to an unbounded set of classes ([ara::core::MonotonicBufferResource](#page-186-4) and [ara::core::](#page-191-4) [PolymorphicAllocator](#page-191-4)) encapsulating memory resources. It is based on

45 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[0..std::numeric\_limits<unsigned char>::max()].c*[\(RS\\_AP\\_00130\)](#page-14-5)*

[\[SWS\\_CORE\\_10102\]](#page-44-2)), the behavior is undefined.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

shall have indeterminate content.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

[ara::core::Byte](#page-197-5) shall be trivial.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

1.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*[00130\)](#page-14-5)*

*[00130\)](#page-14-5)*

pression.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

expression.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-44-0"></span>**7.2.4.3.6 MemoryResource**

std::pmr::memory\_resource from [\[9,](#page-11-10) the C++17 standard]/[\[10,](#page-11-11) the C++20 stan-

<span id="page-45-1"></span>**[SWS\_CORE\_11950]**{DRAFT} **MemoryResource base behavior** d[ara::core::](#page-184-4) [MemoryResource](#page-184-4) and all its member functions and supporting constructs ([ara::](#page-186-4) [core::MonotonicBufferResource](#page-186-4) and [ara::core::PolymorphicAlloca](#page-191-4)[tor](#page-191-4)) shall behave identical to those of std::pmr::memory\_resource in header <memory\_resource> from [\[10,](#page-11-11) the C++20 standard], except for the differences spec-

<span id="page-45-2"></span>**[SWS\_CORE\_11951]**{DRAFT} **MemoryResource error behavior** d[ara::core::](#page-184-4) [MemoryResource](#page-184-4) and all its member functions and supporting constructs ([ara::](#page-186-4) [core::MonotonicBufferResource](#page-186-4) and [ara::core::PolymorphicAlloca](#page-191-4)[tor](#page-191-4)) shall return a nullptr (if possible) in case of any error. Otherwise the error shall be

Some [\[4,](#page-11-5) the C++14 standard] compilers support a backport of [[nodiscard]] but this is

<span id="page-45-3"></span>**[SWS\_CORE\_11952]**{DRAFT} **Resolution of macro ARA\_COMPILER\_DEFINED\_NODISCARD** dThe macro ARA\_COMPILER\_DEFINED\_NODISCARD shall conditionally resolve to the C++ attribute [[nodiscard]], depending on whether this is supported by the compiler.c

This section describes the global initialization and shutdown of the ARA framework. Before the framework is initialized, and after the it is deinitialized, not all ARA function-

While it is usually possible for a framework implementation to initialize all parts of the framework in an "initialize on first use" fashion, this might not always be desirable, as it

For this reason, there exist initialization and shutdown functions that may be used by the framework vendor to initialize/shutdown the framework to an extent that no lazy

On the other hand, another framework implementation might well have empty implementations of these functions, e.g. if this framework chooses to fully adopt the "initialize

<span id="page-45-4"></span>**[SWS\_CORE\_15003]**{DRAFT} **Startup and initialization of ARA** dThe [ara::](#page-204-4) [core::Initialize](#page-204-4) function shall initiate the start-up of the ARA framework, which

46 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

Rationale for [\[SWS\\_CORE\\_11951\]](#page-45-2): Exceptions should be avoided.

dard]

ified in this document.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

silently ignored.c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-45-0"></span>**7.2.5 Initialization and Shutdown**

initialization during runtime is necessary.

might include (but is not limited to):

introduces potentially noticeable delays during runtime.

compiler specific.

*[\(RS\\_AP\\_00130\)](#page-14-5)*

ality may be available.

on first use" idiom.

• initialization of ARA framework specific data structures

• orderly shutdown of spawned background threads

• deallocation of dynamically allocated memory

• deallocation of other system resources

<span id="page-46-2"></span>**[SWS\_CORE\_15004]**{DRAFT} **Shutdown and de-initialization of ARA** dThe [ara::](#page-204-5) [core::Deinitialize](#page-204-5) function shall initiate the shutdown of the ARA framework,

An error returned by [ara::core::Deinitialize](#page-204-5) is the only way for the ARA to report an error that is guaranteed to be available, e.g. in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during deinitialization without ara::log. A typical error case to be reported here is that the user is

Calling [ara::core::Deinitialize](#page-204-5) while ARA APIs are still being called concur-

For a proper shutdown, it is also expected that [ara::core::Deinitialize](#page-204-5) is called

<span id="page-46-0"></span>**[SWS\_CORE\_15005]**{DRAFT} dThe behavior before initialization of the Adaptive Platform with [ara::core::Initialize](#page-204-4) of functions that are not explicitly supported according to [\[SWS\\_CORE\\_15002\]](#page-46-1) or explicitly not supported according to

<span id="page-46-1"></span>**[SWS\_CORE\_15002]**{DRAFT} **Special ara::core types to be used independently of initialization** dA small subset of ara::core types and functions shall be usable independently of initialization with [ara::core::Initialize](#page-204-4) and deinitialization with

• [ara::core::ErrorCode](#page-53-4) and all its member functions and supporting con-

• [ara::core::StringView](#page-145-5) and all its member functions and supporting con-

• [ara::core::Result](#page-59-4) and all its member functions and supporting constructs,

47 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

rently results in undefined behavior of the application and the framework.

[\[SWS\\_CORE\\_90022\]](#page-22-2) is implementation-defined.c*[\(RS\\_AP\\_00111\)](#page-14-2)*

• initialization of system resources

• spawning of background threads

which might include (but is not limited to):

still holding some resource from the ARA.

before the statically initialized data is destructed.

[ara::core::Deinitialize](#page-204-5). These are:

structs (including non-member operators)

structs (including non-member operators)

except for [ara::core::Result::ValueOrThrow](#page-72-3)

c*[\(RS\\_Main\\_00011\)](#page-18-5)*

c*[\(RS\\_Main\\_00011\)](#page-18-5)*

• [ara::core::ErrorDomain](#page-48-6) and all its member functions and its subclasses, as long as they adhere to [\[SWS\\_CORE\\_10400\]](#page-28-3), but excluding <Prefix>Er-

The rationale for the exception for this subset is the intended use of these types and functions before initialization and after deinitialization. As well as that these types and functions are used as part of the initialization/deinitialization ([ara::core::Result](#page-59-4), [ara::core::ErrorCode](#page-53-4), [ara::core::ErrorDomain](#page-48-6)). [ara::core::Abort](#page-206-0) is intended to be used if [ara::core::Initialize](#page-204-4) or [ara::core::Deinitialize](#page-204-5)

48 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

rorDomain::ThrowAsException

• [ara::core::SetAbortHandler](#page-205-3)

• [ara::core::AddAbortHandler](#page-206-3)

• [ara::core::Initialize](#page-204-4)

• [ara::core::Abort](#page-206-0)

c*[\(RS\\_AP\\_00142\)](#page-18-0)*

fails.

<span id="page-48-0"></span>**8 API specification**

<span id="page-48-1"></span>**8.1 C++ language binding**

<span id="page-48-2"></span>**8.1.1 ErrorDomain data type**

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Type** d

class for error domain implementations.

*Scope:* namespace ara::core

*Symbol:* ErrorDomain

*Kind:* type alias

<span id="page-48-8"></span>*Symbol:* IdType

*Kind:* type alias

<span id="page-48-7"></span>*Symbol:* CodeType

*Header file:* #include "ara/core/error\_domain.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* class ErrorDomain {...}; *Description:* Encapsulation of an error domain.

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Syntax:* using IdType = std::uint64\_t;

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Syntax:* using CodeType = std::int32\_t;

*Description:* Alias type for a domain-specific error code value .

*Description:* Alias type for a unique ErrorDomain identifier type .

symbols have public visibility unless otherwise noted.

All symbols described in this chapter reside within the namespace ara::core. All

This section describes the ara::core::ErrorDomain type that constitutes a base

<span id="page-48-6"></span>An error domain is the controlling entity for ErrorCode's error code values, and defines the

This class is a literal type, and subclasses are strongly advised to be literal types as well.

<span id="page-48-3"></span>**[SWS\_CORE\_00110]**{DRAFT} **Definition of API class ara::core::ErrorDomain** d

mapping of such error code values to textual representations.

<span id="page-48-4"></span>**[SWS\_CORE\_00121]**{DRAFT} **Definition of API type ara::core::ErrorDomain::Id**

<span id="page-48-5"></span>**[SWS\_CORE\_00122] Definition of API type ara::core::ErrorDomain::CodeType** d

49 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-49-0"></span>**[SWS\_CORE\_00123] Definition of API type ara::core::ErrorDomain::SupportData**

<span id="page-49-1"></span>**[SWS\_CORE\_00131]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

<span id="page-49-2"></span>**[SWS\_CORE\_00132]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

<span id="page-49-3"></span>**[SWS\_CORE\_00135]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

5

50 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* explicit constexpr ErrorDomain [\(IdType](#page-48-8) id) noexcept;

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::ErrorDomain** d

*Kind:* function

*Exception Safety:* noexcept

**main::ErrorDomain** d

*Kind:* function

**main::ErrorDomain** d

*Kind:* function

*Kind:* type alias

<span id="page-49-4"></span>*Symbol:* SupportDataType

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6) *Symbol:* ErrorDomain(const ErrorDomain &)

*Description:* Copy construction shall be disabled.

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6) *Symbol:* ErrorDomain(ErrorDomain &&)

*Description:* Move construction shall be disabled.

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6) *Symbol:* ErrorDomain(IdType id)

*Syntax:* ErrorDomain (ErrorDomain &&)=delete;

*Parameters (in):* id the unique identifier

*Syntax:* using SupportDataType = <implementation-defined>;

*Description:* Alias type for vendor-specific supplementary data .

*Syntax:* ErrorDomain (const ErrorDomain &)=delete;

**Type** d

4

<span id="page-50-2"></span>**[SWS\_CORE\_00136]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

This dtor is non-virtual (and trivial) so that this class can be a literal type. While this class has

Identifiers are expected to be system-wide unique.

virtual functions, no polymorphic destruction is needed.

*Syntax:* [ErrorDomain](#page-48-6) & operator= (const [ErrorDomain](#page-48-6) &)=delete;

*Syntax:* [ErrorDomain](#page-48-6) & operator= [\(ErrorDomain](#page-48-6) &&)=delete;

<span id="page-50-0"></span>**[SWS\_CORE\_00133]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

<span id="page-50-1"></span>**[SWS\_CORE\_00134]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

51 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Construct a new instance with the given identifier.

*Visibility:* protected

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::~ErrorDomain** d

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

*Visibility:* protected

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::operator=** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::operator=** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* ~ErrorDomain()

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6) *Symbol:* operator=(const ErrorDomain &)

*Description:* Copy assignment shall be disabled.

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6) *Symbol:* operator=(ErrorDomain &&)

*Description:* Move assignment shall be disabled.

*Syntax:* ~ErrorDomain () noexcept=default;

<span id="page-51-0"></span>**[SWS\_CORE\_00137]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

*Syntax:* constexpr bool operator== (const [ErrorDomain](#page-48-6) &other) const noexcept;

<span id="page-51-1"></span>**[SWS\_CORE\_00138]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

*Syntax:* constexpr bool operator!= (const [ErrorDomain](#page-48-6) &other) const noexcept;

<span id="page-51-2"></span>**[SWS\_CORE\_00151] Definition of API function ara::core::ErrorDomain::Id** d

52 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* bool true if other is not equal to \*this, false otherwise

*Description:* Compare for non-equality with another ErrorDomain instance.

Two ErrorDomain instances compare equal when their identifiers (returned by Id()) are equal.

*Return value:* bool true if other is equal to \*this, false otherwise

**main::operator==** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::operator!=** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

<span id="page-51-3"></span>*Symbol:* Id()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Syntax:* constexpr [IdType](#page-48-8) Id () const noexcept;

*Return value:* IdType the identifier

*Description:* Return the unique domain identifier.

*Symbol:* operator!=(const ErrorDomain &other)

*Parameters (in):* other the other instance

*Symbol:* operator==(const ErrorDomain &other)

*Parameters (in):* other the other instance

*Description:* Compare for equality with another ErrorDomain instance.

<span id="page-52-0"></span>**[SWS\_CORE\_00152] Definition of API function ara::core::ErrorDomain::Name** d

<span id="page-52-1"></span>**[SWS\_CORE\_00153]**{DRAFT} **Definition of API function ara::core::ErrorDo-**

*Syntax:* virtual const char \* Message [\(CodeType](#page-48-7) errorCode) const noexcept=0;

<span id="page-52-2"></span>**[SWS\_CORE\_00154] Definition of API function ara::core::ErrorDomain::ThrowAs**

*Syntax:* virtual void ThrowAsException (const [ErrorCode](#page-53-4) &errorCode) const

*Exceptions:* <TYPE> an exception of the type as defined in [\[SWS\\_CORE\\_10953\]](#page-33-2)

53 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* const char \* the text as a null-terminated string, never nullptr

<span id="page-52-4"></span>The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

It is a Violation if the errorCode did not originate from this error domain, and thus be subject to

The returned pointer remains owned by the ErrorDomain subclass and shall not be freed by

<span id="page-52-3"></span>containing the given [ErrorCode](#page-53-4)

This function will determine the appropriate exception type for the given [ErrorCode](#page-53-4) according to [\[SWS\\_CORE\\_10953\]](#page-33-2) and throw it. The thrown exception will contain the given [ErrorCode.](#page-53-4)

*Kind:* function

*Symbol:* Name()

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::Message** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Exception** d

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Description:* Return the name of this error domain.

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6) *Symbol:* Message(CodeType errorCode)

*Syntax:* virtual const char \* Name () const noexcept=0;

*Parameters (in):* errorCode the domain-specific error code

*Description:* Return a textual representation of the given error code.

SWS\_CORE\_00003.

clients.

*Header file:* #include "ara/core/error\_domain.h" *Scope:* [class ara::core::ErrorDomain](#page-48-6)

*Description:* Throw the given error as exception.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode

noexcept(false)=0;

*Return value:* const char \* the name as a null-terminated string, never nullptr

This section describes the ara::core::ErrorCode type which holds a domain-

<span id="page-53-2"></span>**[SWS\_CORE\_00512]**{DRAFT} **Definition of API function ara::core::Error**

*Symbol:* ErrorCode(EnumT e, ErrorDomain::SupportDataType data=ErrorDomain::SupportDataType())

<span id="page-53-3"></span>**[SWS\_CORE\_00513]**{DRAFT} **Definition of API function ara::core::Error**

*Symbol:* ErrorCode(ErrorDomain::CodeType value, const ErrorDomain &domain, ErrorDomain::Support

5

54 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* constexpr ErrorCode [\(ErrorDomain::CodeType](#page-48-7) value, const [ErrorDomain](#page-48-6)

DataType data=ErrorDomain::SupportDataType())

[Domain::SupportDataType\(](#page-49-4))) noexcept; *Template param:* EnumT an enum type that contains error code values

*Parameters (in):* e a domain-specific error code value

*Description:* Construct a new ErrorCode instance with parameters.

[Type\(](#page-49-4))) noexcept;

*Parameters (in):* value a domain-specific error code value

<span id="page-53-4"></span>An ErrorCode contains a raw error code value and an error domain. The raw error code value is

constexpr ErrorCode (EnumT e, [ErrorDomain::SupportDataType](#page-49-4) data[=Error](#page-49-4)

data optional vendor-specific supplementary error context data

This constructor does not participate in overload resolution unless EnumT is an enum type.

&domain, [ErrorDomain::SupportDataType](#page-49-4) data[=ErrorDomain::SupportData](#page-49-4)

<span id="page-53-1"></span>**[SWS\_CORE\_00501]**{DRAFT} **Definition of API class ara::core::ErrorCode** d

<span id="page-53-0"></span>**8.1.2 ErrorCode data type**

*Kind:* class

*Symbol:* ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* class ErrorCode final {...}; *Description:* Encapsulation of an error code.

*Header file:* #include "ara/core/error\_code.h" *Scope:* [class ara::core::ErrorCode](#page-53-4)

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h" *Scope:* [class ara::core::ErrorCode](#page-53-4)

specific to this error domain.

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130,](#page-14-5) [RS\\_AP\\_00140\)](#page-18-4)*

**Code::ErrorCode** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Code::ErrorCode** d

*Kind:* function

specific error.

4 domain the ErrorDomain associated with value

<span id="page-54-0"></span>**[SWS\_CORE\_00514]**{DRAFT} **Definition of API function ara::core::Error**

<span id="page-54-1"></span>**[SWS\_CORE\_00515]**{DRAFT} **Definition of API function ara::core::Error**

<span id="page-54-2"></span>**[SWS\_CORE\_00516]**{DRAFT} **Definition of API function ara::core::Error**

*Syntax:* constexpr [ErrorDomain::SupportDataType](#page-49-4) SupportData () const noexcept;

55 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

the supplementary error context data

The underlying type and the meaning of the returned value are implementation-defined.

*Syntax:* constexpr [ErrorDomain::CodeType](#page-48-7) Value () const noexcept;

*Syntax:* constexpr const [ErrorDomain](#page-48-6) & Domain () const noexcept;

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* Value()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* Domain()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Code::Domain** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Code::SupportData** d

*Kind:* function

*Symbol:* SupportData()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Return value:* ErrorDomain::Support

*Header file:* #include "ara/core/error\_code.h" *Scope:* [class ara::core::ErrorCode](#page-53-4)

*Description:* Return the raw error code value.

*Header file:* #include "ara/core/error\_code.h" *Scope:* [class ara::core::ErrorCode](#page-53-4)

*Header file:* #include "ara/core/error\_code.h" *Scope:* [class ara::core::ErrorCode](#page-53-4)

DataType

*Description:* Return the supplementary error context data.

*Return value:* const ErrorDomain & the ErrorDomain

*Description:* Return the domain with which this ErrorCode is associated.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Code::Value** d

*Description:* Construct a new ErrorCode instance with parameters.

*Return value:* ErrorDomain::CodeType the raw error code value

data optional vendor-specific supplementary error context data

<span id="page-55-1"></span>**[SWS\_CORE\_00518]**{DRAFT} **Definition of API function ara::core::Error**

<span id="page-55-2"></span>**[SWS\_CORE\_00519]**{DRAFT} **Definition of API function ara::core::Error**

*Exceptions:* <TYPE> an exception of the type determined by the associated [ErrorDomain](#page-48-6)

<span id="page-55-3"></span>**[SWS\_CORE\_00571] Definition of API function ara::core::operator==** d

*Syntax:* constexpr bool operator== (const [ErrorCode](#page-53-4) &lhs, const [ErrorCode](#page-53-4) &rhs)

rhs the right hand side of the comparison

5

56 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* bool true if the two instances compare equal, false otherwise

as defined in [\[SWS\\_CORE\\_10953\]](#page-33-2)

This function will determine the appropriate exception type for this [ErrorCode](#page-53-4) and throw it. The thrown exception will contain this [ErrorCode.](#page-53-4) Behaves as if this->Domain().ThrowAs

**Code::Message** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* Message()

*Exception Safety:* noexcept

**Code::ThrowAsException** d

*Kind:* function

*Return value:* None

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/error\_code.h" *Scope:* [class ara::core::ErrorCode](#page-53-4)

*Header file:* #include "ara/core/error\_code.h" *Scope:* [class ara::core::ErrorCode](#page-53-4) *Symbol:* ThrowAsException()

*Description:* Throw this error as exception.

<span id="page-55-0"></span>**8.1.2.1 ErrorCode non-member operators**

*Header file:* #include "ara/core/error\_code.h"

noexcept;

*Scope:* namespace ara::core

*Syntax:* void ThrowAsException () const;

Exception(\*this).

*Symbol:* operator==(const ErrorCode &lhs, const ErrorCode &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Syntax:* [StringView](#page-145-5) Message () const noexcept; *Return value:* StringView the error message text

*Description:* Return a textual representation of this ErrorCode.

4

are equal. The result of SupportData() is not considered for equality.

*Syntax:* constexpr bool operator!= (const [ErrorCode](#page-53-4) &lhs, const [ErrorCode](#page-53-4) &rhs)

rhs the right hand side of the comparison *Return value:* bool true if the two instances compare not equal, false otherwise

are equal. The result of SupportData() is not considered for equality.

This section describes the ara::core::Exception type that constitutes the base

57 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-56-1"></span>**[SWS\_CORE\_00572] Definition of API function ara::core::operator!=** d

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

*Description:* Non-member operator== for ErrorCode.

*Header file:* #include "ara/core/error\_code.h"

noexcept;

*Description:* Non-member operator!= for ErrorCode.

*Symbol:* operator!=(const ErrorCode &lhs, const ErrorCode &rhs)

*Parameters (in):* lhs the left hand side of the comparison

type for all exception types defined by the Adaptive Platform.

*Syntax:* class Exception : public exception {...};

*Description:* Base type for all AUTOSAR exception types.

<span id="page-56-2"></span>**[SWS\_CORE\_00601] Definition of API class ara::core::Exception** d

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-0"></span>**8.1.3 Exception data type**

*Kind:* class

<span id="page-56-3"></span>*Symbol:* Exception *Base class:* std::exception

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/exception.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-57-0"></span>**[SWS\_CORE\_00611] Definition of API function ara::core::Exception::Exception**

<span id="page-57-1"></span>**[SWS\_CORE\_00615]**{DRAFT} **Definition of API function**

<span id="page-57-2"></span>**[SWS\_CORE\_00616]**{DRAFT} **Definition of API function**

<span id="page-57-3"></span>**[SWS\_CORE\_00617]**{DRAFT} **Definition of API function**

5

58 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* [Exception](#page-56-3) & operator= [\(Exception](#page-56-3) &&other) & =default;

d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

**ara::core::Exception::Exception** d

**ara::core::Exception::operator=** d

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3) *Symbol:* operator=(Exception &&other)

*Return value:* Exception & –

**ara::core::Exception::~Exception** d

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3)

*Kind:* function

*Symbol:* ~Exception()

*Parameters (in):* other the other instance

*Description:* Move assignment operator from another instance.

*Kind:* function

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3) *Symbol:* Exception(Exception &&other)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3) *Symbol:* Exception(ErrorCode err)

*Parameters (in):* err the ErrorCode

*Syntax:* explicit Exception [\(ErrorCode](#page-53-4) err) noexcept;

*Description:* Construct a new Exception object with a specific ErrorCode.

*Syntax:* Exception (Exception &&other)=default; *Parameters (in):* other the other instance *Description:* Move constructor from another instance.

4

<span id="page-58-0"></span>**[SWS\_CORE\_00612] Definition of API function ara::core::Exception::what** d

This function overrides the virtual function std::exception::what. All guarantees about the lifetime

of the returned pointer that are given for std::exception::what are preserved.

<span id="page-58-1"></span>**[SWS\_CORE\_00613] Definition of API function ara::core::Exception::Error** d

<span id="page-58-2"></span>**[SWS\_CORE\_00614]**{DRAFT} **Definition of API function**

59 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

This function is "protected" in order to prevent some opportunities for accidental object slicing.

*Syntax:* virtual ~Exception ()=default;

*Description:* Destructs the Exception object.

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3)

*Description:* Return the explanatory string.

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3)

*Syntax:* const char \* what () const noexcept override;

*Return value:* const char \* a null-terminated string

*Syntax:* const [ErrorCode](#page-53-4) & Error () const noexcept;

*Return value:* const ErrorCode & reference to the embedded ErrorCode

*Description:* Return the embedded ErrorCode that was given to the constructor.

*Syntax:* [Exception](#page-56-3) & operator= (const [Exception](#page-56-3) &other)=default;

c*[\(RS\\_AP\\_00130,](#page-14-5) [RS\\_AP\\_00145\)](#page-18-6)*

*Kind:* function

*Symbol:* what()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* Error()

*Exception Safety:* noexcept

*Kind:* function

*Visibility:* protected

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**ara::core::Exception::operator=** d

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3)

*Symbol:* operator=(const Exception &other)

*Return value:* Exception & \*this

*Parameters (in):* other the other instance

*Description:* Copy assignment operator from another instance.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-59-1"></span>**[SWS\_CORE\_00618]**{DRAFT} **Definition of API function**

This section describes the ara::core::Result<T, E> type (and its specialization

<span id="page-59-2"></span>**[SWS\_CORE\_00701]**{DRAFT} **Definition of API class ara::core::Result** d

This function is "protected" in order to prevent some opportunities for accidental object slicing.

**ara::core::Exception::Exception** d

*Header file:* #include "ara/core/exception.h" *Scope:* [class ara::core::Exception](#page-56-3)

*Symbol:* Exception(const Exception &other)

*Syntax:* Exception (const Exception &other)=default;

for T=void) that contains a value of type T or an error of type E.

*Syntax:* template <typename T, typename E = ErrorCode> class Result final {...};

*Description:* This class is a type that contains either a value or an error.

<span id="page-59-4"></span>typename E = ErrorCode the type of error

<span id="page-59-3"></span>**[SWS\_CORE\_00711] Definition of API type ara::core::Result::value\_type** d

60 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Template param:* typename T the type of value

*Parameters (in):* other the other instance *Description:* Copy constructor from another instance.

*Kind:* function

*Visibility:* protected

<span id="page-59-0"></span>**8.1.4 Result data type**

*Kind:* class

*Symbol:* Result

*Kind:* type alias

*Symbol:* value\_type

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* using value\_type = T; *Description:* Type alias for the type T of values .

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-60-0"></span>**[SWS\_CORE\_00712] Definition of API type ara::core::Result::error\_type** d

<span id="page-60-1"></span>**[SWS\_CORE\_00721] Definition of API function ara::core::Result::Result** d

<span id="page-60-2"></span>**[SWS\_CORE\_00722] Definition of API function ara::core::Result::Result** d

<span id="page-60-3"></span>**[SWS\_CORE\_00723] Definition of API function ara::core::Result::Result** d

61 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Kind:* type alias

*Symbol:* error\_type

*Kind:* function

*Kind:* function

*Kind:* function

*Symbol:* Result(T &&t) *Syntax:* Result (T &&t);

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* using error\_type = E; *Description:* Type alias for the type E of errors .

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* Result(const T &t)

*Syntax:* Result (const T &t);

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* Result(const E &e)

*Exception Safety:* not exception safe

*Syntax:* explicit Result (const E &e);

*Exception Safety:* not exception safe

*Parameters (in):* t the value to put into the Result

*Parameters (in):* t the value to put into the Result

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as lvalue).

*Description:* Construct a new Result from the specified value (given as rvalue).

*Description:* Construct a new Result from the specified value (given as lvalue).

<span id="page-61-0"></span>**[SWS\_CORE\_00724] Definition of API function ara::core::Result::Result** d

<span id="page-61-1"></span>**[SWS\_CORE\_00725] Definition of API function ara::core::Result::Result** d

<span id="page-61-2"></span>**[SWS\_CORE\_00726] Definition of API function ara::core::Result::Result** d

*Syntax:* Result (Result &&other) noexcept(std::is\_nothrow\_move\_constructible< T

<span id="page-61-3"></span>**[SWS\_CORE\_00727]**{DRAFT} **Definition of API function**

5

62 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

>::value &&std::is\_nothrow\_move\_constructible< E >::value);

*Kind:* function

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* Result(E &&e)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* Result(const Result &other)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* Result(Result &&other)

*Exception Safety:* conditionally noexcept

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* ~Result () noexcept;

**ara::core::Result::~Result** d

*Kind:* function

*Symbol:* ~Result()

*Exception Safety:* noexcept

*Exception Safety:* not exception safe

*Syntax:* Result (const Result &other); *Parameters (in):* other the other instance

*Description:* Copy-construct a new Result from another instance.

*Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Exception Safety:* not exception safe

*Syntax:* explicit Result (E &&e);

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

4

<span id="page-62-0"></span>**[SWS\_CORE\_00731] Definition of API function ara::core::Result::FromValue** d

<span id="page-62-1"></span>**[SWS\_CORE\_00732] Definition of API function ara::core::Result::FromValue** d

<span id="page-62-2"></span>**[SWS\_CORE\_00733] Definition of API function ara::core::Result::FromValue** d

static [Result](#page-59-4) FromValue (Args &&... args);

5

63 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Return value:* Result a Result that contains a value

destructible<E>::value is true.

*Syntax:* static [Result](#page-59-4) FromValue (const T &t);

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Description:* Build a new Result from the specified value (given as lvalue).

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Description:* Build a new Result from the specified value (given as rvalue).

This destructor is trivial if std::is\_trivially\_destructible<T>::value && std::is\_trivially\_

*Description:* Destructor.

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* FromValue(const T &t)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* FromValue(T &&t)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* FromValue(Args &&... args)

*Exception Safety:* not exception safe

*Syntax:* template <typename... Args>

*Syntax:* static [Result](#page-59-4) FromValue (T &&t);

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

4

This function shall not participate in overload resolution unless: std::is\_constructible<T,

<span id="page-63-3"></span>• the first type of the expanded parameter pack is not a specialization of Result

*Description:* Build a new Result from a value that is constructed in-place from the given arguments.

• the first type of the expanded parameter pack is not T, and

<span id="page-63-0"></span>**[SWS\_CORE\_00734] Definition of API function ara::core::Result::FromError** d

<span id="page-63-1"></span>**[SWS\_CORE\_00735] Definition of API function ara::core::Result::FromError** d

<span id="page-63-2"></span>**[SWS\_CORE\_00736] Definition of API function ara::core::Result::FromError** d

static [Result](#page-59-4) FromError (Args &&... args);

5

64 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Return value:* Result a Result that contains an error

Args&&...>::value is true, and

*Syntax:* static [Result](#page-59-4) FromError (const E &e);

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Description:* Build a new Result from the specified error (given as lvalue).

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* FromError(const E &e)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* FromError(E &&e)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* FromError(Args &&... args)

*Exception Safety:* not exception safe

*Syntax:* template <typename... Args>

*Syntax:* static [Result](#page-59-4) FromError (E &&e);

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Description:* Build a new Result from the specified error (given as rvalue).

4

This function shall not participate in overload resolution unless: std::is\_constructible<E,

• the first type of the expanded parameter pack is not a specialization of Result

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

• the first type of the expanded parameter pack is not E, and

<span id="page-64-0"></span>**[SWS\_CORE\_00741] Definition of API function ara::core::Result::operator=** d

<span id="page-64-1"></span>**[SWS\_CORE\_00742] Definition of API function ara::core::Result::operator=** d

*Syntax:* [Result](#page-59-4) & operator= [\(Result](#page-59-4) &&other) noexcept(std::is\_nothrow\_move\_

<span id="page-64-2"></span>**[SWS\_CORE\_00743] Definition of API function ara::core::Result::EmplaceValue**

5

65 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

nothrow\_move\_assignable< E >::value);

void EmplaceValue (Args &&... args); *Template param:* Args... the types of arguments given to this function

*Return value:* Result & \*this, containing the contents of other

constructible< T >::value &&std::is\_nothrow\_move\_assignable< T >::value &&std::is\_nothrow\_move\_constructible< E >::value &&std::is\_

Args&&...>::value is true, and

*Syntax:* [Result](#page-59-4) & operator= (const [Result](#page-59-4) &other);

*Return value:* Result & \*this, containing the contents of other

*Parameters (in):* other the other instance

*Description:* Copy-assign another Result to this instance.

*Parameters (in):* other the other instance

*Description:* Move-assign another Result to this instance.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

d

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* operator=(Result &&other)

*Exception Safety:* conditionally noexcept

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Symbol:* EmplaceValue(Args &&... args) *Syntax:* template <typename... Args>

*Symbol:* operator=(const Result &other)

4

<span id="page-65-0"></span>**[SWS\_CORE\_00744] Definition of API function ara::core::Result::EmplaceError**

*Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

<span id="page-65-1"></span>**[SWS\_CORE\_00745] Definition of API function ara::core::Result::Swap** d

assignable< E >::value);

*Description:* Exchange the contents of this instance with those of other.

*Parameters (inout):* other the other instance

*Syntax:* void Swap [\(Result](#page-59-4) &other) noexcept(std::is\_nothrow\_move\_constructible<

<span id="page-65-2"></span>**[SWS\_CORE\_00751] Definition of API function ara::core::Result::HasValue** d

5

66 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* bool true if \*this contains a value, false otherwise

T >::value &&std::is\_nothrow\_move\_assignable< T >::value &&std::is\_ nothrow\_move\_constructible< E >::value &&std::is\_nothrow\_move\_

*Return value:* None

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None

*Kind:* function

*Symbol:* HasValue()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* Swap(Result &other)

*Exception Safety:* conditionally noexcept

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* bool HasValue () const noexcept;

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Symbol:* EmplaceError(Args &&... args) *Syntax:* template <typename... Args>

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

*Exception Safety:* not exception safe

4

<span id="page-66-0"></span>**[SWS\_CORE\_00752] Definition of API function ara::core::Result::operator bool** d

<span id="page-66-1"></span>**[SWS\_CORE\_00753]**{DRAFT} **Definition of API function**

<span id="page-66-2"></span>**[SWS\_CORE\_00774]**{DRAFT} **Definition of API function**

67 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

**ara::core::Result::operator\*** d

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Description:* Access the contained value.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* T & operator\* () &;

*Description:* Access the contained value.

*Exception Safety:* not exception safe

*Syntax:* const T & operator\* () const &;

*Kind:* function

*Symbol:* operator\*()

*Exception Safety:* not exception safe

**ara::core::Result::operator\*** d

*Kind:* function

*Symbol:* operator\*()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Description:* Check whether \*this contains a value.

*Description:* Check whether \*this contains a value.

*Syntax:* explicit operator bool () const noexcept;

*Return value:* bool true if \*this contains a value, false otherwise

*Return value:* const T & a const\_reference to the contained value

*Return value:* T & a reference to the contained value

message is: "No value contained in this Result."

message is: "No value contained in this Result."

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* operator bool()

<span id="page-67-2"></span>**[SWS\_CORE\_00759]**{DRAFT} **Definition of API function**

<span id="page-67-0"></span>**[SWS\_CORE\_00754]**{DRAFT} **Definition of API function**

<span id="page-67-1"></span>**[SWS\_CORE\_00755]**{DRAFT} **Definition of API function ara::core::Result::Value**

68 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

*Return value:* T && an rvalue reference to the contained value

message is: "No value contained in this Result."

**ara::core::Result::operator\*** d

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* T && operator\* () &&;

*Description:* Access the contained value.

*Kind:* function

*Symbol:* operator\*()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* Value()

*Exception Safety:* not exception safe

d

*Exception Safety:* not exception safe

**ara::core::Result::operator->** d

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Description:* Access the contained value.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Description:* Access the contained value.

*Syntax:* const T & Value () const &;

*Syntax:* const T \* operator-> () const;

*Return value:* const T \* a pointer to the contained value

message is: "No value contained in this Result."

*Return value:* const T & a const reference to the contained value

message is: "No value contained in this Result."

*Kind:* function

*Symbol:* operator->()

*Exception Safety:* not exception safe

<span id="page-68-2"></span>**[SWS\_CORE\_00775]**{DRAFT} **Definition of API function ara::core::Result::Value**

<span id="page-68-0"></span>**[SWS\_CORE\_00756]**{DRAFT} **Definition of API function ara::core::Result::Value**

<span id="page-68-1"></span>**[SWS\_CORE\_00757]**{DRAFT} **Definition of API function ara::core::Result::Error** d

69 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain an error. The standardized log

d

d

*Kind:* function

*Symbol:* Value()

*Kind:* function

*Symbol:* Value()

*Kind:* function

*Symbol:* Error()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Description:* Access the contained value.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* T && Value () &&;

*Description:* Access the contained value.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Description:* Access the contained error.

*Exception Safety:* not exception safe

*Syntax:* const E & Error () const &;

*Exception Safety:* not exception safe

*Return value:* T & a reference to the contained value

message is: "No value contained in this Result."

*Return value:* T && an rvalue reference to the contained value

*Return value:* const E & a const reference to the contained error

message is: "No error contained in this Result."

message is: "No value contained in this Result."

*Syntax:* T & Value () &;

*Exception Safety:* not exception safe

<span id="page-69-3"></span>**[SWS\_CORE\_00776]**{DRAFT} **Definition of API function ara::core::Result::Error** d

<span id="page-69-0"></span>**[SWS\_CORE\_00758]**{DRAFT} **Definition of API function ara::core::Result::Error** d

It shall be treated as a [Violation](#page-23-4) if \*this does not contain an error. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain an error. The standardized log

*Return value:* E & a const reference to the contained error

message is: "No error contained in this Result."

*Return value:* E && an rvalue reference to the contained error

message is: "No error contained in this Result."

<span id="page-69-1"></span>**[SWS\_CORE\_00770] Definition of API function ara::core::Result::Ok** d

<span id="page-69-2"></span>**[SWS\_CORE\_00771] Definition of API function ara::core::Result::Ok** d

5

70 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* Optional< T > an Optional with the value, if present

*Kind:* function

*Symbol:* Error()

*Kind:* function

*Symbol:* Error()

*Kind:* function

*Symbol:* Ok()

*Kind:* function

*Symbol:* Ok()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Description:* Access the contained error.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* E && Error () &&;

*Description:* Access the contained error.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Exception Safety:* not exception safe

*Syntax:* [Optional<](#page-144-4) T > Ok () const &;

*Description:* Return the contained value as an Optional.

*Exception Safety:* not exception safe

*Syntax:* E & Error () &;

*Exception Safety:* not exception safe

4

*Return value:* Optional< T > an Optional with the value, if present

*Return value:* Optional< E > an Optional with the error, if present

*Return value:* Optional< E > an Optional with the error, if present

<span id="page-70-1"></span>**[SWS\_CORE\_00772] Definition of API function ara::core::Result::Err** d

<span id="page-70-2"></span>**[SWS\_CORE\_00773] Definition of API function ara::core::Result::Err** d

<span id="page-70-0"></span>**[SWS\_CORE\_00761] Definition of API function ara::core::Result::ValueOr** d

T ValueOr (U &&defaultValue) const &;

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

71 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

*Syntax:* [Optional<](#page-144-4) T > Ok () &&;

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* ValueOr(U &&defaultValue) *Syntax:* template <typename U>

*Exception Safety:* not exception safe

*Exception Safety:* not exception safe

*Syntax:* [Optional<](#page-144-4) E > Err () &&;

*Description:* Return the contained error as an Optional.

*Template param:* U the type of defaultValue

*Description:* Return the contained value or the given default value.

*Return value:* T the value

cast'd to T.

*Exception Safety:* not exception safe

*Syntax:* [Optional<](#page-144-4) E > Err () const &;

*Description:* Return the contained error as an Optional.

*Description:* Return the contained value as an Optional.

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* Err()

*Kind:* function

*Symbol:* Err()

*Kind:* function

<span id="page-71-0"></span>**[SWS\_CORE\_00762] Definition of API function ara::core::Result::ValueOr** d

T ValueOr (U &&defaultValue) &&;

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

<span id="page-71-1"></span>**[SWS\_CORE\_00763] Definition of API function ara::core::Result::ErrorOr** d

E ErrorOr (G &&defaultError) const &;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

<span id="page-71-2"></span>**[SWS\_CORE\_00764] Definition of API function ara::core::Result::ErrorOr** d

E ErrorOr (G &&defaultError) &&;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

5

72 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

*Template param:* U the type of defaultValue

*Description:* Return the contained value or the given default value.

*Template param:* G the type of defaultError

*Description:* Return the contained error or the given default error.

*Template param:* G the type of defaultError

*Return value:* E the error

*Return value:* E the error

cast'd to E.

*Return value:* T the value

cast'd to T.

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* ValueOr(U &&defaultValue) *Syntax:* template <typename U>

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* ErrorOr(G &&defaultError) *Syntax:* template <typename G>

*Exception Safety:* not exception safe

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* ErrorOr(G &&defaultError) *Syntax:* template <typename G>

*Exception Safety:* not exception safe

4

<span id="page-72-0"></span>**[SWS\_CORE\_00765] Definition of API function ara::core::Result::CheckError** d

*Return value:* bool true if \*this contains an error that is equivalent to the given error, false otherwise

<span id="page-72-1"></span>**[SWS\_CORE\_00766] Definition of API function ara::core::Result::ValueOrThrow**

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

This call compares the argument error, static\_cast'd to E, with the return value from Error().

<span id="page-72-3"></span>This function does not participate in overload resolution when the compiler toolchain does not

*Description:* Return the contained error or the given default error.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* ValueOrThrow()

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* ValueOrThrow()

d

d

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* CheckError(G &&error) *Syntax:* template <typename G>

*Exception Safety:* not exception safe

error is returned, static\_cast'd to E.

bool CheckError (G &&error) const;

*Template param:* G the type of the error argument error

*Syntax:* const T & ValueOrThrow () const &noexcept(false); *Return value:* const T & a const reference to the contained value

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Syntax:* T && ValueOrThrow () &&noexcept(false);

*Return value:* T && an rvalue reference to the contained value

*Exceptions:* <TYPE> the exception type associated with the contained error

<span id="page-72-2"></span>**[SWS\_CORE\_00769] Definition of API function ara::core::Result::ValueOrThrow**

5

73 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

4

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, it is returned. Otherwise, the specified callable is invoked and its return

value which is to be compatible to type T is returned from this function. The Callable is expected to be compatible to this interface: T f(const E&);

<span id="page-73-1"></span>**[SWS\_CORE\_00768] Definition of API function ara::core::Result::Bind** d

auto Bind (F &&f) const -> <see below>;

*Return value: <see below>* a new Result instance of the possibly transformed type

5

74 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Exceptions:* <TYPE> the exception type associated with the contained error

<span id="page-73-0"></span>**[SWS\_CORE\_00767] Definition of API function ara::core::Result::Resolve** d

*Description:* Return the contained value or throw an exception.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* Bind(F &&f)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4)

*Syntax:* template <typename F>

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result](#page-59-4) *Symbol:* Resolve(F &&f)

*Syntax:* template <typename F>

*Exception Safety:* not exception safe

*Parameters (in):* f the Callable *Return value:* T the value

support C++ exceptions.

T Resolve (F &&f) const; *Template param:* F the type of the Callable f

*Description:* Return the contained value or return the result of a function call.

4 *Description:* Apply the given Callable to the value of this instance, and return a new Result with the result of

• Result<XXX, E> f(const T&);

any type that is suitable for use by class Result.

argument F that does not return a Result type.

• XXX f(const T&);

<span id="page-74-0"></span>**8.1.4.1 Result<void, E> template specialization**

The Callable is expected to be compatible to one of these two interfaces:

meaning that the Callable either returns a Result<XXX> or a XXX directly, where XXX can be

The return type of this function is decltype(f(Value())) for a template argument F that returns a Result type, and it is Result<decltype(f(Value())), E> for a template

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

This section defines the interface of the ara::core::Result template specialization

This specialization omits these member functions that are defined in the generic tem-

In addition, a number of function overloads collapse to a single, no-argument one.

<span id="page-74-1"></span>**[SWS\_CORE\_00801] Definition of API class ara::core::Result< void, E >** d

<span id="page-74-2"></span>class Result< void, E > final {...};

75 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

the call.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

plate:

where the type T is "void".

• operator->

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* template <typename E>

*Template param:* typename E the type of error *Description:* Specialization of class Result for "void" values.

*Scope:* namespace ara::core *Symbol:* Result< void, E >

• Bind

<span id="page-75-0"></span>**[SWS\_CORE\_00811] Definition of API type ara::core::Result< void, E >::value\_**

<span id="page-75-1"></span>**[SWS\_CORE\_00812] Definition of API type ara::core::Result< void, E >::error\_**

<span id="page-75-2"></span>**[SWS\_CORE\_00821] Definition of API function ara::core::Result< void, E >::Re-**

<span id="page-75-3"></span>**[SWS\_CORE\_00823] Definition of API function ara::core::Result< void, E >::Re-**

76 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Type alias for the type T of values, always "void" for this specialization .

**type** d

**type** d

**sult** d

**sult** d

*Kind:* type alias

*Symbol:* value\_type

*Kind:* type alias

*Symbol:* error\_type

*Kind:* function

*Symbol:* Result()

*Exception Safety:* noexcept

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* using error\_type = E; *Description:* Type alias for the type E of errors .

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* Result () noexcept;

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* explicit Result (const E &e);

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as lvalue).

*Symbol:* Result(const E &e)

*Exception Safety:* not exception safe

*Description:* Construct a new Result with a "void" value.

*Syntax:* using value\_type = void;

<span id="page-76-0"></span>**[SWS\_CORE\_00824] Definition of API function ara::core::Result< void, E >::Re-**

<span id="page-76-1"></span>**[SWS\_CORE\_00825] Definition of API function ara::core::Result< void, E >::Re-**

<span id="page-76-2"></span>**[SWS\_CORE\_00826] Definition of API function ara::core::Result< void, E >::Re-**

*Syntax:* Result (Result &&other) noexcept(std::is\_nothrow\_move\_constructible< E

<span id="page-76-3"></span>**[SWS\_CORE\_00827]**{DRAFT} **Definition of API function ara::core::Result< void,**

5

77 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**sult** d

**sult** d

**sult** d

*Kind:* function

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

>::value); *Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Symbol:* Result(Result &&other)

*Exception Safety:* conditionally noexcept

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* Result(const Result &other)

*Exception Safety:* not exception safe

*Syntax:* Result (const Result &other); *Parameters (in):* other the other instance

*Description:* Copy-construct a new Result from another instance.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::~Result** d

*Kind:* function

*Symbol:* Result(E &&e)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* explicit Result (E &&e);

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

4

This destructor is trivial if std::is\_trivially\_destructible<E>::value is true.

<span id="page-77-0"></span>**[SWS\_CORE\_00831] Definition of API function ara::core::Result< void, E >::From**

<span id="page-77-1"></span>**[SWS\_CORE\_00834] Definition of API function ara::core::Result< void, E >::From**

<span id="page-77-2"></span>**[SWS\_CORE\_00835] Definition of API function ara::core::Result< void, E >::From**

5

78 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Symbol:* ~Result()

*Exception Safety:* noexcept *Description:* Destructor.

*Kind:* function

*Symbol:* FromValue()

*Exception Safety:* noexcept

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Symbol:* FromError(const E &e)

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* static [Result](#page-59-4) FromError (E &&e);

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Symbol:* FromError(E &&e)

**Error** d

**Error** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Value** d

*Syntax:* ~Result () noexcept;

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* static [Result](#page-59-4) FromValue () noexcept;

*Syntax:* static [Result](#page-59-4) FromError (const E &e);

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Description:* Build a new Result from the specified error (given as lvalue).

*Description:* Build a new Result with "void" as value.

*Return value:* Result a Result that contains a "void" value

4

<span id="page-78-0"></span>**[SWS\_CORE\_00836] Definition of API function ara::core::Result< void, E >::From**

static [Result](#page-59-4) FromError (Args &&... args);

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

• the first type of the expanded parameter pack is not E, and

<span id="page-78-1"></span>**[SWS\_CORE\_00841] Definition of API function ara::core::Result< void, E >::op-**

<span id="page-78-2"></span>**[SWS\_CORE\_00842] Definition of API function ara::core::Result< void, E >::op-**

5

79 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

This function shall not participate in overload resolution unless: std::is\_constructible<E,

• the first type of the expanded parameter pack is not a specialization of Result

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the parameter pack used for constructing the error

*Return value:* Result a Result that contains an error

Args&&...>::value is true, and

*Syntax:* [Result](#page-59-4) & operator= (const [Result](#page-59-4) &other);

*Return value:* Result & \*this, containing the contents of other

*Parameters (in):* other the other instance

*Description:* Copy-assign another Result to this instance.

*Description:* Build a new Result from the specified error (given as rvalue).

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* operator=(Result &&other)

**erator=** d

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* operator=(const Result &other)

*Exception Safety:* not exception safe

**erator=** d

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* FromError(Args &&... args)

*Exception Safety:* not exception safe

*Syntax:* template <typename... Args>

**Error** d

4 *Syntax:* [Result](#page-59-4) & operator= [\(Result](#page-59-4) &&other) noexcept(std::is\_nothrow\_move\_

<span id="page-79-0"></span>**[SWS\_CORE\_00843] Definition of API function ara::core::Result< void, E >::Em-**

void EmplaceValue (Args &&... args) noexcept;

<span id="page-79-1"></span>**[SWS\_CORE\_00844] Definition of API function ara::core::Result< void, E >::Em-**

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

80 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

>::value); *Parameters (in):* other the other instance

*Description:* Move-assign another Result to this instance.

*Exception Safety:* conditionally noexcept

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* EmplaceValue(Args &&... args) *Syntax:* template <typename... Args>

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* EmplaceError(Args &&... args) *Syntax:* template <typename... Args>

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**placeError** d

**placeValue** d

*Return value:* Result & \*this, containing the contents of other

constructible< E >::value &&std::is\_nothrow\_move\_assignable< E

<span id="page-80-0"></span>**[SWS\_CORE\_00845] Definition of API function ara::core::Result< void, E >::Swap**

*Syntax:* void Swap [\(Result](#page-59-4) &other) noexcept(std::is\_nothrow\_move\_constructible<

<span id="page-80-1"></span>**[SWS\_CORE\_00851] Definition of API function ara::core::Result< void, E >::Has**

<span id="page-80-2"></span>**[SWS\_CORE\_00852] Definition of API function ara::core::Result< void, E >::op-**

81 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

E >::value &&std::is\_nothrow\_move\_assignable< E >::value);

d

*Kind:* function

*Return value:* None

*Kind:* function

*Symbol:* HasValue()

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Symbol:* operator bool()

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Description:* Check whether \*this contains a value.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**erator bool** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Value** d

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

*Symbol:* Swap(Result &other)

*Exception Safety:* conditionally noexcept

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* bool HasValue () const noexcept;

*Syntax:* explicit operator bool () const noexcept;

*Return value:* bool true if \*this contains a value, false otherwise

*Description:* Check whether \*this contains a value.

*Return value:* bool true if \*this contains a value, false otherwise

<span id="page-81-0"></span>**[SWS\_CORE\_00853] Definition of API function ara::core::Result< void, E >::op-**

<span id="page-81-1"></span>**[SWS\_CORE\_00855] Definition of API function ara::core::Result< void, E >::Value**

<span id="page-81-2"></span>**[SWS\_CORE\_00857] Definition of API function ara::core::Result< void, E >::Error**

82 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

message is: "No value contained in this Result."

*Description:* This function only exists for helping with generic programming.

message is: "No value contained in this Result."

*Return value:* const E & a const reference to the contained error

message is: "No error contained in this Result."

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain a value. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain an error. The standardized log

**erator\*** d

*Kind:* function

*Symbol:* operator\*()

*Exception Safety:* not exception safe

*Return value:* None

*Kind:* function

*Symbol:* Value()

*Return value:* None

*Kind:* function

*Symbol:* Error()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

d

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* void operator\* () const;

*Description:* Access the contained value.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* void Value () const;

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Description:* Access the contained error.

*Exception Safety:* not exception safe

*Syntax:* const E & Error () const &;

*Exception Safety:* not exception safe

<span id="page-82-2"></span>**[SWS\_CORE\_00876]**{DRAFT} **Definition of API function ara::core::Result< void,**

<span id="page-82-0"></span>**[SWS\_CORE\_00858] Definition of API function ara::core::Result< void, E >::Error**

<span id="page-82-1"></span>**[SWS\_CORE\_00868] Definition of API function ara::core::Result< void, E >::Err** d

83 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if \*this does not contain an error. The standardized log

It shall be treated as a [Violation](#page-23-4) if \*this does not contain an error. The standardized log

*Return value:* E & a const reference to the contained error

message is: "No error contained in this Result."

*Return value:* E && an rvalue reference to the contained error

message is: "No error contained in this Result."

**E >::Error** d

*Kind:* function

*Symbol:* Error()

*Kind:* function

*Symbol:* Error()

*Kind:* function

*Symbol:* Err()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Description:* Access the contained error.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* E && Error () &&;

*Description:* Access the contained error.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Exception Safety:* not exception safe

*Syntax:* [Optional<](#page-144-4) E > Err () const &;

*Description:* Return the contained error as an Optional.

*Return value:* Optional< E > an Optional with the error, if present

*Exception Safety:* not exception safe

*Syntax:* E & Error () &;

*Exception Safety:* not exception safe

<span id="page-83-2"></span>**[SWS\_CORE\_00869] Definition of API function ara::core::Result< void, E >::Err** d

<span id="page-83-0"></span>**[SWS\_CORE\_00861] Definition of API function ara::core::Result< void, E >::Value**

void ValueOr (U &&defaultValue) const;

This function only exists for helping with generic programming.

<span id="page-83-1"></span>**[SWS\_CORE\_00863] Definition of API function ara::core::Result< void, E >::Error**

84 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

E ErrorOr (G &&defaultError) const &;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

*Kind:* function

*Symbol:* Err()

*Kind:* function

*Return value:* None

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* ErrorOr(G &&defaultError) *Syntax:* template <typename G>

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Or** d

*Exception Safety:* not exception safe *Description:* Do nothing.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* ValueOr(U &&defaultValue) *Syntax:* template <typename U>

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Or** d

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Exception Safety:* not exception safe

*Syntax:* [Optional<](#page-144-4) E > Err () &&;

*Description:* Return the contained error as an Optional.

*Template param:* U the type of defaultValue

*Template param:* G the type of defaultError

*Description:* Return the contained error or the given default error.

*Return value:* E the error

cast'd to E.

*Return value:* Optional< E > an Optional with the error, if present

<span id="page-84-0"></span>**[SWS\_CORE\_00864] Definition of API function ara::core::Result< void, E >::Error**

<span id="page-84-1"></span>**[SWS\_CORE\_00865] Definition of API function ara::core::Result< void, E**

*Return value:* bool true if \*this contains an error that is equivalent to the given error, false otherwise

<span id="page-84-2"></span>**[SWS\_CORE\_00866] Definition of API function ara::core::Result< void, E >::Value**

*Exceptions:* <TYPE> the exception type associated with the contained error

5

85 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

This call compares the argument error, static\_cast'd to E, with the return value from Error().

E ErrorOr (G &&defaultError) &&;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

bool CheckError (G &&error) const;

*Template param:* G the type of the error argument error

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

*Syntax:* void ValueOrThrow () const noexcept(false);

*Template param:* G the type of defaultError

*Description:* Return the contained error or the given default error.

error is returned, static\_cast'd to E.

*Return value:* E the error

**Or** d

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2) *Symbol:* ErrorOr(G &&defaultError) *Syntax:* template <typename G>

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**>::CheckError** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

*Symbol:* ValueOrThrow()

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

**OrThrow** d

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Symbol:* CheckError(G &&error) *Syntax:* template <typename G>

*Exception Safety:* not exception safe

4

<span id="page-85-0"></span>**[SWS\_CORE\_00867] Definition of API function ara::core::Result< void, E >::Re-**

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, this function does nothing. Otherwise, the specified callable is invoked.

The Callable is expected to be compatible to this interface: void f(const E&);

This function only exists for helping with generic programming.

<span id="page-85-1"></span>**[SWS\_CORE\_00870] Definition of API function ara::core::Result< void, E >::Bind**

auto Bind (F &&f) const -> <see below>;

*Return value: <see below>* a new Result instance of the possibly transformed type

5

86 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Return the contained value or throw an exception.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

*Kind:* function

*Symbol:* Bind(F &&f)

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

*Symbol:* Resolve(F &&f)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* template <typename F>

*Description:* Do nothing or call a function.

*Header file:* #include "ara/core/result.h" *Scope:* [class ara::core::Result< void, E >](#page-74-2)

*Syntax:* template <typename F>

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

**solve** d

support C++ exceptions.

void Resolve (F &&f) const;

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

4

The Callable is expected to be compatible to one of these two interfaces:

meaning that the Callable either returns a Result<XXX, E> or a XXX directly, where XXX can be

The return type of this function is decltype(f()) for a template argument F that returns a Result type, and it is Result<decltype(f()), E> for a template argument F that does not

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

bool operator== (const [Result<](#page-59-4) T, E > &lhs, const [Result<](#page-59-4) T, E >

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

bool operator!= (const [Result<](#page-59-4) T, E > &lhs, const [Result<](#page-59-4) T, E >

rhs the right hand side of the comparison *Return value:* bool true if the two instances compare unequal, false otherwise

5

87 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

rhs the right hand side of the comparison

*Return value:* bool true if the two instances compare equal, false otherwise

<span id="page-86-2"></span>**[SWS\_CORE\_00781] Definition of API function ara::core::operator!=** d

*Symbol:* operator!=(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Description:* Call the given Callable, and return a new Result with the result of the call.

any type that is suitable for use by class Result.

<span id="page-86-1"></span>**[SWS\_CORE\_00780] Definition of API function ara::core::operator==** d

*Symbol:* operator==(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Syntax:* template <typename T, typename E>

*Description:* Compare two Result instances for equality.

*Syntax:* template <typename T, typename E>

&rhs);

&rhs);

• Result<XXX, E> f();

• XXX f();

return a Result type.

<span id="page-86-0"></span>**8.1.4.2 Non-member function overloads**

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

4

<span id="page-87-0"></span>**[SWS\_CORE\_00782] Definition of API function ara::core::operator==** d

rhs the value to compare with

<span id="page-87-1"></span>**[SWS\_CORE\_00783] Definition of API function ara::core::operator==** d

rhs the Result instance

<span id="page-87-2"></span>**[SWS\_CORE\_00784] Definition of API function ara::core::operator!=** d

*Return value:* bool true if the Result's value compares equal to the lhs value, false otherwise

Result contains a value of the same type, and the values compare equal.

5

88 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* bool true if the Result's value compares equal to the rhs value, false otherwise

Result contains a value of the same type, and the values compare equal.

bool operator== (const T &lhs, const [Result<](#page-59-4) T, E > &rhs);

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

bool operator== (const [Result<](#page-59-4) T, E > &lhs, const T &rhs);

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Description:* Compare two Result instances for inequality.

*Symbol:* operator==(const Result< T, E > &lhs, const T &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Description:* Compare a Result instance for equality to a value.

*Symbol:* operator==(const T &lhs, const Result< T, E > &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the value to compare with

*Description:* Compare a Result instance for equality to a value.

4

*Return value:* bool true if the Result's value compares unequal to the rhs value, false otherwise

Result contains a value of the same type, and the values compare equal.

bool operator!= (const T &lhs, const [Result<](#page-59-4) T, E > &rhs);

*Return value:* bool true if the Result's value compares unequal to the lhs value, false otherwise

Result contains a value of the same type, and the values compare equal.

bool operator== (const [Result<](#page-59-4) T, E > &lhs, const E &rhs);

Result contains an error of the same type, and the errors compare equal.

89 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

rhs the value to compare with

<span id="page-88-0"></span>**[SWS\_CORE\_00785] Definition of API function ara::core::operator!=** d

rhs the Result instance

<span id="page-88-1"></span>**[SWS\_CORE\_00786] Definition of API function ara::core::operator==** d

rhs the error to compare with *Return value:* bool true if the Result's error compares equal to the rhs error, false otherwise

bool operator!= (const [Result<](#page-59-4) T, E > &lhs, const T &rhs);

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

*Symbol:* operator!=(const Result< T, E > &lhs, const T &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Description:* Compare a Result instance for inequality to a value.

*Symbol:* operator!=(const T &lhs, const Result< T, E > &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the value to compare with

*Description:* Compare a Result instance for inequality to a value.

*Symbol:* operator==(const Result< T, E > &lhs, const E &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Description:* Compare a Result instance for equality to an error.

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

<span id="page-89-0"></span>**[SWS\_CORE\_00787] Definition of API function ara::core::operator==** d

rhs the Result instance

<span id="page-89-1"></span>**[SWS\_CORE\_00788] Definition of API function ara::core::operator!=** d

rhs the error to compare with

<span id="page-89-2"></span>**[SWS\_CORE\_00789] Definition of API function ara::core::operator!=** d

rhs the Result instance

*Return value:* bool true if the Result's error compares unequal to the lhs error, false otherwise

5

90 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* bool true if the Result's error compares unequal to the rhs error, false otherwise

Result contains an error of the same type, and the errors compare equal.

bool operator!= (const E &lhs, const [Result<](#page-59-4) T, E > &rhs);

*Return value:* bool true if the Result's error compares equal to the lhs error, false otherwise

bool operator== (const E &lhs, const [Result<](#page-59-4) T, E > &rhs);

Result contains an error of the same type, and the errors compare equal.

bool operator!= (const [Result<](#page-59-4) T, E > &lhs, const E &rhs);

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Kind:* function

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Symbol:* operator==(const E &lhs, const Result< T, E > &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the error to compare with

*Description:* Compare a Result instance for equality to an error.

*Symbol:* operator!=(const Result< T, E > &lhs, const E &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Description:* Compare a Result instance for inequality to an error.

*Symbol:* operator!=(const E &lhs, const Result< T, E > &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the error to compare with

4

Result contains an error of the same type, and the errors compare equal.

void swap [\(Result<](#page-59-4) T, E > &lhs, [Result<](#page-59-4) T, E > &rhs)

This section describes the ara::core::CoreErrorDomain type that derives from ara::core::ErrorDomain and contains the errors that can originate from within the

<span id="page-90-4"></span>kInvalidArgument= 22 an invalid argument was passed to a function

5

91 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

given string is not a valid model element shortname

missing or invalid path to model element

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

*Description:* Compare a Result instance for inequality to an error.

*Symbol:* swap(Result< T, E > &lhs, Result< T, E > &rhs) *Syntax:* template <typename T, typename E>

*Parameters (in):* lhs one instance

*Description:* Swap the contents of the two given arguments.

<span id="page-90-2"></span>**[SWS\_CORE\_00796] Definition of API function ara::core::swap** d

noexcept(noexcept(lhs.Swap(rhs)));

rhs another instance

<span id="page-90-3"></span>**[SWS\_CORE\_05200] Definition of API enum ara::core::CoreErrc** d

*Syntax:* enum class CoreErrc : ErrorDomain::CodeType {...};

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

<span id="page-90-0"></span>**8.1.5 Core Error Domain**

CORE Functional Cluster.

<span id="page-90-1"></span>**8.1.5.1 CORE error codes**

*Kind:* enumeration

*Symbol:* CoreErrc

*Values:*

*Header file:* #include "ara/core/core\_error\_domain.h"

kInvalidMetaModel Shortname= 137

kInvalidMetaModelPath=

*Forwarding header file:* #include "ara/core/core\_fwd.h"

138

*Scope:* namespace ara::core

*Underlying type:* ErrorDomain::CodeType

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/result.h" *Scope:* namespace ara::core

*Exception Safety:* conditionally noexcept

4

<span id="page-91-3"></span>**[SWS\_CORE\_05212] Definition of API function ara::core::CoreException::Core**

*Description:* An enumeration that defines all errors of the CORE Functional Cluster.

<span id="page-91-2"></span>**[SWS\_CORE\_05211] Definition of API class ara::core::CoreException** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

*Kind:* class

<span id="page-91-1"></span>**8.1.5.3 CoreErrorDomain type**

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Exception** d

<span id="page-91-0"></span>**8.1.5.2 CoreException type**

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Exception type thrown for CORE errors.

*Header file:* #include "ara/core/core\_error\_domain.h"

*Parameters (in):* err the ErrorCode

*Header file:* #include "ara/core/core\_error\_domain.h"

*Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core *Symbol:* CoreErrorDomain *Base class:* ErrorDomain

*Description:* Construct a new CoreException from an ErrorCode.

*Scope:* [class ara::core::CoreException](#page-91-6) *Symbol:* CoreException(ErrorCode err)

*Syntax:* class CoreException : public Exception {...};

*Syntax:* explicit CoreException [\(ErrorCode](#page-53-4) err) noexcept;

<span id="page-91-4"></span>**[SWS\_CORE\_05221] Definition of API class ara::core::CoreErrorDomain** d

*Syntax:* class CoreErrorDomain final : public ErrorDomain {...};

<span id="page-91-5"></span>5

92 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Forwarding header file:* #include "ara/core/core\_fwd.h"

<span id="page-91-6"></span>*Scope:* namespace ara::core *Symbol:* CoreException *Base class:* Exception

*Kind:* class

4

<span id="page-92-0"></span>**[SWS\_CORE\_05231] Definition of API type ara::core::CoreErrorDomain::Errc** d

<span id="page-92-1"></span>**[SWS\_CORE\_05232] Definition of API type ara::core::CoreErrorDo-**

<span id="page-92-2"></span>**[SWS\_CORE\_05241] Definition of API function ara::core::CoreErrorDo-**

<span id="page-92-3"></span>**[SWS\_CORE\_05242] Definition of API function ara::core::CoreErrorDo-**

5

93 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* An error domain for errors originating from the CORE Functional Cluster .

*Unique ID:* 0x8000'0000'0000'0014

*Header file:* #include "ara/core/core\_error\_domain.h" *Scope:* [class ara::core::CoreErrorDomain](#page-91-5)

*Description:* Alias for the error code value enumeration.

*Header file:* #include "ara/core/core\_error\_domain.h" *Scope:* [class ara::core::CoreErrorDomain](#page-91-5)

*Syntax:* using Exception = CoreException;

*Header file:* #include "ara/core/core\_error\_domain.h" *Scope:* [class ara::core::CoreErrorDomain](#page-91-5)

*Header file:* #include "ara/core/core\_error\_domain.h" *Scope:* [class ara::core::CoreErrorDomain](#page-91-5)

*Syntax:* constexpr CoreErrorDomain () noexcept;

*Description:* Alias for the exception base class.

*Syntax:* using Errc = CoreErrc;

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::Exception** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::Name** d

*Kind:* type alias

*Symbol:* Exception

**main::CoreErrorDomain** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* Name()

*Symbol:* CoreErrorDomain()

*Description:* Default constructor.

*Kind:* type alias

*Symbol:* Errc

4

<span id="page-93-1"></span>**[SWS\_CORE\_05243] Definition of API function ara::core::CoreErrorDo-**

*Syntax:* const char \* Message [\(ErrorDomain::CodeType](#page-48-7) errorCode) const noexcept

<span id="page-93-2"></span>**[SWS\_CORE\_05244] Definition of API function ara::core::CoreErrorDo-**

<span id="page-93-3"></span>**[SWS\_CORE\_05280] Definition of API function ara::core::GetCoreErrorDomain** d

5

94 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* const char \* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Return value:* const char \* "Core"

*Header file:* #include "ara/core/core\_error\_domain.h" *Scope:* [class ara::core::CoreErrorDomain](#page-91-5)

override; *Parameters (in):* errorCode the error code value

*Header file:* #include "ara/core/core\_error\_domain.h" *Scope:* [class ara::core::CoreErrorDomain](#page-91-5)

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode instance

<span id="page-93-0"></span>**8.1.5.4 GetCoreErrorDomain accessor function**

*Header file:* #include "ara/core/core\_error\_domain.h"

*Syntax:* void ThrowAsException (const [ErrorCode](#page-53-4) &errorCode) const

*Exceptions:* [CoreException](#page-91-6) an exception containing the given [ErrorCode](#page-53-4)

noexcept(false) override;

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Symbol:* Message(ErrorDomain::CodeType errorCode)

*Return value:* const char \* the text message, never nullptr

*Description:* Translate an error code value into a text message.

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

**main::ThrowAsException** d

*Kind:* function

*Return value:* None

*Kind:* function

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::Message** d

4

*Syntax:* constexpr const [ErrorDomain](#page-48-6) & GetCoreErrorDomain () noexcept;

<span id="page-94-2"></span>**[SWS\_CORE\_05290] Definition of API function ara::core::MakeErrorCode** d

*Syntax:* constexpr [ErrorCode](#page-53-4) MakeErrorCode [\(CoreErrc](#page-90-4) code, [ErrorDomain::Support](#page-49-4)

data optional vendor-specific error data

This section describes the Future and Promise class templates used in ara::core

Whenever there is a mention of a standard C++14 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[4\]](#page-11-5). Whenever there is a mention of an experimental C++ item such as std::

Futures are technically referred to as "asynchronous return objects", and Promises are referred to as "asynchronous providers". Their interaction is made possible by a shared state. The [shared state](#page-94-3) concept is described in [\[4\]](#page-11-5), section 30.6.4. The description also applies to the [shared state](#page-94-3) behind ara::core::Future and

<span id="page-94-3"></span>• The text *", as used by async when policy is* launch::deferred*"* is removed

95 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

experimental::future::is\_ready, the implied source material is [\[11\]](#page-11-12).

This function is used internally by constructors of ErrorCode. It is usually not used directly by

*Symbol:* GetCoreErrorDomain()

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Return value:* const ErrorDomain & the CoreErrorDomain

*Description:* Return a reference to the global CoreErrorDomain.

*Header file:* #include "ara/core/core\_error\_domain.h"

<span id="page-94-0"></span>**8.1.5.5 MakeErrorCode overload for CoreErrorDomain**

*Symbol:* MakeErrorCode(CoreErrc code, ErrorDomain::SupportDataType data)

*Parameters (in):* code the CoreErrorDomain-specific error code value

[DataType](#page-49-4) data) noexcept;

to provide and retrieve the results of asynchronous method calls.

ara::core::Promise, with the following changes:

from paragraph 2.

*Return value:* ErrorCode a new ErrorCode instance

*Description:* Create a new ErrorCode within CoreErrorDomain.

users.

<span id="page-94-1"></span>**8.1.6 Future and Promise data types**

• Paragraph 10, referring to *"*promise::set\_value\_at\_thread\_exit*"*, is re-

• In paragraph 7 "stores an exception object of type future\_error with an error condition of broken\_promise within its [shared state](#page-94-3); and then" is replaced with "If the type of error E = ErrorCode the provider stores the ErrorCode broken\_promise defined in [\[SWS\\_CORE\\_00400\]](#page-95-2) in its [shared state](#page-94-3); Otherwise the behavior is implementation-defined. The provider should store an implementation-defined error that corresponds to broken\_promise in its [shared](#page-94-3)

Class ara::core::Future and ara::core::Promise are closely modeled on std::future and std::promise. Consequently, the behavior of ara::core:: Future and ara::core::Promise is expected to be same as that of std::future and std::promise from [\[4,](#page-11-5) the C++14 standard] and the corresponding std::experimental:: classes from [\[11\]](#page-11-12), except for the deviations from the std::

• Each mention of "exception" is replaced with "error"

classes that result from the integration with ara::core::Result.

<span id="page-95-2"></span>**[SWS\_CORE\_00400] Definition of API enum ara::core::future\_errc** d

*Values:* broken\_promise= 101 the asynchronous task abandoned its [shared state](#page-94-3)

*Description:* Specifies the errors that can occur upon calling [Future::get](#page-102-3) or [Future::GetResult.](#page-102-2)

<span id="page-95-3"></span>**[SWS\_CORE\_00411] Definition of API class ara::core::FutureException** d

5

96 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[state](#page-94-3)

<span id="page-95-4"></span>no\_state= 104 attempt to access Promise or Future without an associated [shared](#page-94-3)

*Syntax:* enum class future\_errc : std::int32\_t {...};

moved.

[state](#page-94-3); and then"

<span id="page-95-0"></span>**8.1.6.1 future\_errc enumeration**

*Header file:* #include "ara/core/future\_error\_domain.h"

*Header file:* #include "ara/core/future\_error\_domain.h"

*Forwarding header file:* #include "ara/core/core\_fwd.h"

*Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

<span id="page-95-1"></span>**8.1.6.2 FutureException type**

*Kind:* class

*Kind:* enumeration

*Symbol:* future\_errc *Underlying type:* std::int32\_t

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-96-5"></span>4

<span id="page-96-1"></span>**[SWS\_CORE\_00412] Definition of API function ara::core::FutureExcep-**

<span id="page-96-2"></span>**[SWS\_CORE\_00421] Definition of API class ara::core::FutureErrorDomain** d

*Syntax:* class FutureErrorDomain final : public ErrorDomain {...};

<span id="page-96-3"></span>**[SWS\_CORE\_00431] Definition of API type ara::core::FutureErrorDomain::Errc** d

97 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Error domain for errors originating from classes Future and Promise.

*Syntax:* class FutureException : public Exception {...};

*Syntax:* explicit FutureException [\(ErrorCode](#page-53-4) err) noexcept;

*Description:* Exception type thrown by Future and Promise classes.

*Header file:* #include "ara/core/future\_error\_domain.h"

*Parameters (in):* err the ErrorCode

*Header file:* #include "ara/core/future\_error\_domain.h"

*Header file:* #include "ara/core/future\_error\_domain.h" *Scope:* [class ara::core::FutureErrorDomain](#page-96-4)

*Description:* Alias for the error code value enumeration.

*Syntax:* using Errc = future\_errc;

*Forwarding header file:* #include "ara/core/core\_fwd.h"

<span id="page-96-4"></span>*Scope:* namespace ara::core *Symbol:* FutureErrorDomain *Base class:* ErrorDomain

*Unique ID:* 0x8000'0000'0000'0013

*Description:* Construct a new FutureException from an ErrorCode.

*Scope:* [class ara::core::FutureException](#page-96-5) *Symbol:* FutureException(ErrorCode err)

*Scope:* namespace ara::core *Symbol:* FutureException *Base class:* Exception

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**tion::FutureException** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* class

<span id="page-96-0"></span>**8.1.6.3 FutureErrorDomain type**

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* type alias

*Symbol:* Errc

<span id="page-97-0"></span>**[SWS\_CORE\_00432] Definition of API type ara::core::FutureErrorDo-**

<span id="page-97-1"></span>**[SWS\_CORE\_00441] Definition of API function ara::core::FutureErrorDo-**

<span id="page-97-2"></span>**[SWS\_CORE\_00442] Definition of API function ara::core::FutureErrorDo-**

<span id="page-97-3"></span>**[SWS\_CORE\_00443] Definition of API function ara::core::FutureErrorDo-**

*Syntax:* const char \* Message [\(ErrorDomain::CodeType](#page-48-7) errorCode) const noexcept

5

98 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**main::Exception** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::Name** d

*Kind:* type alias

*Symbol:* Exception

**main::FutureErrorDomain** d

*Symbol:* FutureErrorDomain()

*Description:* Default constructor.

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* Name()

*Exception Safety:* noexcept

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**main::Message** d

*Header file:* #include "ara/core/future\_error\_domain.h" *Scope:* [class ara::core::FutureErrorDomain](#page-96-4)

*Syntax:* using Exception = FutureException;

*Header file:* #include "ara/core/future\_error\_domain.h" *Scope:* [class ara::core::FutureErrorDomain](#page-96-4)

*Header file:* #include "ara/core/future\_error\_domain.h" *Scope:* [class ara::core::FutureErrorDomain](#page-96-4)

*Return value:* const char \* "Future"

*Header file:* #include "ara/core/future\_error\_domain.h" *Scope:* [class ara::core::FutureErrorDomain](#page-96-4)

override; *Parameters (in):* errorCode the error code value

*Symbol:* Message(ErrorDomain::CodeType errorCode)

*Syntax:* const char \* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Syntax:* constexpr FutureErrorDomain () noexcept;

*Description:* Alias for the exception base class.

4

<span id="page-98-1"></span>**[SWS\_CORE\_00444] Definition of API function ara::core::FutureErrorDo-**

<span id="page-98-2"></span>**[SWS\_CORE\_00480] Definition of API function ara::core::GetFutureErrorDomain**

99 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* constexpr const [ErrorDomain](#page-48-6) & GetFutureErrorDomain () noexcept;

*Return value:* const ErrorDomain & reference to the FutureErrorDomain instance

*Description:* Obtain the reference to the single global FutureErrorDomain instance.

*Return value:* const char \* the text message, never nullptr

*Description:* Translate an error code value into a text message.

*Header file:* #include "ara/core/future\_error\_domain.h" *Scope:* [class ara::core::FutureErrorDomain](#page-96-4)

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode instance

<span id="page-98-0"></span>**8.1.6.4 FutureErrorDomain accessor function**

*Header file:* #include "ara/core/future\_error\_domain.h"

*Syntax:* void ThrowAsException (const [ErrorCode](#page-53-4) &errorCode) const

*Exceptions:* [FutureException](#page-96-5) an exception containing the given [ErrorCode](#page-53-4)

noexcept(false) override;

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Exception Safety:* noexcept

**main::ThrowAsException** d

*Kind:* function

*Return value:* None

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-98-3"></span>*Scope:* namespace ara::core *Symbol:* GetFutureErrorDomain()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-99-0"></span>**8.1.6.5 MakeErrorCode overload for FutureErrorDomain**

*Symbol:* MakeErrorCode(future\_errc code, ErrorDomain::SupportDataType data) *Syntax:* constexpr [ErrorCode](#page-53-4) MakeErrorCode [\(future\\_errc](#page-95-4) code, [Error](#page-49-4) [Domain::SupportDataType](#page-49-4) data) noexcept;

*Description:* Create a new ErrorCode for FutureErrorDomain with the given support data type.

*Parameters (in):* code an enumeration value from future\_errc

*Syntax:* enum class future\_status : std::uint8\_t {...}; *Values:* ready the [shared state](#page-94-3) is ready

*Description:* Specifies the state of a Future as returned by wait\_for() and wait\_until().

to std::future\_status::deferred is available here.

*Return value:* ErrorCode the new ErrorCode instance

*Header file:* #include "ara/core/future\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

*Kind:* enumeration

*Symbol:* future\_status *Underlying type:* std::uint8\_t

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Scope:* namespace ara::core

<span id="page-99-1"></span>**8.1.6.6 future\_status enumeration**

*Header file:* #include "ara/core/future.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

<span id="page-99-3"></span>**[SWS\_CORE\_00490] Definition of API function ara::core::MakeErrorCode** d

data a vendor-defined supplementary value

<span id="page-99-2"></span>**[SWS\_CORE\_00361]**{DRAFT} **Definition of API enum ara::core::future\_status** d

<span id="page-99-4"></span>timeout the [shared state](#page-94-3) did not become ready before the specified

These definitions are equivalent to the ones from std::future\_status. However, no item equivalent

timeout has passed

The numerical values of the enum items are implementation-defined.

100 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-100-0"></span>**8.1.6.7 Future data type**

*Kind:* class

*Symbol:* Future

*Kind:* function

*Symbol:* Future()

*Exception Safety:* noexcept

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5) *Symbol:* Future(const Future &)

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Syntax:* Future (const Future &)=delete; *Description:* Copy constructor shall be disabled.

*Description:* Default constructor.

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Syntax:* Future () noexcept=default;

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

d

d

*Header file:* #include "ara/core/future.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

<span id="page-100-1"></span>**[SWS\_CORE\_00321]**{DRAFT} **Definition of API class ara::core::Future** d

*Syntax:* template <typename T, typename E = ErrorCode> class Future final {...};

<span id="page-100-5"></span>typename E = ErrorCode the type of errors

*Description:* Provides ara::core specific Future operations to collect the results of an asynchronous call.

<span id="page-100-2"></span>**[SWS\_CORE\_00322]**{DRAFT} **Definition of API function ara::core::Future::Future**

This function shall behave the same as the corresponding std::future function.

<span id="page-100-4"></span>**[SWS\_CORE\_00334]**{DRAFT} **Definition of API function ara::core::Future::Future**

<span id="page-100-3"></span>**[SWS\_CORE\_00323]**{DRAFT} **Definition of API function ara::core::Future::Future**

5

101 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Template param:* typename T the type of values

4

<span id="page-101-1"></span>**[SWS\_CORE\_00333]**{DRAFT} **Definition of API function**

<span id="page-101-2"></span>**[SWS\_CORE\_00335]**{DRAFT} **Definition of API function**

<span id="page-101-0"></span>**[SWS\_CORE\_00325]**{DRAFT} **Definition of API function**

This function shall behave the same as the corresponding std::future function.

102 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

This function shall behave the same as the corresponding std::future function.

*Symbol:* Future(Future &&other)

*Exception Safety:* noexcept

**ara::core::Future::~Future** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Syntax:* ~Future () noexcept;

*Description:* Destructor for Future objects.

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5) *Symbol:* operator=(const Future &)

Abandons any [shared state](#page-94-3).

*Syntax:* [Future](#page-100-5) & operator= (const [Future](#page-100-5) &)=delete;

*Syntax:* [Future](#page-100-5) & operator= [\(Future](#page-100-5) &&other) noexcept;

*Parameters (in):* other the other instance

*Description:* Copy assignment operator shall be disabled.

*Kind:* function

*Symbol:* ~Future()

*Exception Safety:* noexcept

**ara::core::Future::operator=** d

**ara::core::Future::operator=** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5) *Symbol:* operator=(Future &&other)

*Return value:* Future & \*this

*Description:* Move assign from another instance.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Syntax:* Future (Future &&other) noexcept; *Parameters (in):* other the other instance

*Description:* Move construct from another instance.

<span id="page-102-0"></span>**[SWS\_CORE\_00326]**{DRAFT} **Definition of API function ara::core::Future::get** d

Result or

This function shall behave the same as the corresponding std::future function.

<span id="page-102-1"></span>**[SWS\_CORE\_00336]**{DRAFT} **Definition of API function ara::core::Future::GetRe-**

*Return value:* Result< T, E > a Result with either a value or an error that has been put into the

Result or

log message is: "Calling GetResult() on an invalid Future is not allowed."

103 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-102-3"></span><TYPE> an exception of the type associated with the error that has been put

otherwise it is implementation-defined.

<span id="page-102-2"></span>corresponding Promise. This can be because either:

otherwise it is implementation-defined.

Similar to get(), this call blocks until the value or an error is available. However, this call will never

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-103-3) returns false). The standardized

• explicit setting of the Error via Promise::SetError / Promise::Set

• the Promise was broken, meaning the [shared state](#page-94-3) was abandoned by the corresponding Promise. Then if E=ErrorCode the error is broken\_promise as defined in [\[SWS\\_CORE\\_00400\]](#page-95-2),

FutureException in case the Future is invalid. The contained ErrorCode is no\_state

This function does not participate in overload resolution when the compiler toolchain does not

into the corresponding Promise. This can be because either: • explicit setting of the Error via Promise::SetError / Promise::Set

• the Promise was broken, meaning the [shared state](#page-94-3) was abandoned by the corresponding Promise. Then if E=ErrorCode the error is broken\_promise as defined in [\[SWS\\_CORE\\_00400\]](#page-95-2),

*Kind:* function

*Symbol:* get() *Syntax:* T get ();

*Description:* Get the value.

*Kind:* function

*Symbol:* GetResult()

*Exception Safety:* noexcept *Description:* Get the result.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**sult** d

*Exceptions:*

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Return value:* T value of type T

support C++ exceptions.

*Syntax:* [Result<](#page-59-4) T, E > GetResult () noexcept;

throw an exception.

<span id="page-103-0"></span>**[SWS\_CORE\_00327]**{DRAFT} **Definition of API function ara::core::Future::valid** d

<span id="page-103-3"></span>This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

log message is: "Calling wait() on an invalid Future is not allowed."

<span id="page-103-2"></span>**[SWS\_CORE\_00329]**{DRAFT} **Definition of API function ara::core::Future::wait\_**

*Return value:* future\_status status that indicates whether the timeout hit or if a value is available

This function shall behave the same as the corresponding std::future function.

log message is: "Calling wait\_for() on an invalid Future is not allowed."

104 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Syntax:* template <typename Rep, typename Period>

&timeoutDuration) const; *Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-103-3) returns false). The standardized

[future\\_status](#page-99-4) wait\_for (const std::chrono::duration< Rep, Period >

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-103-3) returns false). The standardized

<span id="page-103-1"></span>**[SWS\_CORE\_00328]**{DRAFT} **Definition of API function ara::core::Future::wait** d

*Kind:* function

*Symbol:* valid()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* wait()

*Return value:* None

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**for** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Syntax:* void wait () const;

*Description:* Wait for a value or an error to be available.

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Syntax:* bool valid () const noexcept;

*Return value:* bool true if the Future is usable, false otherwise

*Description:* Checks if the Future is valid, i.e. if it has a [shared state](#page-94-3).

<span id="page-104-0"></span>**[SWS\_CORE\_00330]**{DRAFT} **Definition of API function ara::core::Future::wait\_**

*Return value:* future\_status status that indicates whether the time was reached or if a value is available

[future\\_status](#page-99-4) wait\_until (const std::chrono::time\_point< Clock,

This function shall behave the same as the corresponding std::future function.

log message is: "Calling wait\_until() on an invalid Future is not allowed."

<span id="page-104-1"></span>**[SWS\_CORE\_00331]**{DRAFT} **Definition of API function ara::core::Future::then** d

auto then (F &&func) -> Future< <see below> >;

valid() == false on the original future object immediately after it returns.

log message is: "Calling then() on an invalid Future is not allowed."

5

105 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

The return type of then depends on the return type of func (aka continuation).

func may be called in the context of this call or in the context of Promise::set\_value() or

The Callable input argument "func" takes a Result<T,E> object as parameter. This will be the Result obtained via GetResult from the Future instance itself, on which .then() is being called.

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_t<std::decay\_

• If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

• If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-103-3) returns false). The standardized

The continuation shall not throw, except for the purpose of implementing a [Violation](#page-23-4). If the continuation throws this shall be treated as a [Violation](#page-23-4) with the message "The continuation 5

*Return value:* Future< *<see below>* > a new Future instance for the result of the continuation

The Result is passed to func as an rvalue expression.

This is known as implicit Future unwrapping.

This is known as implicit Result unwrapping.

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-103-3) returns false). The standardized

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

Duration > &deadline) const;

*Description:* Wait until the given time, or until a value or an error is available.

*Syntax:* template <typename Clock, typename Duration>

*Parameters (in):* deadline latest point in time to wait

**until** d

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5) *Symbol:* then(F &&func)

*Syntax:* template <typename F>

*Exception Safety:* not exception safe

*Parameters (in):* func a callable to register

t<F>(Result<T,E>)>).

• Otherwise it is Future<U,E>.

4

<span id="page-105-0"></span>**[SWS\_CORE\_00337]**{DRAFT} **Definition of API function ara::core::Future::then** d

ExecutorT the type of the executor argument

func is called in the context of the provided execution context executor. valid() == false on the original future object immediately after it returns.

The return type of then depends on the return type of func (aka continuation).

*Return value:* Future< *<see below>* > a new Future instance for the result of the continuation

The Result is passed to func as an rvalue expression.

This is known as implicit Future unwrapping.

This is known as implicit Result unwrapping.

[Violation](#page-23-4), they must not escape the continuation.

log message is: "Calling then() on an invalid Future is not allowed."

106 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Register a callable that gets called when the Future becomes ready.

[Violation](#page-23-4), they must not escape the continuation.

exception if available< "

with the error stored in it.

*Syntax:* template <typename F, typename ExecutorT>

*Template param:* F the type of the func argument

*Parameters (in):* func a callable to register

t<F>(Result<T,E>)>).

• Otherwise it is Future<U,E>.

exception if available< "

with the error stored in it.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Exception Safety:* not exception safe

*Symbol:* then(F &&func, ExecutorT &&executor)

4 given to Future::then threw an exception with the explanation: >explanatory string of the

Note: Users who need to propagate information from closures' exceptions should translate them to an error and return an [ara::core::Result](#page-59-4) or [ara::core::Future](#page-100-5) from the continuation

auto then (F &&func, ExecutorT &&executor) -> Future< <see below> >;

executor the execution context in which to execute the Callable func

The Callable input argument "func" takes a Result<T,E> object as parameter. This will be the Result obtained via GetResult from the Future instance itself, on which .then() is being called.

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_t<std::decay\_

• If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

• If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-103-3) returns false). The standardized

The continuation shall not throw, except for the purpose of implementing a [Violation](#page-23-4). If the continuation throws this shall be treated as a [Violation](#page-23-4) with the message "The continuation given to Future::then threw an exception with the explanation: >explanatory string of the

Note: Users who need to propagate information from closures' exceptions should translate them to an error and return an [ara::core::Result](#page-59-4) or [ara::core::Future](#page-100-5) from the continuation

Note: Exceptions can be used within the continuation, however if they do not realize a

Note: Exceptions can be used within the continuation, however if they do not realize a

<span id="page-106-1"></span>**[SWS\_CORE\_00332]**{DRAFT} **Definition of API function ara::core::Future::is\_**

*Return value:* bool true if the Future contains a value or an error, false otherwise

log message is: "Calling is\_ready() on an invalid Future is not allowed."

This section defines the interface of the ara::core::Future<T,E> template spe-

<span id="page-106-3"></span>**[SWS\_CORE\_06222] Definition of API function ara::core::Future< void, E >::Fu-**

This function shall behave the same as the corresponding std::future function.

107 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-106-2"></span>**[SWS\_CORE\_06221] Definition of API class ara::core::Future< void, E >** d

<span id="page-106-4"></span>class Future< void, E > final {...};

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block. It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-103-3) returns false). The standardized

**ready** d

*Kind:* function

*Symbol:* is\_ready()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

cialization where the type T is void.

*Header file:* #include "ara/core/future.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* template <typename E>

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Syntax:* Future () noexcept;

*Description:* Default constructor.

*Template param:* typename E the type of error *Description:* Specialization of class Future for "void" values.

*Scope:* namespace ara::core *Symbol:* Future< void, E >

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* Future()

*Exception Safety:* noexcept

**ture** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future](#page-100-5)

*Syntax:* bool is\_ready () const;

*Description:* Return whether the asynchronous operation has finished.

<span id="page-106-0"></span>**8.1.6.7.1 Future<void, E> template specialization**

<span id="page-107-2"></span>**[SWS\_CORE\_06234] Definition of API function ara::core::Future< void, E >::Fu-**

<span id="page-107-0"></span>**[SWS\_CORE\_06223] Definition of API function ara::core::Future< void, E >::Fu-**

This function shall behave the same as the corresponding std::future function.

<span id="page-107-1"></span>**[SWS\_CORE\_06233]**{DRAFT} **Definition of API function ara::core::Future< void,**

<span id="page-107-3"></span>**[SWS\_CORE\_06235] Definition of API function ara::core::Future< void, E >::op-**

5

108 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**ture** d

**ture** d

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* ~Future()

*Exception Safety:* noexcept

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Syntax:* ~Future () noexcept;

*Description:* Destructor for Future objects.

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4) *Symbol:* operator=(const Future &other)

Abandons any [shared state](#page-94-3).

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::~Future** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**erator=** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4) *Symbol:* Future(const Future &other)

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Symbol:* Future(Future &&other)

*Description:* Copy constructor shall be disabled.

*Syntax:* Future (const Future &other)=delete;

*Syntax:* Future (Future &&other) noexcept; *Parameters (in):* other the other instance

*Description:* Move construct from another instance.

4

<span id="page-108-0"></span>**[SWS\_CORE\_06225] Definition of API function ara::core::Future< void, E >::op-**

This function shall behave the same as the corresponding std::future function.

<TYPE> an exception of the type associated with the error that has been put

otherwise it is implementation-defined.

FutureException in case the Future is invalid. The contained ErrorCode is no\_state

This function does not participate in overload resolution when the compiler toolchain does not

into the corresponding Promise. This can be because either: • explicit setting of the Error via Promise::SetError / Promise::Set

• the Promise was broken, meaning the [shared state](#page-94-3) was abandoned by the corresponding Promise. Then if E=ErrorCode the error is broken\_promise as defined in [\[SWS\\_CORE\\_00400\]](#page-95-2),

<span id="page-108-1"></span>**[SWS\_CORE\_06226] Definition of API function ara::core::Future< void, E >::get**

Result or

This function shall behave the same as the corresponding std::future function.

109 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* [Future](#page-100-5) & operator= (const [Future](#page-100-5) &other)=delete;

*Syntax:* [Future](#page-100-5) & operator= [\(Future](#page-100-5) &&other) noexcept;

*Parameters (in):* other the other instance

*Description:* Copy assignment operator shall be disabled.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* get()

*Return value:* None

*Exceptions:*

*Syntax:* void get ();

*Description:* Get the value.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

support C++ exceptions.

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4) *Symbol:* operator=(Future &&other)

*Return value:* Future & \*this

*Description:* Move assign from another instance.

**erator=** d

corresponding Promise. This can be because either:

otherwise it is implementation-defined.

Similar to get(), this call blocks until the value or an error is available. However, this call will never

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-109-3) returns false). The standardized

• explicit setting of the Error via Promise::SetError / Promise::Set

• the Promise was broken, meaning the [shared state](#page-94-3) was abandoned by the corresponding Promise. Then if E=ErrorCode the error is broken\_promise as defined in [\[SWS\\_CORE\\_00400\]](#page-95-2),

<span id="page-109-2"></span>**[SWS\_CORE\_06236] Definition of API function ara::core::Future< void, E >::Get**

*Return value:* Result< void, E > a Result with either a value or an error that has been put into the

Result or

log message is: "Calling GetResult() on an invalid Future is not allowed."

<span id="page-109-0"></span>**[SWS\_CORE\_06227] Definition of API function ara::core::Future< void, E >::valid**

<span id="page-109-3"></span>This function shall behave the same as the corresponding std::future function.

<span id="page-109-1"></span>**[SWS\_CORE\_06228] Definition of API function ara::core::Future< void, E >::wait**

5

110 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Result** d

*Kind:* function

*Symbol:* GetResult()

*Exception Safety:* noexcept *Description:* Get the result.

*Kind:* function

*Symbol:* valid()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* wait()

*Return value:* None

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Syntax:* void wait () const;

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Syntax:* bool valid () const noexcept;

*Return value:* bool true if the Future is usable, false otherwise

*Description:* Checks if the Future is valid, i.e. if it has a [shared state](#page-94-3).

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Syntax:* [Result<](#page-59-4) void, E > GetResult () noexcept;

throw an exception.

4

log message is: "Calling wait() on an invalid Future is not allowed."

<span id="page-110-0"></span>**[SWS\_CORE\_06229] Definition of API function ara::core::Future< void, E >::wait\_**

*Return value:* future\_status status that indicates whether the timeout hit or if a value is available

This function shall behave the same as the corresponding std::future function.

[future\\_status](#page-99-4) wait\_until (const std::chrono::time\_point< Clock,

This function shall behave the same as the corresponding std::future function.

log message is: "Calling wait\_until() on an invalid Future is not allowed."

111 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-109-3) returns false). The standardized

log message is: "Calling wait\_for() on an invalid Future is not allowed."

<span id="page-110-1"></span>**[SWS\_CORE\_06230] Definition of API function ara::core::Future< void, E >::wait\_**

*Return value:* future\_status status that indicates whether the time was reached or if a value is available

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Syntax:* template <typename Rep, typename Period>

&timeoutDuration) const; *Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

Duration > &deadline) const;

*Description:* Wait until the given time, or until a value or an error is available.

*Syntax:* template <typename Clock, typename Duration>

*Parameters (in):* deadline latest point in time to wait

This function shall behave the same as the corresponding std::future function.

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-109-3) returns false). The standardized

[future\\_status](#page-99-4) wait\_for (const std::chrono::duration< Rep, Period >

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-109-3) returns false). The standardized

*Description:* Wait for a value or an error to be available.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Exception Safety:* not exception safe

**until** d

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Exception Safety:* not exception safe

**for** d

<span id="page-111-0"></span>**[SWS\_CORE\_06231]**{DRAFT} **Definition of API function ara::core::Future< void,**

auto then (F &&func) -> Future< <see below> >;

valid() == false on the original future object immediately after it returns.

log message is: "Calling then() on an invalid Future is not allowed."

<span id="page-111-1"></span>**[SWS\_CORE\_06237]**{DRAFT} **Definition of API function ara::core::Future< void,**

ExecutorT the type of the executor argument 5

112 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

The return type of then depends on the return type of func (aka continuation).

func may be called in the context of this call or in the context of Promise::set\_value() or

The Callable input argument "func" takes a Result<void,E> object as parameter. This will be the Result obtained via GetResult from the Future instance itself, on which .then() is being called.

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_t<std::decay\_

• If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

• If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-109-3) returns false). The standardized

The continuation shall not throw, except for the purpose of implementing a [Violation](#page-23-4). If the continuation throws this shall be treated as a [Violation](#page-23-4) with the message "The continuation given to Future::then threw an exception with the explanation: >explanatory string of the

Note: Users who need to propagate information from closures' exceptions should translate them to an error and return an [ara::core::Result](#page-59-4) or [ara::core::Future](#page-100-5) from the continuation

auto then (F &&func, ExecutorT &&executor) -> Future< <see below> >;

Note: Exceptions can be used within the continuation, however if they do not realize a

*Return value:* Future< *<see below>* > a new Future instance for the result of the continuation

The Result is passed to func as an rvalue expression.

This is known as implicit Future unwrapping.

This is known as implicit Result unwrapping.

[Violation](#page-23-4), they must not escape the continuation.

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

**E >::then** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4) *Symbol:* then(F &&func, ExecutorT &&executor)

**E >::then** d

*Kind:* function

*Symbol:* then(F &&func)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Syntax:* template <typename F>

*Parameters (in):* func a callable to register

t<F>(Result<void,E>)>).

exception if available< "

with the error stored in it.

*Syntax:* template <typename F, typename ExecutorT>

*Template param:* F the type of the func argument

• Otherwise it is Future<U,E>.

4

func is called in the context of the provided execution context executor. valid() == false on the original future object immediately after it returns.

The return type of then depends on the return type of func (aka continuation).

*Return value:* Future< *<see below>* > a new Future instance for the result of the continuation

The Result is passed to func as an rvalue expression.

This is known as implicit Future unwrapping.

This is known as implicit Result unwrapping.

[Violation](#page-23-4), they must not escape the continuation.

log message is: "Calling then() on an invalid Future is not allowed."

<span id="page-112-0"></span>**[SWS\_CORE\_06232] Definition of API function ara::core::Future< void, E >::is\_**

*Return value:* bool true if the Future contains a value or an error, false otherwise

log message is: "Calling is\_ready() on an invalid Future is not allowed."

113 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Register a callable that gets called when the Future becomes ready.

executor the execution context in which to execute the Callable func

The Callable input argument "func" takes a Result<void,E> object as parameter. This will be the Result obtained via GetResult from the Future instance itself, on which .then() is being called.

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_t<std::decay\_

• If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

• If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-109-3) returns false). The standardized

The continuation shall not throw, except for the purpose of implementing a [Violation](#page-23-4). If the continuation throws this shall be treated as a [Violation](#page-23-4) with the message "The continuation given to Future::then threw an exception with the explanation: >explanatory string of the

Note: Users who need to propagate information from closures' exceptions should translate them to an error and return an [ara::core::Result](#page-59-4) or [ara::core::Future](#page-100-5) from the continuation

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block. It shall be treated as a [Violation](#page-23-4) if the Future is invalid [\(valid](#page-109-3) returns false). The standardized

Note: Exceptions can be used within the continuation, however if they do not realize a

*Parameters (in):* func a callable to register

t<F>(Result<void,E>)>).

exception if available< "

with the error stored in it.

*Description:* Return whether the asynchronous operation has finished.

• Otherwise it is Future<U,E>.

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* is\_ready()

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Future< void, E >](#page-106-4)

*Syntax:* bool is\_ready () const;

**ready** d

<span id="page-113-0"></span>**8.1.6.8 Promise data type**

*Header file:* #include "ara/core/future.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

**ara::core::Promise::Promise** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4)

*Kind:* function

*Symbol:* Promise() *Syntax:* Promise (); *Exception Safety:* not exception safe *Description:* Default constructor.

**ara::core::Promise::Promise** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* Promise(Promise &&other)

*Syntax:* Promise (Promise &&other) noexcept; *Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Description:* Move constructor.

*Kind:* class

*Symbol:* Promise

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-113-1"></span>**[SWS\_CORE\_00340]**{DRAFT} **Definition of API class ara::core::Promise** d

*Syntax:* template <typename T, typename E = ErrorCode> class Promise final {...};

<span id="page-113-4"></span>typename E = ErrorCode the type of error

<span id="page-113-2"></span>**[SWS\_CORE\_00341]**{DRAFT} **Definition of API function**

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

114 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-113-3"></span>**[SWS\_CORE\_00342]**{DRAFT} **Definition of API function**

*Template param:* typename T the type of value

*Description:* ara::core specific variant of std::promise class

<span id="page-114-2"></span>**[SWS\_CORE\_00350]**{DRAFT} **Definition of API function**

<span id="page-114-1"></span>**[SWS\_CORE\_00349]**{DRAFT} **Definition of API function**

<span id="page-114-0"></span>**[SWS\_CORE\_00343]**{DRAFT} **Definition of API function**

Abandons any [shared state](#page-94-3) and then as if Promise(std::move(other)).swap(\*this).

<span id="page-114-3"></span>**[SWS\_CORE\_00351]**{DRAFT} **Definition of API function**

5

115 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**ara::core::Promise::Promise** d

**ara::core::Promise::~Promise** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4)

*Syntax:* ~Promise () noexcept;

*Description:* Destructor for Promise objects.

Abandons any [shared state](#page-94-3).

*Syntax:* [Promise](#page-113-4) & operator= [\(Promise](#page-113-4) &&other) noexcept;

*Parameters (in):* other the other instance

*Kind:* function

*Symbol:* ~Promise()

*Exception Safety:* noexcept

**ara::core::Promise::operator=** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* operator=(Promise &&other)

*Return value:* Promise & \*this

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Description:* Move assignment.

**ara::core::Promise::operator=** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* operator=(const Promise &)

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* Promise(const Promise &)

*Syntax:* Promise (const Promise &)=delete;

*Description:* Copy constructor shall be disabled.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

4

<span id="page-115-2"></span>**[SWS\_CORE\_00352]**{DRAFT} **Definition of API function ara::core::Promise::swap**

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result, value, or an error. This fuction must only be called once as it is not allowed to have multiple Futures per Promise. It shall be treated as a [Violation](#page-23-4) if the function is called more than once on the same [shared](#page-94-3) [state](#page-94-3). The standardized log message is: "The Future was already retrieved. The Future

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The Future associated with this Promise cannot be retrieved, since it has no

<span id="page-115-1"></span>**[SWS\_CORE\_00345]**{DRAFT} **Definition of API function ara::core::Promise::set\_**

5

116 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-115-0"></span>**[SWS\_CORE\_00344]**{DRAFT} **Definition of API function ara::core::Promise::get\_**

*Return value:* Future< T, E > a Future with the same [shared state](#page-94-3) as \*this

*Description:* Return an associated Future with the same [shared state](#page-94-3) as \*this.

cannot be retrieved again."

shared state."

*Syntax:* [Promise](#page-113-4) & operator= (const [Promise](#page-113-4) &)=delete;

*Description:* Copy assignment operator shall be disabled.

*Syntax:* void swap [\(Promise](#page-113-4) &other) noexcept; *Parameters (in):* other the other instance

*Description:* Swap the contents of this instance with another one's.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Symbol:* get\_future()

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4)

*Syntax:* [Future<](#page-100-5) T, E > get\_future ();

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4)

**value** d

**future** d

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* swap(Promise &other)

d

4

<span id="page-116-0"></span>**[SWS\_CORE\_00346]**{DRAFT} **Definition of API function ara::core::Promise::set\_**

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The value cannot be set

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The value cannot be set

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The value of this Promise cannot be set, since it has no shared state."

<span id="page-116-1"></span>**[SWS\_CORE\_00353]**{DRAFT} **Definition of API function ara::core::Promise::Set**

<span id="page-116-2"></span>5

117 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The value of this Promise cannot be set, since it has no shared state."

*Description:* Copy a value into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

*Description:* Move a value into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

*Symbol:* set\_value(const T &value)

*Exception Safety:* not exception safe

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* SetError(E &&error)

*Syntax:* void SetError (E &&error);

*Parameters (in):* error the error to store

**Error** d

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* set\_value(T &&value)

*Syntax:* void set\_value (T &&value);

again."

*Parameters (in):* value the value to store

**value** d

*Syntax:* void set\_value (const T &value); *Parameters (in):* value the value to store

again."

4

<span id="page-117-0"></span>**[SWS\_CORE\_00354]**{DRAFT} **Definition of API function ara::core::Promise::Set**

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The error cannot be set

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The error cannot be set

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The result cannot be set

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The result of this Promise cannot be set, since it has no shared state."

118 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The error of this Promise cannot be set, since it has no shared state."

<span id="page-117-1"></span>**[SWS\_CORE\_00355]**{DRAFT} **Definition of API function ara::core::Promise::Set**

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The error of this Promise cannot be set, since it has no shared state."

*Description:* Move an error into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

*Description:* Copy an error into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

again."

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4)

*Symbol:* SetResult(const Result< T, E > &result)

again."

*Parameters (in):* result the result to store

*Syntax:* void SetResult (const [Result<](#page-59-4) T, E > &result);

*Description:* Copy a Result into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

**Result** d

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4) *Symbol:* SetError(const E &error)

*Syntax:* void SetError (const E &error); *Parameters (in):* error the error to store

again."

**Error** d

<span id="page-118-1"></span>**[SWS\_CORE\_00356]**{DRAFT} **Definition of API function ara::core::Promise::Set**

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The result cannot be set

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The result of this Promise cannot be set, since it has no shared state."

This section defines the interface of the ara::core::Promise<T,E> template spe-

<span id="page-118-2"></span>**[SWS\_CORE\_06340]**{DRAFT} **Definition of API class ara::core::Promise< void, E**

<span id="page-118-3"></span>**[SWS\_CORE\_06341]**{DRAFT} **Definition of API function ara::core::Promise< void,**

5

119 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-118-4"></span>class Promise< void, E > final {...};

**Result** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**>** d

*Exception Safety:* not exception safe

cialization where the type T is void.

*Header file:* #include "ara/core/future.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* template <typename E>

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Template param:* typename E the type of error *Description:* Specialization of class Promise for "void" values.

*Scope:* namespace ara::core *Symbol:* Promise< void, E >

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::Promise** d

*Kind:* function

*Symbol:* Promise() *Syntax:* Promise ();

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise](#page-113-4)

*Symbol:* SetResult(Result< T, E > &&result)

again."

*Syntax:* void SetResult [\(Result<](#page-59-4) T, E > &&result);

<span id="page-118-0"></span>**8.1.6.8.1 Promise<void, E> template specialization**

*Description:* Move a Result into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

*Parameters (in):* result the result to store

4

<span id="page-119-0"></span>**[SWS\_CORE\_06342]**{DRAFT} **Definition of API function ara::core::Promise< void,**

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

<span id="page-119-2"></span>**[SWS\_CORE\_06350]**{DRAFT} **Definition of API function ara::core::Promise< void,**

<span id="page-119-1"></span>**[SWS\_CORE\_06349]**{DRAFT} **Definition of API function ara::core::Promise< void,**

120 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Exception Safety:* not exception safe *Description:* Default constructor.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::Promise** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::Promise** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::~Promise** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Kind:* function

*Symbol:* ~Promise()

*Exception Safety:* noexcept

*Description:* Move constructor.

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Symbol:* Promise(Promise &&other)

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Symbol:* Promise(const Promise &)

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Syntax:* ~Promise () noexcept;

*Description:* Destructor for Promise objects.

Abandons any [shared state](#page-94-3).

*Syntax:* Promise (const Promise &)=delete;

*Description:* Copy constructor shall be disabled.

*Syntax:* Promise (Promise &&other) noexcept; *Parameters (in):* other the other instance

<span id="page-120-0"></span>**[SWS\_CORE\_06343]**{DRAFT} **Definition of API function ara::core::Promise< void,**

Abandons any [shared state](#page-94-3) and then as if Promise(std::move(other)).swap(\*this).

<span id="page-120-1"></span>**[SWS\_CORE\_06351]**{DRAFT} **Definition of API function ara::core::Promise< void,**

<span id="page-120-2"></span>**[SWS\_CORE\_06352]**{DRAFT} **Definition of API function ara::core::Promise< void,**

This function shall behave the same as the corresponding std::promise function.

121 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**E >::operator=** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::operator=** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::swap** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4) *Symbol:* operator=(const Promise &)

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Symbol:* swap(Promise &other)

*Description:* Move assignment.

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4) *Symbol:* operator=(Promise &&other)

*Return value:* Promise & \*this

*Syntax:* [Promise](#page-113-4) & operator= [\(Promise](#page-113-4) &&other) noexcept;

*Syntax:* [Promise](#page-113-4) & operator= (const [Promise](#page-113-4) &)=delete;

*Description:* Copy assignment operator shall be disabled.

*Syntax:* void swap [\(Promise](#page-113-4) &other) noexcept; *Parameters (in):* other the other instance

*Description:* Swap the contents of this instance with another one's.

*Parameters (in):* other the other instance

<span id="page-121-0"></span>**[SWS\_CORE\_06344]**{DRAFT} **Definition of API function ara::core::Promise< void,**

The returned Future is set as soon as this Promise receives the result, value, or an error. This fuction must only be called once as it is not allowed to have multiple Futures per Promise. It shall be treated as a [Violation](#page-23-4) if the function is called more than once on the same [shared](#page-94-3) [state](#page-94-3). The standardized log message is: "The Future was already retrieved. The Future

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The Future associated with this Promise cannot be retrieved, since it has no

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The value cannot be set

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The value of this Promise cannot be set, since it has no shared state."

<span id="page-121-1"></span>**[SWS\_CORE\_06345]**{DRAFT} **Definition of API function ara::core::Promise< void,**

<span id="page-121-2"></span>**[SWS\_CORE\_06353]**{DRAFT} **Definition of API function ara::core::Promise< void,**

5

122 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* Future< void, E > a Future with the same [shared state](#page-94-3) as \*this

*Description:* Return an associated Future with the same [shared state](#page-94-3) as \*this.

*Description:* Set the [shared state](#page-94-3) value and make the [shared state](#page-94-3) ready.

cannot be retrieved again."

**E >::get\_future** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::set\_value** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::SetError** d

*Kind:* function

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Syntax:* void SetError (E &&error);

*Parameters (in):* error the error to store

*Symbol:* SetError(E &&error)

*Kind:* function

*Symbol:* set\_value()

*Return value:* None

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Syntax:* void set\_value ();

again."

*Exception Safety:* not exception safe

*Kind:* function

*Symbol:* get\_future()

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Syntax:* [Future<](#page-100-5) void, E > get\_future ();

shared state."

4

<span id="page-122-0"></span>**[SWS\_CORE\_06354]**{DRAFT} **Definition of API function ara::core::Promise< void,**

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The error cannot be set

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The error cannot be set

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The result cannot be set

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The result of this Promise cannot be set, since it has no shared state."

123 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The error of this Promise cannot be set, since it has no shared state."

<span id="page-122-1"></span>**[SWS\_CORE\_06355]**{DRAFT} **Definition of API function ara::core::Promise< void,**

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The error of this Promise cannot be set, since it has no shared state."

*Description:* Move an error into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

*Description:* Copy an error into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

*Syntax:* void SetResult (const [Result<](#page-59-4) void, E > &result);

*Description:* Copy a Result into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

*Parameters (in):* result the result to store

again."

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::SetError** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**E >::SetResult** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4) *Symbol:* SetResult(const Result< void, E > &result)

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4)

*Symbol:* SetError(const E &error)

*Exception Safety:* not exception safe

*Syntax:* void SetError (const E &error); *Parameters (in):* error the error to store

again."

*Exception Safety:* not exception safe

again."

<span id="page-123-3"></span>**[SWS\_CORE\_06356]**{DRAFT} **Definition of API function ara::core::Promise< void,**

It shall be treated as a [Violation](#page-23-4) if the [shared state](#page-94-3) already has a stored value or error. The standardized log message is: "The Promise is already satisfied. The result cannot be set

It shall be treated as a [Violation](#page-23-4) if \*this has no [shared state](#page-94-3). The standardized log message is: "The result of this Promise cannot be set, since it has no shared state."

This section describes the ara::core::Array type that represents a container

<span id="page-123-4"></span>std::size\_t N the number of elements in the array

124 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**E >::SetResult** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-123-0"></span>**8.1.7 Array data type**

<span id="page-123-1"></span>**8.1.7.1 Class Array**

*Kind:* class

*Symbol:* Array

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

which encapsulates fixed size arrays.

*Header file:* #include "ara/core/array.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Description:* Encapsulation of fixed size arrays.

*Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/future.h" *Scope:* [class ara::core::Promise< void, E >](#page-118-4) *Symbol:* SetResult(Result< void, E > &&result)

*Syntax:* void SetResult [\(Result<](#page-59-4) void, E > &&result);

*Description:* Move a Result into the [shared state](#page-94-3) and make the [shared state](#page-94-3) ready.

<span id="page-123-2"></span>**[SWS\_CORE\_01201] Definition of API class ara::core::Array** d

*Syntax:* template <typename T, std::size\_t N>

class Array final {...}; *Template param:* typename T the type of element in the array

*Parameters (in):* result the result to store

again."

<span id="page-124-0"></span>**[SWS\_CORE\_01210] Definition of API type ara::core::Array::reference** d

<span id="page-124-1"></span>**[SWS\_CORE\_01211] Definition of API type ara::core::Array::const\_reference** d

<span id="page-124-2"></span>**[SWS\_CORE\_01212] Definition of API type ara::core::Array::iterator** d

<span id="page-124-3"></span>**[SWS\_CORE\_01213] Definition of API type ara::core::Array::const\_iterator** d

125 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Kind:* type alias

<span id="page-124-6"></span>*Symbol:* reference

*Kind:* type alias

*Kind:* type alias

<span id="page-124-4"></span>*Symbol:* iterator

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* using reference = T&;

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* const\_reference

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* using iterator = T\*; *Description:* The type of an iterator to elements.

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* const\_iterator

<span id="page-124-5"></span>*Syntax:* using const\_iterator = const T\*; *Description:* The type of a const\_iterator to elements.

*Description:* Alias type for a reference to an element.

<span id="page-124-7"></span>*Syntax:* using const\_reference = const T&; *Description:* Alias type for a const\_reference to an element.

<span id="page-125-0"></span>**[SWS\_CORE\_01214] Definition of API type ara::core::Array::size\_type** d

<span id="page-125-1"></span>**[SWS\_CORE\_01215] Definition of API type ara::core::Array::difference\_type** d

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Array.

<span id="page-125-2"></span>**[SWS\_CORE\_01216] Definition of API type ara::core::Array::value\_type** d

<span id="page-125-3"></span>**[SWS\_CORE\_01217] Definition of API type ara::core::Array::pointer** d

126 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Alias for the type of parameters that indicate an index into the Array.

*Kind:* type alias

<span id="page-125-4"></span>*Symbol:* size\_type

*Kind:* type alias

*Kind:* type alias

*Symbol:* value\_type

*Kind:* type alias

<span id="page-125-5"></span>*Symbol:* pointer

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* difference\_type

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* using value\_type = T;

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* using pointer = T\*;

*Description:* Alias type for a pointer to an element.

*Description:* Alias for the type of elements in this Array.

*Syntax:* using size\_type = std::size\_t;

*Syntax:* using difference\_type = std::ptrdiff\_t;

<span id="page-126-0"></span>**[SWS\_CORE\_01218] Definition of API type ara::core::Array::const\_pointer** d

<span id="page-126-1"></span>**[SWS\_CORE\_01219] Definition of API type ara::core::Array::reverse\_iterator** d

<span id="page-126-2"></span>**[SWS\_CORE\_01220] Definition of API type ara::core::Array::const\_reverse\_iter-**

<span id="page-126-5"></span>*Syntax:* using const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

127 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-126-3"></span>**[SWS\_CORE\_01241] Definition of API function ara::core::Array::fill** d

<span id="page-126-4"></span>*Syntax:* using reverse\_iterator = std::reverse\_iterator<iterator>;

*Kind:* type alias

*Kind:* type alias

*Kind:* type alias

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**ator** d

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* const\_pointer

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* reverse\_iterator

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* const\_reverse\_iterator

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* fill(const T &u)

*Syntax:* void fill (const T &u); *Parameters (in):* u the value

<span id="page-126-6"></span>*Syntax:* using const\_pointer = const T\*; *Description:* Alias type for a pointer to a const element.

*Description:* The type of a reverse\_iterator to elements.

*Description:* The type of a const\_reverse\_iterator to elements.

*Description:* Assign the given value to all elements of this Array.

<span id="page-127-0"></span>**[SWS\_CORE\_01242] Definition of API function ara::core::Array::swap** d

T & >(), std::declval< T & >())));

<span id="page-127-1"></span>**[SWS\_CORE\_01250] Definition of API function ara::core::Array::begin** d

<span id="page-127-2"></span>**[SWS\_CORE\_01251] Definition of API function ara::core::Array::begin** d

*Syntax:* void swap [\(Array<](#page-123-4) T, N > &other) noexcept(noexcept(swap(std::declval<

The noexcept specification shall make use of ADL for the swap() call.

*Kind:* function

*Return value:* None

*Kind:* function

*Symbol:* begin()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* begin()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* end()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* swap(Array< T, N > &other)

*Exception Safety:* conditionally noexcept

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* [iterator](#page-124-4) end () noexcept;

*Syntax:* [iterator](#page-124-4) begin () noexcept; *Return value:* iterator the iterator

*Parameters (inout):* other the other Array

*Description:* Exchange the contents of this Array with those of other.

*Description:* Return an iterator pointing to the first element of this Array.

*Syntax:* [const\\_iterator](#page-124-5) begin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Array.

<span id="page-127-3"></span>**[SWS\_CORE\_01252] Definition of API function ara::core::Array::end** d

5

128 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

4

*Return value:* iterator the iterator

*Description:* Return an iterator pointing past the last element of this Array.

*Syntax:* [const\\_iterator](#page-124-5) end () const noexcept; *Return value:* const\_iterator the const\_iterator

*Syntax:* [reverse\\_iterator](#page-126-4) rbegin () noexcept; *Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

*Description:* Return a reverse\_iterator pointing to the last element of this Array.

*Syntax:* [const\\_reverse\\_iterator](#page-126-5) rbegin () const noexcept;

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

129 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

<span id="page-128-1"></span>**[SWS\_CORE\_01254] Definition of API function ara::core::Array::rbegin** d

<span id="page-128-2"></span>**[SWS\_CORE\_01255] Definition of API function ara::core::Array::rbegin** d

<span id="page-128-0"></span>**[SWS\_CORE\_01253] Definition of API function ara::core::Array::end** d

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* end()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* rbegin()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* rbegin()

*Exception Safety:* noexcept

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-129-0"></span>**[SWS\_CORE\_01256] Definition of API function ara::core::Array::rend** d

*Description:* Return a reverse\_iterator pointing past the first element of this Array.

*Syntax:* [const\\_reverse\\_iterator](#page-126-5) rend () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Syntax:* [const\\_iterator](#page-124-5) cbegin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Syntax:* [const\\_iterator](#page-124-5) cend () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

*Description:* Return a const\_iterator pointing to the first element of this Array.

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

<span id="page-129-2"></span>**[SWS\_CORE\_01258] Definition of API function ara::core::Array::cbegin** d

<span id="page-129-3"></span>**[SWS\_CORE\_01259] Definition of API function ara::core::Array::cend** d

130 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-129-1"></span>**[SWS\_CORE\_01257] Definition of API function ara::core::Array::rend** d

*Kind:* function

*Symbol:* rend()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* rend()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* cbegin()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* cend()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* [reverse\\_iterator](#page-126-4) rend () noexcept; *Return value:* reverse\_iterator the reverse\_iterator

<span id="page-130-0"></span>**[SWS\_CORE\_01260] Definition of API function ara::core::Array::crbegin** d

*Syntax:* [const\\_reverse\\_iterator](#page-126-5) crbegin () const noexcept;

*Syntax:* [const\\_reverse\\_iterator](#page-126-5) crend () const noexcept;

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

<span id="page-130-2"></span>**[SWS\_CORE\_01262] Definition of API function ara::core::Array::size** d

<span id="page-130-3"></span>**[SWS\_CORE\_01263] Definition of API function ara::core::Array::max\_size** d

131 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Syntax:* constexpr [size\\_type](#page-125-4) size () const noexcept;

*Syntax:* constexpr [size\\_type](#page-125-4) max\_size () const noexcept;

*Description:* Return the maximum number of elements supported by this Array.

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

<span id="page-130-1"></span>**[SWS\_CORE\_01261] Definition of API function ara::core::Array::crend** d

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Kind:* function

*Symbol:* crbegin()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* crend()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* size()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* max\_size()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Return value:* size\_type N

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Return value:* size\_type N

*Description:* Return the number of elements in this Array.

<span id="page-131-0"></span>**[SWS\_CORE\_01264] Definition of API function ara::core::Array::empty** d

*Return value:* bool true if this Array contains 0 elements, false otherwise

<span id="page-131-1"></span>**[SWS\_CORE\_01265] Definition of API function ara::core::Array::operator[]** d

<span id="page-131-2"></span>**[SWS\_CORE\_01266] Definition of API function ara::core::Array::operator[]** d

132 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* constexpr [const\\_reference](#page-124-7) operator[] [\(size\\_type](#page-125-4) n) const;

Accessing a non-existing element through this operation is undefined behavior. Use the function

Accessing a non-existing element through this operation is undefined behavior. Use the function

*Kind:* function

*Symbol:* empty()

*Exception Safety:* noexcept

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* operator[](size\_type n)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Description:* Return whether this Array is empty.

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* operator[](size\_type n)

*Exception Safety:* not exception safe

*Syntax:* constexpr bool empty () const noexcept;

*Syntax:* [reference](#page-124-6) operator[] [\(size\\_type](#page-125-4) n); *Parameters (in):* n the index into this Array

*Description:* Return a reference to the n-th element of this Array.

*Parameters (in):* n the index into this Array *Return value:* const\_reference the const\_reference

*Description:* Return a const\_reference to the n-th element of this Array.

[at](#page-132-4) for checked access to the elements.

[at](#page-132-3) for checked access to the elements.

*Return value:* reference the reference

<span id="page-132-1"></span>**[SWS\_CORE\_01273]**{DRAFT} **Definition of API function ara::core::Array::at** d

<span id="page-132-2"></span>**[SWS\_CORE\_01274]**{DRAFT} **Definition of API function ara::core::Array::at** d

<span id="page-132-3"></span>It shall be treated as a [Violation](#page-23-4) if n is not within the range of the array. The standardized log

<span id="page-132-4"></span>It shall be treated as a [Violation](#page-23-4) if n is not within the range of the array. The standardized log

message is: "Array access out of range: Tried to access >n< in array of size >N< "

message is: "Array access out of range: Tried to access >n< in array of size >N< "

*Kind:* function

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* at(size\_type n)

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* front()

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* [reference](#page-124-6) front ();

*Exception Safety:* not exception safe

*Return value:* reference the reference

*Description:* Return a reference to the first element of this Array.

*Kind:* function

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4) *Symbol:* at(size\_type n)

*Exception Safety:* not exception safe

*Syntax:* [reference](#page-124-6) at [\(size\\_type](#page-125-4) n);

*Return value:* reference the reference

*Parameters (in):* n the index into this Array

*Description:* Return a reference to the n-th element of this Array, with bound checking.

*Syntax:* constexpr [const\\_reference](#page-124-7) at [\(size\\_type](#page-125-4) n) const;

*Description:* Return a const\_reference to the n-th element of this Array, with bound checking.

<span id="page-132-0"></span>**[SWS\_CORE\_01267] Definition of API function ara::core::Array::front** d

The behavior of this function is undefined if the Array is empty.

133 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Parameters (in):* n the index into this Array *Return value:* const\_reference the const\_reference

<span id="page-133-0"></span>**[SWS\_CORE\_01268] Definition of API function ara::core::Array::front** d

The behavior of this function is undefined if the Array is empty.

The behavior of this function is undefined if the Array is empty.

The behavior of this function is undefined if the Array is empty.

5

134 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-133-3"></span>**[SWS\_CORE\_01271] Definition of API function ara::core::Array::data** d

<span id="page-133-2"></span>**[SWS\_CORE\_01270] Definition of API function ara::core::Array::back** d

<span id="page-133-1"></span>**[SWS\_CORE\_01269] Definition of API function ara::core::Array::back** d

*Kind:* function

*Symbol:* front()

*Kind:* function

*Symbol:* back()

*Kind:* function

*Symbol:* back()

*Kind:* function

*Symbol:* data()

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Syntax:* [reference](#page-124-6) back ();

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Exception Safety:* not exception safe

*Exception Safety:* not exception safe

*Return value:* reference the reference

*Description:* Return a reference to the last element of this Array.

*Syntax:* constexpr [const\\_reference](#page-124-7) back () const;

*Description:* Return a const\_reference to the last element of this Array.

*Return value:* const\_reference the reference

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

*Exception Safety:* not exception safe

*Syntax:* constexpr [const\\_reference](#page-124-7) front () const;

*Description:* Return a const\_reference to the first element of this Array.

*Return value:* const\_reference the reference

4

<span id="page-134-1"></span>**[SWS\_CORE\_01272] Definition of API function ara::core::Array::data** d

<span id="page-134-2"></span>**[SWS\_CORE\_01290] Definition of API function ara::core::operator==** d

N the number of elements in the Array

rhs the right-hand side of the comparison

5

135 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

bool operator== (const [Array<](#page-123-4) T, N > &lhs, const [Array<](#page-123-4) T, N > &rhs);

*Symbol:* operator==(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are equal, false otherwise

<span id="page-134-3"></span>**[SWS\_CORE\_01291] Definition of API function ara::core::operator!=** d

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have equal content.

*Syntax:* [pointer](#page-125-5) data () noexcept; *Return value:* pointer the pointer

*Description:* Return a pointer to the first element of this Array.

*Syntax:* [const\\_pointer](#page-126-6) data () const noexcept; *Return value:* const\_pointer the const\_pointer

*Description:* Return a const\_pointer to the first element of this Array.

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* data()

*Exception Safety:* noexcept

<span id="page-134-0"></span>**8.1.7.2 Non-member functions**

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core

*Kind:* function

*Header file:* #include "ara/core/array.h" *Scope:* [class ara::core::Array](#page-123-4)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

4

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

136 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

bool operator!= (const [Array<](#page-123-4) T, N > &lhs, const [Array<](#page-123-4) T, N > &rhs);

bool operator< (const [Array<](#page-123-4) T, N > &lhs, const [Array<](#page-123-4) T, N > &rhs);

bool operator> (const [Array<](#page-123-4) T, N > &lhs, const [Array<](#page-123-4) T, N > &rhs);

*Symbol:* operator!=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are non-equal, false otherwise

<span id="page-135-0"></span>**[SWS\_CORE\_01292] Definition of API function ara::core::operator<** d

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have non-equal content.

*Symbol:* operator<(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Symbol:* operator>(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of elemenr in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if rhs is less than lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than the contents of lhs.

*Syntax:* template <typename T, std::size\_t N>

*Return value:* bool true if lhs is less than rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than the contents of rhs.

<span id="page-135-1"></span>**[SWS\_CORE\_01293] Definition of API function ara::core::operator>** d

*Syntax:* template <typename T, std::size\_t N>

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

<span id="page-136-0"></span>**[SWS\_CORE\_01294] Definition of API function ara::core::operator<=** d

N the number of elements in the Array

rhs the right-hand side of the comparison

*Description:* Return true if the contents of lhs are lexicographically less than or equal to the contents of rhs.

N the number of elements in the Array

rhs the right-hand side of the comparison

*Description:* Return true if the contents of rhs are lexicographically less than or equal to the contents of lhs.

void swap [\(Array<](#page-123-4) T, N > &lhs, [Array<](#page-123-4) T, N > &rhs)

N the number of elements in the Arrays

5

137 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

rhs the right-hand side of the call

*Return value:* bool true if rhs is less than or equal to lhs, false otherwise

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

<span id="page-136-1"></span>**[SWS\_CORE\_01295] Definition of API function ara::core::operator>=** d

bool operator<= (const [Array<](#page-123-4) T, N > &lhs, const [Array<](#page-123-4) T, N > &rhs);

bool operator>= (const [Array<](#page-123-4) T, N > &lhs, const [Array<](#page-123-4) T, N > &rhs);

*Symbol:* operator<=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Symbol:* operator>=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

<span id="page-136-2"></span>**[SWS\_CORE\_01296] Definition of API function ara::core::swap** d

noexcept(noexcept(lhs.swap(rhs)));

*Template param:* T the type of element in the Arrays

*Parameters (in):* lhs the left-hand side of the call

*Syntax:* template <typename T, std::size\_t N>

*Syntax:* template <typename T, std::size\_t N>

*Kind:* function

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core

*Symbol:* swap(Array< T, N > &lhs, Array< T, N > &rhs) *Syntax:* template <typename T, std::size\_t N>

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

4

These definitions implement the standard interface of tuple-like types for class Array.

The specializations of the std::tuple\_size and std::tuple\_element traits are

<span id="page-137-1"></span>**[SWS\_CORE\_01280] Definition of API class std::tuple\_size< ara::core::Array< T,**

size\_t N the number of elements in the Array

<span id="page-137-2"></span>**[SWS\_CORE\_01281] Definition of API class std::tuple\_element< I,**

<span id="page-137-3"></span>struct tuple\_element< I, ara::core::Array< T, N > > {...}; size\_t I the index into the Array whose type is desired

typename T the type of element in the Array

size\_t N the number of elements in the Array 5

138 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

struct tuple\_size< ara::core::Array< T, N > > : public integral\_

This specialization shall meet the C++14 UnaryTypeTrait requirements with a BaseCharacteristic

*Return value:* None

<span id="page-137-0"></span>**8.1.7.3 Tuple interface**

put into the std namespace:

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Template param:*

**ara::core::Array< T, N > >** d

*Scope:* namespace std

*Header file:* #include "ara/core/array.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Symbol:* tuple\_element< I, ara::core::Array< T, N > >

*Syntax:* template <size\_t I, typename T, size\_t N>

*Kind:* struct

*Header file:* #include "ara/core/array.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Symbol:* tuple\_size< ara::core::Array< T, N > > *Syntax:* template <typename T, size\_t N>

constant {...};

*Description:* Specialization of std::tuple\_size for ara::core::Array.

*Template param:* typename T the type of element in the Array

of std::integral\_constant<std::size\_t, N>.

*Scope:* namespace std

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**N > >** d

*Exception Safety:* conditionally noexcept

*Description:* Overload of std::swap for ara::core::Array.

4

The implementation shall flag the condition I >= N as a compile error.

<span id="page-138-1"></span>**[SWS\_CORE\_01285] Definition of API type std::tuple\_element< I,**

The overloads of std::get are contained in the ara::core namespace; they can

For ADL lookup to work in C++14, get needs to be called without namespace qualifi-

either be called explicitly (i.e. namespace-qualified), or be invoked via ADL.

cation, similar to the way that swap is recommended to be called, e.g.:

*Description:* Specialization of std::tuple\_element for ara::core::Array.

*Scope:* [struct std::tuple\\_element< I, ara::core::Array< T, N > >](#page-137-3)

*Description:* Alias for the type of the Array element with the given index.

<sup>3</sup> ara::core::Array<int, 4> array = {1, 2, 3, 4};

<span id="page-138-0"></span>**[SWS\_CORE\_01282] Definition of API function ara::core::get** d

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

*Return value:* T & a reference to the Ith element of the Array

*Description:* Overload of std::get for an lvalue mutable ara::core::Array.

constexpr T & get [\(Array<](#page-123-4) T, N > &a) noexcept;

T the type of element in the Array

N the number of elements in the Array

The implementation shall flag the condition I >= N as a compile error.

139 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

I the index into the Array whose element is desired

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**ara::core::Array< T, N > >::type** d

*Syntax:* using type = T;

*Header file:* #include "ara/core/array.h"

*Kind:* type alias

*Symbol:* type

<sup>1</sup> using std::get;

*Kind:* function

*Exception Safety:* noexcept

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<sup>4</sup> int& e = get<0>(array);

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core *Symbol:* get(Array< T, N > &a)

*Parameters (in):* a the Array

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

2

<span id="page-139-1"></span>**[SWS\_CORE\_01283] Definition of API function ara::core::get** d

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

<span id="page-139-2"></span>**[SWS\_CORE\_01284] Definition of API function ara::core::get** d

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

constexpr T && get [\(Array<](#page-123-4) T, N > &&a) noexcept;

N the number of elements in the Array

The implementation shall flag the condition I >= N as a compile error.

constexpr T const & get (const [Array<](#page-123-4) T, N > &a) noexcept; I the index into the Array whose element is desired

T the type of element in the Array

*Return value:* T const & a const\_reference to the Ith element of the Array

N the number of elements in the Array

The implementation shall flag the condition I >= N as a compile error.

This section describes the [ara::core::Vector](#page-140-3) type that represents a container

140 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

T the type of element in the Array

*Return value:* T && an rvalue reference to the Ith element of the Array

I the index into the Array whose element is desired

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

<span id="page-139-0"></span>**8.1.8 Vector data type**

which can change in size.

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core *Symbol:* get(const Array< T, N > &a)

*Parameters (in):* a the Array

*Description:* Overload of std::get for an lvalue const ara::core::Array.

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/array.h" *Scope:* namespace ara::core *Symbol:* get(Array< T, N > &&a)

*Parameters (in):* a the Array

*Description:* Overload of std::get for an rvalue ara::core::Array.

<span id="page-140-0"></span>**[SWS\_CORE\_01301]**{DRAFT} **Definition of API class ara::core::Vector** d

class Vector final {...}; *Template param:* typename T the type of element in the vector

> <span id="page-140-3"></span>typename Allocator = *<implementationdefined>*

*Syntax:* template <typename T, typename Allocator>

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Vectors are equal, false otherwise

*Symbol:* operator!=(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Return value:* bool true if the Vectors are non-equal, false otherwise

Allocator > &rhs); *Template param:* T the type of element in the Vector

*Description:* Return true if the two Vectors have equal content.

*Syntax:* template <typename T, typename Allocator>

*Parameters (in):* lhs the left-hand side of the comparison

Allocator > &rhs); *Template param:* T the type of element in the Vector

*Description:* A growable container for contiguous elements.

*Syntax:* template <typename T, typename Allocator = <implementation-defined>>

<span id="page-140-1"></span>**[SWS\_CORE\_01390]**{DRAFT} **Definition of API function ara::core::operator==** d

*Symbol:* operator==(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

the allocator to use for any memory allocations

bool operator== (const [Vector<](#page-140-3) T, Allocator > &lhs, const [Vector<](#page-140-3) T,

bool operator!= (const [Vector<](#page-140-3) T, Allocator > &lhs, const [Vector<](#page-140-3) T,

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

5

141 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

<span id="page-140-2"></span>**[SWS\_CORE\_01391]**{DRAFT} **Definition of API function ara::core::operator!=** d

*Kind:* class

*Symbol:* Vector

*Kind:* function

*Header file:* #include "ara/core/vector.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/vector.h" *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/vector.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

4

<span id="page-141-0"></span>**[SWS\_CORE\_01392]**{DRAFT} **Definition of API function ara::core::operator<** d

bool operator< (const [Vector<](#page-140-3) T, Allocator > &lhs, const [Vector<](#page-140-3) T,

bool operator<= (const [Vector<](#page-140-3) T, Allocator > &lhs, const [Vector<](#page-140-3) T,

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

*Description:* Return true if the contents of lhs are lexicographically less than or equal to the contents of rhs.

<span id="page-141-2"></span>**[SWS\_CORE\_01394]**{DRAFT} **Definition of API function ara::core::operator>** d

5

142 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

<span id="page-141-1"></span>**[SWS\_CORE\_01393]**{DRAFT} **Definition of API function ara::core::operator<=** d

*Symbol:* operator<(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/vector.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/vector.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/vector.h" *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

*Kind:* function

*Description:* Return true if the two Vectors have non-equal content.

*Syntax:* template <typename T, typename Allocator>

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is less than rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than the contents of rhs.

*Symbol:* operator<=(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Syntax:* template <typename T, typename Allocator>

*Parameters (in):* lhs the left-hand side of the comparison

Allocator > &rhs); *Template param:* T the type of element in the Vector

Allocator > &rhs); *Template param:* T the type of element in the Vector

4

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

<span id="page-142-0"></span>**[SWS\_CORE\_01395]**{DRAFT} **Definition of API function ara::core::operator>=** d

bool operator> (const [Vector<](#page-140-3) T, Allocator > &lhs, const [Vector<](#page-140-3) T,

bool operator>= (const [Vector<](#page-140-3) T, Allocator > &lhs, const [Vector<](#page-140-3) T,

void swap [\(Vector<](#page-140-3) T, Allocator > &lhs, [Vector<](#page-140-3) T, Allocator > &rhs);

Allocator the allocator to use for any memory allocations

143 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

*Description:* Return true if the contents of rhs are lexicographically less than or equal to the contents of lhs.

*Symbol:* operator>(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Syntax:* template <typename T, typename Allocator>

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if rhs is less than lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than the contents of lhs.

*Symbol:* operator>=(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Return value:* bool true if rhs is less than or equal to lhs, false otherwise

<span id="page-142-1"></span>**[SWS\_CORE\_01396]**{DRAFT} **Definition of API function ara::core::swap** d

*Syntax:* template <typename T, typename Allocator>

*Parameters (in):* lhs the left-hand side of the comparison

*Symbol:* swap(Vector< T, Allocator > &lhs, Vector< T, Allocator > &rhs) *Syntax:* template <typename T, typename Allocator>

*Template param:* T the type of element in the Vector

rhs the second Vector

*Parameters (in):* lhs the first Vector

*Description:* Exchange the state of lhs with that of rhs.

Allocator > &rhs); *Template param:* T the type of element in the Vector

Allocator > &rhs); *Template param:* T the type of element in the Vector

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/vector.h" *Scope:* namespace ara::core

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/vector.h" *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

*Kind:* function

This section describes the [ara::core::Map](#page-143-4) type that represents a container which

*Syntax:* template <typename K, typename V, typename C = std::less<K>, typename

the comparator for key equality tests

void swap [\(Map<](#page-143-4) K, V, C, Allocator > &lhs, [Map<](#page-143-4) K, V, C, Allocator >

the allocator to use for any memory allocations

<span id="page-143-2"></span>**[SWS\_CORE\_01400]**{DRAFT} **Definition of API class ara::core::Map** d

<span id="page-143-4"></span>Allocator = <implementation-defined>>

typename K the type of keys in the map typename V the type of values in the map

<span id="page-143-3"></span>**[SWS\_CORE\_01496]**{DRAFT} **Definition of API function ara::core::swap** d

*Syntax:* template <typename K, typename V, typename C, typename Allocator>

This section describes the class template [ara::core::Optional](#page-144-4) that provides access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 item std::optional, the im-

144 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Symbol:* swap(Map< K, V, C, Allocator > &lhs, Map< K, V, C, Allocator > &rhs)

rhs the second Map

class Map final {...};

typename C = std::less<K>

*Description:* An ordered associative array.

*Header file:* #include "ara/core/map.h" *Scope:* namespace ara::core

&rhs); *Parameters (in):* lhs the first Map

*Description:* Exchange the state of lhs with that of rhs.

plied source material is [\[9,](#page-11-10) the C++17 standard].

typename Allocator = *<implementationdefined>*

<span id="page-143-0"></span>**8.1.9 Map data type**

*Kind:* class

*Symbol:* Map

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

<span id="page-143-1"></span>**8.1.10 Optional data type**

contains key-value pairs with unique keys.

*Header file:* #include "ara/core/map.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

The class template [ara::core::Optional](#page-144-4) manages optional values, i.e. values that may or may not be present. The existence can be evaluated during both compile-time

**Note:** Mandatory record elements are declared directly with the corresponding [Im-](#page-207-2)

<span id="page-144-1"></span>**[SWS\_CORE\_01033]**{DRAFT} **Definition of API class ara::core::Optional** d

<span id="page-144-2"></span>**[SWS\_CORE\_01096]**{DRAFT} **Definition of API function ara::core::swap** d

rhs the second Optional

void swap [\(Optional<](#page-144-4) T > &lhs, [Optional<](#page-144-4) T > &rhs);

This section describes the [ara::core::Variant](#page-145-4) type that represents a type-safe

5

145 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-144-3"></span>**[SWS\_CORE\_01601]**{DRAFT} **Definition of API class ara::core::Variant** d

[plementationDataType](#page-207-2) without using [ara::core::Optional](#page-144-4).

class Optional final {...}; *Template param:* typename T the type of element in the container

and runtime.

*Kind:* class

<span id="page-144-4"></span>*Symbol:* Optional

*Kind:* function

*Return value:* None

<span id="page-144-0"></span>**8.1.11 Variant data type**

*Kind:* class

*Header file:* #include "ara/core/variant.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

union.

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/optional.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* template <typename T>

*Header file:* #include "ara/core/optional.h" *Scope:* namespace ara::core

*Syntax:* template <typename T>

*Symbol:* swap(Optional< T > &lhs, Optional< T > &rhs)

*Parameters (in):* lhs the first Optional

*Description:* Exchange the state of lhs with that of rhs.

*Description:* A container with at most one element.

*Scope:* namespace ara::core

<span id="page-145-4"></span>4

<span id="page-145-2"></span>**[SWS\_CORE\_01696]**{DRAFT} **Definition of API function ara::core::swap** d

rhs the second Variant

This section describes the [ara::core::StringView](#page-145-5) type that constitutes a readonly view over a contiguous sequence of characters, the storage of which is owned by

*Description:* A read-only view over a contiguous sequence of characters whose storage is owned by another

This section describes the [ara::core::String](#page-155-2) type and its complement [ara::](#page-146-3)

146 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[core::BasicString](#page-146-3) which both represent sequences of characters.

<span id="page-145-3"></span>**[SWS\_CORE\_02001]**{DRAFT} **Definition of API class ara::core::StringView** d

void swap [\(Variant<](#page-145-4) Types... > &lhs, [Variant<](#page-145-4) Types... > &rhs);

*Symbol:* Variant

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

another object.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* class

*Symbol:* StringView

<span id="page-145-1"></span>**8.1.13 String data types**

*Header file:* #include "ara/core/string\_view.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* class StringView final {...};

<span id="page-145-5"></span>object.

*Scope:* namespace ara::core

*Exception Safety:* not exception safe

<span id="page-145-0"></span>**8.1.12 StringView data type**

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Description:* A type-safe union.

*Header file:* #include "ara/core/variant.h" *Scope:* namespace ara::core

*Syntax:* template <typename... Types>

*Parameters (in):* lhs the first Variant

*Description:* Exchange the state of lhs with that of rhs.

*Syntax:* template <typename... Types>

class Variant final {...}; *Template param:* typename... Types the types that the Variant is able to hold

*Symbol:* swap(Variant< Types... > &lhs, Variant< Types... > &rhs)

These types are closely modeled on std::string and std::basic\_string respectively from [\[4,](#page-11-5) the C++14 standard], with a number of additions coming from [\[9,](#page-11-10)

As the UTF-8 encoding is used throughout the Adaptive Platform, only the char type

<span id="page-146-1"></span>**[SWS\_CORE\_03012]**{DRAFT} **Definition of API type ara::core::BasicString::size\_**

<span id="page-146-2"></span>**[SWS\_CORE\_03302]**{DRAFT} **Definition of API function ara::core::Basic**

147 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

the allocator to use for any memory allocations

<span id="page-146-0"></span>**[SWS\_CORE\_03000]**{DRAFT} **Definition of API class ara::core::BasicString** d

*Syntax:* template <typename Allocator = <implementation-defined>> class BasicString final {...};

*Description:* Alias for the type of parameters that indicate a size of a number of values.

the C++17 standard].

*Kind:* class

is supported for [ara::core::BasicString](#page-146-3).

<span id="page-146-3"></span>*<implementationdefined>*

*Header file:* #include "ara/core/string.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

*Template param:* typename Allocator =

*Description:* BasicString type.

*Kind:* type alias

<span id="page-146-4"></span>*Symbol:* size\_type

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3) *Symbol:* BasicString(StringView sv)

*Description:* Constructor from StringView.

*Exception Safety:* not exception safe

*Syntax:* using size\_type = std::size\_t;

*Syntax:* explicit BasicString [\(StringView](#page-145-5) sv);

*Parameters (in):* sv a StringView

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::BasicString** d

*Kind:* function

**type** d

*Symbol:* BasicString

<span id="page-147-0"></span>**[SWS\_CORE\_03303]**{DRAFT} **Definition of API function ara::core::Basic**

pos offset into t from where to start reading n number of chars to read from t + pos

<span id="page-147-1"></span>**[SWS\_CORE\_03304]**{DRAFT} **Definition of API function ara::core::Basic**

<span id="page-147-2"></span>**[SWS\_CORE\_03307]**{DRAFT} **Definition of API function ara::core::Basic**

148 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

BasicString (const T &t, [size\\_type](#page-146-4) pos, [size\\_type](#page-146-4) n, const Allocator

*Symbol:* BasicString(const T &t, size\_type pos, size\_type n, const Allocator &alloc=Allocator())

alloc the allocator instance to use

*Template param:* T a type that is implicitly convertible to StringView t an instance of T

**String::BasicString** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::operator=** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::operator+=** d

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3) *Symbol:* operator+=(StringView sv)

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3) *Symbol:* operator=(StringView sv)

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Syntax:* template <typename T>

*Exception Safety:* not exception safe

*Description:* Constructor from implicit StringView.

&alloc=Allocator());

*Syntax:* [BasicString](#page-146-3) & operator= [\(StringView](#page-145-5) sv);

*Syntax:* [BasicString](#page-146-3) & operator+= [\(StringView](#page-145-5) sv);

*Parameters (in):* sv the StringView

*Description:* Concatenation operator from StringView.

*Return value:* BasicString & \*this

*Exception Safety:* not exception safe

*Parameters (in):* sv the StringView

*Return value:* BasicString & \*this

*Description:* Assignment operator from StringView.

*Exception Safety:* not exception safe

<span id="page-148-1"></span>**[SWS\_CORE\_03308]**{DRAFT} **Definition of API function ara::core::Basic**

<span id="page-148-2"></span>**[SWS\_CORE\_03309]**{DRAFT} **Definition of API function ara::core::Basic**

pos offset into t from where to start reading

<span id="page-148-0"></span>**[SWS\_CORE\_03305]**{DRAFT} **Definition of API function ara::core::Basic**

149 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

n number of chars to read from t + pos

[BasicString](#page-146-3) & append (const T &t, [size\\_type](#page-146-4) pos, [size\\_type](#page-146-4) n=npos);

**String::append** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::append** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::assign** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3) *Symbol:* assign(StringView sv)

*Return value:* BasicString & \*this

*Description:* Assignment from StringView.

*Exception Safety:* not exception safe

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3) *Symbol:* append(StringView sv)

*Return value:* BasicString & \*this

*Description:* Concatenation from StringView.

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Syntax:* template <typename T>

*Return value:* BasicString & \*this

*Description:* Concatenation from implicit StringView.

*Syntax:* [BasicString](#page-146-3) & assign [\(StringView](#page-145-5) sv); *Parameters (in):* sv the StringView

*Exception Safety:* not exception safe

*Exception Safety:* not exception safe

*Syntax:* [BasicString](#page-146-3) & append [\(StringView](#page-145-5) sv); *Parameters (in):* sv the StringView

*Symbol:* append(const T &t, size\_type pos, size\_type n=npos)

*Template param:* T a type that is implicitly convertible to StringView t an instance of T

<span id="page-149-0"></span>**[SWS\_CORE\_03306]**{DRAFT} **Definition of API function ara::core::Basic**

pos offset into t from where to start reading

<span id="page-149-1"></span>**[SWS\_CORE\_03310]**{DRAFT} **Definition of API function ara::core::Basic**

<span id="page-149-2"></span>**[SWS\_CORE\_03311]**{DRAFT} **Definition of API function ara::core::Basic**

5

150 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[BasicString](#page-146-3) & insert [\(size\\_type](#page-146-4) pos1, const T &t, [size\\_type](#page-146-4) pos2,

n number of chars to read from t + pos

[BasicString](#page-146-3) & assign (const T &t, [size\\_type](#page-146-4) pos, [size\\_type](#page-146-4) n=npos);

**String::assign** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::insert** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::insert** d

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Syntax:* template <typename T>

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* insert(size\_type pos, StringView sv)

*Return value:* BasicString & \*this

*Exception Safety:* not exception safe *Description:* Insertion of StringView.

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Syntax:* template <typename T>

*Return value:* BasicString & \*this

*Description:* Assignment from implicit StringView.

*Exception Safety:* not exception safe

*Symbol:* assign(const T &t, size\_type pos, size\_type n=npos)

*Template param:* T a type that is implicitly convertible to StringView t an instance of T

*Syntax:* [BasicString](#page-146-3) & insert [\(size\\_type](#page-146-4) pos, [StringView](#page-145-5) sv); *Parameters (in):* pos position in \*this before which to insert sv the StringView

*Symbol:* insert(size\_type pos1, const T &t, size\_type pos2, size\_type n=npos)

*Parameters (in):* pos1 index into \*this before which to insert t an instance of T

*Template param:* T a type that is implicitly convertible to StringView

[size\\_type](#page-146-4) n=npos);

4 pos2 index into t from where to start reading n number of chars to read from t + pos

<span id="page-150-0"></span>**[SWS\_CORE\_03312]**{DRAFT} **Definition of API function ara::core::Basic**

*Syntax:* [BasicString](#page-146-3) & replace [\(size\\_type](#page-146-4) pos1, [size\\_type](#page-146-4) n1, [StringView](#page-145-5) sv);

sv the StringView

pos1 index into \*this where replacement will start n1 index into sv from where to start reading

<span id="page-150-1"></span>**[SWS\_CORE\_03313]**{DRAFT} **Definition of API function ara::core::Basic**

[BasicString](#page-146-3) & replace [\(size\\_type](#page-146-4) pos1, [size\\_type](#page-146-4) n1, const T &t, [size\\_](#page-146-4)

pos1 index into \*this before where replacement will start n1 number of chars to replace from \*this + pos1

pos2 index into t from where to start reading

n2 number of chars to read from t + pos2

151 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Symbol:* replace(size\_type pos1, size\_type n1, const T &t, size\_type pos2, size\_type n2=npos)

[type](#page-146-4) pos2, [size\\_type](#page-146-4) n2=npos); *Template param:* T a type that is implicitly convertible to StringView

t an instance of T

*Return value:* BasicString & \*this

*Description:* Insertion of implicit StringView.

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Return value:* BasicString & \*this

*Description:* Replacement with StringView.

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Syntax:* template <typename T>

*Return value:* BasicString & \*this

*Description:* Replacement with implicit StringView.

*Exception Safety:* not exception safe

*Exception Safety:* not exception safe

*Symbol:* replace(size\_type pos1, size\_type n1, StringView sv)

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::replace** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::replace** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

<span id="page-151-1"></span>**[SWS\_CORE\_03314]**{DRAFT} **Definition of API function ara::core::Basic**

*Syntax:* [BasicString](#page-146-3) & replace (const\_iterator i1, const\_iterator i2, [String](#page-145-5)

<span id="page-151-0"></span>**[SWS\_CORE\_03301]**{DRAFT} **Definition of API function ara::core::Basic**

<span id="page-151-2"></span>**[SWS\_CORE\_03315]**{DRAFT} **Definition of API function ara::core::Basic**

pos index into \*this from where to start searching *Return value:* size\_type index of the first character of the found substring, or npos if no such substring is found

152 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* [size\\_type](#page-146-4) find [\(StringView](#page-145-5) sv, [size\\_type](#page-146-4) pos=0) const noexcept;

i1 iterator pointing into \*this to where replacement will start i2 iterator pointing into \*this to where replacement will end

**String::replace** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* replace(const\_iterator i1, const\_iterator i2, StringView sv)

sv the StringView

[View](#page-145-5) sv);

*Description:* Replacement of iterator range with StringView.

*Syntax:* operator StringView () const noexcept;

*Return value:* StringView a StringView

*Description:* Implicit conversion to StringView.

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* find(StringView sv, size\_type pos=0)

*Parameters (in):* sv the StringView

*Description:* Find the first substring equal to the given StringView.

*Return value:* BasicString & \*this

*Exception Safety:* not exception safe

**String::operator StringView** d

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3) *Symbol:* operator StringView()

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::find** d

<span id="page-152-0"></span>**[SWS\_CORE\_03316]**{DRAFT} **Definition of API function ara::core::Basic**

*Syntax:* [size\\_type](#page-146-4) rfind [\(StringView](#page-145-5) sv, [size\\_type](#page-146-4) pos=npos) const noexcept;

pos index into \*this from where to start searching *Return value:* size\_type index of the first character of the found substring, or npos if no such substring is found

<span id="page-152-1"></span>**[SWS\_CORE\_03317]**{DRAFT} **Definition of API function ara::core::Basic**

pos index into \*this from where to start searching *Return value:* size\_type index of the found character, or npos if no such character is found

<span id="page-152-2"></span>**[SWS\_CORE\_03318]**{DRAFT} **Definition of API function ara::core::Basic**

*Syntax:* [size\\_type](#page-146-4) find\_last\_of [\(StringView](#page-145-5) sv, [size\\_type](#page-146-4) pos=npos) const

*Description:* Find the last character equal to one of the characters in the given StringView.

pos index into \*this from where to start searching *Return value:* size\_type index of the found character, or npos if no such character is found

153 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* [size\\_type](#page-146-4) find\_first\_of [\(StringView](#page-145-5) sv, [size\\_type](#page-146-4) pos=0) const

*Description:* Find the first character equal to one of the characters in the given StringView.

**String::rfind** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::find\_first\_of** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::find\_last\_of** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* find\_last\_of(StringView sv, size\_type pos=npos)

noexcept; *Parameters (in):* sv the StringView

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* find\_first\_of(StringView sv, size\_type pos=0)

noexcept; *Parameters (in):* sv the StringView

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* rfind(StringView sv, size\_type pos=npos)

*Parameters (in):* sv the StringView

*Description:* Find the last substring equal to the given StringView.

<span id="page-153-0"></span>**[SWS\_CORE\_03319]**{DRAFT} **Definition of API function ara::core::Basic**

*Syntax:* [size\\_type](#page-146-4) find\_first\_not\_of [\(StringView](#page-145-5) sv, [size\\_type](#page-146-4) pos=0) const

*Description:* Find the first character that is not one of the characters in the given StringView.

pos index into \*this from where to start searching *Return value:* size\_type index of the found character, or npos if no such character is found

<span id="page-153-1"></span>**[SWS\_CORE\_03320]**{DRAFT} **Definition of API function ara::core::Basic**

*Syntax:* [size\\_type](#page-146-4) find\_last\_not\_of [\(StringView](#page-145-5) sv, [size\\_type](#page-146-4) pos=npos) const

*Description:* Find the last character that is not one of the characters in the given StringView.

pos index into \*this from where to start searching *Return value:* size\_type index of the found character, or npos if no such character is found

<span id="page-153-2"></span>**[SWS\_CORE\_03321]**{DRAFT} **Definition of API function ara::core::Basic**

154 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**String::find\_first\_not\_of** d

*Kind:* function

*Exception Safety:* noexcept

**String::find\_last\_not\_of** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3) *Symbol:* compare(StringView sv)

*Description:* Compare with a StringView.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::compare** d

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* find\_last\_not\_of(StringView sv, size\_type pos=npos)

*Syntax:* int compare [\(StringView](#page-145-5) sv) const noexcept;

*Return value:* int as per description of std::string::compare

*Parameters (in):* sv the StringView

noexcept; *Parameters (in):* sv the StringView

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Symbol:* find\_first\_not\_of(StringView sv, size\_type pos=0)

noexcept; *Parameters (in):* sv the StringView

<span id="page-154-1"></span>**[SWS\_CORE\_03322]**{DRAFT} **Definition of API function ara::core::Basic**

*Syntax:* int compare [\(size\\_type](#page-146-4) pos1, [size\\_type](#page-146-4) n1, [StringView](#page-145-5) sv) const;

sv the StringView *Return value:* int as per description of std::string::compare

pos1 index into \*this from where to start comparing n1 number of chars at \*this + pos1 to compare

<span id="page-154-2"></span>**[SWS\_CORE\_03323]**{DRAFT} **Definition of API function ara::core::Basic**

*Symbol:* compare(size\_type pos1, size\_type n1, const T &t, size\_type pos2, size\_type n2=npos)

pos1 index into \*this from where to start comparing n1 number of chars at \*this + pos1 to compare

pos2 index into t from where to start reading

n2 number of chars to read from t + pos2

<span id="page-154-0"></span>**[SWS\_CORE\_03296]**{DRAFT} **Definition of API function ara::core::swap** d

[size\\_type](#page-146-4) n2=npos) const;

t an instance of T

*Return value:* int as per description of std::string::compare

*Symbol:* swap(BasicString< Allocator > &lhs, BasicString< Allocator > &rhs)

*Template param:* Allocator the allocator to use for any memory allocations

5

155 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

int compare [\(size\\_type](#page-146-4) pos1, [size\\_type](#page-146-4) n1, const T &t, [size\\_type](#page-146-4) pos2,

void swap [\(BasicString<](#page-146-3) Allocator > &lhs, [BasicString<](#page-146-3) Allocator >

**String::compare** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**String::compare** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Exception Safety:* not exception safe

*Description:* Compare with a StringView.

*Header file:* #include "ara/core/string.h" *Scope:* [class ara::core::BasicString](#page-146-3)

*Syntax:* template <typename T>

*Exception Safety:* not exception safe

*Description:* Compare with an implicit StringView.

*Header file:* #include "ara/core/string.h" *Scope:* namespace ara::core

*Syntax:* template <typename Allocator>

*Parameters (in):* lhs the first BasicString

&rhs);

*Symbol:* compare(size\_type pos1, size\_type n1, StringView sv)

4

This section describes the [ara::core::Span](#page-156-3) type that constitutes a view over a contiguous sequence of objects, the storage of which is owned by another object.

This specification is based on the draft standard of std::span in revision N4835 (sec-

• The type alias Span::index\_type has been renamed into Span::

• Some compile-time checks are now being imposed on implementations, following

• All symbols from section 22.7.3.8 (span.tuple) have been omitted, following the

• The std::array-based constructors have been made more flexible, following

• Constructors have been added that take a [ara::core::Array](#page-123-4), with semantics

• A number of non-member MakeSpan factory function overloads have been

156 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

that are the same as those of the constructors that take a std::array.

rhs the second BasicString

<span id="page-155-1"></span>**[SWS\_CORE\_03001]**{DRAFT} **Definition of API type ara::core::String** d

*Return value:* None

*Kind:* type alias

<span id="page-155-2"></span>*Symbol:* String

<span id="page-155-0"></span>**8.1.14 Span data type**

*Description:* String type.

*Header file:* #include "ara/core/string.h" *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

added.

*Exception Safety:* not exception safe

*Description:* Exchange the state of lhs with that of rhs.

*Syntax:* using String = BasicString<>;

tion 22.7), but has been adapted in several ways:

size\_type, following the P1872R0 proposal.

the proposed resolution of LWG issue 3103.

the proposed resolution of LWG issue 3255.

proposed resolution of LWG issue 3212.

<span id="page-156-1"></span>**[SWS\_CORE\_01901]**{DRAFT} **Definition of API variable ara::core::dynamic\_ex-**

*Syntax:* constexpr std::size\_t dynamic\_extent = std::numeric\_limits<std::size\_

The constant is always set to std::numeric\_limits<std::size\_t>::max().

the extent to use for this Span

<span id="page-156-4"></span>The type T is required to be a complete object type that is not an abstract class type.

<span id="page-156-2"></span>**[SWS\_CORE\_01911]**{DRAFT} **Definition of API type ara::core::Span::element\_**

157 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-156-0"></span>**[SWS\_CORE\_01900]**{DRAFT} **Definition of API class ara::core::Span** d

*Syntax:* template <typename T, std::size\_t Extent = dynamic\_extent>

<span id="page-156-3"></span>class Span {...};

std::size\_t Extent = dynamic\_extent

*Description:* A view over a contiguous sequence of objects.

*Template param:* typename T the type of elements in the Span

**tent** d

*Kind:* variable

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* class

*Symbol:* Span

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* type alias

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* element\_type

*Syntax:* using element\_type = T;

*Description:* Alias for the type of elements in this Span.

**type** d

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core *Symbol:* dynamic\_extent *Type:* std::size\_t

*Header file:* #include "ara/core/span.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core

t>::max(); *Description:* A constant for creating Spans with dynamic sizes.

<span id="page-157-0"></span>**[SWS\_CORE\_01912]**{DRAFT} **Definition of API type ara::core::Span::value\_type**

*Syntax:* using value\_type = typename std::remove\_cv<element\_type>::type;

*Description:* Alias for the type of parameters that indicate a size or a number of values.

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Span.

<span id="page-157-2"></span>**[SWS\_CORE\_01915]**{DRAFT} **Definition of API type ara::core::Span::pointer** d

158 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-157-3"></span>**[SWS\_CORE\_01921]**{DRAFT} **Definition of API type ara::core::Span::size\_type** d

<span id="page-157-1"></span>**[SWS\_CORE\_01914]**{DRAFT} **Definition of API type ara::core::Span::difference\_**

d

*Kind:* type alias

*Symbol:* value\_type

*Kind:* type alias

<span id="page-157-5"></span>*Symbol:* size\_type

*Kind:* type alias

*Kind:* type alias

<span id="page-157-4"></span>*Symbol:* pointer

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**type** d

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* difference\_type

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Syntax:* using pointer = element\_type\*; *Description:* Alias type for a pointer to an element.

*Description:* Alias for the type of values in this Span.

*Syntax:* using size\_type = std::size\_t;

*Syntax:* using difference\_type = std::ptrdiff\_t;

<span id="page-158-2"></span>**[SWS\_CORE\_01922]**{DRAFT} **Definition of API type ara::core::Span::const\_**

<span id="page-158-0"></span>**[SWS\_CORE\_01916]**{DRAFT} **Definition of API type ara::core::Span::reference** d

<span id="page-158-3"></span>**[SWS\_CORE\_01923]**{DRAFT} **Definition of API type ara::core::Span::const\_ref-**

<span id="page-158-1"></span>**[SWS\_CORE\_01917]**{DRAFT} **Definition of API type ara::core::Span::iterator** d

159 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-158-5"></span>This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

**pointer** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**erence** d

*Kind:* type alias

*Kind:* type alias

<span id="page-158-4"></span>*Symbol:* reference

*Kind:* type alias

*Kind:* type alias

*Symbol:* iterator

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* const\_pointer

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* const\_reference

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Description:* The type of an iterator to elements.

ConstexprIterator.

*Syntax:* using const\_pointer = const element\_type\*;

*Description:* Alias type for a pointer to a constant element.

*Syntax:* using reference = element\_type&; *Description:* Alias type for a reference to an element.

*Syntax:* using const\_reference = const element\_type&;

*Syntax:* using iterator = <implementation-defined>;

*Description:* Alias type for a reference to a constant element.

<span id="page-159-0"></span>**[SWS\_CORE\_01918]**{DRAFT} **Definition of API type ara::core::Span::const\_iter-**

<span id="page-159-1"></span>**[SWS\_CORE\_01919]**{DRAFT} **Definition of API type ara::core::Span::reverse\_it-**

<span id="page-159-2"></span>**[SWS\_CORE\_01920]**{DRAFT} **Definition of API type ara::core::Span::const\_re-**

<span id="page-159-6"></span>*Syntax:* using const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

<span id="page-159-3"></span>**[SWS\_CORE\_01931]**{DRAFT} **Definition of API variable ara::core::Span::extent** d

160 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* using reverse\_iterator = std::reverse\_iterator<iterator>;

<span id="page-159-4"></span>This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

*Syntax:* using const\_iterator = <implementation-defined>;

**ator** d

*Kind:* type alias

*Kind:* type alias

*Kind:* type alias

*Kind:* variable

*Symbol:* extent *Type:* size\_type

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* reverse\_iterator

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* const\_reverse\_iterator

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**verse\_iterator** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**erator** d

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* const\_iterator

*Description:* The type of a const\_iterator to elements.

<span id="page-159-5"></span>ConstexprIterator.

*Description:* The type of a reverse\_iterator to elements.

*Description:* The type of a const\_reverse\_iterator to elements.

*Syntax:* static constexpr size\_type extent = Extent; *Description:* A constant reflecting the configured Extent of this Span.

<span id="page-160-0"></span>**[SWS\_CORE\_01941]**{DRAFT} **Definition of API function ara::core::Span::Span** d

<span id="page-160-1"></span>**[SWS\_CORE\_01942]**{DRAFT} **Definition of API function ara::core::Span::Span** d

count the number of elements to take from ptr

<span id="page-160-2"></span>**[SWS\_CORE\_01943]**{DRAFT} **Definition of API function ara::core::Span::Span** d

lastElem pointer to past the last element

161 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* constexpr Span [\(pointer](#page-157-4) firstElem, [pointer](#page-157-4) lastElem);

*Description:* Construct a new Span from the open range between [firstElem, lastElem).

Elem - firstElem) shall be equal to extent.

This constructor shall not participate in overload resolution unless (Extent == dynamic\_extent ||

[ptr, ptr + count) shall be a valid range. If extent is not equal to dynamic\_extent, then count shall

[firstElem, lastElem) shall be a valid range. If extent is not equal to dynamic\_extent, then (last

*Kind:* function

*Symbol:* Span()

*Exception Safety:* noexcept

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Exception Safety:* not exception safe

*Symbol:* Span(pointer firstElem, pointer lastElem)

*Parameters (in):* firstElem pointer to the first element

*Description:* Default constructor.

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Exception Safety:* not exception safe

*Symbol:* Span(pointer ptr, size\_type count)

*Parameters (in):* ptr the pointer

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Syntax:* constexpr Span () noexcept;

Extent == 0) is true.

*Syntax:* constexpr Span [\(pointer](#page-157-4) ptr, [size\\_type](#page-157-5) count);

*Description:* Construct a new Span from the given pointer and size.

be equal to Extent.

<span id="page-161-0"></span>**[SWS\_CORE\_01944]**{DRAFT} **Definition of API function ara::core::Span::Span** d

constexpr Span (element\_type(&arr)[N]) noexcept;

This constructor shall not participate in overload resolution unless:

<span id="page-161-1"></span>**[SWS\_CORE\_01953]**{DRAFT} **Definition of API function ara::core::Span::Span** d

constexpr Span (std::array< U, N > &arr) noexcept;

This constructor shall not participate in overload resolution unless:

<span id="page-161-2"></span>**[SWS\_CORE\_01954]**{DRAFT} **Definition of API function ara::core::Span::Span** d

• std::remove\_pointer\_t<decltype(std::data(arr))>(\*)[] is convertible to T(\*)[].

constexpr Span (const std::array< U, N > &arr) noexcept;

5

162 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

• std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible to T(\*)[].

• extent == dynamic\_extent || N == extent is true, and

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Symbol:* Span(const std::array< U, N > &arr)

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* arr the std::array

*Template param:* U the type of elements within the std::array

N the size of the std::array

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Symbol:* Span(std::array< U, N > &arr)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* Span(element\_type(&arr)[N]) *Syntax:* template <std::size\_t N>

*Template param:* N the size of the raw array

*Parameters (in):* arr the raw array

*Description:* Construct a new Span from the given raw array.

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* arr the std::array

*Description:* Construct a new Span from the given std::array.

*Template param:* U the type of elements within the std::array

N the size of the std::array

• extent == dynamic\_extent || N == extent is true, and

4

This constructor shall not participate in overload resolution unless:

<span id="page-162-0"></span>**[SWS\_CORE\_01945]**{DRAFT} **Definition of API function ara::core::Span::Span** d

constexpr Span [\(Array<](#page-123-4) U, N > &arr) noexcept;

This constructor shall not participate in overload resolution unless:

<span id="page-162-1"></span>**[SWS\_CORE\_01946]**{DRAFT} **Definition of API function ara::core::Span::Span** d

constexpr Span (const [Array<](#page-123-4) U, N > &arr) noexcept;

This constructor shall not participate in overload resolution unless:

163 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

• std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible to T(\*)[].

• extent == dynamic\_extent || N == extent is true, and

• std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible to T(\*)[].

• extent == dynamic\_extent || N == extent is true, and

• std::remove\_pointer\_t<decltype(std::data(arr))>(\*)[] is convertible to T(\*)[].

• extent == dynamic\_extent || N == extent is true, and

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Symbol:* Span(const Array< U, N > &arr)

*Parameters (in):* arr the array

*Syntax:* template <typename U, std::size\_t N>

*Description:* Construct a new Span from the given const Array.

*Template param:* U the type of elements within the Array

N the size of the Array

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* Span(Array< U, N > &arr)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Description:* Construct a new Span from the given const std::array.

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given Array.

*Template param:* U the type of elements within the Array

N the size of the Array

<span id="page-163-0"></span>**[SWS\_CORE\_01947]**{DRAFT} **Definition of API function ara::core::Span::Span** d

This constructor shall not participate in overload resolution unless:

• ara::core::data(cont) and ara::core::size(cont) are both well-formed, and

<span id="page-163-1"></span>**[SWS\_CORE\_01948]**{DRAFT} **Definition of API function ara::core::Span::Span** d

This constructor shall not participate in overload resolution unless:

• ara::core::data(cont) and ara::core::size(cont) are both well-formed, and

164 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

constexpr Span (const Container &cont);

• std::remove\_pointer\_t<decltype(ara::core::data(cont))>(\*)[] is convertible to T(\*)[].

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range.

• std::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible to T(\*)[].

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range.

constexpr Span (Container &cont);

• extent == dynamic\_extent is true, • Container is not a specialization of Span, • Container is not a specialization of Array, • Container is not a specialization of std::array, • std::is\_array<Container>::value is false,

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* Span(Container &cont)

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* Span(const Container &cont)

*Exception Safety:* not exception safe

*Syntax:* template <typename Container>

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Construct a new Span from the given const container.

• extent == dynamic\_extent is true, • Container is not a specialization of Span, • Container is not a specialization of Array, • Container is not a specialization of std::array, • std::is\_array<Container>::value is false,

*Syntax:* template <typename Container>

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Construct a new Span from the given container.

<span id="page-164-0"></span>**[SWS\_CORE\_01949]**{DRAFT} **Definition of API function ara::core::Span::Span** d

<span id="page-164-1"></span>**[SWS\_CORE\_01950]**{DRAFT} **Definition of API function ara::core::Span::Span** d

constexpr Span (const Span< U, N > &s) noexcept;

This constructor shall not participate in overload resolution unless:

<span id="page-164-2"></span>**[SWS\_CORE\_01951]**{DRAFT} **Definition of API function ara::core::Span::~Span** d

165 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

This ctor allows construction of a cv-qualified Span from a normal Span, and also of a dynamic\_

N the Extent of the other Span

*Syntax:* constexpr Span (const Span &other) noexcept=default;

*Template param:* U the type of elements within the other Span

extent-Span<> from a static extent-one.

• U(\*)[] is convertible to T(\*)[]

• Extent == dynamic\_extent || Extent == N is true,

*Parameters (in):* other the other instance

*Description:* Copy construct a new Span from another instance.

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* s the other Span instance

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* ~Span()

*Exception Safety:* noexcept *Description:* Destructor.

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Syntax:* ~Span () noexcept=default;

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Description:* Converting constructor.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* Span(const Span &other)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Symbol:* Span(const Span< U, N > &s)

<span id="page-165-0"></span>**[SWS\_CORE\_01952]**{DRAFT} **Definition of API function**

*Syntax:* constexpr [Span](#page-156-3) & operator= (const [Span](#page-156-3) &other) noexcept=default;

<span id="page-165-1"></span>**[SWS\_CORE\_01961]**{DRAFT} **Definition of API function ara::core::Span::first** d

constexpr [Span<](#page-156-3) [element\\_type,](#page-156-4) Count > first () const;

the subspan

The implementation shall ensure that (Count <= Extent) is true. The behavior of this function is undefined if (Count > size()).

<span id="page-165-2"></span>**[SWS\_CORE\_01962]**{DRAFT} **Definition of API function ara::core::Span::first** d

*Syntax:* constexpr [Span<](#page-156-3) [element\\_type,](#page-156-4) dynamic\_extent > first [\(size\\_type](#page-157-5) count)

the subspan

The behavior of this function is undefined if (count > size()).

166 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**ara::core::Span::operator=** d

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Symbol:* operator=(const Span &other)

*Return value:* Span & \*this

*Description:* Copy assignment operator.

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Return value:* Span< element\_type,

*Exception Safety:* not exception safe

*Syntax:* template <std::size\_t Count>

Count >

*Template param:* Count the number of elements to take over

*Description:* Return a subspan containing only the first elements of this Span.

*Parameters (in):* count the number of elements to take over

*Description:* Return a subspan containing only the first elements of this Span.

*Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* first()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* first(size\_type count)

*Return value:* Span< element\_type,

*Exception Safety:* not exception safe

const;

dynamic\_extent >

<span id="page-166-0"></span>**[SWS\_CORE\_01963]**{DRAFT} **Definition of API function ara::core::Span::last** d

constexpr [Span<](#page-156-3) [element\\_type,](#page-156-4) Count > last () const;

the subspan

The implementation shall ensure that (Count <= Extent) is true. The behavior of this function is undefined if (Count > size()).

<span id="page-166-1"></span>**[SWS\_CORE\_01964]**{DRAFT} **Definition of API function ara::core::Span::last** d

*Syntax:* constexpr [Span<](#page-156-3) [element\\_type,](#page-156-4) dynamic\_extent > last [\(size\\_type](#page-157-5) count)

The behavior of this function is undefined if (count > size()).

*Syntax:* template <std::size\_t Offset, std::size\_t Count = dynamic\_extent>

Count the number of elements to take over

the subspan

5

167 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Template param:* Offset offset into this Span from which to start

constexpr auto subspan () const -> Span< element\_type, <see below> >;

<span id="page-166-2"></span>**[SWS\_CORE\_01965]**{DRAFT} **Definition of API function**

the subspan

*Kind:* function

*Symbol:* last()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* last(size\_type count)

*Return value:* Span< element\_type,

*Exception Safety:* not exception safe

**ara::core::Span::subspan** d

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Return value:* Span< element\_type,

*Exception Safety:* not exception safe

*<see below>* >

*Kind:* function

*Symbol:* subspan()

const;

dynamic\_extent >

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Return value:* Span< element\_type,

*Exception Safety:* not exception safe

*Syntax:* template <std::size\_t Count>

Count >

*Template param:* Count the number of elements to take over

*Description:* Return a subspan containing only the last elements of this Span.

*Parameters (in):* count the number of elements to take over

*Description:* Return a subspan containing only the last elements of this Span.

4

<span id="page-167-0"></span>**[SWS\_CORE\_01966]**{DRAFT} **Definition of API function**

*Syntax:* constexpr [Span<](#page-156-3) [element\\_type,](#page-156-4) dynamic\_extent > subspan [\(size\\_type](#page-157-5) offset, [size\\_type](#page-157-5) count=dynamic\_extent) const;

count the number of elements to take over

<span id="page-167-1"></span>**[SWS\_CORE\_01967]**{DRAFT} **Definition of API function ara::core::Span::size** d

168 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

the subspan

Count != dynamic\_extent ? Count : (Extent != dynamic\_extent ? Extent - Offset : dynamic\_

The implementation shall ensure that (Offset <= Extent && (Count == dynamic\_extent || Count

The behavior of this function is undefined unless (Offset <= size() && (Count == dynamic\_extent

The behavior of this function is undefined unless (offset <= size() && (count == dynamic\_extent

The second template argument of the returned Span type is:

*Description:* Return a subspan of this Span.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* size()

*Exception Safety:* noexcept

**ara::core::Span::subspan** d

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Return value:* Span< element\_type,

*Description:* Return a subspan of this Span.

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Description:* Return the size of this Span.

*Exception Safety:* not exception safe

*Kind:* function

extent)

<= Extent - Offset)) is true.

|| Count <= size() - Offset)) is true.

*Symbol:* subspan(size\_type offset, size\_type count=dynamic\_extent)

dynamic\_extent >

*Parameters (in):* offset offset into this Span from which to start

|| count <= size() - offset)) is true.

*Syntax:* constexpr [size\\_type](#page-157-5) size () const noexcept;

*Return value:* size\_type the number of elements contained in this Span

<span id="page-168-1"></span>**[SWS\_CORE\_01968]**{DRAFT} **Definition of API function ara::core::Span::size\_**

<span id="page-168-2"></span>**[SWS\_CORE\_01969]**{DRAFT} **Definition of API function ara::core::Span::empty** d

<span id="page-168-3"></span>**[SWS\_CORE\_01970]**{DRAFT} **Definition of API function**

<span id="page-168-0"></span>**[SWS\_CORE\_01959]**{DRAFT} **Definition of API function ara::core::Span::front** d

5

169 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* bool true if this Span contains 0 elements, false otherwise

*Syntax:* constexpr [reference](#page-158-4) operator[] [\(size\\_type](#page-157-5) idx) const;

*Parameters (in):* idx the index into this Span

*Description:* Return a reference to the n-th element of this Span.

*Return value:* reference the reference

*Syntax:* constexpr [size\\_type](#page-157-5) size\_bytes () const noexcept; *Return value:* size\_type the number of bytes covered by this Span

**bytes** d

*Kind:* function

*Symbol:* size\_bytes()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* empty()

*Exception Safety:* noexcept

**ara::core::Span::operator[]** d

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3) *Symbol:* operator[](size\_type idx)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* front()

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Description:* Return whether this Span is empty.

*Description:* Return the size of this Span in bytes.

*Syntax:* constexpr bool empty () const noexcept;

4

The behavior of this function is undefined if empty() is true.

The behavior of this function is undefined if empty() is true.

<span id="page-169-1"></span>**[SWS\_CORE\_01971]**{DRAFT} **Definition of API function ara::core::Span::data** d

<span id="page-169-2"></span>**[SWS\_CORE\_01972]**{DRAFT} **Definition of API function ara::core::Span::begin** d

170 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-169-0"></span>**[SWS\_CORE\_01960]**{DRAFT} **Definition of API function ara::core::Span::back** d

*Syntax:* constexpr [reference](#page-158-4) front () const; *Return value:* reference the reference

*Description:* Return a reference to the first element of this Span.

*Syntax:* constexpr [reference](#page-158-4) back () const; *Return value:* reference the reference

*Description:* Return a reference to the last element of this Span.

*Syntax:* constexpr [pointer](#page-157-4) data () const noexcept;

*Syntax:* constexpr [iterator](#page-158-5) begin () const noexcept;

*Description:* Return an iterator pointing to the first element of this Span.

*Description:* Return a pointer to the start of the memory block covered by this Span.

*Return value:* pointer the pointer

*Return value:* iterator the iterator

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* back()

*Kind:* function

*Symbol:* data()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* begin()

*Exception Safety:* noexcept

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Exception Safety:* not exception safe

<span id="page-170-0"></span>**[SWS\_CORE\_01973]**{DRAFT} **Definition of API function ara::core::Span::end** d

<span id="page-170-1"></span>**[SWS\_CORE\_01974]**{DRAFT} **Definition of API function ara::core::Span::cbegin**

<span id="page-170-2"></span>**[SWS\_CORE\_01975]**{DRAFT} **Definition of API function ara::core::Span::cend** d

<span id="page-170-3"></span>**[SWS\_CORE\_01976]**{DRAFT} **Definition of API function ara::core::Span::rbegin** d

5

171 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Kind:* function

*Symbol:* end()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* cbegin()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* cend()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* rbegin()

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Syntax:* constexpr [iterator](#page-158-5) end () const noexcept;

*Description:* Return an iterator pointing past the last element of this Span.

*Syntax:* constexpr [const\\_iterator](#page-159-4) cbegin () const noexcept;

*Description:* Return a const\_iterator pointing to the first element of this Span.

*Syntax:* constexpr [const\\_iterator](#page-159-4) cend () const noexcept;

*Description:* Return a const\_iterator pointing past the last element of this Span.

*Syntax:* constexpr [reverse\\_iterator](#page-159-5) rbegin () const noexcept;

*Return value:* const\_iterator the const\_iterator

*Return value:* const\_iterator the const\_iterator

*Return value:* reverse\_iterator the reverse\_iterator

*Return value:* iterator the iterator

4

<span id="page-171-0"></span>**[SWS\_CORE\_01977]**{DRAFT} **Definition of API function ara::core::Span::rend** d

<span id="page-171-1"></span>**[SWS\_CORE\_01978]**{DRAFT} **Definition of API function ara::core::Span::crbegin**

<span id="page-171-2"></span>**[SWS\_CORE\_01979]**{DRAFT} **Definition of API function ara::core::Span::crend** d

Some non-member factory functions for [ara::core::Span](#page-156-3) allow to create instances without explicitly mentioning the template parameter type – this type is being deduced

172 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* constexpr [const\\_reverse\\_iterator](#page-159-6) crbegin () const noexcept;

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Span.

*Syntax:* constexpr [const\\_reverse\\_iterator](#page-159-6) crend () const noexcept;

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Span.

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Return value:* const\_reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Span.

*Syntax:* constexpr [reverse\\_iterator](#page-159-5) rend () const noexcept;

*Description:* Return a reverse\_iterator pointing past the first element of this Span.

*Return value:* reverse\_iterator the reverse\_iterator

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* rend()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* crbegin()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* crend()

*Exception Safety:* noexcept

from the functions' arguments:

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

*Header file:* #include "ara/core/span.h" *Scope:* [class ara::core::Span](#page-156-3)

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

<span id="page-172-0"></span>**[SWS\_CORE\_01990]**{DRAFT} **Definition of API function ara::core::MakeSpan** d

count the number of elements to take from ptr

<span id="page-172-1"></span>**[SWS\_CORE\_01991]**{DRAFT} **Definition of API function ara::core::MakeSpan** d

lastElem pointer to past the last element

<span id="page-172-2"></span>**[SWS\_CORE\_01992]**{DRAFT} **Definition of API function ara::core::MakeSpan** d

constexpr [Span<](#page-156-3) T, N > MakeSpan (T(&arr)[N]) noexcept;

173 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

N the size of the raw array

*Description:* Create a new Span from the open range between [firstElem, lastElem).

constexpr [Span<](#page-156-3) T > MakeSpan (T \*firstElem, T \*lastElem);

constexpr [Span<](#page-156-3) T > MakeSpan (T \*ptr, typename [Span<](#page-156-3) T >::size\_type

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core

*Syntax:* template <typename T>

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core

*Syntax:* template <typename T>

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core *Symbol:* MakeSpan(T(&arr)[N])

*Symbol:* MakeSpan(T \*firstElem, T \*lastElem)

*Template param:* T the type of elements *Parameters (in):* firstElem pointer to the first element

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of elements

*Parameters (in):* arr the raw array *Return value:* Span< T, N > the new Span

*Description:* Create a new Span from the given raw array.

*Return value:* Span< T > the new Span

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

count);

*Parameters (in):* ptr the pointer

*Return value:* Span< T > the new Span

*Template param:* T the type of elements

*Description:* Create a new Span from the given pointer and size.

*Symbol:* MakeSpan(T \*ptr, typename Span< T >::size\_type count)

<span id="page-173-0"></span>**[SWS\_CORE\_01993]**{DRAFT} **Definition of API function ara::core::MakeSpan** d

the new Span

<span id="page-173-1"></span>**[SWS\_CORE\_01994]**{DRAFT} **Definition of API function ara::core::MakeSpan** d

the new Span

These non-member functions allow to "convert" a Span<T> into a Span<Byte>, thereby gaining access to the in-memory representation of the object referenced by

Unlike std::byte from [\[9,](#page-11-10) the C++17 standard], it is implementation-defined whether [ara::core::Byte](#page-197-5) can be used for type aliasing without triggering Undefined Behavior. This may also affect [ara::core::as\\_bytes](#page-174-4) and [ara::core::as\\_](#page-174-5) [writable\\_bytes](#page-174-5) in particular. Implementations usually provide a way to make this

174 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

constexpr [Span<](#page-156-3) typename Container::value\_type > MakeSpan (Container

constexpr [Span<](#page-156-3) typename Container::value\_type const > MakeSpan (const

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core *Symbol:* MakeSpan(Container &cont)

*Return value:* Span< typename

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core

*Return value:* Span< typename

*Exception Safety:* not exception safe

*Symbol:* MakeSpan(const Container &cont) *Syntax:* template <typename Container>

const >

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

a Span instance.

*Kind:* function

*Syntax:* template <typename Container>

&cont);

*Template param:* Container the type of container *Parameters (in):* cont the container

Container::value\_type >

Container &cont); *Template param:* Container the type of container *Parameters (in):* cont the container

Container::value\_type

*Description:* Create a new Span from the given const container.

safe by loosening the aliasing restrictions of the C++ compiler.

*Description:* Create a new Span from the given container.

<span id="page-174-1"></span>**[SWS\_CORE\_01980]**{DRAFT} **Definition of API function ara::core::as\_bytes** d

[Span<](#page-156-3) const [Byte,](#page-197-5) Extent==dynamic\_extent ? dynamic\_extent

<span id="page-174-4"></span>a Span<const Byte>

:sizeof(ElementType) \*Extent > as\_bytes [\(Span<](#page-156-3) ElementType, Extent >

[Span<](#page-156-3) [Byte,](#page-197-5) Extent==dynamic\_extent ? dynamic\_extent :sizeof(Element Type) \*Extent > as\_writable\_bytes [\(Span<](#page-156-3) ElementType, Extent > s)

*Kind:* function

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core

*Return value:* Span< const Byte,

*Exception Safety:* noexcept

*Kind:* function

*Return value:* Span< Byte,

*Exception Safety:* noexcept

<span id="page-174-0"></span>**8.1.15 SteadyClock data type**

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/span.h" *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**bytes** d

*Symbol:* as\_bytes(Span< ElementType, Extent > s)

s) noexcept; *Parameters (in):* s the input Span<T>

\*Extent >

Extent==dynamic\_extent ? dynamic\_extent :sizeof(ElementType)

*Symbol:* as\_writable\_bytes(Span< ElementType, Extent > s)

Extent==dynamic\_extent ? dynamic\_extent :sizeof(ElementType)

noexcept; *Parameters (in):* s the input Span<T>

\*Extent >

*Header file:* #include "ara/core/steady\_clock.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* template <typename ElementType, std::size\_t Extent>

*Syntax:* template <typename ElementType, std::size\_t Extent>

*Description:* Return a read-only Span<Byte> over the object representation of the input Span<T>

<span id="page-174-2"></span>**[SWS\_CORE\_01981]**{DRAFT} **Definition of API function ara::core::as\_writable\_**

<span id="page-174-5"></span>a Span<Byte>

*Description:* Return a writable Span<Byte> over the object representation of the input Span<T>

<span id="page-174-3"></span>**[SWS\_CORE\_06401] Definition of API class ara::core::SteadyClock** d

5

175 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

4

<span id="page-175-4"></span>The time points of this clock cannot decrease as physical time moves forward and the time

*Scope:* namespace ara::core

*Syntax:* class SteadyClock final {...}; *Description:* This clock represents a monotonic clock.

*Header file:* #include "ara/core/steady\_clock.h" *Scope:* [class ara::core::SteadyClock](#page-175-4)

*Syntax:* using rep = std::int64\_t;

*Header file:* #include "ara/core/steady\_clock.h" *Scope:* [class ara::core::SteadyClock](#page-175-4)

*Syntax:* using period = std::nano;

*Header file:* #include "ara/core/steady\_clock.h" *Scope:* [class ara::core::SteadyClock](#page-175-4)

*Description:* std::chrono::duration<rep, period>

*Header file:* #include "ara/core/steady\_clock.h" *Scope:* [class ara::core::SteadyClock](#page-175-4)

between ticks of this clock is constant.

<span id="page-175-1"></span>**[SWS\_CORE\_06412] Definition of API type ara::core::SteadyClock::rep** d

*Description:* An arithmetic type representing the number of ticks in the clock's duration .

*Description:* A std::ratio type representing the tick period of the clock, in seconds .

*Syntax:* using duration = std::chrono::duration<rep, period>;

<span id="page-175-2"></span>**[SWS\_CORE\_06413] Definition of API type ara::core::SteadyClock::period** d

<span id="page-175-0"></span>**[SWS\_CORE\_06411] Definition of API type ara::core::SteadyClock::duration** d

<span id="page-175-3"></span>**[SWS\_CORE\_06414] Definition of API type ara::core::SteadyClock::time\_point** d

<span id="page-175-5"></span>5

176 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Symbol:* SteadyClock

*Kind:* type alias

*Kind:* type alias

*Symbol:* period

*Kind:* type alias

*Symbol:* duration

*Kind:* type alias

*Symbol:* time\_point

*Symbol:* rep

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

4 *Syntax:* using time\_point = std::chrono::time\_point<SteadyClock, duration>;

<span id="page-176-1"></span>**[SWS\_CORE\_06431] Definition of API variable ara::core::SteadyClock::is\_steady**

<span id="page-176-2"></span>**[SWS\_CORE\_06432] Definition of API function ara::core::SteadyClock::now** d

This section defines the ara::core::InstanceSpecifier type that describes the

<span id="page-176-3"></span>**[SWS\_CORE\_08001] Definition of API class ara::core::InstanceSpecifier** d

*Description:* class representing an AUTOSAR Instance Specifier, which is basically an AUTOSAR

177 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* std::chrono::time\_point<ara::core::SteadyClock>

*Syntax:* static constexpr bool is\_steady = true;

*Header file:* #include "ara/core/steady\_clock.h" *Scope:* [class ara::core::SteadyClock](#page-175-4)

*Description:* steady clock flag, always true

*Header file:* #include "ara/core/steady\_clock.h" *Scope:* [class ara::core::SteadyClock](#page-175-4)

<span id="page-176-0"></span>**8.1.16 InstanceSpecifier data type**

*Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* class InstanceSpecifier final {...};

<span id="page-176-4"></span>shortname-path wrapper.

*Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core *Symbol:* InstanceSpecifier

c*[\(RS\\_AP\\_00140,](#page-18-4) [RS\\_Main\\_00320\)](#page-19-0)*

*Syntax:* static [time\\_point](#page-175-5) now () noexcept; *Return value:* time\_point a time\_point

*Description:* Return a time\_point representing the current value of the clock.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* variable

*Symbol:* is\_steady *Type:* bool

*Kind:* function

*Symbol:* now()

*Exception Safety:* noexcept

path to a meta model element.

*Kind:* class

d

syntax rules given by SWS\_CORE\_10200 and SWS\_

<span id="page-177-0"></span>**[SWS\_CORE\_08021] Definition of API function ara::core::InstanceSpeci-**

*Parameters (in):* metaModelIdentifier string representation of a valid InstanceSpecifier, according to the

*Exceptions:* CoreException in case the given metaModelIdentifier is not a valid meta-model

<span id="page-177-1"></span>**[SWS\_CORE\_08022] Definition of API function ara::core::InstanceSpeci-**

<span id="page-177-2"></span>**[SWS\_CORE\_08023] Definition of API function ara::core::InstanceSpeci-**

178 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

CORE\_10203.

identifier/short name path.

*Syntax:* explicit InstanceSpecifier [\(StringView](#page-145-5) metaModelIdentifier);

**fier::InstanceSpecifier** d

*Kind:* function

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**fier::InstanceSpecifier** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

*Description:* Move constructor.

**fier::InstanceSpecifier** d

*Kind:* function

*Exception Safety:* not exception safe *Description:* Copy constructor.

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Description:* throwing ctor from meta-model string

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Symbol:* InstanceSpecifier(InstanceSpecifier &&other)

*Parameters (in):* other the other instance

*Symbol:* InstanceSpecifier(const InstanceSpecifier &other)

*Parameters (in):* other the other instance

*Syntax:* InstanceSpecifier (const InstanceSpecifier &other);

*Syntax:* InstanceSpecifier (InstanceSpecifier &&other) noexcept;

*Symbol:* InstanceSpecifier(StringView metaModelIdentifier)

<span id="page-178-1"></span>**[SWS\_CORE\_08024] Definition of API function ara::core::InstanceSpeci-**

<span id="page-178-2"></span>**[SWS\_CORE\_08025] Definition of API function ara::core::InstanceSpeci-**

<span id="page-178-0"></span>**[SWS\_CORE\_08029] Definition of API function ara::core::InstanceSpeci-**

179 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* [InstanceSpecifier](#page-176-4) & operator= [\(InstanceSpecifier](#page-176-4) &&other);

*Syntax:* [InstanceSpecifier](#page-176-4) & operator= (const [InstanceSpecifier](#page-176-4) &other);

**fier::operator=** d

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**fier::operator=** d

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**fier::~InstanceSpecifier** d

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

*Symbol:* ~InstanceSpecifier()

c*[\(RS\\_AP\\_00134,](#page-18-7) [RS\\_Main\\_00320\)](#page-19-0)*

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Symbol:* operator=(const InstanceSpecifier &other)

*Return value:* InstanceSpecifier & \*this

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4) *Symbol:* operator=(InstanceSpecifier &&other)

*Return value:* InstanceSpecifier & \*this

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Syntax:* ~InstanceSpecifier () noexcept;

*Description:* Move assignment operator.

*Exception Safety:* not exception safe

*Parameters (in):* other the other instance

*Description:* Copy assignment operator.

*Exception Safety:* not exception safe

*Parameters (in):* other the other instance

<span id="page-179-3"></span>syntax rules given by SWS\_CORE\_10200 and SWS\_

a Result, containing either a syntactically valid InstanceSpecifier, or

if any of the path elements of metaModelIdentifier is missing or

if the metaModelIdentifier is not a valid path to a model element

<span id="page-179-0"></span>**[SWS\_CORE\_08032] Definition of API function ara::core::InstanceSpeci-**

*Syntax:* static [Result<](#page-59-4) [InstanceSpecifier](#page-176-4) > Create [\(StringView](#page-145-5) metaModel

*Parameters (in):* metaModelIdentifier string representation of a valid InstanceSpecifier, according to the

CORE\_10203.

an ErrorCode

<span id="page-179-1"></span>**[SWS\_CORE\_08042] Definition of API function ara::core::InstanceSpeci-**

*Syntax:* bool operator== (const [InstanceSpecifier](#page-176-4) &other) const noexcept; *Parameters (in):* other InstanceSpecifier instance to compare this one with.

*Return value:* bool true in case both InstanceSpecifiers are denoting exactly the same

<span id="page-179-2"></span>**[SWS\_CORE\_08043] Definition of API function ara::core::InstanceSpeci-**

*Return value:* bool true in case this InstanceSpecifier is denoting exactly the same

5

180 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

model element, false otherwise.

model element as other, false otherwise.

contains invalid characters

**fier::Create** d

*Errors:*

*Kind:* function

*Return value:* Result< Instance

*Exception Safety:* noexcept

**fier::operator==** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**fier::operator==** d

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4) *Symbol:* Create(StringView metaModelIdentifier)

Specifier >

ModelPath

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4) *Symbol:* operator==(StringView other)

*Symbol:* operator==(const InstanceSpecifier &other)

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool operator== [\(StringView](#page-145-5) other) const noexcept; *Parameters (in):* other string representation to compare this one with.

c*[\(RS\\_Main\\_00150,](#page-18-8) [RS\\_AP\\_00137,](#page-18-9) [RS\\_AP\\_00136\)](#page-18-10)*

*Description:* Create a new instance of this class.

Identifier) noexcept;

CoreErrc::kInvalidMeta ModelShortname

CoreErrc::kInvalidMeta

4

<span id="page-180-0"></span>**[SWS\_CORE\_08044] Definition of API function ara::core::InstanceSpeci-**

*Syntax:* bool operator!= (const [InstanceSpecifier](#page-176-4) &other) const noexcept; *Parameters (in):* other InstanceSpecifier instance to compare this one with.

*Return value:* bool false in case both InstanceSpecifiers are denoting exactly the same

<span id="page-180-1"></span>**[SWS\_CORE\_08045] Definition of API function ara::core::InstanceSpeci-**

*Return value:* bool false in case this InstanceSpecifier is denoting exactly the same

<span id="page-180-2"></span>**[SWS\_CORE\_08046] Definition of API function ara::core::InstanceSpeci-**

*Syntax:* bool operator< (const [InstanceSpecifier](#page-176-4) &other) const noexcept; *Parameters (in):* other InstanceSpecifier instance to compare this one with.

*Return value:* bool true in case this InstanceSpecifier is lexically lower than other, false otherwise. 5

181 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

model element, true otherwise.

model element as other, true otherwise.

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Description:* uneq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool operator!= [\(StringView](#page-145-5) other) const noexcept; *Parameters (in):* other string representation to compare this one with.

*Description:* uneq operator to compare with other InstanceSpecifier string representation.

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**fier::operator<** d

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**fier::operator!=** d

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Symbol:* operator!=(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4) *Symbol:* operator!=(StringView other)

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Symbol:* operator<(const InstanceSpecifier &other)

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**fier::operator!=** d

string is only guaranteed for the lifetime of the underlying string of

the StringView passed to the constructor.

4

<span id="page-181-0"></span>**[SWS\_CORE\_08041] Definition of API function ara::core::InstanceSpecifier::To**

*Return value:* StringView stringified form of InstanceSpecifier. Lifetime of the underlying

<span id="page-181-1"></span>**[SWS\_CORE\_08081] Definition of API function ara::core::operator==** d

*Syntax:* bool operator== [\(StringView](#page-145-5) lhs, const [InstanceSpecifier](#page-176-4) &rhs)

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation equals lhs

<span id="page-181-2"></span>**[SWS\_CORE\_08082] Definition of API function ara::core::operator!=** d

*Syntax:* bool operator!= [\(StringView](#page-145-5) lhs, const [InstanceSpecifier](#page-176-4) &rhs)

5

182 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation not equals lhs

*Description:* lower than operator to compare with other InstanceSpecifier for ordering purposes (f.i. when

collecting identifiers in maps).

*Header file:* #include "ara/core/instance\_specifier.h" *Scope:* [class ara::core::InstanceSpecifier](#page-176-4)

*Header file:* #include "ara/core/instance\_specifier.h"

noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

noexcept;

*Syntax:* [StringView](#page-145-5) ToString () const noexcept;

*Description:* method to return the stringified form of InstanceSpecifier

*Symbol:* operator==(StringView lhs, const InstanceSpecifier &rhs)

*Parameters (in):* lhs stringified form of a InstanceSpecifier

*Description:* Non-member function operator== to allow StringView on lhs.

*Symbol:* operator!=(StringView lhs, const InstanceSpecifier &rhs)

*Parameters (in):* lhs stringified form of a InstanceSpecifier

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* ToString()

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Scope:* namespace ara::core

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

*Scope:* namespace ara::core

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

**String** d

4

<span id="page-182-2"></span>**[SWS\_CORE\_06561]**{DRAFT} **Definition of API function ara::core::operator==** d

*Syntax:* bool operator== (const [MemoryResource](#page-184-4) &a, const [MemoryResource](#page-184-4) &b)

b right side of the camparision *Return value:* bool true if the two instances compare equal, false otherwise

*Description:* This function behaves the same as the corresponding std::pmr::operator== function.

<span id="page-182-1"></span>**[SWS\_CORE\_06560]**{DRAFT} **Definition of API function ara::core::operator==** d

*Symbol:* operator==(const PolymorphicAllocator< T1 > &a, const PolymorphicAllocator< T2 > &b)

[PolymorphicAllocator<](#page-191-4) T2 > &b) noexcept;

b right side of the camparision *Return value:* bool true if the two instances compare equal, false otherwise

*Description:* This function behaves the same as the corresponding std::pmr::operator== function.

<span id="page-182-3"></span>**[SWS\_CORE\_06562]**{DRAFT} **Definition of API function ara::core::NewDeleteRe-**

5

183 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

bool operator== (const [PolymorphicAllocator<](#page-191-4) T1 > &a, const

*Description:* Non-member function operator!= to allow StringView on lhs.

*Symbol:* operator==(const MemoryResource &a, const MemoryResource &b)

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**source** d

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Scope:* namespace ara::core

<span id="page-182-0"></span>**8.1.17 Polymorphic Memory Resources**

*Header file:* #include "ara/core/memory\_resource.h"

noexcept;

*Header file:* #include "ara/core/memory\_resource.h"

*Syntax:* template <class T1, class T2>

*Header file:* #include "ara/core/memory\_resource.h"

*Parameters (in):* a left side of the comparision

*Parameters (in):* a left side of the comparision

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

4

*Return value:* MemoryResource \* a pointer to a MemoryResource that uses the global operator new

<span id="page-183-0"></span>**[SWS\_CORE\_06563]**{DRAFT} **Definition of API function ara::core::NullMemory**

<span id="page-183-1"></span>**[SWS\_CORE\_06564]**{DRAFT} **Definition of API function ara::core::SetDefaultRe-**

*Syntax:* MemoryResource \* SetDefaultResource (MemoryResource \*r) noexcept;

<span id="page-183-2"></span>**[SWS\_CORE\_06565]**{DRAFT} **Definition of API function ara::core::GetDefaultRe-**

5

184 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

and operator delete to allocate memory.

*Syntax:* MemoryResource \* NewDeleteResource () noexcept;

*Description:* This function behaves the same as the corresponding std::pmr function.

*Syntax:* MemoryResource \* NullMemoryResource () noexcept;

*Description:* This function behaves the same as the corresponding std::pmr function.

*Symbol:* NewDeleteResource()

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Scope:* namespace ara::core *Symbol:* GetDefaultResource()

*Return value:* MemoryResource \* –

*Scope:* namespace ara::core

*Return value:* MemoryResource \* –

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**source** d

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**source** d

*Scope:* namespace ara::core *Symbol:* NullMemoryResource()

*Return value:* MemoryResource \* –

*Header file:* #include "ara/core/memory\_resource.h"

*Header file:* #include "ara/core/memory\_resource.h"

*Symbol:* SetDefaultResource(MemoryResource \*r)

*Header file:* #include "ara/core/memory\_resource.h"

r –

*Description:* This function behaves the same as the corresponding std::pmr function.

*Syntax:* MemoryResource \* GetDefaultResource () noexcept;

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Resource** d

4

<span id="page-184-1"></span>**[SWS\_CORE\_06500]**{DRAFT} **Definition of API class ara::core::MemoryResource**

*Description:* Provides ara::core specific MemoryResources derived from std::pmr::memory\_resource.

<span id="page-184-2"></span>**[SWS\_CORE\_06501]**{DRAFT} **Definition of API function ara::core::MemoryRe-**

<span id="page-184-3"></span>**[SWS\_CORE\_06502]**{DRAFT} **Definition of API function ara::core::MemoryRe-**

185 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

This function behaves the same as the corresponding std::pmr::memory\_resource function.

This function behaves the same as the corresponding std::pmr::memory\_resource function.

*Description:* This function behaves the same as the corresponding std::pmr function.

*Exception Safety:* noexcept

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-184-0"></span>**8.1.17.1 MemoryResource data type**

*Header file:* #include "ara/core/memory\_resource.h"

*Syntax:* class MemoryResource {...};

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MemoryResource](#page-184-4)

*Syntax:* MemoryResource ()=default;

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MemoryResource](#page-184-4)

*Description:* Default copy constructor.

*Symbol:* MemoryResource(const MemoryResource &other)

*Parameters (in):* other the other instance

*Syntax:* MemoryResource (const MemoryResource &other)=default;

*Forwarding header file:* #include "ara/core/core\_fwd.h"

<span id="page-184-4"></span>*Scope:* namespace ara::core *Symbol:* MemoryResource

**source::MemoryResource** d

*Symbol:* MemoryResource()

*Description:* Default constructor.

**source::MemoryResource** d

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

<span id="page-185-1"></span>**[SWS\_CORE\_06506]**{DRAFT} **Definition of API function ara::core::MemoryRe-**

<span id="page-185-2"></span>**[SWS\_CORE\_06507]**{DRAFT} **Definition of API function ara::core::MemoryRe-**

*Syntax:* [MemoryResource](#page-184-4) & operator= (const [MemoryResource](#page-184-4) &other)=default;

<span id="page-185-0"></span>**[SWS\_CORE\_06503]**{DRAFT} **Definition of API function ara::core::MemoryRe-**

*Syntax:* ARA\_COMPILER\_DEFINED\_NODISCARD void \* allocate (std::size\_t bytes, std::size\_t alignment=max\_align) noexcept;

error like failed allocation is indicated by a returned nullptr.

186 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

alignment defined the alignement of the allocated memory

specified alignment; or nullptr.

This function behaves the same as the corresponding std::pmr::memory\_resource function. Any

allocated storage with a size of at least bytes bytes, aligned to the

This function behaves the same as the corresponding std::pmr::memory\_resource function.

This function behaves the same as the corresponding std::pmr::memory\_resource function.

**source::~MemoryResource** d

*Symbol:* ~MemoryResource()

*Exception Safety:* not exception safe

*Description:* destructor

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**source::allocate** d

*Kind:* function

*Return value:* ARA\_COMPILER\_

*Description:* Allocates storage.

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

void \*

**source::operator=** d

*Kind:* function

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MemoryResource](#page-184-4)

*Syntax:* virtual ~MemoryResource ();

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MemoryResource](#page-184-4)

*Symbol:* operator=(const MemoryResource &other)

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MemoryResource](#page-184-4)

*Symbol:* allocate(std::size\_t bytes, std::size\_t alignment=max\_align)

DEFINED\_NODISCARD

*Parameters (in):* bytes size of at bytes to be at least allocated

*Return value:* MemoryResource & – *Description:* Copy assignment operator.

*Parameters (in):* other the other instance

*Kind:* function

<span id="page-186-1"></span>**[SWS\_CORE\_06504]**{DRAFT} **Definition of API function ara::core::MemoryRe-**

p points to the storage to be deallocated bytes size of at bytes to be dellocated

<span id="page-186-2"></span>**[SWS\_CORE\_06505]**{DRAFT} **Definition of API function ara::core::MemoryRe-**

<span id="page-186-3"></span>**[SWS\_CORE\_06520]**{DRAFT} **Definition of API class ara::core::MonotonicBuffer**

<span id="page-186-4"></span>5

187 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* bool is\_equal (const [MemoryResource](#page-184-4) &other) const noexcept;

*Return value:* bool true if the instances compare equal, false otherwise

*Parameters (in):* other points to the storage to be compared

*Description:* compare for equality with another memory\_resource

<span id="page-186-0"></span>**8.1.17.2 MonotonicBufferResource data type**

*Header file:* #include "ara/core/memory\_resource.h"

*Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core *Symbol:* MonotonicBufferResource

alignment defined the alignement of the allocated memory

This function behaves the same as the corresponding std::pmr::memory\_resource function. Any

This function behaves the same as the corresponding std::pmr::memory\_resource function.

**source::deallocate** d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**source::is\_equal** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Resource** d

*Kind:* class

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Description:* Deallocates storage.

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MemoryResource](#page-184-4)

error is silently ignored.

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MemoryResource](#page-184-4) *Symbol:* is\_equal(const MemoryResource &other)

*Symbol:* deallocate(void \*p, std::size\_t bytes, std::size\_t alignment=max\_align) *Syntax:* void deallocate (void \*p, std::size\_t bytes, std::size\_t alignment=max\_align) noexcept;

4

*Description:* Provides ara::core specific MonotonicBufferResource derived from std::pmr::monotonic\_buffer\_

<span id="page-187-0"></span>**[SWS\_CORE\_06521]**{DRAFT} **Definition of API function ara::core::Monotonic**

*Syntax:* explicit MonotonicBufferResource (MemoryResource \*upstream) noexcept;

<span id="page-187-1"></span>**[SWS\_CORE\_06522]**{DRAFT} **Definition of API function ara::core::Monotonic**

*Symbol:* MonotonicBufferResource(std::size\_t initial\_size, MemoryResource \*upstream)

*Syntax:* MonotonicBufferResource (std::size\_t initial\_size, MemoryResource

<span id="page-187-2"></span>**[SWS\_CORE\_06523]**{DRAFT} **Definition of API function ara::core::Monotonic**

5

188 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

*Syntax:* class MonotonicBufferResource : public MemoryResource {...};

*Base class:* MemoryResource

*Visibility:* private

*Kind:* function

*Exception Safety:* noexcept *Description:* constructor

*Kind:* function

*Exception Safety:* noexcept *Description:* constructor

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

resource.

**BufferResource::MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

function.

**BufferResource::MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

*DIRECTION NOT* initial\_size – *DEFINED* upstream –

function.

**BufferResource::MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

\*upstream) noexcept;

*Symbol:* MonotonicBufferResource(MemoryResource \*upstream)

upstream –

4 *Symbol:* MonotonicBufferResource(void \*buffer, std::size\_t buffer\_size, MemoryResource \*upstream) *Syntax:* MonotonicBufferResource (void \*buffer, std::size\_t buffer\_size, Memory

<span id="page-188-0"></span>**[SWS\_CORE\_06524]**{DRAFT} **Definition of API function ara::core::Monotonic**

<span id="page-188-1"></span>**[SWS\_CORE\_06525]**{DRAFT} **Definition of API function ara::core::Monotonic**

189 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* explicit MonotonicBufferResource (std::size\_t initial\_size);

initial\_size –

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

Resource \*upstream) noexcept;

buffer – buffer\_size –

upstream –

function.

**BufferResource::MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

*Syntax:* MonotonicBufferResource ();

function.

**BufferResource::MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4) *Symbol:* MonotonicBufferResource(std::size\_t initial\_size)

function.

*Symbol:* MonotonicBufferResource()

*Exception Safety:* not exception safe *Description:* constructor

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* not exception safe *Description:* constructor

*Exception Safety:* noexcept *Description:* constructor

*Kind:* function

<span id="page-189-0"></span>**[SWS\_CORE\_06526]**{DRAFT} **Definition of API function ara::core::Monotonic**

*Syntax:* MonotonicBufferResource (void \*buffer, std::size\_t buffer\_size);

<span id="page-189-1"></span>**[SWS\_CORE\_06527]**{DRAFT} **Definition of API function ara::core::Monotonic**

*Syntax:* MonotonicBufferResource (const MonotonicBufferResource &)=delete;

<span id="page-189-2"></span>**[SWS\_CORE\_06528]**{DRAFT} **Definition of API function ara::core::Monotonic**

190 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

**BufferResource::MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

*DIRECTION NOT* buffer – *DEFINED* buffer\_size –

function.

**BufferResource::MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

function.

**BufferResource::~MonotonicBufferResource** d

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

function.

*Syntax:* virtual ~MonotonicBufferResource ();

*Symbol:* ~MonotonicBufferResource()

*Exception Safety:* not exception safe *Description:* Deconstructor.

*Description:* Deleted copy constructor.

*Exception Safety:* not exception safe *Description:* Default constructor.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* function

*Symbol:* MonotonicBufferResource(void \*buffer, std::size\_t buffer\_size)

*Symbol:* MonotonicBufferResource(const MonotonicBufferResource &)

*Kind:* function

<span id="page-190-0"></span>**[SWS\_CORE\_06529]**{DRAFT} **Definition of API function ara::core::Monotonic**

*Syntax:* [MonotonicBufferResource](#page-186-4) & operator= (const [MonotonicBufferResource](#page-186-4)

<span id="page-190-1"></span>**[SWS\_CORE\_06530]**{DRAFT} **Definition of API function ara::core::Monotonic**

*Description:* This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

<span id="page-190-2"></span>**[SWS\_CORE\_06531]**{DRAFT} **Definition of API function ara::core::Monotonic**

*Description:* This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

191 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* MemoryResource \* upstream\_resource () const noexcept;

This function behaves the same as the corresponding std::pmr::monotonic\_buffer\_resource

**BufferResource::operator=** d

*Description:* Deleted copy operator.

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4) *Symbol:* operator=(const MonotonicBufferResource &)

&)=delete;

function.

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

*Syntax:* void release () noexcept;

function.

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::MonotonicBufferResource](#page-186-4)

**BufferResource::upstream\_resource** d

*Return value:* MemoryResource \* –

function.

*Symbol:* upstream\_resource()

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**BufferResource::release** d

*Kind:* function

*Symbol:* release()

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-191-0"></span>**8.1.17.3 PolymorphicAllocator data type**

*Header file:* #include "ara/core/memory\_resource.h"

*Syntax:* template <class Tp = ara::core::Byte>

*Template param:* Tp = ara::core::Byte the type of values

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4) *Symbol:* PolymorphicAllocator(MemoryResource \*r)

*Syntax:* PolymorphicAllocator (MemoryResource \*r) noexcept;

r –

*Syntax:* PolymorphicAllocator () noexcept;

<span id="page-191-4"></span>class PolymorphicAllocator {...};

*Forwarding header file:* #include "ara/core/core\_fwd.h"

*Scope:* namespace ara::core *Symbol:* PolymorphicAllocator

**Allocator::PolymorphicAllocator** d

*Symbol:* PolymorphicAllocator()

**Allocator::PolymorphicAllocator** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

**cator** d

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-191-1"></span>**[SWS\_CORE\_06540]**{DRAFT} **Definition of API class ara::core::PolymorphicAllo-**

*Description:* Provides ara::core specific PolymorphicAllocator derived from std::pmr::polymorphic\_allocator.

<span id="page-191-2"></span>**[SWS\_CORE\_06541]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-191-3"></span>**[SWS\_CORE\_06542]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

192 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-192-0"></span>**[SWS\_CORE\_06543]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Syntax:* PolymorphicAllocator (const PolymorphicAllocator &other)=default;

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-192-1"></span>**[SWS\_CORE\_06544]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-192-2"></span>**[SWS\_CORE\_06546]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

193 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* PolymorphicAllocator (PolymorphicAllocator &&other) noexcept;

PolymorphicAllocator (const PolymorphicAllocator< U > &other)

**Allocator::PolymorphicAllocator** d

**Allocator::PolymorphicAllocator** d

*Syntax:* template <class U>

**Allocator::PolymorphicAllocator** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

noexcept;

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

*Symbol:* PolymorphicAllocator(PolymorphicAllocator &&other)

other –

*Symbol:* PolymorphicAllocator(const PolymorphicAllocator &other)

other –

*Symbol:* PolymorphicAllocator(const PolymorphicAllocator< U > &other)

other –

*Kind:* function

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-193-0"></span>**[SWS\_CORE\_06547]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Syntax:* ARA\_COMPILER\_DEFINED\_NODISCARD Tp \* allocate (std::size\_t n) noexcept;

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-193-1"></span>**[SWS\_CORE\_06549]**{DRAFT} **Definition of API function ara::core::Polymorphic**

nbytes, std::size\_t alignment=alignof(std::max\_align\_t)) noexcept;

ARA\_COMPILER\_DEFINED\_NODISCARD T \* allocate\_object (std::size\_t n=1)

*Symbol:* allocate\_bytes(std::size\_t nbytes, std::size\_t alignment=alignof(std::max\_align\_t)) *Syntax:* ARA\_COMPILER\_DEFINED\_NODISCARD void \* allocate\_bytes (std::size\_t

–

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-193-2"></span>**[SWS\_CORE\_06551]**{DRAFT} **Definition of API function ara::core::Polymorphic**

5

194 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

–

**Allocator::allocate** d

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Symbol:* allocate(std::size\_t n)

*Return value:* ARA\_COMPILER\_

*Exception Safety:* noexcept

**Allocator::allocate\_bytes** d

*Kind:* function

Tp \*

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

DEFINED\_NODISCARD

*DIRECTION NOT* nbytes – *DEFINED* alignment –

void \*

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4) *Symbol:* allocate\_object(std::size\_t n=1) *Syntax:* template <class T>

noexcept;

n –

*Return value:* ARA\_COMPILER\_

*Exception Safety:* noexcept

**Allocator::allocate\_object** d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

n –

DEFINED\_NODISCARD

4

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-194-2"></span>**[SWS\_CORE\_06555]**{DRAFT} **Definition of API function ara::core::Polymorphic**

void construct (T \*p, Args &&... args);

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-194-0"></span>**[SWS\_CORE\_06548]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-194-1"></span>**[SWS\_CORE\_06550]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Symbol:* deallocate\_bytes(void \*p, std::size\_t nbytes, std::size\_t alignment=alignof(std::max\_align\_t)) 5

195 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

–

*Return value:* ARA\_COMPILER\_

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Allocator::construct** d

*Kind:* function

*Return value:* None

**Allocator::deallocate** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

**Allocator::deallocate\_bytes** d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Exception Safety:* not exception safe

T \*

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4) *Symbol:* construct(T \*p, Args &&... args)

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4) *Symbol:* deallocate(Tp \*p, std::size\_t n)

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

*DIRECTION NOT* p – *DEFINED* <sup>n</sup> –

*Syntax:* void deallocate (Tp \*p, std::size\_t n) noexcept;

*DIRECTION NOT* p – *DEFINED* args –

*Syntax:* template <class T, class... Args>

DEFINED\_NODISCARD

4

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-195-0"></span>**[SWS\_CORE\_06552]**{DRAFT} **Definition of API function ara::core::Polymorphic**

void deallocate\_object (T \*p, std::size\_t n=1) noexcept;

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-195-1"></span>**[SWS\_CORE\_06554]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

196 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

void delete\_object (T \*p) noexcept;

p –

*Syntax:* void deallocate\_bytes (void \*p, std::size\_t nbytes, std::size\_t alignment=alignof(std::max\_align\_t)) noexcept;

> p – nbytes –

> alignment –

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Return value:* None *Exception Safety:* noexcept

**Allocator::deallocate\_object** d

*Syntax:* template <class T>

*DIRECTION NOT* p – *DEFINED* <sup>n</sup> –

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4) *Symbol:* deallocate\_object(T \*p, std::size\_t n=1)

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

**Allocator::delete\_object** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Symbol:* delete\_object(T \*p) *Syntax:* template <class T>

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

<span id="page-196-2"></span>**[SWS\_CORE\_06556]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-196-1"></span>**[SWS\_CORE\_06553]**{DRAFT} **Definition of API function ara::core::Polymorphic**

–

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

<span id="page-196-0"></span>**[SWS\_CORE\_06545]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

197 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Syntax:* [PolymorphicAllocator](#page-191-4) & operator= (const [PolymorphicAllocator](#page-191-4)

ARA\_COMPILER\_DEFINED\_NODISCARD T \* new\_object (CtorArgs &&... ctor\_

**Allocator::destroy** d

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**Allocator::operator=** d

*Kind:* function

*Kind:* function

*Return value:* None

**Allocator::new\_object** d

*Kind:* function

*Return value:* ARA\_COMPILER\_

*Exception Safety:* noexcept

T \*

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4) *Symbol:* operator=(const PolymorphicAllocator &)

&)=delete;

*Symbol:* destroy(T \*p)

*Syntax:* template <class T>

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4) *Symbol:* new\_object(CtorArgs &&... ctor\_args)

*Syntax:* template <class T, class... CtorArgs>

ctor\_args –

DEFINED\_NODISCARD

args) noexcept;

void destroy (T \*p);

p –

<span id="page-197-4"></span>**[SWS\_CORE\_06557]**{DRAFT} **Definition of API function ara::core::Polymorphic**

*Description:* This function behaves the same as the corresponding std::pmr::polymorphic\_allocator function.

The exact setup of this type is implementation-defined; the specifications in section

The data types ara::core::in\_place\_t, ara::core::in\_place\_type\_t, and ara::core::in\_place\_index\_t are disambiguation tags that can be passed to certain constructors of ara::core::Optional and ara::core::Variant to indicate that the contained type shall be constructed in-place, i.e. without any copy

They are equivalent to std::in\_place\_t, std::in\_place\_type\_t, and std:: in\_place\_index\_t from [\[9\]](#page-11-10). All these symbols are provided here in order to give the necessary support for implementing ara::core::Optional and ara::core:: Variant in a way that is highly compatible with the corresponding classes from [\[9,](#page-11-10) the

198 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Allocator::resource** d

*Kind:* function

*Symbol:* resource()

*Exception Safety:* noexcept

<span id="page-197-0"></span>**8.1.18 Generic helpers**

<span id="page-197-1"></span>**8.1.18.1 ara::core::Byte**

*Kind:* type alias

<span id="page-197-5"></span>*Symbol:* Byte

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

operation taking place.

C++17 standard].

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core

*Description:* A non-integral binary type.

<span id="page-197-2"></span>**8.1.18.2 In-place disambiguation tags**

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/memory\_resource.h" *Scope:* [class ara::core::PolymorphicAllocator](#page-191-4)

[7.2.4.3.5](#page-43-2) (["Byte"](#page-43-2)) define the expected behavior.

*Return value:* MemoryResource \* –

*Syntax:* MemoryResource \* resource () const noexcept;

<span id="page-197-3"></span>**[SWS\_CORE\_04200] Definition of API type ara::core::Byte** d

*Syntax:* using Byte = <implementation-defined>;

<span id="page-198-0"></span>**8.1.18.2.1 in\_place\_t tag**

*Header file:* #include "ara/core/utility.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* struct in\_place\_t {...};

*Description:* Denote an operation to be performed in-place.

copying taking place.

*Scope:* namespace ara::core

*Kind:* struct

*Symbol:* in\_place\_t

*Kind:* function

*Symbol:* in\_place\_t()

*Kind:* variable

*Symbol:* in\_place *Type:* in\_place\_t

*Description:* Default constructor.

*Header file:* #include "ara/core/utility.h" *Scope:* [struct ara::core::in\\_place\\_t](#page-198-4)

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core

*Syntax:* explicit in\_place\_t ()=default;

*Syntax:* constexpr in\_place\_t in\_place; *Description:* The singleton instance of in\_place\_t.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

d

<span id="page-198-1"></span>**[SWS\_CORE\_04011] Definition of API class ara::core::in\_place\_t** d

<span id="page-198-4"></span>An instance of this type can be passed to certain constructors of ara::core::Optional to denote the intention that construction of the contained type shall be done in-place, i.e. without any

<span id="page-198-2"></span>**[SWS\_CORE\_04012] Definition of API function ara::core::in\_place\_t::in\_place\_t**

199 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-198-3"></span>**[SWS\_CORE\_04013] Definition of API variable ara::core::in\_place** d

<span id="page-199-0"></span>**8.1.18.2.2 in\_place\_type\_t tag**

*Header file:* #include "ara/core/utility.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* template <typename T>

*Template param:* typename T –

taking place.

*Syntax:* explicit in\_place\_type\_t ()=default;

*Template param:* typename T the type to address

*Description:* The singleton instances (one for each T) of in\_place\_type\_t.

*Scope:* namespace ara::core *Symbol:* in\_place\_type\_t

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**place\_type\_t** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Kind:* variable

*Header file:* #include "ara/core/utility.h" *Scope:* [struct ara::core::in\\_place\\_type\\_t](#page-199-4)

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* in\_place\_type *Type:* in\_place\_type\_t< T > *Syntax:* template <typename T>

*Symbol:* in\_place\_type\_t()

*Description:* Default constructor.

<span id="page-199-1"></span>**[SWS\_CORE\_04021] Definition of API class ara::core::in\_place\_type\_t** d

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any copying

<span id="page-199-2"></span>**[SWS\_CORE\_04022] Definition of API function ara::core::in\_place\_type\_t::in\_**

<span id="page-199-3"></span>**[SWS\_CORE\_04023] Definition of API variable ara::core::in\_place\_type** d

constexpr in\_place\_type\_t<T> in\_place\_type;

200 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-199-4"></span>struct in\_place\_type\_t {...};

*Description:* Denote a type-distinguishing operation to be performed in-place.

<span id="page-200-0"></span>**8.1.18.2.3 in\_place\_index\_t tag**

*Header file:* #include "ara/core/utility.h" *Forwarding header file:* #include "ara/core/core\_fwd.h"

*Syntax:* template <std::size\_t I>

*Template param:* std::size\_t I –

taking place.

*Syntax:* explicit in\_place\_index\_t ()=default;

*Scope:* namespace ara::core *Symbol:* in\_place\_index\_t

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

**place\_index\_t** d

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

contiguous containers.

*Kind:* function

*Kind:* variable

*Header file:* #include "ara/core/utility.h" *Scope:* [struct ara::core::in\\_place\\_index\\_t](#page-200-5)

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* in\_place\_index *Type:* in\_place\_index\_t< I >

*Syntax:* template <std::size\_t I>

<span id="page-200-1"></span>**8.1.18.3 Non-member container access**

*Template param:* std::size\_t I the index to address

*Description:* The singleton instances (one for each I) of in\_place\_index\_t.

*Symbol:* in\_place\_index\_t()

*Description:* Default constructor.

<span id="page-200-2"></span>**[SWS\_CORE\_04031] Definition of API class ara::core::in\_place\_index\_t** d

<span id="page-200-3"></span>**[SWS\_CORE\_04032] Definition of API function ara::core::in\_place\_index\_t::in\_**

<span id="page-200-4"></span>**[SWS\_CORE\_04033] Definition of API variable ara::core::in\_place\_index** d

constexpr in\_place\_index\_t<I> in\_place\_index {};

These non-member functions allow uniform access to the data and size properties of

201 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any copying

<span id="page-200-5"></span>struct in\_place\_index\_t {...};

*Description:* Denote an index-distinguishing operation to be performed in-place.

They are equivalent to std::data, std::size, and std::empty from [\[9\]](#page-11-10).

constexpr auto data (Container &c) -> decltype(c.data());

constexpr auto data (const Container &c) -> decltype(c.data());

<span id="page-201-0"></span>**[SWS\_CORE\_04110] Definition of API function ara::core::data** d

*Return value:* decltype(c.data()) a pointer to the first element of the container

<span id="page-201-1"></span>**[SWS\_CORE\_04111] Definition of API function ara::core::data** d

*Return value:* decltype(c.data()) a pointer to the first element of the container

<span id="page-201-2"></span>**[SWS\_CORE\_04112] Definition of API function ara::core::data** d

*Return value:* T \* a pointer to the first element of the array

*Description:* Return a const\_pointer to the block of memory that contains the elements of a container.

constexpr T \* data (T(&array)[N]) noexcept;

*Description:* Return a pointer to the block of memory that contains the elements of a raw array.

N the number of elements in the array

202 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Description:* Return a pointer to the block of memory that contains the elements of a container.

*Kind:* function

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* data(Container &c)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* data(const Container &c)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* data(T(&array)[N])

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

<span id="page-202-0"></span>**[SWS\_CORE\_04113] Definition of API function ara::core::data** d

*Template param:* E the type of elements in the std::initializer\_list

<span id="page-202-1"></span>**[SWS\_CORE\_04120] Definition of API function ara::core::size** d

<span id="page-202-2"></span>**[SWS\_CORE\_04121] Definition of API function ara::core::size** d

*Return value:* const E \* a pointer to the first element of the std::initializer\_list

*Description:* Return a pointer to the block of memory that contains the elements of a std::initializer\_list.

*Parameters (in):* il the std::initializer\_list

constexpr const E \* data (std::initializer\_list< E > il) noexcept;

constexpr auto size (const Container &c) -> decltype(c.size());

constexpr std::size\_t size (const T(&array)[N]) noexcept;

N the number of elements in the array

203 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* size(const Container &c)

*Exception Safety:* not exception safe

*Description:* Return the size of a container.

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* size(const T(&array)[N])

*Description:* Return the size of a raw array.

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array *Return value:* std::size\_t the size of the array, i.e. N

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container *Return value:* decltype(c.size()) the size of the container

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core

*Symbol:* data(std::initializer\_list< E > il) *Syntax:* template <typename E>

<span id="page-203-0"></span>**[SWS\_CORE\_04130] Definition of API function ara::core::empty** d

*Return value:* decltype(c.empty()) true if the container is empty, false otherwise

<span id="page-203-1"></span>**[SWS\_CORE\_04131] Definition of API function ara::core::empty** d

<span id="page-203-2"></span>**[SWS\_CORE\_04132] Definition of API function ara::core::empty** d

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* bool true if the std::initializer\_list is empty, false otherwise

204 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

constexpr bool empty (const T(&array)[N]) noexcept;

As raw arrays cannot have zero elements in C++, this function always returns false.

constexpr bool empty (std::initializer\_list< E > il) noexcept;

N the number of elements in the array

constexpr auto empty (const Container &c) -> decltype(c.empty());

*Kind:* function

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* empty(const Container &c)

*Exception Safety:* not exception safe

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core *Symbol:* empty(const T(&array)[N])

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Header file:* #include "ara/core/utility.h" *Scope:* namespace ara::core

*Symbol:* empty(std::initializer\_list< E > il) *Syntax:* template <typename E>

*Parameters (in):* il the std::initializer\_list

*Description:* Return whether the given std::initializer\_list is empty.

c*[\(RS\\_AP\\_00130\)](#page-14-5)*

*Syntax:* template <typename Container>

*Description:* Return whether the given container is empty.

*Syntax:* template <typename T, std::size\_t N>

*Parameters (in):* array the raw array

*Description:* Return whether the given raw array is empty.

*Return value:* bool false

*Template param:* T the type of array elements

*Template param:* Container a type with a empty() method *Parameters (in):* c an instance of Container

<span id="page-204-0"></span>**8.1.19 Initialization and Shutdown**

*Header file:* #include "ara/core/initialization.h"

*Syntax:* [Result<](#page-59-4) void > Initialize () noexcept;

*Description:* (Pre-)Initialization of the ARA Framework.

completed.

*Header file:* #include "ara/core/initialization.h"

*Description:* Shutdown of the ARA Framework.

started.

<span id="page-204-1"></span>**8.1.20 Abnormal process termination**

*Syntax:* [Result<](#page-59-4) void > Deinitialize () noexcept;

*Scope:* namespace ara::core

*Scope:* namespace ara::core

Applications.

*Kind:* function

*Symbol:* Initialize()

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* Deinitialize()

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00011\)](#page-18-5)*

c*[\(RS\\_Main\\_00011\)](#page-18-5)*

This section describes the non-member initialization and shutdown functions that initialize resp. deinitialize data structures and threads of the AUTOSAR Runtime for Adaptive

<span id="page-204-2"></span>**[SWS\_CORE\_10001]**{DRAFT} **Definition of API function ara::core::Initialize** d

*Return value:* Result< void > a Result with an error code, in case an error occurred

<span id="page-204-3"></span>**[SWS\_CORE\_10002]**{DRAFT} **Definition of API function ara::core::Deinitialize** d

This section describes the APIs that constitute the explicit abnormal termination facility.

205 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

*Return value:* Result< void > a Result with an error code, in case an error occurred

<span id="page-204-4"></span>Prior to this call, interaction with the ARA is not allowed with the exception of types intended to be used independently of initialization as defined in [\[SWS\\_CORE\\_15002\]](#page-46-1). It is strongly recommended to make this call in a place where it is guaranteed that static initialization has

<span id="page-204-5"></span>After this call, no interaction with the ARA is allowed with the exception of types intended to be used independently of initialization as defined in [\[SWS\\_CORE\\_15002\]](#page-46-1). As a prerequisite to calling this API it is expected that the use of ARA interfaces is completed (with the given exceptions). It is strongly recommended to make this call in a place where it is guaranteed that the static initialization has completed and destruction of statically initialized data has not yet

<span id="page-205-2"></span>**[SWS\_CORE\_00053]**{DRAFT} **Definition of API function ara::core::AbortHandler**

as base type for a type alias, which is defined in SWS\_CORE\_00050.

This declaration exists only for providing a function type that includes "noexcept" and that acts

This compensates for the fact that the C++ standard (up to and including C++14) prohibits that

**Prototype** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00132\)](#page-18-11)*

c*[\(RS\\_AP\\_00132\)](#page-18-11)*

*Kind:* type alias

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

c*[\(RS\\_AP\\_00132\)](#page-18-11)*

*Header file:* #include "ara/core/abort.h" *Scope:* namespace ara::core *Symbol:* AbortHandler

*Header file:* #include "ara/core/abort.h" *Scope:* namespace ara::core

*Symbol:* SetAbortHandler(AbortHandler handler)

*Description:* The type of a handler for SetAbortHandler().

*Header file:* #include "ara/core/abort.h" *Scope:* namespace ara::core *Symbol:* AbortHandlerPrototype()

*Syntax:* void AbortHandlerPrototype () noexcept;

*Description:* A function declaration with the correct prototype for SetAbortHandler().

<span id="page-205-4"></span>"noexcept" appears in an alias-declaration. There is no implementation of this function.

<span id="page-205-0"></span>**[SWS\_CORE\_00050] Definition of API type ara::core::AbortHandler** d

*Syntax:* using AbortHandler = decltype(&AbortHandlerPrototype);

<span id="page-205-1"></span>**[SWS\_CORE\_00051] Definition of API function ara::core::SetAbortHandler** d

*Syntax:* [AbortHandler](#page-205-4) SetAbortHandler [\(AbortHandler](#page-205-4) handler) noexcept;

*Description:* Add a custom Abort handler function and return the most recently added one.

*Return value:* AbortHandler the most recently installed Abort handler (or nullptr if none was installed)

206 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-205-3"></span>By setting nullptr, the implementation may restore the default handler instead; this will remove all

This function can be called from multiple threads simultaneously; these calls are performed in an

*Parameters (in):* handler a custom Abort handler (or nullptr)

previously installed handlers.

implementation-defined sequence.

<span id="page-206-2"></span>**[SWS\_CORE\_00054]**{DRAFT} **Definition of API function ara::core::AddAbortHan-**

*Return value:* bool true if the given handler was successfully installed; false otherwise

would be exceeded, or if nullptr is passed to this function Implementations support at least 8 AbortHandlers.

<span id="page-206-0"></span>void Abort (const Args &... args) noexcept;

*Parameters (in):* args custom texts to be added in the log message being output

207 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

<span id="page-206-3"></span>false is returned when either the implementation-defined limit for number of abort handlers

This function will never return to its caller. The stack is not unwound: destructors of variables

Calling this function is ill-formed if any of the arguments is not convertible to ara::core::String

**dler** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* thread-safe

*Header file:* #include "ara/core/abort.h" *Scope:* namespace ara::core *Symbol:* Abort(const Args &... args)

*Description:* Abort the current operation.

View.

c*[\(RS\\_AP\\_00127,](#page-14-6) [RS\\_AP\\_00132,](#page-18-11) [RS\\_AP\\_00136\)](#page-18-10)*

*Syntax:* template <typename... Args>

c*[\(RS\\_AP\\_00132\)](#page-18-11)*

*Header file:* #include "ara/core/abort.h" *Scope:* namespace ara::core

*Symbol:* AddAbortHandler(AbortHandler handler)

*Description:* Add a custom Abort handler function.

*Parameters (in):* handler a custom Abort handler

*Syntax:* bool AddAbortHandler [\(AbortHandler](#page-205-4) handler) noexcept;

<span id="page-206-1"></span>**[SWS\_CORE\_00052] Definition of API function ara::core::Abort** d

*Template param:* Args... the types of arguments given to this function

with automatic storage duration are not called.

<span id="page-207-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

*Class* **ApApplicationErrorDomain**

*Aggregated by* ARPackage.element

*Class* **ImplementationDataType**

C-code.

*Aggregated by* ARPackage.element

*Element*, *Referrable*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

namespace (ordered)

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

<span id="page-207-1"></span>**Tags:** atp.recommendedPackage=ApplicationErrorDomains

*Note* This meta-class represents the ability to define a global error domain for an ApApplicationError.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

value PositiveUnlimitedInteger 0..1 attr This attribute identifies the error category.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

SymbolProps \* aggr This aggregation defines the namespace of the Ap

<span id="page-207-2"></span>**Table A.1: ApApplicationErrorDomain**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

5

208 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

ApplicationErrorDomain

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.2: ImplementationDataType**

209 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

DataType.

definitions.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

*Class* **ImplementationDataType**

<span id="page-209-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapter [8](#page-48-0) (["API specification"](#page-48-0)))

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

[ara::core::Initialize](#page-204-4) and [ara::core::Deinitialize](#page-204-5) initialize and deinitialize other Functional Clusters as necessary for the particular implementation. All Functional Clusters where this is necessary thus need to provide internal interfaces for

210 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

provider. Additional interfaces, parameters and return values can be added.

<span id="page-209-1"></span>**B.1 Overview**

<span id="page-209-2"></span>**B.2 Interface Tables**

<span id="page-209-3"></span>**B.2.1 Functional Cluster initialization**

their initialization and deinitialization.

might depend e.g. on the used Operating System.

can also be used for interaction between Functional Clusters.

<span id="page-210-0"></span>**C History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R22-11.**

**Number Heading**

[\[SWS\\_CORE\\_06521\]](#page-187-0)

[\[SWS\\_CORE\\_06522\]](#page-187-1)

[\[SWS\\_CORE\\_06523\]](#page-187-2)

[\[SWS\\_CORE\\_06524\]](#page-188-0)

[\[SWS\\_CORE\\_06525\]](#page-188-1)

[\[SWS\\_CORE\\_06526\]](#page-189-0)

[\[SWS\\_CORE\\_06527\]](#page-189-1)

<span id="page-210-2"></span>**C.1.1 Added Specification Items in R23-11**

[\[SWS\\_CORE\\_00774\]](#page-66-2) Definition of API function ara::core::Result::operator\* [\[SWS\\_CORE\\_00775\]](#page-68-2) Definition of API function ara::core::Result::Value [\[SWS\\_CORE\\_00776\]](#page-69-3) Definition of API function ara::core::Result::Error

[\[SWS\\_CORE\\_01273\]](#page-132-1) Definition of API function ara::core::Array::at [\[SWS\\_CORE\\_01274\]](#page-132-2) Definition of API function ara::core::Array::at

BufferResource

BufferResource

BufferResource

BufferResource

BufferResource

BufferResource

BufferResource

[\[SWS\\_CORE\\_06500\]](#page-184-1) Definition of API class ara::core::MemoryResource

[\[SWS\\_CORE\\_00876\]](#page-82-2) Definition of API function ara::core::Result< void, E >::Error

[\[SWS\\_CORE\\_06503\]](#page-185-0) Definition of API function ara::core::MemoryResource::allocate [\[SWS\\_CORE\\_06504\]](#page-186-1) Definition of API function ara::core::MemoryResource::deallocate [\[SWS\\_CORE\\_06505\]](#page-186-2) Definition of API function ara::core::MemoryResource::is\_equal

[\[SWS\\_CORE\\_06507\]](#page-185-2) Definition of API function ara::core::MemoryResource::operator=

[\[SWS\\_CORE\\_06520\]](#page-186-3) Definition of API class ara::core::MonotonicBufferResource

[\[SWS\\_CORE\\_06501\]](#page-184-2) Definition of API function ara::core::MemoryResource::MemoryResource [\[SWS\\_CORE\\_06502\]](#page-184-3) Definition of API function ara::core::MemoryResource::MemoryResource

[\[SWS\\_CORE\\_06506\]](#page-185-1) Definition of API function ara::core::MemoryResource::~MemoryResource

5

211 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

Definition of API function ara::core::MonotonicBufferResource::Monotonic

Definition of API function ara::core::MonotonicBufferResource::Monotonic

Definition of API function ara::core::MonotonicBufferResource::Monotonic

Definition of API function ara::core::MonotonicBufferResource::Monotonic

Definition of API function ara::core::MonotonicBufferResource::Monotonic

Definition of API function ara::core::MonotonicBufferResource::Monotonic

Definition of API function ara::core::MonotonicBufferResource::Monotonic

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-210-1"></span>**C.1 Specification Item History of this document compared to**

4

[\[SWS\\_CORE\\_06529\]](#page-190-0) Definition of API function ara::core::MonotonicBufferResource::operator= [\[SWS\\_CORE\\_06530\]](#page-190-1) Definition of API function ara::core::MonotonicBufferResource::release

[\[SWS\\_CORE\\_06545\]](#page-196-0) Definition of API function ara::core::PolymorphicAllocator::operator=

[\[SWS\\_CORE\\_06547\]](#page-193-0) Definition of API function ara::core::PolymorphicAllocator::allocate [\[SWS\\_CORE\\_06548\]](#page-194-0) Definition of API function ara::core::PolymorphicAllocator::deallocate [\[SWS\\_CORE\\_06549\]](#page-193-1) Definition of API function ara::core::PolymorphicAllocator::allocate\_bytes [\[SWS\\_CORE\\_06550\]](#page-194-1) Definition of API function ara::core::PolymorphicAllocator::deallocate\_bytes [\[SWS\\_CORE\\_06551\]](#page-193-2) Definition of API function ara::core::PolymorphicAllocator::allocate\_object [\[SWS\\_CORE\\_06552\]](#page-195-0) Definition of API function ara::core::PolymorphicAllocator::deallocate\_object

[\[SWS\\_CORE\\_06553\]](#page-196-1) Definition of API function ara::core::PolymorphicAllocator::new\_object [\[SWS\\_CORE\\_06554\]](#page-195-1) Definition of API function ara::core::PolymorphicAllocator::delete\_object [\[SWS\\_CORE\\_06555\]](#page-194-2) Definition of API function ara::core::PolymorphicAllocator::construct [\[SWS\\_CORE\\_06556\]](#page-196-2) Definition of API function ara::core::PolymorphicAllocator::destroy [\[SWS\\_CORE\\_06557\]](#page-197-4) Definition of API function ara::core::PolymorphicAllocator::resource

Definition of API function ara::core::MonotonicBufferResource::~Monotonic

Definition of API function ara::core::MonotonicBufferResource::upstream\_

Definition of API function ara::core::PolymorphicAllocator::Polymorphic

Definition of API function ara::core::PolymorphicAllocator::Polymorphic

Definition of API function ara::core::PolymorphicAllocator::Polymorphic

Definition of API function ara::core::PolymorphicAllocator::Polymorphic

Definition of API function ara::core::PolymorphicAllocator::Polymorphic

**Number Heading**

BufferResource

[\[SWS\\_CORE\\_06540\]](#page-191-1) Definition of API class ara::core::PolymorphicAllocator

resource

Allocator

Allocator

Allocator

Allocator

Allocator

[\[SWS\\_CORE\\_06560\]](#page-182-1) Definition of API function ara::core::operator== [\[SWS\\_CORE\\_06561\]](#page-182-2) Definition of API function ara::core::operator==

[\[SWS\\_CORE\\_11950\]](#page-45-1) MemoryResource base behavior [\[SWS\\_CORE\\_11951\]](#page-45-2) MemoryResource error behavior

[\[SWS\\_CORE\\_06562\]](#page-182-3) Definition of API function ara::core::NewDeleteResource [\[SWS\\_CORE\\_06563\]](#page-183-0) Definition of API function ara::core::NullMemoryResource [\[SWS\\_CORE\\_06564\]](#page-183-1) Definition of API function ara::core::SetDefaultResource [\[SWS\\_CORE\\_06565\]](#page-183-2) Definition of API function ara::core::GetDefaultResource

[\[SWS\\_CORE\\_11952\]](#page-45-3) Resolution of macro ARA\_COMPILER\_DEFINED\_NODISCARD

**Table C.1: Added Specification Items in R23-11**

212 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_06528\]](#page-189-2)

[\[SWS\\_CORE\\_06531\]](#page-190-2)

[\[SWS\\_CORE\\_06541\]](#page-191-2)

[\[SWS\\_CORE\\_06542\]](#page-191-3)

[\[SWS\\_CORE\\_06543\]](#page-192-0)

[\[SWS\\_CORE\\_06544\]](#page-192-1)

[\[SWS\\_CORE\\_06546\]](#page-192-2)

[\[SWS\\_CORE\\_15005\]](#page-46-0) [\[SWS\\_CORE\\_90021\]](#page-22-1) [\[SWS\\_CORE\\_90022\]](#page-22-2)

<span id="page-212-0"></span>**C.1.2 Changed Specification Items in R23-11**

[\[SWS\\_CORE\\_00122\]](#page-48-5) Definition of API type ara::core::ErrorDomain::CodeType

[\[SWS\\_CORE\\_00151\]](#page-51-2) Definition of API function ara::core::ErrorDomain::Id [\[SWS\\_CORE\\_00152\]](#page-52-0) Definition of API function ara::core::ErrorDomain::Name

[\[SWS\\_CORE\\_00326\]](#page-102-0) Definition of API function ara::core::Future::get [\[SWS\\_CORE\\_00328\]](#page-103-1) Definition of API function ara::core::Future::wait [\[SWS\\_CORE\\_00329\]](#page-103-2) Definition of API function ara::core::Future::wait\_for [\[SWS\\_CORE\\_00330\]](#page-104-0) Definition of API function ara::core::Future::wait\_until [\[SWS\\_CORE\\_00331\]](#page-104-1) Definition of API function ara::core::Future::then [\[SWS\\_CORE\\_00332\]](#page-106-1) Definition of API function ara::core::Future::is\_ready [\[SWS\\_CORE\\_00333\]](#page-101-1) Definition of API function ara::core::Future::~Future [\[SWS\\_CORE\\_00336\]](#page-102-1) Definition of API function ara::core::Future::GetResult

[\[SWS\\_CORE\\_00337\]](#page-105-0) Definition of API function ara::core::Future::then

[\[SWS\\_CORE\\_00400\]](#page-95-2) Definition of API enum ara::core::future\_errc

[\[SWS\\_CORE\\_00571\]](#page-55-3) Definition of API function ara::core::operator== [\[SWS\\_CORE\\_00572\]](#page-56-1) Definition of API function ara::core::operator!= [\[SWS\\_CORE\\_00711\]](#page-59-3) Definition of API type ara::core::Result::value\_type [\[SWS\\_CORE\\_00712\]](#page-60-0) Definition of API type ara::core::Result::error\_type [\[SWS\\_CORE\\_00721\]](#page-60-1) Definition of API function ara::core::Result::Result [\[SWS\\_CORE\\_00722\]](#page-60-2) Definition of API function ara::core::Result::Result [\[SWS\\_CORE\\_00723\]](#page-60-3) Definition of API function ara::core::Result::Result [\[SWS\\_CORE\\_00724\]](#page-61-0) Definition of API function ara::core::Result::Result [\[SWS\\_CORE\\_00725\]](#page-61-1) Definition of API function ara::core::Result::Result [\[SWS\\_CORE\\_00726\]](#page-61-2) Definition of API function ara::core::Result::Result

[\[SWS\\_CORE\\_00444\]](#page-98-1) Definition of API function ara::core::FutureErrorDomain::ThrowAsException

5

213 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_00519\]](#page-55-2) Definition of API function ara::core::ErrorCode::ThrowAsException

[\[SWS\\_CORE\\_00343\]](#page-114-0) Definition of API function ara::core::Promise::operator= [\[SWS\\_CORE\\_00344\]](#page-115-0) Definition of API function ara::core::Promise::get\_future [\[SWS\\_CORE\\_00345\]](#page-115-1) Definition of API function ara::core::Promise::set\_value [\[SWS\\_CORE\\_00346\]](#page-116-0) Definition of API function ara::core::Promise::set\_value [\[SWS\\_CORE\\_00349\]](#page-114-1) Definition of API function ara::core::Promise::~Promise [\[SWS\\_CORE\\_00353\]](#page-116-1) Definition of API function ara::core::Promise::SetError [\[SWS\\_CORE\\_00354\]](#page-117-0) Definition of API function ara::core::Promise::SetError [\[SWS\\_CORE\\_00355\]](#page-117-1) Definition of API function ara::core::Promise::SetResult [\[SWS\\_CORE\\_00356\]](#page-118-1) Definition of API function ara::core::Promise::SetResult

[\[SWS\\_CORE\\_00123\]](#page-49-0) Definition of API type ara::core::ErrorDomain::SupportDataType

[\[SWS\\_CORE\\_00154\]](#page-52-2) Definition of API function ara::core::ErrorDomain::ThrowAsException

**Number Heading**

4

[\[SWS\\_CORE\\_00731\]](#page-62-0) Definition of API function ara::core::Result::FromValue [\[SWS\\_CORE\\_00732\]](#page-62-1) Definition of API function ara::core::Result::FromValue [\[SWS\\_CORE\\_00733\]](#page-62-2) Definition of API function ara::core::Result::FromValue [\[SWS\\_CORE\\_00734\]](#page-63-0) Definition of API function ara::core::Result::FromError [\[SWS\\_CORE\\_00735\]](#page-63-1) Definition of API function ara::core::Result::FromError [\[SWS\\_CORE\\_00736\]](#page-63-2) Definition of API function ara::core::Result::FromError [\[SWS\\_CORE\\_00741\]](#page-64-0) Definition of API function ara::core::Result::operator= [\[SWS\\_CORE\\_00742\]](#page-64-1) Definition of API function ara::core::Result::operator= [\[SWS\\_CORE\\_00743\]](#page-64-2) Definition of API function ara::core::Result::EmplaceValue [\[SWS\\_CORE\\_00744\]](#page-65-0) Definition of API function ara::core::Result::EmplaceError

[\[SWS\\_CORE\\_00745\]](#page-65-1) Definition of API function ara::core::Result::Swap [\[SWS\\_CORE\\_00751\]](#page-65-2) Definition of API function ara::core::Result::HasValue [\[SWS\\_CORE\\_00752\]](#page-66-0) Definition of API function ara::core::Result::operator bool [\[SWS\\_CORE\\_00753\]](#page-66-1) Definition of API function ara::core::Result::operator\* [\[SWS\\_CORE\\_00754\]](#page-67-0) Definition of API function ara::core::Result::operator-> [\[SWS\\_CORE\\_00755\]](#page-67-1) Definition of API function ara::core::Result::Value [\[SWS\\_CORE\\_00756\]](#page-68-0) Definition of API function ara::core::Result::Value [\[SWS\\_CORE\\_00757\]](#page-68-1) Definition of API function ara::core::Result::Error [\[SWS\\_CORE\\_00758\]](#page-69-0) Definition of API function ara::core::Result::Error [\[SWS\\_CORE\\_00759\]](#page-67-2) Definition of API function ara::core::Result::operator\* [\[SWS\\_CORE\\_00761\]](#page-70-0) Definition of API function ara::core::Result::ValueOr [\[SWS\\_CORE\\_00762\]](#page-71-0) Definition of API function ara::core::Result::ValueOr [\[SWS\\_CORE\\_00763\]](#page-71-1) Definition of API function ara::core::Result::ErrorOr [\[SWS\\_CORE\\_00764\]](#page-71-2) Definition of API function ara::core::Result::ErrorOr [\[SWS\\_CORE\\_00765\]](#page-72-0) Definition of API function ara::core::Result::CheckError [\[SWS\\_CORE\\_00766\]](#page-72-1) Definition of API function ara::core::Result::ValueOrThrow

[\[SWS\\_CORE\\_00767\]](#page-73-0) Definition of API function ara::core::Result::Resolve [\[SWS\\_CORE\\_00768\]](#page-73-1) Definition of API function ara::core::Result::Bind

[\[SWS\\_CORE\\_01265\]](#page-131-1) Definition of API function ara::core::Array::operator[] [\[SWS\\_CORE\\_01266\]](#page-131-2) Definition of API function ara::core::Array::operator[]

[\[SWS\\_CORE\\_00770\]](#page-69-1) Definition of API function ara::core::Result::Ok [\[SWS\\_CORE\\_00771\]](#page-69-2) Definition of API function ara::core::Result::Ok [\[SWS\\_CORE\\_00772\]](#page-70-1) Definition of API function ara::core::Result::Err [\[SWS\\_CORE\\_00773\]](#page-70-2) Definition of API function ara::core::Result::Err

[\[SWS\\_CORE\\_00769\]](#page-72-2) Definition of API function ara::core::Result::ValueOrThrow

[\[SWS\\_CORE\\_00853\]](#page-81-0) Definition of API function ara::core::Result< void, E >::operator\* [\[SWS\\_CORE\\_00855\]](#page-81-1) Definition of API function ara::core::Result< void, E >::Value [\[SWS\\_CORE\\_00857\]](#page-81-2) Definition of API function ara::core::Result< void, E >::Error [\[SWS\\_CORE\\_00858\]](#page-82-0) Definition of API function ara::core::Result< void, E >::Error

5

214 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

4

[\[SWS\\_CORE\\_05244\]](#page-93-2) Definition of API function ara::core::CoreErrorDomain::ThrowAsException

[\[SWS\\_CORE\\_06226\]](#page-108-1) Definition of API function ara::core::Future< void, E >::get [\[SWS\\_CORE\\_06228\]](#page-109-1) Definition of API function ara::core::Future< void, E >::wait [\[SWS\\_CORE\\_06229\]](#page-110-0) Definition of API function ara::core::Future< void, E >::wait\_for [\[SWS\\_CORE\\_06230\]](#page-110-1) Definition of API function ara::core::Future< void, E >::wait\_until [\[SWS\\_CORE\\_06231\]](#page-111-0) Definition of API function ara::core::Future< void, E >::then [\[SWS\\_CORE\\_06232\]](#page-112-0) Definition of API function ara::core::Future< void, E >::is\_ready [\[SWS\\_CORE\\_06233\]](#page-107-1) Definition of API function ara::core::Future< void, E >::~Future [\[SWS\\_CORE\\_06236\]](#page-109-2) Definition of API function ara::core::Future< void, E >::GetResult

[\[SWS\\_CORE\\_06237\]](#page-111-1) Definition of API function ara::core::Future< void, E >::then

[\[SWS\\_CORE\\_10001\]](#page-204-2) Definition of API function ara::core::Initialize [\[SWS\\_CORE\\_10002\]](#page-204-3) Definition of API function ara::core::Deinitialize

<span id="page-214-0"></span>**C.1.3 Deleted Specification Items in R23-11**

**Number Heading**

[SWS\_CORE\_08101] [SWS\_CORE\_08111] [SWS\_CORE\_08121] [SWS\_CORE\_08122] [SWS\_CORE\_08123] [SWS\_CORE\_08124] [SWS\_CORE\_08125] [SWS\_CORE\_08126] [SWS\_CORE\_08127] [SWS\_CORE\_08128]

[\[SWS\\_CORE\\_06343\]](#page-120-0) Definition of API function ara::core::Promise< void, E >::operator= [\[SWS\\_CORE\\_06344\]](#page-121-0) Definition of API function ara::core::Promise< void, E >::get\_future [\[SWS\\_CORE\\_06345\]](#page-121-1) Definition of API function ara::core::Promise< void, E >::set\_value [\[SWS\\_CORE\\_06349\]](#page-119-1) Definition of API function ara::core::Promise< void, E >::~Promise [\[SWS\\_CORE\\_06353\]](#page-121-2) Definition of API function ara::core::Promise< void, E >::SetError [\[SWS\\_CORE\\_06354\]](#page-122-0) Definition of API function ara::core::Promise< void, E >::SetError [\[SWS\\_CORE\\_06355\]](#page-122-1) Definition of API function ara::core::Promise< void, E >::SetResult [\[SWS\\_CORE\\_06356\]](#page-123-3) Definition of API function ara::core::Promise< void, E >::SetResult

[\[SWS\\_CORE\\_15002\]](#page-46-1) Special ara::core types to be used independently of initialization

**Table C.2: Changed Specification Items in R23-11**

5

215 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

4

[SWS\_CORE\_15001] Handling of interaction with the ARA of an un-/deinitialized runtime

**Table C.3: Deleted Specification Items in R23-11**

<span id="page-215-0"></span>**C.2 Specification Item History of this document compared to**

5

216 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[SWS\_CORE\_08129] [SWS\_CORE\_08141] [SWS\_CORE\_08180] [SWS\_CORE\_08181] [SWS\_CORE\_08182] [SWS\_CORE\_08183] [SWS\_CORE\_08184] [SWS\_CORE\_08185] [SWS\_CORE\_08186] [SWS\_CORE\_08187] [SWS\_CORE\_08188] [SWS\_CORE\_08189] [SWS\_CORE\_08190] [SWS\_CORE\_08191] [SWS\_CORE\_08192] [SWS\_CORE\_08193] [SWS\_CORE\_08194] [SWS\_CORE\_08195] [SWS\_CORE\_08196] [SWS\_CORE\_08197] [SWS\_CORE\_08198] [SWS\_CORE\_08199]

[SWS\_CORE\_90020]

**AUTOSAR R21-11.**

**Number Heading**

[\[SWS\\_CORE\\_00054\]](#page-206-2) [\[SWS\\_CORE\\_00615\]](#page-57-1) [\[SWS\\_CORE\\_00616\]](#page-57-2) [\[SWS\\_CORE\\_00617\]](#page-57-3)

<span id="page-215-1"></span>**C.2.1 Added Specification Items in R22-11**

4

**Table C.4: Added Specification Items in R22-11**

5

217 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_10203\]](#page-38-5) Valid InstanceSpecifier representations - functional cluster interaction

**Number Heading**

[\[SWS\\_CORE\\_11000\]](#page-42-5) Optional base behavior [\[SWS\\_CORE\\_11300\]](#page-40-5) Vector base behavior [\[SWS\\_CORE\\_11400\]](#page-40-6) Map base behavior [\[SWS\\_CORE\\_11600\]](#page-42-6) Variant base behavior [\[SWS\\_CORE\\_11900\]](#page-43-4) Span base behavior [\[SWS\\_CORE\\_12000\]](#page-40-7) String base behavior [\[SWS\\_CORE\\_12200\]](#page-43-5) StringView base behavior

[\[SWS\\_CORE\\_90005\]](#page-21-2) Custom declarations and definitions

<span id="page-216-0"></span>**C.2.2 Changed Specification Items in R22-11**

[\[SWS\\_CORE\\_00618\]](#page-59-1) [\[SWS\\_CORE\\_03012\]](#page-146-1)

[\[SWS\\_CORE\\_90006\]](#page-21-3)

[\[SWS\\_CORE\\_00051\]](#page-205-1) [\[SWS\\_CORE\\_00052\]](#page-206-1) [\[SWS\\_CORE\\_00340\]](#page-113-1) [\[SWS\\_CORE\\_00341\]](#page-113-2) [\[SWS\\_CORE\\_00342\]](#page-113-3) [\[SWS\\_CORE\\_00343\]](#page-114-0) [\[SWS\\_CORE\\_00344\]](#page-115-0) [\[SWS\\_CORE\\_00345\]](#page-115-1) [\[SWS\\_CORE\\_00346\]](#page-116-0) [\[SWS\\_CORE\\_00349\]](#page-114-1) [\[SWS\\_CORE\\_00350\]](#page-114-2) [\[SWS\\_CORE\\_00351\]](#page-114-3) [\[SWS\\_CORE\\_00352\]](#page-115-2) [\[SWS\\_CORE\\_00353\]](#page-116-1) [\[SWS\\_CORE\\_00354\]](#page-117-0) [\[SWS\\_CORE\\_00355\]](#page-117-1) [\[SWS\\_CORE\\_00356\]](#page-118-1) [\[SWS\\_CORE\\_00571\]](#page-55-3) [\[SWS\\_CORE\\_00572\]](#page-56-1)

**Number Heading**

4

5

218 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00614\]](#page-58-2) [\[SWS\\_CORE\\_01033\]](#page-144-1) [\[SWS\\_CORE\\_01096\]](#page-144-2) [\[SWS\\_CORE\\_01301\]](#page-140-0) [\[SWS\\_CORE\\_01390\]](#page-140-1) [\[SWS\\_CORE\\_01391\]](#page-140-2) [\[SWS\\_CORE\\_01392\]](#page-141-0) [\[SWS\\_CORE\\_01393\]](#page-141-1) [\[SWS\\_CORE\\_01394\]](#page-141-2) [\[SWS\\_CORE\\_01395\]](#page-142-0) [\[SWS\\_CORE\\_01396\]](#page-142-1) [\[SWS\\_CORE\\_01400\]](#page-143-2) [\[SWS\\_CORE\\_01496\]](#page-143-3) [\[SWS\\_CORE\\_01601\]](#page-144-3) [\[SWS\\_CORE\\_01696\]](#page-145-2) [\[SWS\\_CORE\\_02001\]](#page-145-3) [\[SWS\\_CORE\\_03000\]](#page-146-0) [\[SWS\\_CORE\\_03001\]](#page-155-1) [\[SWS\\_CORE\\_03296\]](#page-154-0) [\[SWS\\_CORE\\_03301\]](#page-151-0) [\[SWS\\_CORE\\_03302\]](#page-146-2) [\[SWS\\_CORE\\_03303\]](#page-147-0) [\[SWS\\_CORE\\_03304\]](#page-147-1) [\[SWS\\_CORE\\_03305\]](#page-148-0) [\[SWS\\_CORE\\_03306\]](#page-149-0) [\[SWS\\_CORE\\_03307\]](#page-147-2) [\[SWS\\_CORE\\_03308\]](#page-148-1) [\[SWS\\_CORE\\_03309\]](#page-148-2) [\[SWS\\_CORE\\_03310\]](#page-149-1) [\[SWS\\_CORE\\_03311\]](#page-149-2) [\[SWS\\_CORE\\_03312\]](#page-150-0) [\[SWS\\_CORE\\_03313\]](#page-150-1) [\[SWS\\_CORE\\_03314\]](#page-151-1) [\[SWS\\_CORE\\_03315\]](#page-151-2) [\[SWS\\_CORE\\_03316\]](#page-152-0) [\[SWS\\_CORE\\_03317\]](#page-152-1) [\[SWS\\_CORE\\_03318\]](#page-152-2) [\[SWS\\_CORE\\_03319\]](#page-153-0) [\[SWS\\_CORE\\_03320\]](#page-153-1)

4

[\[SWS\\_CORE\\_10200\]](#page-38-3) Valid InstanceSpecifier representations - application interaction

[\[SWS\\_CORE\\_10980\]](#page-33-3) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-33-7) MakeErrorCode overload signature

[\[SWS\\_CORE\\_12405\]](#page-37-1) Final action without AbortHandler

<span id="page-218-0"></span>**C.2.3 Deleted Specification Items in R22-11**

[\[SWS\\_CORE\\_12406\]](#page-37-2) Final action with returning AbortHandlers

[\[SWS\\_CORE\\_15002\]](#page-46-1) Special ara::core types to be used without initialization

**Table C.5: Changed Specification Items in R22-11**

219 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_10999\]](#page-30-2) Custom error domain scope

[\[SWS\\_CORE\\_11200\]](#page-39-4) Array base behavior [\[SWS\\_CORE\\_12404\]](#page-36-3) AbortHandler invocation

[\[SWS\\_CORE\\_90003\]](#page-21-0)

none

[\[SWS\\_CORE\\_10990\]](#page-33-6) MakeErrorCode overload for new error domains

**Number Heading**

[\[SWS\\_CORE\\_03321\]](#page-153-2) [\[SWS\\_CORE\\_03322\]](#page-154-1) [\[SWS\\_CORE\\_03323\]](#page-154-2) [\[SWS\\_CORE\\_05244\]](#page-93-2) [\[SWS\\_CORE\\_06340\]](#page-118-2) [\[SWS\\_CORE\\_06341\]](#page-118-3) [\[SWS\\_CORE\\_06342\]](#page-119-0) [\[SWS\\_CORE\\_06343\]](#page-120-0) [\[SWS\\_CORE\\_06344\]](#page-121-0) [\[SWS\\_CORE\\_06345\]](#page-121-1) [\[SWS\\_CORE\\_06349\]](#page-119-1) [\[SWS\\_CORE\\_06350\]](#page-119-2) [\[SWS\\_CORE\\_06351\]](#page-120-1) [\[SWS\\_CORE\\_06352\]](#page-120-2) [\[SWS\\_CORE\\_06353\]](#page-121-2) [\[SWS\\_CORE\\_06354\]](#page-122-0) [\[SWS\\_CORE\\_06355\]](#page-122-1) [\[SWS\\_CORE\\_06356\]](#page-123-3) [\[SWS\\_CORE\\_08021\]](#page-177-0) [\[SWS\\_CORE\\_08032\]](#page-179-0)

<span id="page-219-0"></span>**C.3 Specification Item History of this document compared to**

5

220 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**AUTOSAR R20-11.**

**Number Heading**

[\[SWS\\_CORE\\_01922\]](#page-158-2) [\[SWS\\_CORE\\_01923\]](#page-158-3) [\[SWS\\_CORE\\_01953\]](#page-161-1) [\[SWS\\_CORE\\_01954\]](#page-161-2) [\[SWS\\_CORE\\_01959\]](#page-168-0) [\[SWS\\_CORE\\_01960\]](#page-169-0) [SWS\_CORE\_08101] [SWS\_CORE\_08111] [SWS\_CORE\_08121] [SWS\_CORE\_08122] [SWS\_CORE\_08123] [SWS\_CORE\_08124] [SWS\_CORE\_08125] [SWS\_CORE\_08126] [SWS\_CORE\_08127] [SWS\_CORE\_08128] [SWS\_CORE\_08129] [SWS\_CORE\_08141] [SWS\_CORE\_08180] [SWS\_CORE\_08181] [SWS\_CORE\_08182] [SWS\_CORE\_08183] [SWS\_CORE\_08184] [SWS\_CORE\_08185] [SWS\_CORE\_08186] [SWS\_CORE\_08187] [SWS\_CORE\_08188] [SWS\_CORE\_08189] [SWS\_CORE\_08190]

<span id="page-219-1"></span>**C.3.1 Added Specification Items in R21-11**

[\[SWS\\_CORE\\_00023\]](#page-23-8) Semantics of a Failed Default Allocation

[\[SWS\\_CORE\\_00020\]](#page-23-5) Semantics of an Error [\[SWS\\_CORE\\_00021\]](#page-23-6) Semantics of a Violation [\[SWS\\_CORE\\_00022\]](#page-23-7) Semantics of a Corruption

4

[\[SWS\\_CORE\\_10301\]](#page-26-0) Comparison of ara::core::ErrorCode instances

[\[SWS\\_CORE\\_10800\]](#page-29-1) Semantics of ara::core::Future and ara::core::Promise

[\[SWS\\_CORE\\_15002\]](#page-46-1) Special ara::core types to be used without initialization

[SWS\_CORE\_15001] Handling of interaction with the ARA of an un-/deinitialized runtime

**Table C.6: Added Specification Items in R21-11**

5

221 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_10302\]](#page-26-1) Semantics of ErrorCode [\[SWS\\_CORE\\_10303\]](#page-27-1) Semantics of ErrorDomain [\[SWS\\_CORE\\_10401\]](#page-27-2) Identity of ErrorDomains

[\[SWS\\_CORE\\_10600\]](#page-28-2) Semantics of ara::core::Result

[\[SWS\\_CORE\\_15003\]](#page-45-4) Startup and initialization of ARA

<span id="page-220-0"></span>**C.3.2 Changed Specification Items in R21-11**

[\[SWS\\_CORE\\_15004\]](#page-46-2) Shutdown and de-initialization of ARA

[\[SWS\\_CORE\\_90004\]](#page-21-1) Implementation-defined declaration classifiers

[\[SWS\\_CORE\\_00040\]](#page-39-2) Errors originating from C++ standard classes

**Number Heading**

[SWS\_CORE\_08191] [SWS\_CORE\_08192] [SWS\_CORE\_08193] [SWS\_CORE\_08194] [SWS\_CORE\_08195] [SWS\_CORE\_08196] [SWS\_CORE\_08197] [SWS\_CORE\_08198] [SWS\_CORE\_08199]

[SWS\_CORE\_90020]

[\[SWS\\_CORE\\_00050\]](#page-205-0) [\[SWS\\_CORE\\_00051\]](#page-205-1) [\[SWS\\_CORE\\_00052\]](#page-206-1) [\[SWS\\_CORE\\_00053\]](#page-205-2) [\[SWS\\_CORE\\_00110\]](#page-48-3)

**Number Heading**

[\[SWS\\_CORE\\_00002\]](#page-25-2) Handling of Errors [\[SWS\\_CORE\\_00003\]](#page-25-3) Handling of Violations [\[SWS\\_CORE\\_00013\]](#page-35-4) The Future error domain [\[SWS\\_CORE\\_00014\]](#page-35-5) The Core error domain

4

5

222 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00121\]](#page-48-4) [\[SWS\\_CORE\\_00122\]](#page-48-5) [\[SWS\\_CORE\\_00123\]](#page-49-0) [\[SWS\\_CORE\\_00131\]](#page-49-1) [\[SWS\\_CORE\\_00132\]](#page-49-2) [\[SWS\\_CORE\\_00133\]](#page-50-0) [\[SWS\\_CORE\\_00134\]](#page-50-1) [\[SWS\\_CORE\\_00135\]](#page-49-3) [\[SWS\\_CORE\\_00136\]](#page-50-2) [\[SWS\\_CORE\\_00137\]](#page-51-0) [\[SWS\\_CORE\\_00138\]](#page-51-1) [\[SWS\\_CORE\\_00151\]](#page-51-2) [\[SWS\\_CORE\\_00152\]](#page-52-0) [\[SWS\\_CORE\\_00153\]](#page-52-1) [\[SWS\\_CORE\\_00154\]](#page-52-2) [\[SWS\\_CORE\\_00321\]](#page-100-1) [\[SWS\\_CORE\\_00322\]](#page-100-2) [\[SWS\\_CORE\\_00323\]](#page-100-3) [\[SWS\\_CORE\\_00325\]](#page-101-0) [\[SWS\\_CORE\\_00326\]](#page-102-0) [\[SWS\\_CORE\\_00327\]](#page-103-0) [\[SWS\\_CORE\\_00328\]](#page-103-1) [\[SWS\\_CORE\\_00329\]](#page-103-2) [\[SWS\\_CORE\\_00330\]](#page-104-0) [\[SWS\\_CORE\\_00331\]](#page-104-1) [\[SWS\\_CORE\\_00332\]](#page-106-1) [\[SWS\\_CORE\\_00333\]](#page-101-1) [\[SWS\\_CORE\\_00334\]](#page-100-4) [\[SWS\\_CORE\\_00335\]](#page-101-2) [\[SWS\\_CORE\\_00336\]](#page-102-1) [\[SWS\\_CORE\\_00337\]](#page-105-0) [\[SWS\\_CORE\\_00340\]](#page-113-1) [\[SWS\\_CORE\\_00341\]](#page-113-2) [\[SWS\\_CORE\\_00342\]](#page-113-3) [\[SWS\\_CORE\\_00343\]](#page-114-0) [\[SWS\\_CORE\\_00344\]](#page-115-0) [\[SWS\\_CORE\\_00345\]](#page-115-1) [\[SWS\\_CORE\\_00346\]](#page-116-0) [\[SWS\\_CORE\\_00349\]](#page-114-1)

4

5

223 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00350\]](#page-114-2) [\[SWS\\_CORE\\_00351\]](#page-114-3) [\[SWS\\_CORE\\_00352\]](#page-115-2) [\[SWS\\_CORE\\_00353\]](#page-116-1) [\[SWS\\_CORE\\_00354\]](#page-117-0) [\[SWS\\_CORE\\_00355\]](#page-117-1) [\[SWS\\_CORE\\_00356\]](#page-118-1) [\[SWS\\_CORE\\_00361\]](#page-99-2) [\[SWS\\_CORE\\_00400\]](#page-95-2) [\[SWS\\_CORE\\_00411\]](#page-95-3) [\[SWS\\_CORE\\_00412\]](#page-96-1) [\[SWS\\_CORE\\_00421\]](#page-96-2) [\[SWS\\_CORE\\_00431\]](#page-96-3) [\[SWS\\_CORE\\_00432\]](#page-97-0) [\[SWS\\_CORE\\_00441\]](#page-97-1) [\[SWS\\_CORE\\_00442\]](#page-97-2) [\[SWS\\_CORE\\_00443\]](#page-97-3) [\[SWS\\_CORE\\_00444\]](#page-98-1) [\[SWS\\_CORE\\_00480\]](#page-98-2) [\[SWS\\_CORE\\_00490\]](#page-99-3) [\[SWS\\_CORE\\_00501\]](#page-53-1) [\[SWS\\_CORE\\_00512\]](#page-53-2) [\[SWS\\_CORE\\_00513\]](#page-53-3) [\[SWS\\_CORE\\_00514\]](#page-54-0) [\[SWS\\_CORE\\_00515\]](#page-54-1) [\[SWS\\_CORE\\_00516\]](#page-54-2) [\[SWS\\_CORE\\_00518\]](#page-55-1) [\[SWS\\_CORE\\_00519\]](#page-55-2) [\[SWS\\_CORE\\_00571\]](#page-55-3) [\[SWS\\_CORE\\_00572\]](#page-56-1) [\[SWS\\_CORE\\_00601\]](#page-56-2) [\[SWS\\_CORE\\_00611\]](#page-57-0) [\[SWS\\_CORE\\_00612\]](#page-58-0) [\[SWS\\_CORE\\_00613\]](#page-58-1) [\[SWS\\_CORE\\_00614\]](#page-58-2) [\[SWS\\_CORE\\_00701\]](#page-59-2) [\[SWS\\_CORE\\_00711\]](#page-59-3) [\[SWS\\_CORE\\_00712\]](#page-60-0) [\[SWS\\_CORE\\_00721\]](#page-60-1)

4

5

224 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00722\]](#page-60-2) [\[SWS\\_CORE\\_00723\]](#page-60-3) [\[SWS\\_CORE\\_00724\]](#page-61-0) [\[SWS\\_CORE\\_00725\]](#page-61-1) [\[SWS\\_CORE\\_00726\]](#page-61-2) [\[SWS\\_CORE\\_00727\]](#page-61-3) [\[SWS\\_CORE\\_00731\]](#page-62-0) [\[SWS\\_CORE\\_00732\]](#page-62-1) [\[SWS\\_CORE\\_00733\]](#page-62-2) [\[SWS\\_CORE\\_00734\]](#page-63-0) [\[SWS\\_CORE\\_00735\]](#page-63-1) [\[SWS\\_CORE\\_00736\]](#page-63-2) [\[SWS\\_CORE\\_00741\]](#page-64-0) [\[SWS\\_CORE\\_00742\]](#page-64-1) [\[SWS\\_CORE\\_00743\]](#page-64-2) [\[SWS\\_CORE\\_00744\]](#page-65-0) [\[SWS\\_CORE\\_00745\]](#page-65-1) [\[SWS\\_CORE\\_00751\]](#page-65-2) [\[SWS\\_CORE\\_00752\]](#page-66-0) [\[SWS\\_CORE\\_00753\]](#page-66-1) [\[SWS\\_CORE\\_00754\]](#page-67-0) [\[SWS\\_CORE\\_00755\]](#page-67-1) [\[SWS\\_CORE\\_00756\]](#page-68-0) [\[SWS\\_CORE\\_00757\]](#page-68-1) [\[SWS\\_CORE\\_00758\]](#page-69-0) [\[SWS\\_CORE\\_00759\]](#page-67-2) [\[SWS\\_CORE\\_00761\]](#page-70-0) [\[SWS\\_CORE\\_00762\]](#page-71-0) [\[SWS\\_CORE\\_00763\]](#page-71-1) [\[SWS\\_CORE\\_00764\]](#page-71-2) [\[SWS\\_CORE\\_00765\]](#page-72-0) [\[SWS\\_CORE\\_00766\]](#page-72-1) [\[SWS\\_CORE\\_00767\]](#page-73-0) [\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769\]](#page-72-2) [\[SWS\\_CORE\\_00770\]](#page-69-1) [\[SWS\\_CORE\\_00771\]](#page-69-2) [\[SWS\\_CORE\\_00772\]](#page-70-1) [\[SWS\\_CORE\\_00773\]](#page-70-2)

4

5

225 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00780\]](#page-86-1) [\[SWS\\_CORE\\_00781\]](#page-86-2) [\[SWS\\_CORE\\_00782\]](#page-87-0) [\[SWS\\_CORE\\_00783\]](#page-87-1) [\[SWS\\_CORE\\_00784\]](#page-87-2) [\[SWS\\_CORE\\_00785\]](#page-88-0) [\[SWS\\_CORE\\_00786\]](#page-88-1) [\[SWS\\_CORE\\_00787\]](#page-89-0) [\[SWS\\_CORE\\_00788\]](#page-89-1) [\[SWS\\_CORE\\_00789\]](#page-89-2) [\[SWS\\_CORE\\_00796\]](#page-90-2) [\[SWS\\_CORE\\_00801\]](#page-74-1) [\[SWS\\_CORE\\_00811\]](#page-75-0) [\[SWS\\_CORE\\_00812\]](#page-75-1) [\[SWS\\_CORE\\_00821\]](#page-75-2) [\[SWS\\_CORE\\_00823\]](#page-75-3) [\[SWS\\_CORE\\_00824\]](#page-76-0) [\[SWS\\_CORE\\_00825\]](#page-76-1) [\[SWS\\_CORE\\_00826\]](#page-76-2) [\[SWS\\_CORE\\_00827\]](#page-76-3) [\[SWS\\_CORE\\_00831\]](#page-77-0) [\[SWS\\_CORE\\_00834\]](#page-77-1) [\[SWS\\_CORE\\_00835\]](#page-77-2) [\[SWS\\_CORE\\_00836\]](#page-78-0) [\[SWS\\_CORE\\_00841\]](#page-78-1) [\[SWS\\_CORE\\_00842\]](#page-78-2) [\[SWS\\_CORE\\_00843\]](#page-79-0) [\[SWS\\_CORE\\_00844\]](#page-79-1) [\[SWS\\_CORE\\_00845\]](#page-80-0) [\[SWS\\_CORE\\_00851\]](#page-80-1) [\[SWS\\_CORE\\_00852\]](#page-80-2) [\[SWS\\_CORE\\_00853\]](#page-81-0) [\[SWS\\_CORE\\_00855\]](#page-81-1) [\[SWS\\_CORE\\_00857\]](#page-81-2) [\[SWS\\_CORE\\_00858\]](#page-82-0) [\[SWS\\_CORE\\_00861\]](#page-83-0) [\[SWS\\_CORE\\_00863\]](#page-83-1) [\[SWS\\_CORE\\_00864\]](#page-84-0) [\[SWS\\_CORE\\_00865\]](#page-84-1)

4

5

226 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00866\]](#page-84-2) [\[SWS\\_CORE\\_00867\]](#page-85-0) [\[SWS\\_CORE\\_00868\]](#page-82-1) [\[SWS\\_CORE\\_00869\]](#page-83-2) [\[SWS\\_CORE\\_00870\]](#page-85-1) [\[SWS\\_CORE\\_01201\]](#page-123-2) [\[SWS\\_CORE\\_01210\]](#page-124-0) [\[SWS\\_CORE\\_01211\]](#page-124-1) [\[SWS\\_CORE\\_01212\]](#page-124-2) [\[SWS\\_CORE\\_01213\]](#page-124-3) [\[SWS\\_CORE\\_01214\]](#page-125-0) [\[SWS\\_CORE\\_01215\]](#page-125-1) [\[SWS\\_CORE\\_01216\]](#page-125-2) [\[SWS\\_CORE\\_01217\]](#page-125-3) [\[SWS\\_CORE\\_01218\]](#page-126-0) [\[SWS\\_CORE\\_01219\]](#page-126-1) [\[SWS\\_CORE\\_01220\]](#page-126-2) [\[SWS\\_CORE\\_01241\]](#page-126-3) [\[SWS\\_CORE\\_01242\]](#page-127-0) [\[SWS\\_CORE\\_01250\]](#page-127-1) [\[SWS\\_CORE\\_01251\]](#page-127-2) [\[SWS\\_CORE\\_01252\]](#page-127-3) [\[SWS\\_CORE\\_01253\]](#page-128-0) [\[SWS\\_CORE\\_01254\]](#page-128-1) [\[SWS\\_CORE\\_01255\]](#page-128-2) [\[SWS\\_CORE\\_01256\]](#page-129-0) [\[SWS\\_CORE\\_01257\]](#page-129-1) [\[SWS\\_CORE\\_01258\]](#page-129-2) [\[SWS\\_CORE\\_01259\]](#page-129-3) [\[SWS\\_CORE\\_01260\]](#page-130-0) [\[SWS\\_CORE\\_01261\]](#page-130-1) [\[SWS\\_CORE\\_01262\]](#page-130-2) [\[SWS\\_CORE\\_01263\]](#page-130-3) [\[SWS\\_CORE\\_01264\]](#page-131-0) [\[SWS\\_CORE\\_01265\]](#page-131-1) [\[SWS\\_CORE\\_01266\]](#page-131-2) [\[SWS\\_CORE\\_01267\]](#page-132-0) [\[SWS\\_CORE\\_01268\]](#page-133-0) [\[SWS\\_CORE\\_01269\]](#page-133-1)

4

5

227 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_01270\]](#page-133-2) [\[SWS\\_CORE\\_01271\]](#page-133-3) [\[SWS\\_CORE\\_01272\]](#page-134-1) [\[SWS\\_CORE\\_01280\]](#page-137-1) [\[SWS\\_CORE\\_01281\]](#page-137-2) [\[SWS\\_CORE\\_01282\]](#page-138-0) [\[SWS\\_CORE\\_01283\]](#page-139-1) [\[SWS\\_CORE\\_01284\]](#page-139-2) [\[SWS\\_CORE\\_01285\]](#page-138-1) [\[SWS\\_CORE\\_01290\]](#page-134-2) [\[SWS\\_CORE\\_01291\]](#page-134-3) [\[SWS\\_CORE\\_01292\]](#page-135-0) [\[SWS\\_CORE\\_01293\]](#page-135-1) [\[SWS\\_CORE\\_01294\]](#page-136-0) [\[SWS\\_CORE\\_01295\]](#page-136-1) [\[SWS\\_CORE\\_01296\]](#page-136-2) [\[SWS\\_CORE\\_01900\]](#page-156-0) [\[SWS\\_CORE\\_01901\]](#page-156-1) [\[SWS\\_CORE\\_01911\]](#page-156-2) [\[SWS\\_CORE\\_01912\]](#page-157-0) [\[SWS\\_CORE\\_01914\]](#page-157-1) [\[SWS\\_CORE\\_01915\]](#page-157-2) [\[SWS\\_CORE\\_01916\]](#page-158-0) [\[SWS\\_CORE\\_01917\]](#page-158-1) [\[SWS\\_CORE\\_01918\]](#page-159-0) [\[SWS\\_CORE\\_01919\]](#page-159-1) [\[SWS\\_CORE\\_01920\]](#page-159-2) [\[SWS\\_CORE\\_01921\]](#page-157-3) [\[SWS\\_CORE\\_01931\]](#page-159-3) [\[SWS\\_CORE\\_01941\]](#page-160-0) [\[SWS\\_CORE\\_01942\]](#page-160-1) [\[SWS\\_CORE\\_01943\]](#page-160-2) [\[SWS\\_CORE\\_01944\]](#page-161-0) [\[SWS\\_CORE\\_01945\]](#page-162-0) [\[SWS\\_CORE\\_01946\]](#page-162-1) [\[SWS\\_CORE\\_01947\]](#page-163-0) [\[SWS\\_CORE\\_01948\]](#page-163-1) [\[SWS\\_CORE\\_01949\]](#page-164-0) [\[SWS\\_CORE\\_01950\]](#page-164-1)

4

5

228 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_03000\]](#page-146-0) BasicString type

[\[SWS\\_CORE\\_04011\]](#page-198-1) [\[SWS\\_CORE\\_04012\]](#page-198-2) [\[SWS\\_CORE\\_04013\]](#page-198-3) [\[SWS\\_CORE\\_04021\]](#page-199-1) [\[SWS\\_CORE\\_04022\]](#page-199-2) [\[SWS\\_CORE\\_04023\]](#page-199-3) [\[SWS\\_CORE\\_04031\]](#page-200-2) [\[SWS\\_CORE\\_04032\]](#page-200-3) [\[SWS\\_CORE\\_04033\]](#page-200-4) [\[SWS\\_CORE\\_04110\]](#page-201-0)

[\[SWS\\_CORE\\_01951\]](#page-164-2) [\[SWS\\_CORE\\_01952\]](#page-165-0) [\[SWS\\_CORE\\_01961\]](#page-165-1) [\[SWS\\_CORE\\_01962\]](#page-165-2) [\[SWS\\_CORE\\_01963\]](#page-166-0) [\[SWS\\_CORE\\_01964\]](#page-166-1) [\[SWS\\_CORE\\_01965\]](#page-166-2) [\[SWS\\_CORE\\_01966\]](#page-167-0) [\[SWS\\_CORE\\_01967\]](#page-167-1) [\[SWS\\_CORE\\_01968\]](#page-168-1) [\[SWS\\_CORE\\_01969\]](#page-168-2) [\[SWS\\_CORE\\_01970\]](#page-168-3) [\[SWS\\_CORE\\_01971\]](#page-169-1) [\[SWS\\_CORE\\_01972\]](#page-169-2) [\[SWS\\_CORE\\_01973\]](#page-170-0) [\[SWS\\_CORE\\_01974\]](#page-170-1) [\[SWS\\_CORE\\_01975\]](#page-170-2) [\[SWS\\_CORE\\_01976\]](#page-170-3) [\[SWS\\_CORE\\_01977\]](#page-171-0) [\[SWS\\_CORE\\_01978\]](#page-171-1) [\[SWS\\_CORE\\_01979\]](#page-171-2) [\[SWS\\_CORE\\_01980\]](#page-174-1) [\[SWS\\_CORE\\_01981\]](#page-174-2) [\[SWS\\_CORE\\_01990\]](#page-172-0) [\[SWS\\_CORE\\_01991\]](#page-172-1) [\[SWS\\_CORE\\_01992\]](#page-172-2) [\[SWS\\_CORE\\_01993\]](#page-173-0) [\[SWS\\_CORE\\_01994\]](#page-173-1)

4

5

229 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_04111\]](#page-201-1) [\[SWS\\_CORE\\_04112\]](#page-201-2) [\[SWS\\_CORE\\_04113\]](#page-202-0) [\[SWS\\_CORE\\_04120\]](#page-202-1) [\[SWS\\_CORE\\_04121\]](#page-202-2) [\[SWS\\_CORE\\_04130\]](#page-203-0) [\[SWS\\_CORE\\_04131\]](#page-203-1) [\[SWS\\_CORE\\_04132\]](#page-203-2) [\[SWS\\_CORE\\_04200\]](#page-197-3) [\[SWS\\_CORE\\_05200\]](#page-90-3) [\[SWS\\_CORE\\_05211\]](#page-91-2) [\[SWS\\_CORE\\_05212\]](#page-91-3) [\[SWS\\_CORE\\_05221\]](#page-91-4) [\[SWS\\_CORE\\_05231\]](#page-92-0) [\[SWS\\_CORE\\_05232\]](#page-92-1) [\[SWS\\_CORE\\_05241\]](#page-92-2) [\[SWS\\_CORE\\_05242\]](#page-92-3) [\[SWS\\_CORE\\_05243\]](#page-93-1) [\[SWS\\_CORE\\_05244\]](#page-93-2) [\[SWS\\_CORE\\_05280\]](#page-93-3) [\[SWS\\_CORE\\_05290\]](#page-94-2) [\[SWS\\_CORE\\_06221\]](#page-106-2) [\[SWS\\_CORE\\_06222\]](#page-106-3) [\[SWS\\_CORE\\_06223\]](#page-107-0) [\[SWS\\_CORE\\_06225\]](#page-108-0) [\[SWS\\_CORE\\_06226\]](#page-108-1) [\[SWS\\_CORE\\_06227\]](#page-109-0) [\[SWS\\_CORE\\_06228\]](#page-109-1) [\[SWS\\_CORE\\_06229\]](#page-110-0) [\[SWS\\_CORE\\_06230\]](#page-110-1) [\[SWS\\_CORE\\_06231\]](#page-111-0) [\[SWS\\_CORE\\_06232\]](#page-112-0) [\[SWS\\_CORE\\_06233\]](#page-107-1) [\[SWS\\_CORE\\_06234\]](#page-107-2) [\[SWS\\_CORE\\_06235\]](#page-107-3) [\[SWS\\_CORE\\_06236\]](#page-109-2) [\[SWS\\_CORE\\_06237\]](#page-111-1) [\[SWS\\_CORE\\_06340\]](#page-118-2) [\[SWS\\_CORE\\_06341\]](#page-118-3)

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-43-3) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-44-1) Size of type ara::core::Byte

5

230 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_06342\]](#page-119-0) [\[SWS\\_CORE\\_06343\]](#page-120-0) [\[SWS\\_CORE\\_06344\]](#page-121-0) [\[SWS\\_CORE\\_06345\]](#page-121-1) [\[SWS\\_CORE\\_06349\]](#page-119-1) [\[SWS\\_CORE\\_06350\]](#page-119-2) [\[SWS\\_CORE\\_06351\]](#page-120-1) [\[SWS\\_CORE\\_06352\]](#page-120-2) [\[SWS\\_CORE\\_06353\]](#page-121-2) [\[SWS\\_CORE\\_06354\]](#page-122-0) [\[SWS\\_CORE\\_06355\]](#page-122-1) [\[SWS\\_CORE\\_06356\]](#page-123-3) [\[SWS\\_CORE\\_06401\]](#page-174-3) [\[SWS\\_CORE\\_06411\]](#page-175-0) [\[SWS\\_CORE\\_06412\]](#page-175-1) [\[SWS\\_CORE\\_06413\]](#page-175-2) [\[SWS\\_CORE\\_06414\]](#page-175-3) [\[SWS\\_CORE\\_06431\]](#page-176-1) [\[SWS\\_CORE\\_06432\]](#page-176-2) [\[SWS\\_CORE\\_08001\]](#page-176-3) [\[SWS\\_CORE\\_08021\]](#page-177-0) [\[SWS\\_CORE\\_08022\]](#page-177-1) [\[SWS\\_CORE\\_08023\]](#page-177-2) [\[SWS\\_CORE\\_08024\]](#page-178-1) [\[SWS\\_CORE\\_08025\]](#page-178-2) [\[SWS\\_CORE\\_08029\]](#page-178-0) [\[SWS\\_CORE\\_08032\]](#page-179-0) [\[SWS\\_CORE\\_08041\]](#page-181-0) [\[SWS\\_CORE\\_08042\]](#page-179-1) [\[SWS\\_CORE\\_08043\]](#page-179-2) [\[SWS\\_CORE\\_08044\]](#page-180-0) [\[SWS\\_CORE\\_08045\]](#page-180-1) [\[SWS\\_CORE\\_08046\]](#page-180-2) [\[SWS\\_CORE\\_08081\]](#page-181-1) [\[SWS\\_CORE\\_08082\]](#page-181-2) [\[SWS\\_CORE\\_10001\]](#page-204-2) [\[SWS\\_CORE\\_10002\]](#page-204-3)

4

**Number Heading**

[\[SWS\\_CORE\\_10102\]](#page-44-2) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-44-3) Creation of ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-44-5) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-44-6) Implicit conversion from other types [\[SWS\\_CORE\\_10107\]](#page-44-7) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-44-8) Conversion to unsigned char

[\[SWS\\_CORE\\_10109\]](#page-44-9) Equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-44-10) Non-equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10200\]](#page-38-3) Valid InstanceSpecifier representations

[\[SWS\\_CORE\\_10202\]](#page-39-3) Construction of InstanceSpecifier objects

[\[SWS\\_CORE\\_10911\]](#page-31-8) ErrorDomain exception base type naming

[\[SWS\\_CORE\\_10932\]](#page-32-2) ErrorDomain subclass non-extensibility [\[SWS\\_CORE\\_10933\]](#page-32-3) ErrorDomain subclass Errc symbol

[\[SWS\\_CORE\\_10934\]](#page-32-4) ErrorDomain subclass Exception symbol

[\[SWS\\_CORE\\_10951\]](#page-32-6) ErrorDomain subclass shortname retrieval [\[SWS\\_CORE\\_10952\]](#page-32-7) ErrorDomain subclass unique identifier retrieval

[\[SWS\\_CORE\\_10982\]](#page-33-5) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10953\]](#page-33-2) Throwing ErrorCodes as exceptions [\[SWS\\_CORE\\_10980\]](#page-33-3) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-33-7) MakeErrorCode overload signature

[\[SWS\\_CORE\\_12403\]](#page-36-2) Logging of Explicit Operation Abortion

[\[SWS\\_CORE\\_10999\]](#page-30-2) Custom error domain scope [\[SWS\\_CORE\\_11800\]](#page-42-7) SteadyClock type requirements

[\[SWS\\_CORE\\_10950\]](#page-32-5) ErrorDomain subclass member function property

[\[SWS\\_CORE\\_10981\]](#page-33-4) ErrorDomain subclass accessor function naming

[\[SWS\\_CORE\\_10990\]](#page-33-6) MakeErrorCode overload for new error domains

**Table C.7: Changed Specification Items in R21-11**

231 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_10201\]](#page-38-4) Validation of meta-model paths

[\[SWS\\_CORE\\_10300\]](#page-26-2) ErrorCode type properties [\[SWS\\_CORE\\_10400\]](#page-28-3) ErrorDomain type properties [\[SWS\\_CORE\\_10900\]](#page-31-3) Error condition enumeration type [\[SWS\\_CORE\\_10901\]](#page-31-4) Error condition enumeration naming [\[SWS\\_CORE\\_10910\]](#page-31-7) ErrorDomain exception base type

[\[SWS\\_CORE\\_10930\]](#page-32-0) ErrorDomain subclass type [\[SWS\\_CORE\\_10931\]](#page-32-1) ErrorDomain subclass naming

[\[SWS\\_CORE\\_10104\]](#page-44-4) Default-constructed ara::core::Byte instances

<span id="page-231-0"></span>**C.3.3 Deleted Specification Items in R21-11**

**Table C.8: Deleted Specification Items in R21-11**

<span id="page-231-1"></span>**C.4 Specification Item History of this document compared to**

5

232 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

**AUTOSAR R19-11.**

**Number Heading**

[\[SWS\\_CORE\\_00053\]](#page-205-2) [\[SWS\\_CORE\\_00337\]](#page-105-0) [\[SWS\\_CORE\\_00355\]](#page-117-1) [\[SWS\\_CORE\\_00356\]](#page-118-1) [\[SWS\\_CORE\\_00614\]](#page-58-2) [\[SWS\\_CORE\\_00764\]](#page-71-2) [\[SWS\\_CORE\\_00770\]](#page-69-1) [\[SWS\\_CORE\\_00771\]](#page-69-2) [\[SWS\\_CORE\\_00772\]](#page-70-1) [\[SWS\\_CORE\\_00773\]](#page-70-2) [\[SWS\\_CORE\\_00864\]](#page-84-0) [\[SWS\\_CORE\\_00868\]](#page-82-1) [\[SWS\\_CORE\\_00869\]](#page-83-2) [\[SWS\\_CORE\\_00870\]](#page-85-1) [\[SWS\\_CORE\\_01210\]](#page-124-0) [\[SWS\\_CORE\\_01211\]](#page-124-1) [\[SWS\\_CORE\\_01212\]](#page-124-2) [\[SWS\\_CORE\\_01213\]](#page-124-3) [\[SWS\\_CORE\\_01214\]](#page-125-0) [\[SWS\\_CORE\\_01215\]](#page-125-1) [\[SWS\\_CORE\\_01216\]](#page-125-2) [\[SWS\\_CORE\\_01217\]](#page-125-3) [\[SWS\\_CORE\\_01218\]](#page-126-0) [\[SWS\\_CORE\\_01219\]](#page-126-1)

<span id="page-231-2"></span>**C.4.1 Added Specification Items in R20-11**

[\[SWS\\_CORE\\_00011\]](#page-35-3) AUTOSAR error domain range [\[SWS\\_CORE\\_00016\]](#page-35-6) Vendor-defined error domain range

[SWS\_CORE\_01913]

4

5

233 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_01220\]](#page-126-2) [\[SWS\\_CORE\\_01241\]](#page-126-3) [\[SWS\\_CORE\\_01242\]](#page-127-0) [\[SWS\\_CORE\\_01250\]](#page-127-1) [\[SWS\\_CORE\\_01251\]](#page-127-2) [\[SWS\\_CORE\\_01252\]](#page-127-3) [\[SWS\\_CORE\\_01253\]](#page-128-0) [\[SWS\\_CORE\\_01254\]](#page-128-1) [\[SWS\\_CORE\\_01255\]](#page-128-2) [\[SWS\\_CORE\\_01256\]](#page-129-0) [\[SWS\\_CORE\\_01257\]](#page-129-1) [\[SWS\\_CORE\\_01258\]](#page-129-2) [\[SWS\\_CORE\\_01259\]](#page-129-3) [\[SWS\\_CORE\\_01260\]](#page-130-0) [\[SWS\\_CORE\\_01261\]](#page-130-1) [\[SWS\\_CORE\\_01262\]](#page-130-2) [\[SWS\\_CORE\\_01263\]](#page-130-3) [\[SWS\\_CORE\\_01264\]](#page-131-0) [\[SWS\\_CORE\\_01265\]](#page-131-1) [\[SWS\\_CORE\\_01266\]](#page-131-2) [\[SWS\\_CORE\\_01267\]](#page-132-0) [\[SWS\\_CORE\\_01268\]](#page-133-0) [\[SWS\\_CORE\\_01269\]](#page-133-1) [\[SWS\\_CORE\\_01270\]](#page-133-2) [\[SWS\\_CORE\\_01271\]](#page-133-3) [\[SWS\\_CORE\\_01272\]](#page-134-1) [\[SWS\\_CORE\\_01280\]](#page-137-1) [\[SWS\\_CORE\\_01281\]](#page-137-2) [\[SWS\\_CORE\\_01282\]](#page-138-0) [\[SWS\\_CORE\\_01283\]](#page-139-1) [\[SWS\\_CORE\\_01284\]](#page-139-2) [\[SWS\\_CORE\\_01285\]](#page-138-1) [\[SWS\\_CORE\\_01290\]](#page-134-2) [\[SWS\\_CORE\\_01291\]](#page-134-3) [\[SWS\\_CORE\\_01292\]](#page-135-0) [\[SWS\\_CORE\\_01293\]](#page-135-1) [\[SWS\\_CORE\\_01294\]](#page-136-0) [\[SWS\\_CORE\\_01295\]](#page-136-1) [\[SWS\\_CORE\\_01980\]](#page-174-1)

4

**Number Heading**

[\[SWS\\_CORE\\_10300\]](#page-26-2) ErrorCode type properties [\[SWS\\_CORE\\_10400\]](#page-28-3) ErrorDomain type properties [\[SWS\\_CORE\\_10900\]](#page-31-3) Error condition enumeration type [\[SWS\\_CORE\\_10901\]](#page-31-4) Error condition enumeration naming [\[SWS\\_CORE\\_10902\]](#page-31-5) Error condition enumeration contents [\[SWS\\_CORE\\_10903\]](#page-31-6) Error condition enumeration numbers [\[SWS\\_CORE\\_10910\]](#page-31-7) ErrorDomain exception base type

[\[SWS\\_CORE\\_10930\]](#page-32-0) ErrorDomain subclass type [\[SWS\\_CORE\\_10931\]](#page-32-1) ErrorDomain subclass naming

[\[SWS\\_CORE\\_10911\]](#page-31-8) ErrorDomain exception base type naming [\[SWS\\_CORE\\_10912\]](#page-31-9) ErrorDomain exception type hierarchy

[\[SWS\\_CORE\\_10932\]](#page-32-2) ErrorDomain subclass non-extensibility [\[SWS\\_CORE\\_10933\]](#page-32-3) ErrorDomain subclass Errc symbol

[\[SWS\\_CORE\\_10934\]](#page-32-4) ErrorDomain subclass Exception symbol

[\[SWS\\_CORE\\_10951\]](#page-32-6) ErrorDomain subclass shortname retrieval [\[SWS\\_CORE\\_10952\]](#page-32-7) ErrorDomain subclass unique identifier retrieval

[\[SWS\\_CORE\\_10953\]](#page-33-2) Throwing ErrorCodes as exceptions [\[SWS\\_CORE\\_10980\]](#page-33-3) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10950\]](#page-32-5) ErrorDomain subclass member function property

[\[SWS\\_CORE\\_10981\]](#page-33-4) ErrorDomain subclass accessor function naming

5

234 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_01981\]](#page-174-2) [\[SWS\\_CORE\\_04023\]](#page-199-3) [\[SWS\\_CORE\\_04033\]](#page-200-4) [\[SWS\\_CORE\\_06237\]](#page-111-1) [\[SWS\\_CORE\\_06355\]](#page-122-1) [\[SWS\\_CORE\\_06356\]](#page-123-3) [\[SWS\\_CORE\\_06401\]](#page-174-3) [\[SWS\\_CORE\\_06411\]](#page-175-0) [\[SWS\\_CORE\\_06412\]](#page-175-1) [\[SWS\\_CORE\\_06413\]](#page-175-2) [\[SWS\\_CORE\\_06414\]](#page-175-3) [\[SWS\\_CORE\\_06431\]](#page-176-1) [\[SWS\\_CORE\\_06432\]](#page-176-2) [\[SWS\\_CORE\\_08022\]](#page-177-1) [\[SWS\\_CORE\\_08023\]](#page-177-2) [\[SWS\\_CORE\\_08024\]](#page-178-1) [\[SWS\\_CORE\\_08025\]](#page-178-2) [\[SWS\\_CORE\\_08081\]](#page-181-1) [\[SWS\\_CORE\\_08082\]](#page-181-2)

4

**Table C.9: Added Specification Items in R20-11**

5

235 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_10982\]](#page-33-5) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-33-7) MakeErrorCode overload signature

[\[SWS\\_CORE\\_10999\]](#page-30-2) Custom error domain scope

[\[SWS\\_CORE\\_11800\]](#page-42-7) SteadyClock type requirements

[\[SWS\\_CORE\\_12402\]](#page-36-1) "Noreturn" property for Abort

[\[SWS\\_CORE\\_12403\]](#page-36-2) Logging of Explicit Operation Abortion

[\[SWS\\_CORE\\_12406\]](#page-37-2) Final action with a returning AbortHandler [\[SWS\\_CORE\\_12407\]](#page-36-4) Thread-safety of Explicit Operation Abortion

[\[SWS\\_CORE\\_90002\]](#page-20-3) Prevent multiple inclusion of header file

[\[SWS\\_CORE\\_12405\]](#page-37-1) Final action without AbortHandler

<span id="page-234-0"></span>**C.4.2 Changed Specification Items in R20-11**

[\[SWS\\_CORE\\_00010\]](#page-35-2) Error domain identifier

[\[SWS\\_CORE\\_11200\]](#page-39-4) Array base behavior

[\[SWS\\_CORE\\_11801\]](#page-42-8) Epoch of SteadyClock

[\[SWS\\_CORE\\_12404\]](#page-36-3) AbortHandler invocation

[\[SWS\\_CORE\\_90001\]](#page-20-2) Include folder structure

[\[SWS\\_CORE\\_90003\]](#page-21-0)

[\[SWS\\_CORE\\_00050\]](#page-205-0) [\[SWS\\_CORE\\_00051\]](#page-205-1) [\[SWS\\_CORE\\_00052\]](#page-206-1) [\[SWS\\_CORE\\_00110\]](#page-48-3) [\[SWS\\_CORE\\_00121\]](#page-48-4) [\[SWS\\_CORE\\_00122\]](#page-48-5) [\[SWS\\_CORE\\_00123\]](#page-49-0) [\[SWS\\_CORE\\_00131\]](#page-49-1) [\[SWS\\_CORE\\_00132\]](#page-49-2) [\[SWS\\_CORE\\_00133\]](#page-50-0) [\[SWS\\_CORE\\_00134\]](#page-50-1) [\[SWS\\_CORE\\_00135\]](#page-49-3) [\[SWS\\_CORE\\_00136\]](#page-50-2) [\[SWS\\_CORE\\_00137\]](#page-51-0)

**Number Heading**

[\[SWS\\_CORE\\_10990\]](#page-33-6) MakeErrorCode overload for new error domains

4

5

236 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00138\]](#page-51-1) [\[SWS\\_CORE\\_00151\]](#page-51-2) [\[SWS\\_CORE\\_00152\]](#page-52-0) [\[SWS\\_CORE\\_00153\]](#page-52-1) [\[SWS\\_CORE\\_00154\]](#page-52-2) [\[SWS\\_CORE\\_00321\]](#page-100-1) [\[SWS\\_CORE\\_00322\]](#page-100-2) [\[SWS\\_CORE\\_00323\]](#page-100-3) [\[SWS\\_CORE\\_00325\]](#page-101-0) [\[SWS\\_CORE\\_00326\]](#page-102-0) [\[SWS\\_CORE\\_00327\]](#page-103-0) [\[SWS\\_CORE\\_00328\]](#page-103-1) [\[SWS\\_CORE\\_00329\]](#page-103-2) [\[SWS\\_CORE\\_00330\]](#page-104-0) [\[SWS\\_CORE\\_00331\]](#page-104-1) [\[SWS\\_CORE\\_00332\]](#page-106-1) [\[SWS\\_CORE\\_00333\]](#page-101-1) [\[SWS\\_CORE\\_00334\]](#page-100-4) [\[SWS\\_CORE\\_00335\]](#page-101-2) [\[SWS\\_CORE\\_00336\]](#page-102-1) [\[SWS\\_CORE\\_00340\]](#page-113-1) [\[SWS\\_CORE\\_00341\]](#page-113-2) [\[SWS\\_CORE\\_00342\]](#page-113-3) [\[SWS\\_CORE\\_00343\]](#page-114-0) [\[SWS\\_CORE\\_00344\]](#page-115-0) [\[SWS\\_CORE\\_00345\]](#page-115-1) [\[SWS\\_CORE\\_00346\]](#page-116-0) [\[SWS\\_CORE\\_00349\]](#page-114-1) [\[SWS\\_CORE\\_00350\]](#page-114-2) [\[SWS\\_CORE\\_00351\]](#page-114-3) [\[SWS\\_CORE\\_00352\]](#page-115-2) [\[SWS\\_CORE\\_00353\]](#page-116-1) [\[SWS\\_CORE\\_00354\]](#page-117-0) [\[SWS\\_CORE\\_00361\]](#page-99-2) [\[SWS\\_CORE\\_00400\]](#page-95-2) [\[SWS\\_CORE\\_00411\]](#page-95-3) [\[SWS\\_CORE\\_00412\]](#page-96-1) [\[SWS\\_CORE\\_00421\]](#page-96-2) [\[SWS\\_CORE\\_00431\]](#page-96-3)

4

5

237 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00432\]](#page-97-0) [\[SWS\\_CORE\\_00441\]](#page-97-1) [\[SWS\\_CORE\\_00442\]](#page-97-2) [\[SWS\\_CORE\\_00443\]](#page-97-3) [\[SWS\\_CORE\\_00444\]](#page-98-1) [\[SWS\\_CORE\\_00480\]](#page-98-2) [\[SWS\\_CORE\\_00490\]](#page-99-3) [\[SWS\\_CORE\\_00501\]](#page-53-1) [\[SWS\\_CORE\\_00512\]](#page-53-2) [\[SWS\\_CORE\\_00513\]](#page-53-3) [\[SWS\\_CORE\\_00514\]](#page-54-0) [\[SWS\\_CORE\\_00515\]](#page-54-1) [\[SWS\\_CORE\\_00516\]](#page-54-2) [\[SWS\\_CORE\\_00518\]](#page-55-1) [\[SWS\\_CORE\\_00519\]](#page-55-2) [\[SWS\\_CORE\\_00571\]](#page-55-3) [\[SWS\\_CORE\\_00572\]](#page-56-1) [\[SWS\\_CORE\\_00601\]](#page-56-2) [\[SWS\\_CORE\\_00611\]](#page-57-0) [\[SWS\\_CORE\\_00612\]](#page-58-0) [\[SWS\\_CORE\\_00613\]](#page-58-1) [\[SWS\\_CORE\\_00701\]](#page-59-2) [\[SWS\\_CORE\\_00711\]](#page-59-3) [\[SWS\\_CORE\\_00712\]](#page-60-0) [\[SWS\\_CORE\\_00721\]](#page-60-1) [\[SWS\\_CORE\\_00722\]](#page-60-2) [\[SWS\\_CORE\\_00723\]](#page-60-3) [\[SWS\\_CORE\\_00724\]](#page-61-0) [\[SWS\\_CORE\\_00725\]](#page-61-1) [\[SWS\\_CORE\\_00726\]](#page-61-2) [\[SWS\\_CORE\\_00727\]](#page-61-3) [\[SWS\\_CORE\\_00731\]](#page-62-0) [\[SWS\\_CORE\\_00732\]](#page-62-1) [\[SWS\\_CORE\\_00733\]](#page-62-2) [\[SWS\\_CORE\\_00734\]](#page-63-0) [\[SWS\\_CORE\\_00735\]](#page-63-1) [\[SWS\\_CORE\\_00736\]](#page-63-2) [\[SWS\\_CORE\\_00741\]](#page-64-0) [\[SWS\\_CORE\\_00742\]](#page-64-1)

4

5

238 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00743\]](#page-64-2) [\[SWS\\_CORE\\_00744\]](#page-65-0) [\[SWS\\_CORE\\_00745\]](#page-65-1) [\[SWS\\_CORE\\_00751\]](#page-65-2) [\[SWS\\_CORE\\_00752\]](#page-66-0) [\[SWS\\_CORE\\_00753\]](#page-66-1) [\[SWS\\_CORE\\_00754\]](#page-67-0) [\[SWS\\_CORE\\_00755\]](#page-67-1) [\[SWS\\_CORE\\_00756\]](#page-68-0) [\[SWS\\_CORE\\_00757\]](#page-68-1) [\[SWS\\_CORE\\_00758\]](#page-69-0) [\[SWS\\_CORE\\_00759\]](#page-67-2) [\[SWS\\_CORE\\_00761\]](#page-70-0) [\[SWS\\_CORE\\_00762\]](#page-71-0) [\[SWS\\_CORE\\_00763\]](#page-71-1) [\[SWS\\_CORE\\_00765\]](#page-72-0) [\[SWS\\_CORE\\_00766\]](#page-72-1) [\[SWS\\_CORE\\_00767\]](#page-73-0) [\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769\]](#page-72-2) [\[SWS\\_CORE\\_00780\]](#page-86-1) [\[SWS\\_CORE\\_00781\]](#page-86-2) [\[SWS\\_CORE\\_00782\]](#page-87-0) [\[SWS\\_CORE\\_00783\]](#page-87-1) [\[SWS\\_CORE\\_00784\]](#page-87-2) [\[SWS\\_CORE\\_00785\]](#page-88-0) [\[SWS\\_CORE\\_00786\]](#page-88-1) [\[SWS\\_CORE\\_00787\]](#page-89-0) [\[SWS\\_CORE\\_00788\]](#page-89-1) [\[SWS\\_CORE\\_00789\]](#page-89-2) [\[SWS\\_CORE\\_00796\]](#page-90-2) [\[SWS\\_CORE\\_00801\]](#page-74-1) [\[SWS\\_CORE\\_00811\]](#page-75-0) [\[SWS\\_CORE\\_00812\]](#page-75-1) [\[SWS\\_CORE\\_00821\]](#page-75-2) [\[SWS\\_CORE\\_00823\]](#page-75-3) [\[SWS\\_CORE\\_00824\]](#page-76-0) [\[SWS\\_CORE\\_00825\]](#page-76-1) [\[SWS\\_CORE\\_00826\]](#page-76-2)

4

5

239 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_01390\]](#page-140-1) Global operator== for Vector [\[SWS\\_CORE\\_01391\]](#page-140-2) Global operator!= for Vector [\[SWS\\_CORE\\_01392\]](#page-141-0) Global operator< for Vector [\[SWS\\_CORE\\_01393\]](#page-141-1) Global operator<= for Vector [\[SWS\\_CORE\\_01394\]](#page-141-2) Global operator> for Vector [\[SWS\\_CORE\\_01395\]](#page-142-0) Global operator>= for Vector

[\[SWS\\_CORE\\_00827\]](#page-76-3) [\[SWS\\_CORE\\_00831\]](#page-77-0) [\[SWS\\_CORE\\_00834\]](#page-77-1) [\[SWS\\_CORE\\_00835\]](#page-77-2) [\[SWS\\_CORE\\_00836\]](#page-78-0) [\[SWS\\_CORE\\_00841\]](#page-78-1) [\[SWS\\_CORE\\_00842\]](#page-78-2) [\[SWS\\_CORE\\_00843\]](#page-79-0) [\[SWS\\_CORE\\_00844\]](#page-79-1) [\[SWS\\_CORE\\_00845\]](#page-80-0) [\[SWS\\_CORE\\_00851\]](#page-80-1) [\[SWS\\_CORE\\_00852\]](#page-80-2) [\[SWS\\_CORE\\_00853\]](#page-81-0) [\[SWS\\_CORE\\_00855\]](#page-81-1) [\[SWS\\_CORE\\_00857\]](#page-81-2) [\[SWS\\_CORE\\_00858\]](#page-82-0) [\[SWS\\_CORE\\_00861\]](#page-83-0) [\[SWS\\_CORE\\_00863\]](#page-83-1) [\[SWS\\_CORE\\_00865\]](#page-84-1) [\[SWS\\_CORE\\_00866\]](#page-84-2) [\[SWS\\_CORE\\_00867\]](#page-85-0) [\[SWS\\_CORE\\_01201\]](#page-123-2) [\[SWS\\_CORE\\_01296\]](#page-136-2)

[\[SWS\\_CORE\\_01900\]](#page-156-0) [\[SWS\\_CORE\\_01901\]](#page-156-1) [\[SWS\\_CORE\\_01911\]](#page-156-2) [\[SWS\\_CORE\\_01912\]](#page-157-0) [SWS\_CORE\_01913] [\[SWS\\_CORE\\_01914\]](#page-157-1) [\[SWS\\_CORE\\_01915\]](#page-157-2) [\[SWS\\_CORE\\_01916\]](#page-158-0) [\[SWS\\_CORE\\_01917\]](#page-158-1) [\[SWS\\_CORE\\_01918\]](#page-159-0)

4

5

240 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_01919\]](#page-159-1) [\[SWS\\_CORE\\_01920\]](#page-159-2) [\[SWS\\_CORE\\_01921\]](#page-157-3) [\[SWS\\_CORE\\_01931\]](#page-159-3) [\[SWS\\_CORE\\_01941\]](#page-160-0) [\[SWS\\_CORE\\_01942\]](#page-160-1) [\[SWS\\_CORE\\_01943\]](#page-160-2) [\[SWS\\_CORE\\_01944\]](#page-161-0) [\[SWS\\_CORE\\_01945\]](#page-162-0) [\[SWS\\_CORE\\_01946\]](#page-162-1) [\[SWS\\_CORE\\_01947\]](#page-163-0) [\[SWS\\_CORE\\_01948\]](#page-163-1) [\[SWS\\_CORE\\_01949\]](#page-164-0) [\[SWS\\_CORE\\_01950\]](#page-164-1) [\[SWS\\_CORE\\_01951\]](#page-164-2) [\[SWS\\_CORE\\_01952\]](#page-165-0) [\[SWS\\_CORE\\_01961\]](#page-165-1) [\[SWS\\_CORE\\_01962\]](#page-165-2) [\[SWS\\_CORE\\_01963\]](#page-166-0) [\[SWS\\_CORE\\_01964\]](#page-166-1) [\[SWS\\_CORE\\_01965\]](#page-166-2) [\[SWS\\_CORE\\_01966\]](#page-167-0) [\[SWS\\_CORE\\_01967\]](#page-167-1) [\[SWS\\_CORE\\_01968\]](#page-168-1) [\[SWS\\_CORE\\_01969\]](#page-168-2) [\[SWS\\_CORE\\_01970\]](#page-168-3) [\[SWS\\_CORE\\_01971\]](#page-169-1) [\[SWS\\_CORE\\_01972\]](#page-169-2) [\[SWS\\_CORE\\_01973\]](#page-170-0) [\[SWS\\_CORE\\_01974\]](#page-170-1) [\[SWS\\_CORE\\_01975\]](#page-170-2) [\[SWS\\_CORE\\_01976\]](#page-170-3) [\[SWS\\_CORE\\_01977\]](#page-171-0) [\[SWS\\_CORE\\_01978\]](#page-171-1) [\[SWS\\_CORE\\_01979\]](#page-171-2) [\[SWS\\_CORE\\_01990\]](#page-172-0) [\[SWS\\_CORE\\_01991\]](#page-172-1) [\[SWS\\_CORE\\_01992\]](#page-172-2) [\[SWS\\_CORE\\_01993\]](#page-173-0)

4

[\[SWS\\_CORE\\_03323\]](#page-154-2) Comparison of subsequence with a subsequence of a StringView

5

241 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_03303\]](#page-147-0) Constructor from implicit StringView [\[SWS\\_CORE\\_03306\]](#page-149-0) Assignment from implicit StringView [\[SWS\\_CORE\\_03309\]](#page-148-2) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-150-1) Replacement with implicit StringView

[\[SWS\\_CORE\\_03311\]](#page-149-2) Insertion of implicit StringView

[\[SWS\\_CORE\\_01994\]](#page-173-1)

[\[SWS\\_CORE\\_04011\]](#page-198-1) [\[SWS\\_CORE\\_04012\]](#page-198-2) [\[SWS\\_CORE\\_04013\]](#page-198-3) [\[SWS\\_CORE\\_04021\]](#page-199-1) [\[SWS\\_CORE\\_04022\]](#page-199-2) [\[SWS\\_CORE\\_04031\]](#page-200-2) [\[SWS\\_CORE\\_04032\]](#page-200-3) [\[SWS\\_CORE\\_04110\]](#page-201-0) [\[SWS\\_CORE\\_04111\]](#page-201-1) [\[SWS\\_CORE\\_04112\]](#page-201-2) [\[SWS\\_CORE\\_04113\]](#page-202-0) [\[SWS\\_CORE\\_04120\]](#page-202-1) [\[SWS\\_CORE\\_04121\]](#page-202-2) [\[SWS\\_CORE\\_04130\]](#page-203-0) [\[SWS\\_CORE\\_04131\]](#page-203-1) [\[SWS\\_CORE\\_04132\]](#page-203-2) [\[SWS\\_CORE\\_04200\]](#page-197-3) [\[SWS\\_CORE\\_05200\]](#page-90-3) [\[SWS\\_CORE\\_05211\]](#page-91-2) [\[SWS\\_CORE\\_05212\]](#page-91-3) [\[SWS\\_CORE\\_05221\]](#page-91-4) [\[SWS\\_CORE\\_05231\]](#page-92-0) [\[SWS\\_CORE\\_05232\]](#page-92-1) [\[SWS\\_CORE\\_05241\]](#page-92-2) [\[SWS\\_CORE\\_05242\]](#page-92-3) [\[SWS\\_CORE\\_05243\]](#page-93-1) [\[SWS\\_CORE\\_05244\]](#page-93-2) [\[SWS\\_CORE\\_05280\]](#page-93-3) [\[SWS\\_CORE\\_05290\]](#page-94-2) [\[SWS\\_CORE\\_06221\]](#page-106-2) [\[SWS\\_CORE\\_06222\]](#page-106-3) [\[SWS\\_CORE\\_06223\]](#page-107-0)

4

**Number Heading**

[\[SWS\\_CORE\\_10109\]](#page-44-9) Equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-44-10) Non-equality comparison for ara::core::Byte

**Table C.10: Changed Specification Items in R20-11**

242 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_06225\]](#page-108-0) [\[SWS\\_CORE\\_06226\]](#page-108-1) [\[SWS\\_CORE\\_06227\]](#page-109-0) [\[SWS\\_CORE\\_06228\]](#page-109-1) [\[SWS\\_CORE\\_06229\]](#page-110-0) [\[SWS\\_CORE\\_06230\]](#page-110-1) [\[SWS\\_CORE\\_06231\]](#page-111-0) [\[SWS\\_CORE\\_06232\]](#page-112-0) [\[SWS\\_CORE\\_06233\]](#page-107-1) [\[SWS\\_CORE\\_06234\]](#page-107-2) [\[SWS\\_CORE\\_06235\]](#page-107-3) [\[SWS\\_CORE\\_06236\]](#page-109-2) [\[SWS\\_CORE\\_06340\]](#page-118-2) [\[SWS\\_CORE\\_06341\]](#page-118-3) [\[SWS\\_CORE\\_06342\]](#page-119-0) [\[SWS\\_CORE\\_06343\]](#page-120-0) [\[SWS\\_CORE\\_06344\]](#page-121-0) [\[SWS\\_CORE\\_06345\]](#page-121-1) [\[SWS\\_CORE\\_06349\]](#page-119-1) [\[SWS\\_CORE\\_06350\]](#page-119-2) [\[SWS\\_CORE\\_06351\]](#page-120-1) [\[SWS\\_CORE\\_06352\]](#page-120-2) [\[SWS\\_CORE\\_06353\]](#page-121-2) [\[SWS\\_CORE\\_06354\]](#page-122-0) [\[SWS\\_CORE\\_08001\]](#page-176-3) [\[SWS\\_CORE\\_08021\]](#page-177-0) [\[SWS\\_CORE\\_08029\]](#page-178-0) [\[SWS\\_CORE\\_08032\]](#page-179-0) [\[SWS\\_CORE\\_08041\]](#page-181-0) [\[SWS\\_CORE\\_08042\]](#page-179-1) [\[SWS\\_CORE\\_08043\]](#page-179-2) [\[SWS\\_CORE\\_08044\]](#page-180-0) [\[SWS\\_CORE\\_08045\]](#page-180-1) [\[SWS\\_CORE\\_08046\]](#page-180-2) [\[SWS\\_CORE\\_10001\]](#page-204-2) [\[SWS\\_CORE\\_10002\]](#page-204-3)

<span id="page-242-0"></span>**C.4.3 Deleted Specification Items in R20-11**

<span id="page-242-2"></span>**C.5.1 Added Specification Items in R19-11**

[\[SWS\\_CORE\\_00005\]](#page-25-5) Handling of failed default allocations

[\[SWS\\_CORE\\_00003\]](#page-25-3) Handling of Violations [\[SWS\\_CORE\\_00004\]](#page-25-4) Handling of Corruptions

[\[SWS\\_CORE\\_00014\]](#page-35-5) The Core error domain

**AUTOSAR R19-03.**

**Number Heading**

[\[SWS\\_CORE\\_00050\]](#page-205-0) [\[SWS\\_CORE\\_00051\]](#page-205-1) [\[SWS\\_CORE\\_00052\]](#page-206-1) [\[SWS\\_CORE\\_00131\]](#page-49-1) [\[SWS\\_CORE\\_00132\]](#page-49-2) [\[SWS\\_CORE\\_00133\]](#page-50-0) [\[SWS\\_CORE\\_00134\]](#page-50-1) [\[SWS\\_CORE\\_00135\]](#page-49-3) [\[SWS\\_CORE\\_00136\]](#page-50-2) [\[SWS\\_CORE\\_00137\]](#page-51-0) [\[SWS\\_CORE\\_00138\]](#page-51-1) [\[SWS\\_CORE\\_00151\]](#page-51-2) [\[SWS\\_CORE\\_00152\]](#page-52-0) [\[SWS\\_CORE\\_00153\]](#page-52-1) [\[SWS\\_CORE\\_00154\]](#page-52-2) [\[SWS\\_CORE\\_00322\]](#page-100-2) [\[SWS\\_CORE\\_00323\]](#page-100-3) [\[SWS\\_CORE\\_00325\]](#page-101-0) [\[SWS\\_CORE\\_00326\]](#page-102-0) [\[SWS\\_CORE\\_00327\]](#page-103-0) [\[SWS\\_CORE\\_00328\]](#page-103-1) [\[SWS\\_CORE\\_00329\]](#page-103-2) [\[SWS\\_CORE\\_00330\]](#page-104-0) [\[SWS\\_CORE\\_00331\]](#page-104-1) [\[SWS\\_CORE\\_00332\]](#page-106-1)

<span id="page-242-1"></span>**C.5 Specification Item History of this document compared to**

5

243 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

none

4

5

244 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00333\]](#page-101-1) [\[SWS\\_CORE\\_00334\]](#page-100-4) [\[SWS\\_CORE\\_00335\]](#page-101-2) [\[SWS\\_CORE\\_00336\]](#page-102-1) [\[SWS\\_CORE\\_00341\]](#page-113-2) [\[SWS\\_CORE\\_00342\]](#page-113-3) [\[SWS\\_CORE\\_00343\]](#page-114-0) [\[SWS\\_CORE\\_00344\]](#page-115-0) [\[SWS\\_CORE\\_00345\]](#page-115-1) [\[SWS\\_CORE\\_00346\]](#page-116-0) [\[SWS\\_CORE\\_00349\]](#page-114-1) [\[SWS\\_CORE\\_00350\]](#page-114-2) [\[SWS\\_CORE\\_00351\]](#page-114-3) [\[SWS\\_CORE\\_00352\]](#page-115-2) [\[SWS\\_CORE\\_00353\]](#page-116-1) [\[SWS\\_CORE\\_00354\]](#page-117-0) [\[SWS\\_CORE\\_00412\]](#page-96-1) [\[SWS\\_CORE\\_00441\]](#page-97-1) [\[SWS\\_CORE\\_00442\]](#page-97-2) [\[SWS\\_CORE\\_00443\]](#page-97-3) [\[SWS\\_CORE\\_00444\]](#page-98-1) [\[SWS\\_CORE\\_00480\]](#page-98-2) [\[SWS\\_CORE\\_00490\]](#page-99-3) [\[SWS\\_CORE\\_00512\]](#page-53-2) [\[SWS\\_CORE\\_00513\]](#page-53-3) [\[SWS\\_CORE\\_00514\]](#page-54-0) [\[SWS\\_CORE\\_00515\]](#page-54-1) [\[SWS\\_CORE\\_00516\]](#page-54-2) [\[SWS\\_CORE\\_00518\]](#page-55-1) [\[SWS\\_CORE\\_00519\]](#page-55-2) [\[SWS\\_CORE\\_00571\]](#page-55-3) [\[SWS\\_CORE\\_00572\]](#page-56-1) [\[SWS\\_CORE\\_00611\]](#page-57-0) [\[SWS\\_CORE\\_00612\]](#page-58-0) [\[SWS\\_CORE\\_00613\]](#page-58-1) [\[SWS\\_CORE\\_00721\]](#page-60-1) [\[SWS\\_CORE\\_00722\]](#page-60-2) [\[SWS\\_CORE\\_00723\]](#page-60-3) [\[SWS\\_CORE\\_00724\]](#page-61-0)

4

5

245 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00725\]](#page-61-1) [\[SWS\\_CORE\\_00726\]](#page-61-2) [\[SWS\\_CORE\\_00727\]](#page-61-3) [\[SWS\\_CORE\\_00731\]](#page-62-0) [\[SWS\\_CORE\\_00732\]](#page-62-1) [\[SWS\\_CORE\\_00733\]](#page-62-2) [\[SWS\\_CORE\\_00734\]](#page-63-0) [\[SWS\\_CORE\\_00735\]](#page-63-1) [\[SWS\\_CORE\\_00736\]](#page-63-2) [\[SWS\\_CORE\\_00741\]](#page-64-0) [\[SWS\\_CORE\\_00742\]](#page-64-1) [\[SWS\\_CORE\\_00743\]](#page-64-2) [\[SWS\\_CORE\\_00744\]](#page-65-0) [\[SWS\\_CORE\\_00745\]](#page-65-1) [\[SWS\\_CORE\\_00751\]](#page-65-2) [\[SWS\\_CORE\\_00752\]](#page-66-0) [\[SWS\\_CORE\\_00753\]](#page-66-1) [\[SWS\\_CORE\\_00754\]](#page-67-0) [\[SWS\\_CORE\\_00755\]](#page-67-1) [\[SWS\\_CORE\\_00756\]](#page-68-0) [\[SWS\\_CORE\\_00757\]](#page-68-1) [\[SWS\\_CORE\\_00758\]](#page-69-0) [\[SWS\\_CORE\\_00759\]](#page-67-2) [\[SWS\\_CORE\\_00761\]](#page-70-0) [\[SWS\\_CORE\\_00762\]](#page-71-0) [\[SWS\\_CORE\\_00763\]](#page-71-1) [\[SWS\\_CORE\\_00765\]](#page-72-0) [\[SWS\\_CORE\\_00766\]](#page-72-1) [\[SWS\\_CORE\\_00767\]](#page-73-0) [\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769\]](#page-72-2) [\[SWS\\_CORE\\_00780\]](#page-86-1) [\[SWS\\_CORE\\_00781\]](#page-86-2) [\[SWS\\_CORE\\_00782\]](#page-87-0) [\[SWS\\_CORE\\_00783\]](#page-87-1) [\[SWS\\_CORE\\_00784\]](#page-87-2) [\[SWS\\_CORE\\_00785\]](#page-88-0) [\[SWS\\_CORE\\_00786\]](#page-88-1) [\[SWS\\_CORE\\_00787\]](#page-89-0)

4

5

246 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_00788\]](#page-89-1) [\[SWS\\_CORE\\_00789\]](#page-89-2) [\[SWS\\_CORE\\_00796\]](#page-90-2) [\[SWS\\_CORE\\_00821\]](#page-75-2) [\[SWS\\_CORE\\_00823\]](#page-75-3) [\[SWS\\_CORE\\_00824\]](#page-76-0) [\[SWS\\_CORE\\_00825\]](#page-76-1) [\[SWS\\_CORE\\_00826\]](#page-76-2) [\[SWS\\_CORE\\_00827\]](#page-76-3) [\[SWS\\_CORE\\_00831\]](#page-77-0) [\[SWS\\_CORE\\_00834\]](#page-77-1) [\[SWS\\_CORE\\_00835\]](#page-77-2) [\[SWS\\_CORE\\_00836\]](#page-78-0) [\[SWS\\_CORE\\_00841\]](#page-78-1) [\[SWS\\_CORE\\_00842\]](#page-78-2) [\[SWS\\_CORE\\_00843\]](#page-79-0) [\[SWS\\_CORE\\_00844\]](#page-79-1) [\[SWS\\_CORE\\_00845\]](#page-80-0) [\[SWS\\_CORE\\_00851\]](#page-80-1) [\[SWS\\_CORE\\_00852\]](#page-80-2) [\[SWS\\_CORE\\_00853\]](#page-81-0) [\[SWS\\_CORE\\_00855\]](#page-81-1) [\[SWS\\_CORE\\_00857\]](#page-81-2) [\[SWS\\_CORE\\_00858\]](#page-82-0) [\[SWS\\_CORE\\_00861\]](#page-83-0) [\[SWS\\_CORE\\_00863\]](#page-83-1) [\[SWS\\_CORE\\_00865\]](#page-84-1) [\[SWS\\_CORE\\_00866\]](#page-84-2) [\[SWS\\_CORE\\_00867\]](#page-85-0) [\[SWS\\_CORE\\_01941\]](#page-160-0) [\[SWS\\_CORE\\_01942\]](#page-160-1) [\[SWS\\_CORE\\_01943\]](#page-160-2) [\[SWS\\_CORE\\_01944\]](#page-161-0) [\[SWS\\_CORE\\_01945\]](#page-162-0) [\[SWS\\_CORE\\_01946\]](#page-162-1) [\[SWS\\_CORE\\_01947\]](#page-163-0) [\[SWS\\_CORE\\_01948\]](#page-163-1) [\[SWS\\_CORE\\_01949\]](#page-164-0) [\[SWS\\_CORE\\_01950\]](#page-164-1)

4

5

247 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_03000\]](#page-146-0) BasicString type

[\[SWS\\_CORE\\_04012\]](#page-198-2) [\[SWS\\_CORE\\_04022\]](#page-199-2) [\[SWS\\_CORE\\_04032\]](#page-200-3) [\[SWS\\_CORE\\_04110\]](#page-201-0) [\[SWS\\_CORE\\_04111\]](#page-201-1) [\[SWS\\_CORE\\_04112\]](#page-201-2) [\[SWS\\_CORE\\_04113\]](#page-202-0) [\[SWS\\_CORE\\_04120\]](#page-202-1) [\[SWS\\_CORE\\_04121\]](#page-202-2) [\[SWS\\_CORE\\_04130\]](#page-203-0) [\[SWS\\_CORE\\_04131\]](#page-203-1) [\[SWS\\_CORE\\_04132\]](#page-203-2)

[\[SWS\\_CORE\\_01951\]](#page-164-2) [\[SWS\\_CORE\\_01952\]](#page-165-0) [\[SWS\\_CORE\\_01961\]](#page-165-1) [\[SWS\\_CORE\\_01962\]](#page-165-2) [\[SWS\\_CORE\\_01963\]](#page-166-0) [\[SWS\\_CORE\\_01964\]](#page-166-1) [\[SWS\\_CORE\\_01965\]](#page-166-2) [\[SWS\\_CORE\\_01966\]](#page-167-0) [\[SWS\\_CORE\\_01967\]](#page-167-1) [\[SWS\\_CORE\\_01968\]](#page-168-1) [\[SWS\\_CORE\\_01969\]](#page-168-2) [\[SWS\\_CORE\\_01970\]](#page-168-3) [\[SWS\\_CORE\\_01971\]](#page-169-1) [\[SWS\\_CORE\\_01972\]](#page-169-2) [\[SWS\\_CORE\\_01973\]](#page-170-0) [\[SWS\\_CORE\\_01974\]](#page-170-1) [\[SWS\\_CORE\\_01975\]](#page-170-2) [\[SWS\\_CORE\\_01976\]](#page-170-3) [\[SWS\\_CORE\\_01977\]](#page-171-0) [\[SWS\\_CORE\\_01978\]](#page-171-1) [\[SWS\\_CORE\\_01979\]](#page-171-2) [\[SWS\\_CORE\\_01990\]](#page-172-0) [\[SWS\\_CORE\\_01991\]](#page-172-1) [\[SWS\\_CORE\\_01992\]](#page-172-2) [\[SWS\\_CORE\\_01993\]](#page-173-0) [\[SWS\\_CORE\\_01994\]](#page-173-1)

4

5

248 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

**Number Heading**

[\[SWS\\_CORE\\_04200\]](#page-197-3) [\[SWS\\_CORE\\_05200\]](#page-90-3) [\[SWS\\_CORE\\_05211\]](#page-91-2) [\[SWS\\_CORE\\_05212\]](#page-91-3) [\[SWS\\_CORE\\_05221\]](#page-91-4) [\[SWS\\_CORE\\_05231\]](#page-92-0) [\[SWS\\_CORE\\_05232\]](#page-92-1) [\[SWS\\_CORE\\_05241\]](#page-92-2) [\[SWS\\_CORE\\_05242\]](#page-92-3) [\[SWS\\_CORE\\_05243\]](#page-93-1) [\[SWS\\_CORE\\_05244\]](#page-93-2) [\[SWS\\_CORE\\_05280\]](#page-93-3) [\[SWS\\_CORE\\_05290\]](#page-94-2) [\[SWS\\_CORE\\_06221\]](#page-106-2) [\[SWS\\_CORE\\_06222\]](#page-106-3) [\[SWS\\_CORE\\_06223\]](#page-107-0) [\[SWS\\_CORE\\_06225\]](#page-108-0) [\[SWS\\_CORE\\_06226\]](#page-108-1) [\[SWS\\_CORE\\_06227\]](#page-109-0) [\[SWS\\_CORE\\_06228\]](#page-109-1) [\[SWS\\_CORE\\_06229\]](#page-110-0) [\[SWS\\_CORE\\_06230\]](#page-110-1) [\[SWS\\_CORE\\_06231\]](#page-111-0) [\[SWS\\_CORE\\_06232\]](#page-112-0) [\[SWS\\_CORE\\_06233\]](#page-107-1) [\[SWS\\_CORE\\_06234\]](#page-107-2) [\[SWS\\_CORE\\_06235\]](#page-107-3) [\[SWS\\_CORE\\_06236\]](#page-109-2) [\[SWS\\_CORE\\_06340\]](#page-118-2) [\[SWS\\_CORE\\_06341\]](#page-118-3) [\[SWS\\_CORE\\_06342\]](#page-119-0) [\[SWS\\_CORE\\_06343\]](#page-120-0) [\[SWS\\_CORE\\_06344\]](#page-121-0) [\[SWS\\_CORE\\_06345\]](#page-121-1) [\[SWS\\_CORE\\_06349\]](#page-119-1) [\[SWS\\_CORE\\_06350\]](#page-119-2) [\[SWS\\_CORE\\_06351\]](#page-120-1) [\[SWS\\_CORE\\_06352\]](#page-120-2) [\[SWS\\_CORE\\_06353\]](#page-121-2)

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-43-3) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-44-1) Size of type ara::core::Byte

[\[SWS\\_CORE\\_10102\]](#page-44-2) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-44-3) Creation of ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-44-5) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-44-6) Implicit conversion from other types [\[SWS\\_CORE\\_10107\]](#page-44-7) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-44-8) Conversion to unsigned char

[\[SWS\\_CORE\\_10104\]](#page-44-4) Default-constructed ara::core::Byte instances

[\[SWS\\_CORE\\_10109\]](#page-44-9) Equality comparison for byte ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-44-10) Non-equality comparison for byte ara::core::Byte

[\[SWS\\_CORE\\_10200\]](#page-38-3) Valid InstanceSpecifier representations

[\[SWS\\_CORE\\_10202\]](#page-39-3) Construction of InstanceSpecifier objects

[\[SWS\\_CORE\\_00040\]](#page-39-2) Errors originating from C++ standard classes

**Table C.11: Added Specification Items in R19-11**

5

249 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_10201\]](#page-38-4) Validation of meta-model paths

<span id="page-248-0"></span>**C.5.2 Changed Specification Items in R19-11**

[\[SWS\\_CORE\\_03296\]](#page-154-0) swap overload for BasicString [\[SWS\\_CORE\\_03301\]](#page-151-0) Implicit conversion to StringView

**Number Heading**

[\[SWS\\_CORE\\_00002\]](#page-25-2) Handling of Errors

[\[SWS\\_CORE\\_03001\]](#page-155-1) String type

[\[SWS\\_CORE\\_06354\]](#page-122-0) [\[SWS\\_CORE\\_08021\]](#page-177-0) [\[SWS\\_CORE\\_08029\]](#page-178-0) [\[SWS\\_CORE\\_08032\]](#page-179-0) [\[SWS\\_CORE\\_08041\]](#page-181-0) [\[SWS\\_CORE\\_08042\]](#page-179-1) [\[SWS\\_CORE\\_08043\]](#page-179-2) [\[SWS\\_CORE\\_08044\]](#page-180-0) [\[SWS\\_CORE\\_08045\]](#page-180-1) [\[SWS\\_CORE\\_08046\]](#page-180-2) [\[SWS\\_CORE\\_10001\]](#page-204-2) [\[SWS\\_CORE\\_10002\]](#page-204-3)

4

**Number Heading**

[\[SWS\\_CORE\\_03302\]](#page-146-2) Constructor from StringView

[\[SWS\\_CORE\\_03304\]](#page-147-1) operator= from StringView [\[SWS\\_CORE\\_03305\]](#page-148-0) Assignment from StringView

[\[SWS\\_CORE\\_03307\]](#page-147-2) operator+ from StringView [\[SWS\\_CORE\\_03308\]](#page-148-1) Concatenation of StringView

[\[SWS\\_CORE\\_03310\]](#page-149-1) Insertion of StringView

[\[SWS\\_CORE\\_03303\]](#page-147-0) Constructor from implicit StringView

[\[SWS\\_CORE\\_03306\]](#page-149-0) Assignment from implicit StringView

[\[SWS\\_CORE\\_03309\]](#page-148-2) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-150-1) Replacement with implicit StringView

[\[SWS\\_CORE\\_03314\]](#page-151-1) Replacement of iterator range with StringView

[\[SWS\\_CORE\\_03317\]](#page-152-1) Forward-find of character set within a StringView [\[SWS\\_CORE\\_03318\]](#page-152-2) Reverse-find of character set within a StringView [\[SWS\\_CORE\\_03319\]](#page-153-0) Forward-find of character set not within a StringView [\[SWS\\_CORE\\_03320\]](#page-153-1) Reverse-find of character set not within a StringView

[\[SWS\\_CORE\\_03322\]](#page-154-1) Comparison of subsequence with a StringView

[\[SWS\\_CORE\\_03323\]](#page-154-2) Comparison of subsequence with a subsequence of a StringView

**Table C.12: Changed Specification Items in R19-11**

**Table C.13: Deleted Specification Items in R19-11**

250 of 250 Document ID 903: AUTOSAR\_AP\_SWS\_Core

[\[SWS\\_CORE\\_03311\]](#page-149-2) Insertion of implicit StringView [\[SWS\\_CORE\\_03312\]](#page-150-0) Replacement with StringView

[\[SWS\\_CORE\\_03315\]](#page-151-2) Forward-find a StringView [\[SWS\\_CORE\\_03316\]](#page-152-0) Reverse-find a StringView

[\[SWS\\_CORE\\_03321\]](#page-153-2) Comparison with a StringView

<span id="page-249-0"></span>**C.5.3 Deleted Specification Items in R19-11**

[SWS\_CORE\_00001] Handling of Fatal Errors [SWS\_CORE\_00012] The POSIX error domain

**Number Heading**