• Extend ara::core::Abort to allow

• Add support for registering multiple

ara::core:Promise into a single one

multiple arguments

• Add full specification of ara::core::String and ara::core::BasicString • Forbid user extensions of standardized AUTOSAR

AbortHandlers • Merge header files of ara::core::Future and

namespaces

**Document Title** Specification of Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 903

Platform Core

**Document Change History**

1 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

• Add spec items for error handling

ScaleLinearAndTexttable, taken over

SWS\_CommunicationManagement • Refine scope of ara::core::Initialize

• Align Span with std::span from the

• Reduce requirements imposed on

• Rename document into "Adaptive

• Add specifications about "Explicit

• Add specification about reserved

• Add section about async signal

• Extend error domain scope with vendor-defined error domains • Add specifications about defining

• Various extensions and fixes to the

• Rename document into "Adaptive

• Adapt some APIs to C++14's enhanced capabilities

definitions

from

• Add specifications for

C++20 standard

Platform Core"

symbol prefixes

SteadyClock

handling Violations

Operation Abortion"

safety of ARA APIs

own error domains

• Incorporate contents of

C++ data types

SWS\_General

Core"

2 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

• Add specification of class

2021-11-25 R21-11

2020-11-30 R20-11

AUTOSAR Release Management

AUTOSAR Release Management

• Rework error handling definitions • Add specifications of BasicString and

Byte, and add overloads and template specializations for ErrorCode, Result, Future, and

InstanceSpecifier arguments, and rework the specification of its construction mechanism

• Rework ErrorCode to get rid of "User

• Replace PosixErrorDomain with

• Changed Document Status from

• Add specification of the template specialization Result<void, E>

• Add chapter 4 with limitations of the

• Add chapter 5 with dependencies to

approach to error handling to chapter

• Adapt classes Future and Promise to

• Add global functions for initialization and shutdown of the framework • Add class InstanceSpecifier to

• Add more types and functions from

• Add chapter 2 with acronyms

• Add classes representing the

the error handling approach

current specifications

other modules • Add chapter 7

8

chapter 8

• Initial Release

3 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

the C++ standard

• Rename FutureErrorDomain

• Add bits about validity of

Message" and make "SupportDataType" implementation-defined

CoreErrorDomain

accessor function

Final to published

Promise

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Requirements Specification](#page-24-0) 25

[7.1 General requirements for all Functional Clusters](#page-24-1) . . . . . . . . . . . . . 25 [7.1.1 Initialize/Deinitialize](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2 Functional Specification](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.1 Error handling](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.1.1 Types of unsuccessful operations](#page-27-2) . . . . . . . . . . . 28 [7.2.1.2 Traditional error handling in C and C++](#page-27-3) . . . . . . . . 28

[7.2.1.3 Handling of unsuccessful operations in the Adaptive](#page-28-0)

[7.2.1.4 Facilities for Error Handling](#page-29-0) . . . . . . . . . . . . . . 30

[7.2.1.5 Duality of ErrorCode and exceptions](#page-33-0) . . . . . . . . . 34 [7.2.1.6 Exception hierarchy](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [7.2.1.7 Creating new error domains](#page-34-0) . . . . . . . . . . . . . . 35

[Platform](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29

[7.2.1.4.1 ErrorCode](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [7.2.1.4.2 ErrorDomain](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [7.2.1.4.3 Result](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.2.1.4.4 Future and Promise](#page-32-1) . . . . . . . . . . . . . . . 33

[7.2.1.7.1 Error condition enumeration](#page-34-1) . . . . . . . . . . 35 [7.2.1.7.2 Exception base class](#page-35-0) . . . . . . . . . . . . . . 36 [7.2.1.7.3 ErrorDomain subclass](#page-35-1) . . . . . . . . . . . . . . 36

[7.2.1.7.5 Non-member MakeErrorCode overload](#page-37-1) . . . . 38 [7.2.1.7.6 C++ pseudo code example](#page-38-0) . . . . . . . . . . . 39

[function](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38

[7.2.1.7.4 Non-member ErrorDomain subclass accessor](#page-37-0)

[7.2.1.8 AUTOSAR error domains](#page-38-1) . . . . . . . . . . . . . . . 39 [7.2.2 Async signal safety](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2.3 Explicit Operation Abortion](#page-39-1) . . . . . . . . . . . . . . . . . . . 40 [7.2.3.1 AbortHandler](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.3.2 SIGABRT handler](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [7.2.4 Advanced data types](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43

5 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.2.4.1 AUTOSAR types](#page-42-1) . . . . . . . . . . . . . . . . . . . . 43

[7.2.4.2 Types derived from the base C++ standard](#page-43-1) . . . . . 44

[7.2.4.3 Types derived from newer C++ standards](#page-46-0) . . . . . . 47

[7.2.5 Initialization and Shutdown](#page-49-0) . . . . . . . . . . . . . . . . . . . 50

[8 API specification](#page-51-0) 52

[8.1 C++ language binding](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 8.1.1 [ErrorDomain](#page-51-2) data type . . . . . . . . . . . . . . . . . . . . 52 8.1.2 [ErrorCode](#page-55-0) data type . . . . . . . . . . . . . . . . . . . . . . 56 8.1.2.1 ErrorCode [non-member operators](#page-58-0) . . . . . . . . . 59 8.1.3 [Exception](#page-59-0) data type . . . . . . . . . . . . . . . . . . . . . . 60 8.1.4 Result [data type](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62 8.1.4.1 Result<void, E> [template specialization](#page-74-0) . . . . . 75 [8.1.4.2 Non-member function overloads](#page-84-0) . . . . . . . . . . . 85 [8.1.5 Core Error Domain](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.1.5.1 CORE error codes](#page-88-1) . . . . . . . . . . . . . . . . . . . 89 8.1.5.2 [CoreException](#page-88-2) type . . . . . . . . . . . . . . . . . 89 8.1.5.3 [CoreErrorDomain](#page-89-0) type . . . . . . . . . . . . . . . 90 8.1.5.4 [GetCoreErrorDomain](#page-91-0) accessor function . . . . . 92 8.1.5.5 MakeErrorCode overload for [CoreErrorDomain](#page-91-1) . 92 8.1.6 Future and Promise [data types](#page-92-0) . . . . . . . . . . . . . . . 93 8.1.6.1 [future\\_errc](#page-92-1) enumeration . . . . . . . . . . . . . . 93 8.1.6.2 [FutureException](#page-93-0) type . . . . . . . . . . . . . . . 94 8.1.6.3 [FutureErrorDomain](#page-93-1) type . . . . . . . . . . . . . . 94 8.1.6.4 [FutureErrorDomain](#page-95-0) accessor function . . . . . . 96 8.1.6.5 MakeErrorCode overload for [FutureErrorDomain](#page-96-0) 97 8.1.6.6 [future\\_status](#page-96-1) enumeration . . . . . . . . . . . . 97 8.1.6.7 Future [data type](#page-97-0) . . . . . . . . . . . . . . . . . . . 98

[7.2.4.1.1 InstanceSpecifier](#page-42-2) . . . . . . . . . . . . . . . . 43 [7.2.4.1.2 ScaleLinearAndTexttable](#page-43-0) . . . . . . . . . . . . 44

[7.2.4.2.1 Array](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . 44 [7.2.4.2.2 Vector](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [7.2.4.2.3 Map](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.2.4.2.4 String and BasicString](#page-44-2) . . . . . . . . . . . . . 45 [7.2.4.2.5 SteadyClock](#page-44-3) . . . . . . . . . . . . . . . . . . . 45 [7.2.4.2.5.1 Definitions of terms](#page-44-4) . . . . . . . . . . . 45 [7.2.4.2.5.2 Clocks in the Adaptive Platform](#page-45-0) . . . . . 46

[7.2.4.3.1 Optional](#page-46-1) . . . . . . . . . . . . . . . . . . . . . 47 [7.2.4.3.2 Variant](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [7.2.4.3.3 StringView](#page-47-1) . . . . . . . . . . . . . . . . . . . . 48 [7.2.4.3.4 Span](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . 48 [7.2.4.3.5 ara::core::Byte](#page-47-3) . . . . . . . . . . . . . . . . . . 48

8.1.6.7.1 Future<void, E> [template specialization](#page-102-0) . 103

8.1.6.8.1 Promise<void, E> [template specialization](#page-111-0) . 112

8.1.6.8 [Promise](#page-107-0) data type . . . . . . . . . . . . . . . . . . . 108

8.1.7 Array [data type](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . 116

6 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[8.1.7.1 Class Array](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . 116 [8.1.7.2 Non-member functions](#page-125-0) . . . . . . . . . . . . . . . . . 126 [8.1.7.3 Tuple interface](#page-128-0) . . . . . . . . . . . . . . . . . . . . . 129 8.1.8 Vector [data type](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . 131 8.1.9 Map [data type](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 134 8.1.10 [Optional](#page-134-0) data type . . . . . . . . . . . . . . . . . . . . . . . 135 8.1.11 [Variant](#page-135-0) data type . . . . . . . . . . . . . . . . . . . . . . . 136 8.1.12 [StringView](#page-136-0) data type . . . . . . . . . . . . . . . . . . . . . 137 [8.1.13 String data types](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . 137 8.1.14 Span [data type](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 146 8.1.15 [SteadyClock](#page-164-0) data type . . . . . . . . . . . . . . . . . . . . 165 8.1.16 [InstanceSpecifier](#page-166-0) data type . . . . . . . . . . . . . . . . 167 8.1.17 [ScaleLinearAndTexttable](#page-171-0) data type . . . . . . . . . . . 172 [8.1.18 Generic helpers](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . 183 [8.1.18.1 ara::core::Byte](#page-182-1) . . . . . . . . . . . . . . . . . . . . . 183 [8.1.18.2 In-place disambiguation tags](#page-183-0) . . . . . . . . . . . . . 184

> 8.1.18.2.1 [in\\_place\\_t](#page-183-1) tag . . . . . . . . . . . . . . . . 184 8.1.18.2.2 [in\\_place\\_type\\_t](#page-184-0) tag . . . . . . . . . . . . . 185 8.1.18.2.3 [in\\_place\\_index\\_t](#page-185-0) tag . . . . . . . . . . . . 186

[8.1.18.3 Non-member container access](#page-185-1) . . . . . . . . . . . . 186 [8.1.19 Initialization and Shutdown](#page-189-0) . . . . . . . . . . . . . . . . . . . 190 [8.1.20 Abnormal process termination](#page-189-1) . . . . . . . . . . . . . . . . . 190

[A Mentioned Manifest Elements](#page-192-0) 193

[B Interfaces to other Functional Clusters \(informative\)](#page-194-0) 195

[C History of Specification Items](#page-195-0) 196

[R20-11.](#page-195-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 196 [C.1.1 Added Traceables in R21-11](#page-195-2) . . . . . . . . . . . . . . . . . . 196 [C.1.2 Changed Traceables in R21-11](#page-196-0) . . . . . . . . . . . . . . . . . 197 [C.1.3 Deleted Traceables in R21-11](#page-207-0) . . . . . . . . . . . . . . . . . 208

[R19-11.](#page-207-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 208 [C.2.1 Added Traceables in R20-11](#page-207-2) . . . . . . . . . . . . . . . . . . 208 [C.2.2 Changed Traceables in R20-11](#page-210-0) . . . . . . . . . . . . . . . . . 211 [C.2.3 Deleted Traceables in R20-11](#page-218-0) . . . . . . . . . . . . . . . . . 219

[R19-03.](#page-218-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 219 [C.3.1 Added Traceables in R19-11](#page-218-2) . . . . . . . . . . . . . . . . . . 219 [C.3.2 Changed Traceables in R19-11](#page-225-0) . . . . . . . . . . . . . . . . . 226 [C.3.3 Deleted Traceables in R19-11](#page-225-1) . . . . . . . . . . . . . . . . . 226

[C.1 Specification Item History of this document compared to AUTOSAR](#page-195-1)

[C.2 Specification Item History of this document compared to AUTOSAR](#page-207-1)

[C.3 Specification Item History of this document compared to AUTOSAR](#page-218-1)

7 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[B.1 Overview](#page-194-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 195 [B.2 Interface Tables](#page-194-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 195 [B.2.1 Functional Cluster initialization](#page-194-3) . . . . . . . . . . . . . . . . . 195

This document defines basic requirements that apply to all Functional Clusters of the

To aid in this, it also defines functionality that applies to the entire framework, including a set of common data types used by multiple Functional Clusters as part of their public

8 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-7-0"></span>**1 Introduction**

Adaptive Platform.

interfaces.

[ara::core::Abort](#page-191-0), usually as a consequence of the detection

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-9-2) AUTOSAR glossary].

**Term Description**

The glossary below includes acronyms and abbreviations relevant to Adaptive Core

<span id="page-8-1"></span>Explicit Operation Abortion Immediate abortion of an API call, which is initiated by calling

UUID *Universally Unique Identifier*, a 128-bit number used to identify information in computer systems

9 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

of a [Violation](#page-27-4).

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<http://www.iso.org>

<span id="page-9-3"></span>[2] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-9-4"></span>[3] List of Adaptive Platform Functional Clusters

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_SWS\_ExecutionManagement

<https://isocpp.org/files/papers/N3857.pdf>

<span id="page-9-8"></span>[7] Specification of Execution Management

<span id="page-9-9"></span>[8] Explanation of ara::com API

AUTOSAR\_EXP\_ARAComAPI

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-9-10"></span>[9] N4659: Working Draft, Standard for ProgrammingLanguage C++

<span id="page-9-11"></span>[10] N4820: Working Draft, Standard for Programming Language C++

<span id="page-9-12"></span>[11] N3857: Improvements to std::future<T> and Related APIs

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<http://www.open-std.org/JTC1/SC22/WG21/docs/papers/2019/n4820.pdf>

10 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-9-6"></span>[5] ValueOrError and ValueOrNone types

AUTOSAR\_TR\_FunctionalClusterShortnames

<span id="page-9-2"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-5"></span>[4] ISO/IEC 14882:2014, Information technology – Programming languages – C++

<span id="page-9-7"></span>[6] Standard for Information Technology–Portable Operating System Interface

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2018/p0786r1.pdf>

<span id="page-10-0"></span>**4 Constraints and assumptions**

should rather be given as specification items.

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter [7.2](#page-27-0) (["Functional Specification"](#page-27-0)) describes some behavior informally that

11 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-10-1"></span>**4.1 Limitations**

this term.

"implementation-defined".

<span id="page-10-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

<span id="page-11-0"></span>**5 Dependencies to other modules**

This Functional Cluster only depends on [\[2\]](#page-9-3), in particular the C++ standard library.

12 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_90001\]](#page-24-2) [\[SWS\\_CORE\\_90002\]](#page-24-3) [\[SWS\\_CORE\\_90003\]](#page-25-0) [\[SWS\\_CORE\\_90004\]](#page-25-1) [\[SWS\\_CORE\\_90005\]](#page-25-2) [\[SWS\\_CORE\\_90006\]](#page-25-3) [\[SWS\\_CORE\\_90020\]](#page-26-1)

[\[SWS\\_CORE\\_10301\]](#page-30-0) [\[SWS\\_CORE\\_10302\]](#page-30-1) [\[SWS\\_CORE\\_10303\]](#page-31-1) [\[SWS\\_CORE\\_10401\]](#page-31-2) [\[SWS\\_CORE\\_10600\]](#page-32-2)

[\[SWS\\_CORE\\_10600\]](#page-32-2) [\[SWS\\_CORE\\_10800\]](#page-33-2)

[\[SWS\\_CORE\\_00010\]](#page-39-2) [\[SWS\\_CORE\\_00011\]](#page-39-3) [\[SWS\\_CORE\\_00013\]](#page-39-4) [\[SWS\\_CORE\\_00014\]](#page-39-5) [\[SWS\\_CORE\\_00016\]](#page-39-6) [\[SWS\\_CORE\\_00040\]](#page-43-3) [\[SWS\\_CORE\\_00110\]](#page-51-3) [\[SWS\\_CORE\\_00121\]](#page-51-4) [\[SWS\\_CORE\\_00122\]](#page-51-5) [\[SWS\\_CORE\\_00123\]](#page-52-0) [\[SWS\\_CORE\\_00131\]](#page-52-1) [\[SWS\\_CORE\\_00132\]](#page-52-2) [\[SWS\\_CORE\\_00133\]](#page-53-0) [\[SWS\\_CORE\\_00134\]](#page-53-1) [\[SWS\\_CORE\\_00135\]](#page-52-3) [\[SWS\\_CORE\\_00136\]](#page-53-2) [\[SWS\\_CORE\\_00137\]](#page-53-3) [\[SWS\\_CORE\\_00138\]](#page-54-0) [\[SWS\\_CORE\\_00151\]](#page-54-1) [\[SWS\\_CORE\\_00152\]](#page-54-2) [\[SWS\\_CORE\\_00153\]](#page-54-3) [\[SWS\\_CORE\\_00154\]](#page-55-1) [\[SWS\\_CORE\\_00321\]](#page-97-1) [\[SWS\\_CORE\\_00322\]](#page-97-2)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-2"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-12-4"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-12-5"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

environment.

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

Platform shall support source code portability for AUTOSAR

<span id="page-12-1"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_CORE\\_90001\]](#page-24-2)

<span id="page-12-6"></span><span id="page-12-3"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_CORE\\_00052\]](#page-191-1) **[RS\_AP\_00128]** Error reporting. [\[SWS\\_CORE\\_00002\]](#page-29-2)

13 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

shall represent a rich and modern programming

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_CORE\\_00323\]](#page-97-3) [\[SWS\\_CORE\\_00325\]](#page-98-0) [\[SWS\\_CORE\\_00326\]](#page-98-1) [\[SWS\\_CORE\\_00327\]](#page-99-0) [\[SWS\\_CORE\\_00328\]](#page-99-1) [\[SWS\\_CORE\\_00329\]](#page-100-0) [\[SWS\\_CORE\\_00330\]](#page-100-1) [\[SWS\\_CORE\\_00331\]](#page-100-2) [\[SWS\\_CORE\\_00332\]](#page-101-0) [\[SWS\\_CORE\\_00333\]](#page-98-2) [\[SWS\\_CORE\\_00334\]](#page-97-4) [\[SWS\\_CORE\\_00335\]](#page-98-3) [\[SWS\\_CORE\\_00336\]](#page-99-2) [\[SWS\\_CORE\\_00337\]](#page-101-1) [\[SWS\\_CORE\\_00340\]](#page-107-1) [\[SWS\\_CORE\\_00341\]](#page-107-2) [\[SWS\\_CORE\\_00342\]](#page-108-0) [\[SWS\\_CORE\\_00343\]](#page-108-1) [\[SWS\\_CORE\\_00344\]](#page-109-0) [\[SWS\\_CORE\\_00345\]](#page-109-1) [\[SWS\\_CORE\\_00346\]](#page-110-0) [\[SWS\\_CORE\\_00349\]](#page-108-2) [\[SWS\\_CORE\\_00350\]](#page-108-3) [\[SWS\\_CORE\\_00351\]](#page-109-2) [\[SWS\\_CORE\\_00352\]](#page-109-3) [\[SWS\\_CORE\\_00353\]](#page-110-1) [\[SWS\\_CORE\\_00354\]](#page-110-2) [\[SWS\\_CORE\\_00355\]](#page-111-1) [\[SWS\\_CORE\\_00356\]](#page-111-2) [\[SWS\\_CORE\\_00361\]](#page-96-2) [\[SWS\\_CORE\\_00400\]](#page-92-2) [\[SWS\\_CORE\\_00411\]](#page-93-2) [\[SWS\\_CORE\\_00412\]](#page-93-3) [\[SWS\\_CORE\\_00421\]](#page-93-4) [\[SWS\\_CORE\\_00431\]](#page-94-0) [\[SWS\\_CORE\\_00432\]](#page-94-1) [\[SWS\\_CORE\\_00441\]](#page-94-2) [\[SWS\\_CORE\\_00442\]](#page-94-3) [\[SWS\\_CORE\\_00443\]](#page-95-1) [\[SWS\\_CORE\\_00444\]](#page-95-2) [\[SWS\\_CORE\\_00480\]](#page-95-3) [\[SWS\\_CORE\\_00490\]](#page-96-3) [\[SWS\\_CORE\\_00501\]](#page-55-2) [\[SWS\\_CORE\\_00512\]](#page-56-0) [\[SWS\\_CORE\\_00513\]](#page-56-1) [\[SWS\\_CORE\\_00514\]](#page-56-2) [\[SWS\\_CORE\\_00515\]](#page-57-0) [\[SWS\\_CORE\\_00516\]](#page-57-1)

**Requirement Description Satisfied by**

14 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_00518\]](#page-57-2) [\[SWS\\_CORE\\_00519\]](#page-57-3) [\[SWS\\_CORE\\_00571\]](#page-58-1) [\[SWS\\_CORE\\_00572\]](#page-58-2) [\[SWS\\_CORE\\_00601\]](#page-59-1) [\[SWS\\_CORE\\_00611\]](#page-59-2) [\[SWS\\_CORE\\_00612\]](#page-60-0) [\[SWS\\_CORE\\_00613\]](#page-60-1) [\[SWS\\_CORE\\_00614\]](#page-61-1) [\[SWS\\_CORE\\_00615\]](#page-59-3) [\[SWS\\_CORE\\_00616\]](#page-59-4) [\[SWS\\_CORE\\_00617\]](#page-60-2) [\[SWS\\_CORE\\_00618\]](#page-61-2) [\[SWS\\_CORE\\_00701\]](#page-61-3) [\[SWS\\_CORE\\_00711\]](#page-62-0) [\[SWS\\_CORE\\_00712\]](#page-62-1) [\[SWS\\_CORE\\_00721\]](#page-62-2) [\[SWS\\_CORE\\_00722\]](#page-62-3) [\[SWS\\_CORE\\_00723\]](#page-63-0) [\[SWS\\_CORE\\_00724\]](#page-63-1) [\[SWS\\_CORE\\_00725\]](#page-63-2) [\[SWS\\_CORE\\_00726\]](#page-63-3) [\[SWS\\_CORE\\_00727\]](#page-64-0) [\[SWS\\_CORE\\_00731\]](#page-64-1) [\[SWS\\_CORE\\_00732\]](#page-64-2) [\[SWS\\_CORE\\_00733\]](#page-64-3) [\[SWS\\_CORE\\_00734\]](#page-65-0) [\[SWS\\_CORE\\_00735\]](#page-65-1) [\[SWS\\_CORE\\_00736\]](#page-65-2) [\[SWS\\_CORE\\_00741\]](#page-66-0) [\[SWS\\_CORE\\_00742\]](#page-66-1) [\[SWS\\_CORE\\_00743\]](#page-66-2) [\[SWS\\_CORE\\_00744\]](#page-67-0) [\[SWS\\_CORE\\_00745\]](#page-67-1) [\[SWS\\_CORE\\_00751\]](#page-67-2) [\[SWS\\_CORE\\_00752\]](#page-67-3) [\[SWS\\_CORE\\_00753\]](#page-68-0) [\[SWS\\_CORE\\_00754\]](#page-68-1) [\[SWS\\_CORE\\_00755\]](#page-69-0) [\[SWS\\_CORE\\_00756\]](#page-69-1) [\[SWS\\_CORE\\_00757\]](#page-69-2) [\[SWS\\_CORE\\_00758\]](#page-69-3) [\[SWS\\_CORE\\_00759\]](#page-68-2) [\[SWS\\_CORE\\_00761\]](#page-71-0) [\[SWS\\_CORE\\_00762\]](#page-71-1) [\[SWS\\_CORE\\_00763\]](#page-71-2) [\[SWS\\_CORE\\_00764\]](#page-72-0) [\[SWS\\_CORE\\_00765\]](#page-72-1)

**Requirement Description Satisfied by**

15 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_00766\]](#page-72-2) [\[SWS\\_CORE\\_00767\]](#page-73-0) [\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769\]](#page-73-2) [\[SWS\\_CORE\\_00770\]](#page-70-0) [\[SWS\\_CORE\\_00771\]](#page-70-1) [\[SWS\\_CORE\\_00772\]](#page-70-2) [\[SWS\\_CORE\\_00773\]](#page-70-3) [\[SWS\\_CORE\\_00780\]](#page-84-1) [\[SWS\\_CORE\\_00781\]](#page-84-2) [\[SWS\\_CORE\\_00782\]](#page-84-3) [\[SWS\\_CORE\\_00783\]](#page-85-0) [\[SWS\\_CORE\\_00784\]](#page-85-1) [\[SWS\\_CORE\\_00785\]](#page-85-2) [\[SWS\\_CORE\\_00786\]](#page-86-0) [\[SWS\\_CORE\\_00787\]](#page-86-1) [\[SWS\\_CORE\\_00788\]](#page-87-0) [\[SWS\\_CORE\\_00789\]](#page-87-1) [\[SWS\\_CORE\\_00796\]](#page-87-2) [\[SWS\\_CORE\\_00801\]](#page-74-1) [\[SWS\\_CORE\\_00811\]](#page-74-2) [\[SWS\\_CORE\\_00812\]](#page-75-0) [\[SWS\\_CORE\\_00821\]](#page-75-1) [\[SWS\\_CORE\\_00823\]](#page-75-2) [\[SWS\\_CORE\\_00824\]](#page-75-3) [\[SWS\\_CORE\\_00825\]](#page-76-0) [\[SWS\\_CORE\\_00826\]](#page-76-1) [\[SWS\\_CORE\\_00827\]](#page-76-2) [\[SWS\\_CORE\\_00831\]](#page-76-3) [\[SWS\\_CORE\\_00834\]](#page-77-0) [\[SWS\\_CORE\\_00835\]](#page-77-1) [\[SWS\\_CORE\\_00836\]](#page-77-2) [\[SWS\\_CORE\\_00841\]](#page-77-3) [\[SWS\\_CORE\\_00842\]](#page-78-0) [\[SWS\\_CORE\\_00843\]](#page-78-1) [\[SWS\\_CORE\\_00844\]](#page-78-2) [\[SWS\\_CORE\\_00845\]](#page-79-0) [\[SWS\\_CORE\\_00851\]](#page-79-1) [\[SWS\\_CORE\\_00852\]](#page-79-2) [\[SWS\\_CORE\\_00853\]](#page-80-0) [\[SWS\\_CORE\\_00855\]](#page-80-1) [\[SWS\\_CORE\\_00857\]](#page-80-2) [\[SWS\\_CORE\\_00858\]](#page-80-3) [\[SWS\\_CORE\\_00861\]](#page-81-0) [\[SWS\\_CORE\\_00863\]](#page-81-1) [\[SWS\\_CORE\\_00864\]](#page-82-0) [\[SWS\\_CORE\\_00865\]](#page-82-1) [\[SWS\\_CORE\\_00866\]](#page-82-2)

**Requirement Description Satisfied by**

16 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_00867\]](#page-83-0) [\[SWS\\_CORE\\_00868\]](#page-81-2) [\[SWS\\_CORE\\_00869\]](#page-81-3) [\[SWS\\_CORE\\_00870\]](#page-83-1) [\[SWS\\_CORE\\_01030\]](#page-46-2) [\[SWS\\_CORE\\_01031\]](#page-46-3) [\[SWS\\_CORE\\_01033\]](#page-135-1) [\[SWS\\_CORE\\_01096\]](#page-135-2) [\[SWS\\_CORE\\_01201\]](#page-115-2) [\[SWS\\_CORE\\_01210\]](#page-116-0) [\[SWS\\_CORE\\_01211\]](#page-116-1) [\[SWS\\_CORE\\_01212\]](#page-116-2) [\[SWS\\_CORE\\_01213\]](#page-116-3) [\[SWS\\_CORE\\_01214\]](#page-117-0) [\[SWS\\_CORE\\_01215\]](#page-117-1) [\[SWS\\_CORE\\_01216\]](#page-117-2) [\[SWS\\_CORE\\_01217\]](#page-117-3) [\[SWS\\_CORE\\_01218\]](#page-118-0) [\[SWS\\_CORE\\_01219\]](#page-118-1) [\[SWS\\_CORE\\_01220\]](#page-118-2) [\[SWS\\_CORE\\_01241\]](#page-118-3) [\[SWS\\_CORE\\_01242\]](#page-119-0) [\[SWS\\_CORE\\_01250\]](#page-119-1) [\[SWS\\_CORE\\_01251\]](#page-119-2) [\[SWS\\_CORE\\_01252\]](#page-119-3) [\[SWS\\_CORE\\_01253\]](#page-120-0) [\[SWS\\_CORE\\_01254\]](#page-120-1) [\[SWS\\_CORE\\_01255\]](#page-120-2) [\[SWS\\_CORE\\_01256\]](#page-121-0) [\[SWS\\_CORE\\_01257\]](#page-121-1) [\[SWS\\_CORE\\_01258\]](#page-121-2) [\[SWS\\_CORE\\_01259\]](#page-121-3) [\[SWS\\_CORE\\_01260\]](#page-122-0) [\[SWS\\_CORE\\_01261\]](#page-122-1) [\[SWS\\_CORE\\_01262\]](#page-122-2) [\[SWS\\_CORE\\_01263\]](#page-122-3) [\[SWS\\_CORE\\_01264\]](#page-123-0) [\[SWS\\_CORE\\_01265\]](#page-123-1) [\[SWS\\_CORE\\_01266\]](#page-123-2) [\[SWS\\_CORE\\_01267\]](#page-124-0) [\[SWS\\_CORE\\_01268\]](#page-124-1) [\[SWS\\_CORE\\_01269\]](#page-124-2) [\[SWS\\_CORE\\_01270\]](#page-124-3) [\[SWS\\_CORE\\_01271\]](#page-125-1) [\[SWS\\_CORE\\_01272\]](#page-125-2) [\[SWS\\_CORE\\_01280\]](#page-128-1) [\[SWS\\_CORE\\_01281\]](#page-128-2) [\[SWS\\_CORE\\_01282\]](#page-129-0)

**Requirement Description Satisfied by**

17 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01283\]](#page-130-1) [\[SWS\\_CORE\\_01284\]](#page-130-2) [\[SWS\\_CORE\\_01285\]](#page-129-1) [\[SWS\\_CORE\\_01290\]](#page-125-3) [\[SWS\\_CORE\\_01291\]](#page-126-0) [\[SWS\\_CORE\\_01292\]](#page-126-1) [\[SWS\\_CORE\\_01293\]](#page-126-2) [\[SWS\\_CORE\\_01294\]](#page-127-0) [\[SWS\\_CORE\\_01295\]](#page-127-1) [\[SWS\\_CORE\\_01296\]](#page-127-2) [\[SWS\\_CORE\\_01301\]](#page-131-0) [\[SWS\\_CORE\\_01390\]](#page-131-1) [\[SWS\\_CORE\\_01391\]](#page-131-2) [\[SWS\\_CORE\\_01392\]](#page-132-0) [\[SWS\\_CORE\\_01393\]](#page-132-1) [\[SWS\\_CORE\\_01394\]](#page-132-2) [\[SWS\\_CORE\\_01395\]](#page-133-1) [\[SWS\\_CORE\\_01396\]](#page-133-2) [\[SWS\\_CORE\\_01400\]](#page-133-3) [\[SWS\\_CORE\\_01496\]](#page-134-1) [\[SWS\\_CORE\\_01601\]](#page-135-3) [\[SWS\\_CORE\\_01696\]](#page-136-2) [\[SWS\\_CORE\\_01900\]](#page-146-0) [\[SWS\\_CORE\\_01901\]](#page-146-1) [\[SWS\\_CORE\\_01911\]](#page-146-2) [\[SWS\\_CORE\\_01912\]](#page-146-3) [\[SWS\\_CORE\\_01914\]](#page-147-0) [\[SWS\\_CORE\\_01915\]](#page-147-1) [\[SWS\\_CORE\\_01916\]](#page-148-0) [\[SWS\\_CORE\\_01917\]](#page-148-1) [\[SWS\\_CORE\\_01918\]](#page-149-0) [\[SWS\\_CORE\\_01919\]](#page-149-1) [\[SWS\\_CORE\\_01920\]](#page-149-2) [\[SWS\\_CORE\\_01921\]](#page-147-2) [\[SWS\\_CORE\\_01922\]](#page-148-2) [\[SWS\\_CORE\\_01923\]](#page-148-3) [\[SWS\\_CORE\\_01931\]](#page-150-0) [\[SWS\\_CORE\\_01941\]](#page-150-1) [\[SWS\\_CORE\\_01942\]](#page-150-2) [\[SWS\\_CORE\\_01943\]](#page-150-3) [\[SWS\\_CORE\\_01944\]](#page-151-0) [\[SWS\\_CORE\\_01945\]](#page-152-0) [\[SWS\\_CORE\\_01946\]](#page-152-1) [\[SWS\\_CORE\\_01947\]](#page-153-0) [\[SWS\\_CORE\\_01948\]](#page-153-1) [\[SWS\\_CORE\\_01949\]](#page-154-0) [\[SWS\\_CORE\\_01950\]](#page-154-1) [\[SWS\\_CORE\\_01951\]](#page-154-2)

**Requirement Description Satisfied by**

18 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01952\]](#page-155-0) [\[SWS\\_CORE\\_01953\]](#page-151-1) [\[SWS\\_CORE\\_01954\]](#page-152-2) [\[SWS\\_CORE\\_01959\]](#page-158-0) [\[SWS\\_CORE\\_01960\]](#page-159-0) [\[SWS\\_CORE\\_01961\]](#page-155-1) [\[SWS\\_CORE\\_01962\]](#page-155-2) [\[SWS\\_CORE\\_01963\]](#page-156-0) [\[SWS\\_CORE\\_01964\]](#page-156-1) [\[SWS\\_CORE\\_01965\]](#page-156-2) [\[SWS\\_CORE\\_01966\]](#page-157-0) [\[SWS\\_CORE\\_01967\]](#page-157-1) [\[SWS\\_CORE\\_01968\]](#page-157-2) [\[SWS\\_CORE\\_01969\]](#page-158-1) [\[SWS\\_CORE\\_01970\]](#page-158-2) [\[SWS\\_CORE\\_01971\]](#page-159-1) [\[SWS\\_CORE\\_01972\]](#page-159-2) [\[SWS\\_CORE\\_01973\]](#page-159-3) [\[SWS\\_CORE\\_01974\]](#page-160-0) [\[SWS\\_CORE\\_01975\]](#page-160-1) [\[SWS\\_CORE\\_01976\]](#page-160-2) [\[SWS\\_CORE\\_01977\]](#page-161-0) [\[SWS\\_CORE\\_01978\]](#page-161-1) [\[SWS\\_CORE\\_01979\]](#page-161-2) [\[SWS\\_CORE\\_01980\]](#page-163-0) [\[SWS\\_CORE\\_01981\]](#page-164-1) [\[SWS\\_CORE\\_01990\]](#page-162-0) [\[SWS\\_CORE\\_01991\]](#page-162-1) [\[SWS\\_CORE\\_01992\]](#page-162-2) [\[SWS\\_CORE\\_01993\]](#page-163-1) [\[SWS\\_CORE\\_01994\]](#page-163-2) [\[SWS\\_CORE\\_02001\]](#page-136-3) [\[SWS\\_CORE\\_03000\]](#page-137-0) [\[SWS\\_CORE\\_03001\]](#page-145-1) [\[SWS\\_CORE\\_03012\]](#page-137-1) [\[SWS\\_CORE\\_03296\]](#page-145-2) [\[SWS\\_CORE\\_03301\]](#page-141-0) [\[SWS\\_CORE\\_03302\]](#page-137-2) [\[SWS\\_CORE\\_03303\]](#page-137-3) [\[SWS\\_CORE\\_03304\]](#page-138-0) [\[SWS\\_CORE\\_03305\]](#page-139-0) [\[SWS\\_CORE\\_03306\]](#page-139-1) [\[SWS\\_CORE\\_03307\]](#page-138-1) [\[SWS\\_CORE\\_03308\]](#page-138-2) [\[SWS\\_CORE\\_03309\]](#page-139-2) [\[SWS\\_CORE\\_03310\]](#page-140-0) [\[SWS\\_CORE\\_03311\]](#page-140-1) [\[SWS\\_CORE\\_03312\]](#page-140-2)

**Requirement Description Satisfied by**

19 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_03313\]](#page-141-1) [\[SWS\\_CORE\\_03314\]](#page-141-2) [\[SWS\\_CORE\\_03315\]](#page-142-0) [\[SWS\\_CORE\\_03316\]](#page-142-1) [\[SWS\\_CORE\\_03317\]](#page-142-2) [\[SWS\\_CORE\\_03318\]](#page-143-0) [\[SWS\\_CORE\\_03319\]](#page-143-1) [\[SWS\\_CORE\\_03320\]](#page-143-2) [\[SWS\\_CORE\\_03321\]](#page-144-0) [\[SWS\\_CORE\\_03322\]](#page-144-1) [\[SWS\\_CORE\\_03323\]](#page-144-2) [\[SWS\\_CORE\\_04011\]](#page-183-2) [\[SWS\\_CORE\\_04012\]](#page-183-3) [\[SWS\\_CORE\\_04013\]](#page-183-4) [\[SWS\\_CORE\\_04021\]](#page-184-1) [\[SWS\\_CORE\\_04022\]](#page-184-2) [\[SWS\\_CORE\\_04023\]](#page-184-3) [\[SWS\\_CORE\\_04031\]](#page-185-2) [\[SWS\\_CORE\\_04032\]](#page-185-3) [\[SWS\\_CORE\\_04033\]](#page-185-4) [\[SWS\\_CORE\\_04110\]](#page-186-0) [\[SWS\\_CORE\\_04111\]](#page-186-1) [\[SWS\\_CORE\\_04112\]](#page-186-2) [\[SWS\\_CORE\\_04113\]](#page-187-0) [\[SWS\\_CORE\\_04120\]](#page-187-1) [\[SWS\\_CORE\\_04121\]](#page-187-2) [\[SWS\\_CORE\\_04130\]](#page-188-0) [\[SWS\\_CORE\\_04131\]](#page-188-1) [\[SWS\\_CORE\\_04132\]](#page-188-2) [\[SWS\\_CORE\\_04200\]](#page-182-2) [\[SWS\\_CORE\\_05200\]](#page-88-3) [\[SWS\\_CORE\\_05211\]](#page-88-4) [\[SWS\\_CORE\\_05212\]](#page-88-5) [\[SWS\\_CORE\\_05221\]](#page-89-1) [\[SWS\\_CORE\\_05231\]](#page-89-2) [\[SWS\\_CORE\\_05232\]](#page-89-3) [\[SWS\\_CORE\\_05241\]](#page-90-0) [\[SWS\\_CORE\\_05242\]](#page-90-1) [\[SWS\\_CORE\\_05243\]](#page-90-2) [\[SWS\\_CORE\\_05244\]](#page-90-3) [\[SWS\\_CORE\\_05280\]](#page-91-2) [\[SWS\\_CORE\\_05290\]](#page-91-3) [\[SWS\\_CORE\\_06221\]](#page-102-1) [\[SWS\\_CORE\\_06222\]](#page-102-2) [\[SWS\\_CORE\\_06223\]](#page-103-0) [\[SWS\\_CORE\\_06225\]](#page-103-1) [\[SWS\\_CORE\\_06226\]](#page-104-0) [\[SWS\\_CORE\\_06227\]](#page-104-1)

**Requirement Description Satisfied by**

20 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_06228\]](#page-105-0) [\[SWS\\_CORE\\_06229\]](#page-105-1) [\[SWS\\_CORE\\_06230\]](#page-105-2) [\[SWS\\_CORE\\_06231\]](#page-106-0) [\[SWS\\_CORE\\_06232\]](#page-107-3) [\[SWS\\_CORE\\_06233\]](#page-103-2) [\[SWS\\_CORE\\_06234\]](#page-102-3) [\[SWS\\_CORE\\_06235\]](#page-103-3) [\[SWS\\_CORE\\_06236\]](#page-104-2) [\[SWS\\_CORE\\_06237\]](#page-106-1) [\[SWS\\_CORE\\_06340\]](#page-111-3) [\[SWS\\_CORE\\_06341\]](#page-112-0) [\[SWS\\_CORE\\_06342\]](#page-112-1) [\[SWS\\_CORE\\_06343\]](#page-113-0) [\[SWS\\_CORE\\_06344\]](#page-113-1) [\[SWS\\_CORE\\_06345\]](#page-114-0) [\[SWS\\_CORE\\_06349\]](#page-112-2) [\[SWS\\_CORE\\_06350\]](#page-112-3) [\[SWS\\_CORE\\_06351\]](#page-113-2) [\[SWS\\_CORE\\_06352\]](#page-113-3) [\[SWS\\_CORE\\_06353\]](#page-114-1) [\[SWS\\_CORE\\_06354\]](#page-114-2) [\[SWS\\_CORE\\_06355\]](#page-115-3) [\[SWS\\_CORE\\_06356\]](#page-115-4) [\[SWS\\_CORE\\_06401\]](#page-164-2) [\[SWS\\_CORE\\_06411\]](#page-165-0) [\[SWS\\_CORE\\_06412\]](#page-165-1) [\[SWS\\_CORE\\_06413\]](#page-165-2) [\[SWS\\_CORE\\_06414\]](#page-165-3) [\[SWS\\_CORE\\_06431\]](#page-166-1) [\[SWS\\_CORE\\_06432\]](#page-166-2) [\[SWS\\_CORE\\_08101\]](#page-171-1) [\[SWS\\_CORE\\_08111\]](#page-172-0) [\[SWS\\_CORE\\_08121\]](#page-172-1) [\[SWS\\_CORE\\_08122\]](#page-174-0) [\[SWS\\_CORE\\_08123\]](#page-172-2) [\[SWS\\_CORE\\_08124\]](#page-173-0) [\[SWS\\_CORE\\_08125\]](#page-173-1) [\[SWS\\_CORE\\_08126\]](#page-174-1) [\[SWS\\_CORE\\_08127\]](#page-173-2) [\[SWS\\_CORE\\_08128\]](#page-173-3) [\[SWS\\_CORE\\_08129\]](#page-174-2) [\[SWS\\_CORE\\_08141\]](#page-175-0) [\[SWS\\_CORE\\_08180\]](#page-175-1) [\[SWS\\_CORE\\_08181\]](#page-175-2) [\[SWS\\_CORE\\_08182\]](#page-176-0) [\[SWS\\_CORE\\_08183\]](#page-176-1) [\[SWS\\_CORE\\_08184\]](#page-176-2)

**Requirement Description Satisfied by**

21 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_08185\]](#page-177-0) [\[SWS\\_CORE\\_08186\]](#page-177-1) [\[SWS\\_CORE\\_08187\]](#page-177-2) [\[SWS\\_CORE\\_08188\]](#page-178-0) [\[SWS\\_CORE\\_08189\]](#page-178-1) [\[SWS\\_CORE\\_08190\]](#page-179-0) [\[SWS\\_CORE\\_08191\]](#page-179-1) [\[SWS\\_CORE\\_08192\]](#page-179-2) [\[SWS\\_CORE\\_08193\]](#page-180-0) [\[SWS\\_CORE\\_08194\]](#page-180-1) [\[SWS\\_CORE\\_08195\]](#page-180-2) [\[SWS\\_CORE\\_08196\]](#page-181-0) [\[SWS\\_CORE\\_08197\]](#page-181-1) [\[SWS\\_CORE\\_08198\]](#page-182-3) [\[SWS\\_CORE\\_08199\]](#page-182-4) [\[SWS\\_CORE\\_10100\]](#page-48-0) [\[SWS\\_CORE\\_10101\]](#page-48-1) [\[SWS\\_CORE\\_10102\]](#page-48-2) [\[SWS\\_CORE\\_10103\]](#page-48-3) [\[SWS\\_CORE\\_10104\]](#page-48-4) [\[SWS\\_CORE\\_10105\]](#page-48-5) [\[SWS\\_CORE\\_10106\]](#page-48-6) [\[SWS\\_CORE\\_10107\]](#page-48-7) [\[SWS\\_CORE\\_10108\]](#page-48-8) [\[SWS\\_CORE\\_10109\]](#page-48-9) [\[SWS\\_CORE\\_10110\]](#page-48-10) [\[SWS\\_CORE\\_10200\]](#page-42-3) [\[SWS\\_CORE\\_10201\]](#page-42-4) [\[SWS\\_CORE\\_10202\]](#page-43-4) [\[SWS\\_CORE\\_10203\]](#page-42-5) [\[SWS\\_CORE\\_10300\]](#page-30-2) [\[SWS\\_CORE\\_10400\]](#page-32-3) [\[SWS\\_CORE\\_10900\]](#page-35-2) [\[SWS\\_CORE\\_10901\]](#page-35-3) [\[SWS\\_CORE\\_10902\]](#page-35-4) [\[SWS\\_CORE\\_10903\]](#page-35-5) [\[SWS\\_CORE\\_10910\]](#page-35-6) [\[SWS\\_CORE\\_10911\]](#page-35-7) [\[SWS\\_CORE\\_10912\]](#page-35-8) [\[SWS\\_CORE\\_10930\]](#page-35-9) [\[SWS\\_CORE\\_10931\]](#page-36-0) [\[SWS\\_CORE\\_10932\]](#page-36-1) [\[SWS\\_CORE\\_10933\]](#page-36-2) [\[SWS\\_CORE\\_10934\]](#page-36-3) [\[SWS\\_CORE\\_10950\]](#page-36-4) [\[SWS\\_CORE\\_10951\]](#page-36-5) [\[SWS\\_CORE\\_10952\]](#page-36-6) [\[SWS\\_CORE\\_10953\]](#page-36-7)

**Requirement Description Satisfied by**

22 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_10980\]](#page-37-2) [\[SWS\\_CORE\\_10981\]](#page-37-3) [\[SWS\\_CORE\\_10982\]](#page-37-4) [\[SWS\\_CORE\\_10990\]](#page-37-5) [\[SWS\\_CORE\\_10991\]](#page-37-6) [\[SWS\\_CORE\\_10999\]](#page-34-2) [\[SWS\\_CORE\\_11000\]](#page-46-4) [\[SWS\\_CORE\\_11200\]](#page-44-5) [\[SWS\\_CORE\\_11300\]](#page-44-6) [\[SWS\\_CORE\\_11400\]](#page-44-7) [\[SWS\\_CORE\\_11600\]](#page-47-4) [\[SWS\\_CORE\\_11800\]](#page-46-5) [\[SWS\\_CORE\\_11801\]](#page-46-6) [\[SWS\\_CORE\\_11900\]](#page-47-5) [\[SWS\\_CORE\\_12000\]](#page-44-8) [\[SWS\\_CORE\\_12200\]](#page-47-6) [\[SWS\\_CORE\\_12402\]](#page-40-1) [\[SWS\\_CORE\\_12403\]](#page-40-2) [\[SWS\\_CORE\\_12404\]](#page-40-3) [\[SWS\\_CORE\\_12405\]](#page-41-1) [\[SWS\\_CORE\\_12406\]](#page-41-2) [\[SWS\\_CORE\\_12407\]](#page-40-4)

[\[SWS\\_CORE\\_00050\]](#page-190-0) [\[SWS\\_CORE\\_00051\]](#page-190-1) [\[SWS\\_CORE\\_00052\]](#page-191-1) [\[SWS\\_CORE\\_00053\]](#page-190-2) [\[SWS\\_CORE\\_00054\]](#page-191-2)

[\[SWS\\_CORE\\_08029\]](#page-168-0)

[\[SWS\\_CORE\\_08032\]](#page-168-1)

[\[SWS\\_CORE\\_08032\]](#page-168-1)

[\[SWS\\_CORE\\_10800\]](#page-33-2)

[\[SWS\\_CORE\\_00002\]](#page-29-2)

[\[SWS\\_CORE\\_00501\]](#page-55-2) [\[SWS\\_CORE\\_08001\]](#page-166-3) [\[SWS\\_CORE\\_10932\]](#page-36-1)

[\[SWS\\_CORE\\_00002\]](#page-29-2) [\[SWS\\_CORE\\_00003\]](#page-29-3) [\[SWS\\_CORE\\_00004\]](#page-29-4) [\[SWS\\_CORE\\_00005\]](#page-29-5) [\[SWS\\_CORE\\_00020\]](#page-27-5) [\[SWS\\_CORE\\_00021\]](#page-27-6) [\[SWS\\_CORE\\_00022\]](#page-27-7) [\[SWS\\_CORE\\_00023\]](#page-27-8) [\[SWS\\_CORE\\_10600\]](#page-32-2) [\[SWS\\_CORE\\_15001\]](#page-50-0) [\[SWS\\_CORE\\_15002\]](#page-50-1)

[\[SWS\\_CORE\\_00617\]](#page-60-2)

23 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Requirement Description Satisfied by**

<span id="page-22-8"></span>**[RS\_AP\_00132]** noexcept behavior of API

<span id="page-22-5"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-22-6"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-22-2"></span>**[RS\_AP\_00138]** Return type of asynchronous

<span id="page-22-1"></span>**[RS\_AP\_00139]** Return type of synchronous

<span id="page-22-0"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-22-3"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

functions

destructors

function calls.

function calls.

operations.

<span id="page-22-4"></span>**[RS\_AP\_00145]** Availability of special member functions.

<span id="page-22-7"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_CORE\\_00052\]](#page-191-1)

[\[SWS\\_CORE\\_10001\]](#page-189-2) [\[SWS\\_CORE\\_10002\]](#page-189-3) [\[SWS\\_CORE\\_15003\]](#page-49-1) [\[SWS\\_CORE\\_15004\]](#page-49-2)

[\[SWS\\_CORE\\_08032\]](#page-168-1)

[\[SWS\\_CORE\\_08001\]](#page-166-3) [\[SWS\\_CORE\\_08021\]](#page-166-4) [\[SWS\\_CORE\\_08022\]](#page-167-0) [\[SWS\\_CORE\\_08023\]](#page-167-1) [\[SWS\\_CORE\\_08024\]](#page-167-2) [\[SWS\\_CORE\\_08025\]](#page-168-2) [\[SWS\\_CORE\\_08029\]](#page-168-0) [\[SWS\\_CORE\\_08041\]](#page-170-0) [\[SWS\\_CORE\\_08042\]](#page-169-0) [\[SWS\\_CORE\\_08043\]](#page-169-1) [\[SWS\\_CORE\\_08044\]](#page-169-2) [\[SWS\\_CORE\\_08045\]](#page-170-1) [\[SWS\\_CORE\\_08046\]](#page-170-2) [\[SWS\\_CORE\\_08081\]](#page-171-2) [\[SWS\\_CORE\\_08082\]](#page-171-3)

**Requirement Description Satisfied by**

deployment and reallocation of AUTOSAR Application Software

to specify system development

24 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-23-0"></span>**[RS\_Main\_00011]** Mechanisms for Reliable

Systems

<span id="page-23-1"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

<span id="page-23-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-24-0"></span>**7 Requirements Specification**

<span id="page-24-1"></span>**7.1 General requirements for all Functional Clusters**

specifications and it needs to be respected by platform vendors.

that refer to ARA libraries shall be written in the form

The Functional Cluster short names are defined in [\[3\]](#page-9-4).

#include "ara/exec/execution\_client.h"

use the #include guard symbol ARA\_LOG\_LOGGER\_H\_.

#include "ara/fc/header.h"

Client, which can be accessed with:

in [\[4,](#page-9-5) the C++14 standard] section 16.2.7.

system-wide unique.c*[\(RS\\_AP\\_00111\)](#page-12-2)*

therein:

ter set.

ARA\_<PATH>\_H\_

The goal of this section is to define a common set of basic requirements that apply to all Functional Clusters of the Adaptive Platform. It adds a common part to the

<span id="page-24-2"></span>**[SWS\_CORE\_90001] Include folder structure** dAll #include directives in header files

with "ara" as the first path element, "fc" being the remaining directory path of the implementation's *installed* header file, starting with the Functional Cluster short name, and "header.h" being the filename of the header file.c*[\(RS\\_AP\\_00116,](#page-12-1) [RS\\_AP\\_00111\)](#page-12-2)*

Example: Execution Management (short name "exec") provides class Execution-

The "..." form of #include statements shall be used, due to the recommendation given

<span id="page-24-3"></span>**[SWS\_CORE\_90002] Prevent multiple inclusion of header file** dAll public header files shall prevent multiple inclusion by using #include guards that are likely to be

While uniqueness can generally not be guaranteed, the likelihood of collisions can be decreased with a naming scheme that is regular and results in long symbol names.

The following #include guard naming scheme should be used by implementations for all header files that cover symbols within the ara namespace or a sub-namespace

where <PATH> is the relative path name of the header file within the location of the implementation's *installed* header files, starting with the Functional Cluster name (and omitting the file extension), and with all components of <PATH> separated by underscore ("\_") characters and containing only upper-case characters of the ASCII charac-

Example: The header file included with #include "ara/log/logger.h" should

25 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-25-0"></span>**[SWS\_CORE\_90003]**{DRAFT} dC/C++ preprocessor symbols that start with ARA are

The Adaptive Platform generally avoids the use of C/C++ preprocessor macros. However, in case macros are introduced at some later point in time, any such macro will start with the prefix ARA. Platform vendors should thus not define any symbols (both macros and C/C++ ones) with this prefix, lest they conflict with such future additions to

<span id="page-25-1"></span>**[SWS\_CORE\_90004]**{DRAFT} **Implementation-defined declaration classifiers** dAll APIs shall be implemented with the exact same declaration classifiers that are specified, except for inline and friend, which may be added as necessary.c*[\(RS\\_AP\\_-](#page-12-2)*

[\[4,](#page-9-5) The C++14 standard] defines in chapter 7.1 [dcl.spec] the specifiers that can be used in a declaration; these include, for instance, static, virtual, constexpr, inline and friend. An implementation that uses a different set of specifiers in its declaration of a specified API may be incompatible to the standard, or may allow non-

<span id="page-25-2"></span>**[SWS\_CORE\_90005]**{DRAFT} **Custom declarations and definitions** dImplementation shall not add public declarations or definitions that are not specified in an SWS to the namespace ara or any of its direct sub-namespaces.c*[\(RS\\_AP\\_00111\)](#page-12-2)*

The Adaptive Platform is designed for source code portability. Wherefore any conformant implementation of the Adaptive Platform allows a successful compilation and linking of an Adaptive Application that uses ARA only as specified in the standard. No changes to the source code, and no conditional compilation constructs will be necessary for this if the application only uses constructs from the designated minimum C++ language version. The implementation may provide proprietary, non-ARA interfaces,

<span id="page-25-3"></span>**[SWS\_CORE\_90006]**{DRAFT} dIf a constructor in the ara framework is called with wrong or invalid [ara::core::InstanceSpecifier](#page-166-5), the Functional Cluster implementation shall treat this as a [Violation](#page-27-4) with a standardized log message "Invalid InstanceSpecifer >passed InstanceSpecifier<

The rationale to treat this as a [Violation](#page-27-4) is that this is seen as an integration error which anyway cannot be handled by the caller of the API. Aborting execution is in line

Any other error check within the constructors is defined within the respective SWS.

26 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

reserved for use by AUTOSAR.c*[\(RS\\_AP\\_00111\)](#page-12-2)*

*Note: The order of declarations may be freely chosen.*

as long as they are not contradicting the AP standard.

in ctor >ctor.shortname<".c*[\(RS\\_AP\\_00111\)](#page-12-2)*

with the strategy to fail early.

standardized usage of that API, leading to portability concerns.

the standard.

*[00111\)](#page-12-2)*

[ara::core::Initialize](#page-189-4) allows a central initialization of all included shared libraries of the ARA framework. This could include static initializers or the setup of

The general advice for application developers is to call [ara::core::Initialize](#page-189-4)

<span id="page-26-1"></span>**[SWS\_CORE\_90020]**{DRAFT} dIf functionality is called that depends on prior initialization via [ara::core::Initialize](#page-189-4) and [ara::core::Initialize](#page-189-4) has not been called, the Functional Cluster implementation shall treat this as a [Violation](#page-27-4).c*[\(RS\\_-](#page-12-2)*

The rationale to treat this as a [Violation](#page-27-4) is that it cannot be handled by the caller of the API at the point in time where the error is detected. Aborting execution is the only

27 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

way to signal this kind of systematic error and prevent later failures.

<span id="page-26-0"></span>**7.1.1 Initialize/Deinitialize**

*[AP\\_00111\)](#page-12-2)*

daemon links (details are up to the platform vendor).

right at the entry point of the application.

<span id="page-27-0"></span>**7.2 Functional Specification**

<span id="page-27-1"></span>**7.2.1 Error handling**

the Adaptive Platform:

recoverable.c*[\(RS\\_AP\\_00142\)](#page-22-0)*

[tion](#page-27-10) is non-recoverable.c*[\(RS\\_AP\\_00142\)](#page-22-0)*

<span id="page-27-3"></span>**7.2.1.2 Traditional error handling in C and C++**

non-recoverable.c*[\(RS\\_AP\\_00142\)](#page-22-0)*

Particular emphasis is put on error handling.

<span id="page-27-2"></span>**7.2.1.1 Types of unsuccessful operations**

This section describes the concepts that are introduced with this Functional Cluster.

During execution of an implementation of Adaptive Platform APIs, different abnormal conditions might be detected and need to be handled and/or reported. Based on their nature, the following types of unsuccessful operations are distinguished within

<span id="page-27-9"></span><span id="page-27-5"></span>**[SWS\_CORE\_00020]**{DRAFT} **Semantics of an Error** dAn Error is the inability of an assumed-bug-free API function to fulfill its specified purpose; it is often a consequence of invalid and/or unexpected (i.e. possibly valid, but received in unexpected

<span id="page-27-6"></span><span id="page-27-4"></span>**[SWS\_CORE\_00021]**{DRAFT} **Semantics of a Violation** dA Violation is the consequence of failed pre- or post-conditions of internal state of the application framework. They are the Adaptive Platform's analog to a failed assertion. A [Violation](#page-27-4) is non-

<span id="page-27-10"></span><span id="page-27-7"></span>**[SWS\_CORE\_00022]**{DRAFT} **Semantics of a Corruption** dA Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (including even, for instance, a detected bit flip). A [Corrup-](#page-27-10)

<span id="page-27-8"></span>**[SWS\_CORE\_00023]**{DRAFT} **Semantics of a Failed Default Allocation** dA Failed Default Allocation is the inability of the framework's default memory allocation mechanism to satisfy an allocation request. A Failed Default Allocation is

It is expected that a [Violation](#page-27-4) or [Corruption](#page-27-10) might occur during development of the framework, when new features are just coming together, but will not be experienced by a user (i.e. an application developer), unless there is something seriously wrong in the system's environment (e.g. faulty hardware: [Corruption](#page-27-10)), or basic assumptions about resource requirements are violated ([Violation](#page-27-4)), or possibly the user runs the

The C language largely relies on error codes for any kind of error handling. While it also has the setjmp/longjmp facility for performing "non-local gotos", its use for error

28 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

framework in a configuration that is not supported by its vendor ([Violation](#page-27-4)).

circumstances) input data. An [Error](#page-27-9) is recoverable.c*[\(RS\\_AP\\_00142\)](#page-22-0)*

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

[operations"](#page-27-2)) are to be treated in different ways.

opment of certain safety-critical software in the automotive industry.

<span id="page-28-0"></span>**7.2.1.3 Handling of unsuccessful operations in the Adaptive Platform**

The types of unsuccessful operations defined in section [7.2.1.1](#page-27-2) (["Types of unsuccessful](#page-27-2)

29 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

facility without any type safety.

<span id="page-29-2"></span>**[SWS\_CORE\_00002] Handling of Errors** dAn [Error](#page-27-9) shall be returned from the function as an instance of [ara::core::Result](#page-61-4) or [ara::core::Future](#page-97-5).c*[\(RS\\_AP\\_-](#page-22-0)*

<span id="page-29-3"></span>**[SWS\_CORE\_00003] Handling of Violations** dIf a [Violation](#page-27-4) is detected, then the

• explicitly terminating the process abnormally via a call to [ara::core::Abort](#page-191-0)

<span id="page-29-4"></span>**[SWS\_CORE\_00004] Handling of Corruptions** dIf a [Corruption](#page-27-10) is detected, it shall result in unsuccessful process termination, in an implementation-defined way.c*[\(RS\\_-](#page-22-0)*

*Note: It can either be abnormal or normal unsuccessful termination, depending on the implementation's ability to detect the* [Corruption](#page-27-10) *and to react to it by cleaning up*

<span id="page-29-5"></span>**[SWS\_CORE\_00005] Handling of failed default allocations** dA "failed default allo-

For handling [Errors](#page-27-9), there are a number of data types defined that help in dealing

As its name implies, [ara::core::ErrorCode](#page-55-3) is a form of error code; however, it is a class type, loosely modeled on std::error\_code, and thus allows much more sophisticated handling of errors than the simple error codes as used in typical C APIs. It always contains a low-level error code value and a reference to an error do-

The error code value is an enumeration, typically a scoped one. When stored into a [ara::core::ErrorCode](#page-55-3), it is type-erased into an integral type and thus handled similarly to a C-style error code. The error domain reference defines the context for which the error code value is applicable and thus provides some measure of type

An [ara::core::ErrorCode](#page-55-3) also contains a support data value, which *can* be defined by an implementation of the Adaptive Platform to give a vendor-specific addi-

30 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

cation" shall be treated the same as a [Violation](#page-27-4).c*[\(RS\\_AP\\_00142\)](#page-22-0) Note: An error of a custom allocator is not subject to this definition.*

with them. These are described in the following subsections.

• throwing an exception that is not a subclass of [ara::core::Exception](#page-59-5)

*[00142,](#page-22-0) [RS\\_AP\\_00139,](#page-22-1) [RS\\_AP\\_00128\)](#page-12-3)*

operation shall be terminated by either:

<span id="page-29-0"></span>**7.2.1.4 Facilities for Error Handling**

tional piece of data about the error.

<span id="page-29-1"></span>**7.2.1.4.1 ErrorCode**

main.

safety.

c*[\(RS\\_AP\\_00142\)](#page-22-0)*

*[AP\\_00142\)](#page-22-0)*

*resources.*

<span id="page-30-1"></span>**[SWS\_CORE\_10302]**{DRAFT} **Semantics of ErrorCode** dThe type [ara::core::-](#page-55-3) [ErrorCode](#page-55-3) provides a class interface for storing an error condition. It shall contain

• error domain: reference to the context for which the *error code value* is applicable

• support data value: an optional vendor-specific additional piece of data about the

[ara::core::ErrorCode](#page-55-3) instances are usually not created directly, but only via the

An [ara::core::ErrorCode](#page-55-3) is not restricted to any known set of error domains. Its internal type erasure of the enumeration makes sure that it is a simple (i.e., non-

However, comparison of two [ara::core::ErrorCode](#page-55-3) instances only considers the error code value and the error domain reference; the support data value member is not considered for checking equality. This is due to the way [ara::core:-](#page-55-3) [:ErrorCode](#page-55-3) instances are usually compared against a known set of errors for which

Each of these comparisons will create a temporary [ara::core::ErrorCode](#page-55-3) object for the right-hand side of the comparison, and then compare ec against that. Such automatically created instances naturally do not contain any meaningful support data

<span id="page-30-0"></span>**[SWS\_CORE\_10301]**{DRAFT} **Comparison of ara::core::ErrorCode instances** dAny comparison of two [ara::core::ErrorCode](#page-55-3) instances shall consider only the

This frequent creation of temporary [ara::core::ErrorCode](#page-55-3) instances is expected to be so fast as to induce no noticeable runtime cost. This is usually ensured by

<span id="page-30-2"></span>**[SWS\_CORE\_10300] ErrorCode type properties** dClass [ara::core::ErrorCode](#page-55-3) shall be a *literal type*, as defined in section 3.9-10 [basic.types] of [\[4,](#page-9-5) the C++14 stan-

31 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

• error code value: an integral representation of a low-level error code

forwarding form of the function [ara::core::Result::FromError](#page-65-3).

templated) type which can contain arbitrary errors from arbitrary domains.

these properties:

error

c*[\(RS\\_AP\\_00119\)](#page-12-4)*

to check:

value.

<sup>3</sup> // ...

<sup>5</sup> // ...

following members:

• error code value

• error domain

dard].c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00119\)](#page-12-4)*

<sup>1</sup> ErrorCode ec = ...

<sup>2</sup> if (ec == MyEnum::some\_error)

[ara::core::ErrorCode](#page-55-3) being a *literal type*.

<sup>4</sup> else if (ec == AnotherEnum::another\_error)

[ara::core::ErrorDomain](#page-51-6) is the abstract base class for concrete error domains that are defined within Functional Clusters or even Adaptive Applications. This class is

An error domain has an associated error code enumeration and an associated base exception type. Both these are usually defined in the same namespace as the [ara:-](#page-51-6) [:core::ErrorDomain](#page-51-6) subclass. For normalized access to these associated types, type aliases with standardized names are defined within the [ara::core::Error-](#page-51-6)[Domain](#page-51-6) subclass. This makes the ErrorDomain subclass the root of all data about

<span id="page-31-1"></span>**[SWS\_CORE\_10303]**{DRAFT} **Semantics of ErrorDomain** dThe type [ara::core:-](#page-51-6)

Identity of error domains is defined in terms of unique identifiers. AUTOSAR-defined error domains are given standardized identifiers; user-defined error domains are also

The [ara::core::ErrorDomain](#page-51-6) class definition requires this unique identifier to be of unsigned 64 bit integer type (std::uint64\_t). The range of possible values is large enough to apply UUID-like generation patterns (for UID-64) even if typical UUIDs have 128 bits and are thus larger than that. When a new error domain is created (either an AUTOSAR defined or an user defined one) an according Id shall be randomly generated, which represents this error domain. The uniqueness and standardization of such an Id per error domain is mandatory, since the exchange of information on occured errors between callee and caller (potentially located at different ECUs) is based

<span id="page-31-2"></span>**[SWS\_CORE\_10401]**{DRAFT} **Identity of ErrorDomains** dTwo instances of [ara:-](#page-51-6) [:core::ErrorDomain](#page-51-6) shall compare equal if and only if their unique identifiers are

Given this definition of identity of error domains, it usually makes sense to have only one single instance of each [ara::core::ErrorDomain](#page-51-6) subclass. While new instances of these subclasses can be created by calling their constructors, the recommended way to gain access to these subclasses is to call their non-member accessor functions. For instance, the error domain class [ara::core::FutureErrorDomain](#page-93-5) is referenced by calling [ara::core::GetFutureErrorDomain](#page-95-4); within any process space, this will always return a reference to the same global instance of this class.

For error domains that are modeled in ARXML (as [ApApplicationErrorDomain](#page-192-1)), the C++ language binding will create a C++ class for each such [ApApplication-](#page-192-1)[ErrorDomain](#page-192-1). This C++ class will be a subclass of [ara::core::ErrorDomain](#page-51-6),

ara::core has two pre-defined error domains, called [ara::core::CoreErrorDo](#page-89-4)[main](#page-89-4) (containing the set of errors returned by non-Future/Promise facilities from the

32 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[:ErrorDomain](#page-51-6) defines a context for a set of error conditions.c*[\(RS\\_AP\\_00119\)](#page-12-4)*

loosely based on std::error\_category, but differs significantly from it.

<span id="page-31-0"></span>**7.2.1.4.2 ErrorDomain**

required to define unique identifiers.

errors.

on this Id.

the same.c*[\(RS\\_AP\\_00119\)](#page-12-4)*

and its name will follow a standard scheme.

ara::core Functional Cluster) and [ara::core::FutureErrorDomain](#page-93-5) (containing

Application programmers usually do not interact with class [ara::core::ErrorDo](#page-51-6)[main](#page-51-6) or its subclasses directly; most access is done via [ara::core::ErrorCode](#page-55-3).

As [ara::core::ErrorDomain](#page-51-6) subclasses are expected to be implicitly referred to from within constant (i.e. compile-time) expressions (typically involving [ara::core:-](#page-55-3)

<span id="page-32-3"></span>**[SWS\_CORE\_10400] ErrorDomain type properties** dClass [ara::core::Error-](#page-51-6)[Domain](#page-51-6) and all its subclasses shall be *literal types*, as defined in section 3.9-10 [ba-

The [ara::core::Result](#page-61-4) type follows the ValueOrError concept from the C++ proposal p0786 [\[5\]](#page-9-6). It either contains a value (of type ValueType), or an error (of type ErrorType). Both ValueType and ErrorType are template parameters of [ara:-](#page-61-4) [:core::Result](#page-61-4), and due to their templated nature, both value and error can be of any type. However, ErrorType is defaulted to [ara::core::ErrorCode](#page-55-3), and it is

[ara::core::Result](#page-61-4) acts as a "wrapper type" that connects the exception-less API approach using [ara::core::ErrorCode](#page-55-3) with C++ exceptions. As there is a direct mapping between [ara::core::ErrorCode](#page-55-3) and a domain-specific exception type, [ara::core::Result](#page-61-4) allows to "transform" its embedded [ara::core::Er](#page-55-3)[rorCode](#page-55-3) into the appropriate exception type, by calling [ara::core::Result::-](#page-72-3)

<span id="page-32-2"></span>**[SWS\_CORE\_10600]**{DRAFT} **Semantics of ara::core::Result** dThe type [ara::](#page-61-4) [core::Result](#page-61-4) shall provide a means to handle both return values and errors from synchronous function calls in an exception-less way, by providing an encapsulated

• an error *E*, where *E* may be any C++ type; default is [ara::core::ErrorCode](#page-55-3).

[ara::core::Future](#page-97-5) and its companion class [ara::core::Promise](#page-107-4) are closely modeled on std::future and std::promise, but have been adapted to interoperate with [ara::core::Result](#page-61-4). Similar to [ara::core::Result](#page-61-4) described in section [7.2.1.4.3,](#page-32-0) the class [ara::core::Future](#page-97-5) either contains a value, or an error (the Fu-

33 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

expected that this assignment is kept throughout the Adaptive Platform.

errors equivalent to those defined by std::future\_errc).

[:ErrorCode](#page-55-3)), they are expected to be *literal types*.

sic.types] of [\[4,](#page-9-5) the C++14 standard].c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-32-0"></span>**7.2.1.4.3 Result**

[ValueOrThrow](#page-72-3).

return type which may be either:

<span id="page-32-1"></span>**7.2.1.4.4 Future and Promise**

• a value *V*, where *V* may be any C++ type; or

c*[\(RS\\_AP\\_00119,](#page-12-4) [RS\\_AP\\_00142,](#page-22-0) [RS\\_AP\\_00128\)](#page-12-3)*

ture first has to be in "ready" state, though). Class [ara::core::Promise](#page-107-4) has been adapted in two aspects: std::promise::set\_exception has been removed, and [ara::core::Promise::SetError](#page-110-3) has been introduced in its stead. For [ara::](#page-97-5) [core::Future](#page-97-5), there is a new member function [ara::core::Future::GetRe](#page-99-3)[sult](#page-99-3) that is similar to [ara::core::Future::get](#page-98-4), but never throws an exception

Thus, [ara::core::Future](#page-97-5) as return type allows the same dual approach to error handling as [ara::core::Result](#page-61-4), in that it either works exception-based (with [ara::core::Future::get](#page-98-4)), or exception-free (with [ara::core::Future::Ge-](#page-99-3)

[ara::core::Result](#page-61-4) is a type used for returning values or errors from a *synchronous* function call, whereas [ara::core::Future](#page-97-5) is a type used for returning values or

<span id="page-33-2"></span>**[SWS\_CORE\_10800]**{DRAFT} **Semantics of ara::core::Future and ara::core::Promise** dThe types [ara::core::Future](#page-97-5) and [ara::core::Promise](#page-107-4) shall provide a means to handle both return values and errors from asynchronous function calls in an exception-less way. Together, they provide a means to store a value type *T* or an error type *E* which may be asynchronously retrieved in a thread-safe

By using the classes listed above, all APIs of the Adaptive Platform can be used with either an exception-based or an exception-less error handling workflow. However, no API function will ever treat an [Error](#page-27-9) by throwing an exception directly; it will always return an error code in the form of a [ara::core::Result](#page-61-4) or [ara::core::Future](#page-97-5) return value instead. It is then possible for the caller to "transform" the [Error](#page-27-9) into an exception, typically via the member function [ara::core::Result::ValueOrThrow](#page-72-3).

When working with a C++ compiler that does not support exceptions at all (or one that has been configured to disable them with an option such as g++'s -fnoexceptions), all API functions still show the same behavior. What *does* differ then is that [ara::core::Result::ValueOrThrow](#page-72-3) is not defined – this member function is

The Adaptive Platform defines a base exception type [ara::core::Exception](#page-59-5) for all exceptions defined in the standard. This exception takes a [ara::core::ErrorCode](#page-55-3) object as mandatory constructor argument, similar to the way std::system\_error

34 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

manner at a later point in time.c*[\(RS\\_AP\\_00138,](#page-22-2) [RS\\_AP\\_00128\)](#page-12-3)*

and returns a [ara::core::Result](#page-61-4) instead.

errors from an *asynchronous* function call.

<span id="page-33-0"></span>**7.2.1.5 Duality of ErrorCode and exceptions**

only defined when the compiler does support exceptions.

takes a std::error\_code argument for construction.

<span id="page-33-1"></span>**7.2.1.6 Exception hierarchy**

[tResult](#page-99-3)).

Below this exception base type, there is an additional layer of exception base types,

For error domains that are modeled in ARXML, the C++ language binding will generate an exception class in addition to the ErrorDomain subclass (which is described in section [7.2.1.4.2\)](#page-31-0). This exception class also conforms to a standard naming scheme: <shortname> of [ApApplicationErrorDomain](#page-192-1) plus "Exception" suffix (this makes it distinguishable from the ErrorDomain subclass itself). It is located in the same

Any new software module with significant logical separation from all existing modules

of the Adaptive Platform should define one or more own error domains.

• a non-member ErrorDomain subclass accessor function

All these are to reside not in the ara::core namespace, but in the "target" one.

<span id="page-34-2"></span>**[SWS\_CORE\_10999] Custom error domain scope** dThe [ara::core::Error-](#page-51-6)[Domain](#page-51-6) subclass and the corresponding enumeration, exception base class, nonmember accessor function, and the MakeErrorCode overload shall be defined in the same namespace as the software module for which they are being specified.c*[\(RS\\_-](#page-12-5)*

*Note: This is to help making sure that the C++ ADL mechanism works as expected by*

An error domain defined in the way specified in this section is suitable to be used for

Throughout this section, the character sequence <SN> is a placeholder for the *short-*

The error condition enumeration describes all known error conditions of the new software module. It should be reasonably fine-grained to allow users to differentiate error

35 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

• a non-member MakeErrorCode function overload

namespace as the corresponding ErrorDomain subclass.

one for each error domain.

<span id="page-34-0"></span>**7.2.1.7 Creating new error domains**

• an error condition enumeration

• an [ara::core::ErrorDomain](#page-51-6) subclass

the [ApApplicationErrorDomain](#page-192-1) model element.

conditions that they might want to handle in different ways.

*name* of the [ApApplicationErrorDomain](#page-192-1).

<span id="page-34-1"></span>**7.2.1.7.1 Error condition enumeration**

An error domain consists of:

*[AP\\_00130\)](#page-12-5)*

*other parts of this standard.*

• an exception base class

<span id="page-35-2"></span>**[SWS\_CORE\_10900] Error condition enumeration type** dEach error domain shall define an error condition enum class with the base type [ara::core::ErrorDo](#page-51-7)[main::CodeType](#page-51-7) that holds all error conditions of that error domain.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-35-3"></span>**[SWS\_CORE\_10901] Error condition enumeration naming** dError domain error condition enumerations shall follow the naming scheme <SN>Errc, where <SN> is the

<span id="page-35-4"></span>**[SWS\_CORE\_10902] Error condition enumeration contents** dError domain error condition enumerations shall not contain any values that indicate success.c*[\(RS\\_AP\\_-](#page-12-5)*

<span id="page-35-5"></span>**[SWS\_CORE\_10903] Error condition enumeration numbers** dError domain error

As a complement to the error condition enumeration, an exception base class for this error domain also needs to be defined. This exception base class is used for the

Additional exception types can be defined by the software module, but all these then

<span id="page-35-6"></span>**[SWS\_CORE\_10910] ErrorDomain exception base type** dEach error domain shall define an exception base type that is a subclass of [ara::core::Exception](#page-59-5).c*[\(RS\\_-](#page-12-5)*

<span id="page-35-7"></span>**[SWS\_CORE\_10911] ErrorDomain exception base type naming** dAll error domain exception base types specified by [\[SWS\\_CORE\\_10910\]](#page-35-6) shall follow the naming scheme <SN>Exception, where <SN> is the shortname of the [ApApplication-](#page-192-1)

<span id="page-35-8"></span>**[SWS\_CORE\_10912]**{DRAFT} **ErrorDomain exception type hierarchy** dAll additional exception types defined by a software module shall have the exception base

Then, a new class is created that derives from [ara::core::ErrorDomain](#page-51-6) and overrides all the pure virtual member functions. In addition to that, it also needs to define in its scope a type alias called Errc for the error condition enumeration, as well as another type alias called Exception for the exception base class for this new error

<span id="page-35-9"></span>**[SWS\_CORE\_10930] ErrorDomain subclass type** dEach error domain shall define a class type that derives publicly from [ara::core::ErrorDomain](#page-51-6).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

36 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

type specified by [\[SWS\\_CORE\\_10910\]](#page-35-6) as a base class.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

condition enumerations shall keep the number 0 unassigned.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

"transformation" of an [ara::core::ErrorCode](#page-55-3) object into an exception.

shortname of the [ApApplicationErrorDomain](#page-192-1).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*[00130\)](#page-12-5)*

<span id="page-35-0"></span>**7.2.1.7.2 Exception base class**

derive from this base type.

[ErrorDomain](#page-192-1).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-35-1"></span>**7.2.1.7.3 ErrorDomain subclass**

*[AP\\_00130\)](#page-12-5)*

domain.

<span id="page-36-0"></span>**[SWS\_CORE\_10931] ErrorDomain subclass naming** dAll subclasses of [ara::](#page-51-6) [core::ErrorDomain](#page-51-6) shall follow the naming scheme <SN>ErrorDomain, where

<span id="page-36-1"></span>**[SWS\_CORE\_10932] ErrorDomain subclass non-extensibility** dAll subclasses of [ara::core::ErrorDomain](#page-51-6) shall be final.c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_AP\\_00140\)](#page-22-3)*

<span id="page-36-2"></span>**[SWS\_CORE\_10933] ErrorDomain subclass Errc symbol** dAll subclasses of [ara:-](#page-51-6) [:core::ErrorDomain](#page-51-6) shall contain in their scope a type alias called Errc that refers to the error condition enumeration defined by [\[SWS\\_CORE\\_10900\]](#page-35-2).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-36-3"></span>**[SWS\_CORE\_10934] ErrorDomain subclass Exception symbol** dAll subclasses of [ara::core::ErrorDomain](#page-51-6) shall contain in their scope a type alias called Exception that refers to the exception base type defined by [\[SWS\\_CORE\\_10910\]](#page-35-6).c*[\(RS\\_-](#page-12-5)*

All ErrorDomain subclasses are usable from within constant expressions, see [\[SWS\\_CORE\\_10400\]](#page-32-3). In particular, this includes that ErrorDomain subclasses can

In order to further ease working with error domains, all member functions of the ErrorDomain subclass are required to be noexcept, with the obvious exception of

<span id="page-36-4"></span>**[SWS\_CORE\_10950] ErrorDomain subclass member function property** dWith the exception of [ara::core::ErrorDomain::ThrowAsException](#page-55-4), all public member

The virtual member function [ara::core::ErrorDomain::Name](#page-54-4) returns the short-

<span id="page-36-5"></span>**[SWS\_CORE\_10951] ErrorDomain subclass shortname retrieval** dThe return value of an error domain's [ara::core::ErrorDomain::Name](#page-54-4) member function shall be equal to the shortname of the [ApApplicationErrorDomain](#page-192-1).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

Each error domain has an identifier that is used to determine equality of error domains. The error domains that are pre-defined by the Adaptive Platform have standardized identifiers. Application-specific error domains should make sure their identifiers are

<span id="page-36-6"></span>**[SWS\_CORE\_10952] ErrorDomain subclass unique identifier retrieval** dThe return value of an error domain's [ara::core::ErrorDomain::Id](#page-54-5) member function shall be a unique identifier that follows the rules defined by [\[SWS\\_CORE\\_00010\]](#page-39-2).c*[\(RS\\_-](#page-12-5)*

<span id="page-36-7"></span>**[SWS\_CORE\_10953] Throwing ErrorCodes as exceptions** dThe type of an exception thrown by the ErrorDomain subclass's implementation of [ara::core::Error-](#page-55-4)[Domain::ThrowAsException](#page-55-4) shall derive from that ErrorDomain subclass's Ex-

37 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

functions of all ErrorDomain subclasses shall be noexcept.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

name of the [ApApplicationErrorDomain](#page-192-1), mostly for logging purposes.

An ErrorDomain can "transform" an ErrorCode into an exception.

ception type alias defined by [\[SWS\\_CORE\\_10934\]](#page-36-3).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*[AP\\_00130\)](#page-12-5)*

system-wide unique.

*[AP\\_00130\)](#page-12-5)*

be defined as constexpr global variables.

[ara::core::ErrorDomain::ThrowAsException](#page-55-4).

<SN> is the shortname of the [ApApplicationErrorDomain](#page-192-1).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-37-0"></span>**7.2.1.7.4 Non-member ErrorDomain subclass accessor function**

[\[SWS\\_CORE\\_10400\]](#page-32-3)).

[ErrorDomain](#page-192-1).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

rorDomain&.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

[core::ErrorCode](#page-55-3).

*[00130\)](#page-12-5)*

<span id="page-37-1"></span>**7.2.1.7.5 Non-member MakeErrorCode overload**

class's error condition range.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

SupportDataType data) noexcept;

A non-member accessor function for the new error domain class is to be defined. For an error domain class MyErrorDomain, the accessor function is named GetMyErrorDomain. This accessor function returns a reference to a single global instance of that class. This accessor function shall be fully constexpr-capable; this in turn implies that the ErrorDomain subclass also shall be constexpr-constructible (see

<span id="page-37-2"></span>**[SWS\_CORE\_10980] ErrorDomain subclass accessor function** dFor all subclasses of [ara::core::ErrorDomain](#page-51-6), there shall be a non-member constexpr function

<span id="page-37-3"></span>**[SWS\_CORE\_10981] ErrorDomain subclass accessor function naming** dAll [ara:-](#page-51-6) [:core::ErrorDomain](#page-51-6) subclass accessor functions shall follow the naming scheme Get<SN>ErrorDomain, where <SN> is the shortname of the [ApApplication-](#page-192-1)

<span id="page-37-4"></span>**[SWS\_CORE\_10982] ErrorDomain subclass accessor function** dAll [ara::core:-](#page-51-6) [:ErrorDomain](#page-51-6) subclass accessor functions shall have a return type of const Er-

And finally, a non-member factory function MakeErrorCode needs to be defined, which is implicitly used by the convenience constructors of class [ara::core::Er](#page-55-3)[rorCode](#page-55-3). This factory function will make use of the non-member accessor function for the error domain subclass, and call the type-erased constructor of class [ara::-](#page-55-3)

<span id="page-37-5"></span>**[SWS\_CORE\_10990] MakeErrorCode overload for new error domains** dFor all subclasses of [ara::core::ErrorDomain](#page-51-6), there shall be a constexpr overload of the non-member function MakeErrorCode that creates an [ara::core::ErrorCode](#page-55-3) instance for a given error condition value within the [ara::core::ErrorDomain](#page-51-6) sub-

<span id="page-37-6"></span>**[SWS\_CORE\_10991] MakeErrorCode overload signature** dAll overloads of the non-

where <SN> is the shortname of the [ApApplicationErrorDomain](#page-192-1).c*[\(RS\\_AP\\_-](#page-12-5)*

38 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<sup>1</sup> constexpr ErrorCode MakeErrorCode(<SN>Errc code, ErrorDomain::

member function MakeErrorCode shall have the following signature:

that returns a reference-to-const to a singleton instance of it.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-38-0"></span>**7.2.1.7.6 C++ pseudo code example**

using Errc = <SN>Errc;

using Exception = <SN>Exception;

constexpr <SN>ErrorDomain() noexcept;

const noexcept override;

noexcept(false) override;

const char\* Name() const noexcept override;

ErrorDomain::SupportDataType data) noexcept;

namespace my

// ...

 { 

{

 }; 

{

 }; 

{

 }; 

use.

} // namespace my

user-defined IDs.

<span id="page-38-1"></span>**7.2.1.8 AUTOSAR error domains**

public:

public:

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

User-defined IDs have their top-bit set to 0 and can use the remaining 63 bits to provide uniqueness. IDs with their top-bit set to 1 are reserved for AUTOSAR and stack vendor

39 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-39-2"></span>**[SWS\_CORE\_00010] Error domain identifier** dAll error domains shall have a systemwide unique identifier that is represented as a 64-bit unsigned integer value.c*[\(RS\\_AP\\_-](#page-12-5)*

<span id="page-39-3"></span>**[SWS\_CORE\_00011] AUTOSAR error domain range** dError domain identifiers where bit #63 is set to 1 and bit #62 is set to 0 are reserved for AUTOSAR-defined error

<span id="page-39-6"></span>**[SWS\_CORE\_00016]**{DRAFT} **Vendor-defined error domain range** dError domain identifiers where the top 32 bits (i.e. bit #63..#32) are equal to 0xc000'0000 are reserved for vendor-specific error domains. Bits #31..#16 hold the vendor's numerical identifier, and bits #15..#0 can be used by each vendor for error domain identifiers.c

<span id="page-39-4"></span>**[SWS\_CORE\_00013] The Future error domain** dThere shall be an error domain [ara::core::FutureErrorDomain](#page-93-5) for all errors originating from the interaction of the classes [ara::core::Future](#page-97-5) and [ara::core::Promise](#page-107-4). It shall have the

<span id="page-39-5"></span>**[SWS\_CORE\_00014] The Core error domain** dThere shall be an error domain [ara::core::CoreErrorDomain](#page-89-4) for errors originating from non-Future/Promise facilities of ara::core. It shall have the shortname Core and the identifier

An *async-signal-safe* function is one that can be safely called from within a POSIX

[\[6,](#page-9-7) The POSIX standard] defines a set of functions that are guaranteed to be asyncsignal-safe; all functions not on that list need to be assumed unsuitable to be called within a signal handler. This includes all ARA APIs, as it is not specified (and in general not possible to determine) which other functions (whether from POSIX or from other

Usage of any ARA API within a signal handler will result in undefined behavior of the

If a [Violation](#page-27-4) has been detected by the implementation of an API function, [\[SWS\\_CORE\\_00003\]](#page-29-3) mandates to abort this operation immediately. It allows two ways to do this; either by throwing certain kinds of exceptions (if the implementation supports

40 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

shortname Future and the identifier 0x8000'0000'0000'0013.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*[00130\)](#page-12-5)*

domains.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

0x8000'0000'0000'0014.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

standards or implementations) are called within them.

C++ exceptions), or by calling [ara::core::Abort](#page-191-0).

application, unless otherwise specified.

<span id="page-39-1"></span>**7.2.3 Explicit Operation Abortion**

<span id="page-39-0"></span>**7.2.2 Async signal safety**

signal handler.

*[\(RS\\_AP\\_00130\)](#page-12-5)*

Calling [ara::core::Abort](#page-191-0) will result in an [Explicit Operation Abortion](#page-8-1), which usually leads to an Unexpected Termination as defined by [\[7\]](#page-9-8). This section

Like std::abort, calling [ara::core::Abort](#page-191-0) is meant to terminate the current process abnormally and immediately, without performing stack unwinding and without call-

<span id="page-40-1"></span>**[SWS\_CORE\_12402]**{DRAFT} **"Noreturn" property for Abort** dThe function [ara:-](#page-191-0)

<span id="page-40-2"></span>**[SWS\_CORE\_12403]**{DRAFT} **Logging of Explicit Operation Abortion** dCalling [ara::core::Abort](#page-191-0) shall result in a log message, which shall contain the string that has been passed to the function as argument, being output to the process's standard

<span id="page-40-4"></span>**[SWS\_CORE\_12407]**{DRAFT} **Thread-safety of Explicit Operation Abortion** dWhile a call to [ara::core::Abort](#page-191-0) is in progress, other calls to this function shall block the

[ara::core::Abort](#page-191-0) provides a means to add a "hook" into the system, by calling [ara::core::SetAbortHandler](#page-190-3), similar to the way std::atexit allows to install

<span id="page-40-3"></span>**[SWS\_CORE\_12404]**{DRAFT} **AbortHandler invocation** dCalling [ara::core:-](#page-191-0) [:Abort](#page-191-0) shall invoke the AbortHandlers after the log message as per [\[SWS\\_CORE\\_12403\]](#page-40-2) has been output, in the reverse order of installation.c*[\(RS\\_AP\\_-](#page-12-5)*

This handler can be installed with [ara::core::SetAbortHandler](#page-190-3) or [ara::](#page-191-3) [core::AddAbortHandler](#page-191-3). It is invoked in turn when [ara::core::Abort](#page-191-0) is called, and it may perform arbitrary operations and then has these four principal choices for

The use of non-local goto operations, including std::longjmp, is strongly discouraged and also expressively prohibited by MISRA, the AUTOSAR C++14 Coding Guide-

41 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[:core::Abort](#page-191-0) shall not return to its caller.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

defines the behavior of this mechanism.

ing destructors of static objects.

error stream.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

calling threads.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*[00130\)](#page-12-5)*

<span id="page-40-0"></span>**7.2.3.1 AbortHandler**

its final statements: it can either

• terminate the process, or

• return from the function call, or

lines, and most other coding guidelines as well.

• defer function return by entering an infinite loop, or

• perform a non-local goto operation such as std::longjmp.

a callback for the std::exit mechanism.

Similarly, deferring function return by entering an infinite loop is discouraged as well; while this still leads to the desired outcome that the *operation* which caused a [Viola](#page-27-4)[tion](#page-27-4) has been aborted, it will do so at the cost of "defunct'ing" the calling thread and risking the destabilization of the software, which already has encountered a [Viola-](#page-27-4)

An AbortHandler that terminates the process is strongly advised to do so by calling std::abort. This will make sure that the Unexpected Termination is properly

If all AbortHandlers return, or if no AbortHandler is defined at all, then the final

<span id="page-41-1"></span>**[SWS\_CORE\_12405]**{DRAFT} **Final action without AbortHandler** dIf there is no custom [ara::core::AbortHandler](#page-190-4) that has been installed with [ara::core::-](#page-190-3) [SetAbortHandler](#page-190-3) or [ara::core::AddAbortHandler](#page-191-3), then the implementation

<span id="page-41-2"></span>**[SWS\_CORE\_12406]**{DRAFT} **Final action with returning AbortHandlers** dIf there are custom [ara::core::AbortHandler](#page-190-4)s that have been installed with [ara::](#page-190-3) [core::SetAbortHandler](#page-190-3) or [ara::core::AddAbortHandler](#page-191-3) and all of them return, then the implementation of [ara::core::Abort](#page-191-0) shall call std::abort().c

In addition to the [ara::core::AbortHandler](#page-190-4), or alternatively to it, the application

The signal handler for SIGABRT has the same choices of actions as the [ara::core:-](#page-190-4) [:AbortHandler](#page-190-4): it can terminate the process, return from the function call, defer function return by entering an infinite loop, or perform a non-local goto operation. The same caveats as for the [ara::core::AbortHandler](#page-190-4) apply here: non-local goto

If the SIGABRT handler does not return, it should in general terminate abnormally with SIGABRT. To do this without entering an infinite loop, it should restore the default disposition of SIGABRT with std::signal(SIGABRT, SIG\_DFL) and then re-raise

This "second step" of influence that the SIGABRT handler provides allows applications that are already handling other synchronous signals such as SIGSEGV or SIGFPE to

42 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

can also influence this mechanism by installing a signal handler for SIGABRT.

seen by Execution Management as an Abnormal Termination as well.

of [ara::core::Abort](#page-191-0) shall call std::abort().c*[\(RS\\_AP\\_00130\)](#page-12-5)*

action of [ara::core::Abort](#page-191-0) is to call std::abort.

[tion](#page-27-4).

*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-41-0"></span>**7.2.3.2 SIGABRT handler**

treat SIGABRT the same way.

operations and infinite loops should be avoided.

SIGABRT with e.g. std::raise(SIGABORT).

Instances of [ara::core::InstanceSpecifier](#page-166-5) are used to identify service port prototype instances within the AUTOSAR meta-model and are therefore used in the ara::com API and elsewhere. A detailed description and background can be found in [\[8\]](#page-9-9) sections 6.1 ("Instance Identifiers") and 9.4.4 ("Usage of meta-model identifiers

[ara::core::InstanceSpecifier](#page-166-5) can conceptually be understood to be a wrapper for a string representation of a valid meta-model path. It is designed to be either constructed from a string representation via a factory method [ara::core::Instance-](#page-168-3)[Specifier::Create](#page-168-3), which provides an exception-free solution, or directly by using the constructor, which might throw an exception if the string representation is invalid.

<span id="page-42-3"></span>**[SWS\_CORE\_10200] Valid InstanceSpecifier representations - application interaction** dIn case of application interaction and thus in the presence of PortPrototypes the string representation of a valid [ara::core::InstanceSpecifier](#page-166-5) consists of a "/"-separated list of model element shortNames starting from an Executable via the RootSwComponentPrototype and several SwComponentPrototypes to the respective PortPrototype to which the [ara::core::Instance-](#page-166-5)

Thus, in case of application interaction the content of a valid [ara::core::In-](#page-166-5)

<span id="page-42-5"></span>**[SWS\_CORE\_10203] Valid InstanceSpecifier representations - functional cluster interaction** dIn case of functional cluster interaction and thus in the absence of PortPrototypes the string representation of a valid [ara::core::Instance-](#page-166-5)[Specifier](#page-166-5) consists of a "/"-separated list of model element shortNames starting from a top-level ARPackage via contained sub-packages to the respective mapping element that is derived from FunctionalClusterInteractsWithFunctional-

Executable.shortName/RootSwComponentPrototype.shortName

/SwComponentPrototype.shortName/.../PortPrototype.shortName

ClusterMapping (see TPS\_MANI\_03268 for further details).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

Thus, in case of functional cluster interaction the content of a valid [ara::core::-](#page-166-5)

/FunctionalClusterInteractsWithFunctionalClusterMapping.shortName

<span id="page-42-4"></span>**[SWS\_CORE\_10201] Validation of meta-model paths** dThe construction mechanisms of class [ara::core::InstanceSpecifier](#page-166-5) shall reject meta-model paths that are syntactically invalid according to the syntax rules defined in

43 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-42-0"></span>**7.2.4 Advanced data types**

<span id="page-42-2"></span>**7.2.4.1.1 InstanceSpecifier**

within ara::com based application code").

[Specifier](#page-166-5) shall apply.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

[stanceSpecifier](#page-166-5) adheres to the following pattern:

[InstanceSpecifier](#page-166-5) adheres to the following pattern:

[\[SWS\\_CORE\\_10200\]](#page-42-3).c*[\(RS\\_AP\\_00130\)](#page-12-5)*

ARPackage.shortName/.../ARPackage.shortName

<span id="page-42-1"></span>**7.2.4.1 AUTOSAR types**

<span id="page-43-4"></span>**[SWS\_CORE\_10202] Construction of InstanceSpecifier objects** dAPIs for construction of [ara::core::InstanceSpecifier](#page-166-5) objects shall be available in both

A [ara::core::ScaleLinearAndTexttable](#page-171-4) type is a struct type that emulates an enumeration type with extended capabilities, such as those given in [\[9,](#page-9-10) the C++17

In particular, it can hold the values of the enumeration, but also any value of the under-

In addition to AUTOSAR-devised data types, which are mentioned in the previous sections, the Adaptive Platform also contains a number of generic data types and helper

Some types are already contained in [\[4,](#page-9-5) the C++14 standard]; however, types with almost identical behavior are re-defined within the ara::core namespace. The reason for this is that the memory allocation behavior of the std:: types is often unsuitable for automotive purposes. Thus, the ara::core ones define their own memory allocation behavior, and perform some other necessary adaptions as well, including about

<span id="page-43-3"></span>**[SWS\_CORE\_00040]**{DRAFT} **Errors originating from C++ standard classes** dFor the classes in ara::core specified below in terms of the corresponding classes of the C++ standard, all functions that are specified by [\[4,](#page-9-5) the C++14 standard], [\[9,](#page-9-10) the C++17 standard], or [\[10,](#page-9-11) the draft C++20 standard] to throw any exceptions, are instead spec-

This section describes the [ara::core::Array](#page-115-5) type that represents a container

[ara::core::Array](#page-115-5) is an almost-equivalent of std::array, and most type proper-

• std::array::at has been omitted (in order to avoid mandatory exception han-

44 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

ified to be the cause of a [Violation](#page-27-4) when they do so.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

Examples for such data types are: Array, Vector, Map, and String.

ties of std::array apply to [ara::core::Array](#page-115-5) as well.

These differences to std::array are intended:

potentially-throwing and non-throwing form.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

lying type of the Enumeration Data Type with which it was defined.

<span id="page-43-1"></span>**7.2.4.2 Types derived from the base C++ standard**

<span id="page-43-0"></span>**7.2.4.1.2 ScaleLinearAndTexttable**

standard]

functions.

the throwing of exceptions.

<span id="page-43-2"></span>**7.2.4.2.1 Array**

dling)

which encapsulates fixed size arrays.

<span id="page-44-5"></span>**[SWS\_CORE\_11200] Array base behavior** d[ara::core::Array](#page-115-5) and all its member functions and supporting constructs shall behave identical to those of std::array in header <array> from [\[4,](#page-9-5) the C++14 standard], except for the differences specified in

This section describes the [ara::core::Vector](#page-131-3) type that represents a container of

<span id="page-44-6"></span>**[SWS\_CORE\_11300]**{DRAFT} **Vector base behavior** d[ara::core::Vector](#page-131-3) and all its member functions and supporting constructs shall behave identical to those of std::vector in header <vector> from [\[4,](#page-9-5) the C++14 standard], except for the dif-

This section describes the [ara::core::Map](#page-133-4) type that represents an associative con-

<span id="page-44-7"></span>**[SWS\_CORE\_11400]**{DRAFT} **Map base behavior** d[ara::core::Map](#page-133-4) and all its member functions and supporting constructs shall behave identical to those of std::map in header <map> from [\[4,](#page-9-5) the C++14 standard], except for the differences

This section describes the [ara::core::String](#page-145-3) and [ara::core::BasicString](#page-137-4)

<span id="page-44-8"></span>**[SWS\_CORE\_12000]**{DRAFT} **String base behavior** d[ara::core::String](#page-145-3), [ara::core::BasicString](#page-137-4) and all their member functions and supporting constructs shall behave identical to those of std::string and std::basic\_string in header <string> from [\[4,](#page-9-5) the C++14 standard], except for the differences specified

The C++ std::chrono library defines a number of concepts and types for handling time and durations. One of these concepts is that of a "clock" which is able to create snapshots of specific "time points". When talking about clocks and time points, the

45 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

this document.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

ferences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

specified in this document.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-44-2"></span>**7.2.4.2.4 String and BasicString**

in this document.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-44-4"></span>**7.2.4.2.5.1 Definitions of terms**

<span id="page-44-3"></span>**7.2.4.2.5 SteadyClock**

<span id="page-44-0"></span>**7.2.4.2.2 Vector**

variable size.

<span id="page-44-1"></span>**7.2.4.2.3 Map**

types.

tainer of variable size.

three qualities *resolution*, *precision*, and *accuracy* are distinguished within this docu-

• The resolution relates to the smallest increment that can be expressed with

For clocks of the POSIX clock\_gettime API, the [resolution](#page-45-1) is implicitly defined as nanoseconds by the API's usage of struct timespec with its time-

<span id="page-45-2"></span>For C++ clocks of the std::chrono APIs, the [resolution](#page-45-1) is variable.

• The precision of a clock is the smallest time interval that its timer is able to measure. The [precision](#page-45-2) is implementation-defined and depends on the properties and capabilities of the physical machine as well as the operating system.

<span id="page-45-4"></span><span id="page-45-3"></span>• The accuracy of a clock is the relation between the reported value and the truth.

In addition to that, the epoch is an important property of a clock as well, as it defines the base of the time range that can originate from a clock. Clocks that measure calendar time often use "Unix time", which is given as number of seconds (without leap

Clocks that place more emphasis on high [precision](#page-45-2) often do not relate to calendar time at all, but generate timestamps as offsets from something like the power-up time

The C++ std::chrono library defines a number of standard clocks. Amongst these is std::chrono::steady\_clock, which represents a monotonic clock whose time

However, the C++ standard does not place any requirements on the [resolution](#page-45-1), [precision](#page-45-2), and [accuracy](#page-45-3) of this clock. The undefinedness of its [resolution](#page-45-1) can pose some difficulties for application programmers, but these can usually be solved by agreeing on a common – or minimum – [resolution](#page-45-1). The [precision](#page-45-2) and [ac](#page-45-3)[curacy](#page-45-3) are always dependent on the physical properties of the machine and of the

The Adaptive Platform defines [ara::core::SteadyClock](#page-164-3) as a std::chronocompatible clock with nanosecond [resolution](#page-45-1) and a std::int64\_t datatype. Its [precision](#page-45-2) and [accuracy](#page-45-3) are still implementation-defined and can be given as characteristic values of a concrete platform. Its [epoch](#page-45-4) is the power-up time of the ECU. With these properties, timestamps generated by [ara::core::SteadyClock](#page-164-3) will not

It is the standard clock of the Adaptive Platform and should be used for most timekeep-

46 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

seconds) since the "Unix Epoch", which is 1970-01-01, 00:00:00 UTC.

ment as follows:

of the system.

operating system.

ing purposes.

<span id="page-45-1"></span>the clock's measurement data type.

<span id="page-45-0"></span>**7.2.4.2.5.2 Clocks in the Adaptive Platform**

points are strictly increasing with a fixed interval.

overflow until 292 years after its [epoch](#page-45-4).

spec::tv\_nsec field.

The properties of [ara::core::SteadyClock](#page-164-3) imply that a type alias to std::chrono::steady\_clock is a conforming implementation of [ara::core:-](#page-164-3) [:SteadyClock](#page-164-3), if std::chrono::steady\_clock::period is equivalent to std::nano, and std::chrono::steady\_clock::rep is a 64-bit signed integer

<span id="page-46-5"></span>**[SWS\_CORE\_11800] SteadyClock type requirements** dClass [ara::core::-](#page-164-3) [SteadyClock](#page-164-3) shall meet the requirements of *TrivialClock* from [\[4,](#page-9-5) the C++14 stan-

<span id="page-46-6"></span>**[SWS\_CORE\_11801] Epoch of SteadyClock** dThe [epoch](#page-45-4) of [ara::core::Steady-](#page-164-3)

These types have been defined in or proposed for a newer C++ standard, and the Adaptive Platform includes them into the ara::core namespace, usually because

<span id="page-46-4"></span>**[SWS\_CORE\_11000]**{DRAFT} **Optional base behavior** d[ara::core::Optional](#page-135-4) and all its member functions and supporting constructs shall behave identical to those of std::optional in header <optional> from [\[9,](#page-9-10) the C++17 standard], except for

Note: The value() function and the bad\_optional\_access exception defined in the C++ standard library are left out of this specification to provide an API that does not make use of exceptions. Use either has\_value or operator bool() to check if the [ara::core::Optional](#page-135-4) contains a value before accessing the value with e.g., operator\*. Alternatively, use the value\_or functions to access the value and provide

<span id="page-46-2"></span>**[SWS\_CORE\_01030]**{DRAFT} **value member function overloads** dContrary to the description in [\[9\]](#page-9-10), no member functions with this name exist in ara::core::Op-

<span id="page-46-3"></span>**[SWS\_CORE\_01031]**{DRAFT} **class bad\_optional\_access** dNo class named bad\_optional\_access is defined in the ara::core namespace.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

47 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Examples for such data types are: Optional, StringView, Span, and Variant.

type such as std::int64\_t.

[Clock](#page-164-3) shall be the system start-up.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-46-0"></span>**7.2.4.3 Types derived from newer C++ standards**

they are necessary for certain constructs of the Manifest.

This section describes the [ara::core::Optional](#page-135-4) type.

the differences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

a default value in case the [ara::core::Optional](#page-135-4) contains no value.

dard].c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-46-1"></span>**7.2.4.3.1 Optional**

tional.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

This section describes the [ara::core::Variant](#page-135-5) type that represents a type-safe

<span id="page-47-4"></span>**[SWS\_CORE\_11600]**{DRAFT} **Variant base behavior** d[ara::core::Variant](#page-135-5) and all its member functions and supporting constructs shall behave identical to those of std::variant in header <variant> from [\[9,](#page-9-10) the C++17 standard], except for the

This section describes the [ara::core::StringView](#page-136-4) type that represents a readonly view over a contiguous sequence of characters whose storage is owned by an-

<span id="page-47-6"></span>**[SWS\_CORE\_12200]**{DRAFT} **StringView base behavior** d[ara::core::-](#page-136-4) [StringView](#page-136-4) and all its member functions and supporting constructs shall behave identical to those of std::string\_view in header <string\_view> from [\[9,](#page-9-10) the C++17 standard], except for the differences specified in this document.c*[\(RS\\_AP\\_-](#page-12-5)*

[ara::core::Span](#page-146-4) is a type that represents an abstraction over a linear sequence of values of a certain type. It is closely modeled on std::span from C++20, with

<span id="page-47-5"></span>**[SWS\_CORE\_11900]**{DRAFT} **Span base behavior** d[ara::core::Span](#page-146-4) and all its member functions and supporting constructs shall behave identical to those of std::span in header <span> from [\[10,](#page-9-11) the draft C++20 standard], except for the

[ara::core::Byte](#page-182-5) is a type that is able to hold a "byte" of the machine. It is an own

The definitions of this section have been carefully set up in a way to make std::byte from [\[9,](#page-9-10) the C++17 standard] a conforming implementation, but also allow a class-

Unlike std::byte from [\[9,](#page-9-10) the C++17 standard], it is implementation-defined whether [ara::core::Byte](#page-182-5) can be used for type aliasing without triggering Undefined Behav-

48 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

deviations mostly coming from the lack of C++20's "ranges" feature.

differences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

differences specified in this document.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-47-0"></span>**7.2.4.3.2 Variant**

<span id="page-47-1"></span>**7.2.4.3.3 StringView**

other object.

*[00130\)](#page-12-5)*

ior.

<span id="page-47-2"></span>**7.2.4.3.4 Span**

<span id="page-47-3"></span>**7.2.4.3.5 ara::core::Byte**

type distinct from any other type.

based implementation with only C++14 means.

union.

<span id="page-48-0"></span>**[SWS\_CORE\_10100] Type property of ara::core::Byte** dThe type [ara:-](#page-182-5) [:core::Byte](#page-182-5) shall not be an integral type. In particular, the value std::is\_integral<ara::core::Byte>::value shall be 0.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-48-1"></span>**[SWS\_CORE\_10101] Size of type ara::core::Byte** dThe size (in bytes) of an instance of type [ara::core::Byte](#page-182-5) (determined with sizeof(ara::core::Byte)) shall be

<span id="page-48-2"></span>**[SWS\_CORE\_10102] Value range of type ara::core::Byte** dThe value of an instance of type [ara::core::Byte](#page-182-5) shall be constrained to the range

<span id="page-48-3"></span>**[SWS\_CORE\_10103] Creation of ara::core::Byte instances** dAn instance of type [ara::core::Byte](#page-182-5) shall be creatable from an integral type with brace-initialization syntax. This initialization shall also be possible when called in a constant expression. If the initializer value is outside the value range of type [ara::core::Byte](#page-182-5) (see

<span id="page-48-4"></span>**[SWS\_CORE\_10104] Default-constructed ara::core::Byte instances** dAn instance of type [ara::core::Byte](#page-182-5) shall be constructible without giving an initializer value. Such a variable definition shall incur no runtime cost, and the value of the instance

<span id="page-48-5"></span>**[SWS\_CORE\_10105] Destructor of type ara::core::Byte** dThe destructor of type

<span id="page-48-6"></span>**[SWS\_CORE\_10106] Implicit conversion from other types** dThe type [ara::](#page-182-5) [core::Byte](#page-182-5) shall not be implicitly convertible from any other type.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-48-7"></span>**[SWS\_CORE\_10107] Implicit conversion to other types** dThe type [ara::core:-](#page-182-5) [:Byte](#page-182-5) shall allow no implicit conversion to any other type, including bool.c*[\(RS\\_AP\\_-](#page-12-5)*

<span id="page-48-8"></span>**[SWS\_CORE\_10108] Conversion to unsigned char** dThe type [ara::core::Byte](#page-182-5) shall allow conversion to unsigned char with a static\_cast<> expression. This conversion shall also be possible when called in a constant expression.c*[\(RS\\_AP\\_-](#page-12-5)*

<span id="page-48-9"></span>**[SWS\_CORE\_10109] Equality comparison for ara::core::Byte** dThe type [ara:-](#page-182-5) [:core::Byte](#page-182-5) shall be comparable for equality with other instances of type [ara:-](#page-182-5) [:core::Byte](#page-182-5). This comparison shall also be possible when called in a constant

<span id="page-48-10"></span>**[SWS\_CORE\_10110] Non-equality comparison for ara::core::Byte** dThe type [ara::core::Byte](#page-182-5) shall be comparable for non-equality with other instances of type [ara::core::Byte](#page-182-5). This comparison shall also be possible when called in a constant

49 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[0..std::numeric\_limits<unsigned char>::max()].c*[\(RS\\_AP\\_00130\)](#page-12-5)*

[\[SWS\\_CORE\\_10102\]](#page-48-2)), the behavior is undefined.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

shall have indeterminate content.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

[ara::core::Byte](#page-182-5) shall be trivial.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

1.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*[00130\)](#page-12-5)*

*[00130\)](#page-12-5)*

expression.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

expression.c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-49-0"></span>**7.2.5 Initialization and Shutdown**

initialization during runtime is necessary.

might include (but is not limited to):

• initialization of system resources

• spawning of background threads

which might include (but is not limited to):

still holding some resource from the ARA.

introduces potentially noticeable delays during runtime.

• initialization of ARA framework specific data structures

• orderly shutdown of spawned background threads

• deallocation of dynamically allocated memory

• deallocation of other system resources

ality may be available.

on first use" idiom.

c*[\(RS\\_Main\\_00011\)](#page-23-0)*

c*[\(RS\\_Main\\_00011\)](#page-23-0)*

This section describes the global initialization and shutdown of the ARA framework. Before the framework is initialized, and after the it is deinitialized, not all ARA function-

While it is usually possible for a framework implementation to initialize all parts of the framework in an "initialize on first use" fashion, this might not always be desirable, as it

For this reason, there exist initialization and shutdown functions that may be used by the framework vendor to initialize/shutdown the framework to an extent that no lazy

On the other hand, another framework implementation might well have empty implementations of these functions, e.g. if this framework chooses to fully adopt the "initialize

<span id="page-49-1"></span>**[SWS\_CORE\_15003]**{DRAFT} **Startup and initialization of ARA** dThe [ara::](#page-189-4) [core::Initialize](#page-189-4) function shall initiate the start-up of the ARA framework, which

<span id="page-49-2"></span>**[SWS\_CORE\_15004]**{DRAFT} **Shutdown and de-initialization of ARA** dThe [ara:-](#page-189-5) [:core::Deinitialize](#page-189-5) function shall initiate the shutdown of the ARA framework,

An error returned by [ara::core::Deinitialize](#page-189-5) is the only way for the ARA to report an error that is guaranteed to be available, e.g. in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during deinitialization without ara::log. A typical error case to be reported here is that the user is

Calling [ara::core::Deinitialize](#page-189-5) while ARA APIs are still being called concur-

50 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rently results in undefined behavior of the application and the framework.

For a proper shutdown, it is also expected that [ara::core::Deinitialize](#page-189-5) is called

<span id="page-50-0"></span>**[SWS\_CORE\_15001]**{DRAFT} **Handling of interaction with the ARA of an un- /deinitialized runtime** dA call to any ARA API (other than the ones mentioned in [\[SWS\\_CORE\\_15002\]](#page-50-1)) without prior call to [ara::core::Initialize](#page-189-4) shall be treated by the Functional Cluster implementation as a [Violation](#page-27-4).c*[\(RS\\_AP\\_00142\)](#page-22-0)*

The rationale to treat this as a [Violation](#page-27-4) is that such occurrences cannot be handled by the caller of the API at the point in time where the error is detected. Aborting execution is the only way to signal this kind of systematic error and prevent later failures.

<span id="page-50-1"></span>**[SWS\_CORE\_15002]**{DRAFT} **Special ara::core types to be used without initialization** dA small subset of ara::core types and functions shall be usable indepen-

• [ara::core::ErrorCode](#page-55-3) and all its member functions and supporting con-

• [ara::core::StringView](#page-136-4) and all its member functions and supporting con-

• [ara::core::Result](#page-61-4) and all its member functions and supporting constructs,

• [ara::core::ErrorDomain](#page-51-6) and all its member functions and its subclasses, as long as they adhere to [\[SWS\\_CORE\\_10400\]](#page-32-3), but excluding <Prefix>Er-

The rationale for the exception for this subset is the intended use before initialization and that these types are used as part of the initialization ([ara::core::Result](#page-61-4),

51 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

dently of initialization with [ara::core::Initialize](#page-189-4). These are:

except for [ara::core::Result::ValueOrThrow](#page-72-3)

[ara::core::ErrorCode](#page-55-3), [ara::core::ErrorDomain](#page-51-6)).

structs (including non-member operators)

structs (including non-member operators)

rorDomain::ThrowAsException.

c*[\(RS\\_AP\\_00142\)](#page-22-0)*

before the statically initialized data is destructed.

<span id="page-51-0"></span>**8 API specification**

<span id="page-51-1"></span>**8.1 C++ language binding**

<span id="page-51-2"></span>**8.1.1 ErrorDomain data type**

<span id="page-51-3"></span>**[SWS\_CORE\_00110]**{DRAFT} d

*Scope:* namespace ara::core

<span id="page-51-4"></span>**[SWS\_CORE\_00121]**{DRAFT} d

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h"

*Description:* Alias type for a domain-specific error code value .

*Header file:* #include "ara/core/error\_domain.h"

*Description:* Alias type for a unique ErrorDomain identifier type .

*Kind:* type alias *Symbol:* IdType

*Derived from:* std::uint64\_t

<span id="page-51-5"></span>**[SWS\_CORE\_00122]**{DRAFT} d

<span id="page-51-7"></span>*Kind:* type alias *Symbol:* CodeType

*Derived from:* std::int32\_t

*Kind:* class *Symbol:* ErrorDomain

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

class for error domain implementations.

symbols have public visibility unless otherwise noted.

*Syntax:* class ara::core::ErrorDomain {...};

*Header file:* #include "ara/core/error\_domain.h" *Description:* Encapsulation of an error domain.

All symbols described in this chapter reside within the namespace ara::core. All

This section describes the ara::core::ErrorDomain type that constitutes a base

mapping of such error code values to textual representations.

*Syntax:* using ara::core::ErrorDomain::IdType = std::uint64\_t;

*Syntax:* using ara::core::ErrorDomain::CodeType = std::int32\_t;

52 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-51-6"></span>An error domain is the controlling entity for ErrorCode's error code values, and defines the

<span id="page-51-8"></span>This class is a literal type, and subclasses are strongly advised to be literal types as well.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-52-0"></span>**[SWS\_CORE\_00123]**{DRAFT} d

<span id="page-52-1"></span>**[SWS\_CORE\_00131]**{DRAFT} d

<span id="page-52-2"></span>**[SWS\_CORE\_00132]**{DRAFT} d

<span id="page-52-3"></span>**[SWS\_CORE\_00135]**{DRAFT} d

*Symbol:* ErrorDomain(IdType id) *Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Kind:* function

*Visibility:* protected

*Exception Safety:* noexcept

*Kind:* function

*Kind:* function

*Scope:* [class ara::core::ErrorDomain](#page-51-6) *Derived from: <implementation-defined>*

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* ErrorDomain(const ErrorDomain &) *Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy construction shall be disabled.

*Symbol:* ErrorDomain(ErrorDomain &&) *Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move construction shall be disabled.

noexcept;

*Description:* Construct a new instance with the given identifier.

*Header file:* #include "ara/core/error\_domain.h"

*Parameters (in):* id the unique identifier

*Syntax:* using ara::core::ErrorDomain::SupportDataType = <implementation-defined>;

*Syntax:* ara::core::ErrorDomain::ErrorDomain (const ErrorDomain &)=delete;

*Syntax:* ara::core::ErrorDomain::ErrorDomain (ErrorDomain &&)=delete;

*Syntax:* explicit constexpr ara::core::ErrorDomain::ErrorDomain [\(IdType](#page-51-8) id)

53 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Identifiers are expected to be system-wide unique.

*Description:* Alias type for vendor-specific supplementary data .

<span id="page-52-4"></span>*Kind:* type alias *Symbol:* SupportDataType

<span id="page-53-2"></span>**[SWS\_CORE\_00136]**{DRAFT} d

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* operator=(const ErrorDomain &) *Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy assignment shall be disabled.

&)=delete;

&&)=delete;

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move assignment shall be disabled.

*Symbol:* operator==(const ErrorDomain &other)

*Header file:* #include "ara/core/error\_domain.h"

&other) const noexcept; *Parameters (in):* other the other instance

*Description:* Compare for equality with another ErrorDomain instance.

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Syntax:* ara::core::ErrorDomain::~ErrorDomain () noexcept=default;

virtual functions, no polymorphic destruction is needed.

*Syntax:* [ErrorDomain&](#page-51-6) ara::core::ErrorDomain::operator= (const [ErrorDomain](#page-51-6)

*Syntax:* [ErrorDomain&](#page-51-6) ara::core::ErrorDomain::operator= [\(ErrorDomain](#page-51-6)

*Syntax:* constexpr bool ara::core::ErrorDomain::operator== (const [ErrorDomain](#page-51-6)

54 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Two ErrorDomain instances compare equal when their identifiers (returned by Id()) are equal.

*Return value:* bool true if other is equal to \*this, false otherwise

This dtor is non-virtual (and trivial) so that this class can be a literal type. While this class has

*Kind:* function *Symbol:* ~ErrorDomain()

*Visibility:* protected

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-53-0"></span>**[SWS\_CORE\_00133]**{DRAFT} d

<span id="page-53-1"></span>**[SWS\_CORE\_00134]**{DRAFT} d

<span id="page-53-3"></span>**[SWS\_CORE\_00137]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* operator=(ErrorDomain &&) *Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-54-0"></span>**[SWS\_CORE\_00138]**{DRAFT} d

*Symbol:* operator!=(const ErrorDomain &other)

*Header file:* #include "ara/core/error\_domain.h"

&other) const noexcept; *Parameters (in):* other the other instance

*Description:* Compare for non-equality with another ErrorDomain instance.

*Return value:* IdType the identifier

*Syntax:* constexpr bool ara::core::ErrorDomain::operator!= (const [ErrorDomain](#page-51-6)

*Return value:* bool true if other is not equal to \*this, false otherwise

*Syntax:* constexpr [IdType](#page-51-8) ara::core::ErrorDomain::Id () const noexcept;

*Syntax:* virtual const char\* ara::core::ErrorDomain::Name () const noexcept=0; *Return value:* const char \* the name as a null-terminated string, never nullptr

5

55 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-54-4"></span>The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-54-1"></span>**[SWS\_CORE\_00151]**{DRAFT} d

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the unique domain identifier.

<span id="page-54-5"></span>*Kind:* function *Symbol:* Id()

*Exception Safety:* noexcept

<span id="page-54-2"></span>**[SWS\_CORE\_00152]**{DRAFT} d

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the name of this error domain.

*Symbol:* Message(CodeType errorCode) *Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

<span id="page-54-3"></span>**[SWS\_CORE\_00153]**{DRAFT} d

*Kind:* function

4 *Syntax:* virtual const char\* ara::core::ErrorDomain::Message [\(CodeType](#page-51-7) error

*Return value:* const char \* the text as a null-terminated string, never nullptr

*Syntax:* virtual void ara::core::ErrorDomain::ThrowAsException (const [ErrorCode](#page-55-3)

<span id="page-55-4"></span>&errorCode) const noexcept(false)=0;

The thrown exception will contain the given ErrorCode.

This section describes the ara::core::ErrorCode type which holds a domain-

56 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

It is a Violation if the errorCode did not originate from this error domain, and thus be subject to

The returned pointer remains owned by the ErrorDomain subclass and shall not be freed by

This function will determine the appropriate exception type for the given ErrorCode and throw it.

<span id="page-55-3"></span>An ErrorCode contains a raw error code value and an error domain. The raw error code value is

Code) const noexcept=0;

*Description:* Return a textual representation of the given error code.

SWS\_CORE\_00003.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode

*Exception Safety:* noexcept

<span id="page-55-1"></span>**[SWS\_CORE\_00154]**{DRAFT} d

*Scope:* [class ara::core::ErrorDomain](#page-51-6)

*Header file:* #include "ara/core/error\_domain.h" *Description:* Throw the given error as exception.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

specific error.

*Exception Safety:* noexcept(false)

<span id="page-55-0"></span>**8.1.2 ErrorCode data type**

<span id="page-55-2"></span>**[SWS\_CORE\_00501]**{DRAFT} d

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_AP\\_00140\)](#page-22-3)*

*Header file:* #include "ara/core/error\_code.h" *Description:* Encapsulation of an error code.

*Syntax:* class ara::core::ErrorCode final {...};

specific to this error domain.

*Kind:* class *Symbol:* ErrorCode

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Header file:* #include "ara/core/error\_domain.h"

clients.

*Parameters (in):* errorCode the domain-specific error code

*Symbol:* ErrorCode(EnumT e, ErrorDomain::SupportDataType data=ErrorDomain::SupportDataType())

*Template param:* EnumT an enum type that contains error code values

*Symbol:* ErrorCode(ErrorDomain::CodeType value, const ErrorDomain &domain, ErrorDomain::Support

DataType data=ErrorDomain::SupportDataType())

*Syntax:* constexpr ara::core::ErrorCode::ErrorCode [\(ErrorDomain::CodeType](#page-51-7)

[ErrorDomain::SupportDataType\(](#page-52-4))) noexcept;

*Syntax:* constexpr [ErrorDomain::CodeType](#page-51-7) ara::core::ErrorCode::Value () const

57 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* e a domain-specific error code value

constexpr ara::core::ErrorCode::ErrorCode (EnumT e, [Error](#page-52-4)

[Domain::SupportDataType](#page-52-4) data[=ErrorDomain::SupportDataType\(](#page-52-4))) noexcept;

data optional vendor-specific supplementary error context data

This constructor does not participate in overload resolution unless EnumT is an enum type.

value, const [ErrorDomain](#page-51-6) &domain, [ErrorDomain::SupportDataType](#page-52-4) data[=](#page-52-4)

data optional vendor-specific supplementary error context data

value a domain-specific error code value domain the ErrorDomain associated with value

<span id="page-56-0"></span>**[SWS\_CORE\_00512]**{DRAFT} d

*Scope:* [class ara::core::ErrorCode](#page-55-3) *Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-1"></span>**[SWS\_CORE\_00513]**{DRAFT} d

*Scope:* [class ara::core::ErrorCode](#page-55-3)

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-2"></span>**[SWS\_CORE\_00514]**{DRAFT} d

*Scope:* [class ara::core::ErrorCode](#page-55-3)

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the raw error code value.

noexcept;

*Return value:* ErrorDomain::CodeType the raw error code value

*Kind:* function *Symbol:* Value()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-57-0"></span>**[SWS\_CORE\_00515]**{DRAFT} d

*Scope:* [class ara::core::ErrorCode](#page-55-3)

*Header file:* #include "ara/core/error\_code.h"

noexcept;

*Return value:* const ErrorDomain & the ErrorDomain

*Description:* Return the domain with which this ErrorCode is associated.

Data () const noexcept;

*Syntax:* constexpr const [ErrorDomain&](#page-51-6) ara::core::ErrorCode::Domain () const

*Syntax:* constexpr [ErrorDomain::SupportDataType](#page-52-4) ara::core::ErrorCode::Support

The underlying type and the meaning of the returned value are implementation-defined.

*Return value:* ErrorDomain::SupportDataType the supplementary error context data

*Syntax:* [StringView](#page-136-4) ara::core::ErrorCode::Message () const noexcept;

*Return value:* StringView the error message text

*Syntax:* void ara::core::ErrorCode::ThrowAsException () const;

5

58 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* Domain()

*Exception Safety:* noexcept

<span id="page-57-1"></span>**[SWS\_CORE\_00516]**{DRAFT} d

*Scope:* [class ara::core::ErrorCode](#page-55-3)

*Header file:* #include "ara/core/error\_code.h"

*Description:* Return the supplementary error context data.

*Kind:* function *Symbol:* SupportData()

*Exception Safety:* noexcept

<span id="page-57-2"></span>**[SWS\_CORE\_00518]**{DRAFT} d

*Scope:* [class ara::core::ErrorCode](#page-55-3)

*Header file:* #include "ara/core/error\_code.h"

*Description:* Return a textual representation of this ErrorCode.

*Kind:* function *Symbol:* Message()

*Exception Safety:* noexcept

<span id="page-57-3"></span>**[SWS\_CORE\_00519]**{DRAFT} d

*Symbol:* ThrowAsException() *Scope:* [class ara::core::ErrorCode](#page-55-3)

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

*Syntax:* constexpr bool ara::core::operator== (const [ErrorCode](#page-55-3) &lhs, const

*Return value:* bool true if the two instances compare equal, false

*Syntax:* constexpr bool ara::core::operator!= (const [ErrorCode](#page-55-3) &lhs, const

*Return value:* bool true if the two instances compare not equal, false

are equal. The result of SupportData() is not considered for equality.

59 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

*Parameters (in):* lhs the left hand side of the comparison

are equal. The result of SupportData() is not considered for equality.

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

*Parameters (in):* lhs the left hand side of the comparison

thrown exception will contain this ErrorCode.

This function will determine the appropriate exception type for this ErrorCode and throw it. The

*Header file:* #include "ara/core/error\_code.h" *Description:* Throw this error as exception.

<span id="page-58-0"></span>**8.1.2.1 ErrorCode non-member operators**

*Symbol:* operator==(const ErrorCode &lhs, const ErrorCode &rhs)

*Symbol:* operator!=(const ErrorCode &lhs, const ErrorCode &rhs)

[ErrorCode](#page-55-3) &rhs) noexcept;

[ErrorCode](#page-55-3) &rhs) noexcept;

<span id="page-58-1"></span>**[SWS\_CORE\_00571]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/error\_code.h" *Description:* Non-member operator== for ErrorCode.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-58-2"></span>**[SWS\_CORE\_00572]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/error\_code.h" *Description:* Non-member operator!= for ErrorCode.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

This section describes the ara::core::Exception type that constitutes the base

type for all exception types defined by the Adaptive Platform.

*Syntax:* class ara::core::Exception : public exception {...};

*Syntax:* explicit ara::core::Exception::Exception [\(ErrorCode](#page-55-3) err) noexcept;

*Syntax:* ara::core::Exception::Exception (Exception &&other)=default;

*Syntax:* [Exception&](#page-59-5) ara::core::Exception::operator= [\(Exception](#page-59-5) &&other) &

5

60 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-59-0"></span>**8.1.3 Exception data type**

<span id="page-59-1"></span>**[SWS\_CORE\_00601]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-59-2"></span>**[SWS\_CORE\_00611]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-59-3"></span>**[SWS\_CORE\_00615]**{DRAFT} d

<span id="page-59-4"></span>**[SWS\_CORE\_00616]**{DRAFT} d

*Kind:* function

*Kind:* function

<span id="page-59-5"></span>*Kind:* class *Symbol:* Exception

*Scope:* namespace ara::core *Base class:* std::exception

*Header file:* #include "ara/core/exception.h"

*Symbol:* Exception(ErrorCode err) *Scope:* [class ara::core::Exception](#page-59-5)

*Header file:* #include "ara/core/exception.h"

*Symbol:* Exception(Exception &&other) *Scope:* [class ara::core::Exception](#page-59-5)

*Header file:* #include "ara/core/exception.h"

*Symbol:* operator=(Exception &&other) *Scope:* [class ara::core::Exception](#page-59-5)

*Description:* Move constructor from another instance.

=default;

*Description:* Base type for all AUTOSAR exception types.

*Parameters (in):* err the ErrorCode

*Description:* Construct a new Exception object with a specific ErrorCode.

*Parameters (in):* other the other instance

4

*Parameters (in):* other the other instance

*Syntax:* virtual ara::core::Exception::~Exception ()=default;

*Return value:* const char \* a null-terminated string

*Syntax:* const char\* ara::core::Exception::what () const noexcept override;

*Syntax:* const [ErrorCode&](#page-55-3) ara::core::Exception::Error () const noexcept; *Return value:* const ErrorCode & reference to the embedded ErrorCode

61 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return the embedded ErrorCode that was given to the constructor.

This function overrides the virtual function std::exception::what. All guarantees about the lifetime of the returned pointer that are given for std::exception::what are preserved.

*Return value:* Exception & –

*Description:* Move assignment operator from another instance.

*Header file:* #include "ara/core/exception.h"

<span id="page-60-2"></span>**[SWS\_CORE\_00617]**{DRAFT} d

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_AP\\_00145\)](#page-22-4)*

<span id="page-60-0"></span>**[SWS\_CORE\_00612]** d

*Kind:* function *Symbol:* what()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-60-1"></span>**[SWS\_CORE\_00613]** d

*Kind:* function *Symbol:* Error()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Exception](#page-59-5)

*Scope:* [class ara::core::Exception](#page-59-5)

*Header file:* #include "ara/core/exception.h" *Description:* Return the explanatory string.

*Scope:* [class ara::core::Exception](#page-59-5)

*Header file:* #include "ara/core/exception.h"

*Header file:* #include "ara/core/exception.h" *Description:* Destructs the Exception object.

*Kind:* function *Symbol:* ~Exception()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-61-1"></span>**[SWS\_CORE\_00614]**{DRAFT} d

*Scope:* [class ara::core::Exception](#page-59-5)

*Header file:* #include "ara/core/exception.h"

*Symbol:* Exception(const Exception &other)

*Scope:* [class ara::core::Exception](#page-59-5)

*Header file:* #include "ara/core/exception.h"

*Description:* Copy constructor from another instance.

*Symbol:* operator=(const Exception const &other)

&other)=default;

*Return value:* Exception & \*this

*Description:* Copy assignment operator from another instance.

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

for T=void) that contains a value of type T or an error of type E.

*Syntax:* template <typename T, typename E = ErrorCode>

*Template param:* typename T the type of value

*Description:* This class is a type that contains either a value or an error.

<span id="page-61-4"></span>class ara::core::Result final {...};

typename E = ErrorCode the type of error

62 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* [Exception&](#page-59-5) ara::core::Exception::operator= (const [Exception](#page-59-5) const

*Syntax:* ara::core::Exception::Exception (const Exception &other)=default;

This section describes the ara::core::Result<T, E> type (and its specialization

This function is "protected" in order to prevent some opportunities for accidental slicing.

This function is "protected" in order to prevent some opportunities for accidental slicing.

*Kind:* function

*Visibility:* protected

<span id="page-61-2"></span>**[SWS\_CORE\_00618]**{DRAFT} d

*Kind:* function

*Visibility:* protected

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-61-0"></span>**8.1.4 Result data type**

*Kind:* class *Symbol:* Result

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-61-3"></span>**[SWS\_CORE\_00701]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-62-0"></span>**[SWS\_CORE\_00711]**{DRAFT} d

<span id="page-62-1"></span>**[SWS\_CORE\_00712]**{DRAFT} d

<span id="page-62-2"></span>**[SWS\_CORE\_00721]**{DRAFT} d

*Symbol:* Result(const T &t) *Scope:* [class ara::core::Result](#page-61-4)

<span id="page-62-3"></span>**[SWS\_CORE\_00722]**{DRAFT} d

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* Result(T &&t)

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

*Kind:* type alias *Symbol:* error\_type

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type T of values .

*Syntax:* using ara::core::Result< T, E >::value\_type = T;

*Syntax:* using ara::core::Result< T, E >::error\_type = E;

*Syntax:* ara::core::Result< T, E >::Result (const T &t);

*Description:* Construct a new Result from the specified value (given as lvalue).

*Syntax:* ara::core::Result< T, E >::Result (T &&t);

*Parameters (in):* t the value to put into the Result

*Parameters (in):* t the value to put into the Result

63 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Construct a new Result from the specified value (given as rvalue).

*Kind:* type alias *Symbol:* value\_type

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-63-0"></span>**[SWS\_CORE\_00723]**{DRAFT} d

*Symbol:* Result(const E &e) *Scope:* [class ara::core::Result](#page-61-4)

<span id="page-63-1"></span>**[SWS\_CORE\_00724]**{DRAFT} d

<span id="page-63-2"></span>**[SWS\_CORE\_00725]**{DRAFT} d

<span id="page-63-3"></span>**[SWS\_CORE\_00726]**{DRAFT} d

*Symbol:* Result(Result &&other) *Scope:* [class ara::core::Result](#page-61-4)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Kind:* function *Symbol:* Result(E &&e) *Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

*Symbol:* Result(const Result &other) *Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Syntax:* explicit ara::core::Result< T, E >::Result (const E &e); *Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as lvalue).

*Syntax:* explicit ara::core::Result< T, E >::Result (E &&e); *Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Syntax:* ara::core::Result< T, E >::Result (const Result &other);

*Syntax:* ara::core::Result< T, E >::Result (Result &&other) noexcept(std::is\_

64 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

nothrow\_move\_constructible< T >::value &&std::is\_nothrow\_move\_

*Parameters (in):* other the other instance

constructible< E >::value); *Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Description:* Copy-construct a new Result from another instance.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-64-0"></span>**[SWS\_CORE\_00727]**{DRAFT} d

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Syntax:* ara::core::Result< T, E >::~Result () noexcept;

destructible<E>::value is true.

This destructor is trivial if std::is\_trivially\_destructible<T>::value && std::is\_trivially\_

*Syntax:* static [Result](#page-61-4) ara::core::Result< T, E >::FromValue (const T &t);

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Syntax:* static [Result](#page-61-4) ara::core::Result< T, E >::FromValue (T &&t); *Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

5

65 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* Result a Result that contains a value

static [Result](#page-61-4) ara::core::Result< T, E >::FromValue (Args &&... args);

*Description:* Build a new Result from the specified value (given as lvalue).

*Description:* Build a new Result from the specified value (given as rvalue).

*Kind:* function *Symbol:* ~Result()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-64-1"></span>**[SWS\_CORE\_00731]**{DRAFT} d

*Symbol:* FromValue(const T &t) *Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

<span id="page-64-2"></span>**[SWS\_CORE\_00732]**{DRAFT} d

*Symbol:* FromValue(T &&t) *Scope:* [class ara::core::Result](#page-61-4)

<span id="page-64-3"></span>**[SWS\_CORE\_00733]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Symbol:* FromValue(Args &&... args) *Scope:* [class ara::core::Result](#page-61-4)

*Syntax:* template <typename... Args>

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

<span id="page-65-3"></span>first type of the expanded parameter pack is not a specialization of Result

This function shall not participate in overload resolution unless: std::is\_constructible<T, Args&&...>::value is true, and the first type of the expanded parameter pack is not T, and the

static [Result](#page-61-4) ara::core::Result< T, E >::FromError (Args &&... args);

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

first type of the expanded parameter pack is not a specialization of Result

66 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Build a new Result from a value that is constructed in-place from the given arguments.

*Syntax:* static [Result](#page-61-4) ara::core::Result< T, E >::FromError (const E &e);

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Syntax:* static [Result](#page-61-4) ara::core::Result< T, E >::FromError (E &&e); *Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result a Result that contains an error

*Description:* Build a new Result from the specified error (given as lvalue).

*Description:* Build a new Result from the specified error (given as rvalue).

*Header file:* #include "ara/core/result.h"

<span id="page-65-0"></span>**[SWS\_CORE\_00734]**{DRAFT} d

*Symbol:* FromError(const E &e) *Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

<span id="page-65-1"></span>**[SWS\_CORE\_00735]**{DRAFT} d

*Symbol:* FromError(E &&e) *Scope:* [class ara::core::Result](#page-61-4)

<span id="page-65-2"></span>**[SWS\_CORE\_00736]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Symbol:* FromError(Args &&... args) *Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Syntax:* template <typename... Args>

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-66-0"></span>**[SWS\_CORE\_00741]**{DRAFT} d

*Symbol:* operator=(const Result &other)

*Syntax:* [Result&](#page-61-4) ara::core::Result< T, E >::operator= (const [Result](#page-61-4) &other);

*Return value:* Result & \*this, containing the contents of other

*Syntax:* [Result&](#page-61-4) ara::core::Result< T, E >::operator= [\(Result](#page-61-4) &&other)

*Return value:* Result & \*this, containing the contents of other

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

67 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

noexcept(std::is\_nothrow\_move\_constructible< T >::value &&std::is\_ nothrow\_move\_assignable< T >::value &&std::is\_nothrow\_move\_ constructible< E >::value &&std::is\_nothrow\_move\_assignable< E

void ara::core::Result< T, E >::EmplaceValue (Args &&... args);

*Parameters (in):* other the other instance

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Symbol:* operator=(Result &&other) *Scope:* [class ara::core::Result](#page-61-4)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-66-2"></span>**[SWS\_CORE\_00743]**{DRAFT} d

*Symbol:* EmplaceValue(Args &&... args)

*Syntax:* template <typename... Args>

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-66-1"></span>**[SWS\_CORE\_00742]**{DRAFT} d

*Kind:* function

*Description:* Copy-assign another Result to this instance.

>::value);

*Description:* Move-assign another Result to this instance.

*Parameters (in):* other the other instance

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

void ara::core::Result< T, E >::EmplaceError (Args &&... args);

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

*Syntax:* bool ara::core::Result< T, E >::HasValue () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

5

68 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* void ara::core::Result< T, E >::Swap [\(Result](#page-61-4) &other) noexcept(std::is\_

nothrow\_move\_constructible< T >::value &&std::is\_nothrow\_move\_ assignable< T >::value &&std::is\_nothrow\_move\_constructible< E >::value &&std::is\_nothrow\_move\_assignable< E >::value);

<span id="page-67-0"></span>**[SWS\_CORE\_00744]**{DRAFT} d

*Symbol:* EmplaceError(Args &&... args)

*Syntax:* template <typename... Args>

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

<span id="page-67-1"></span>**[SWS\_CORE\_00745]**{DRAFT} d

*Symbol:* Swap(Result &other) *Scope:* [class ara::core::Result](#page-61-4)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-67-2"></span>**[SWS\_CORE\_00751]**{DRAFT} d

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Kind:* function *Symbol:* HasValue()

*Exception Safety:* noexcept

<span id="page-67-3"></span>**[SWS\_CORE\_00752]**{DRAFT} d

*Kind:* function *Symbol:* operator bool() *Scope:* [class ara::core::Result](#page-61-4)

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4 *Syntax:* explicit ara::core::Result< T, E >::operator bool () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

*Syntax:* const T& ara::core::Result< T, E >::operator\* () const &; *Return value:* const T & a const\_reference to the contained value

*Syntax:* T&& ara::core::Result< T, E >::operator\* () &&;

*Return value:* T && an rvalue reference to the contained value

*Syntax:* const T\* ara::core::Result< T, E >::operator-> () const; *Return value:* const T \* a pointer to the contained value

This function's behavior is undefined if \*this does not contain a value.

This function's behavior is undefined if \*this does not contain a value.

69 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function's behavior is undefined if \*this does not contain a value.

*Exception Safety:* noexcept

<span id="page-68-0"></span>**[SWS\_CORE\_00753]**{DRAFT} d

<span id="page-68-2"></span>**[SWS\_CORE\_00759]**{DRAFT} d

<span id="page-68-1"></span>**[SWS\_CORE\_00754]**{DRAFT} d

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Kind:* function *Symbol:* operator->()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Kind:* function *Symbol:* operator\*()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Kind:* function *Symbol:* operator\*()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

<span id="page-69-0"></span>**[SWS\_CORE\_00755]**{DRAFT} d

<span id="page-69-1"></span>**[SWS\_CORE\_00756]**{DRAFT} d

<span id="page-69-2"></span>**[SWS\_CORE\_00757]**{DRAFT} d

<span id="page-69-3"></span>**[SWS\_CORE\_00758]**{DRAFT} d

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Kind:* function *Symbol:* Error()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Kind:* function *Symbol:* Error()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Kind:* function *Symbol:* Value()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Syntax:* const T& ara::core::Result< T, E >::Value () const &;

*Syntax:* T&& ara::core::Result< T, E >::Value () &&;

*Return value:* const T & a const reference to the contained value

*Return value:* T && an rvalue reference to the contained value

*Syntax:* const E& ara::core::Result< T, E >::Error () const &;

*Syntax:* E&& ara::core::Result< T, E >::Error () &&;

*Return value:* const E & a const reference to the contained error

*Return value:* E && an rvalue reference to the contained error

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

70 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* Value()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-70-0"></span>**[SWS\_CORE\_00770]**{DRAFT} d

<span id="page-70-1"></span>**[SWS\_CORE\_00771]**{DRAFT} d

<span id="page-70-2"></span>**[SWS\_CORE\_00772]**{DRAFT} d

<span id="page-70-3"></span>**[SWS\_CORE\_00773]**{DRAFT} d

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Description:* Return the contained error as an Optional.

*Kind:* function *Symbol:* Err()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Description:* Return the contained error as an Optional.

*Kind:* function *Symbol:* Err()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Description:* Return the contained value as an Optional.

*Kind:* function *Symbol:* Ok()

*Scope:* [class ara::core::Result](#page-61-4)

*Header file:* #include "ara/core/result.h"

*Description:* Return the contained value as an Optional.

*Syntax:* [Optional<](#page-135-4)T> ara::core::Result< T, E >::Ok () const &; *Return value:* Optional< T > an Optional with the value, if present

*Syntax:* [Optional<](#page-135-4)T> ara::core::Result< T, E >::Ok () &&;

*Return value:* Optional< T > an Optional with the value, if present

*Syntax:* [Optional<](#page-135-4)E> ara::core::Result< T, E >::Err () const &; *Return value:* Optional< E > an Optional with the error, if present

*Syntax:* [Optional<](#page-135-4)E> ara::core::Result< T, E >::Err () &&;

*Return value:* Optional< E > an Optional with the error, if present

71 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* Ok()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

T ara::core::Result< T, E >::ValueOr (U &&defaultValue) const &;

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

E ara::core::Result< T, E >::ErrorOr (G &&defaultError) const &;

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

T ara::core::Result< T, E >::ValueOr (U &&defaultValue) &&;

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

*Parameters (in):* defaultError the error to use if \*this does not contain an error

72 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-71-0"></span>**[SWS\_CORE\_00761]**{DRAFT} d

*Symbol:* ValueOr(U &&defaultValue) *Scope:* [class ara::core::Result](#page-61-4) *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

*Symbol:* ValueOr(U &&defaultValue) *Scope:* [class ara::core::Result](#page-61-4) *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

*Symbol:* ErrorOr(G &&defaultError) *Scope:* [class ara::core::Result](#page-61-4) *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-71-2"></span>**[SWS\_CORE\_00763]**{DRAFT} d

*Kind:* function

<span id="page-71-1"></span>**[SWS\_CORE\_00762]**{DRAFT} d

*Kind:* function

*Template param:* U the type of defaultValue

*Template param:* U the type of defaultValue

*Template param:* G the type of defaultError

*Return value:* E the error

*Description:* Return the contained error or the given default error.

cast'd to E.

*Return value:* T the value

*Description:* Return the contained value or the given default value.

cast'd to T.

*Return value:* T the value

*Description:* Return the contained value or the given default value.

cast'd to T.

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

E ara::core::Result< T, E >::ErrorOr (G &&defaultError) &&;

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

bool ara::core::Result< T, E >::CheckError (G &&error) const;

This call compares the argument error, static\_cast'd to E, with the return value from Error().

error

This function does not participate in overload resolution when the compiler toolchain does not

given error, false otherwise

*Parameters (in):* defaultError the error to use if \*this does not contain an error

<span id="page-72-0"></span>**[SWS\_CORE\_00764]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* [class ara::core::Result](#page-61-4) *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-72-1"></span>**[SWS\_CORE\_00765]**{DRAFT} d

*Symbol:* CheckError(G &&error) *Scope:* [class ara::core::Result](#page-61-4) *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

<span id="page-72-2"></span>**[SWS\_CORE\_00766]**{DRAFT} d

*Kind:* function *Symbol:* ValueOrThrow() *Scope:* [class ara::core::Result](#page-61-4)

*Kind:* function

*Template param:* G the type of defaultError

error is returned, static\_cast'd to E.

*Template param:* G the type of the error argument error

*Syntax:* const T& ara::core::Result< T, E >::ValueOrThrow () const

*Return value:* const T & a const reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

73 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if \*this contains an error that is equivalent to the

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

<span id="page-72-3"></span>&noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Return value:* E the error

*Description:* Return the contained error or the given default error.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-73-2"></span>**[SWS\_CORE\_00769]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

<span id="page-73-1"></span>**[SWS\_CORE\_00768]**{DRAFT} d

*Scope:* [class ara::core::Result](#page-61-4) *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* Bind(F &&f)

<span id="page-73-0"></span>**[SWS\_CORE\_00767]**{DRAFT} d

*Kind:* function *Symbol:* Resolve(F &&f) *Scope:* [class ara::core::Result](#page-61-4) *Syntax:* template <typename F>

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Template param:* F the type of the Callable f

*Description:* Return the contained value or return the result of a function call.

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

*Parameters (in):* f the Callable *Return value:* T the value

*Syntax:* T&& ara::core::Result< T, E >::ValueOrThrow () &&noexcept(false); *Return value:* T && an rvalue reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

T ara::core::Result< T, E >::Resolve (F &&f) const;

value which is to be compatible to type T is returned from this function. The Callable is expected to be compatible to this interface: T f(const E&);

*Return value: <see below>* a new Result instance of the possibly transformed

5

74 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

error

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, it is returned. Otherwise, the specified callable is invoked and its return

auto ara::core::Result< T, E >::Bind (F &&f) const -> <see below>;

type

*Kind:* function *Symbol:* ValueOrThrow() *Scope:* [class ara::core::Result](#page-61-4)

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4 *Description:* Apply the given Callable to the value of this instance, and return a new Result with the result of

This section defines the interface of the ara::core::Result template specialization

This specialization omits these member functions that are defined in the generic tem-

In addition, a number of function overloads collapse to a single, no-argument one.

<span id="page-74-3"></span>class ara::core::Result< void, E > final {...};

75 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* typename E the type of error

*Syntax:* using ara::core::Result< void, E >::value\_type = void;

*Description:* Type alias for the type T of values, always "void" for this specialization .

*Description:* Specialization of class Result for "void" values.

directly, where XXX can be any type that is suitable for use by class Result.

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(const T&); XXX f(const T&); meaning that the Callable either returns a Result<XXX> or a XXX

The return type of this function is decltype(f(Value())) for a template argument F that returns a Result type, and it is Result<decltype(f(Value())), E> for a template argument F that does not

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

the call.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

plate:

where the type T is "void".

• operator->

<span id="page-74-1"></span>**[SWS\_CORE\_00801]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-74-2"></span>**[SWS\_CORE\_00811]** d

*Derived from:* void

*Kind:* type alias *Symbol:* value\_type

*Kind:* class

*Symbol:* Result< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/result.h"

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

• Bind

return a Result type.

<span id="page-74-0"></span>**8.1.4.1 Result<void, E> template specialization**

<span id="page-75-0"></span>**[SWS\_CORE\_00812]** d

*Derived from:* E

<span id="page-75-1"></span>**[SWS\_CORE\_00821]** d

*Kind:* function *Symbol:* Result()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-75-3"></span>**[SWS\_CORE\_00824]** d

*Kind:* function *Symbol:* Result(E &&e)

<span id="page-75-2"></span>**[SWS\_CORE\_00823]** d

*Kind:* function

*Symbol:* Result(const E &e)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

*Kind:* type alias *Symbol:* error\_type

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Description:* Construct a new Result with a "void" value.

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

*Syntax:* using ara::core::Result< void, E >::error\_type = E;

*Syntax:* ara::core::Result< void, E >::Result () noexcept;

*Syntax:* explicit ara::core::Result< void, E >::Result (const E &e); *Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as lvalue).

*Syntax:* explicit ara::core::Result< void, E >::Result (E &&e); *Parameters (in):* e the error to put into the Result

76 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Construct a new Result from the specified error (given as rvalue).

<span id="page-76-0"></span>**[SWS\_CORE\_00825]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-76-3"></span>**[SWS\_CORE\_00831]** d

*Kind:* function *Symbol:* FromValue()

*Exception Safety:* noexcept

<span id="page-76-1"></span>**[SWS\_CORE\_00826]** d

*Kind:* function

*Kind:* function

*Symbol:* Result(const Result &other) *Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

*Symbol:* Result(Result &&other)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-76-2"></span>**[SWS\_CORE\_00827]**{DRAFT} d

*Kind:* function *Symbol:* ~Result()

*Exception Safety:* noexcept

*Description:* Destructor.

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

*Description:* Build a new Result with "void" as value.

*Header file:* #include "ara/core/result.h"

*Syntax:* ara::core::Result< void, E >::Result (const Result &other);

*Syntax:* ara::core::Result< void, E >::Result (Result &&other)

*Syntax:* ara::core::Result< void, E >::~Result () noexcept;

*Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

noexcept(std::is\_nothrow\_move\_constructible< E >::value);

This destructor is trivial if std::is\_trivially\_destructible<E>::value is true.

*Syntax:* static [Result](#page-61-4) ara::core::Result< void, E >::FromValue () noexcept;

77 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* Result a Result that contains a "void" value

*Parameters (in):* other the other instance

*Description:* Copy-construct a new Result from another instance.

<span id="page-77-0"></span>**[SWS\_CORE\_00834]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-77-3"></span>**[SWS\_CORE\_00841]** d

*Kind:* function

<span id="page-77-2"></span>**[SWS\_CORE\_00836]** d

*Kind:* function

<span id="page-77-1"></span>**[SWS\_CORE\_00835]** d

*Kind:* function

*Symbol:* FromError(E &&e)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

*Symbol:* FromError(Args &&... args) *Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

*Symbol:* operator=(const Result &other) *Scope:* [class ara::core::Result<void, E >](#page-74-3)

args);

*Kind:* function

*Symbol:* FromError(const E &e)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

*Syntax:* static [Result](#page-61-4) ara::core::Result< void, E >::FromError (const E &e);

*Syntax:* static [Result](#page-61-4) ara::core::Result< void, E >::FromError (E &&e);

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the parameter pack used for constructing the error

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result a Result that contains an error

static [Result](#page-61-4) ara::core::Result< void, E >::FromError (Args &&...

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

first type of the expanded parameter pack is not a specialization of Result

5

78 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Description:* Build a new Result from the specified error (given as rvalue).

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Description:* Build a new Result from the specified error (given as lvalue).

4 *Syntax:* [Result&](#page-61-4) ara::core::Result< void, E >::operator= (const [Result](#page-61-4) &other);

*Return value:* Result & \*this, containing the contents of other

*Syntax:* [Result&](#page-61-4) ara::core::Result< void, E >::operator= [\(Result](#page-61-4) &&other)

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

*Template param:* Args... the types of arguments given to this function 5

79 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

nothrow\_move\_assignable< E >::value);

*Return value:* Result & \*this, containing the contents of other

*Parameters (in):* other the other instance

*Description:* Move-assign another Result to this instance.

noexcept(std::is\_nothrow\_move\_constructible< E >::value &&std::is\_

void ara::core::Result< void, E >::EmplaceValue (Args &&... args)

void ara::core::Result< void, E >::EmplaceError (Args &&... args);

*Parameters (in):* other the other instance

*Header file:* #include "ara/core/result.h"

*Symbol:* operator=(Result &&other) *Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

*Symbol:* EmplaceValue(Args &&... args) *Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

*Symbol:* EmplaceError(Args &&... args) *Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename... Args>

noexcept;

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-78-1"></span>**[SWS\_CORE\_00843]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-78-2"></span>**[SWS\_CORE\_00844]** d

*Kind:* function

<span id="page-78-0"></span>**[SWS\_CORE\_00842]** d

*Kind:* function

*Description:* Copy-assign another Result to this instance.

4

noexcept(std::is\_nothrow\_move\_constructible< E >::value &&std::is\_

*Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Syntax:* void ara::core::Result< void, E >::Swap [\(Result](#page-61-4) &other)

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

nothrow\_move\_assignable< E >::value);

*Syntax:* bool ara::core::Result< void, E >::HasValue () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

*Syntax:* explicit ara::core::Result< void, E >::operator bool () const

*Return value:* bool true if \*this contains a value, false otherwise

80 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* None

<span id="page-79-0"></span>**[SWS\_CORE\_00845]** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-79-2"></span>**[SWS\_CORE\_00852]** d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept

<span id="page-79-1"></span>**[SWS\_CORE\_00851]** d

*Kind:* function *Symbol:* HasValue()

*Exception Safety:* noexcept

*Symbol:* Swap(Result &other)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h"

noexcept;

*Description:* Check whether \*this contains a value.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Header file:* #include "ara/core/result.h"

<span id="page-80-0"></span>**[SWS\_CORE\_00853]** d

*Kind:* function *Symbol:* operator\*()

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-80-3"></span>**[SWS\_CORE\_00858]** d

*Kind:* function *Symbol:* Error()

<span id="page-80-2"></span>**[SWS\_CORE\_00857]** d

*Kind:* function *Symbol:* Error()

<span id="page-80-1"></span>**[SWS\_CORE\_00855]** d

*Kind:* function *Symbol:* Value()

*Return value:* None

*Description:* Do nothing.

*Description:* Do nothing.

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Syntax:* E&& ara::core::Result< void, E >::Error () &&;

*Return value:* E && an rvalue reference to the contained error

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

*Syntax:* void ara::core::Result< void, E >::operator\* () const;

*Syntax:* void ara::core::Result< void, E >::Value () const;

*Syntax:* const E& ara::core::Result< void, E >::Error () const &; *Return value:* const E & a const reference to the contained error

This function only exists for helping with generic programming.

This function only exists for helping with generic programming.

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

81 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The behavior of this function is undefined if \*this does not contain a value.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-81-0"></span>**[SWS\_CORE\_00861]** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-81-1"></span>**[SWS\_CORE\_00863]** d

*Kind:* function

*Description:* Do nothing.

<span id="page-81-3"></span>**[SWS\_CORE\_00869]** d

*Kind:* function *Symbol:* Err()

<span id="page-81-2"></span>**[SWS\_CORE\_00868]** d

*Kind:* function *Symbol:* Err()

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Description:* Return the contained error as an Optional.

*Header file:* #include "ara/core/result.h"

*Symbol:* ValueOr(U &&defaultValue) *Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

*Symbol:* ErrorOr(G &&defaultError) *Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename G>

*Description:* Return the contained error as an Optional.

*Header file:* #include "ara/core/result.h"

*Syntax:* [Optional<](#page-135-4)E> ara::core::Result< void, E >::Err () const &; *Return value:* Optional< E > an Optional with the error, if present

*Syntax:* [Optional<](#page-135-4)E> ara::core::Result< void, E >::Err () &&;

*Template param:* U the type of defaultValue

*Template param:* G the type of defaultError

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

This function only exists for helping with generic programming.

5

82 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* Optional< E > an Optional with the error, if present

void ara::core::Result< void, E >::ValueOr (U &&defaultValue) const;

E ara::core::Result< void, E >::ErrorOr (G &&defaultError) const &;

4 *Parameters (in):* defaultError the error to use if \*this does not contain an error

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

E ara::core::Result< void, E >::ErrorOr (G &&defaultError) &&;

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

bool ara::core::Result< void, E >::CheckError (G &&error) const;

This call compares the argument error, static\_cast'd to E, with the return value from Error().

given error, false otherwise

*Parameters (in):* defaultError the error to use if \*this does not contain an error

*Return value:* E the error

*Description:* Return the contained error or the given default error.

*Template param:* G the type of defaultError

error is returned, static\_cast'd to E.

*Template param:* G the type of the error argument error

*Syntax:* void ara::core::Result< void, E >::ValueOrThrow () const

*Return value:* bool true if \*this contains an error that is equivalent to the

5

83 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

noexcept(false);

*Return value:* E the error

*Description:* Return the contained error or the given default error.

cast'd to E.

*Header file:* #include "ara/core/result.h"

*Symbol:* ErrorOr(G &&defaultError) *Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-82-2"></span>**[SWS\_CORE\_00866]** d

*Kind:* function *Symbol:* ValueOrThrow()

<span id="page-82-1"></span>**[SWS\_CORE\_00865]** d

*Kind:* function

*Symbol:* CheckError(G &&error)

*Header file:* #include "ara/core/result.h"

*Scope:* [class ara::core::Result<void, E >](#page-74-3)

*Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename G>

<span id="page-82-0"></span>**[SWS\_CORE\_00864]** d

*Kind:* function

4

error

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, this function does nothing. Otherwise, the specified callable is invoked.

auto ara::core::Result< void, E >::Bind (F &&f) const -> <see below>;

type

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(); XXX f(); meaning that the Callable either returns a Result<XXX, E> or a XXX directly, where

The return type of this function is decltype(f()) for a template argument F that returns a Result type, and it is Result<decltype(f()), E> for a template argument F that does not return a Result

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

void ara::core::Result< void, E >::Resolve (F &&f) const;

The Callable is expected to be compatible to this interface: void f(const E&);

This function only exists for helping with generic programming.

*Return value: <see below>* a new Result instance of the possibly transformed

XXX can be any type that is suitable for use by class Result.

84 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Exceptions:* <TYPE> the exception type associated with the contained

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-83-0"></span>**[SWS\_CORE\_00867]** d

*Kind:* function *Symbol:* Resolve(F &&f)

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-83-1"></span>**[SWS\_CORE\_00870]** d

*Kind:* function *Symbol:* Bind(F &&f)

*Header file:* #include "ara/core/result.h"

*Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h" *Description:* Do nothing or call a function.

*Scope:* [class ara::core::Result<void, E >](#page-74-3) *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

type.

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Template param:* F the type of the Callable f

*Template param:* F the type of the Callable f

*Description:* Call the given Callable, and return a new Result with the result of the call.

*Parameters (in):* f the Callable

*Parameters (in):* f the Callable

bool ara::core::operator== (const [Result<](#page-61-4) T, E > &lhs, const [Result<](#page-61-4)

otherwise

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

bool ara::core::operator!= (const [Result<](#page-61-4) T, E > &lhs, const [Result<](#page-61-4)

otherwise

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

bool ara::core::operator== (const [Result<](#page-61-4) T, E > &lhs, const T &rhs);

value, false otherwise

rhs the value to compare with *Return value:* bool true if the Result's value compares equal to the rhs

5

85 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rhs the right hand side of the comparison

rhs the right hand side of the comparison

<span id="page-84-0"></span>**8.1.4.2 Non-member function overloads**

*Symbol:* operator==(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Symbol:* operator!=(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare unequal, false

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare equal, false

*Syntax:* template <typename T, typename E>

*Description:* Compare two Result instances for equality.

*Syntax:* template <typename T, typename E>

*Description:* Compare two Result instances for inequality.

*Symbol:* operator==(const Result< T, E > &lhs, const T &rhs)

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

T, E > &rhs);

T, E > &rhs);

<span id="page-84-1"></span>**[SWS\_CORE\_00780]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-84-3"></span>**[SWS\_CORE\_00782]** d

*Kind:* function

*Scope:* namespace ara::core

<span id="page-84-2"></span>**[SWS\_CORE\_00781]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

4

Result contains a value of the same type, and the values compare equal.

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

bool ara::core::operator== (const T &lhs, const [Result<](#page-61-4) T, E > &rhs);

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

bool ara::core::operator!= (const [Result<](#page-61-4) T, E > &lhs, const T &rhs);

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

bool ara::core::operator!= (const T &lhs, const [Result<](#page-61-4) T, E > &rhs);

rhs value, false otherwise

value, false otherwise

*Header file:* #include "ara/core/result.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-85-2"></span>**[SWS\_CORE\_00785]** d

*Kind:* function

*Scope:* namespace ara::core

<span id="page-85-1"></span>**[SWS\_CORE\_00784]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-85-0"></span>**[SWS\_CORE\_00783]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Description:* Compare a Result instance for equality to a value.

*Symbol:* operator==(const T &lhs, const Result< T, E > &rhs)

*Description:* Compare a Result instance for equality to a value.

*Symbol:* operator!=(const Result< T, E > &lhs, const T &rhs)

*Description:* Compare a Result instance for inequality to a value.

*Symbol:* operator!=(const T &lhs, const Result< T, E > &rhs)

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the value to compare with

rhs the Result instance *Return value:* bool true if the Result's value compares equal to the lhs

Result contains a value of the same type, and the values compare equal.

rhs the value to compare with *Return value:* bool true if the Result's value compares unequal to the

Result contains a value of the same type, and the values compare equal.

5

86 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename T, typename E>

lhs value, false otherwise

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

bool ara::core::operator== (const [Result<](#page-61-4) T, E > &lhs, const E &rhs);

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

bool ara::core::operator== (const E &lhs, const [Result<](#page-61-4) T, E > &rhs);

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

error, false otherwise

error, false otherwise

4

Result contains a value of the same type, and the values compare equal.

rhs the error to compare with *Return value:* bool true if the Result's error compares equal to the rhs

Result contains an error of the same type, and the errors compare equal.

rhs the Result instance *Return value:* bool true if the Result's value compares unequal to the

*Parameters (in):* lhs the value to compare with

*Description:* Compare a Result instance for inequality to a value.

*Symbol:* operator==(const Result< T, E > &lhs, const E &rhs)

*Description:* Compare a Result instance for equality to an error.

*Symbol:* operator==(const E &lhs, const Result< T, E > &rhs)

*Description:* Compare a Result instance for equality to an error.

*Parameters (in):* lhs the error to compare with

rhs the Result instance *Return value:* bool true if the Result's error compares equal to the lhs

Result contains an error of the same type, and the errors compare equal.

87 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

*Header file:* #include "ara/core/result.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-86-1"></span>**[SWS\_CORE\_00787]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-86-0"></span>**[SWS\_CORE\_00786]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

bool ara::core::operator!= (const [Result<](#page-61-4) T, E > &lhs, const E &rhs);

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

bool ara::core::operator!= (const E &lhs, const [Result<](#page-61-4) T, E > &rhs);

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

void ara::core::swap [\(Result<](#page-61-4) T, E > &lhs, [Result<](#page-61-4) T, E > &rhs)

error, false otherwise

rhs error, false otherwise

rhs the error to compare with *Return value:* bool true if the Result's error compares unequal to the

Result contains an error of the same type, and the errors compare equal.

<span id="page-87-0"></span>**[SWS\_CORE\_00788]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-87-2"></span>**[SWS\_CORE\_00796]** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Scope:* namespace ara::core

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-87-1"></span>**[SWS\_CORE\_00789]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Symbol:* operator!=(const Result< T, E > &lhs, const E &rhs)

*Description:* Compare a Result instance for inequality to an error.

*Symbol:* operator!=(const E &lhs, const Result< T, E > &rhs)

*Description:* Compare a Result instance for inequality to an error.

*Symbol:* swap(Result< T, E > &lhs, Result< T, E > &rhs)

*Syntax:* template <typename T, typename E>

*Description:* Swap the contents of the two given arguments.

*Parameters (in):* lhs one instance

*Parameters (in):* lhs the error to compare with

noexcept(noexcept(lhs.Swap(rhs)));

rhs another instance

88 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rhs the Result instance *Return value:* bool true if the Result's error compares unequal to the lhs

Result contains an error of the same type, and the errors compare equal.

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

This section describes the ara::core::CoreErrorDomain type that derives from ara::core::ErrorDomain and contains the errors that can originate from within the

> <span id="page-88-7"></span>kInvalidArgument= 22 an invalid argument was passed to a function kInvalidMetaModelShortname= 137 given string is not a valid model element shortname

kInvalidMetaModelPath= 138 missing or invalid path to model element

*Syntax:* enum class CoreErrc : ErrorDomain::CodeType {...};

*Description:* An enumeration that defines all errors of the CORE Functional Cluster.

*Syntax:* class ara::core::CoreException : public Exception {...};

*Syntax:* explicit ara::core::CoreException::CoreException [\(ErrorCode](#page-55-3) err)

5

89 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-88-0"></span>**8.1.5 Core Error Domain**

CORE Functional Cluster.

<span id="page-88-1"></span>**8.1.5.1 CORE error codes**

*Kind:* enumeration *Symbol:* CoreErrc

<span id="page-88-2"></span>**8.1.5.2 CoreException type**

<span id="page-88-6"></span>*Symbol:* CoreException *Scope:* namespace ara::core

*Base class:* Exception

<span id="page-88-4"></span>**[SWS\_CORE\_05211]** d

*Kind:* class

*Scope:* namespace ara::core *Underlying type:* ErrorDomain::CodeType

*Header file:* #include "ara/core/core\_error\_domain.h"

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Exception type thrown for CORE errors.

*Symbol:* CoreException(ErrorCode err) *Scope:* [class ara::core::CoreException](#page-88-6)

noexcept;

*Parameters (in):* err the ErrorCode

<span id="page-88-3"></span>**[SWS\_CORE\_05200]** d

*Values:*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-88-5"></span>**[SWS\_CORE\_05212]** d

*Kind:* function

4

*Syntax:* class ara::core::CoreErrorDomain final : public ErrorDomain {...};

*Description:* An error domain for errors originating from the CORE Functional Cluster .

*Syntax:* using ara::core::CoreErrorDomain::Errc = CoreErrc;

*Syntax:* using ara::core::CoreErrorDomain::Exception = CoreException;

90 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Exception Safety:* noexcept

<span id="page-89-0"></span>**8.1.5.3 CoreErrorDomain type**

<span id="page-89-4"></span>*Symbol:* CoreErrorDomain *Scope:* namespace ara::core

*Unique ID:* 0x8000'0000'0000'0014

*Header file:* #include "ara/core/core\_error\_domain.h"

*Scope:* [class ara::core::CoreErrorDomain](#page-89-4)

*Scope:* [class ara::core::CoreErrorDomain](#page-89-4)

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Alias for the exception base class.

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Base class:* ErrorDomain

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-89-3"></span>**[SWS\_CORE\_05232]** d

*Kind:* type alias *Symbol:* Exception

*Derived from:* CoreException

<span id="page-89-2"></span>**[SWS\_CORE\_05231]** d

*Kind:* type alias *Symbol:* Errc

*Derived from:* CoreErrc

<span id="page-89-1"></span>**[SWS\_CORE\_05221]** d

*Kind:* class

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Construct a new CoreException from an ErrorCode.

<span id="page-90-0"></span>**[SWS\_CORE\_05241]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-90-3"></span>**[SWS\_CORE\_05244]** d

*Kind:* function

*Return value:* None

<span id="page-90-2"></span>**[SWS\_CORE\_05243]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-90-1"></span>**[SWS\_CORE\_05242]** d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

*Symbol:* CoreErrorDomain()

*Description:* Default constructor.

*Scope:* [class ara::core::CoreErrorDomain](#page-89-4)

*Scope:* [class ara::core::CoreErrorDomain](#page-89-4)

override; *Return value:* const char \* "Core"

*Header file:* #include "ara/core/core\_error\_domain.h"

*Symbol:* Message(ErrorDomain::CodeType errorCode)

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Translate an error code value into a text message.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode instance

*Scope:* [class ara::core::CoreErrorDomain](#page-89-4)

*Scope:* [class ara::core::CoreErrorDomain](#page-89-4)

*Header file:* #include "ara/core/core\_error\_domain.h"

*Syntax:* constexpr ara::core::CoreErrorDomain::CoreErrorDomain () noexcept;

*Syntax:* const char\* ara::core::CoreErrorDomain::Name () const noexcept

*Syntax:* const char\* ara::core::CoreErrorDomain::Message [\(ErrorDomain::CodeType](#page-51-7)

*Syntax:* void ara::core::CoreErrorDomain::ThrowAsException (const [ErrorCode](#page-55-3) &errorCode) const noexcept(false) override;

5

91 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

errorCode) const noexcept override;

*Return value:* const char \* the text message, never nullptr

*Parameters (in):* errorCode the error code value

4

*Syntax:* constexpr const [ErrorDomain&](#page-51-6) ara::core::GetCoreErrorDomain ()

*Return value:* const ErrorDomain & the CoreErrorDomain

*Exception Safety:* noexcept(false)

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-91-2"></span>**[SWS\_CORE\_05280]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-91-3"></span>**[SWS\_CORE\_05290]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Scope:* namespace ara::core

*Symbol:* GetCoreErrorDomain() *Scope:* namespace ara::core

*Header file:* #include "ara/core/core\_error\_domain.h"

<span id="page-91-0"></span>**8.1.5.4 GetCoreErrorDomain accessor function**

noexcept;

*Header file:* #include "ara/core/core\_error\_domain.h"

*Header file:* #include "ara/core/core\_error\_domain.h"

users.

*Description:* Create a new ErrorCode within CoreErrorDomain.

*Description:* Return a reference to the global CoreErrorDomain.

<span id="page-91-1"></span>**8.1.5.5 MakeErrorCode overload for CoreErrorDomain**

*Symbol:* MakeErrorCode(CoreErrc code, ErrorDomain::SupportDataType data)

*Return value:* ErrorCode a new ErrorCode instance

*Syntax:* constexpr [ErrorCode](#page-55-3) ara::core::MakeErrorCode [\(CoreErrc](#page-88-7) code, [Error](#page-52-4) [Domain::SupportDataType](#page-52-4) data) noexcept; *Parameters (in):* code the CoreErrorDomain-specific error code value

92 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

data optional vendor-specific error data

This function is used internally by constructors of ErrorCode. It is usually not used directly by

*Description:* Throw the exception type corresponding to the given ErrorCode.

<span id="page-92-0"></span>**8.1.6 Future and Promise data types**

:core::Promise, with the following changes:

from paragraph 2.

<span id="page-92-1"></span>**8.1.6.1 future\_errc enumeration**

<span id="page-92-2"></span>**[SWS\_CORE\_00400]** d

*Values:*

*Kind:* enumeration *Symbol:* future\_errc

*Underlying type:* std::int32\_t

*Scope:* namespace ara::core

moved.

This section describes the Future and Promise class templates used in ara::core

Whenever there is a mention of a standard C++14 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[4\]](#page-9-5). Whenever there is a mention of an experimental C++ item such as std::-

Futures are technically referred to as "asynchronous return objects", and Promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[4\]](#page-9-5), section 30.6.4. The description also applies to the shared state behind ara::core::Future and ara:-

• The text *", as used by async when policy is* launch::deferred*"* is removed

• Paragraph 10, referring to *"*promise::set\_value\_at\_thread\_exit*"*, is re-

<span id="page-92-3"></span>broken\_promise= 101 the asynchronous task abandoned its shared state future\_already\_retrieved= 102 the contents of the shared state were already accessed promise\_already\_satisfied= 103 attempt to store a value into the shared state twice

no\_state= 104 attempt to access Promise or Future without an

5

93 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

associated state

Class ara::core::Future and ara::core::Promise are closely modeled on std::future and std::promise. Consequently, the behavior of ara::core:- :Future and ara::core::Promise is expected to be same as that of std:: future and std::promise from [\[4,](#page-9-5) the C++14 standard] and the corresponding std::experimental:: classes from [\[11\]](#page-9-12), except for the deviations from the std::

classes that result from the integration with ara::core::Result.

*Syntax:* enum class future\_errc : std::int32\_t {...};

*Header file:* #include "ara/core/future\_error\_domain.h"

experimental::future::is\_ready, the implied source material is [\[11\]](#page-9-12).

to provide and retrieve the results of asynchronous method calls.

4 *Description:* Specifies the types of internal errors that can occur upon calling Future::get or Future::Get

<span id="page-93-6"></span>These definitions are equivalent to the ones from std::future\_errc.

*Syntax:* class ara::core::FutureException : public Exception {...};

*Syntax:* explicit ara::core::FutureException::FutureException [\(ErrorCode](#page-55-3) err)

*Syntax:* class ara::core::FutureErrorDomain final : public ErrorDomain {...};

<span id="page-93-5"></span>5

94 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Result.

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* FutureException(ErrorCode err) *Scope:* [class ara::core::FutureException](#page-93-6)

noexcept;

*Header file:* #include "ara/core/future\_error\_domain.h"

*Parameters (in):* err the ErrorCode

*Description:* Construct a new FutureException from an ErrorCode.

*Description:* Exception type thrown by Future and Promise classes.

<span id="page-93-0"></span>**8.1.6.2 FutureException type**

*Symbol:* FutureException *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-93-4"></span>**[SWS\_CORE\_00421]** d

*Kind:* class

<span id="page-93-3"></span>**[SWS\_CORE\_00412]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-93-1"></span>**8.1.6.3 FutureErrorDomain type**

*Symbol:* FutureErrorDomain *Scope:* namespace ara::core

*Unique ID:* 0x8000'0000'0000'0013

*Base class:* ErrorDomain

<span id="page-93-2"></span>**[SWS\_CORE\_00411]** d

*Kind:* class

*Base class:* Exception

4

*Header file:* #include "ara/core/future\_error\_domain.h"

*Scope:* [class ara::core::FutureErrorDomain](#page-93-5)

*Scope:* [class ara::core::FutureErrorDomain](#page-93-5)

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the exception base class.

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the error code value enumeration.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-94-3"></span>**[SWS\_CORE\_00442]** d

*Kind:* function *Symbol:* Name()

<span id="page-94-2"></span>**[SWS\_CORE\_00441]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* FutureErrorDomain()

*Description:* Default constructor.

*Scope:* [class ara::core::FutureErrorDomain](#page-93-5)

*Scope:* [class ara::core::FutureErrorDomain](#page-93-5)

override;

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-94-1"></span>**[SWS\_CORE\_00432]** d

*Kind:* type alias *Symbol:* Exception

*Derived from:* FutureException

<span id="page-94-0"></span>**[SWS\_CORE\_00431]** d

*Kind:* type alias *Symbol:* Errc

*Derived from:* future\_errc

*Description:* Error domain for errors originating from classes Future and Promise.

*Syntax:* using ara::core::FutureErrorDomain::Errc = future\_errc;

*Syntax:* using ara::core::FutureErrorDomain::Exception = FutureException;

*Syntax:* constexpr ara::core::FutureErrorDomain::FutureErrorDomain () noexcept;

*Syntax:* const char\* ara::core::FutureErrorDomain::Name () const noexcept

5

95 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

4

*Syntax:* const char\* ara::core::FutureErrorDomain::Message [\(ErrorDomain::Code](#page-51-7) [Type](#page-51-7) errorCode) const noexcept override;

*Syntax:* void ara::core::FutureErrorDomain::ThrowAsException (const [ErrorCode](#page-55-3) &errorCode) const noexcept(false) override;

*Syntax:* constexpr const [ErrorDomain&](#page-51-6) ara::core::GetFutureErrorDomain ()

*Return value:* const ErrorDomain & reference to the FutureErrorDomain instance 5

96 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Return value:* const char \* "Future"

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* Message(ErrorDomain::CodeType errorCode)

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Translate an error code value into a text message.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode instance

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Scope:* [class ara::core::FutureErrorDomain](#page-93-5)

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-95-0"></span>**8.1.6.4 FutureErrorDomain accessor function**

<span id="page-95-4"></span>noexcept;

*Parameters (in):* errorCode the error code value

*Return value:* const char \* the text message, never nullptr

*Scope:* [class ara::core::FutureErrorDomain](#page-93-5)

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-95-2"></span>**[SWS\_CORE\_00444]** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-95-3"></span>**[SWS\_CORE\_00480]** d

*Kind:* function

*Symbol:* GetFutureErrorDomain() *Scope:* namespace ara::core

*Exception Safety:* noexcept(false)

<span id="page-95-1"></span>**[SWS\_CORE\_00443]** d

*Kind:* function

*Exception Safety:* noexcept

4

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-96-3"></span>**[SWS\_CORE\_00490]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/future\_error\_domain.h"

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-96-1"></span>**8.1.6.6 future\_status enumeration**

*Header file:* #include "ara/core/future.h"

<span id="page-96-2"></span>**[SWS\_CORE\_00361]**{DRAFT} d

*Kind:* enumeration *Symbol:* future\_status *Scope:* namespace ara::core

*Underlying type:* std::uint8\_t

*Description:* Obtain the reference to the single global FutureErrorDomain instance.

<span id="page-96-0"></span>**8.1.6.5 MakeErrorCode overload for FutureErrorDomain**

*Symbol:* MakeErrorCode(future\_errc code, ErrorDomain::SupportDataType data)

*Return value:* ErrorCode the new ErrorCode instance

*Syntax:* enum class future\_status : std::uint8\_t {...}; *Values:* ready the shared state is ready

*Description:* Specifies the state of a Future as returned by wait\_for() and wait\_until().

equivalent to std::future\_status::deferred is available here.

The numerical values of the enum items are implementation-defined.

97 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* constexpr [ErrorCode](#page-55-3) ara::core::MakeErrorCode [\(future\\_errc](#page-92-3) code, [Error](#page-52-4)

data a vendor-defined supplementary value

<span id="page-96-4"></span>timeout the shared state did not become ready before the

These definitions are equivalent to the ones from std::future\_status. However, no item

specified timeout has passed

[Domain::SupportDataType](#page-52-4) data) noexcept; *Parameters (in):* code an enumeration value from future\_errc

*Description:* Create a new ErrorCode for FutureErrorDomain with the given support data type.

<span id="page-97-0"></span>**8.1.6.7 Future data type**

*Kind:* class *Symbol:* Future

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-97-1"></span>**[SWS\_CORE\_00321]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/future.h"

<span id="page-97-2"></span>**[SWS\_CORE\_00322]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Kind:* function *Symbol:* Future()

*Exception Safety:* noexcept

<span id="page-97-4"></span>**[SWS\_CORE\_00334]**{DRAFT} d

<span id="page-97-3"></span>**[SWS\_CORE\_00323]**{DRAFT} d

*Symbol:* Future(Future &&other) *Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

*Description:* Move construct from another instance.

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* Future(const Future &) *Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Kind:* function

*Syntax:* template <typename T, typename E = ErrorCode>

*Template param:* typename T the type of values

<span id="page-97-5"></span>class ara::core::Future final {...};

*Syntax:* ara::core::Future< T, E >::Future () noexcept=default;

*Syntax:* ara::core::Future< T, E >::Future (const Future &)=delete;

*Syntax:* ara::core::Future< T, E >::Future (Future &&other) noexcept;

This function shall behave the same as the corresponding std::future function.

98 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* other the other instance

typename E = ErrorCode the type of errors

*Description:* Provides ara::core specific Future operations to collect the results of an asynchronous call.

This function shall behave the same as the corresponding std::future function.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-98-2"></span>**[SWS\_CORE\_00333]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Symbol:* operator=(const Future &) *Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

*Symbol:* operator=(Future &&other) *Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Description:* Copy assignment operator shall be disabled.

noexcept;

*Return value:* Future & \*this

*Syntax:* T ara::core::Future< T, E >::get ();

*Return value:* T value of type T

*Parameters (in):* other the other instance

*Syntax:* ara::core::Future< T, E >::~Future () noexcept;

This function shall behave the same as the corresponding std::future function.

*Syntax:* [Future&](#page-97-5) ara::core::Future< T, E >::operator= (const [Future](#page-97-5) &)=delete;

*Syntax:* [Future&](#page-97-5) ara::core::Future< T, E >::operator= [\(Future](#page-97-5) &&other)

<span id="page-98-4"></span>This function shall behave the same as the corresponding std::future function.

5

99 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* ~Future()

*Exception Safety:* noexcept

<span id="page-98-3"></span>**[SWS\_CORE\_00335]**{DRAFT} d

<span id="page-98-0"></span>**[SWS\_CORE\_00325]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-98-1"></span>**[SWS\_CORE\_00326]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Kind:* function *Symbol:* get()

*Kind:* function

Promise via Promise::SetError

Promise via Promise::SetError

4 *Errors:* Domain:error the error that has been put into the corresponding

*Syntax:* [Result<](#page-61-4)T, E> ara::core::Future< T, E >::GetResult () noexcept; *Return value:* Result< T, E > a Result with either a value or an error

*Syntax:* bool ara::core::Future< T, E >::valid () const noexcept;

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

100 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Errors:* Domain:error the error that has been put into the corresponding

This function shall behave the same as the corresponding std::future function.

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

*Header file:* #include "ara/core/future.h"

<span id="page-99-3"></span>support C++ exceptions.

never throw an exception.

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Syntax:* void ara::core::Future< T, E >::wait () const;

*Description:* Get the value.

<span id="page-99-2"></span>**[SWS\_CORE\_00336]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* GetResult()

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-99-0"></span>**[SWS\_CORE\_00327]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* valid()

*Exception Safety:* noexcept

<span id="page-99-1"></span>**[SWS\_CORE\_00328]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

*Description:* Wait for a value or an error to be available.

*Kind:* function *Symbol:* wait()

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-100-0"></span>**[SWS\_CORE\_00329]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

<span id="page-100-1"></span>**[SWS\_CORE\_00330]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

>;

*Header file:* #include "ara/core/future.h"

<span id="page-100-2"></span>**[SWS\_CORE\_00331]**{DRAFT} d

*Kind:* function *Symbol:* then(F &&func) *Scope:* [class ara::core::Future](#page-97-5) *Syntax:* template <typename F>

*Kind:* function

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

*Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Parameters (in):* func a callable to register

*Return value:* Future< *<see below>* > a new Future instance for the result of the

5

101 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename Clock, typename Duration>

[future\\_status](#page-96-4) ara::core::Future< T, E >::wait\_for (const std::chrono::duration< Rep, Period > &timeoutDuration) const;

This function shall behave the same as the corresponding std::future function.

[future\\_status](#page-96-4) ara::core::Future< T, E >::wait\_until (const std::chrono::time\_point< Clock, Duration > &deadline) const;

This function shall behave the same as the corresponding std::future function.

auto ara::core::Future< T, E >::then (F &&func) -> Future< <see below>

continuation

*Return value:* future\_status status that indicates whether the time was reached

value is available

or if a value is available

*Return value:* future\_status status that indicates whether the timeout hit or if a

*Syntax:* template <typename Rep, typename Period>

*Kind:* function

4

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

func may be called in the context of this call or in the context of Promise::set\_value() or

auto ara::core::Future< T, E >::then (F &&func, ExecutorT &&executor)

executor the execution context in which to execute the

Callable func

continuation

otherwise

ExecutorT the type of the executor argument

When func is called, it is guaranteed that get() and GetResult() will not block. func is called in the context of the provided execution context executor. The return type of depends on the return type of func (aka continuation).

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

*Return value:* bool true if the Future contains a value or an error, false

5

102 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-101-0"></span>**[SWS\_CORE\_00332]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* is\_ready()

<span id="page-101-1"></span>**[SWS\_CORE\_00337]**{DRAFT} d

*Scope:* [class ara::core::Future](#page-97-5)

*Header file:* #include "ara/core/future.h"

*Symbol:* then(F &&func, ExecutorT &&executor)

*Syntax:* template <typename F, typename ExecutorT>

-> Future< <see below> >;

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

*Syntax:* bool ara::core::Future< T, E >::is\_ready () const;

*Template param:* F the type of the func argument

*Return value:* Future< *<see below>* > a new Future instance for the result of the

*Kind:* function

4

The behavior of this function is undefined if valid() returns false.

This section defines the interface of the ara::core::Future<T,E> template spe-

<span id="page-102-4"></span>class ara::core::Future< void, E > final {...};

This function shall behave the same as the corresponding std::future function.

*Syntax:* ara::core::Future< void, E >::Future (const Future &other)=delete;

103 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

*Description:* Return whether the asynchronous operation has finished.

<span id="page-102-0"></span>**8.1.6.7.1 Future<void, E> template specialization**

*Template param:* typename E the type of error

*Syntax:* ara::core::Future< void, E >::Future () noexcept;

*Description:* Specialization of class Future for "void" values.

cialization where the type T is void.

*Symbol:* Future< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/future.h"

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Symbol:* Future(const Future &other) *Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

<span id="page-102-1"></span>**[SWS\_CORE\_06221]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-102-3"></span>**[SWS\_CORE\_06234]** d

*Kind:* function

<span id="page-102-2"></span>**[SWS\_CORE\_06222]** d

*Kind:* function *Symbol:* Future()

*Exception Safety:* noexcept

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-103-0"></span>**[SWS\_CORE\_06223]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-103-2"></span>**[SWS\_CORE\_06233]**{DRAFT} d

*Kind:* function *Symbol:* ~Future()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-103-1"></span>**[SWS\_CORE\_06225]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-103-3"></span>**[SWS\_CORE\_06235]** d

*Kind:* function

*Symbol:* Future(Future &&other)

*Header file:* #include "ara/core/future.h"

*Description:* Move construct from another instance.

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Symbol:* operator=(const Future &other) *Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Symbol:* operator=(Future &&other) *Scope:* [class ara::core::Future<void, E >](#page-102-4)

&other)=delete;

*Description:* Copy assignment operator shall be disabled.

noexcept;

*Return value:* Future & \*this

*Parameters (in):* other the other instance

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Syntax:* ara::core::Future< void, E >::Future (Future &&other) noexcept;

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

*Parameters (in):* other the other instance

*Syntax:* ara::core::Future< void, E >::~Future () noexcept;

*Syntax:* [Future&](#page-97-5) ara::core::Future< void, E >::operator= (const [Future](#page-97-5)

*Syntax:* [Future&](#page-97-5) ara::core::Future< void, E >::operator= [\(Future](#page-97-5) &&other)

5

104 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Promise via Promise::SetError

Promise via Promise::SetError

4

*Errors:* Domain:error the error that has been put into the corresponding

*Syntax:* [Result<](#page-61-4)void, E> ara::core::Future< void, E >::GetResult () noexcept;

*Errors:* Domain:error the error that has been put into the corresponding

*Return value:* Result< void, E > a Result with either a value or an error

*Syntax:* bool ara::core::Future< void, E >::valid () const noexcept; *Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

This function shall behave the same as the corresponding std::future function.

105 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function shall behave the same as the corresponding std::future function.

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Syntax:* void ara::core::Future< void, E >::get ();

support C++ exceptions.

never throw an exception.

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-104-1"></span>**[SWS\_CORE\_06227]** d

*Kind:* function *Symbol:* valid()

*Exception Safety:* noexcept

<span id="page-104-2"></span>**[SWS\_CORE\_06236]** d

*Kind:* function *Symbol:* GetResult()

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-104-0"></span>**[SWS\_CORE\_06226]** d

*Kind:* function *Symbol:* get()

*Return value:* None

*Description:* Get the value.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-105-2"></span>**[SWS\_CORE\_06230]** d

*Kind:* function

<span id="page-105-1"></span>**[SWS\_CORE\_06229]** d

*Kind:* function

<span id="page-105-0"></span>**[SWS\_CORE\_06228]** d

*Kind:* function *Symbol:* wait()

*Return value:* None

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Description:* Wait for a value or an error to be available.

*Header file:* #include "ara/core/future.h"

*Syntax:* void ara::core::Future< void, E >::wait () const;

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

*Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Syntax:* template <typename Clock, typename Duration>

*Syntax:* template <typename Rep, typename Period>

This function shall behave the same as the corresponding std::future function.

[future\\_status](#page-96-4) ara::core::Future< void, E >::wait\_for (const std::chrono::duration< Rep, Period > &timeoutDuration) const;

This function shall behave the same as the corresponding std::future function.

[future\\_status](#page-96-4) ara::core::Future< void, E >::wait\_until (const std::chrono::time\_point< Clock, Duration > &deadline) const;

This function shall behave the same as the corresponding std::future function.

*Return value:* future\_status status that indicates whether the time was reached

106 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

value is available

or if a value is available

*Return value:* future\_status status that indicates whether the timeout hit or if a

auto ara::core::Future< void, E >::then (F &&func) -> Future< <see

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

auto ara::core::Future< void, E >::then (F &&func, ExecutorT

executor the execution context in which to execute the

Callable func

continuation

ExecutorT the type of the executor argument

When func is called, it is guaranteed that get() and GetResult() will not block. func is called in the context of the provided execution context executor. The return type of depends on the return type of func (aka continuation).

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

107 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

func may be called in the context of this call or in the context of Promise::set\_value() or

continuation

<span id="page-106-0"></span>**[SWS\_CORE\_06231]**{DRAFT} d

*Scope:* [class ara::core::Future<void, E >](#page-102-4) *Syntax:* template <typename F>

*Header file:* #include "ara/core/future.h"

below> >;

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

*Return value:* Future< *<see below>* > a new Future instance for the result of the

*Kind:* function *Symbol:* then(F &&func)

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-106-1"></span>**[SWS\_CORE\_06237]**{DRAFT} d

*Symbol:* then(F &&func, ExecutorT &&executor) *Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Syntax:* template <typename F, typename ExecutorT>

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

&&executor) -> Future< <see below> >; *Template param:* F the type of the func argument

*Return value:* Future< *<see below>* > a new Future instance for the result of the

*Kind:* function

<span id="page-107-3"></span>**[SWS\_CORE\_06232]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-107-0"></span>**8.1.6.8 Promise data type**

*Kind:* class *Symbol:* Promise

<span id="page-107-1"></span>**[SWS\_CORE\_00340]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/future.h"

<span id="page-107-2"></span>**[SWS\_CORE\_00341]**{DRAFT} d

*Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Kind:* function *Symbol:* Promise()

*Kind:* function *Symbol:* is\_ready()

*Scope:* [class ara::core::Future<void, E >](#page-102-4)

*Header file:* #include "ara/core/future.h"

*Syntax:* bool ara::core::Future< void, E >::is\_ready () const;

*Description:* Return whether the asynchronous operation has finished.

*Syntax:* template <typename T, typename E = ErrorCode>

*Template param:* typename T the type of value

*Description:* ara::core specific variant of std::promise class

*Syntax:* ara::core::Promise< T, E >::Promise ();

<span id="page-107-4"></span>class ara::core::Promise final {...};

typename E = ErrorCode the type of error

This function shall behave the same as the corresponding std::promise function.

108 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if the Future contains a value or an error, false

The behavior of this function is undefined if valid() returns false.

otherwise

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

<span id="page-108-0"></span>**[SWS\_CORE\_00342]**{DRAFT} d

*Symbol:* Promise(Promise &&other) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

*Symbol:* Promise(const Promise &) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Description:* Move constructor.

<span id="page-108-3"></span>**[SWS\_CORE\_00350]**{DRAFT} d

<span id="page-108-2"></span>**[SWS\_CORE\_00349]**{DRAFT} d

*Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Promise objects.

*Symbol:* operator=(Promise &&other) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

*Description:* Move assignment.

noexcept;

*Return value:* Promise & \*this

*Parameters (in):* other the other instance

*Kind:* function *Symbol:* ~Promise()

*Exception Safety:* noexcept

<span id="page-108-1"></span>**[SWS\_CORE\_00343]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Syntax:* ara::core::Promise< T, E >::Promise (Promise &&other) noexcept;

*Syntax:* ara::core::Promise< T, E >::Promise (const Promise &)=delete;

*Syntax:* ara::core::Promise< T, E >::~Promise () noexcept;

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

109 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* [Promise&](#page-107-4) ara::core::Promise< T, E >::operator= [\(Promise](#page-107-4) &&other)

*Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-109-2"></span>**[SWS\_CORE\_00351]**{DRAFT} d

<span id="page-109-3"></span>**[SWS\_CORE\_00352]**{DRAFT} d

*Symbol:* swap(Promise &other) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

<span id="page-109-0"></span>**[SWS\_CORE\_00344]**{DRAFT} d

<span id="page-109-1"></span>**[SWS\_CORE\_00345]**{DRAFT} d

*Symbol:* set\_value(const T &value) *Scope:* [class ara::core::Promise](#page-107-4)

*Kind:* function

*Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h" *Description:* Return the associated Future.

*Kind:* function *Symbol:* get\_future()

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Symbol:* operator=(const Promise &) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

&)=delete;

*Description:* Copy assignment operator shall be disabled.

*Syntax:* [Promise&](#page-107-4) ara::core::Promise< T, E >::operator= (const [Promise](#page-107-4)

*Syntax:* void ara::core::Promise< T, E >::swap [\(Promise](#page-107-4) &other) noexcept;

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

*Parameters (in):* other the other instance

*Syntax:* [Future<](#page-97-5)T, E> ara::core::Promise< T, E >::get\_future ();

*Syntax:* void ara::core::Promise< T, E >::set\_value (const T &value);

5

110 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* value the value to store

*Description:* Swap the contents of this instance with another one's.

*Return value:* Future< T, E > a Future

*Kind:* function

4

This function shall behave the same as the corresponding std::promise function.

<span id="page-110-3"></span>This function shall behave the same as the corresponding std::promise function.

*Return value:* None

<span id="page-110-0"></span>**[SWS\_CORE\_00346]**{DRAFT} d

*Symbol:* set\_value(T &&value) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Return value:* None

<span id="page-110-1"></span>**[SWS\_CORE\_00353]**{DRAFT} d

*Symbol:* SetError(E &&error) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Return value:* None

<span id="page-110-2"></span>**[SWS\_CORE\_00354]**{DRAFT} d

*Symbol:* SetError(const E &error) *Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Header file:* #include "ara/core/future.h"

*Description:* Copy a value into the shared state and make the state ready.

*Syntax:* void ara::core::Promise< T, E >::set\_value (T &&value);

*Syntax:* void ara::core::Promise< T, E >::SetError (E &&error);

*Syntax:* void ara::core::Promise< T, E >::SetError (const E &error);

111 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

*Parameters (in):* error the error to store

*Description:* Copy an error into the shared state and make the state ready.

*Parameters (in):* value the value to store

*Description:* Move a value into the shared state and make the state ready.

<span id="page-111-1"></span>**[SWS\_CORE\_00355]**{DRAFT} d

*Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

*Symbol:* SetResult(Result< T, E > &&result)

*Scope:* [class ara::core::Promise](#page-107-4)

*Header file:* #include "ara/core/future.h"

cialization where the type T is void.

<span id="page-111-3"></span>**[SWS\_CORE\_06340]**{DRAFT} d

*Symbol:* Promise< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/future.h"

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Symbol:* SetResult(const Result< T, E > &result)

&result);

*Parameters (in):* result the result to store

*Description:* Copy a Result into the shared state and make the state ready.

*Parameters (in):* result the result to store

*Description:* Move a Result into the shared state and make the state ready.

<span id="page-111-0"></span>**8.1.6.8.1 Promise<void, E> template specialization**

*Template param:* typename E the type of error

*Description:* Specialization of class Promise for "void" values.

*Syntax:* void ara::core::Promise< T, E >::SetResult (const [Result<](#page-61-4) T, E >

*Syntax:* void ara::core::Promise< T, E >::SetResult [\(Result<](#page-61-4) T, E > &&result);

This section defines the interface of the ara::core::Promise<T,E> template spe-

<span id="page-111-4"></span>class ara::core::Promise< void, E > final {...};

112 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

*Return value:* None

<span id="page-111-2"></span>**[SWS\_CORE\_00356]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-112-0"></span>**[SWS\_CORE\_06341]**{DRAFT} d

<span id="page-112-1"></span>**[SWS\_CORE\_06342]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Symbol:* Promise(Promise &&other) *Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h"

*Symbol:* Promise(const Promise &) *Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Promise objects.

*Description:* Move constructor.

<span id="page-112-3"></span>**[SWS\_CORE\_06350]**{DRAFT} d

<span id="page-112-2"></span>**[SWS\_CORE\_06349]**{DRAFT} d

*Kind:* function *Symbol:* ~Promise()

*Exception Safety:* noexcept

*Kind:* function

*Syntax:* ara::core::Promise< void, E >::Promise ();

*Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

113 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* ara::core::Promise< void, E >::Promise (Promise &&other) noexcept;

*Syntax:* ara::core::Promise< void, E >::Promise (const Promise &)=delete;

*Syntax:* ara::core::Promise< void, E >::~Promise () noexcept;

*Kind:* function *Symbol:* Promise()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-113-0"></span>**[SWS\_CORE\_06343]**{DRAFT} d

*Symbol:* operator=(Promise &&other) *Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h"

*Symbol:* operator=(const Promise &) *Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h"

&)=delete;

*Description:* Copy assignment operator shall be disabled.

*Description:* Move assignment.

<span id="page-113-2"></span>**[SWS\_CORE\_06351]**{DRAFT} d

<span id="page-113-3"></span>**[SWS\_CORE\_06352]**{DRAFT} d

*Symbol:* swap(Promise &other)

*Header file:* #include "ara/core/future.h"

*Scope:* [class ara::core::Promise<void, E >](#page-111-4)

<span id="page-113-1"></span>**[SWS\_CORE\_06344]**{DRAFT} d

*Kind:* function *Symbol:* get\_future()

*Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Parameters (in):* other the other instance

*Description:* Swap the contents of this instance with another one's.

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* function

noexcept;

*Return value:* Promise & \*this

*Parameters (in):* other the other instance

*Syntax:* [Promise&](#page-107-4) ara::core::Promise< void, E >::operator= [\(Promise](#page-107-4) &&other)

*Syntax:* [Promise&](#page-107-4) ara::core::Promise< void, E >::operator= (const [Promise](#page-107-4)

*Syntax:* void ara::core::Promise< void, E >::swap [\(Promise](#page-107-4) &other) noexcept;

*Syntax:* [Future<](#page-97-5)void, E> ara::core::Promise< void, E >::get\_future ();

5

114 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

*Return value:* Future< void, E > a Future

*Header file:* #include "ara/core/future.h" *Description:* Return the associated Future.

*Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h" *Description:* Make the shared state ready.

*Syntax:* void ara::core::Promise< void, E >::set\_value ();

*Syntax:* void ara::core::Promise< void, E >::SetError (E &&error);

*Syntax:* void ara::core::Promise< void, E >::SetError (const E &error);

115 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

*Parameters (in):* error the error to store

*Description:* Copy an error into the shared state and make the state ready.

<span id="page-114-0"></span>**[SWS\_CORE\_06345]**{DRAFT} d

<span id="page-114-1"></span>**[SWS\_CORE\_06353]**{DRAFT} d

*Symbol:* SetError(E &&error)

*Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Return value:* None

<span id="page-114-2"></span>**[SWS\_CORE\_06354]**{DRAFT} d

*Symbol:* SetError(const E &error)

*Header file:* #include "ara/core/future.h"

*Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* function *Symbol:* set\_value()

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-115-3"></span>**[SWS\_CORE\_06355]**{DRAFT} d

*Symbol:* SetResult(const Result< void, E > &result) *Scope:* [class ara::core::Promise<void, E >](#page-111-4)

&result);

*Symbol:* SetResult(Result< void, E > &&result) *Scope:* [class ara::core::Promise<void, E >](#page-111-4)

*Header file:* #include "ara/core/future.h"

which encapsulates fixed size arrays.

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h" *Description:* Encapsulation of fixed size arrays.

*Syntax:* template <typename T, std::size\_t N>

class ara::core::Array final {...}; *Template param:* typename T the type of element in the array

<span id="page-115-5"></span>std::size\_t N the number of elements in the array

116 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

&&result);

*Header file:* #include "ara/core/future.h"

*Parameters (in):* result the result to store

*Description:* Copy a Result into the shared state and make the state ready.

*Parameters (in):* result the result to store

*Description:* Move a Result into the shared state and make the state ready.

*Syntax:* void ara::core::Promise< void, E >::SetResult (const [Result<](#page-61-4) void, E >

*Syntax:* void ara::core::Promise< void, E >::SetResult [\(Result<](#page-61-4) void, E >

This section describes the ara::core::Array type that represents a container

*Kind:* function

*Return value:* None

<span id="page-115-4"></span>**[SWS\_CORE\_06356]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-115-0"></span>**8.1.7 Array data type**

<span id="page-115-1"></span>**8.1.7.1 Class Array**

<span id="page-115-2"></span>**[SWS\_CORE\_01201]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* class *Symbol:* Array

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-116-0"></span>**[SWS\_CORE\_01210]** d

*Derived from:* T&

<span id="page-116-1"></span>**[SWS\_CORE\_01211]** d

<span id="page-116-7"></span>*Kind:* type alias *Symbol:* const\_reference *Scope:* [class ara::core::Array](#page-115-5)

*Derived from:* const T&

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-116-2"></span>**[SWS\_CORE\_01212]** d

*Derived from:* T\*

<span id="page-116-3"></span>**[SWS\_CORE\_01213]** d

<span id="page-116-5"></span>*Kind:* type alias *Symbol:* const\_iterator *Scope:* [class ara::core::Array](#page-115-5)

*Derived from:* const T\*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-116-4"></span>*Kind:* type alias *Symbol:* iterator

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Header file:* #include "ara/core/array.h"

*Description:* The type of a const\_iterator to elements.

*Description:* The type of an iterator to elements.

<span id="page-116-6"></span>*Kind:* type alias *Symbol:* reference

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Header file:* #include "ara/core/array.h"

*Description:* Alias type for a const\_reference to an element.

*Syntax:* using ara::core::Array< T, N >::iterator = T\*;

*Syntax:* using ara::core::Array< T, N >::const\_iterator = const T\*;

117 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Alias type for a reference to an element.

*Syntax:* using ara::core::Array< T, N >::reference = T&;

*Syntax:* using ara::core::Array< T, N >::const\_reference = const T&;

<span id="page-117-0"></span>**[SWS\_CORE\_01214]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-117-2"></span>**[SWS\_CORE\_01216]** d

*Derived from:* T

<span id="page-117-3"></span>**[SWS\_CORE\_01217]** d

*Derived from:* T\*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-117-5"></span>*Kind:* type alias *Symbol:* pointer

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Description:* Alias type for a pointer to an element.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* type alias *Symbol:* value\_type

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Description:* Alias for the type of elements in this Array.

<span id="page-117-1"></span>**[SWS\_CORE\_01215]** d

*Kind:* type alias *Symbol:* difference\_type *Scope:* [class ara::core::Array](#page-115-5)

*Derived from:* std::ptrdiff\_t

*Header file:* #include "ara/core/array.h"

<span id="page-117-4"></span>*Kind:* type alias *Symbol:* size\_type

*Derived from:* std::size\_t

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Syntax:* using ara::core::Array< T, N >::size\_type = std::size\_t;

*Syntax:* using ara::core::Array< T, N >::difference\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Array.

*Syntax:* using ara::core::Array< T, N >::value\_type = T;

*Syntax:* using ara::core::Array< T, N >::pointer = T\*;

118 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Alias for the type of parameters that indicate an index into the Array.

<span id="page-118-0"></span>**[SWS\_CORE\_01218]** d

<span id="page-118-6"></span>*Kind:* type alias *Symbol:* const\_pointer *Scope:* [class ara::core::Array](#page-115-5)

*Derived from:* const T\*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-118-3"></span>**[SWS\_CORE\_01241]** d

*Kind:* function *Symbol:* fill(const T &u) *Scope:* [class ara::core::Array](#page-115-5)

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-118-2"></span>**[SWS\_CORE\_01220]** d

*Kind:* type alias

*Symbol:* const\_reverse\_iterator *Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Header file:* #include "ara/core/array.h"

*Derived from:* std::reverse\_iterator<const\_iterator>

<span id="page-118-1"></span>**[SWS\_CORE\_01219]** d

*Kind:* type alias *Symbol:* reverse\_iterator *Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Derived from:* std::reverse\_iterator<iterator>

*Header file:* #include "ara/core/array.h"

<span id="page-118-4"></span>iterator<iterator>;

<span id="page-118-5"></span>iterator<const\_iterator>;

*Syntax:* void ara::core::Array< T, N >::fill (const T &u);

*Parameters (in):* u the value

*Description:* Assign the given value to all elements of this Array.

*Description:* The type of a const\_reverse\_iterator to elements.

*Description:* The type of a reverse\_iterator to elements.

*Description:* Alias type for a pointer to a const element.

*Syntax:* using ara::core::Array< T, N >::const\_pointer = const T\*;

*Syntax:* using ara::core::Array< T, N >::reverse\_iterator = std::reverse\_

*Syntax:* using ara::core::Array< T, N >::const\_reverse\_iterator = std::reverse\_

119 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-119-0"></span>**[SWS\_CORE\_01242]** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-119-3"></span>**[SWS\_CORE\_01252]** d

*Kind:* function *Symbol:* end()

*Scope:* [class ara::core::Array](#page-115-5)

<span id="page-119-2"></span>**[SWS\_CORE\_01251]** d

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-119-1"></span>**[SWS\_CORE\_01250]** d

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Symbol:* swap(Array< T, N > &other) *Scope:* [class ara::core::Array](#page-115-5)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/array.h"

>())));

*Parameters (inout):* other the other Array

*Description:* Exchange the contents of this Array with those of other.

*Return value:* iterator the iterator

*Description:* Return an iterator pointing to the first element of this Array.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Array.

*Syntax:* [iterator](#page-116-4) ara::core::Array< T, N >::end () noexcept;

5

120 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* void ara::core::Array< T, N >::swap [\(Array<](#page-115-5) T, N > &other)

*Syntax:* [iterator](#page-116-4) ara::core::Array< T, N >::begin () noexcept;

*Syntax:* [const\\_iterator](#page-116-5) ara::core::Array< T, N >::begin () const noexcept;

noexcept(noexcept(swap(std::declval< T & >(), std::declval< T &

The noexcept specification shall make use of ADL for the swap() call.

4

*Syntax:* [const\\_iterator](#page-116-5) ara::core::Array< T, N >::end () const noexcept;

*Syntax:* [reverse\\_iterator](#page-118-4) ara::core::Array< T, N >::rbegin () noexcept;

*Syntax:* [const\\_reverse\\_iterator](#page-118-5) ara::core::Array< T, N >::rbegin () const

121 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* iterator the iterator

*Description:* Return an iterator pointing past the last element of this Array.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Array.

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-120-2"></span>**[SWS\_CORE\_01255]** d

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

noexcept;

<span id="page-120-1"></span>**[SWS\_CORE\_01254]** d

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-120-0"></span>**[SWS\_CORE\_01253]** d

*Kind:* function *Symbol:* end()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Header file:* #include "ara/core/array.h"

<span id="page-121-0"></span>**[SWS\_CORE\_01256]** d

*Kind:* function *Symbol:* rend()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-121-3"></span>**[SWS\_CORE\_01259]** d

*Kind:* function *Symbol:* cend()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-121-2"></span>**[SWS\_CORE\_01258]** d

*Kind:* function *Symbol:* cbegin()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-121-1"></span>**[SWS\_CORE\_01257]** d

*Kind:* function *Symbol:* rend()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

noexcept;

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Syntax:* [reverse\\_iterator](#page-118-4) ara::core::Array< T, N >::rend () noexcept;

*Syntax:* [const\\_reverse\\_iterator](#page-118-5) ara::core::Array< T, N >::rend () const

*Syntax:* [const\\_iterator](#page-116-5) ara::core::Array< T, N >::cbegin () const noexcept;

*Syntax:* [const\\_iterator](#page-116-5) ara::core::Array< T, N >::cend () const noexcept;

122 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing past the first element of this Array.

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Array.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-122-3"></span>**[SWS\_CORE\_01263]** d

*Kind:* function *Symbol:* max\_size()

*Scope:* [class ara::core::Array](#page-115-5)

<span id="page-122-2"></span>**[SWS\_CORE\_01262]** d

*Kind:* function *Symbol:* size()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-122-1"></span>**[SWS\_CORE\_01261]** d

*Kind:* function *Symbol:* crend()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-122-0"></span>**[SWS\_CORE\_01260]** d

*Kind:* function *Symbol:* crbegin()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

noexcept;

noexcept;

*Return value:* size\_type N

*Description:* Return the number of elements in this Array.

*Syntax:* [const\\_reverse\\_iterator](#page-118-5) ara::core::Array< T, N >::crbegin () const

*Syntax:* [const\\_reverse\\_iterator](#page-118-5) ara::core::Array< T, N >::crend () const

*Syntax:* constexpr [size\\_type](#page-117-4) ara::core::Array< T, N >::size () const noexcept;

5

123 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

4

*Syntax:* constexpr [size\\_type](#page-117-4) ara::core::Array< T, N >::max\_size () const

*Syntax:* constexpr bool ara::core::Array< T, N >::empty () const noexcept; *Return value:* bool true if this Array contains 0 elements, false otherwise

*Syntax:* [reference](#page-116-6) ara::core::Array< T, N >::operator[] [\(size\\_type](#page-117-4) n);

*Syntax:* constexpr [const\\_reference](#page-116-7) ara::core::Array< T, N >::operator[] [\(size\\_](#page-117-4)

124 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* n the index into this Array

*Return value:* reference the reference

*Description:* Return a reference to the n-th element of this Array.

[type](#page-117-4) n) const;

*Parameters (in):* n the index into this Array *Return value:* const\_reference the const\_reference

*Description:* Return a const\_reference to the n-th element of this Array.

*Description:* Return the maximum number of elements supported by this Array.

noexcept; *Return value:* size\_type N

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-123-2"></span>**[SWS\_CORE\_01266]** d

*Kind:* function

<span id="page-123-1"></span>**[SWS\_CORE\_01265]** d

*Kind:* function

<span id="page-123-0"></span>**[SWS\_CORE\_01264]** d

*Kind:* function *Symbol:* empty()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Symbol:* operator[](size\_type n) *Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Symbol:* operator[](size\_type n) *Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Description:* Return whether this Array is empty.

*Header file:* #include "ara/core/array.h"

<span id="page-124-0"></span>**[SWS\_CORE\_01267]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-124-3"></span>**[SWS\_CORE\_01270]** d

*Kind:* function *Symbol:* back()

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-124-2"></span>**[SWS\_CORE\_01269]** d

*Kind:* function *Symbol:* back()

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-124-1"></span>**[SWS\_CORE\_01268]** d

*Kind:* function *Symbol:* front()

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* front()

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Syntax:* [reference](#page-116-6) ara::core::Array< T, N >::front (); *Return value:* reference the reference

The behavior of this function is undefined if the Array is empty.

*Syntax:* constexpr [const\\_reference](#page-116-7) ara::core::Array< T, N >::front () const;

The behavior of this function is undefined if the Array is empty.

The behavior of this function is undefined if the Array is empty.

*Syntax:* constexpr [const\\_reference](#page-116-7) ara::core::Array< T, N >::back () const;

The behavior of this function is undefined if the Array is empty.

125 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a reference to the first element of this Array.

*Return value:* const\_reference the reference

*Description:* Return a const\_reference to the first element of this Array.

*Syntax:* [reference](#page-116-6) ara::core::Array< T, N >::back (); *Return value:* reference the reference

*Description:* Return a reference to the last element of this Array.

*Return value:* const\_reference the reference

*Description:* Return a const\_reference to the last element of this Array.

<span id="page-125-1"></span>**[SWS\_CORE\_01271]** d

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-125-3"></span>**[SWS\_CORE\_01290]** d

*Kind:* function

<span id="page-125-2"></span>**[SWS\_CORE\_01272]** d

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

<span id="page-125-0"></span>**8.1.7.2 Non-member functions**

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

*Scope:* [class ara::core::Array](#page-115-5)

*Header file:* #include "ara/core/array.h"

*Syntax:* [pointer](#page-117-5) ara::core::Array< T, N >::data () noexcept;

*Syntax:* [const\\_pointer](#page-118-6) ara::core::Array< T, N >::data () const noexcept;

bool ara::core::operator== (const [Array<](#page-115-5) T, N > &lhs, const [Array<](#page-115-5) T,

N the number of elements in the Array

rhs the right-hand side of the comparison

*Return value:* pointer the pointer

*Return value:* const\_pointer the const\_pointer

*Symbol:* operator==(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are equal, false otherwise

126 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have equal content.

N > &rhs);

*Description:* Return a const\_pointer to the first element of this Array.

*Description:* Return a pointer to the first element of this Array.

bool ara::core::operator!= (const [Array<](#page-115-5) T, N > &lhs, const [Array<](#page-115-5) T,

bool ara::core::operator< (const [Array<](#page-115-5) T, N > &lhs, const [Array<](#page-115-5) T, N

bool ara::core::operator> (const [Array<](#page-115-5) T, N > &lhs, const [Array<](#page-115-5) T, N

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

<span id="page-126-0"></span>**[SWS\_CORE\_01291]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-126-2"></span>**[SWS\_CORE\_01293]** d

*Kind:* function

*Scope:* namespace ara::core

<span id="page-126-1"></span>**[SWS\_CORE\_01292]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

*Symbol:* operator!=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are non-equal, false otherwise

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have non-equal content.

*Symbol:* operator<(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Symbol:* operator>(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of elemenr in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if rhs is less than lhs, false otherwise

5

127 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename T, std::size\_t N>

> &rhs);

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is less than rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than the contents of rhs.

*Syntax:* template <typename T, std::size\_t N>

> &rhs);

N > &rhs);

4

bool ara::core::operator<= (const [Array<](#page-115-5) T, N > &lhs, const [Array<](#page-115-5) T,

bool ara::core::operator>= (const [Array<](#page-115-5) T, N > &lhs, const [Array<](#page-115-5) T,

N the number of elements in the Array

rhs the right-hand side of the comparison

*Return value:* bool true if rhs is less than or equal to lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than or equal to the contents of lhs.

5

128 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

N the number of elements in the Array

rhs the right-hand side of the comparison

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than or equal to the contents of rhs.

*Description:* Return true if the contents of rhs are lexicographically less than the contents of lhs.

*Symbol:* operator<=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Symbol:* operator>=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

N > &rhs);

*Symbol:* swap(Array< T, N > &lhs, Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

N > &rhs);

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-127-2"></span>**[SWS\_CORE\_01296]** d

*Kind:* function

*Scope:* namespace ara::core

<span id="page-127-1"></span>**[SWS\_CORE\_01295]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-127-0"></span>**[SWS\_CORE\_01294]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

4

noexcept(noexcept(lhs.swap(rhs))); *Template param:* T the type of element in the Arrays

*Parameters (in):* lhs the left-hand side of the call

void ara::core::swap [\(Array<](#page-115-5) T, N > &lhs, [Array<](#page-115-5) T, N > &rhs)

N the number of elements in the Arrays

rhs the right-hand side of the call

These definitions implement the standard interface of tuple-like types for class Array.

The specializations of the std::tuple\_size and std::tuple\_element traits are

struct std::tuple\_size< ara::core::Array< T, N > > : public integral\_

size\_t N the number of elements in the Array

This specialization shall meet the C++14 UnaryTypeTrait requirements with a Base

<span id="page-128-3"></span>struct std::tuple\_element< I, ara::core::Array< T, N > > {...};

typename T the type of element in the Array 5

*Syntax:* template <typename T, std::size\_t N>

*Description:* Overload of std::swap for ara::core::Array.

*Symbol:* tuple\_size< ara::core::Array< T, N > >

*Syntax:* template <typename T, size\_t N>

*Description:* Specialization of std::tuple\_size for ara::core::Array.

*Symbol:* tuple\_element< I, ara::core::Array< T, N > >

*Syntax:* template <size\_t I, typename T, size\_t N>

constant< size\_t, N > {...}; *Template param:* typename T the type of element in the Array

Characteristic of std::integral\_constant<std::size\_t, N>.

*Template param:* size\_t I the index into the Array whose type is desired

129 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* None

<span id="page-128-0"></span>**8.1.7.3 Tuple interface**

put into the std namespace:

<span id="page-128-1"></span>**[SWS\_CORE\_01280]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-128-2"></span>**[SWS\_CORE\_01281]** d

*Kind:* struct

*Scope:* namespace std

*Kind:* struct

*Scope:* namespace std

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/array.h"

4

The implementation shall flag the condition I >= N as a compile error.

*Syntax:* using std::tuple\_element< I, ara::core::Array< T, N > >::type = T;

The overloads of std::get are contained in the ara::core namespace; they can

For ADL lookup to work in C++14, get needs to be called without namespace qualifi-

constexpr T& ara::core::get [\(Array<](#page-115-5) T, N > &a) noexcept;

T the type of element in the Array

The implementation shall flag the condition I >= N as a compile error.

130 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* T & a reference to the Ith element of the Array

N the number of elements in the Array

I the index into the Array whose element is desired

either be called explicitly (i.e. namespace-qualified), or be invoked via ADL.

cation, similar to the way that swap is recommended to be called, e.g.:

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

*Header file:* #include "ara/core/array.h"

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-129-1"></span>**[SWS\_CORE\_01285]** d

*Derived from:* T

<sup>1</sup> using std::get;

<span id="page-129-0"></span>**[SWS\_CORE\_01282]** d

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/core/array.h"

<sup>4</sup> int& e = get<0>(array);

*Symbol:* get(Array< T, N > &a) *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

2

*Kind:* type alias *Symbol:* type

*Description:* Specialization of std::tuple\_element for ara::core::Array.

*Scope:* [struct std::tuple\\_element<I, ara::core::Array<T, N > >](#page-128-3)

*Description:* Alias for the type of the Array element with the given index.

<sup>3</sup> ara::core::Array<int, 4> array = {1, 2, 3, 4};

*Parameters (in):* a the Array

*Description:* Overload of std::get for an lvalue mutable ara::core::Array.

size\_t N the number of elements in the Array

<span id="page-130-1"></span>**[SWS\_CORE\_01283]** d

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-130-2"></span>**[SWS\_CORE\_01284]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-130-0"></span>**8.1.8 Vector data type**

which can change in size.

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/core/array.h"

*Symbol:* get(const Array< T, N > &a) *Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

*Symbol:* get(Array< T, N > &&a) *Scope:* namespace ara::core

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

*Parameters (in):* a the Array

*Description:* Overload of std::get for an rvalue ara::core::Array.

*Parameters (in):* a the Array

*Description:* Overload of std::get for an lvalue const ara::core::Array.

constexpr T&& ara::core::get [\(Array<](#page-115-5) T, N > &&a) noexcept;

N the number of elements in the Array

T the type of element in the Array

*Return value:* T && an rvalue reference to the Ith element of the Array

The implementation shall flag the condition I >= N as a compile error.

I the index into the Array whose element is desired

constexpr T const& ara::core::get (const [Array<](#page-115-5) T, N > &a) noexcept; I the index into the Array whose element is desired

T the type of element in the Array

*Return value:* T const & a const\_reference to the Ith element of the Array

The implementation shall flag the condition I >= N as a compile error.

This section describes the [ara::core::Vector](#page-131-3) type that represents a container

131 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

N the number of elements in the Array

the allocator to use for any memory allocations

<span id="page-131-0"></span>**[SWS\_CORE\_01301]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

<span id="page-131-1"></span>**[SWS\_CORE\_01390]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

<span id="page-131-2"></span>**[SWS\_CORE\_01391]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

*Kind:* function

*Kind:* function

*Syntax:* template <typename T, typename Allocator = <implementation-defined>>

class ara::core::Vector final {...}; *Template param:* typename T the type of element in the vector

*Symbol:* operator==(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Parameters (in):* lhs the left-hand side of the comparison

*Symbol:* operator!=(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Vectors are non-equal, false otherwise

132 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[Vector<](#page-131-3) T, Allocator > &rhs); *Template param:* T the type of element in the Vector

*Return value:* bool true if the Vectors are equal, false otherwise

[Vector<](#page-131-3) T, Allocator > &rhs); *Template param:* T the type of element in the Vector

bool ara::core::operator== (const [Vector<](#page-131-3) T, Allocator > &lhs, const

Allocator the allocator to use for any memory allocations

bool ara::core::operator!= (const [Vector<](#page-131-3) T, Allocator > &lhs, const

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

<span id="page-131-3"></span>typename Allocator = *<implementation-defined>*

*Syntax:* template <typename T, typename Allocator>

*Description:* Return true if the two Vectors have equal content.

*Syntax:* template <typename T, typename Allocator>

*Description:* Return true if the two Vectors have non-equal content.

*Description:* A growable container for contiguous elements.

*Kind:* class *Symbol:* Vector

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-132-0"></span>**[SWS\_CORE\_01392]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

<span id="page-132-1"></span>**[SWS\_CORE\_01393]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

<span id="page-132-2"></span>**[SWS\_CORE\_01394]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

*Kind:* function

*Kind:* function

*Symbol:* operator<(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is less than rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than the contents of rhs.

*Symbol:* operator<=(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Parameters (in):* lhs the left-hand side of the comparison

*Symbol:* operator>(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if rhs is less than lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than the contents of lhs.

133 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[Vector<](#page-131-3) T, Allocator > &rhs); *Template param:* T the type of element in the Vector

*Syntax:* template <typename T, typename Allocator>

[Vector<](#page-131-3) T, Allocator > &rhs); *Template param:* T the type of element in the Vector

[Vector<](#page-131-3) T, Allocator > &rhs); *Template param:* T the type of element in the Vector

bool ara::core::operator< (const [Vector<](#page-131-3) T, Allocator > &lhs, const

Allocator the allocator to use for any memory allocations

bool ara::core::operator<= (const [Vector<](#page-131-3) T, Allocator > &lhs, const

Allocator the allocator to use for any memory allocations

bool ara::core::operator> (const [Vector<](#page-131-3) T, Allocator > &lhs, const

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than or equal to the contents of rhs.

rhs the right-hand side of the comparison

*Syntax:* template <typename T, typename Allocator>

*Syntax:* template <typename T, typename Allocator>

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-133-1"></span>**[SWS\_CORE\_01395]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

<span id="page-133-2"></span>**[SWS\_CORE\_01396]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/vector.h"

contains key-value pairs with unique keys.

<span id="page-133-3"></span>**[SWS\_CORE\_01400]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* class *Symbol:* Map

*Description:* Exchange the state of lhs with that of rhs.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-133-0"></span>**8.1.9 Map data type**

*Symbol:* operator>=(const Vector< T, Allocator > &lhs, const Vector< T, Allocator > &rhs)

*Parameters (in):* lhs the left-hand side of the comparison

[Vector<](#page-131-3) T, Allocator > &rhs); *Template param:* T the type of element in the Vector

bool ara::core::operator>= (const [Vector<](#page-131-3) T, Allocator > &lhs, const

Allocator the allocator to use for any memory allocations

rhs the right-hand side of the comparison

void ara::core::swap [\(Vector<](#page-131-3) T, Allocator > &lhs, [Vector<](#page-131-3) T,

Allocator the allocator to use for any memory allocations

*Return value:* bool true if rhs is less than or equal to lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than or equal to the contents of lhs.

*Syntax:* template <typename T, typename Allocator>

*Symbol:* swap(Vector< T, Allocator > &lhs, Vector< T, Allocator > &rhs)

*Template param:* T the type of element in the Vector

rhs the second Vector

This section describes the [ara::core::Map](#page-133-4) type that represents a container which

<span id="page-133-4"></span>5

134 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename T, typename Allocator>

Allocator > &rhs);

*Parameters (in):* lhs the first Vector

*Kind:* function

the allocator to use for any memory allocations

4 *Syntax:* template <typename K, typename V, typename C = std::less<K>, typename

> typename K the type of keys in the map typename V the type of values in the map typename C = std::less<K> the comparator for key equality tests

Allocator = <implementation-defined>> class ara::core::Map final {...};

typename Allocator = *<implementation-defined>*

*Symbol:* swap(Map< K, V, C, Allocator > &lhs, Map< K, V, C, Allocator > &rhs)

Allocator > &rhs); *Parameters (in):* lhs the first Map

*Syntax:* template <typename K, typename V, typename C, typename Allocator>

rhs the second Map

This section describes the class template [ara::core::Optional](#page-135-4) that provides access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 item std::optional, the im-

The class template [ara::core::Optional](#page-135-4) manages optional values, i.e. values that may or may not be present. The existence can be evaluated during both compile-time

**Note:** Mandatory record elements are declared directly with the corresponding [Im-](#page-192-2)

135 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[plementationDataType](#page-192-2) without using [ara::core::Optional](#page-135-4).

void ara::core::swap [\(Map<](#page-133-4) K, V, C, Allocator > &lhs, [Map<](#page-133-4) K, V, C,

*Header file:* #include "ara/core/map.h" *Description:* An ordered associative array.

<span id="page-134-1"></span>**[SWS\_CORE\_01496]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/map.h"

*Description:* Exchange the state of lhs with that of rhs.

plied source material is [\[9,](#page-9-10) the C++17 standard].

*Kind:* function

*Return value:* None

<span id="page-134-0"></span>**8.1.10 Optional data type**

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

and runtime.

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-135-1"></span>**[SWS\_CORE\_01033]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

<span id="page-135-2"></span>**[SWS\_CORE\_01096]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/optional.h"

*Description:* Exchange the state of lhs with that of rhs.

*Kind:* function

*Return value:* None

<span id="page-135-0"></span>**8.1.11 Variant data type**

<span id="page-135-3"></span>**[SWS\_CORE\_01601]**{DRAFT} d

*Scope:* namespace ara::core

*Description:* A type-safe union.

*Header file:* #include "ara/core/variant.h"

*Syntax:* template <typename... Types>

<span id="page-135-5"></span>*Kind:* class *Symbol:* Variant

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

union.

*Header file:* #include "ara/core/optional.h"

*Description:* A container with at most one element.

*Symbol:* swap(Optional< T > &lhs, Optional< T > &rhs)

*Parameters (in):* lhs the first Optional

class ara::core::Optional final {...}; *Template param:* typename T the type of element in the container

void ara::core::swap [\(Optional<](#page-135-4) T > &lhs, [Optional<](#page-135-4) T > &rhs);

rhs the second Optional

This section describes the [ara::core::Variant](#page-135-5) type that represents a type-safe

136 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

class ara::core::Variant final {...}; *Template param:* typename... Types the types that the Variant is able to hold

<span id="page-135-4"></span>*Kind:* class *Symbol:* Optional

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

void ara::core::swap [\(Variant<](#page-135-5) Types... > &lhs, [Variant<](#page-135-5) Types... >

<span id="page-136-2"></span>**[SWS\_CORE\_01696]**{DRAFT} d

*Scope:* namespace ara::core

*Symbol:* swap(Variant< Types... > &lhs, Variant< Types... > &rhs)

*Parameters (in):* lhs the first Variant

*Syntax:* class ara::core::StringView final {...};

rhs the second Variant

This section describes the [ara::core::StringView](#page-136-4) type that constitutes a readonly view over a contiguous sequence of characters, the storage of which is owned by

*Description:* A read-only view over a contiguous sequence of characters whose storage is owned by another

This section describes the [ara::core::String](#page-145-3) type and its complement [ara::-](#page-137-4)

These types are closely modeled on std::string and std::basic\_string respectively from [\[4,](#page-9-5) the C++14 standard], with a number of additions coming from [\[9,](#page-9-10)

As the UTF-8 encoding is used throughout the Adaptive Platform, only the char type

137 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[core::BasicString](#page-137-4) which both represent sequences of characters.

*Syntax:* template <typename... Types>

&rhs);

*Description:* Exchange the state of lhs with that of rhs.

*Header file:* #include "ara/core/variant.h"

*Kind:* function

*Return value:* None

<span id="page-136-0"></span>**8.1.12 StringView data type**

<span id="page-136-3"></span>**[SWS\_CORE\_02001]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/string\_view.h"

<span id="page-136-4"></span>object.

is supported for [ara::core::BasicString](#page-137-4).

*Kind:* class *Symbol:* StringView

<span id="page-136-1"></span>**8.1.13 String data types**

the C++17 standard].

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

another object.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

the allocator to use for any memory allocations

<span id="page-137-0"></span>**[SWS\_CORE\_03000]**{DRAFT} d

*Scope:* namespace ara::core

*Template param:* typename Allocator =

*Description:* BasicString type.

<span id="page-137-1"></span>**[SWS\_CORE\_03012]**{DRAFT} d

*Kind:* type alias *Symbol:* size\_type

*Derived from:* std::size\_t

<span id="page-137-2"></span>**[SWS\_CORE\_03302]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/string.h"

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Symbol:* BasicString(StringView sv) *Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h" *Description:* Constructor from StringView.

*Scope:* [class ara::core::BasicString](#page-137-4) *Syntax:* template <typename T>

<span id="page-137-3"></span>**[SWS\_CORE\_03303]**{DRAFT} d

*Kind:* function

sv);

*Parameters (in):* sv a StringView

*Parameters (in):* t an instance of T

*Syntax:* template <typename Allocator = <implementation-defined>> class ara::core::BasicString final {...};

*Syntax:* using ara::core::BasicString< Allocator >::size\_type = std::size\_t;

*Syntax:* explicit ara::core::BasicString< Allocator >::BasicString [\(StringView](#page-136-4)

*Symbol:* BasicString(const T &t, size\_type pos, size\_type n, const Allocator &alloc=Allocator())

*Template param:* T a type that is implicitly convertible to StringView

5

138 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

ara::core::BasicString< Allocator >::BasicString (const T &t, [size\\_](#page-137-5)

[type](#page-137-5) pos, [size\\_type](#page-137-5) n, const Allocator &alloc=Allocator());

pos offset into t from where to start reading

*Description:* Alias for the type of parameters that indicate a size of a number of values.

<span id="page-137-5"></span><span id="page-137-4"></span>*<implementation-defined>*

*Kind:* class *Symbol:* BasicString

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

*Syntax:* [BasicString&](#page-137-4) ara::core::BasicString< Allocator >::operator= [\(String](#page-136-4)

*Syntax:* [BasicString&](#page-137-4) ara::core::BasicString< Allocator >::operator+= [\(String](#page-136-4)

*Syntax:* [BasicString&](#page-137-4) ara::core::BasicString< Allocator >::append [\(StringView](#page-136-4)

139 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/string.h"

*Symbol:* operator=(StringView sv) *Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Symbol:* operator+=(StringView sv) *Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

<span id="page-138-2"></span>**[SWS\_CORE\_03308]**{DRAFT} d

*Symbol:* append(StringView sv) *Scope:* [class ara::core::BasicString](#page-137-4)

sv);

*Header file:* #include "ara/core/string.h" *Description:* Concatenation from StringView.

*Kind:* function

<span id="page-138-1"></span>**[SWS\_CORE\_03307]**{DRAFT} d

*Kind:* function

<span id="page-138-0"></span>**[SWS\_CORE\_03304]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Description:* Constructor from implicit StringView.

[View](#page-136-4) sv);

*Description:* Assignment operator from StringView.

[View](#page-136-4) sv);

*Description:* Concatenation operator from StringView.

*Return value:* BasicString & \*this

*Parameters (in):* sv the StringView

*Parameters (in):* sv the StringView

*Return value:* BasicString & \*this

*Return value:* BasicString & \*this

*Parameters (in):* sv the StringView

alloc the allocator instance to use

n number of chars to read from t + pos

[BasicString&](#page-137-4) ara::core::BasicString< Allocator >::append (const T &t,

[BasicString&](#page-137-4) ara::core::BasicString< Allocator >::assign (const T &t,

pos offset into t from where to start reading

n number of chars to read from t + pos

pos offset into t from where to start reading

n number of chars to read from t + pos

<span id="page-139-2"></span>**[SWS\_CORE\_03309]**{DRAFT} d

*Scope:* [class ara::core::BasicString](#page-137-4) *Syntax:* template <typename T>

*Header file:* #include "ara/core/string.h"

<span id="page-139-0"></span>**[SWS\_CORE\_03305]**{DRAFT} d

*Symbol:* assign(StringView sv) *Scope:* [class ara::core::BasicString](#page-137-4)

sv);

*Header file:* #include "ara/core/string.h" *Description:* Assignment from StringView.

*Scope:* [class ara::core::BasicString](#page-137-4) *Syntax:* template <typename T>

*Header file:* #include "ara/core/string.h"

*Description:* Assignment from implicit StringView.

<span id="page-139-1"></span>**[SWS\_CORE\_03306]**{DRAFT} d

*Kind:* function

*Parameters (in):* sv the StringView

*Return value:* BasicString & \*this

*Symbol:* assign(const T &t, size\_type pos, size\_type n=npos)

*Return value:* BasicString & \*this

[size\\_type](#page-137-5) pos, [size\\_type](#page-137-5) n=npos);

*Template param:* T a type that is implicitly convertible to StringView t an instance of T

140 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

*Symbol:* append(const T &t, size\_type pos, size\_type n=npos)

*Return value:* BasicString & \*this

*Description:* Concatenation from implicit StringView.

[size\\_type](#page-137-5) pos, [size\\_type](#page-137-5) n=npos);

*Template param:* T a type that is implicitly convertible to StringView t an instance of T

*Syntax:* [BasicString&](#page-137-4) ara::core::BasicString< Allocator >::assign [\(StringView](#page-136-4)

*Kind:* function

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-140-0"></span>**[SWS\_CORE\_03310]**{DRAFT} d

*Symbol:* insert(size\_type pos, StringView sv)

pos, [StringView](#page-136-4) sv);

*Return value:* BasicString & \*this

*Return value:* BasicString & \*this

*Symbol:* replace(size\_type pos1, size\_type n1, StringView sv)

*Return value:* BasicString & \*this

*Syntax:* [BasicString&](#page-137-4) ara::core::BasicString< Allocator >::insert [\(size\\_type](#page-137-5)

[BasicString&](#page-137-4) ara::core::BasicString< Allocator >::insert [\(size\\_type](#page-137-5)

pos1, const T &t, [size\\_type](#page-137-5) pos2, [size\\_type](#page-137-5) n=npos);

pos1 index into \*this before which to insert

pos2 index into t from where to start reading

n number of chars to read from t + pos

*Template param:* T a type that is implicitly convertible to StringView

t an instance of T

*Syntax:* [BasicString&](#page-137-4) ara::core::BasicString< Allocator >::replace [\(size\\_type](#page-137-5)

sv the StringView

141 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

pos1 index into \*this where replacement will start n1 index into sv from where to start reading

pos1, [size\\_type](#page-137-5) n1, [StringView](#page-136-4) sv);

*Parameters (in):* pos position in \*this before which to insert sv the StringView

*Symbol:* insert(size\_type pos1, const T &t, size\_type pos2, size\_type n=npos)

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h" *Description:* Insertion of StringView.

*Scope:* [class ara::core::BasicString](#page-137-4) *Syntax:* template <typename T>

*Header file:* #include "ara/core/string.h" *Description:* Insertion of implicit StringView.

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h" *Description:* Replacement with StringView.

<span id="page-140-2"></span>**[SWS\_CORE\_03312]**{DRAFT} d

*Kind:* function

<span id="page-140-1"></span>**[SWS\_CORE\_03311]**{DRAFT} d

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-141-1"></span>**[SWS\_CORE\_03313]**{DRAFT} d

*Scope:* [class ara::core::BasicString](#page-137-4) *Syntax:* template <typename T>

*Header file:* #include "ara/core/string.h"

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

<span id="page-141-0"></span>**[SWS\_CORE\_03301]**{DRAFT} d

*Symbol:* operator StringView() *Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h" *Description:* Implicit conversion to StringView.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-141-2"></span>**[SWS\_CORE\_03314]**{DRAFT} d

*Kind:* function

*Description:* Replacement with implicit StringView.

*Return value:* BasicString & \*this

*Symbol:* replace(const\_iterator i1, const\_iterator i2, StringView sv)

*Return value:* BasicString & \*this

*Description:* Replacement of iterator range with StringView.

noexcept;

*Return value:* StringView a StringView

*Symbol:* replace(size\_type pos1, size\_type n1, const T &t, size\_type pos2, size\_type n2=npos)

*Template param:* T a type that is implicitly convertible to StringView

t an instance of T

*Syntax:* [BasicString&](#page-137-4) ara::core::BasicString< Allocator >::replace (const\_ iterator i1, const\_iterator i2, [StringView](#page-136-4) sv);

sv the StringView

*Syntax:* ara::core::BasicString< Allocator >::operator StringView () const

142 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[BasicString&](#page-137-4) ara::core::BasicString< Allocator >::replace [\(size\\_type](#page-137-5) pos1, [size\\_type](#page-137-5) n1, const T &t, [size\\_type](#page-137-5) pos2, [size\\_type](#page-137-5) n2=npos);

pos1 index into \*this before where replacement will start n1 number of chars to replace from \*this + pos1

i1 iterator pointing into \*this to where replacement will start i2 iterator pointing into \*this to where replacement will end

pos2 index into t from where to start reading

n2 number of chars to read from t + pos2

*Kind:* function

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-142-0"></span>**[SWS\_CORE\_03315]**{DRAFT} d

*Symbol:* find(StringView sv, size\_type pos=0)

*Syntax:* [size\\_type](#page-137-5) ara::core::BasicString< Allocator >::find [\(StringView](#page-136-4) sv,

*Return value:* size\_type index of the first character of the found substring, or

*Syntax:* [size\\_type](#page-137-5) ara::core::BasicString< Allocator >::rfind [\(StringView](#page-136-4) sv,

*Return value:* size\_type index of the first character of the found substring, or

*Syntax:* [size\\_type](#page-137-5) ara::core::BasicString< Allocator >::find\_first\_of [\(String](#page-136-4) [View](#page-136-4) sv, [size\\_type](#page-137-5) pos=0) const noexcept;

*Return value:* size\_type index of the found character, or npos if no such

143 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Find the first character equal to one of the characters in the given StringView.

[size\\_type](#page-137-5) pos=npos) const noexcept;

pos index into \*this from where to start searching

pos index into \*this from where to start searching

pos index into \*this from where to start searching

character is found

npos if no such substring is found

npos if no such substring is found

[size\\_type](#page-137-5) pos=0) const noexcept;

*Parameters (in):* sv the StringView

*Description:* Find the first substring equal to the given StringView.

*Parameters (in):* sv the StringView

*Description:* Find the last substring equal to the given StringView.

*Symbol:* find\_first\_of(StringView sv, size\_type pos=0)

*Parameters (in):* sv the StringView

*Symbol:* rfind(StringView sv, size\_type pos=npos)

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-142-1"></span>**[SWS\_CORE\_03316]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-142-2"></span>**[SWS\_CORE\_03317]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-143-0"></span>**[SWS\_CORE\_03318]**{DRAFT} d

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h"

*Symbol:* find\_last\_of(StringView sv, size\_type pos=npos)

*Symbol:* find\_first\_not\_of(StringView sv, size\_type pos=0)

*Parameters (in):* sv the StringView

*Symbol:* find\_last\_not\_of(StringView sv, size\_type pos=npos)

*Parameters (in):* sv the StringView

*Parameters (in):* sv the StringView

*Syntax:* [size\\_type](#page-137-5) ara::core::BasicString< Allocator >::find\_last\_of [\(String](#page-136-4) [View](#page-136-4) sv, [size\\_type](#page-137-5) pos=npos) const noexcept;

*Return value:* size\_type index of the found character, or npos if no such

*Syntax:* [size\\_type](#page-137-5) ara::core::BasicString< Allocator >::find\_first\_not\_of [\(](#page-136-4) [StringView](#page-136-4) sv, [size\\_type](#page-137-5) pos=0) const noexcept;

*Return value:* size\_type index of the found character, or npos if no such

*Syntax:* [size\\_type](#page-137-5) ara::core::BasicString< Allocator >::find\_last\_not\_of [\(](#page-136-4) [StringView](#page-136-4) sv, [size\\_type](#page-137-5) pos=npos) const noexcept;

*Return value:* size\_type index of the found character, or npos if no such

144 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Find the last character that is not one of the characters in the given StringView.

*Description:* Find the first character that is not one of the characters in the given StringView.

*Description:* Find the last character equal to one of the characters in the given StringView.

pos index into \*this from where to start searching

pos index into \*this from where to start searching

pos index into \*this from where to start searching

character is found

character is found

character is found

*Kind:* function

*Exception Safety:* noexcept

<span id="page-143-1"></span>**[SWS\_CORE\_03319]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-143-2"></span>**[SWS\_CORE\_03320]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-144-0"></span>**[SWS\_CORE\_03321]**{DRAFT} d

*Symbol:* compare(StringView sv) *Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h" *Description:* Compare with a StringView.

*Scope:* [class ara::core::BasicString](#page-137-4)

*Header file:* #include "ara/core/string.h" *Description:* Compare with a StringView.

*Scope:* [class ara::core::BasicString](#page-137-4) *Syntax:* template <typename T>

*Header file:* #include "ara/core/string.h"

*Description:* Compare with an implicit StringView.

<span id="page-144-2"></span>**[SWS\_CORE\_03323]**{DRAFT} d

*Kind:* function

noexcept;

*Parameters (in):* sv the StringView

*Symbol:* compare(size\_type pos1, size\_type n1, StringView sv)

*Syntax:* int ara::core::BasicString< Allocator >::compare [\(StringView](#page-136-4) sv) const

*Return value:* int as per description of std::string::compare

*Syntax:* int ara::core::BasicString< Allocator >::compare [\(size\\_type](#page-137-5) pos1,

sv the StringView *Return value:* int as per description of std::string::compare

*Symbol:* compare(size\_type pos1, size\_type n1, const T &t, size\_type pos2, size\_type n2=npos)

t an instance of T

145 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* int as per description of std::string::compare

pos1 index into \*this from where to start comparing n1 number of chars at \*this + pos1 to compare

int ara::core::BasicString< Allocator >::compare [\(size\\_type](#page-137-5) pos1, [size\\_type](#page-137-5) n1, const T &t, [size\\_type](#page-137-5) pos2, [size\\_type](#page-137-5) n2=npos) const; pos1 index into \*this from where to start comparing n1 number of chars at \*this + pos1 to compare

pos2 index into t from where to start reading

n2 number of chars to read from t + pos2

[size\\_type](#page-137-5) n1, [StringView](#page-136-4) sv) const;

*Kind:* function

*Exception Safety:* noexcept

<span id="page-144-1"></span>**[SWS\_CORE\_03322]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-145-2"></span>**[SWS\_CORE\_03296]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/string.h"

<span id="page-145-1"></span>**[SWS\_CORE\_03001]**{DRAFT} d

*Scope:* namespace ara::core *Derived from:* BasicString<>

*Header file:* #include "ara/core/string.h"

tion 22.7), but has been adapted in several ways:

size\_type, following the P1872R0 proposal.

the proposed resolution of LWG issue 3103.

the proposed resolution of LWG issue 3255.

proposed resolution of LWG issue 3212.

<span id="page-145-3"></span>*Kind:* type alias *Symbol:* String

*Description:* String type.

*Syntax:* template <typename Allocator>

*Description:* Exchange the state of lhs with that of rhs.

Allocator > &rhs);

*Syntax:* using ara::core::String = BasicString<>;

*Parameters (in):* lhs the first BasicString

*Symbol:* swap(BasicString< Allocator > &lhs, BasicString< Allocator > &rhs)

*Template param:* Allocator the allocator to use for any memory allocations

rhs the second BasicString

This section describes the [ara::core::Span](#page-146-4) type that constitutes a view over a contiguous sequence of objects, the storage of which is owned by another object.

This specification is based on the draft standard of std::span in revision N4835 (sec-

• The type alias Span::index\_type has been renamed into Span::-

• Some compile-time checks are now being imposed on implementations, following

• All symbols from section 22.7.3.8 (span.tuple) have been omitted, following the

• The std::array-based constructors have been made more flexible, following

• Constructors have been added that take a [ara::core::Array](#page-115-5), with semantics

that are the same as those of the constructors that take a std::array.

146 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

void ara::core::swap [\(BasicString<](#page-137-4) Allocator > &lhs, [BasicString<](#page-137-4)

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-145-0"></span>**8.1.14 Span data type**

• A number of non-member MakeSpan factory function overloads have been

*Syntax:* constexpr std::size\_t ara::core::dynamic\_extent = std::numeric\_

*Syntax:* template <typename T, std::size\_t Extent = dynamic\_extent>

class ara::core::Span {...}; *Template param:* typename T the type of elements in the Span

*Syntax:* using ara::core::Span< T, Extent >::element\_type = T;

5

147 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The constant is always set to std::numeric\_limits<std::size\_t>::max().

<span id="page-146-4"></span>std::size\_t Extent = dynamic\_extent the extent to use for this Span

<span id="page-146-5"></span>The type T is required to be a complete object type that is not an abstract class type.

limits<std::size\_t>::max();

*Description:* A constant for creating Spans with dynamic sizes.

added.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-146-1"></span>**[SWS\_CORE\_01901]**{DRAFT} d

*Kind:* variable *Symbol:* dynamic\_extent *Scope:* namespace ara::core

*Type:* std::size\_t

<span id="page-146-0"></span>**[SWS\_CORE\_01900]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Header file:* #include "ara/core/span.h"

*Description:* Alias for the type of elements in this Span.

<span id="page-146-2"></span>**[SWS\_CORE\_01911]**{DRAFT} d

<span id="page-146-3"></span>**[SWS\_CORE\_01912]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Kind:* type alias *Symbol:* value\_type

*Kind:* type alias *Symbol:* element\_type *Scope:* [class ara::core::Span](#page-146-4)

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Description:* A view over a contiguous sequence of objects.

*Kind:* class *Symbol:* Span

*Header file:* #include "ara/core/span.h"

4

*Syntax:* using ara::core::Span< T, Extent >::value\_type = typename std::remove\_

*Syntax:* using ara::core::Span< T, Extent >::size\_type = std::size\_t;

*Syntax:* using ara::core::Span< T, Extent >::difference\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Span.

*Syntax:* using ara::core::Span< T, Extent >::pointer = element\_type\*;

148 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Alias for the type of parameters that indicate a size or a number of values.

*Derived from:* typename std::remove\_cv<element\_type>::type

*Description:* Alias for the type of values in this Span.

*Header file:* #include "ara/core/span.h"

<span id="page-147-2"></span>**[SWS\_CORE\_01921]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* type alias *Symbol:* size\_type

*Derived from:* std::size\_t

<span id="page-147-0"></span>**[SWS\_CORE\_01914]**{DRAFT} d

*Kind:* type alias *Symbol:* difference\_type *Scope:* [class ara::core::Span](#page-146-4)

*Derived from:* std::ptrdiff\_t

<span id="page-147-1"></span>**[SWS\_CORE\_01915]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4) *Derived from:* element\_type\*

*Header file:* #include "ara/core/span.h"

*Description:* Alias type for a pointer to an element.

<span id="page-147-3"></span>*Kind:* type alias *Symbol:* pointer

*Header file:* #include "ara/core/span.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-147-4"></span>cv<element\_type>::type;

<span id="page-148-2"></span>**[SWS\_CORE\_01922]**{DRAFT} d

<span id="page-148-4"></span>type\*;

*Description:* Alias type for a pointer to a constant element.

*Header file:* #include "ara/core/span.h"

<span id="page-148-0"></span>**[SWS\_CORE\_01916]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4) *Derived from:* element\_type&

<span id="page-148-3"></span>**[SWS\_CORE\_01923]**{DRAFT} d

*Kind:* type alias *Symbol:* const\_reference *Scope:* [class ara::core::Span](#page-146-4) *Derived from:* const element\_type&

*Header file:* #include "ara/core/span.h"

*Description:* Alias type for a reference to an element.

<span id="page-148-5"></span>type&;

*Description:* Alias type for a reference to a constant element.

*Syntax:* using ara::core::Span< T, Extent >::iterator = <implementation-defined>;

*Header file:* #include "ara/core/span.h"

<span id="page-148-1"></span>**[SWS\_CORE\_01917]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4) *Derived from: <implementation-defined>*

*Header file:* #include "ara/core/span.h"

*Kind:* type alias *Symbol:* iterator

*Kind:* type alias *Symbol:* reference

*Syntax:* using ara::core::Span< T, Extent >::const\_pointer = const element\_

*Syntax:* using ara::core::Span< T, Extent >::reference = element\_type&;

*Syntax:* using ara::core::Span< T, Extent >::const\_reference = const element\_

5

149 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* type alias *Symbol:* const\_pointer *Scope:* [class ara::core::Span](#page-146-4) *Derived from:* const element\_type\*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

*Syntax:* using ara::core::Span< T, Extent >::reverse\_iterator = std::reverse\_

*Syntax:* using ara::core::Span< T, Extent >::const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

150 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* The type of an iterator to elements.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-149-0"></span>**[SWS\_CORE\_01918]**{DRAFT} d

*Header file:* #include "ara/core/span.h"

*Derived from:* std::reverse\_iterator<iterator>

*Header file:* #include "ara/core/span.h"

<span id="page-149-2"></span>**[SWS\_CORE\_01920]**{DRAFT} d

*Symbol:* const\_reverse\_iterator *Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Derived from:* std::reverse\_iterator<const\_iterator>

*Description:* The type of a const\_reverse\_iterator to elements.

*Kind:* type alias

<span id="page-149-1"></span>**[SWS\_CORE\_01919]**{DRAFT} d

*Kind:* type alias *Symbol:* reverse\_iterator *Scope:* [class ara::core::Span](#page-146-4)

*Description:* The type of a const\_iterator to elements.

ConstexprIterator.

<span id="page-149-5"></span><span id="page-149-4"></span>iterator<iterator>;

*Description:* The type of a reverse\_iterator to elements.

*Kind:* type alias *Symbol:* const\_iterator *Scope:* [class ara::core::Span](#page-146-4) *Derived from: <implementation-defined>*

<span id="page-149-3"></span>ConstexprIterator.

*Syntax:* using ara::core::Span< T, Extent >::const\_iterator = <implementation-defined>;

<span id="page-150-0"></span>**[SWS\_CORE\_01931]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

Extent;

*Description:* A constant reflecting the configured Extent of this Span.

Extent == 0) is true.

*Syntax:* static constexpr size\_type ara::core::Span< T, Extent >::extent =

*Syntax:* constexpr ara::core::Span< T, Extent >::Span () noexcept;

*Syntax:* constexpr ara::core::Span< T, Extent >::Span [\(pointer](#page-147-3) ptr, [size\\_type](#page-147-4)

*Syntax:* constexpr ara::core::Span< T, Extent >::Span [\(pointer](#page-147-3) firstElem,

5

151 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

count the number of elements to take from ptr

[ptr, ptr + count) shall be a valid range. If extent is not equal to dynamic\_extent, then count shall

This constructor shall not participate in overload resolution unless (Extent == dynamic\_extent ||

*Kind:* variable *Symbol:* extent

*Type:* size\_type

<span id="page-150-1"></span>**[SWS\_CORE\_01941]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h" *Description:* Default constructor.

*Symbol:* Span(pointer ptr, size\_type count)

count);

*Parameters (in):* ptr the pointer

*Description:* Construct a new Span from the given pointer and size.

[pointer](#page-147-3) lastElem);

be equal to Extent.

*Symbol:* Span(pointer firstElem, pointer lastElem)

*Kind:* function *Symbol:* Span()

*Exception Safety:* noexcept

<span id="page-150-2"></span>**[SWS\_CORE\_01942]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

<span id="page-150-3"></span>**[SWS\_CORE\_01943]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

lastElem pointer to past the last element

[firstElem, lastElem) shall be a valid range. If extent is not equal to dynamic\_extent, then (last

constexpr ara::core::Span< T, Extent >::Span (element\_type(&arr)[N])

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible

constexpr ara::core::Span< T, Extent >::Span (std::array< U, N > &arr)

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(std::data(arr))>(\*)[] is convertible to

*Parameters (in):* firstElem pointer to the first element

*Description:* Construct a new Span from the open range between [firstElem, lastElem).

Elem - firstElem) shall be equal to extent.

*Template param:* N the size of the raw array

*Parameters (in):* arr the raw array

*Description:* Construct a new Span from the given raw array.

*Syntax:* template <typename U, std::size\_t N>

*Description:* Construct a new Span from the given std::array.

*Parameters (in):* arr the std::array

*Template param:* U the type of elements within the std::array

N the size of the std::array

152 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

noexcept;

to T(\*)[].

*Header file:* #include "ara/core/span.h"

*Symbol:* Span(element\_type(&arr)[N]) *Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Syntax:* template <std::size\_t N>

noexcept;

<span id="page-151-0"></span>**[SWS\_CORE\_01944]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-151-1"></span>**[SWS\_CORE\_01953]**{DRAFT} d

*Symbol:* Span(std::array< U, N > &arr)

*Header file:* #include "ara/core/span.h"

T(\*)[].

*Scope:* [class ara::core::Span](#page-146-4)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

constexpr ara::core::Span< T, Extent >::Span (const std::array< U, N >

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(std::data(arr))>(\*)[] is convertible to

constexpr ara::core::Span< T, Extent >::Span [\(Array<](#page-115-5) U, N > &arr)

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible

constexpr ara::core::Span< T, Extent >::Span (const [Array<](#page-115-5) U, N >

<span id="page-152-2"></span>**[SWS\_CORE\_01954]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

T(\*)[].

*Symbol:* Span(const std::array< U, N > &arr)

*Syntax:* template <typename U, std::size\_t N>

&arr) noexcept;

*Parameters (in):* arr the std::array

*Description:* Construct a new Span from the given const std::array.

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* arr the array

noexcept;

*Description:* Construct a new Span from the given Array.

to T(\*)[].

*Symbol:* Span(const Array< U, N > &arr)

*Syntax:* template <typename U, std::size\_t N>

&arr) noexcept;

*Parameters (in):* arr the array

*Template param:* U the type of elements within the std::array

*Template param:* U the type of elements within the Array

*Template param:* U the type of elements within the Array

N the size of the Array

5

153 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

N the size of the Array

N the size of the std::array

*Kind:* function

*Exception Safety:* noexcept

<span id="page-152-0"></span>**[SWS\_CORE\_01945]**{DRAFT} d

*Symbol:* Span(Array< U, N > &arr) *Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-152-1"></span>**[SWS\_CORE\_01946]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible

constexpr ara::core::Span< T, Extent >::Span (Container &cont);

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. This constructor shall not participate in overload resolution unless: extent == dynamic\_extent is true, Container is not a specialization of Span, Container is not a specialization of Array, Container is not a specialization of std::array, std::is\_array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_pointer\_

constexpr ara::core::Span< T, Extent >::Span (const Container &cont);

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. This constructor shall not participate in overload resolution unless: extent == dynamic\_extent is true, Container is not a specialization of Span, Container is not a specialization of Array, Container is not a specialization of std::array, std::is\_array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_

pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible to T(\*)[].

154 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

t<decltype(ara::core::data(cont))>(\*)[] is convertible to T(\*)[].

*Exception Safety:* noexcept

<span id="page-153-0"></span>**[SWS\_CORE\_01947]**{DRAFT} d

*Symbol:* Span(Container &cont) *Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-153-1"></span>**[SWS\_CORE\_01948]**{DRAFT} d

*Symbol:* Span(const Container &cont) *Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Syntax:* template <typename Container>

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Construct a new Span from the given const container.

*Kind:* function

*Header file:* #include "ara/core/span.h"

*Description:* Construct a new Span from the given const Array.

to T(\*)[].

*Syntax:* template <typename Container>

*Description:* Construct a new Span from the given container.

*Template param:* Container the type of container *Parameters (in):* cont the container

<span id="page-154-0"></span>**[SWS\_CORE\_01949]**{DRAFT} d

*Symbol:* Span(const Span &other) *Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Symbol:* Span(const Span< U, N > &s)

*Header file:* #include "ara/core/span.h" *Description:* Converting constructor.

*Scope:* [class ara::core::Span](#page-146-4)

noexcept=default; *Parameters (in):* other the other instance

*Description:* Copy construct a new Span from another instance.

*Syntax:* template <typename U, std::size\_t N>

noexcept;

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (const Span &other)

*Template param:* U the type of elements within the other Span

dynamic\_extent-Span<> from a static extent-one.

Extent == N is true, U(\*)[] is convertible to T(\*)[]

*Syntax:* ara::core::Span< T, Extent >::~Span () noexcept=default;

155 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* s the other Span instance

N the Extent of the other Span

constexpr ara::core::Span< T, Extent >::Span (const Span< U, N > &s)

This ctor allows construction of a cv-qualified Span from a normal Span, and also of a

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent ||

*Kind:* function

*Exception Safety:* noexcept

<span id="page-154-1"></span>**[SWS\_CORE\_01950]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-154-2"></span>**[SWS\_CORE\_01951]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* ~Span()

*Exception Safety:* noexcept

*Description:* Destructor.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-155-0"></span>**[SWS\_CORE\_01952]**{DRAFT} d

*Symbol:* operator=(const Span &other)

*Header file:* #include "ara/core/span.h" *Description:* Copy assignment operator.

*Syntax:* constexpr [Span&](#page-146-4) ara::core::Span< T, Extent >::operator= (const [Span](#page-146-4)

constexpr [Span](#page-146-4)[<element\\_type,](#page-146-5) Count> ara::core::Span< T, Extent

the subspan

&other) noexcept=default; *Parameters (in):* other the other instance

*Return value:* Span & \*this

*Scope:* [class ara::core::Span](#page-146-4)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-155-1"></span>**[SWS\_CORE\_01961]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

<span id="page-155-2"></span>**[SWS\_CORE\_01962]**{DRAFT} d

*Symbol:* first(size\_type count) *Scope:* [class ara::core::Span](#page-146-4)

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Syntax:* template <std::size\_t Count>

>::first () const;

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the first elements of this Span.

*Description:* Return a subspan containing only the first elements of this Span.

*Template param:* Count the number of elements to take over

The implementation shall ensure that (Count <= Extent) is true. The behavior of this function is undefined if (Count > size()).

*Syntax:* constexpr [Span](#page-146-4)[<element\\_type,](#page-146-5) dynamic\_extent> ara::core::Span< T, Extent >::first [\(size\\_type](#page-147-4) count) const; *Parameters (in):* count the number of elements to take over

The behavior of this function is undefined if (count > size()).

156 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* first()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

constexpr [Span](#page-146-4)[<element\\_type,](#page-146-5) Count> ara::core::Span< T, Extent >::last

the subspan

constexpr auto ara::core::Span< T, Extent >::subspan () const -> Span<

Count the number of elements to take over

<span id="page-156-0"></span>**[SWS\_CORE\_01963]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

<span id="page-156-1"></span>**[SWS\_CORE\_01964]**{DRAFT} d

*Symbol:* last(size\_type count) *Scope:* [class ara::core::Span](#page-146-4)

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h"

<span id="page-156-2"></span>**[SWS\_CORE\_01965]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* subspan()

*Kind:* function

*Syntax:* template <std::size\_t Count>

() const;

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the last elements of this Span.

*Description:* Return a subspan containing only the last elements of this Span.

element\_type, <see below> >;

*Return value:* Span< element\_type, *<see below>* > the subspan

*Template param:* Count the number of elements to take over

The implementation shall ensure that (Count <= Extent) is true. The behavior of this function is undefined if (Count > size()).

*Syntax:* constexpr [Span](#page-146-4)[<element\\_type,](#page-146-5) dynamic\_extent> ara::core::Span< T, Extent >::last [\(size\\_type](#page-147-4) count) const; *Parameters (in):* count the number of elements to take over

The behavior of this function is undefined if (count > size()).

*Syntax:* template <std::size\_t Offset, std::size\_t Count = dynamic\_extent>

5

157 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* Offset offset into this Span from which to start

*Kind:* function *Symbol:* last()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

Count != dynamic\_extent ? Count : (Extent != dynamic\_extent ? Extent - Offset : dynamic\_

The behavior of this function is undefined unless (Offset <= size() && (Count == dynamic\_

Extent >::subspan [\(size\\_type](#page-147-4) offset, [size\\_type](#page-147-4) count=dynamic\_extent)

the subspan

The behavior of this function is undefined unless (offset <= size() && (count == dynamic\_extent

count the number of elements to take over

The implementation shall ensure that (Offset <= Extent && (Count == dynamic\_extent || Count

The second template argument of the returned Span type is:

*Syntax:* constexpr [Span](#page-146-4)[<element\\_type,](#page-146-5) dynamic\_extent> ara::core::Span< T,

*Parameters (in):* offset offset into this Span from which to start

*Syntax:* constexpr [size\\_type](#page-147-4) ara::core::Span< T, Extent >::size () const

*Return value:* size\_type the number of elements contained in this Span

5

158 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a subspan of this Span.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-157-0"></span>**[SWS\_CORE\_01966]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

const;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-157-1"></span>**[SWS\_CORE\_01967]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h" *Description:* Return the size of this Span.

noexcept;

*Kind:* function *Symbol:* size()

*Exception Safety:* noexcept

<span id="page-157-2"></span>**[SWS\_CORE\_01968]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Kind:* function *Symbol:* size\_bytes()

*Kind:* function

extent)

<= Extent - Offset)) is true.

*Symbol:* subspan(size\_type offset, size\_type count=dynamic\_extent)

|| count <= size() - offset)) is true.

extent || Count <= size() - Offset)) is true.

4 *Syntax:* constexpr [size\\_type](#page-147-4) ara::core::Span< T, Extent >::size\_bytes () const

*Syntax:* constexpr bool ara::core::Span< T, Extent >::empty () const noexcept; *Return value:* bool true if this Span contains 0 elements, false otherwise

*Syntax:* constexpr [reference](#page-148-4) ara::core::Span< T, Extent >::operator[] [\(size\\_](#page-147-4)

*Syntax:* constexpr [reference](#page-148-4) ara::core::Span< T, Extent >::front () const;

The behavior of this function is undefined if empty() is true.

159 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* size\_type the number of bytes covered by this Span

noexcept;

*Description:* Return the size of this Span in bytes.

*Exception Safety:* noexcept

<span id="page-158-1"></span>**[SWS\_CORE\_01969]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Description:* Return whether this Span is empty.

[type](#page-147-4) idx) const;

*Description:* Return a reference to the n-th element of this Span.

*Return value:* reference the reference

*Return value:* reference the reference

*Description:* Return a reference to the first element of this Span.

*Parameters (in):* idx the index into this Span

*Kind:* function *Symbol:* empty()

*Exception Safety:* noexcept

<span id="page-158-2"></span>**[SWS\_CORE\_01970]**{DRAFT} d

*Symbol:* operator[](size\_type idx) *Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

<span id="page-158-0"></span>**[SWS\_CORE\_01959]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* front()

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Header file:* #include "ara/core/span.h"

<span id="page-159-0"></span>**[SWS\_CORE\_01960]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

<span id="page-159-1"></span>**[SWS\_CORE\_01971]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

noexcept;

noexcept;

noexcept;

*Return value:* iterator the iterator

*Return value:* iterator the iterator

*Description:* Return an iterator pointing to the first element of this Span.

*Return value:* pointer the pointer

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

<span id="page-159-2"></span>**[SWS\_CORE\_01972]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

<span id="page-159-3"></span>**[SWS\_CORE\_01973]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Kind:* function *Symbol:* end()

*Exception Safety:* noexcept

*Header file:* #include "ara/core/span.h"

*Syntax:* constexpr [reference](#page-148-4) ara::core::Span< T, Extent >::back () const;

The behavior of this function is undefined if empty() is true.

*Syntax:* constexpr [pointer](#page-147-3) ara::core::Span< T, Extent >::data () const

*Syntax:* constexpr [iterator](#page-148-5) ara::core::Span< T, Extent >::begin () const

*Syntax:* constexpr [iterator](#page-148-5) ara::core::Span< T, Extent >::end () const

5

160 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a pointer to the start of the memory block covered by this Span.

*Return value:* reference the reference

*Description:* Return a reference to the last element of this Span.

*Kind:* function *Symbol:* back()

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

*Syntax:* constexpr [const\\_iterator](#page-149-3) ara::core::Span< T, Extent >::cbegin () const

*Syntax:* constexpr [const\\_iterator](#page-149-3) ara::core::Span< T, Extent >::cend () const

*Syntax:* constexpr [reverse\\_iterator](#page-149-4) ara::core::Span< T, Extent >::rbegin ()

161 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/span.h"

<span id="page-160-0"></span>**[SWS\_CORE\_01974]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

noexcept;

noexcept;

const noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Span.

*Kind:* function *Symbol:* cbegin()

*Exception Safety:* noexcept

<span id="page-160-1"></span>**[SWS\_CORE\_01975]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* cend()

*Exception Safety:* noexcept

<span id="page-160-2"></span>**[SWS\_CORE\_01976]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Description:* Return an iterator pointing past the last element of this Span.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Span.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Span.

<span id="page-161-0"></span>**[SWS\_CORE\_01977]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

() const noexcept;

() const noexcept; *Return value:* const\_reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing past the first element of this Span.

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Span.

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Span.

*Syntax:* constexpr [reverse\\_iterator](#page-149-4) ara::core::Span< T, Extent >::rend () const

*Syntax:* constexpr [const\\_reverse\\_iterator](#page-149-5) ara::core::Span< T, Extent >::crbegin

*Syntax:* constexpr [const\\_reverse\\_iterator](#page-149-5) ara::core::Span< T, Extent >::crend

Some non-member factory functions for [ara::core::Span](#page-146-4) allow to create instances without explicitly mentioning the template parameter type – this type is being deduced

162 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* rend()

*Exception Safety:* noexcept

<span id="page-161-1"></span>**[SWS\_CORE\_01978]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* crbegin()

*Exception Safety:* noexcept

<span id="page-161-2"></span>**[SWS\_CORE\_01979]**{DRAFT} d

*Scope:* [class ara::core::Span](#page-146-4)

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* crend()

*Exception Safety:* noexcept

from the functions' arguments:

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-162-0"></span>**[SWS\_CORE\_01990]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

*Symbol:* MakeSpan(T \*firstElem, T \*lastElem)

<span id="page-162-1"></span>**[SWS\_CORE\_01991]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

<span id="page-162-2"></span>**[SWS\_CORE\_01992]**{DRAFT} d

*Symbol:* MakeSpan(T(&arr)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* function

*Symbol:* MakeSpan(T \*ptr, typename Span< T >::size\_type count)

>::size\_type count); *Template param:* T the type of elements

*Parameters (in):* ptr the pointer

*Return value:* Span< T > the new Span

*Template param:* T the type of elements *Parameters (in):* firstElem pointer to the first element

*Description:* Create a new Span from the open range between [firstElem, lastElem).

*Return value:* Span< T > the new Span

*Syntax:* template <typename T, std::size\_t N>

*Description:* Create a new Span from the given raw array.

*Template param:* T the type of elements

*Parameters (in):* arr the raw array *Return value:* Span< T, N > the new Span

*Description:* Create a new Span from the given pointer and size.

constexpr [Span<](#page-146-4)T> ara::core::MakeSpan (T \*ptr, typename [Span<](#page-146-4) T

count the number of elements to take from ptr

constexpr [Span<](#page-146-4)T> ara::core::MakeSpan (T \*firstElem, T \*lastElem);

constexpr [Span<](#page-146-4)T, N> ara::core::MakeSpan (T(&arr)[N]) noexcept;

N the size of the raw array

163 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

lastElem pointer to past the last element

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

constexpr [Span<](#page-146-4)typename Container::value\_type> ara::core::MakeSpan

the new Span

constexpr [Span<](#page-146-4)typename Container::value\_type const> ara::core::Make

the new Span

<span id="page-163-1"></span>**[SWS\_CORE\_01993]**{DRAFT} d

*Symbol:* MakeSpan(Container &cont) *Scope:* namespace ara::core

*Syntax:* template <typename Container>

*Return value:* Span< typename Container::value\_ type >

*Symbol:* MakeSpan(const Container &cont)

*Syntax:* template <typename Container>

*Return value:* Span< typename Container::value\_ type const >

*Description:* Create a new Span from the given const container.

safe by loosening the aliasing restrictions of the C++ compiler.

*Symbol:* as\_bytes(Span< ElementType, Extent > s)

*Header file:* #include "ara/core/span.h"

<span id="page-163-0"></span>**[SWS\_CORE\_01980]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Description:* Create a new Span from the given container.

*Header file:* #include "ara/core/span.h"

<span id="page-163-2"></span>**[SWS\_CORE\_01994]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

(Container &cont);

*Template param:* Container the type of container *Parameters (in):* cont the container

Span (const Container &cont); *Template param:* Container the type of container *Parameters (in):* cont the container

These non-member functions allow to "convert" a Span<T> into a Span<Byte>, thereby gaining access to the in-memory representation of the object referenced by

Unlike std::byte from [\[9,](#page-9-10) the C++17 standard], it is implementation-defined whether [ara::core::Byte](#page-182-5) can be used for type aliasing without triggering Undefined Behavior. This may also affect [ara::core::as\\_bytes](#page-163-3) and [ara::core::as\\_](#page-164-4) [writable\\_bytes](#page-164-4) in particular. Implementations usually provide a way to make this

<span id="page-163-3"></span>5

164 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

a Span instance.

4

*Description:* Return a read-only Span<Byte> over the object representation of the input Span<T>

[Span](#page-146-4)[<Byte,](#page-182-5) Extent == dynamic\_extent ? dynamic\_extent :

sizeof(ElementType) \* Extent> ara::core::as\_writable\_bytes [\(Span<](#page-146-4)

<span id="page-164-3"></span>The time points of this clock cannot decrease as physical time moves forward and the time

165 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-164-4"></span>a Span<Byte>

[Span<](#page-146-4)const [Byte,](#page-182-5) Extent == dynamic\_extent ? dynamic\_extent :

sizeof(ElementType) \* Extent> ara::core::as\_bytes [\(Span<](#page-146-4) ElementType,

a Span<const Byte>

*Syntax:* template <typename ElementType, std::size\_t Extent>

Extent > s) noexcept; *Parameters (in):* s the input Span<T>

> extent ? dynamic\_extent :sizeof(ElementType) \*Extent >

*Symbol:* as\_writable\_bytes(Span< ElementType, Extent > s)

*Return value:* Span< Byte, Extent==dynamic\_extent

*Header file:* #include "ara/core/span.h"

<span id="page-164-0"></span>**8.1.15 SteadyClock data type**

*Scope:* namespace ara::core

*Header file:* #include "ara/core/steady\_clock.h" *Description:* This clock represents a monotonic clock.

Type) \*Extent >

*Syntax:* template <typename ElementType, std::size\_t Extent>

*Parameters (in):* s the input Span<T>

? dynamic\_extent :sizeof(Element

*Syntax:* class ara::core::SteadyClock final {...};

between ticks of this clock is constant.

ElementType, Extent > s) noexcept;

*Description:* Return a writable Span<Byte> over the object representation of the input Span<T>

*Return value:* Span< const Byte, Extent==dynamic\_

*Header file:* #include "ara/core/span.h"

*Exception Safety:* noexcept

<span id="page-164-1"></span>**[SWS\_CORE\_01981]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-164-2"></span>**[SWS\_CORE\_06401]** d

*Kind:* class *Symbol:* SteadyClock

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-165-1"></span>**[SWS\_CORE\_06412]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-165-3"></span>**[SWS\_CORE\_06414]** d

*Kind:* type alias *Symbol:* time\_point

<span id="page-165-0"></span>**[SWS\_CORE\_06411]** d

*Kind:* type alias *Symbol:* duration

<span id="page-165-2"></span>**[SWS\_CORE\_06413]** d

*Kind:* type alias *Symbol:* period

*Derived from:* std::nano

*Kind:* type alias *Symbol:* rep

*Derived from:* std::int64\_t

*Scope:* [class ara::core::SteadyClock](#page-164-3)

*Scope:* [class ara::core::SteadyClock](#page-164-3)

*Scope:* [class ara::core::SteadyClock](#page-164-3) *Derived from:* std::chrono::duration<rep, period>

*Scope:* [class ara::core::SteadyClock](#page-164-3)

*Header file:* #include "ara/core/steady\_clock.h"

*Derived from:* std::chrono::time\_point<SteadyClock, duration>

*Description:* std::chrono::time\_point<ara::core::SteadyClock>

period>; *Header file:* #include "ara/core/steady\_clock.h" *Description:* std::chrono::duration<rep, period>

*Header file:* #include "ara/core/steady\_clock.h"

*Header file:* #include "ara/core/steady\_clock.h"

*Syntax:* using ara::core::SteadyClock::rep = std::int64\_t;

*Syntax:* using ara::core::SteadyClock::period = std::nano;

*Description:* A std::ratio type representing the tick period of the clock, in seconds .

*Syntax:* using ara::core::SteadyClock::duration = std::chrono::duration<rep,

*Syntax:* using ara::core::SteadyClock::time\_point = std::chrono::time\_

166 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-165-4"></span>point<SteadyClock, duration>;

*Description:* An arithmetic type representing the number of ticks in the clock's duration .

<span id="page-166-1"></span>**[SWS\_CORE\_06431]** d

*Kind:* variable *Symbol:* is\_steady

*Type:* bool

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-166-2"></span>**[SWS\_CORE\_06432]** d

*Kind:* function *Symbol:* now()

*Exception Safety:* noexcept

path to a meta model element.

*Symbol:* InstanceSpecifier *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00140,](#page-22-3) [RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-166-3"></span>**[SWS\_CORE\_08001]** d

<span id="page-166-4"></span>**[SWS\_CORE\_08021]** d

*Kind:* function

*Kind:* class

*Scope:* [class ara::core::SteadyClock](#page-164-3)

*Scope:* [class ara::core::SteadyClock](#page-164-3)

*Header file:* #include "ara/core/steady\_clock.h"

<span id="page-166-0"></span>**8.1.16 InstanceSpecifier data type**

*Header file:* #include "ara/core/steady\_clock.h" *Description:* steady clock flag, always true

*Syntax:* static constexpr bool ara::core::SteadyClock::is\_steady = true;

*Syntax:* static [time\\_point](#page-165-4) ara::core::SteadyClock::now () noexcept;

This section defines the ara::core::InstanceSpecifier type that describes the

*Return value:* time\_point a time\_point

*Description:* Return a time\_point representing the current value of the clock.

*Syntax:* class ara::core::InstanceSpecifier final {...};

<span id="page-166-5"></span>shortname-path wrapper.

*Symbol:* InstanceSpecifier(StringView metaModelIdentifier)

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Description:* class representing an AUTOSAR Instance Specifier, which is basically an AUTOSAR

5

167 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/instance\_specifier.h"

according to the syntax rules given by SWS\_ CORE\_10200 and SWS\_CORE\_10203.

meta-model identifier/short name path.

4 *Syntax:* explicit ara::core::InstanceSpecifier::InstanceSpecifier [\(StringView](#page-136-4)

*Parameters (in):* metaModelIdentifier string representation of a valid InstanceSpecifier,

*Exceptions:* CoreException in case the given metaModelIdentifier is not a valid

*Syntax:* ara::core::InstanceSpecifier::InstanceSpecifier (const Instance

*Syntax:* ara::core::InstanceSpecifier::InstanceSpecifier (InstanceSpecifier

*Syntax:* [InstanceSpecifier&](#page-166-5) ara::core::InstanceSpecifier::operator= (const

168 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[InstanceSpecifier](#page-166-5) &other); *Parameters (in):* other the other instance

metaModelIdentifier);

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* throwing ctor from meta-model string

*Symbol:* InstanceSpecifier(const InstanceSpecifier &other)

Specifier &other); *Parameters (in):* other the other instance

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* InstanceSpecifier(InstanceSpecifier &&other)

&&other) noexcept; *Parameters (in):* other the other instance

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator=(const InstanceSpecifier &other)

*Return value:* InstanceSpecifier & \*this *Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Description:* Copy assignment operator.

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-167-1"></span>**[SWS\_CORE\_08023]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-167-2"></span>**[SWS\_CORE\_08024]** d

*Kind:* function

*Description:* Move constructor.

<span id="page-167-0"></span>**[SWS\_CORE\_08022]** d

*Kind:* function

*Description:* Copy constructor.

<span id="page-168-3"></span>according to the syntax rules given by SWS\_ CORE\_10200 and SWS\_CORE\_10203.

if any of the path elements of metaModelIdentifier is

InstanceSpecifier, or an ErrorCode

missing or contains invalid characters

CoreErrc::kInvalidMetaModelPath if the metaModelIdentifier is not a valid path to a model element

<span id="page-168-2"></span>**[SWS\_CORE\_08025]** d

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-168-0"></span>**[SWS\_CORE\_08029]** d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-168-1"></span>**[SWS\_CORE\_08032]** d

*Kind:* function

*Exception Safety:* noexcept

*Errors:*

*Symbol:* ~InstanceSpecifier()

c*[\(RS\\_AP\\_00134,](#page-22-5) [RS\\_Main\\_00320\)](#page-23-1)*

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* Create(StringView metaModelIdentifier) *Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

Shortname

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* Create a new instance of this class.

c*[\(RS\\_Main\\_00150,](#page-23-2) [RS\\_AP\\_00137,](#page-22-6) [RS\\_AP\\_00136\)](#page-22-7)*

CoreErrc::kInvalidMetaModel

*Kind:* function

*Symbol:* operator=(InstanceSpecifier &&other) *Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Description:* Move assignment operator.

[Specifier](#page-166-5) &&other); *Parameters (in):* other the other instance

*Return value:* InstanceSpecifier & \*this *Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* [InstanceSpecifier&](#page-166-5) ara::core::InstanceSpecifier::operator= [\(Instance](#page-166-5)

*Syntax:* ara::core::InstanceSpecifier::~InstanceSpecifier () noexcept;

*Syntax:* static [Result](#page-61-4)[<InstanceSpecifier>](#page-166-5) ara::core::InstanceSpecifier::Create [\(StringView](#page-136-4) metaModelIdentifier) noexcept; *Parameters (in):* metaModelIdentifier string representation of a valid InstanceSpecifier,

*Return value:* Result< InstanceSpecifier > a Result, containing either a syntactically valid

169 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

exactly the same model element, false otherwise.

exactly the same model element as other, false

exactly the same model element, true otherwise.

<span id="page-169-0"></span>**[SWS\_CORE\_08042]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-169-1"></span>**[SWS\_CORE\_08043]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-169-2"></span>**[SWS\_CORE\_08044]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

*Symbol:* operator==(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator==(StringView other) *Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator!=(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Description:* eq operator to compare with other InstanceSpecifier instance.

&other) const noexcept;

*Description:* uneq operator to compare with other InstanceSpecifier instance.

&other) const noexcept;

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool ara::core::InstanceSpecifier::operator== (const [InstanceSpecifier](#page-166-5)

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case both InstanceSpecifiers are denoting

*Syntax:* bool ara::core::InstanceSpecifier::operator== [\(StringView](#page-136-4) other) const

*Syntax:* bool ara::core::InstanceSpecifier::operator!= (const [InstanceSpecifier](#page-166-5)

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool false in case both InstanceSpecifiers are denoting

170 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

otherwise.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool true in case this InstanceSpecifier is denoting

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

exactly the same model element as other, true

otherwise.

than other, false otherwise.

the constructor.

underlying string is only guaranteed for the lifetime of the underlying string of the StringView passed to

<span id="page-170-1"></span>**[SWS\_CORE\_08045]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-170-2"></span>**[SWS\_CORE\_08046]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-170-0"></span>**[SWS\_CORE\_08041]** d

*Kind:* function *Symbol:* ToString()

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

*Symbol:* operator!=(StringView other) *Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator<(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Header file:* #include "ara/core/instance\_specifier.h"

*Description:* method to return the stringified form of InstanceSpecifier

&other) const noexcept;

collecting identifiers in maps).

*Scope:* [class ara::core::InstanceSpecifier](#page-166-5)

*Syntax:* bool ara::core::InstanceSpecifier::operator!= [\(StringView](#page-136-4) other) const

*Syntax:* bool ara::core::InstanceSpecifier::operator< (const [InstanceSpecifier](#page-166-5)

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case this InstanceSpecifier is lexically lower

*Description:* lower than operator to compare with other InstanceSpecifier for ordering purposes (f.i. when

*Syntax:* [StringView](#page-136-4) ara::core::InstanceSpecifier::ToString () const noexcept; *Return value:* StringView stringified form of InstanceSpecifier. Lifetime of the

171 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* other string representation to compare this one with. *Return value:* bool false in case this InstanceSpecifier is denoting

*Description:* uneq operator to compare with other InstanceSpecifier string representation.

<span id="page-171-2"></span>**[SWS\_CORE\_08081]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

<span id="page-171-3"></span>**[SWS\_CORE\_08082]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-171-1"></span>**[SWS\_CORE\_08101]**{DRAFT} d

*Symbol:* ScaleLinearAndTexttable *Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* class

c*[\(RS\\_Main\\_00320\)](#page-23-1)*

*Scope:* namespace ara::core

*Scope:* namespace ara::core

*Symbol:* operator==(StringView lhs, const InstanceSpecifier &rhs)

*Description:* Non-member function operator== to allow StringView on lhs.

*Symbol:* operator!=(StringView lhs, const InstanceSpecifier &rhs)

*Description:* Non-member function operator!= to allow StringView on lhs.

underlying type of the enumerator with which it was defined.

*Template param:* typename T the type of the enum

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

&rhs) noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

<span id="page-171-0"></span>**8.1.17 ScaleLinearAndTexttable data type**

&rhs) noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* bool ara::core::operator== [\(StringView](#page-136-4) lhs, const [InstanceSpecifier](#page-166-5)

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation equals lhs

*Syntax:* bool ara::core::operator!= [\(StringView](#page-136-4) lhs, const [InstanceSpecifier](#page-166-5)

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation not equals lhs

This section defines the ara::core::ScaleLinearAndTexttable type that represents a type that can hold the values of an enumerator and also the values of the

class ara::core::ScaleLinearAndTexttable final {...};

<span id="page-171-4"></span>5

172 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* lhs stringified form of a InstanceSpecifier

*Parameters (in):* lhs stringified form of a InstanceSpecifier

4

<span id="page-172-3"></span>same as that of a regular enum type in C++17. The type T is required to be an enum type.

*Syntax:* using ara::core::ScaleLinearAndTexttable< T >::UnderlyingType = typename std::underlying\_type<T>::type;

*Syntax:* constexpr ara::core::ScaleLinearAndTexttable< T >::ScaleLinearAnd

*Syntax:* constexpr ara::core::ScaleLinearAndTexttable< T >::ScaleLinearAnd

173 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

As with built-in enum types, this constructor leaves the value in an indeterminate state.

Texttable (const ScaleLinearAndTexttable &other) noexcept=default;

Texttable () noexcept=default;

*Symbol:* ScaleLinearAndTexttable(const ScaleLinearAndTexttable &other)

*Parameters (in):* other the other instance

The definitions of this class have been carefully set up so that the behavior of this class is the

*Description:* A wrapper type extending the capabilities of an enum.

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4) *Derived from:* typename std::underlying\_type<T>::type

*Description:* The enum's underlying type.

*Symbol:* ScaleLinearAndTexttable()

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

<span id="page-172-1"></span>**[SWS\_CORE\_08121]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Default constructor.

<span id="page-172-2"></span>**[SWS\_CORE\_08123]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Copy constructor.

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-172-0"></span>**[SWS\_CORE\_08111]**{DRAFT} d

*Kind:* type alias *Symbol:* UnderlyingType

<span id="page-173-0"></span>**[SWS\_CORE\_08124]**{DRAFT} d

*Symbol:* ScaleLinearAndTexttable(ScaleLinearAndTexttable &&other)

*Parameters (in):* other the other instance

*Syntax:* constexpr ara::core::ScaleLinearAndTexttable< T >::ScaleLinearAnd

*Syntax:* constexpr ara::core::ScaleLinearAndTexttable< T >::ScaleLinearAnd

*Syntax:* explicit constexpr ara::core::ScaleLinearAndTexttable< T >::Scale

*Syntax:* constexpr [ScaleLinearAndTexttable&](#page-171-4) ara::core::ScaleLinearAndTexttable< T >::operator= (const [ScaleLinearAndTexttable](#page-171-4) &other)

5

174 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* v a value from the enum's underlying type

LinearAndTexttable (const [UnderlyingType](#page-172-3) &v) noexcept;

Texttable (const T &v) noexcept; *Parameters (in):* v a value from the enum

Texttable (ScaleLinearAndTexttable &&other) noexcept=default;

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Symbol:* ScaleLinearAndTexttable(const T &v) *Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h" *Description:* Create an instance from a value of the enum.

*Symbol:* ScaleLinearAndTexttable(const UnderlyingType &v)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Symbol:* operator=(const ScaleLinearAndTexttable &other)

noexcept=default;

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Description:* Create an instance from a value of the enum's underlying type.

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Description:* Move constructor.

<span id="page-173-2"></span>**[SWS\_CORE\_08127]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-173-3"></span>**[SWS\_CORE\_08128]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-173-1"></span>**[SWS\_CORE\_08125]**{DRAFT} d

*Kind:* function

4

*Syntax:* constexpr [ScaleLinearAndTexttable&](#page-171-4) ara::core::ScaleLinearAndTexttable<

*Syntax:* constexpr [ScaleLinearAndTexttable&](#page-171-4) ara::core::ScaleLinearAndTexttable<

*Syntax:* ara::core::ScaleLinearAndTexttable< T >::~ScaleLinearAndTexttable ()

175 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

T >::operator= (const T &v) noexcept;

T >::operator= [\(ScaleLinearAndTexttable](#page-171-4) &&other) noexcept=default;

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

*Return value:* ScaleLinearAndTexttable & \*this

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Symbol:* operator=(ScaleLinearAndTexttable &&other) *Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Return value:* ScaleLinearAndTexttable & \*this

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Return value:* ScaleLinearAndTexttable & \*this

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h" *Description:* Assign the given enum value to this instance.

*Parameters (in):* v the enum value

*Exception Safety:* noexcept

<span id="page-174-1"></span>**[SWS\_CORE\_08126]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-174-2"></span>**[SWS\_CORE\_08129]**{DRAFT} d

*Symbol:* operator=(const T &v)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-174-0"></span>**[SWS\_CORE\_08122]**{DRAFT} d

*Symbol:* ~ScaleLinearAndTexttable()

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

noexcept=default;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

*Description:* Move assignment operator.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Description:* Copy assignment operator.

<span id="page-175-0"></span>**[SWS\_CORE\_08141]**{DRAFT} d

*Symbol:* operator UnderlyingType()

*Scope:* [class ara::core::ScaleLinearAndTexttable](#page-171-4)

*Return value:* UnderlyingType the value

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h" *Description:* Conversion operator to the enum's underlying type.

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Syntax:* explicit constexpr ara::core::ScaleLinearAndTexttable< T >::operator

*Symbol:* operator==(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is equal to the numerical value of rhs.

*Symbol:* operator==(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

> &lhs, const T &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is equal to the numerical value of rhs.

*Return value:* bool true if lhs is equal to rhs, false otherwise

176 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if lhs is equal to rhs, false otherwise

constexpr bool ara::core::operator== (const [ScaleLinearAndTexttable<](#page-171-4) T

constexpr bool ara::core::operator== (const [ScaleLinearAndTexttable<](#page-171-4) T

rhs the right-hand side of the comparison

> &lhs, const [ScaleLinearAndTexttable<](#page-171-4) T > &rhs) noexcept;

rhs the right-hand side of the comparison

UnderlyingType () const noexcept;

*Kind:* function

*Exception Safety:* noexcept

<span id="page-175-1"></span>**[SWS\_CORE\_08180]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

&rhs)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-175-2"></span>**[SWS\_CORE\_08181]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

constexpr bool ara::core::operator== (const T &lhs, const [ScaleLinear](#page-171-4)

constexpr bool ara::core::operator!= (const [ScaleLinearAndTexttable<](#page-171-4) T

constexpr bool ara::core::operator!= (const [ScaleLinearAndTexttable<](#page-171-4) T

rhs the right-hand side of the comparison

> &lhs, const [ScaleLinearAndTexttable<](#page-171-4) T > &rhs) noexcept;

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

<span id="page-176-0"></span>**[SWS\_CORE\_08182]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Symbol:* operator==(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

[AndTexttable<](#page-171-4) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is equal to the numerical value of rhs.

*Template param:* T the type of the enum value

*Symbol:* operator!=(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

> &lhs, const T &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is not equal to rhs, false otherwise

5

177 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is not equal to the numerical value of rhs.

*Return value:* bool true if lhs is not equal to rhs, false otherwise

*Return value:* bool true if lhs is equal to rhs, false otherwise

*Symbol:* operator!=(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

*Kind:* function

*Exception Safety:* noexcept

<span id="page-176-1"></span>**[SWS\_CORE\_08183]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

&rhs)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-176-2"></span>**[SWS\_CORE\_08184]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

constexpr bool ara::core::operator!= (const T &lhs, const [ScaleLinear](#page-171-4)

constexpr bool ara::core::operator< (const [ScaleLinearAndTexttable<](#page-171-4) T

constexpr bool ara::core::operator< (const [ScaleLinearAndTexttable<](#page-171-4) T

> &lhs, const [ScaleLinearAndTexttable<](#page-171-4) T > &rhs) noexcept;

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Description:* Return true if the numerical value of lhs is not equal to the numerical value of rhs.

*Symbol:* operator!=(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[AndTexttable<](#page-171-4) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is not equal to the numerical value of rhs.

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is less than the numerical value of rhs.

*Symbol:* operator<(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

> &lhs, const T &rhs) noexcept;

5

178 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if lhs is less than rhs, false otherwise

*Return value:* bool true if lhs is not equal to rhs, false otherwise

*Symbol:* operator<(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T > &rhs)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-177-0"></span>**[SWS\_CORE\_08185]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-177-1"></span>**[SWS\_CORE\_08186]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-177-2"></span>**[SWS\_CORE\_08187]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

rhs the right-hand side of the comparison

constexpr bool ara::core::operator< (const T &lhs, const [ScaleLinear](#page-171-4)

constexpr bool ara::core::operator<= (const [ScaleLinearAndTexttable<](#page-171-4) T

> &lhs, const [ScaleLinearAndTexttable<](#page-171-4) T > &rhs) noexcept;

rhs the right-hand side of the comparison

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

179 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return true if the numerical value of lhs is less than or equal to the numerical value of rhs.

rhs the right-hand side of the comparison

*Template param:* T the type of the enum value

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Exception Safety:* noexcept

<span id="page-178-0"></span>**[SWS\_CORE\_08188]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-178-1"></span>**[SWS\_CORE\_08189]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

&rhs)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is less than the numerical value of rhs.

*Symbol:* operator<(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[AndTexttable<](#page-171-4) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is less than the numerical value of rhs.

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is less than rhs, false otherwise

*Symbol:* operator<=(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

*Return value:* bool true if lhs is less than rhs, false otherwise

constexpr bool ara::core::operator<= (const [ScaleLinearAndTexttable<](#page-171-4) T

constexpr bool ara::core::operator<= (const T &lhs, const [ScaleLinear](#page-171-4)

constexpr bool ara::core::operator> (const [ScaleLinearAndTexttable<](#page-171-4) T

> &lhs, const [ScaleLinearAndTexttable<](#page-171-4) T > &rhs) noexcept;

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Symbol:* operator>(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T > &rhs)

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than rhs, false otherwise

5

180 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return true if the numerical value of lhs is less than or equal to the numerical value of rhs.

rhs the right-hand side of the comparison

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the numerical value of lhs is less than or equal to the numerical value of rhs.

<span id="page-179-0"></span>**[SWS\_CORE\_08190]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Symbol:* operator<=(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

> &lhs, const T &rhs) noexcept; *Template param:* T the type of the enum value

*Symbol:* operator<=(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[AndTexttable<](#page-171-4) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Parameters (in):* lhs the left-hand side of the comparison

*Kind:* function

*Exception Safety:* noexcept

<span id="page-179-1"></span>**[SWS\_CORE\_08191]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-179-2"></span>**[SWS\_CORE\_08192]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

constexpr bool ara::core::operator> (const [ScaleLinearAndTexttable<](#page-171-4) T

constexpr bool ara::core::operator> (const T &lhs, const [ScaleLinear](#page-171-4)

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Description:* Return true if the numerical value of lhs is greater than the numerical value of rhs.

*Symbol:* operator>(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

> &lhs, const T &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than rhs, false otherwise

*Description:* Return true if the numerical value of lhs is greater than the numerical value of rhs.

*Symbol:* operator>(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[AndTexttable<](#page-171-4) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than rhs, false otherwise

*Symbol:* operator>=(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

5

181 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return true if the numerical value of lhs is greater than the numerical value of rhs.

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-180-0"></span>**[SWS\_CORE\_08193]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-180-1"></span>**[SWS\_CORE\_08194]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-180-2"></span>**[SWS\_CORE\_08195]**{DRAFT} d

*Scope:* namespace ara::core

&rhs)

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

4

*Template param:* T the type of the enum value

*Symbol:* operator>=(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

> &lhs, const T &rhs) noexcept; *Template param:* T the type of the enum value

*Symbol:* operator>=(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[AndTexttable<](#page-171-4) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than or equal to rhs, false

*Description:* Return true if the numerical value of lhs is greater than or equal to the numerical value of rhs.

182 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than or equal to rhs, false

*Description:* Return true if the numerical value of lhs is greater than or equal to the numerical value of rhs.

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than or equal to rhs, false

*Description:* Return true if the numerical value of lhs is greater than or equal to the numerical value of rhs.

> &lhs, const [ScaleLinearAndTexttable<](#page-171-4) T > &rhs) noexcept;

rhs the right-hand side of the comparison

constexpr bool ara::core::operator>= (const [ScaleLinearAndTexttable<](#page-171-4) T

otherwise

constexpr bool ara::core::operator>= (const [ScaleLinearAndTexttable<](#page-171-4) T

otherwise

constexpr bool ara::core::operator>= (const T &lhs, const [ScaleLinear](#page-171-4)

otherwise

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Syntax:* template <typename T>

*Exception Safety:* noexcept

<span id="page-181-0"></span>**[SWS\_CORE\_08196]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-181-1"></span>**[SWS\_CORE\_08197]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-182-6"></span>struct std::hash< ara::core::ScaleLinearAndTexttable< T > > {...};

>::operator() [\(ara::core::ScaleLinearAndTexttable<](#page-171-4) T > const &v) const

<span id="page-182-3"></span>**[SWS\_CORE\_08198]**{DRAFT} d

*Scope:* namespace std

<span id="page-182-4"></span>**[SWS\_CORE\_08199]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-182-0"></span>**8.1.18 Generic helpers**

<span id="page-182-1"></span>**8.1.18.1 ara::core::Byte**

<span id="page-182-2"></span>**[SWS\_CORE\_04200]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-182-5"></span>*Kind:* type alias *Symbol:* Byte

*Scope:* namespace ara::core *Derived from: <implementation-defined>*

*Header file:* #include "ara/core/utility.h" *Description:* A non-integral binary type.

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Syntax:* template <typename T>

*Symbol:* hash< ara::core::ScaleLinearAndTexttable< T > >

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

noexcept;

*Template param:* typename T the type of the enum

*Description:* Specialization of std::hash for ara::core::ScaleLinearAndTexttable.

*Symbol:* operator()(ara::core::ScaleLinearAndTexttable< T > const &v) *Scope:* [struct std::hash<ara::core::ScaleLinearAndTexttable<T > >](#page-182-6)

*Return value:* size\_t the hash value

*Description:* Calculate a hash value for the given ScaleLinearAndTexttable.

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

[7.2.4.3.5](#page-47-3) (["ara::core::Byte"](#page-47-3)) define the expected behavior.

*Syntax:* using ara::core::Byte = <implementation-defined>;

*Syntax:* size\_t std::hash< [ara::core::ScaleLinearAndTexttable<](#page-171-4) T >

The exact setup of this type is implementation-defined; the specifications in section

183 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* v the ScaleLinearAndTexttable

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-183-0"></span>**8.1.18.2 In-place disambiguation tags**

operation taking place.

the C++17 standard].

<span id="page-183-2"></span>**[SWS\_CORE\_04011]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-183-4"></span>**[SWS\_CORE\_04013]** d

*Kind:* variable *Symbol:* in\_place

*Type:* in\_place\_t

*Scope:* namespace ara::core

<span id="page-183-3"></span>**[SWS\_CORE\_04012]** d

*Kind:* function *Symbol:* in\_place\_t()

*Kind:* struct *Symbol:* in\_place\_t

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Scope:* [struct ara::core::in\\_place\\_t](#page-183-5)

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Syntax:* struct ara::core::in\_place\_t {...};

*Description:* Denote an operation to be performed in-place.

copying taking place.

*Syntax:* explicit ara::core::in\_place\_t::in\_place\_t ()=default;

5

184 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-183-1"></span>**8.1.18.2.1 in\_place\_t tag**

The data types ara::core::in\_place\_t, ara::core::in\_place\_type\_t, and ara::core::in\_place\_index\_t are disambiguation tags that can be passed to certain constructors of ara::core::Optional and ara::core::Variant to indicate that the contained type shall be constructed in-place, i.e. without any copy

They are equivalent to std::in\_place\_t, std::in\_place\_type\_t, and std:: in\_place\_index\_t from [\[9\]](#page-9-10). All these symbols are provided here in order to give the necessary support for implementing ara::core::Optional and ara::core:- :Variant in a way that is highly compatible with the corresponding classes from [\[9,](#page-9-10)

> <span id="page-183-5"></span>An instance of this type can be passed to certain constructors of ara::core::Optional to denote the intention that construction of the contained type shall be done in-place, i.e. without any

4

<span id="page-184-4"></span>struct ara::core::in\_place\_type\_t {...};

*Syntax:* explicit ara::core::in\_place\_type\_t< T >::in\_place\_type\_t ()=default;

constexpr in\_place\_type\_t<T> ara::core::in\_place\_type;

185 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Syntax:* constexpr in\_place\_t ara::core::in\_place;

*Header file:* #include "ara/core/utility.h"

<span id="page-184-0"></span>**8.1.18.2.2 in\_place\_type\_t tag**

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-184-3"></span>**[SWS\_CORE\_04023]** d

*Kind:* variable *Symbol:* in\_place\_type *Scope:* namespace ara::core *Type:* in\_place\_type\_t<T > *Syntax:* template <typename T>

<span id="page-184-2"></span>**[SWS\_CORE\_04022]** d

*Kind:* function

*Symbol:* in\_place\_type\_t()

*Scope:* [struct ara::core::in\\_place\\_type\\_t](#page-184-4)

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Header file:* #include "ara/core/utility.h"

<span id="page-184-1"></span>**[SWS\_CORE\_04021]** d

*Kind:* struct

*Symbol:* in\_place\_type\_t *Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/utility.h"

*Description:* The singleton instance of in\_place\_t.

*Template param:* typename T –

copying taking place.

*Description:* Denote a type-distinguishing operation to be performed in-place.

*Template param:* typename T the type to address

*Description:* The singleton instances (one for each T) of in\_place\_type\_t.

<span id="page-185-0"></span>**8.1.18.2.3 in\_place\_index\_t tag**

<span id="page-185-2"></span>**[SWS\_CORE\_04031]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

contiguous containers.

<span id="page-185-4"></span>**[SWS\_CORE\_04033]** d

*Kind:* variable *Symbol:* in\_place\_index *Scope:* namespace ara::core *Type:* in\_place\_index\_t<I >

<span id="page-185-3"></span>**[SWS\_CORE\_04032]** d

*Kind:* function

*Symbol:* in\_place\_index\_t()

*Scope:* [struct ara::core::in\\_place\\_index\\_t](#page-185-5)

*Syntax:* template <std::size\_t I>

<span id="page-185-1"></span>**8.1.18.3 Non-member container access**

*Header file:* #include "ara/core/utility.h"

*Template param:* std::size\_t I the index to address

*Description:* The singleton instances (one for each I) of in\_place\_index\_t.

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

()=default;

*Kind:* struct

*Symbol:* in\_place\_index\_t *Scope:* namespace ara::core

*Syntax:* template <std::size\_t I>

*Header file:* #include "ara/core/utility.h"

*Template param:* std::size\_t I –

copying taking place.

<span id="page-185-5"></span>struct ara::core::in\_place\_index\_t {...};

*Syntax:* explicit ara::core::in\_place\_index\_t< I >::in\_place\_index\_t

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

constexpr in\_place\_index\_t<I> ara::core::in\_place\_index {};

These non-member functions allow uniform access to the data and size properties of

186 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

They are equivalent to std::data, std::size, and std::empty from [\[9\]](#page-9-10).

*Description:* Denote an index-distinguishing operation to be performed in-place.

constexpr auto ara::core::data (Container &c) -> decltype(c.data());

<span id="page-186-0"></span>**[SWS\_CORE\_04110]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-186-2"></span>**[SWS\_CORE\_04112]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Header file:* #include "ara/core/utility.h"

*Symbol:* data(T(&array)[N]) *Scope:* namespace ara::core

<span id="page-186-1"></span>**[SWS\_CORE\_04111]** d

*Kind:* function

*Kind:* function

*Symbol:* data(Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* data(const Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Syntax:* template <typename Container>

decltype(c.data());

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array

*Return value:* T \* a pointer to the first element of the array

*Description:* Return a pointer to the block of memory that contains the elements of a raw array.

187 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Return value:* decltype(c.data()) a pointer to the first element of the container

*Description:* Return a const\_pointer to the block of memory that contains the elements of a container.

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Return value:* decltype(c.data()) a pointer to the first element of the container

constexpr auto ara::core::data (const Container &c) ->

constexpr T\* ara::core::data (T(&array)[N]) noexcept;

N the number of elements in the array

*Description:* Return a pointer to the block of memory that contains the elements of a container.

constexpr const E\* ara::core::data (std::initializer\_list< E > il)

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* const E \* a pointer to the first element of the std::initializer\_list

constexpr auto ara::core::size (const Container &c) ->

constexpr std::size\_t ara::core::size (const T(&array)[N]) noexcept;

N the number of elements in the array

188 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a pointer to the block of memory that contains the elements of a std::initializer\_list.

<span id="page-187-0"></span>**[SWS\_CORE\_04113]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-187-2"></span>**[SWS\_CORE\_04121]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-187-1"></span>**[SWS\_CORE\_04120]** d

*Kind:* function

*Symbol:* data(std::initializer\_list< E > il)

noexcept;

*Parameters (in):* il the std::initializer\_list

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

*Symbol:* size(const Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a container.

*Symbol:* size(const T(&array)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a raw array.

*Syntax:* template <typename Container>

decltype(c.size());

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array *Return value:* std::size\_t the size of the array, i.e. N

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container *Return value:* decltype(c.size()) the size of the container

<span id="page-188-0"></span>**[SWS\_CORE\_04130]** d

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-188-1"></span>**[SWS\_CORE\_04131]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

<span id="page-188-2"></span>**[SWS\_CORE\_04132]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-12-5)*

*Kind:* function

*Symbol:* empty(const Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* empty(const T(&array)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* empty(std::initializer\_list< E > il)

noexcept;

*Parameters (in):* il the std::initializer\_list

*Description:* Return whether the given std::initializer\_list is empty.

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

*Syntax:* template <typename Container>

*Description:* Return whether the given container is empty.

*Syntax:* template <typename T, std::size\_t N>

*Return value:* bool false

*Description:* Return whether the given raw array is empty.

*Parameters (in):* array the raw array

*Template param:* T the type of array elements

decltype(c.empty());

*Template param:* Container a type with a empty() method *Parameters (in):* c an instance of Container

*Return value:* decltype(c.empty()) true if the container is empty, false otherwise

constexpr auto ara::core::empty (const Container &c) ->

constexpr bool ara::core::empty (const T(&array)[N]) noexcept;

As raw arrays cannot have zero elements in C++, this function always returns false.

constexpr bool ara::core::empty (std::initializer\_list< E > il)

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* bool true if the std::initializer\_list is empty, false otherwise

189 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

N the number of elements in the array

<span id="page-189-0"></span>**8.1.19 Initialization and Shutdown**

<span id="page-189-2"></span>**[SWS\_CORE\_10001]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/initialization.h" *Description:* (Pre-)Initialization of the ARA Framework.

*Syntax:* [Result<](#page-61-4)void> ara::core::Initialize () noexcept;

*Syntax:* [Result<](#page-61-4)void> ara::core::Deinitialize () noexcept;

*Kind:* function *Symbol:* Initialize()

*Exception Safety:* noexcept

<span id="page-189-3"></span>**[SWS\_CORE\_10002]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/initialization.h" *Description:* Shutdown of the ARA Framework.

<span id="page-189-1"></span>**8.1.20 Abnormal process termination**

*Kind:* function *Symbol:* Deinitialize()

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00011\)](#page-23-0)*

c*[\(RS\\_Main\\_00011\)](#page-23-0)*

Applications.

This section describes the non-member initialization and shutdown functions that initialize resp. deinitialize data structures and threads of the AUTOSAR Runtime for Adaptive

*Return value:* Result< void > a Result with an error code, in case an error

<span id="page-189-5"></span>where it is guaranteed that static initialization has completed.

*Return value:* Result< void > a Result with an error code, in case an error

destruction of statically initialized data has not yet started.

This section describes the APIs that constitute the explicit abnormal termination facility.

190 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

occurred

<span id="page-189-4"></span>Prior to this call, interaction with the ARA is not allowed with the exception of types intended to

ara::core::Result but not the function ValueOrThrow, ara::core::ErrorDomain and subclasses, but not the function ThrowAsException. It is strongly recommended to make this call in a place

occurred

After this call, no interaction with the ARA is allowed with the exception of types intendent to be

ara::core::Result but not the function ValueOrThrow, ara::core::ErrorDomain and subclasses, but not the function ThrowAsException. As a prerequisite to calling this API it is expected that the use of ARA interfaces is completed (with the given exceptions). It is strongly recommended to make this call in a place where it is guaranteed that the static initialization has completed and

used independently of initialization: ara::core::ErrorCode, ara::core::StringView,

be used independently of initialization: ara::core::ErrorCode, ara::core::StringView,

<span id="page-190-2"></span>**[SWS\_CORE\_00053]**{DRAFT} d

*Symbol:* AbortHandlerPrototype() *Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

*Derived from:* decltype(&AbortHandlerPrototype)

*Description:* The type of a handler for SetAbortHandler().

*Symbol:* SetAbortHandler(AbortHandler handler)

noexcept;

*Header file:* #include "ara/core/abort.h"

*Syntax:* void ara::core::AbortHandlerPrototype () noexcept;

*Description:* A function declaration with the correct prototype for SetAbortHandler().

<span id="page-190-4"></span>"noexcept" appears in an alias-declaration. There is no implementation of this function.

This declaration exists only for providing a function type that includes "noexcept" and that acts

This compensates for the fact that the C++ standard (up to and including C++14) prohibits that

as base type for a type alias, which is defined in SWS\_CORE\_00050.

*Syntax:* using ara::core::AbortHandler = decltype(&AbortHandlerPrototype);

*Syntax:* [AbortHandler](#page-190-4) ara::core::SetAbortHandler [\(AbortHandler](#page-190-4) handler)

*Return value:* AbortHandler the most recently installed Abort handler (or nullptr if

191 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-190-3"></span>none was installed)

By setting nullptr, the implementation may restore the default handler instead; this will remove

This function can be called from multiple threads simultaneously; these calls are performed in

*Parameters (in):* handler a custom Abort handler (or nullptr)

*Description:* Add a custom Abort handler function and return the most recently added one.

all previously installed handlers.

an implementation-defined sequence.

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00132\)](#page-22-8)*

c*[\(RS\\_AP\\_00132\)](#page-22-8)*

<span id="page-190-1"></span>**[SWS\_CORE\_00051]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

c*[\(RS\\_AP\\_00132\)](#page-22-8)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

<span id="page-190-0"></span>**[SWS\_CORE\_00050]** d

*Kind:* type alias *Symbol:* AbortHandler *Scope:* namespace ara::core

<span id="page-191-2"></span>**[SWS\_CORE\_00054]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

*Symbol:* Abort(const Args &... args) *Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h" *Description:* Abort the current operation.

View.

c*[\(RS\\_AP\\_00127,](#page-12-6) [RS\\_AP\\_00132,](#page-22-8) [RS\\_AP\\_00136\)](#page-22-7)*

*Syntax:* template <typename... Args>

*Description:* Add a custom Abort handler function.

*Symbol:* AddAbortHandler(AbortHandler handler)

*Syntax:* bool ara::core::AddAbortHandler [\(AbortHandler](#page-190-4) handler) noexcept;

would be exceeded, or if nullptr is passed to this function Implementations support at least 8 AbortHandlers.

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args custom texts to be added in the log message being

with automatic storage duration are not called.

192 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if the given handler was successfully installed;

<span id="page-191-3"></span>false otherwise

false is returned when either the implementation-defined limit for number of abort handlers

void ara::core::Abort (const Args &... args) noexcept;

<span id="page-191-0"></span>output

This function will never return to its caller. The stack is not unwound: destructors of variables

Calling this function is ill-formed if any of the arguments is not convertible to ara::core::String

*Parameters (in):* handler a custom Abort handler

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

c*[\(RS\\_AP\\_00132\)](#page-22-8)*

<span id="page-191-1"></span>**[SWS\_CORE\_00052]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* thread-safe

<span id="page-192-0"></span>**A Mentioned Manifest Elements**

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

<span id="page-192-1"></span>**Tags:**atp.recommendedPackage=ApplicationErrorDomains

*Note* This meta-class represents the ability to define a global error domain for an ApApplicationError.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

value PositiveUnlimitedInteger 0..1 attr This attribute identifies the error category.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

SymbolProps \* aggr This aggregation defines the namespace of the Ap

<span id="page-192-2"></span>**Table A.1: ApApplicationErrorDomain**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

5

193 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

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

194 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

DataType.

definitions.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

*Class* **ImplementationDataType**

<span id="page-194-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapter [8](#page-51-0) (["API specification"](#page-51-0)))

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

[ara::core::Initialize](#page-189-4) and [ara::core::Deinitialize](#page-189-5) initialize and deinitialize other Functional Clusters as necessary for the particular implementation. All Functional Clusters where this is necessary thus need to provide internal interfaces for

195 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

provider. Additional interfaces, parameters and return values can be added.

<span id="page-194-1"></span>**B.1 Overview**

<span id="page-194-2"></span>**B.2 Interface Tables**

<span id="page-194-3"></span>**B.2.1 Functional Cluster initialization**

their initialization and deinitialization.

might depend e.g. on the used Operating System.

can also be used for interaction between Functional Clusters.

<span id="page-195-0"></span>**C History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R20-11.**

<span id="page-195-2"></span>**C.1.1 Added Traceables in R21-11**

[\[SWS\\_CORE\\_00020\]](#page-27-5) Semantics of an Error [\[SWS\\_CORE\\_00021\]](#page-27-6) Semantics of a Violation [\[SWS\\_CORE\\_00022\]](#page-27-7) Semantics of a Corruption

[\[SWS\\_CORE\\_00023\]](#page-27-8) Semantics of a Failed Default Allocation

**Number Heading**

[\[SWS\\_CORE\\_01922\]](#page-148-2) [\[SWS\\_CORE\\_01923\]](#page-148-3) [\[SWS\\_CORE\\_01953\]](#page-151-1) [\[SWS\\_CORE\\_01954\]](#page-152-2) [\[SWS\\_CORE\\_01959\]](#page-158-0) [\[SWS\\_CORE\\_01960\]](#page-159-0) [\[SWS\\_CORE\\_08101\]](#page-171-1) [\[SWS\\_CORE\\_08111\]](#page-172-0) [\[SWS\\_CORE\\_08121\]](#page-172-1) [\[SWS\\_CORE\\_08122\]](#page-174-0) [\[SWS\\_CORE\\_08123\]](#page-172-2) [\[SWS\\_CORE\\_08124\]](#page-173-0) [\[SWS\\_CORE\\_08125\]](#page-173-1) [\[SWS\\_CORE\\_08126\]](#page-174-1) [\[SWS\\_CORE\\_08127\]](#page-173-2) [\[SWS\\_CORE\\_08128\]](#page-173-3) [\[SWS\\_CORE\\_08129\]](#page-174-2) [\[SWS\\_CORE\\_08141\]](#page-175-0) [\[SWS\\_CORE\\_08180\]](#page-175-1) [\[SWS\\_CORE\\_08181\]](#page-175-2) [\[SWS\\_CORE\\_08182\]](#page-176-0) [\[SWS\\_CORE\\_08183\]](#page-176-1) [\[SWS\\_CORE\\_08184\]](#page-176-2)

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-195-1"></span>**C.1 Specification Item History of this document compared to**

5

196 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

4

[\[SWS\\_CORE\\_10301\]](#page-30-0) Comparison of ara::core::ErrorCode instances

[\[SWS\\_CORE\\_10800\]](#page-33-2) Semantics of ara::core::Future and ara::core::Promise

[\[SWS\\_CORE\\_15002\]](#page-50-1) Special ara::core types to be used without initialization

[\[SWS\\_CORE\\_15001\]](#page-50-0) Handling of interaction with the ARA of an un-/deinitialized runtime

**Table C.1: Added Traceables in R21-11**

5

197 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_10302\]](#page-30-1) Semantics of ErrorCode [\[SWS\\_CORE\\_10303\]](#page-31-1) Semantics of ErrorDomain [\[SWS\\_CORE\\_10401\]](#page-31-2) Identity of ErrorDomains

[\[SWS\\_CORE\\_10600\]](#page-32-2) Semantics of ara::core::Result

[\[SWS\\_CORE\\_15003\]](#page-49-1) Startup and initialization of ARA

<span id="page-196-0"></span>**C.1.2 Changed Traceables in R21-11**

[\[SWS\\_CORE\\_00002\]](#page-29-2) Handling of Errors [\[SWS\\_CORE\\_00003\]](#page-29-3) Handling of Violations [\[SWS\\_CORE\\_00013\]](#page-39-4) The Future error domain [\[SWS\\_CORE\\_00014\]](#page-39-5) The Core error domain

**Number Heading**

[\[SWS\\_CORE\\_15004\]](#page-49-2) Shutdown and de-initialization of ARA

[\[SWS\\_CORE\\_90004\]](#page-25-1) Implementation-defined declaration classifiers

**Number Heading**

[\[SWS\\_CORE\\_08185\]](#page-177-0) [\[SWS\\_CORE\\_08186\]](#page-177-1) [\[SWS\\_CORE\\_08187\]](#page-177-2) [\[SWS\\_CORE\\_08188\]](#page-178-0) [\[SWS\\_CORE\\_08189\]](#page-178-1) [\[SWS\\_CORE\\_08190\]](#page-179-0) [\[SWS\\_CORE\\_08191\]](#page-179-1) [\[SWS\\_CORE\\_08192\]](#page-179-2) [\[SWS\\_CORE\\_08193\]](#page-180-0) [\[SWS\\_CORE\\_08194\]](#page-180-1) [\[SWS\\_CORE\\_08195\]](#page-180-2) [\[SWS\\_CORE\\_08196\]](#page-181-0) [\[SWS\\_CORE\\_08197\]](#page-181-1) [\[SWS\\_CORE\\_08198\]](#page-182-3) [\[SWS\\_CORE\\_08199\]](#page-182-4)

[\[SWS\\_CORE\\_90020\]](#page-26-1)

4

5

198 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_00040\]](#page-43-3) Errors originating from C++ standard classes

**Number Heading**

[\[SWS\\_CORE\\_00050\]](#page-190-0) [\[SWS\\_CORE\\_00051\]](#page-190-1) [\[SWS\\_CORE\\_00052\]](#page-191-1) [\[SWS\\_CORE\\_00053\]](#page-190-2) [\[SWS\\_CORE\\_00110\]](#page-51-3) [\[SWS\\_CORE\\_00121\]](#page-51-4) [\[SWS\\_CORE\\_00122\]](#page-51-5) [\[SWS\\_CORE\\_00123\]](#page-52-0) [\[SWS\\_CORE\\_00131\]](#page-52-1) [\[SWS\\_CORE\\_00132\]](#page-52-2) [\[SWS\\_CORE\\_00133\]](#page-53-0) [\[SWS\\_CORE\\_00134\]](#page-53-1) [\[SWS\\_CORE\\_00135\]](#page-52-3) [\[SWS\\_CORE\\_00136\]](#page-53-2) [\[SWS\\_CORE\\_00137\]](#page-53-3) [\[SWS\\_CORE\\_00138\]](#page-54-0) [\[SWS\\_CORE\\_00151\]](#page-54-1) [\[SWS\\_CORE\\_00152\]](#page-54-2) [\[SWS\\_CORE\\_00153\]](#page-54-3) [\[SWS\\_CORE\\_00154\]](#page-55-1) [\[SWS\\_CORE\\_00321\]](#page-97-1) [\[SWS\\_CORE\\_00322\]](#page-97-2) [\[SWS\\_CORE\\_00323\]](#page-97-3) [\[SWS\\_CORE\\_00325\]](#page-98-0) [\[SWS\\_CORE\\_00326\]](#page-98-1) [\[SWS\\_CORE\\_00327\]](#page-99-0) [\[SWS\\_CORE\\_00328\]](#page-99-1) [\[SWS\\_CORE\\_00329\]](#page-100-0) [\[SWS\\_CORE\\_00330\]](#page-100-1) [\[SWS\\_CORE\\_00331\]](#page-100-2) [\[SWS\\_CORE\\_00332\]](#page-101-0) [\[SWS\\_CORE\\_00333\]](#page-98-2) [\[SWS\\_CORE\\_00334\]](#page-97-4) [\[SWS\\_CORE\\_00335\]](#page-98-3) [\[SWS\\_CORE\\_00336\]](#page-99-2) [\[SWS\\_CORE\\_00337\]](#page-101-1) [\[SWS\\_CORE\\_00340\]](#page-107-1) [\[SWS\\_CORE\\_00341\]](#page-107-2)

4

5

199 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00342\]](#page-108-0) [\[SWS\\_CORE\\_00343\]](#page-108-1) [\[SWS\\_CORE\\_00344\]](#page-109-0) [\[SWS\\_CORE\\_00345\]](#page-109-1) [\[SWS\\_CORE\\_00346\]](#page-110-0) [\[SWS\\_CORE\\_00349\]](#page-108-2) [\[SWS\\_CORE\\_00350\]](#page-108-3) [\[SWS\\_CORE\\_00351\]](#page-109-2) [\[SWS\\_CORE\\_00352\]](#page-109-3) [\[SWS\\_CORE\\_00353\]](#page-110-1) [\[SWS\\_CORE\\_00354\]](#page-110-2) [\[SWS\\_CORE\\_00355\]](#page-111-1) [\[SWS\\_CORE\\_00356\]](#page-111-2) [\[SWS\\_CORE\\_00361\]](#page-96-2) [\[SWS\\_CORE\\_00400\]](#page-92-2) [\[SWS\\_CORE\\_00411\]](#page-93-2) [\[SWS\\_CORE\\_00412\]](#page-93-3) [\[SWS\\_CORE\\_00421\]](#page-93-4) [\[SWS\\_CORE\\_00431\]](#page-94-0) [\[SWS\\_CORE\\_00432\]](#page-94-1) [\[SWS\\_CORE\\_00441\]](#page-94-2) [\[SWS\\_CORE\\_00442\]](#page-94-3) [\[SWS\\_CORE\\_00443\]](#page-95-1) [\[SWS\\_CORE\\_00444\]](#page-95-2) [\[SWS\\_CORE\\_00480\]](#page-95-3) [\[SWS\\_CORE\\_00490\]](#page-96-3) [\[SWS\\_CORE\\_00501\]](#page-55-2) [\[SWS\\_CORE\\_00512\]](#page-56-0) [\[SWS\\_CORE\\_00513\]](#page-56-1) [\[SWS\\_CORE\\_00514\]](#page-56-2) [\[SWS\\_CORE\\_00515\]](#page-57-0) [\[SWS\\_CORE\\_00516\]](#page-57-1) [\[SWS\\_CORE\\_00518\]](#page-57-2) [\[SWS\\_CORE\\_00519\]](#page-57-3) [\[SWS\\_CORE\\_00571\]](#page-58-1) [\[SWS\\_CORE\\_00572\]](#page-58-2) [\[SWS\\_CORE\\_00601\]](#page-59-1) [\[SWS\\_CORE\\_00611\]](#page-59-2) [\[SWS\\_CORE\\_00612\]](#page-60-0)

4

5

200 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00613\]](#page-60-1) [\[SWS\\_CORE\\_00614\]](#page-61-1) [\[SWS\\_CORE\\_00701\]](#page-61-3) [\[SWS\\_CORE\\_00711\]](#page-62-0) [\[SWS\\_CORE\\_00712\]](#page-62-1) [\[SWS\\_CORE\\_00721\]](#page-62-2) [\[SWS\\_CORE\\_00722\]](#page-62-3) [\[SWS\\_CORE\\_00723\]](#page-63-0) [\[SWS\\_CORE\\_00724\]](#page-63-1) [\[SWS\\_CORE\\_00725\]](#page-63-2) [\[SWS\\_CORE\\_00726\]](#page-63-3) [\[SWS\\_CORE\\_00727\]](#page-64-0) [\[SWS\\_CORE\\_00731\]](#page-64-1) [\[SWS\\_CORE\\_00732\]](#page-64-2) [\[SWS\\_CORE\\_00733\]](#page-64-3) [\[SWS\\_CORE\\_00734\]](#page-65-0) [\[SWS\\_CORE\\_00735\]](#page-65-1) [\[SWS\\_CORE\\_00736\]](#page-65-2) [\[SWS\\_CORE\\_00741\]](#page-66-0) [\[SWS\\_CORE\\_00742\]](#page-66-1) [\[SWS\\_CORE\\_00743\]](#page-66-2) [\[SWS\\_CORE\\_00744\]](#page-67-0) [\[SWS\\_CORE\\_00745\]](#page-67-1) [\[SWS\\_CORE\\_00751\]](#page-67-2) [\[SWS\\_CORE\\_00752\]](#page-67-3) [\[SWS\\_CORE\\_00753\]](#page-68-0) [\[SWS\\_CORE\\_00754\]](#page-68-1) [\[SWS\\_CORE\\_00755\]](#page-69-0) [\[SWS\\_CORE\\_00756\]](#page-69-1) [\[SWS\\_CORE\\_00757\]](#page-69-2) [\[SWS\\_CORE\\_00758\]](#page-69-3) [\[SWS\\_CORE\\_00759\]](#page-68-2) [\[SWS\\_CORE\\_00761\]](#page-71-0) [\[SWS\\_CORE\\_00762\]](#page-71-1) [\[SWS\\_CORE\\_00763\]](#page-71-2) [\[SWS\\_CORE\\_00764\]](#page-72-0) [\[SWS\\_CORE\\_00765\]](#page-72-1) [\[SWS\\_CORE\\_00766\]](#page-72-2) [\[SWS\\_CORE\\_00767\]](#page-73-0)

4

5

201 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769\]](#page-73-2) [\[SWS\\_CORE\\_00770\]](#page-70-0) [\[SWS\\_CORE\\_00771\]](#page-70-1) [\[SWS\\_CORE\\_00772\]](#page-70-2) [\[SWS\\_CORE\\_00773\]](#page-70-3) [\[SWS\\_CORE\\_00780\]](#page-84-1) [\[SWS\\_CORE\\_00781\]](#page-84-2) [\[SWS\\_CORE\\_00782\]](#page-84-3) [\[SWS\\_CORE\\_00783\]](#page-85-0) [\[SWS\\_CORE\\_00784\]](#page-85-1) [\[SWS\\_CORE\\_00785\]](#page-85-2) [\[SWS\\_CORE\\_00786\]](#page-86-0) [\[SWS\\_CORE\\_00787\]](#page-86-1) [\[SWS\\_CORE\\_00788\]](#page-87-0) [\[SWS\\_CORE\\_00789\]](#page-87-1) [\[SWS\\_CORE\\_00796\]](#page-87-2) [\[SWS\\_CORE\\_00801\]](#page-74-1) [\[SWS\\_CORE\\_00811\]](#page-74-2) [\[SWS\\_CORE\\_00812\]](#page-75-0) [\[SWS\\_CORE\\_00821\]](#page-75-1) [\[SWS\\_CORE\\_00823\]](#page-75-2) [\[SWS\\_CORE\\_00824\]](#page-75-3) [\[SWS\\_CORE\\_00825\]](#page-76-0) [\[SWS\\_CORE\\_00826\]](#page-76-1) [\[SWS\\_CORE\\_00827\]](#page-76-2) [\[SWS\\_CORE\\_00831\]](#page-76-3) [\[SWS\\_CORE\\_00834\]](#page-77-0) [\[SWS\\_CORE\\_00835\]](#page-77-1) [\[SWS\\_CORE\\_00836\]](#page-77-2) [\[SWS\\_CORE\\_00841\]](#page-77-3) [\[SWS\\_CORE\\_00842\]](#page-78-0) [\[SWS\\_CORE\\_00843\]](#page-78-1) [\[SWS\\_CORE\\_00844\]](#page-78-2) [\[SWS\\_CORE\\_00845\]](#page-79-0) [\[SWS\\_CORE\\_00851\]](#page-79-1) [\[SWS\\_CORE\\_00852\]](#page-79-2) [\[SWS\\_CORE\\_00853\]](#page-80-0) [\[SWS\\_CORE\\_00855\]](#page-80-1)

4

5

202 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00857\]](#page-80-2) [\[SWS\\_CORE\\_00858\]](#page-80-3) [\[SWS\\_CORE\\_00861\]](#page-81-0) [\[SWS\\_CORE\\_00863\]](#page-81-1) [\[SWS\\_CORE\\_00864\]](#page-82-0) [\[SWS\\_CORE\\_00865\]](#page-82-1) [\[SWS\\_CORE\\_00866\]](#page-82-2) [\[SWS\\_CORE\\_00867\]](#page-83-0) [\[SWS\\_CORE\\_00868\]](#page-81-2) [\[SWS\\_CORE\\_00869\]](#page-81-3) [\[SWS\\_CORE\\_00870\]](#page-83-1) [\[SWS\\_CORE\\_01201\]](#page-115-2) [\[SWS\\_CORE\\_01210\]](#page-116-0) [\[SWS\\_CORE\\_01211\]](#page-116-1) [\[SWS\\_CORE\\_01212\]](#page-116-2) [\[SWS\\_CORE\\_01213\]](#page-116-3) [\[SWS\\_CORE\\_01214\]](#page-117-0) [\[SWS\\_CORE\\_01215\]](#page-117-1) [\[SWS\\_CORE\\_01216\]](#page-117-2) [\[SWS\\_CORE\\_01217\]](#page-117-3) [\[SWS\\_CORE\\_01218\]](#page-118-0) [\[SWS\\_CORE\\_01219\]](#page-118-1) [\[SWS\\_CORE\\_01220\]](#page-118-2) [\[SWS\\_CORE\\_01241\]](#page-118-3) [\[SWS\\_CORE\\_01242\]](#page-119-0) [\[SWS\\_CORE\\_01250\]](#page-119-1) [\[SWS\\_CORE\\_01251\]](#page-119-2) [\[SWS\\_CORE\\_01252\]](#page-119-3) [\[SWS\\_CORE\\_01253\]](#page-120-0) [\[SWS\\_CORE\\_01254\]](#page-120-1) [\[SWS\\_CORE\\_01255\]](#page-120-2) [\[SWS\\_CORE\\_01256\]](#page-121-0) [\[SWS\\_CORE\\_01257\]](#page-121-1) [\[SWS\\_CORE\\_01258\]](#page-121-2) [\[SWS\\_CORE\\_01259\]](#page-121-3) [\[SWS\\_CORE\\_01260\]](#page-122-0) [\[SWS\\_CORE\\_01261\]](#page-122-1) [\[SWS\\_CORE\\_01262\]](#page-122-2) [\[SWS\\_CORE\\_01263\]](#page-122-3)

4

5

203 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_01264\]](#page-123-0) [\[SWS\\_CORE\\_01265\]](#page-123-1) [\[SWS\\_CORE\\_01266\]](#page-123-2) [\[SWS\\_CORE\\_01267\]](#page-124-0) [\[SWS\\_CORE\\_01268\]](#page-124-1) [\[SWS\\_CORE\\_01269\]](#page-124-2) [\[SWS\\_CORE\\_01270\]](#page-124-3) [\[SWS\\_CORE\\_01271\]](#page-125-1) [\[SWS\\_CORE\\_01272\]](#page-125-2) [\[SWS\\_CORE\\_01280\]](#page-128-1) [\[SWS\\_CORE\\_01281\]](#page-128-2) [\[SWS\\_CORE\\_01282\]](#page-129-0) [\[SWS\\_CORE\\_01283\]](#page-130-1) [\[SWS\\_CORE\\_01284\]](#page-130-2) [\[SWS\\_CORE\\_01285\]](#page-129-1) [\[SWS\\_CORE\\_01290\]](#page-125-3) [\[SWS\\_CORE\\_01291\]](#page-126-0) [\[SWS\\_CORE\\_01292\]](#page-126-1) [\[SWS\\_CORE\\_01293\]](#page-126-2) [\[SWS\\_CORE\\_01294\]](#page-127-0) [\[SWS\\_CORE\\_01295\]](#page-127-1) [\[SWS\\_CORE\\_01296\]](#page-127-2) [\[SWS\\_CORE\\_01900\]](#page-146-0) [\[SWS\\_CORE\\_01901\]](#page-146-1) [\[SWS\\_CORE\\_01911\]](#page-146-2) [\[SWS\\_CORE\\_01912\]](#page-146-3) [\[SWS\\_CORE\\_01914\]](#page-147-0) [\[SWS\\_CORE\\_01915\]](#page-147-1) [\[SWS\\_CORE\\_01916\]](#page-148-0) [\[SWS\\_CORE\\_01917\]](#page-148-1) [\[SWS\\_CORE\\_01918\]](#page-149-0) [\[SWS\\_CORE\\_01919\]](#page-149-1) [\[SWS\\_CORE\\_01920\]](#page-149-2) [\[SWS\\_CORE\\_01921\]](#page-147-2) [\[SWS\\_CORE\\_01931\]](#page-150-0) [\[SWS\\_CORE\\_01941\]](#page-150-1) [\[SWS\\_CORE\\_01942\]](#page-150-2) [\[SWS\\_CORE\\_01943\]](#page-150-3) [\[SWS\\_CORE\\_01944\]](#page-151-0)

4

5

204 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_03000\]](#page-137-0) BasicString type

[\[SWS\\_CORE\\_04011\]](#page-183-2) [\[SWS\\_CORE\\_04012\]](#page-183-3) [\[SWS\\_CORE\\_04013\]](#page-183-4) [\[SWS\\_CORE\\_04021\]](#page-184-1)

[\[SWS\\_CORE\\_01945\]](#page-152-0) [\[SWS\\_CORE\\_01946\]](#page-152-1) [\[SWS\\_CORE\\_01947\]](#page-153-0) [\[SWS\\_CORE\\_01948\]](#page-153-1) [\[SWS\\_CORE\\_01949\]](#page-154-0) [\[SWS\\_CORE\\_01950\]](#page-154-1) [\[SWS\\_CORE\\_01951\]](#page-154-2) [\[SWS\\_CORE\\_01952\]](#page-155-0) [\[SWS\\_CORE\\_01961\]](#page-155-1) [\[SWS\\_CORE\\_01962\]](#page-155-2) [\[SWS\\_CORE\\_01963\]](#page-156-0) [\[SWS\\_CORE\\_01964\]](#page-156-1) [\[SWS\\_CORE\\_01965\]](#page-156-2) [\[SWS\\_CORE\\_01966\]](#page-157-0) [\[SWS\\_CORE\\_01967\]](#page-157-1) [\[SWS\\_CORE\\_01968\]](#page-157-2) [\[SWS\\_CORE\\_01969\]](#page-158-1) [\[SWS\\_CORE\\_01970\]](#page-158-2) [\[SWS\\_CORE\\_01971\]](#page-159-1) [\[SWS\\_CORE\\_01972\]](#page-159-2) [\[SWS\\_CORE\\_01973\]](#page-159-3) [\[SWS\\_CORE\\_01974\]](#page-160-0) [\[SWS\\_CORE\\_01975\]](#page-160-1) [\[SWS\\_CORE\\_01976\]](#page-160-2) [\[SWS\\_CORE\\_01977\]](#page-161-0) [\[SWS\\_CORE\\_01978\]](#page-161-1) [\[SWS\\_CORE\\_01979\]](#page-161-2) [\[SWS\\_CORE\\_01980\]](#page-163-0) [\[SWS\\_CORE\\_01981\]](#page-164-1) [\[SWS\\_CORE\\_01990\]](#page-162-0) [\[SWS\\_CORE\\_01991\]](#page-162-1) [\[SWS\\_CORE\\_01992\]](#page-162-2) [\[SWS\\_CORE\\_01993\]](#page-163-1) [\[SWS\\_CORE\\_01994\]](#page-163-2)

4

5

205 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_04022\]](#page-184-2) [\[SWS\\_CORE\\_04023\]](#page-184-3) [\[SWS\\_CORE\\_04031\]](#page-185-2) [\[SWS\\_CORE\\_04032\]](#page-185-3) [\[SWS\\_CORE\\_04033\]](#page-185-4) [\[SWS\\_CORE\\_04110\]](#page-186-0) [\[SWS\\_CORE\\_04111\]](#page-186-1) [\[SWS\\_CORE\\_04112\]](#page-186-2) [\[SWS\\_CORE\\_04113\]](#page-187-0) [\[SWS\\_CORE\\_04120\]](#page-187-1) [\[SWS\\_CORE\\_04121\]](#page-187-2) [\[SWS\\_CORE\\_04130\]](#page-188-0) [\[SWS\\_CORE\\_04131\]](#page-188-1) [\[SWS\\_CORE\\_04132\]](#page-188-2) [\[SWS\\_CORE\\_04200\]](#page-182-2) [\[SWS\\_CORE\\_05200\]](#page-88-3) [\[SWS\\_CORE\\_05211\]](#page-88-4) [\[SWS\\_CORE\\_05212\]](#page-88-5) [\[SWS\\_CORE\\_05221\]](#page-89-1) [\[SWS\\_CORE\\_05231\]](#page-89-2) [\[SWS\\_CORE\\_05232\]](#page-89-3) [\[SWS\\_CORE\\_05241\]](#page-90-0) [\[SWS\\_CORE\\_05242\]](#page-90-1) [\[SWS\\_CORE\\_05243\]](#page-90-2) [\[SWS\\_CORE\\_05244\]](#page-90-3) [\[SWS\\_CORE\\_05280\]](#page-91-2) [\[SWS\\_CORE\\_05290\]](#page-91-3) [\[SWS\\_CORE\\_06221\]](#page-102-1) [\[SWS\\_CORE\\_06222\]](#page-102-2) [\[SWS\\_CORE\\_06223\]](#page-103-0) [\[SWS\\_CORE\\_06225\]](#page-103-1) [\[SWS\\_CORE\\_06226\]](#page-104-0) [\[SWS\\_CORE\\_06227\]](#page-104-1) [\[SWS\\_CORE\\_06228\]](#page-105-0) [\[SWS\\_CORE\\_06229\]](#page-105-1) [\[SWS\\_CORE\\_06230\]](#page-105-2) [\[SWS\\_CORE\\_06231\]](#page-106-0) [\[SWS\\_CORE\\_06232\]](#page-107-3) [\[SWS\\_CORE\\_06233\]](#page-103-2)

4

5

206 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_06234\]](#page-102-3) [\[SWS\\_CORE\\_06235\]](#page-103-3) [\[SWS\\_CORE\\_06236\]](#page-104-2) [\[SWS\\_CORE\\_06237\]](#page-106-1) [\[SWS\\_CORE\\_06340\]](#page-111-3) [\[SWS\\_CORE\\_06341\]](#page-112-0) [\[SWS\\_CORE\\_06342\]](#page-112-1) [\[SWS\\_CORE\\_06343\]](#page-113-0) [\[SWS\\_CORE\\_06344\]](#page-113-1) [\[SWS\\_CORE\\_06345\]](#page-114-0) [\[SWS\\_CORE\\_06349\]](#page-112-2) [\[SWS\\_CORE\\_06350\]](#page-112-3) [\[SWS\\_CORE\\_06351\]](#page-113-2) [\[SWS\\_CORE\\_06352\]](#page-113-3) [\[SWS\\_CORE\\_06353\]](#page-114-1) [\[SWS\\_CORE\\_06354\]](#page-114-2) [\[SWS\\_CORE\\_06355\]](#page-115-3) [\[SWS\\_CORE\\_06356\]](#page-115-4) [\[SWS\\_CORE\\_06401\]](#page-164-2) [\[SWS\\_CORE\\_06411\]](#page-165-0) [\[SWS\\_CORE\\_06412\]](#page-165-1) [\[SWS\\_CORE\\_06413\]](#page-165-2) [\[SWS\\_CORE\\_06414\]](#page-165-3) [\[SWS\\_CORE\\_06431\]](#page-166-1) [\[SWS\\_CORE\\_06432\]](#page-166-2) [\[SWS\\_CORE\\_08001\]](#page-166-3) [\[SWS\\_CORE\\_08021\]](#page-166-4) [\[SWS\\_CORE\\_08022\]](#page-167-0) [\[SWS\\_CORE\\_08023\]](#page-167-1) [\[SWS\\_CORE\\_08024\]](#page-167-2) [\[SWS\\_CORE\\_08025\]](#page-168-2) [\[SWS\\_CORE\\_08029\]](#page-168-0) [\[SWS\\_CORE\\_08032\]](#page-168-1) [\[SWS\\_CORE\\_08041\]](#page-170-0) [\[SWS\\_CORE\\_08042\]](#page-169-0) [\[SWS\\_CORE\\_08043\]](#page-169-1) [\[SWS\\_CORE\\_08044\]](#page-169-2) [\[SWS\\_CORE\\_08045\]](#page-170-1) [\[SWS\\_CORE\\_08046\]](#page-170-2)

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-48-0) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-48-1) Size of type ara::core::Byte

[\[SWS\\_CORE\\_10102\]](#page-48-2) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-48-3) Creation of ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-48-5) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-48-6) Implicit conversion from other types [\[SWS\\_CORE\\_10107\]](#page-48-7) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-48-8) Conversion to unsigned char

[\[SWS\\_CORE\\_10109\]](#page-48-9) Equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-48-10) Non-equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10200\]](#page-42-3) Valid InstanceSpecifier representations

[\[SWS\\_CORE\\_10202\]](#page-43-4) Construction of InstanceSpecifier objects

[\[SWS\\_CORE\\_10911\]](#page-35-7) ErrorDomain exception base type naming

[\[SWS\\_CORE\\_10932\]](#page-36-1) ErrorDomain subclass non-extensibility [\[SWS\\_CORE\\_10933\]](#page-36-2) ErrorDomain subclass Errc symbol

[\[SWS\\_CORE\\_10934\]](#page-36-3) ErrorDomain subclass Exception symbol

[\[SWS\\_CORE\\_10951\]](#page-36-5) ErrorDomain subclass shortname retrieval [\[SWS\\_CORE\\_10952\]](#page-36-6) ErrorDomain subclass unique identifier retrieval

[\[SWS\\_CORE\\_10982\]](#page-37-4) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10953\]](#page-36-7) Throwing ErrorCodes as exceptions [\[SWS\\_CORE\\_10980\]](#page-37-2) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-37-6) MakeErrorCode overload signature

[\[SWS\\_CORE\\_10999\]](#page-34-2) Custom error domain scope

[\[SWS\\_CORE\\_10950\]](#page-36-4) ErrorDomain subclass member function property

[\[SWS\\_CORE\\_10981\]](#page-37-3) ErrorDomain subclass accessor function naming

[\[SWS\\_CORE\\_10990\]](#page-37-5) MakeErrorCode overload for new error domains

5

207 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_10201\]](#page-42-4) Validation of meta-model paths

[\[SWS\\_CORE\\_10300\]](#page-30-2) ErrorCode type properties [\[SWS\\_CORE\\_10400\]](#page-32-3) ErrorDomain type properties [\[SWS\\_CORE\\_10900\]](#page-35-2) Error condition enumeration type [\[SWS\\_CORE\\_10901\]](#page-35-3) Error condition enumeration naming [\[SWS\\_CORE\\_10910\]](#page-35-6) ErrorDomain exception base type

[\[SWS\\_CORE\\_10930\]](#page-35-9) ErrorDomain subclass type [\[SWS\\_CORE\\_10931\]](#page-36-0) ErrorDomain subclass naming

[\[SWS\\_CORE\\_10104\]](#page-48-4) Default-constructed ara::core::Byte instances

[\[SWS\\_CORE\\_08081\]](#page-171-2) [\[SWS\\_CORE\\_08082\]](#page-171-3) [\[SWS\\_CORE\\_10001\]](#page-189-2) [\[SWS\\_CORE\\_10002\]](#page-189-3)

4

**Table C.2: Changed Traceables in R21-11**

**Table C.3: Deleted Traceables in R21-11**

<span id="page-207-1"></span>**C.2 Specification Item History of this document compared to**

5

208 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

<span id="page-207-0"></span>**C.1.3 Deleted Traceables in R21-11**

**AUTOSAR R19-11.**

<span id="page-207-2"></span>**C.2.1 Added Traceables in R20-11**

[\[SWS\\_CORE\\_00011\]](#page-39-3) AUTOSAR error domain range [\[SWS\\_CORE\\_00016\]](#page-39-6) Vendor-defined error domain range

**Number Heading**

[\[SWS\\_CORE\\_00053\]](#page-190-2) [\[SWS\\_CORE\\_00337\]](#page-101-1) [\[SWS\\_CORE\\_00355\]](#page-111-1) [\[SWS\\_CORE\\_00356\]](#page-111-2) [\[SWS\\_CORE\\_00614\]](#page-61-1) [\[SWS\\_CORE\\_00764\]](#page-72-0) [\[SWS\\_CORE\\_00770\]](#page-70-0) [\[SWS\\_CORE\\_00771\]](#page-70-1) [\[SWS\\_CORE\\_00772\]](#page-70-2) [\[SWS\\_CORE\\_00773\]](#page-70-3) [\[SWS\\_CORE\\_00864\]](#page-82-0) [\[SWS\\_CORE\\_00868\]](#page-81-2) [\[SWS\\_CORE\\_00869\]](#page-81-3) [\[SWS\\_CORE\\_00870\]](#page-83-1) [\[SWS\\_CORE\\_01210\]](#page-116-0) [\[SWS\\_CORE\\_01211\]](#page-116-1)

**Number Heading**

[SWS\_CORE\_01913]

[\[SWS\\_CORE\\_11800\]](#page-46-5) SteadyClock type requirements

[\[SWS\\_CORE\\_12403\]](#page-40-2) Logging of Explicit Operation Abortion

4

5

209 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_01212\]](#page-116-2) [\[SWS\\_CORE\\_01213\]](#page-116-3) [\[SWS\\_CORE\\_01214\]](#page-117-0) [\[SWS\\_CORE\\_01215\]](#page-117-1) [\[SWS\\_CORE\\_01216\]](#page-117-2) [\[SWS\\_CORE\\_01217\]](#page-117-3) [\[SWS\\_CORE\\_01218\]](#page-118-0) [\[SWS\\_CORE\\_01219\]](#page-118-1) [\[SWS\\_CORE\\_01220\]](#page-118-2) [\[SWS\\_CORE\\_01241\]](#page-118-3) [\[SWS\\_CORE\\_01242\]](#page-119-0) [\[SWS\\_CORE\\_01250\]](#page-119-1) [\[SWS\\_CORE\\_01251\]](#page-119-2) [\[SWS\\_CORE\\_01252\]](#page-119-3) [\[SWS\\_CORE\\_01253\]](#page-120-0) [\[SWS\\_CORE\\_01254\]](#page-120-1) [\[SWS\\_CORE\\_01255\]](#page-120-2) [\[SWS\\_CORE\\_01256\]](#page-121-0) [\[SWS\\_CORE\\_01257\]](#page-121-1) [\[SWS\\_CORE\\_01258\]](#page-121-2) [\[SWS\\_CORE\\_01259\]](#page-121-3) [\[SWS\\_CORE\\_01260\]](#page-122-0) [\[SWS\\_CORE\\_01261\]](#page-122-1) [\[SWS\\_CORE\\_01262\]](#page-122-2) [\[SWS\\_CORE\\_01263\]](#page-122-3) [\[SWS\\_CORE\\_01264\]](#page-123-0) [\[SWS\\_CORE\\_01265\]](#page-123-1) [\[SWS\\_CORE\\_01266\]](#page-123-2) [\[SWS\\_CORE\\_01267\]](#page-124-0) [\[SWS\\_CORE\\_01268\]](#page-124-1) [\[SWS\\_CORE\\_01269\]](#page-124-2) [\[SWS\\_CORE\\_01270\]](#page-124-3) [\[SWS\\_CORE\\_01271\]](#page-125-1) [\[SWS\\_CORE\\_01272\]](#page-125-2) [\[SWS\\_CORE\\_01280\]](#page-128-1) [\[SWS\\_CORE\\_01281\]](#page-128-2) [\[SWS\\_CORE\\_01282\]](#page-129-0) [\[SWS\\_CORE\\_01283\]](#page-130-1) [\[SWS\\_CORE\\_01284\]](#page-130-2)

4

**Number Heading**

[\[SWS\\_CORE\\_10300\]](#page-30-2) ErrorCode type properties [\[SWS\\_CORE\\_10400\]](#page-32-3) ErrorDomain type properties [\[SWS\\_CORE\\_10900\]](#page-35-2) Error condition enumeration type [\[SWS\\_CORE\\_10901\]](#page-35-3) Error condition enumeration naming [\[SWS\\_CORE\\_10902\]](#page-35-4) Error condition enumeration contents [\[SWS\\_CORE\\_10903\]](#page-35-5) Error condition enumeration numbers [\[SWS\\_CORE\\_10910\]](#page-35-6) ErrorDomain exception base type

[\[SWS\\_CORE\\_10930\]](#page-35-9) ErrorDomain subclass type [\[SWS\\_CORE\\_10931\]](#page-36-0) ErrorDomain subclass naming

[\[SWS\\_CORE\\_10911\]](#page-35-7) ErrorDomain exception base type naming [\[SWS\\_CORE\\_10912\]](#page-35-8) ErrorDomain exception type hierarchy

[\[SWS\\_CORE\\_10932\]](#page-36-1) ErrorDomain subclass non-extensibility

5

210 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01285\]](#page-129-1) [\[SWS\\_CORE\\_01290\]](#page-125-3) [\[SWS\\_CORE\\_01291\]](#page-126-0) [\[SWS\\_CORE\\_01292\]](#page-126-1) [\[SWS\\_CORE\\_01293\]](#page-126-2) [\[SWS\\_CORE\\_01294\]](#page-127-0) [\[SWS\\_CORE\\_01295\]](#page-127-1) [\[SWS\\_CORE\\_01980\]](#page-163-0) [\[SWS\\_CORE\\_01981\]](#page-164-1) [\[SWS\\_CORE\\_04023\]](#page-184-3) [\[SWS\\_CORE\\_04033\]](#page-185-4) [\[SWS\\_CORE\\_06237\]](#page-106-1) [\[SWS\\_CORE\\_06355\]](#page-115-3) [\[SWS\\_CORE\\_06356\]](#page-115-4) [\[SWS\\_CORE\\_06401\]](#page-164-2) [\[SWS\\_CORE\\_06411\]](#page-165-0) [\[SWS\\_CORE\\_06412\]](#page-165-1) [\[SWS\\_CORE\\_06413\]](#page-165-2) [\[SWS\\_CORE\\_06414\]](#page-165-3) [\[SWS\\_CORE\\_06431\]](#page-166-1) [\[SWS\\_CORE\\_06432\]](#page-166-2) [\[SWS\\_CORE\\_08022\]](#page-167-0) [\[SWS\\_CORE\\_08023\]](#page-167-1) [\[SWS\\_CORE\\_08024\]](#page-167-2) [\[SWS\\_CORE\\_08025\]](#page-168-2) [\[SWS\\_CORE\\_08081\]](#page-171-2) [\[SWS\\_CORE\\_08082\]](#page-171-3)

4

**Table C.4: Added Traceables in R20-11**

5

211 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_10933\]](#page-36-2) ErrorDomain subclass Errc symbol

[\[SWS\\_CORE\\_10953\]](#page-36-7) Throwing ErrorCodes as exceptions [\[SWS\\_CORE\\_10980\]](#page-37-2) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-37-6) MakeErrorCode overload signature

[\[SWS\\_CORE\\_10999\]](#page-34-2) Custom error domain scope

[\[SWS\\_CORE\\_11800\]](#page-46-5) SteadyClock type requirements

[\[SWS\\_CORE\\_12402\]](#page-40-1) "Noreturn" property for Abort

[\[SWS\\_CORE\\_12403\]](#page-40-2) Logging of Explicit Operation Abortion

[\[SWS\\_CORE\\_12406\]](#page-41-2) Final action with a returning AbortHandler [\[SWS\\_CORE\\_12407\]](#page-40-4) Thread-safety of Explicit Operation Abortion

[\[SWS\\_CORE\\_90002\]](#page-24-3) Prevent multiple inclusion of header file

[\[SWS\\_CORE\\_12405\]](#page-41-1) Final action without AbortHandler

[\[SWS\\_CORE\\_11200\]](#page-44-5) Array base behavior

[\[SWS\\_CORE\\_11801\]](#page-46-6) Epoch of SteadyClock

[\[SWS\\_CORE\\_12404\]](#page-40-3) AbortHandler invocation

[\[SWS\\_CORE\\_90001\]](#page-24-2) Include folder structure

<span id="page-210-0"></span>**C.2.2 Changed Traceables in R20-11**

[\[SWS\\_CORE\\_00010\]](#page-39-2) Error domain identifier

**Number Heading**

[\[SWS\\_CORE\\_90003\]](#page-25-0)

[\[SWS\\_CORE\\_00050\]](#page-190-0) [\[SWS\\_CORE\\_00051\]](#page-190-1) [\[SWS\\_CORE\\_00052\]](#page-191-1) [\[SWS\\_CORE\\_00110\]](#page-51-3) [\[SWS\\_CORE\\_00121\]](#page-51-4) [\[SWS\\_CORE\\_00122\]](#page-51-5)

[\[SWS\\_CORE\\_10934\]](#page-36-3) ErrorDomain subclass Exception symbol

[\[SWS\\_CORE\\_10951\]](#page-36-5) ErrorDomain subclass shortname retrieval [\[SWS\\_CORE\\_10952\]](#page-36-6) ErrorDomain subclass unique identifier retrieval

[\[SWS\\_CORE\\_10982\]](#page-37-4) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10950\]](#page-36-4) ErrorDomain subclass member function property

[\[SWS\\_CORE\\_10981\]](#page-37-3) ErrorDomain subclass accessor function naming

[\[SWS\\_CORE\\_10990\]](#page-37-5) MakeErrorCode overload for new error domains

4

5

212 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00123\]](#page-52-0) [\[SWS\\_CORE\\_00131\]](#page-52-1) [\[SWS\\_CORE\\_00132\]](#page-52-2) [\[SWS\\_CORE\\_00133\]](#page-53-0) [\[SWS\\_CORE\\_00134\]](#page-53-1) [\[SWS\\_CORE\\_00135\]](#page-52-3) [\[SWS\\_CORE\\_00136\]](#page-53-2) [\[SWS\\_CORE\\_00137\]](#page-53-3) [\[SWS\\_CORE\\_00138\]](#page-54-0) [\[SWS\\_CORE\\_00151\]](#page-54-1) [\[SWS\\_CORE\\_00152\]](#page-54-2) [\[SWS\\_CORE\\_00153\]](#page-54-3) [\[SWS\\_CORE\\_00154\]](#page-55-1) [\[SWS\\_CORE\\_00321\]](#page-97-1) [\[SWS\\_CORE\\_00322\]](#page-97-2) [\[SWS\\_CORE\\_00323\]](#page-97-3) [\[SWS\\_CORE\\_00325\]](#page-98-0) [\[SWS\\_CORE\\_00326\]](#page-98-1) [\[SWS\\_CORE\\_00327\]](#page-99-0) [\[SWS\\_CORE\\_00328\]](#page-99-1) [\[SWS\\_CORE\\_00329\]](#page-100-0) [\[SWS\\_CORE\\_00330\]](#page-100-1) [\[SWS\\_CORE\\_00331\]](#page-100-2) [\[SWS\\_CORE\\_00332\]](#page-101-0) [\[SWS\\_CORE\\_00333\]](#page-98-2) [\[SWS\\_CORE\\_00334\]](#page-97-4) [\[SWS\\_CORE\\_00335\]](#page-98-3) [\[SWS\\_CORE\\_00336\]](#page-99-2) [\[SWS\\_CORE\\_00340\]](#page-107-1) [\[SWS\\_CORE\\_00341\]](#page-107-2) [\[SWS\\_CORE\\_00342\]](#page-108-0) [\[SWS\\_CORE\\_00343\]](#page-108-1) [\[SWS\\_CORE\\_00344\]](#page-109-0) [\[SWS\\_CORE\\_00345\]](#page-109-1) [\[SWS\\_CORE\\_00346\]](#page-110-0) [\[SWS\\_CORE\\_00349\]](#page-108-2) [\[SWS\\_CORE\\_00350\]](#page-108-3) [\[SWS\\_CORE\\_00351\]](#page-109-2) [\[SWS\\_CORE\\_00352\]](#page-109-3)

4

5

213 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00353\]](#page-110-1) [\[SWS\\_CORE\\_00354\]](#page-110-2) [\[SWS\\_CORE\\_00361\]](#page-96-2) [\[SWS\\_CORE\\_00400\]](#page-92-2) [\[SWS\\_CORE\\_00411\]](#page-93-2) [\[SWS\\_CORE\\_00412\]](#page-93-3) [\[SWS\\_CORE\\_00421\]](#page-93-4) [\[SWS\\_CORE\\_00431\]](#page-94-0) [\[SWS\\_CORE\\_00432\]](#page-94-1) [\[SWS\\_CORE\\_00441\]](#page-94-2) [\[SWS\\_CORE\\_00442\]](#page-94-3) [\[SWS\\_CORE\\_00443\]](#page-95-1) [\[SWS\\_CORE\\_00444\]](#page-95-2) [\[SWS\\_CORE\\_00480\]](#page-95-3) [\[SWS\\_CORE\\_00490\]](#page-96-3) [\[SWS\\_CORE\\_00501\]](#page-55-2) [\[SWS\\_CORE\\_00512\]](#page-56-0) [\[SWS\\_CORE\\_00513\]](#page-56-1) [\[SWS\\_CORE\\_00514\]](#page-56-2) [\[SWS\\_CORE\\_00515\]](#page-57-0) [\[SWS\\_CORE\\_00516\]](#page-57-1) [\[SWS\\_CORE\\_00518\]](#page-57-2) [\[SWS\\_CORE\\_00519\]](#page-57-3) [\[SWS\\_CORE\\_00571\]](#page-58-1) [\[SWS\\_CORE\\_00572\]](#page-58-2) [\[SWS\\_CORE\\_00601\]](#page-59-1) [\[SWS\\_CORE\\_00611\]](#page-59-2) [\[SWS\\_CORE\\_00612\]](#page-60-0) [\[SWS\\_CORE\\_00613\]](#page-60-1) [\[SWS\\_CORE\\_00701\]](#page-61-3) [\[SWS\\_CORE\\_00711\]](#page-62-0) [\[SWS\\_CORE\\_00712\]](#page-62-1) [\[SWS\\_CORE\\_00721\]](#page-62-2) [\[SWS\\_CORE\\_00722\]](#page-62-3) [\[SWS\\_CORE\\_00723\]](#page-63-0) [\[SWS\\_CORE\\_00724\]](#page-63-1) [\[SWS\\_CORE\\_00725\]](#page-63-2) [\[SWS\\_CORE\\_00726\]](#page-63-3) [\[SWS\\_CORE\\_00727\]](#page-64-0)

4

5

214 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00731\]](#page-64-1) [\[SWS\\_CORE\\_00732\]](#page-64-2) [\[SWS\\_CORE\\_00733\]](#page-64-3) [\[SWS\\_CORE\\_00734\]](#page-65-0) [\[SWS\\_CORE\\_00735\]](#page-65-1) [\[SWS\\_CORE\\_00736\]](#page-65-2) [\[SWS\\_CORE\\_00741\]](#page-66-0) [\[SWS\\_CORE\\_00742\]](#page-66-1) [\[SWS\\_CORE\\_00743\]](#page-66-2) [\[SWS\\_CORE\\_00744\]](#page-67-0) [\[SWS\\_CORE\\_00745\]](#page-67-1) [\[SWS\\_CORE\\_00751\]](#page-67-2) [\[SWS\\_CORE\\_00752\]](#page-67-3) [\[SWS\\_CORE\\_00753\]](#page-68-0) [\[SWS\\_CORE\\_00754\]](#page-68-1) [\[SWS\\_CORE\\_00755\]](#page-69-0) [\[SWS\\_CORE\\_00756\]](#page-69-1) [\[SWS\\_CORE\\_00757\]](#page-69-2) [\[SWS\\_CORE\\_00758\]](#page-69-3) [\[SWS\\_CORE\\_00759\]](#page-68-2) [\[SWS\\_CORE\\_00761\]](#page-71-0) [\[SWS\\_CORE\\_00762\]](#page-71-1) [\[SWS\\_CORE\\_00763\]](#page-71-2) [\[SWS\\_CORE\\_00765\]](#page-72-1) [\[SWS\\_CORE\\_00766\]](#page-72-2) [\[SWS\\_CORE\\_00767\]](#page-73-0) [\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769\]](#page-73-2) [\[SWS\\_CORE\\_00780\]](#page-84-1) [\[SWS\\_CORE\\_00781\]](#page-84-2) [\[SWS\\_CORE\\_00782\]](#page-84-3) [\[SWS\\_CORE\\_00783\]](#page-85-0) [\[SWS\\_CORE\\_00784\]](#page-85-1) [\[SWS\\_CORE\\_00785\]](#page-85-2) [\[SWS\\_CORE\\_00786\]](#page-86-0) [\[SWS\\_CORE\\_00787\]](#page-86-1) [\[SWS\\_CORE\\_00788\]](#page-87-0) [\[SWS\\_CORE\\_00789\]](#page-87-1) [\[SWS\\_CORE\\_00796\]](#page-87-2)

4

**Number Heading**

[\[SWS\\_CORE\\_01390\]](#page-131-1) Global operator== for Vector [\[SWS\\_CORE\\_01391\]](#page-131-2) Global operator!= for Vector [\[SWS\\_CORE\\_01392\]](#page-132-0) Global operator< for Vector [\[SWS\\_CORE\\_01393\]](#page-132-1) Global operator<= for Vector [\[SWS\\_CORE\\_01394\]](#page-132-2) Global operator> for Vector [\[SWS\\_CORE\\_01395\]](#page-133-1) Global operator>= for Vector

5

215 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01900\]](#page-146-0) [\[SWS\\_CORE\\_01901\]](#page-146-1)

[\[SWS\\_CORE\\_00801\]](#page-74-1) [\[SWS\\_CORE\\_00811\]](#page-74-2) [\[SWS\\_CORE\\_00812\]](#page-75-0) [\[SWS\\_CORE\\_00821\]](#page-75-1) [\[SWS\\_CORE\\_00823\]](#page-75-2) [\[SWS\\_CORE\\_00824\]](#page-75-3) [\[SWS\\_CORE\\_00825\]](#page-76-0) [\[SWS\\_CORE\\_00826\]](#page-76-1) [\[SWS\\_CORE\\_00827\]](#page-76-2) [\[SWS\\_CORE\\_00831\]](#page-76-3) [\[SWS\\_CORE\\_00834\]](#page-77-0) [\[SWS\\_CORE\\_00835\]](#page-77-1) [\[SWS\\_CORE\\_00836\]](#page-77-2) [\[SWS\\_CORE\\_00841\]](#page-77-3) [\[SWS\\_CORE\\_00842\]](#page-78-0) [\[SWS\\_CORE\\_00843\]](#page-78-1) [\[SWS\\_CORE\\_00844\]](#page-78-2) [\[SWS\\_CORE\\_00845\]](#page-79-0) [\[SWS\\_CORE\\_00851\]](#page-79-1) [\[SWS\\_CORE\\_00852\]](#page-79-2) [\[SWS\\_CORE\\_00853\]](#page-80-0) [\[SWS\\_CORE\\_00855\]](#page-80-1) [\[SWS\\_CORE\\_00857\]](#page-80-2) [\[SWS\\_CORE\\_00858\]](#page-80-3) [\[SWS\\_CORE\\_00861\]](#page-81-0) [\[SWS\\_CORE\\_00863\]](#page-81-1) [\[SWS\\_CORE\\_00865\]](#page-82-1) [\[SWS\\_CORE\\_00866\]](#page-82-2) [\[SWS\\_CORE\\_00867\]](#page-83-0) [\[SWS\\_CORE\\_01201\]](#page-115-2) [\[SWS\\_CORE\\_01296\]](#page-127-2)

4

5

216 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_01911\]](#page-146-2) [\[SWS\\_CORE\\_01912\]](#page-146-3) [SWS\_CORE\_01913] [\[SWS\\_CORE\\_01914\]](#page-147-0) [\[SWS\\_CORE\\_01915\]](#page-147-1) [\[SWS\\_CORE\\_01916\]](#page-148-0) [\[SWS\\_CORE\\_01917\]](#page-148-1) [\[SWS\\_CORE\\_01918\]](#page-149-0) [\[SWS\\_CORE\\_01919\]](#page-149-1) [\[SWS\\_CORE\\_01920\]](#page-149-2) [\[SWS\\_CORE\\_01921\]](#page-147-2) [\[SWS\\_CORE\\_01931\]](#page-150-0) [\[SWS\\_CORE\\_01941\]](#page-150-1) [\[SWS\\_CORE\\_01942\]](#page-150-2) [\[SWS\\_CORE\\_01943\]](#page-150-3) [\[SWS\\_CORE\\_01944\]](#page-151-0) [\[SWS\\_CORE\\_01945\]](#page-152-0) [\[SWS\\_CORE\\_01946\]](#page-152-1) [\[SWS\\_CORE\\_01947\]](#page-153-0) [\[SWS\\_CORE\\_01948\]](#page-153-1) [\[SWS\\_CORE\\_01949\]](#page-154-0) [\[SWS\\_CORE\\_01950\]](#page-154-1) [\[SWS\\_CORE\\_01951\]](#page-154-2) [\[SWS\\_CORE\\_01952\]](#page-155-0) [\[SWS\\_CORE\\_01961\]](#page-155-1) [\[SWS\\_CORE\\_01962\]](#page-155-2) [\[SWS\\_CORE\\_01963\]](#page-156-0) [\[SWS\\_CORE\\_01964\]](#page-156-1) [\[SWS\\_CORE\\_01965\]](#page-156-2) [\[SWS\\_CORE\\_01966\]](#page-157-0) [\[SWS\\_CORE\\_01967\]](#page-157-1) [\[SWS\\_CORE\\_01968\]](#page-157-2) [\[SWS\\_CORE\\_01969\]](#page-158-1) [\[SWS\\_CORE\\_01970\]](#page-158-2) [\[SWS\\_CORE\\_01971\]](#page-159-1) [\[SWS\\_CORE\\_01972\]](#page-159-2) [\[SWS\\_CORE\\_01973\]](#page-159-3) [\[SWS\\_CORE\\_01974\]](#page-160-0) [\[SWS\\_CORE\\_01975\]](#page-160-1)

4

**Number Heading**

[\[SWS\\_CORE\\_03303\]](#page-137-3) Constructor from implicit StringView [\[SWS\\_CORE\\_03306\]](#page-139-1) Assignment from implicit StringView [\[SWS\\_CORE\\_03309\]](#page-139-2) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-141-1) Replacement with implicit StringView

[\[SWS\\_CORE\\_03323\]](#page-144-2) Comparison of subsequence with a subsequence of a StringView

5

217 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_03311\]](#page-140-1) Insertion of implicit StringView

[\[SWS\\_CORE\\_01976\]](#page-160-2) [\[SWS\\_CORE\\_01977\]](#page-161-0) [\[SWS\\_CORE\\_01978\]](#page-161-1) [\[SWS\\_CORE\\_01979\]](#page-161-2) [\[SWS\\_CORE\\_01990\]](#page-162-0) [\[SWS\\_CORE\\_01991\]](#page-162-1) [\[SWS\\_CORE\\_01992\]](#page-162-2) [\[SWS\\_CORE\\_01993\]](#page-163-1) [\[SWS\\_CORE\\_01994\]](#page-163-2)

[\[SWS\\_CORE\\_04011\]](#page-183-2) [\[SWS\\_CORE\\_04012\]](#page-183-3) [\[SWS\\_CORE\\_04013\]](#page-183-4) [\[SWS\\_CORE\\_04021\]](#page-184-1) [\[SWS\\_CORE\\_04022\]](#page-184-2) [\[SWS\\_CORE\\_04031\]](#page-185-2) [\[SWS\\_CORE\\_04032\]](#page-185-3) [\[SWS\\_CORE\\_04110\]](#page-186-0) [\[SWS\\_CORE\\_04111\]](#page-186-1) [\[SWS\\_CORE\\_04112\]](#page-186-2) [\[SWS\\_CORE\\_04113\]](#page-187-0) [\[SWS\\_CORE\\_04120\]](#page-187-1) [\[SWS\\_CORE\\_04121\]](#page-187-2) [\[SWS\\_CORE\\_04130\]](#page-188-0) [\[SWS\\_CORE\\_04131\]](#page-188-1) [\[SWS\\_CORE\\_04132\]](#page-188-2) [\[SWS\\_CORE\\_04200\]](#page-182-2) [\[SWS\\_CORE\\_05200\]](#page-88-3) [\[SWS\\_CORE\\_05211\]](#page-88-4) [\[SWS\\_CORE\\_05212\]](#page-88-5) [\[SWS\\_CORE\\_05221\]](#page-89-1) [\[SWS\\_CORE\\_05231\]](#page-89-2) [\[SWS\\_CORE\\_05232\]](#page-89-3) [\[SWS\\_CORE\\_05241\]](#page-90-0)

4

5

218 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_05242\]](#page-90-1) [\[SWS\\_CORE\\_05243\]](#page-90-2) [\[SWS\\_CORE\\_05244\]](#page-90-3) [\[SWS\\_CORE\\_05280\]](#page-91-2) [\[SWS\\_CORE\\_05290\]](#page-91-3) [\[SWS\\_CORE\\_06221\]](#page-102-1) [\[SWS\\_CORE\\_06222\]](#page-102-2) [\[SWS\\_CORE\\_06223\]](#page-103-0) [\[SWS\\_CORE\\_06225\]](#page-103-1) [\[SWS\\_CORE\\_06226\]](#page-104-0) [\[SWS\\_CORE\\_06227\]](#page-104-1) [\[SWS\\_CORE\\_06228\]](#page-105-0) [\[SWS\\_CORE\\_06229\]](#page-105-1) [\[SWS\\_CORE\\_06230\]](#page-105-2) [\[SWS\\_CORE\\_06231\]](#page-106-0) [\[SWS\\_CORE\\_06232\]](#page-107-3) [\[SWS\\_CORE\\_06233\]](#page-103-2) [\[SWS\\_CORE\\_06234\]](#page-102-3) [\[SWS\\_CORE\\_06235\]](#page-103-3) [\[SWS\\_CORE\\_06236\]](#page-104-2) [\[SWS\\_CORE\\_06340\]](#page-111-3) [\[SWS\\_CORE\\_06341\]](#page-112-0) [\[SWS\\_CORE\\_06342\]](#page-112-1) [\[SWS\\_CORE\\_06343\]](#page-113-0) [\[SWS\\_CORE\\_06344\]](#page-113-1) [\[SWS\\_CORE\\_06345\]](#page-114-0) [\[SWS\\_CORE\\_06349\]](#page-112-2) [\[SWS\\_CORE\\_06350\]](#page-112-3) [\[SWS\\_CORE\\_06351\]](#page-113-2) [\[SWS\\_CORE\\_06352\]](#page-113-3) [\[SWS\\_CORE\\_06353\]](#page-114-1) [\[SWS\\_CORE\\_06354\]](#page-114-2) [\[SWS\\_CORE\\_08001\]](#page-166-3) [\[SWS\\_CORE\\_08021\]](#page-166-4) [\[SWS\\_CORE\\_08029\]](#page-168-0) [\[SWS\\_CORE\\_08032\]](#page-168-1) [\[SWS\\_CORE\\_08041\]](#page-170-0) [\[SWS\\_CORE\\_08042\]](#page-169-0) [\[SWS\\_CORE\\_08043\]](#page-169-1)

4

**Table C.5: Changed Traceables in R20-11**

<span id="page-218-1"></span>**C.3 Specification Item History of this document compared to**

5

219 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

<span id="page-218-0"></span>**C.2.3 Deleted Traceables in R20-11**

**AUTOSAR R19-03.**

<span id="page-218-2"></span>**C.3.1 Added Traceables in R19-11**

[\[SWS\\_CORE\\_00003\]](#page-29-3) Handling of Violations [\[SWS\\_CORE\\_00004\]](#page-29-4) Handling of Corruptions

[\[SWS\\_CORE\\_00014\]](#page-39-5) The Core error domain

[\[SWS\\_CORE\\_00005\]](#page-29-5) Handling of failed default allocations

**Number Heading**

[\[SWS\\_CORE\\_00050\]](#page-190-0) [\[SWS\\_CORE\\_00051\]](#page-190-1) [\[SWS\\_CORE\\_00052\]](#page-191-1) [\[SWS\\_CORE\\_00131\]](#page-52-1) [\[SWS\\_CORE\\_00132\]](#page-52-2) [\[SWS\\_CORE\\_00133\]](#page-53-0) [\[SWS\\_CORE\\_00134\]](#page-53-1) [\[SWS\\_CORE\\_00135\]](#page-52-3) [\[SWS\\_CORE\\_00136\]](#page-53-2) [\[SWS\\_CORE\\_00137\]](#page-53-3) [\[SWS\\_CORE\\_00138\]](#page-54-0) [\[SWS\\_CORE\\_00151\]](#page-54-1)

[\[SWS\\_CORE\\_10109\]](#page-48-9) Equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-48-10) Non-equality comparison for ara::core::Byte

[\[SWS\\_CORE\\_08044\]](#page-169-2) [\[SWS\\_CORE\\_08045\]](#page-170-1) [\[SWS\\_CORE\\_08046\]](#page-170-2) [\[SWS\\_CORE\\_10001\]](#page-189-2) [\[SWS\\_CORE\\_10002\]](#page-189-3)

none

4

5

220 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00152\]](#page-54-2) [\[SWS\\_CORE\\_00153\]](#page-54-3) [\[SWS\\_CORE\\_00154\]](#page-55-1) [\[SWS\\_CORE\\_00322\]](#page-97-2) [\[SWS\\_CORE\\_00323\]](#page-97-3) [\[SWS\\_CORE\\_00325\]](#page-98-0) [\[SWS\\_CORE\\_00326\]](#page-98-1) [\[SWS\\_CORE\\_00327\]](#page-99-0) [\[SWS\\_CORE\\_00328\]](#page-99-1) [\[SWS\\_CORE\\_00329\]](#page-100-0) [\[SWS\\_CORE\\_00330\]](#page-100-1) [\[SWS\\_CORE\\_00331\]](#page-100-2) [\[SWS\\_CORE\\_00332\]](#page-101-0) [\[SWS\\_CORE\\_00333\]](#page-98-2) [\[SWS\\_CORE\\_00334\]](#page-97-4) [\[SWS\\_CORE\\_00335\]](#page-98-3) [\[SWS\\_CORE\\_00336\]](#page-99-2) [\[SWS\\_CORE\\_00341\]](#page-107-2) [\[SWS\\_CORE\\_00342\]](#page-108-0) [\[SWS\\_CORE\\_00343\]](#page-108-1) [\[SWS\\_CORE\\_00344\]](#page-109-0) [\[SWS\\_CORE\\_00345\]](#page-109-1) [\[SWS\\_CORE\\_00346\]](#page-110-0) [\[SWS\\_CORE\\_00349\]](#page-108-2) [\[SWS\\_CORE\\_00350\]](#page-108-3) [\[SWS\\_CORE\\_00351\]](#page-109-2) [\[SWS\\_CORE\\_00352\]](#page-109-3) [\[SWS\\_CORE\\_00353\]](#page-110-1) [\[SWS\\_CORE\\_00354\]](#page-110-2) [\[SWS\\_CORE\\_00412\]](#page-93-3) [\[SWS\\_CORE\\_00441\]](#page-94-2) [\[SWS\\_CORE\\_00442\]](#page-94-3) [\[SWS\\_CORE\\_00443\]](#page-95-1) [\[SWS\\_CORE\\_00444\]](#page-95-2) [\[SWS\\_CORE\\_00480\]](#page-95-3) [\[SWS\\_CORE\\_00490\]](#page-96-3) [\[SWS\\_CORE\\_00512\]](#page-56-0) [\[SWS\\_CORE\\_00513\]](#page-56-1) [\[SWS\\_CORE\\_00514\]](#page-56-2)

4

5

221 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00515\]](#page-57-0) [\[SWS\\_CORE\\_00516\]](#page-57-1) [\[SWS\\_CORE\\_00518\]](#page-57-2) [\[SWS\\_CORE\\_00519\]](#page-57-3) [\[SWS\\_CORE\\_00571\]](#page-58-1) [\[SWS\\_CORE\\_00572\]](#page-58-2) [\[SWS\\_CORE\\_00611\]](#page-59-2) [\[SWS\\_CORE\\_00612\]](#page-60-0) [\[SWS\\_CORE\\_00613\]](#page-60-1) [\[SWS\\_CORE\\_00721\]](#page-62-2) [\[SWS\\_CORE\\_00722\]](#page-62-3) [\[SWS\\_CORE\\_00723\]](#page-63-0) [\[SWS\\_CORE\\_00724\]](#page-63-1) [\[SWS\\_CORE\\_00725\]](#page-63-2) [\[SWS\\_CORE\\_00726\]](#page-63-3) [\[SWS\\_CORE\\_00727\]](#page-64-0) [\[SWS\\_CORE\\_00731\]](#page-64-1) [\[SWS\\_CORE\\_00732\]](#page-64-2) [\[SWS\\_CORE\\_00733\]](#page-64-3) [\[SWS\\_CORE\\_00734\]](#page-65-0) [\[SWS\\_CORE\\_00735\]](#page-65-1) [\[SWS\\_CORE\\_00736\]](#page-65-2) [\[SWS\\_CORE\\_00741\]](#page-66-0) [\[SWS\\_CORE\\_00742\]](#page-66-1) [\[SWS\\_CORE\\_00743\]](#page-66-2) [\[SWS\\_CORE\\_00744\]](#page-67-0) [\[SWS\\_CORE\\_00745\]](#page-67-1) [\[SWS\\_CORE\\_00751\]](#page-67-2) [\[SWS\\_CORE\\_00752\]](#page-67-3) [\[SWS\\_CORE\\_00753\]](#page-68-0) [\[SWS\\_CORE\\_00754\]](#page-68-1) [\[SWS\\_CORE\\_00755\]](#page-69-0) [\[SWS\\_CORE\\_00756\]](#page-69-1) [\[SWS\\_CORE\\_00757\]](#page-69-2) [\[SWS\\_CORE\\_00758\]](#page-69-3) [\[SWS\\_CORE\\_00759\]](#page-68-2) [\[SWS\\_CORE\\_00761\]](#page-71-0) [\[SWS\\_CORE\\_00762\]](#page-71-1) [\[SWS\\_CORE\\_00763\]](#page-71-2)

4

5

222 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00765\]](#page-72-1) [\[SWS\\_CORE\\_00766\]](#page-72-2) [\[SWS\\_CORE\\_00767\]](#page-73-0) [\[SWS\\_CORE\\_00768\]](#page-73-1) [\[SWS\\_CORE\\_00769\]](#page-73-2) [\[SWS\\_CORE\\_00780\]](#page-84-1) [\[SWS\\_CORE\\_00781\]](#page-84-2) [\[SWS\\_CORE\\_00782\]](#page-84-3) [\[SWS\\_CORE\\_00783\]](#page-85-0) [\[SWS\\_CORE\\_00784\]](#page-85-1) [\[SWS\\_CORE\\_00785\]](#page-85-2) [\[SWS\\_CORE\\_00786\]](#page-86-0) [\[SWS\\_CORE\\_00787\]](#page-86-1) [\[SWS\\_CORE\\_00788\]](#page-87-0) [\[SWS\\_CORE\\_00789\]](#page-87-1) [\[SWS\\_CORE\\_00796\]](#page-87-2) [\[SWS\\_CORE\\_00821\]](#page-75-1) [\[SWS\\_CORE\\_00823\]](#page-75-2) [\[SWS\\_CORE\\_00824\]](#page-75-3) [\[SWS\\_CORE\\_00825\]](#page-76-0) [\[SWS\\_CORE\\_00826\]](#page-76-1) [\[SWS\\_CORE\\_00827\]](#page-76-2) [\[SWS\\_CORE\\_00831\]](#page-76-3) [\[SWS\\_CORE\\_00834\]](#page-77-0) [\[SWS\\_CORE\\_00835\]](#page-77-1) [\[SWS\\_CORE\\_00836\]](#page-77-2) [\[SWS\\_CORE\\_00841\]](#page-77-3) [\[SWS\\_CORE\\_00842\]](#page-78-0) [\[SWS\\_CORE\\_00843\]](#page-78-1) [\[SWS\\_CORE\\_00844\]](#page-78-2) [\[SWS\\_CORE\\_00845\]](#page-79-0) [\[SWS\\_CORE\\_00851\]](#page-79-1) [\[SWS\\_CORE\\_00852\]](#page-79-2) [\[SWS\\_CORE\\_00853\]](#page-80-0) [\[SWS\\_CORE\\_00855\]](#page-80-1) [\[SWS\\_CORE\\_00857\]](#page-80-2) [\[SWS\\_CORE\\_00858\]](#page-80-3) [\[SWS\\_CORE\\_00861\]](#page-81-0) [\[SWS\\_CORE\\_00863\]](#page-81-1)

4

5

223 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00865\]](#page-82-1) [\[SWS\\_CORE\\_00866\]](#page-82-2) [\[SWS\\_CORE\\_00867\]](#page-83-0) [\[SWS\\_CORE\\_01941\]](#page-150-1) [\[SWS\\_CORE\\_01942\]](#page-150-2) [\[SWS\\_CORE\\_01943\]](#page-150-3) [\[SWS\\_CORE\\_01944\]](#page-151-0) [\[SWS\\_CORE\\_01945\]](#page-152-0) [\[SWS\\_CORE\\_01946\]](#page-152-1) [\[SWS\\_CORE\\_01947\]](#page-153-0) [\[SWS\\_CORE\\_01948\]](#page-153-1) [\[SWS\\_CORE\\_01949\]](#page-154-0) [\[SWS\\_CORE\\_01950\]](#page-154-1) [\[SWS\\_CORE\\_01951\]](#page-154-2) [\[SWS\\_CORE\\_01952\]](#page-155-0) [\[SWS\\_CORE\\_01961\]](#page-155-1) [\[SWS\\_CORE\\_01962\]](#page-155-2) [\[SWS\\_CORE\\_01963\]](#page-156-0) [\[SWS\\_CORE\\_01964\]](#page-156-1) [\[SWS\\_CORE\\_01965\]](#page-156-2) [\[SWS\\_CORE\\_01966\]](#page-157-0) [\[SWS\\_CORE\\_01967\]](#page-157-1) [\[SWS\\_CORE\\_01968\]](#page-157-2) [\[SWS\\_CORE\\_01969\]](#page-158-1) [\[SWS\\_CORE\\_01970\]](#page-158-2) [\[SWS\\_CORE\\_01971\]](#page-159-1) [\[SWS\\_CORE\\_01972\]](#page-159-2) [\[SWS\\_CORE\\_01973\]](#page-159-3) [\[SWS\\_CORE\\_01974\]](#page-160-0) [\[SWS\\_CORE\\_01975\]](#page-160-1) [\[SWS\\_CORE\\_01976\]](#page-160-2) [\[SWS\\_CORE\\_01977\]](#page-161-0) [\[SWS\\_CORE\\_01978\]](#page-161-1) [\[SWS\\_CORE\\_01979\]](#page-161-2) [\[SWS\\_CORE\\_01990\]](#page-162-0) [\[SWS\\_CORE\\_01991\]](#page-162-1) [\[SWS\\_CORE\\_01992\]](#page-162-2) [\[SWS\\_CORE\\_01993\]](#page-163-1) [\[SWS\\_CORE\\_01994\]](#page-163-2)

4

5

224 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_04012\]](#page-183-3) [\[SWS\\_CORE\\_04022\]](#page-184-2) [\[SWS\\_CORE\\_04032\]](#page-185-3) [\[SWS\\_CORE\\_04110\]](#page-186-0) [\[SWS\\_CORE\\_04111\]](#page-186-1) [\[SWS\\_CORE\\_04112\]](#page-186-2) [\[SWS\\_CORE\\_04113\]](#page-187-0) [\[SWS\\_CORE\\_04120\]](#page-187-1) [\[SWS\\_CORE\\_04121\]](#page-187-2) [\[SWS\\_CORE\\_04130\]](#page-188-0) [\[SWS\\_CORE\\_04131\]](#page-188-1) [\[SWS\\_CORE\\_04132\]](#page-188-2) [\[SWS\\_CORE\\_04200\]](#page-182-2) [\[SWS\\_CORE\\_05200\]](#page-88-3) [\[SWS\\_CORE\\_05211\]](#page-88-4) [\[SWS\\_CORE\\_05212\]](#page-88-5) [\[SWS\\_CORE\\_05221\]](#page-89-1) [\[SWS\\_CORE\\_05231\]](#page-89-2) [\[SWS\\_CORE\\_05232\]](#page-89-3) [\[SWS\\_CORE\\_05241\]](#page-90-0) [\[SWS\\_CORE\\_05242\]](#page-90-1) [\[SWS\\_CORE\\_05243\]](#page-90-2) [\[SWS\\_CORE\\_05244\]](#page-90-3) [\[SWS\\_CORE\\_05280\]](#page-91-2) [\[SWS\\_CORE\\_05290\]](#page-91-3) [\[SWS\\_CORE\\_06221\]](#page-102-1) [\[SWS\\_CORE\\_06222\]](#page-102-2) [\[SWS\\_CORE\\_06223\]](#page-103-0) [\[SWS\\_CORE\\_06225\]](#page-103-1) [\[SWS\\_CORE\\_06226\]](#page-104-0) [\[SWS\\_CORE\\_06227\]](#page-104-1) [\[SWS\\_CORE\\_06228\]](#page-105-0) [\[SWS\\_CORE\\_06229\]](#page-105-1) [\[SWS\\_CORE\\_06230\]](#page-105-2) [\[SWS\\_CORE\\_06231\]](#page-106-0) [\[SWS\\_CORE\\_06232\]](#page-107-3) [\[SWS\\_CORE\\_06233\]](#page-103-2) [\[SWS\\_CORE\\_06234\]](#page-102-3)

[\[SWS\\_CORE\\_03000\]](#page-137-0) BasicString type

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-48-0) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-48-1) Size of type ara::core::Byte

[\[SWS\\_CORE\\_10102\]](#page-48-2) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-48-3) Creation of ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-48-5) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-48-6) Implicit conversion from other types [\[SWS\\_CORE\\_10107\]](#page-48-7) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-48-8) Conversion to unsigned char

[\[SWS\\_CORE\\_10104\]](#page-48-4) Default-constructed ara::core::Byte instances

[\[SWS\\_CORE\\_10109\]](#page-48-9) Equality comparison for byte ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-48-10) Non-equality comparison for byte ara::core::Byte

[\[SWS\\_CORE\\_10200\]](#page-42-3) Valid InstanceSpecifier representations

[\[SWS\\_CORE\\_10202\]](#page-43-4) Construction of InstanceSpecifier objects

**Table C.6: Added Traceables in R19-11**

225 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_10201\]](#page-42-4) Validation of meta-model paths

[\[SWS\\_CORE\\_06235\]](#page-103-3) [\[SWS\\_CORE\\_06236\]](#page-104-2) [\[SWS\\_CORE\\_06340\]](#page-111-3) [\[SWS\\_CORE\\_06341\]](#page-112-0) [\[SWS\\_CORE\\_06342\]](#page-112-1) [\[SWS\\_CORE\\_06343\]](#page-113-0) [\[SWS\\_CORE\\_06344\]](#page-113-1) [\[SWS\\_CORE\\_06345\]](#page-114-0) [\[SWS\\_CORE\\_06349\]](#page-112-2) [\[SWS\\_CORE\\_06350\]](#page-112-3) [\[SWS\\_CORE\\_06351\]](#page-113-2) [\[SWS\\_CORE\\_06352\]](#page-113-3) [\[SWS\\_CORE\\_06353\]](#page-114-1) [\[SWS\\_CORE\\_06354\]](#page-114-2) [\[SWS\\_CORE\\_08021\]](#page-166-4) [\[SWS\\_CORE\\_08029\]](#page-168-0) [\[SWS\\_CORE\\_08032\]](#page-168-1) [\[SWS\\_CORE\\_08041\]](#page-170-0) [\[SWS\\_CORE\\_08042\]](#page-169-0) [\[SWS\\_CORE\\_08043\]](#page-169-1) [\[SWS\\_CORE\\_08044\]](#page-169-2) [\[SWS\\_CORE\\_08045\]](#page-170-1) [\[SWS\\_CORE\\_08046\]](#page-170-2) [\[SWS\\_CORE\\_10001\]](#page-189-2) [\[SWS\\_CORE\\_10002\]](#page-189-3)

<span id="page-225-0"></span>**C.3.2 Changed Traceables in R19-11**

[\[SWS\\_CORE\\_00002\]](#page-29-2) Handling of Errors

[\[SWS\\_CORE\\_03001\]](#page-145-1) String type

[\[SWS\\_CORE\\_00040\]](#page-43-3) Errors originating from C++ standard classes

[\[SWS\\_CORE\\_03296\]](#page-145-2) swap overload for BasicString [\[SWS\\_CORE\\_03301\]](#page-141-0) Implicit conversion to StringView [\[SWS\\_CORE\\_03302\]](#page-137-2) Constructor from StringView

[\[SWS\\_CORE\\_03304\]](#page-138-0) operator= from StringView [\[SWS\\_CORE\\_03305\]](#page-139-0) Assignment from StringView

[\[SWS\\_CORE\\_03307\]](#page-138-1) operator+ from StringView [\[SWS\\_CORE\\_03308\]](#page-138-2) Concatenation of StringView

[\[SWS\\_CORE\\_03310\]](#page-140-0) Insertion of StringView

[\[SWS\\_CORE\\_03303\]](#page-137-3) Constructor from implicit StringView

[\[SWS\\_CORE\\_03306\]](#page-139-1) Assignment from implicit StringView

[\[SWS\\_CORE\\_03309\]](#page-139-2) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-141-1) Replacement with implicit StringView

[\[SWS\\_CORE\\_03314\]](#page-141-2) Replacement of iterator range with StringView

[\[SWS\\_CORE\\_03317\]](#page-142-2) Forward-find of character set within a StringView [\[SWS\\_CORE\\_03318\]](#page-143-0) Reverse-find of character set within a StringView [\[SWS\\_CORE\\_03319\]](#page-143-1) Forward-find of character set not within a StringView [\[SWS\\_CORE\\_03320\]](#page-143-2) Reverse-find of character set not within a StringView

[\[SWS\\_CORE\\_03322\]](#page-144-1) Comparison of subsequence with a StringView

[\[SWS\\_CORE\\_03323\]](#page-144-2) Comparison of subsequence with a subsequence of a StringView

**Table C.7: Changed Traceables in R19-11**

**Table C.8: Deleted Traceables in R19-11**

226 of 226 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_03311\]](#page-140-1) Insertion of implicit StringView [\[SWS\\_CORE\\_03312\]](#page-140-2) Replacement with StringView

[\[SWS\\_CORE\\_03315\]](#page-142-0) Forward-find a StringView [\[SWS\\_CORE\\_03316\]](#page-142-1) Reverse-find a StringView

[\[SWS\\_CORE\\_03321\]](#page-144-0) Comparison with a StringView

<span id="page-225-1"></span>**C.3.3 Deleted Traceables in R19-11**

[SWS\_CORE\_00001] Handling of Fatal Errors [SWS\_CORE\_00012] The POSIX error domain

**Number Heading**

**Number Heading**