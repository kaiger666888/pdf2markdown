• Add spec items for error handling

ScaleLinearAndTexttable, taken over

SWS\_CommunicationManagement • Refine scope of ara::core::Initialize

• Align Span with std::span from the

• Reduce requirements imposed on

• Rename document into "Adaptive

• Adapt some APIs to C++14's enhanced capabilities

definitions

from

• Add specifications for

C++20 standard

Platform Core"

handling Violations

**Document Title** Specification of Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 903

Platform Core

**Document Change History**

1 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

• Add specifications about "Explicit

• Add specification about reserved

• Add section about async signal

• Extend error domain scope with vendor-defined error domains • Add specifications about defining

• Various extensions and fixes to the

• Rename document into "Adaptive

• Rework error handling definitions • Add specifications of BasicString and

Byte, and add overloads and template specializations for ErrorCode, Result, Future, and

InstanceSpecifier arguments, and rework the specification of its construction mechanism

• Rework ErrorCode to get rid of "User

• Replace PosixErrorDomain with

• Changed Document Status from

• Add specification of the template specialization Result<void, E>

• Rename FutureErrorDomain

• Add bits about validity of

Message" and make "SupportDataType" implementation-defined

CoreErrorDomain

accessor function

Final to published

Operation Abortion"

safety of ARA APIs

own error domains

• Incorporate contents of

C++ data types

SWS\_General

Core"

Promise

• Add specification of class

symbol prefixes

SteadyClock

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

• Add chapter 2 with acronyms

• Add classes representing the

the error handling approach

current specifications

other modules • Add chapter 7

8

chapter 8

• Initial Release

3 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

the C++ standard

• Add chapter 4 with limitations of the

• Add chapter 5 with dependencies to

approach to error handling to chapter

• Adapt classes Future and Promise to

• Add global functions for initialization and shutdown of the framework • Add class InstanceSpecifier to

• Add more types and functions from

2018-10-31 18-10

2018-03-29 18-03

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-7-1) 8

[3 Related documentation](#page-7-2) 8

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-9-3) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Requirements Specification](#page-22-0) 23

[7.1 General requirements for all Functional Clusters](#page-22-1) . . . . . . . . . . . . . 23 [7.1.1 Initialize/Deinitialize](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2 Functional Specification](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Error handling](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1.1 Types of unsuccessful operations](#page-24-2) . . . . . . . . . . . 25 [7.2.1.2 Traditional error handling in C and C++](#page-24-3) . . . . . . . . 25

[7.2.1.3 Handling of unsuccessful operations in the Adaptive](#page-25-0)

[7.2.1.4 Facilities for Error Handling](#page-26-0) . . . . . . . . . . . . . . 27

[7.2.1.5 Duality of ErrorCode and exceptions](#page-30-0) . . . . . . . . . 31 [7.2.1.6 Exception hierarchy](#page-30-1) . . . . . . . . . . . . . . . . . . 31 [7.2.1.7 Creating new error domains](#page-31-0) . . . . . . . . . . . . . . 32

[7.2.1.8 AUTOSAR error domains](#page-35-1) . . . . . . . . . . . . . . . 36 [7.2.2 Async signal safety](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [7.2.3 Explicit Operation Abortion](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.2.3.1 AbortHandler](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [7.2.3.2 SIGABRT handler](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [7.2.4 Advanced data types](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [7.2.4.1 AUTOSAR types](#page-39-1) . . . . . . . . . . . . . . . . . . . . 40

5 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[Platform](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26

[7.2.1.4.1 ErrorCode](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 [7.2.1.4.2 ErrorDomain](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [7.2.1.4.3 Result](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.1.4.4 Future and Promise](#page-29-1) . . . . . . . . . . . . . . . 30

[7.2.1.7.1 Error condition enumeration](#page-31-1) . . . . . . . . . . 32 [7.2.1.7.2 Exception base class](#page-32-0) . . . . . . . . . . . . . . 33 [7.2.1.7.3 ErrorDomain subclass](#page-32-1) . . . . . . . . . . . . . . 33 [7.2.1.7.4 Global ErrorDomain subclass accessor function](#page-34-0) 35 [7.2.1.7.5 Global MakeErrorCode overload](#page-34-1) . . . . . . . . 35 [7.2.1.7.6 C++ pseudo code example](#page-35-0) . . . . . . . . . . . 36

[3.1 Input documents & related standards and norms](#page-7-3) . . . . . . . . . . . . 8

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

[7.2.4.1.1 InstanceSpecifier](#page-39-2) . . . . . . . . . . . . . . . . 40 [7.2.4.1.2 ScaleLinearAndTexttable](#page-39-3) . . . . . . . . . . . . 40

[7.2.4.2.1 Array](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.4.2.2 SteadyClock](#page-40-1) . . . . . . . . . . . . . . . . . . . 41 [7.2.4.2.2.1 Definitions of terms](#page-40-2) . . . . . . . . . . . 41 [7.2.4.2.2.2 Clocks in the Adaptive Platform](#page-41-0) . . . . . 42

[7.2.4.3.1 ara::core::Byte](#page-42-1) . . . . . . . . . . . . . . . . . . 43

8.1.6.7.1 Future<void, E> [template specialization](#page-98-0) . 99

8.1.6.8.1 Promise<void, E> [template specialization](#page-108-0) . 109

8.1.6.8 [Promise](#page-103-0) data type . . . . . . . . . . . . . . . . . . . 104

[8.1.7.1 Class Array](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . 113 [8.1.7.2 Global functions](#page-122-0) . . . . . . . . . . . . . . . . . . . . 123 [8.1.7.3 Tuple interface](#page-125-0) . . . . . . . . . . . . . . . . . . . . . 126 8.1.8 Vector [data type](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . 128 8.1.9 Map [data type](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 130 8.1.10 [Optional](#page-130-0) data type . . . . . . . . . . . . . . . . . . . . . . . 131 8.1.11 [Variant](#page-130-1) data type . . . . . . . . . . . . . . . . . . . . . . . 131 8.1.12 [StringView](#page-131-0) data type . . . . . . . . . . . . . . . . . . . . . 132

8.1.7 Array [data type](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . 113

6 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[7.2.4.2 Types derived from the base C++ standard](#page-39-4) . . . . . 40

[7.2.4.3 Types derived from newer C++ standards](#page-42-0) . . . . . . 43

[7.2.5 Initialization and Shutdown](#page-43-0) . . . . . . . . . . . . . . . . . . . 44

[8 API specification](#page-46-0) 47

[8.1 C++ language binding](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 8.1.1 [ErrorDomain](#page-46-2) data type . . . . . . . . . . . . . . . . . . . . 47 8.1.2 [ErrorCode](#page-51-0) data type . . . . . . . . . . . . . . . . . . . . . . 52 8.1.2.1 ErrorCode [global operators](#page-53-0) . . . . . . . . . . . . . 54 8.1.3 [Exception](#page-54-0) data type . . . . . . . . . . . . . . . . . . . . . . 55 8.1.4 Result [data type](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 8.1.4.1 Result<void, E> [template specialization](#page-69-0) . . . . . 70 [8.1.4.2 Global function overloads](#page-79-0) . . . . . . . . . . . . . . . 80 [8.1.5 Core Error Domain](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.1.5.1 CORE error codes](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 8.1.5.2 [CoreException](#page-84-1) type . . . . . . . . . . . . . . . . . 85 8.1.5.3 [CoreErrorDomain](#page-85-0) type . . . . . . . . . . . . . . . 86 8.1.5.4 [GetCoreErrorDomain](#page-87-0) accessor function . . . . . 88 8.1.5.5 MakeErrorCode overload for [CoreErrorDomain](#page-87-1) . 88 8.1.6 Future and Promise [data types](#page-87-2) . . . . . . . . . . . . . . . 88 8.1.6.1 [future\\_errc](#page-88-0) enumeration . . . . . . . . . . . . . . 89 8.1.6.2 [FutureException](#page-88-1) type . . . . . . . . . . . . . . . 89 8.1.6.3 [FutureErrorDomain](#page-89-0) type . . . . . . . . . . . . . . 90 8.1.6.4 [FutureErrorDomain](#page-91-0) accessor function . . . . . . 92 8.1.6.5 MakeErrorCode overload for [FutureErrorDomain](#page-92-0) 93 8.1.6.6 [future\\_status](#page-92-1) enumeration . . . . . . . . . . . . 93 8.1.6.7 Future [data type](#page-92-2) . . . . . . . . . . . . . . . . . . . 93

[8.1.13 String data types](#page-131-1) . . . . . . . . . . . . . . . . . . . . . . . . . 132 8.1.14 Span [data type](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 137 8.1.15 [SteadyClock](#page-155-0) data type . . . . . . . . . . . . . . . . . . . . 156 8.1.16 [InstanceSpecifier](#page-157-0) data type . . . . . . . . . . . . . . . . 158 8.1.17 [ScaleLinearAndTexttable](#page-162-0) data type . . . . . . . . . . . 163 [8.1.18 Generic helpers](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . 175 [8.1.18.1 ara::core::Byte](#page-174-1) . . . . . . . . . . . . . . . . . . . . . 175 [8.1.18.2 In-place disambiguation tags](#page-174-2) . . . . . . . . . . . . . 175

> 8.1.18.2.1 [in\\_place\\_t](#page-175-0) tag . . . . . . . . . . . . . . . . 176 8.1.18.2.2 [in\\_place\\_type\\_t](#page-175-1) tag . . . . . . . . . . . . . 176 8.1.18.2.3 [in\\_place\\_index\\_t](#page-176-0) tag . . . . . . . . . . . . 177

[8.1.18.3 Non-member container access](#page-177-0) . . . . . . . . . . . . 178 [8.1.19 Initialization and Shutdown](#page-181-0) . . . . . . . . . . . . . . . . . . . 182 [8.1.20 Abnormal process termination](#page-181-1) . . . . . . . . . . . . . . . . . 182

[A Mentioned Manifest Elements](#page-184-0) 185

[B Interfaces to other Functional Clusters \(informative\)](#page-186-0) 187

[C History of Specification Items](#page-186-4) 187

[R20-11.](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [C.1.1 Added Traceables in R21-11](#page-187-1) . . . . . . . . . . . . . . . . . . 188 [C.1.2 Changed Traceables in R21-11](#page-188-0) . . . . . . . . . . . . . . . . . 189 [C.1.3 Deleted Traceables in R21-11](#page-199-0) . . . . . . . . . . . . . . . . . 200

[R19-11.](#page-199-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 200 [C.2.1 Added Traceables in R20-11](#page-199-2) . . . . . . . . . . . . . . . . . . 200 [C.2.2 Changed Traceables in R20-11](#page-202-0) . . . . . . . . . . . . . . . . . 203 [C.2.3 Deleted Traceables in R20-11](#page-210-0) . . . . . . . . . . . . . . . . . 211

[R19-03.](#page-210-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [C.3.1 Added Traceables in R19-11](#page-210-2) . . . . . . . . . . . . . . . . . . 211 [C.3.2 Changed Traceables in R19-11](#page-216-0) . . . . . . . . . . . . . . . . . 217 [C.3.3 Deleted Traceables in R19-11](#page-217-0) . . . . . . . . . . . . . . . . . 218

[C.1 Specification Item History of this document compared to AUTOSAR](#page-187-0)

[C.2 Specification Item History of this document compared to AUTOSAR](#page-199-1)

[C.3 Specification Item History of this document compared to AUTOSAR](#page-210-1)

7 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[B.1 Overview](#page-186-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [B.2 Interface Tables](#page-186-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [B.2.1 Functional Cluster initialization](#page-186-3) . . . . . . . . . . . . . . . . . 187

This document defines basic requirements that apply to all Functional Clusters of the

To aid in this, it also defines functionality that applies to the entire framework, including a set of common data types used by multiple Functional Clusters as part of their public

The glossary below includes acronyms and abbreviations relevant to Adaptive Core

<span id="page-7-10"></span>Explicit Operation Abortion Immediate abortion of an API call, which is initiated by calling

UUID *Universally Unique Identifier*, a 128-bit number used to identify information in computer systems

<span id="page-7-7"></span>[4] ISO/IEC 14882:2014, Information technology – Programming languages – C++

<span id="page-7-9"></span>[6] Standard for Information Technology–Portable Operating System Interface

8 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2018/p0786r1.pdf>

of a [Violation](#page-24-4).

<span id="page-7-3"></span>**3.1 Input documents & related standards and norms**

[ara::core::Abort](#page-183-0), usually as a consequence of the detection

<span id="page-7-0"></span>**1 Introduction**

<span id="page-7-1"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-7-4) AUTOSAR glossary].

**Term Description**

<span id="page-7-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-7-6"></span>[3] Functional Cluster Shortnames

<span id="page-7-8"></span>[5] ValueOrError and ValueOrNone types

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-11"></span>[7] Specification of Execution Management

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<http://www.iso.org>

<span id="page-7-5"></span>[2] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_TR\_FunctionalClusterShortnames

Adaptive Platform.

interfaces.

<span id="page-7-4"></span>[1] Glossary

<span id="page-8-0"></span>[8] Explanation of ara::com API

AUTOSAR\_EXP\_ARAComAPI

<span id="page-8-1"></span>[9] N4659: Working Draft, Standard for ProgrammingLanguage C++

<span id="page-8-2"></span>[10] N4820: Working Draft, Standard for Programming Language C++

<span id="page-8-3"></span>[11] N3857: Improvements to std::future<T> and Related APIs

<https://isocpp.org/files/papers/N3857.pdf>

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<http://www.open-std.org/JTC1/SC22/WG21/docs/papers/2019/n4820.pdf>

9 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-9-0"></span>**4 Constraints and assumptions**

should rather be given as specification items.

<span id="page-9-3"></span>**5 Dependencies to other modules**

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter [7.2](#page-24-0) (["Functional Specification"](#page-24-0)) describes some behavior informally that

This Functional Cluster only depends on [\[2\]](#page-7-5), in particular the C++ standard library.

10 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-9-1"></span>**4.1 Limitations**

this term.

"implementation-defined".

<span id="page-9-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

[\[SWS\\_CORE\\_90001\]](#page-22-2) [\[SWS\\_CORE\\_90002\]](#page-22-3) [\[SWS\\_CORE\\_90003\]](#page-23-1) [\[SWS\\_CORE\\_90004\]](#page-23-2) [\[SWS\\_CORE\\_90020\]](#page-23-3)

[\[SWS\\_CORE\\_10301\]](#page-27-0) [\[SWS\\_CORE\\_10302\]](#page-27-1) [\[SWS\\_CORE\\_10303\]](#page-28-1) [\[SWS\\_CORE\\_10401\]](#page-28-2) [\[SWS\\_CORE\\_10600\]](#page-29-2) [\[SWS\\_CORE\\_10600\]](#page-29-2)

[\[SWS\\_CORE\\_10600\]](#page-29-2) [\[SWS\\_CORE\\_10800\]](#page-30-2)

[\[SWS\\_CORE\\_00010\]](#page-36-2) [\[SWS\\_CORE\\_00011\]](#page-36-3) [\[SWS\\_CORE\\_00013\]](#page-36-4) [\[SWS\\_CORE\\_00014\]](#page-36-5) [\[SWS\\_CORE\\_00016\]](#page-36-6) [\[SWS\\_CORE\\_00040\]](#page-40-3) [\[SWS\\_CORE\\_00110\]](#page-46-3) [\[SWS\\_CORE\\_00121\]](#page-46-4) [\[SWS\\_CORE\\_00122\]](#page-46-5) [\[SWS\\_CORE\\_00123\]](#page-47-0) [\[SWS\\_CORE\\_00131\]](#page-47-1) [\[SWS\\_CORE\\_00132\]](#page-47-2) [\[SWS\\_CORE\\_00133\]](#page-48-0) [\[SWS\\_CORE\\_00134\]](#page-48-1) [\[SWS\\_CORE\\_00135\]](#page-47-3) [\[SWS\\_CORE\\_00136\]](#page-48-2) [\[SWS\\_CORE\\_00137\]](#page-49-0) [\[SWS\\_CORE\\_00138\]](#page-49-1) [\[SWS\\_CORE\\_00151\]](#page-49-2) [\[SWS\\_CORE\\_00152\]](#page-49-3) [\[SWS\\_CORE\\_00153\]](#page-50-0) [\[SWS\\_CORE\\_00154\]](#page-50-1) [\[SWS\\_CORE\\_00321\]](#page-92-3) [\[SWS\\_CORE\\_00322\]](#page-93-0)

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-2"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-10-4"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-10-5"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

environment.

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

Platform shall support source code portability for AUTOSAR

<span id="page-10-1"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_CORE\\_90001\]](#page-22-2)

<span id="page-10-6"></span><span id="page-10-3"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_CORE\\_00052\]](#page-182-0) **[RS\_AP\_00128]** Error reporting. [\[SWS\\_CORE\\_00002\]](#page-26-2)

11 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

shall represent a rich and modern programming

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_CORE\\_00323\]](#page-93-1) [\[SWS\\_CORE\\_00325\]](#page-94-0) [\[SWS\\_CORE\\_00326\]](#page-94-1) [\[SWS\\_CORE\\_00327\]](#page-95-0) [\[SWS\\_CORE\\_00328\]](#page-95-1) [\[SWS\\_CORE\\_00329\]](#page-96-0) [\[SWS\\_CORE\\_00330\]](#page-96-1) [\[SWS\\_CORE\\_00331\]](#page-96-2) [\[SWS\\_CORE\\_00332\]](#page-97-0) [\[SWS\\_CORE\\_00333\]](#page-94-2) [\[SWS\\_CORE\\_00334\]](#page-93-2) [\[SWS\\_CORE\\_00335\]](#page-94-3) [\[SWS\\_CORE\\_00336\]](#page-95-2) [\[SWS\\_CORE\\_00337\]](#page-97-1) [\[SWS\\_CORE\\_00340\]](#page-103-1) [\[SWS\\_CORE\\_00341\]](#page-103-2) [\[SWS\\_CORE\\_00342\]](#page-104-0) [\[SWS\\_CORE\\_00343\]](#page-105-0) [\[SWS\\_CORE\\_00344\]](#page-105-1) [\[SWS\\_CORE\\_00345\]](#page-106-0) [\[SWS\\_CORE\\_00346\]](#page-106-1) [\[SWS\\_CORE\\_00349\]](#page-104-1) [\[SWS\\_CORE\\_00350\]](#page-104-2) [\[SWS\\_CORE\\_00351\]](#page-105-2) [\[SWS\\_CORE\\_00352\]](#page-105-3) [\[SWS\\_CORE\\_00353\]](#page-106-2) [\[SWS\\_CORE\\_00354\]](#page-107-0) [\[SWS\\_CORE\\_00355\]](#page-107-1) [\[SWS\\_CORE\\_00356\]](#page-107-2) [\[SWS\\_CORE\\_00361\]](#page-92-4) [\[SWS\\_CORE\\_00400\]](#page-88-2) [\[SWS\\_CORE\\_00411\]](#page-88-3) [\[SWS\\_CORE\\_00412\]](#page-89-1) [\[SWS\\_CORE\\_00421\]](#page-89-2) [\[SWS\\_CORE\\_00431\]](#page-89-3) [\[SWS\\_CORE\\_00432\]](#page-90-0) [\[SWS\\_CORE\\_00441\]](#page-90-1) [\[SWS\\_CORE\\_00442\]](#page-90-2) [\[SWS\\_CORE\\_00443\]](#page-90-3) [\[SWS\\_CORE\\_00444\]](#page-91-1) [\[SWS\\_CORE\\_00480\]](#page-91-2) [\[SWS\\_CORE\\_00490\]](#page-92-5) [\[SWS\\_CORE\\_00501\]](#page-51-1) [\[SWS\\_CORE\\_00512\]](#page-51-2) [\[SWS\\_CORE\\_00513\]](#page-51-3) [\[SWS\\_CORE\\_00514\]](#page-52-0) [\[SWS\\_CORE\\_00515\]](#page-52-1) [\[SWS\\_CORE\\_00516\]](#page-52-2)

**Requirement Description Satisfied by**

12 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_00518\]](#page-53-1) [\[SWS\\_CORE\\_00519\]](#page-53-2) [\[SWS\\_CORE\\_00571\]](#page-53-3) [\[SWS\\_CORE\\_00572\]](#page-54-1) [\[SWS\\_CORE\\_00601\]](#page-54-2) [\[SWS\\_CORE\\_00611\]](#page-54-3) [\[SWS\\_CORE\\_00612\]](#page-55-0) [\[SWS\\_CORE\\_00613\]](#page-55-1) [\[SWS\\_CORE\\_00614\]](#page-55-2) [\[SWS\\_CORE\\_00701\]](#page-56-1) [\[SWS\\_CORE\\_00711\]](#page-56-2) [\[SWS\\_CORE\\_00712\]](#page-56-3) [\[SWS\\_CORE\\_00721\]](#page-56-4) [\[SWS\\_CORE\\_00722\]](#page-57-0) [\[SWS\\_CORE\\_00723\]](#page-57-1) [\[SWS\\_CORE\\_00724\]](#page-57-2) [\[SWS\\_CORE\\_00725\]](#page-57-3) [\[SWS\\_CORE\\_00726\]](#page-58-0) [\[SWS\\_CORE\\_00727\]](#page-58-1) [\[SWS\\_CORE\\_00731\]](#page-58-2) [\[SWS\\_CORE\\_00732\]](#page-59-0) [\[SWS\\_CORE\\_00733\]](#page-59-1) [\[SWS\\_CORE\\_00734\]](#page-59-2) [\[SWS\\_CORE\\_00735\]](#page-60-0) [\[SWS\\_CORE\\_00736\]](#page-60-1) [\[SWS\\_CORE\\_00741\]](#page-60-2) [\[SWS\\_CORE\\_00742\]](#page-60-3) [\[SWS\\_CORE\\_00743\]](#page-61-0) [\[SWS\\_CORE\\_00744\]](#page-61-1) [\[SWS\\_CORE\\_00745\]](#page-61-2) [\[SWS\\_CORE\\_00751\]](#page-62-0) [\[SWS\\_CORE\\_00752\]](#page-62-1) [\[SWS\\_CORE\\_00753\]](#page-62-2) [\[SWS\\_CORE\\_00754\]](#page-63-0) [\[SWS\\_CORE\\_00755\]](#page-63-1) [\[SWS\\_CORE\\_00756\]](#page-64-0) [\[SWS\\_CORE\\_00757\]](#page-64-1) [\[SWS\\_CORE\\_00758\]](#page-64-2) [\[SWS\\_CORE\\_00759\]](#page-63-2) [\[SWS\\_CORE\\_00761\]](#page-65-0) [\[SWS\\_CORE\\_00762\]](#page-66-0) [\[SWS\\_CORE\\_00763\]](#page-66-1) [\[SWS\\_CORE\\_00764\]](#page-66-2) [\[SWS\\_CORE\\_00765\]](#page-67-0) [\[SWS\\_CORE\\_00766\]](#page-67-1) [\[SWS\\_CORE\\_00767\]](#page-68-0) [\[SWS\\_CORE\\_00768\]](#page-68-1) [\[SWS\\_CORE\\_00769\]](#page-67-2)

**Requirement Description Satisfied by**

13 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_00770\]](#page-64-3) [\[SWS\\_CORE\\_00771\]](#page-65-1) [\[SWS\\_CORE\\_00772\]](#page-65-2) [\[SWS\\_CORE\\_00773\]](#page-65-3) [\[SWS\\_CORE\\_00780\]](#page-79-1) [\[SWS\\_CORE\\_00781\]](#page-80-0) [\[SWS\\_CORE\\_00782\]](#page-80-1) [\[SWS\\_CORE\\_00783\]](#page-80-2) [\[SWS\\_CORE\\_00784\]](#page-81-0) [\[SWS\\_CORE\\_00785\]](#page-81-1) [\[SWS\\_CORE\\_00786\]](#page-82-0) [\[SWS\\_CORE\\_00787\]](#page-82-1) [\[SWS\\_CORE\\_00788\]](#page-82-2) [\[SWS\\_CORE\\_00789\]](#page-83-1) [\[SWS\\_CORE\\_00796\]](#page-83-2) [\[SWS\\_CORE\\_00801\]](#page-69-1) [\[SWS\\_CORE\\_00811\]](#page-69-2) [\[SWS\\_CORE\\_00812\]](#page-70-0) [\[SWS\\_CORE\\_00821\]](#page-70-1) [\[SWS\\_CORE\\_00823\]](#page-70-2) [\[SWS\\_CORE\\_00824\]](#page-70-3) [\[SWS\\_CORE\\_00825\]](#page-71-0) [\[SWS\\_CORE\\_00826\]](#page-71-1) [\[SWS\\_CORE\\_00827\]](#page-71-2) [\[SWS\\_CORE\\_00831\]](#page-72-0) [\[SWS\\_CORE\\_00834\]](#page-72-1) [\[SWS\\_CORE\\_00835\]](#page-72-2) [\[SWS\\_CORE\\_00836\]](#page-72-3) [\[SWS\\_CORE\\_00841\]](#page-73-0) [\[SWS\\_CORE\\_00842\]](#page-73-1) [\[SWS\\_CORE\\_00843\]](#page-73-2) [\[SWS\\_CORE\\_00844\]](#page-74-0) [\[SWS\\_CORE\\_00845\]](#page-74-1) [\[SWS\\_CORE\\_00851\]](#page-74-2) [\[SWS\\_CORE\\_00852\]](#page-75-0) [\[SWS\\_CORE\\_00853\]](#page-75-1) [\[SWS\\_CORE\\_00855\]](#page-75-2) [\[SWS\\_CORE\\_00857\]](#page-76-0) [\[SWS\\_CORE\\_00858\]](#page-76-1) [\[SWS\\_CORE\\_00861\]](#page-77-0) [\[SWS\\_CORE\\_00863\]](#page-77-1) [\[SWS\\_CORE\\_00864\]](#page-77-2) [\[SWS\\_CORE\\_00865\]](#page-78-0) [\[SWS\\_CORE\\_00866\]](#page-78-1) [\[SWS\\_CORE\\_00867\]](#page-78-2) [\[SWS\\_CORE\\_00868\]](#page-76-2) [\[SWS\\_CORE\\_00869\]](#page-76-3) [\[SWS\\_CORE\\_00870\]](#page-79-2)

**Requirement Description Satisfied by**

14 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01030\]](#page-130-2) [\[SWS\\_CORE\\_01031\]](#page-130-3) [\[SWS\\_CORE\\_01033\]](#page-130-4) [\[SWS\\_CORE\\_01096\]](#page-130-5) [\[SWS\\_CORE\\_01201\]](#page-112-2) [\[SWS\\_CORE\\_01210\]](#page-112-3) [\[SWS\\_CORE\\_01211\]](#page-112-4) [\[SWS\\_CORE\\_01212\]](#page-112-5) [\[SWS\\_CORE\\_01213\]](#page-113-0) [\[SWS\\_CORE\\_01214\]](#page-113-1) [\[SWS\\_CORE\\_01215\]](#page-113-2) [\[SWS\\_CORE\\_01216\]](#page-113-3) [\[SWS\\_CORE\\_01217\]](#page-114-0) [\[SWS\\_CORE\\_01218\]](#page-114-1) [\[SWS\\_CORE\\_01219\]](#page-114-2) [\[SWS\\_CORE\\_01220\]](#page-114-3) [\[SWS\\_CORE\\_01241\]](#page-115-0) [\[SWS\\_CORE\\_01242\]](#page-115-1) [\[SWS\\_CORE\\_01250\]](#page-115-2) [\[SWS\\_CORE\\_01251\]](#page-116-0) [\[SWS\\_CORE\\_01252\]](#page-116-1) [\[SWS\\_CORE\\_01253\]](#page-116-2) [\[SWS\\_CORE\\_01254\]](#page-116-3) [\[SWS\\_CORE\\_01255\]](#page-117-0) [\[SWS\\_CORE\\_01256\]](#page-117-1) [\[SWS\\_CORE\\_01257\]](#page-117-2) [\[SWS\\_CORE\\_01258\]](#page-118-0) [\[SWS\\_CORE\\_01259\]](#page-118-1) [\[SWS\\_CORE\\_01260\]](#page-118-2) [\[SWS\\_CORE\\_01261\]](#page-118-3) [\[SWS\\_CORE\\_01262\]](#page-119-0) [\[SWS\\_CORE\\_01263\]](#page-119-1) [\[SWS\\_CORE\\_01264\]](#page-119-2) [\[SWS\\_CORE\\_01265\]](#page-120-0) [\[SWS\\_CORE\\_01266\]](#page-120-1) [\[SWS\\_CORE\\_01267\]](#page-120-2) [\[SWS\\_CORE\\_01268\]](#page-120-3) [\[SWS\\_CORE\\_01269\]](#page-121-0) [\[SWS\\_CORE\\_01270\]](#page-121-1) [\[SWS\\_CORE\\_01271\]](#page-121-2) [\[SWS\\_CORE\\_01272\]](#page-122-1) [\[SWS\\_CORE\\_01280\]](#page-125-1) [\[SWS\\_CORE\\_01281\]](#page-125-2) [\[SWS\\_CORE\\_01282\]](#page-126-0) [\[SWS\\_CORE\\_01283\]](#page-126-1) [\[SWS\\_CORE\\_01284\]](#page-127-1) [\[SWS\\_CORE\\_01285\]](#page-125-3) [\[SWS\\_CORE\\_01290\]](#page-122-2)

**Requirement Description Satisfied by**

15 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01291\]](#page-122-3) [\[SWS\\_CORE\\_01292\]](#page-123-0) [\[SWS\\_CORE\\_01293\]](#page-123-1) [\[SWS\\_CORE\\_01294\]](#page-123-2) [\[SWS\\_CORE\\_01295\]](#page-124-0) [\[SWS\\_CORE\\_01296\]](#page-124-1) [\[SWS\\_CORE\\_01301\]](#page-127-2) [\[SWS\\_CORE\\_01390\]](#page-128-0) [\[SWS\\_CORE\\_01391\]](#page-128-1) [\[SWS\\_CORE\\_01392\]](#page-128-2) [\[SWS\\_CORE\\_01393\]](#page-128-3) [\[SWS\\_CORE\\_01394\]](#page-128-4) [\[SWS\\_CORE\\_01395\]](#page-128-5) [\[SWS\\_CORE\\_01396\]](#page-129-1) [\[SWS\\_CORE\\_01400\]](#page-129-2) [\[SWS\\_CORE\\_01496\]](#page-129-3) [\[SWS\\_CORE\\_01601\]](#page-130-6) [\[SWS\\_CORE\\_01696\]](#page-131-2) [\[SWS\\_CORE\\_01900\]](#page-137-0) [\[SWS\\_CORE\\_01901\]](#page-136-1) [\[SWS\\_CORE\\_01911\]](#page-137-1) [\[SWS\\_CORE\\_01912\]](#page-137-2) [\[SWS\\_CORE\\_01914\]](#page-138-0) [\[SWS\\_CORE\\_01915\]](#page-138-1) [\[SWS\\_CORE\\_01916\]](#page-139-0) [\[SWS\\_CORE\\_01917\]](#page-139-1) [\[SWS\\_CORE\\_01918\]](#page-140-0) [\[SWS\\_CORE\\_01919\]](#page-140-1) [\[SWS\\_CORE\\_01920\]](#page-140-2) [\[SWS\\_CORE\\_01921\]](#page-138-2) [\[SWS\\_CORE\\_01922\]](#page-138-3) [\[SWS\\_CORE\\_01923\]](#page-139-2) [\[SWS\\_CORE\\_01931\]](#page-140-3) [\[SWS\\_CORE\\_01941\]](#page-141-0) [\[SWS\\_CORE\\_01942\]](#page-141-1) [\[SWS\\_CORE\\_01943\]](#page-141-2) [\[SWS\\_CORE\\_01944\]](#page-142-0) [\[SWS\\_CORE\\_01945\]](#page-143-0) [\[SWS\\_CORE\\_01946\]](#page-143-1) [\[SWS\\_CORE\\_01947\]](#page-144-0) [\[SWS\\_CORE\\_01948\]](#page-144-1) [\[SWS\\_CORE\\_01949\]](#page-144-2) [\[SWS\\_CORE\\_01950\]](#page-145-0) [\[SWS\\_CORE\\_01951\]](#page-145-1) [\[SWS\\_CORE\\_01952\]](#page-145-2) [\[SWS\\_CORE\\_01953\]](#page-142-1) [\[SWS\\_CORE\\_01954\]](#page-142-2) [\[SWS\\_CORE\\_01959\]](#page-149-0)

**Requirement Description Satisfied by**

16 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01960\]](#page-150-0) [\[SWS\\_CORE\\_01961\]](#page-146-0) [\[SWS\\_CORE\\_01962\]](#page-146-1) [\[SWS\\_CORE\\_01963\]](#page-146-2) [\[SWS\\_CORE\\_01964\]](#page-147-0) [\[SWS\\_CORE\\_01965\]](#page-147-1) [\[SWS\\_CORE\\_01966\]](#page-148-0) [\[SWS\\_CORE\\_01967\]](#page-148-1) [\[SWS\\_CORE\\_01968\]](#page-148-2) [\[SWS\\_CORE\\_01969\]](#page-149-1) [\[SWS\\_CORE\\_01970\]](#page-149-2) [\[SWS\\_CORE\\_01971\]](#page-150-1) [\[SWS\\_CORE\\_01972\]](#page-150-2) [\[SWS\\_CORE\\_01973\]](#page-150-3) [\[SWS\\_CORE\\_01974\]](#page-151-0) [\[SWS\\_CORE\\_01975\]](#page-151-1) [\[SWS\\_CORE\\_01976\]](#page-151-2) [\[SWS\\_CORE\\_01977\]](#page-152-0) [\[SWS\\_CORE\\_01978\]](#page-152-1) [\[SWS\\_CORE\\_01979\]](#page-152-2) [\[SWS\\_CORE\\_01980\]](#page-154-0) [\[SWS\\_CORE\\_01981\]](#page-155-1) [\[SWS\\_CORE\\_01990\]](#page-152-3) [\[SWS\\_CORE\\_01991\]](#page-153-0) [\[SWS\\_CORE\\_01992\]](#page-153-1) [\[SWS\\_CORE\\_01993\]](#page-154-1) [\[SWS\\_CORE\\_01994\]](#page-154-2) [\[SWS\\_CORE\\_02001\]](#page-131-3) [\[SWS\\_CORE\\_03000\]](#page-131-4) [\[SWS\\_CORE\\_03001\]](#page-132-0) [\[SWS\\_CORE\\_03296\]](#page-136-2) [\[SWS\\_CORE\\_03301\]](#page-132-1) [\[SWS\\_CORE\\_03302\]](#page-132-2) [\[SWS\\_CORE\\_03303\]](#page-132-3) [\[SWS\\_CORE\\_03304\]](#page-132-4) [\[SWS\\_CORE\\_03305\]](#page-132-5) [\[SWS\\_CORE\\_03306\]](#page-133-0) [\[SWS\\_CORE\\_03307\]](#page-133-1) [\[SWS\\_CORE\\_03308\]](#page-133-2) [\[SWS\\_CORE\\_03309\]](#page-133-3) [\[SWS\\_CORE\\_03310\]](#page-133-4) [\[SWS\\_CORE\\_03311\]](#page-133-5) [\[SWS\\_CORE\\_03312\]](#page-134-0) [\[SWS\\_CORE\\_03313\]](#page-134-1) [\[SWS\\_CORE\\_03314\]](#page-134-2) [\[SWS\\_CORE\\_03315\]](#page-134-3) [\[SWS\\_CORE\\_03316\]](#page-134-4) [\[SWS\\_CORE\\_03317\]](#page-135-0)

**Requirement Description Satisfied by**

17 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_03318\]](#page-135-1) [\[SWS\\_CORE\\_03319\]](#page-135-2) [\[SWS\\_CORE\\_03320\]](#page-135-3) [\[SWS\\_CORE\\_03321\]](#page-135-4) [\[SWS\\_CORE\\_03322\]](#page-135-5) [\[SWS\\_CORE\\_03323\]](#page-136-3) [\[SWS\\_CORE\\_04011\]](#page-175-2) [\[SWS\\_CORE\\_04012\]](#page-175-3) [\[SWS\\_CORE\\_04013\]](#page-175-4) [\[SWS\\_CORE\\_04021\]](#page-175-5) [\[SWS\\_CORE\\_04022\]](#page-176-1) [\[SWS\\_CORE\\_04023\]](#page-176-2) [\[SWS\\_CORE\\_04031\]](#page-176-3) [\[SWS\\_CORE\\_04032\]](#page-177-1) [\[SWS\\_CORE\\_04033\]](#page-177-2) [\[SWS\\_CORE\\_04110\]](#page-177-3) [\[SWS\\_CORE\\_04111\]](#page-178-0) [\[SWS\\_CORE\\_04112\]](#page-178-1) [\[SWS\\_CORE\\_04113\]](#page-178-2) [\[SWS\\_CORE\\_04120\]](#page-179-0) [\[SWS\\_CORE\\_04121\]](#page-179-1) [\[SWS\\_CORE\\_04130\]](#page-179-2) [\[SWS\\_CORE\\_04131\]](#page-180-0) [\[SWS\\_CORE\\_04132\]](#page-180-1) [\[SWS\\_CORE\\_04200\]](#page-174-3) [\[SWS\\_CORE\\_05200\]](#page-84-2) [\[SWS\\_CORE\\_05211\]](#page-84-3) [\[SWS\\_CORE\\_05212\]](#page-84-4) [\[SWS\\_CORE\\_05221\]](#page-85-1) [\[SWS\\_CORE\\_05231\]](#page-85-2) [\[SWS\\_CORE\\_05232\]](#page-85-3) [\[SWS\\_CORE\\_05241\]](#page-85-4) [\[SWS\\_CORE\\_05242\]](#page-86-0) [\[SWS\\_CORE\\_05243\]](#page-86-1) [\[SWS\\_CORE\\_05244\]](#page-86-2) [\[SWS\\_CORE\\_05280\]](#page-87-3) [\[SWS\\_CORE\\_05290\]](#page-87-4) [\[SWS\\_CORE\\_06221\]](#page-98-1) [\[SWS\\_CORE\\_06222\]](#page-98-2) [\[SWS\\_CORE\\_06223\]](#page-99-0) [\[SWS\\_CORE\\_06225\]](#page-99-1) [\[SWS\\_CORE\\_06226\]](#page-100-0) [\[SWS\\_CORE\\_06227\]](#page-100-1) [\[SWS\\_CORE\\_06228\]](#page-101-0) [\[SWS\\_CORE\\_06229\]](#page-101-1) [\[SWS\\_CORE\\_06230\]](#page-101-2) [\[SWS\\_CORE\\_06231\]](#page-102-0) [\[SWS\\_CORE\\_06232\]](#page-103-3)

**Requirement Description Satisfied by**

18 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_06233\]](#page-99-2) [\[SWS\\_CORE\\_06234\]](#page-98-3) [\[SWS\\_CORE\\_06235\]](#page-99-3) [\[SWS\\_CORE\\_06236\]](#page-100-2) [\[SWS\\_CORE\\_06237\]](#page-102-1) [\[SWS\\_CORE\\_06340\]](#page-108-1) [\[SWS\\_CORE\\_06341\]](#page-108-2) [\[SWS\\_CORE\\_06342\]](#page-108-3) [\[SWS\\_CORE\\_06343\]](#page-109-0) [\[SWS\\_CORE\\_06344\]](#page-110-0) [\[SWS\\_CORE\\_06345\]](#page-110-1) [\[SWS\\_CORE\\_06349\]](#page-109-1) [\[SWS\\_CORE\\_06350\]](#page-108-4) [\[SWS\\_CORE\\_06351\]](#page-109-2) [\[SWS\\_CORE\\_06352\]](#page-110-2) [\[SWS\\_CORE\\_06353\]](#page-110-3) [\[SWS\\_CORE\\_06354\]](#page-111-0) [\[SWS\\_CORE\\_06355\]](#page-111-1) [\[SWS\\_CORE\\_06356\]](#page-111-2) [\[SWS\\_CORE\\_06401\]](#page-155-2) [\[SWS\\_CORE\\_06411\]](#page-156-0) [\[SWS\\_CORE\\_06412\]](#page-156-1) [\[SWS\\_CORE\\_06413\]](#page-156-2) [\[SWS\\_CORE\\_06414\]](#page-156-3) [\[SWS\\_CORE\\_06431\]](#page-157-1) [\[SWS\\_CORE\\_06432\]](#page-157-2) [\[SWS\\_CORE\\_08101\]](#page-162-1) [\[SWS\\_CORE\\_08111\]](#page-163-0) [\[SWS\\_CORE\\_08121\]](#page-163-1) [\[SWS\\_CORE\\_08122\]](#page-165-0) [\[SWS\\_CORE\\_08123\]](#page-163-2) [\[SWS\\_CORE\\_08124\]](#page-164-0) [\[SWS\\_CORE\\_08125\]](#page-165-1) [\[SWS\\_CORE\\_08126\]](#page-165-2) [\[SWS\\_CORE\\_08127\]](#page-164-1) [\[SWS\\_CORE\\_08128\]](#page-164-2) [\[SWS\\_CORE\\_08129\]](#page-165-3) [\[SWS\\_CORE\\_08141\]](#page-166-0) [\[SWS\\_CORE\\_08180\]](#page-166-1) [\[SWS\\_CORE\\_08181\]](#page-166-2) [\[SWS\\_CORE\\_08182\]](#page-167-0) [\[SWS\\_CORE\\_08183\]](#page-167-1) [\[SWS\\_CORE\\_08184\]](#page-168-0) [\[SWS\\_CORE\\_08185\]](#page-168-1) [\[SWS\\_CORE\\_08186\]](#page-168-2) [\[SWS\\_CORE\\_08187\]](#page-169-0) [\[SWS\\_CORE\\_08188\]](#page-169-1) [\[SWS\\_CORE\\_08189\]](#page-170-0)

**Requirement Description Satisfied by**

19 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_08190\]](#page-170-1) [\[SWS\\_CORE\\_08191\]](#page-170-2) [\[SWS\\_CORE\\_08192\]](#page-171-0) [\[SWS\\_CORE\\_08193\]](#page-171-1) [\[SWS\\_CORE\\_08194\]](#page-171-2) [\[SWS\\_CORE\\_08195\]](#page-172-0) [\[SWS\\_CORE\\_08196\]](#page-172-1) [\[SWS\\_CORE\\_08197\]](#page-173-0) [\[SWS\\_CORE\\_08198\]](#page-173-1) [\[SWS\\_CORE\\_08199\]](#page-173-2) [\[SWS\\_CORE\\_10100\]](#page-42-2) [\[SWS\\_CORE\\_10101\]](#page-42-3) [\[SWS\\_CORE\\_10102\]](#page-42-4) [\[SWS\\_CORE\\_10103\]](#page-42-5) [\[SWS\\_CORE\\_10104\]](#page-42-6) [\[SWS\\_CORE\\_10105\]](#page-43-1) [\[SWS\\_CORE\\_10106\]](#page-43-2) [\[SWS\\_CORE\\_10107\]](#page-43-3) [\[SWS\\_CORE\\_10108\]](#page-43-4) [\[SWS\\_CORE\\_10109\]](#page-43-5) [\[SWS\\_CORE\\_10110\]](#page-43-6) [\[SWS\\_CORE\\_10200\]](#page-39-5) [\[SWS\\_CORE\\_10201\]](#page-39-6) [\[SWS\\_CORE\\_10202\]](#page-39-7) [\[SWS\\_CORE\\_10300\]](#page-27-2) [\[SWS\\_CORE\\_10400\]](#page-29-3) [\[SWS\\_CORE\\_10900\]](#page-32-2) [\[SWS\\_CORE\\_10901\]](#page-32-3) [\[SWS\\_CORE\\_10902\]](#page-32-4) [\[SWS\\_CORE\\_10903\]](#page-32-5) [\[SWS\\_CORE\\_10910\]](#page-32-6) [\[SWS\\_CORE\\_10911\]](#page-32-7) [\[SWS\\_CORE\\_10912\]](#page-32-8) [\[SWS\\_CORE\\_10930\]](#page-33-0) [\[SWS\\_CORE\\_10931\]](#page-33-1) [\[SWS\\_CORE\\_10932\]](#page-33-2) [\[SWS\\_CORE\\_10933\]](#page-33-3) [\[SWS\\_CORE\\_10934\]](#page-33-4) [\[SWS\\_CORE\\_10950\]](#page-33-5) [\[SWS\\_CORE\\_10951\]](#page-33-6) [\[SWS\\_CORE\\_10952\]](#page-33-7) [\[SWS\\_CORE\\_10953\]](#page-34-2) [\[SWS\\_CORE\\_10980\]](#page-34-3) [\[SWS\\_CORE\\_10981\]](#page-34-4) [\[SWS\\_CORE\\_10982\]](#page-34-5) [\[SWS\\_CORE\\_10990\]](#page-34-6) [\[SWS\\_CORE\\_10991\]](#page-34-7) [\[SWS\\_CORE\\_10999\]](#page-31-2)

**Requirement Description Satisfied by**

20 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_11200\]](#page-40-4) [\[SWS\\_CORE\\_11800\]](#page-42-7) [\[SWS\\_CORE\\_11801\]](#page-42-8) [\[SWS\\_CORE\\_12402\]](#page-37-1) [\[SWS\\_CORE\\_12403\]](#page-37-2) [\[SWS\\_CORE\\_12404\]](#page-37-3) [\[SWS\\_CORE\\_12405\]](#page-38-1) [\[SWS\\_CORE\\_12406\]](#page-38-2) [\[SWS\\_CORE\\_12407\]](#page-37-4)

[\[SWS\\_CORE\\_00050\]](#page-182-1) [\[SWS\\_CORE\\_00051\]](#page-182-2) [\[SWS\\_CORE\\_00052\]](#page-182-0) [\[SWS\\_CORE\\_00053\]](#page-181-2)

[\[SWS\\_CORE\\_08029\]](#page-159-0)

[\[SWS\\_CORE\\_08032\]](#page-159-1)

[\[SWS\\_CORE\\_08032\]](#page-159-1)

[\[SWS\\_CORE\\_10800\]](#page-30-2)

[\[SWS\\_CORE\\_00002\]](#page-26-2)

[\[SWS\\_CORE\\_00501\]](#page-51-1) [\[SWS\\_CORE\\_08001\]](#page-157-3) [\[SWS\\_CORE\\_10932\]](#page-33-2)

[\[SWS\\_CORE\\_00002\]](#page-26-2) [\[SWS\\_CORE\\_00003\]](#page-26-3) [\[SWS\\_CORE\\_00004\]](#page-26-4) [\[SWS\\_CORE\\_00005\]](#page-26-5) [\[SWS\\_CORE\\_00020\]](#page-24-5) [\[SWS\\_CORE\\_00021\]](#page-24-6) [\[SWS\\_CORE\\_00022\]](#page-24-7) [\[SWS\\_CORE\\_00023\]](#page-24-8) [\[SWS\\_CORE\\_10600\]](#page-29-2) [\[SWS\\_CORE\\_15001\]](#page-44-0) [\[SWS\\_CORE\\_15002\]](#page-44-1)

[\[SWS\\_CORE\\_10001\]](#page-181-3) [\[SWS\\_CORE\\_10002\]](#page-181-4) [\[SWS\\_CORE\\_15003\]](#page-43-7) [\[SWS\\_CORE\\_15004\]](#page-44-2)

[\[SWS\\_CORE\\_08032\]](#page-159-1)

**Requirement Description Satisfied by**

<span id="page-20-9"></span>**[RS\_AP\_00132]** noexcept behavior of API

<span id="page-20-5"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-20-7"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-20-2"></span>**[RS\_AP\_00138]** Return type of asynchronous

<span id="page-20-1"></span>**[RS\_AP\_00139]** Return type of synchronous

<span id="page-20-0"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-20-4"></span>**[RS\_Main\_00011]** Mechanisms for Reliable

Systems

deployment and reallocation of AUTOSAR Application Software

21 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-20-6"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-20-3"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

functions

destructors

function calls.

function calls.

operations.

<span id="page-20-8"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_CORE\\_00052\]](#page-182-0)

[\[SWS\\_CORE\\_08001\]](#page-157-3) [\[SWS\\_CORE\\_08021\]](#page-157-4) [\[SWS\\_CORE\\_08022\]](#page-158-0) [\[SWS\\_CORE\\_08023\]](#page-158-1) [\[SWS\\_CORE\\_08024\]](#page-158-2) [\[SWS\\_CORE\\_08025\]](#page-159-2) [\[SWS\\_CORE\\_08029\]](#page-159-0) [\[SWS\\_CORE\\_08041\]](#page-161-0) [\[SWS\\_CORE\\_08042\]](#page-160-0) [\[SWS\\_CORE\\_08043\]](#page-160-1) [\[SWS\\_CORE\\_08044\]](#page-160-2) [\[SWS\\_CORE\\_08045\]](#page-161-1) [\[SWS\\_CORE\\_08046\]](#page-161-2) [\[SWS\\_CORE\\_08081\]](#page-162-2) [\[SWS\\_CORE\\_08082\]](#page-162-3)

**Requirement Description Satisfied by**

to specify system development

22 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-21-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

<span id="page-22-0"></span>**7 Requirements Specification**

<span id="page-22-1"></span>**7.1 General requirements for all Functional Clusters**

specifications and it needs to be respected by platform vendors.

that refer to ARA libraries shall be written in the form

The Functional Cluster short names are defined in [\[3\]](#page-7-6).

#include "ara/exec/execution\_client.h"

use the #include guard symbol ARA\_LOG\_LOGGER\_H\_.

#include "ara/fc/header.h"

Client, which can be accessed with:

in [\[4,](#page-7-7) the C++14 standard] section 16.2.7.

system-wide unique.c*[\(RS\\_AP\\_00111\)](#page-10-2)*

therein:

ter set.

ARA\_<PATH>\_H\_

The goal of this section is to define a common set of basic requirements that apply to all Functional Clusters of the Adaptive Platform. It adds a common part to the

<span id="page-22-2"></span>**[SWS\_CORE\_90001] Include folder structure** dAll #include directives in header files

with "ara" as the first path element, "fc" being the remaining directory path of the implementation's *installed* header file, starting with the Functional Cluster short name, and "header.h" being the filename of the header file.c*[\(RS\\_AP\\_00116,](#page-10-1) [RS\\_AP\\_00111\)](#page-10-2)*

Example: Execution Management (short name "exec") provides class Execution-

The "..." form of #include statements shall be used, due to the recommendation given

<span id="page-22-3"></span>**[SWS\_CORE\_90002] Prevent multiple inclusion of header file** dAll public header files shall prevent multiple inclusion by using #include guards that are likely to be

While uniqueness can generally not be guaranteed, the likelihood of collisions can be decreased with a naming scheme that is regular and results in long symbol names.

The following #include guard naming scheme should be used by implementations for all header files that cover symbols within the ara namespace or a sub-namespace

where <PATH> is the relative path name of the header file within the location of the implementation's *installed* header files, starting with the Functional Cluster name (and omitting the file extension), and with all components of <PATH> separated by underscore ("\_") characters and containing only upper-case characters of the ASCII charac-

Example: The header file included with #include "ara/log/logger.h" should

23 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-23-1"></span>**[SWS\_CORE\_90003]**{DRAFT} dC/C++ symbols that start with ARA are reserved for

The Adaptive Platform generally avoids the use of C/C++ preprocessor macros. However, in case macros are introduced at some later point in time, any such macro will start with the prefix ARA. Platform vendors should thus not define any symbols (both macros and C/C++ ones) with this prefix, lest they conflict with such future additions to

<span id="page-23-2"></span>**[SWS\_CORE\_90004]**{DRAFT} **Implementation-defined declaration classifiers** dAll APIs shall be implemented with the exact same declaration classifiers that are specified, except for inline and friend, which may be added as necessary.c*[\(RS\\_AP\\_-](#page-10-2)*

[\[4,](#page-7-7) The C++14 standard] defines in chapter 7.1 [dcl.spec] the specifiers that can be used in a declaration; these include, for instance, static, virtual, constexpr, inline and friend. An implementation that uses a different set of specifiers in its declaration of a specified API may be incompatible to the standard, or may allow non-

[ara::core::Initialize](#page-181-5) allows a central initialization of all included shared libraries of the ARA framework. This could include static initializers or the setup of

The general advice for application developers is to call [ara::core::Initialize](#page-181-5)

<span id="page-23-3"></span>**[SWS\_CORE\_90020]**{DRAFT} dIf functionality is called that depends on prior initialization via [ara::core::Initialize](#page-181-5) and [ara::core::Initialize](#page-181-5) has not been called, the Functional Cluster implementation shall treat this as a [Violation](#page-24-4).c*[\(RS\\_-](#page-10-2)*

The rationale to treat this as a [Violation](#page-24-4) is that it cannot be handled by the caller of the API at the point in time where the error is detected. Aborting execution is the only

24 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

way to signal this kind of systematic error and prevent later failures.

use by AUTOSAR.c*[\(RS\\_AP\\_00111\)](#page-10-2)*

<span id="page-23-0"></span>**7.1.1 Initialize/Deinitialize**

*Note: The order of declarations may be freely chosen.*

daemon links (details are up to the platform vendor).

right at the entry point of the application.

standardized usage of that API, leading to portability concerns.

the standard.

*[00111\)](#page-10-2)*

*[AP\\_00111\)](#page-10-2)*

<span id="page-24-0"></span>**7.2 Functional Specification**

<span id="page-24-1"></span>**7.2.1 Error handling**

the Adaptive Platform:

recoverable.c*[\(RS\\_AP\\_00142\)](#page-20-0)*

[tion](#page-24-10) is non-recoverable.c*[\(RS\\_AP\\_00142\)](#page-20-0)*

tion is non-recoverable.c*[\(RS\\_AP\\_00142\)](#page-20-0)*

<span id="page-24-3"></span>**7.2.1.2 Traditional error handling in C and C++**

Particular emphasis is put on error handling.

<span id="page-24-2"></span>**7.2.1.1 Types of unsuccessful operations**

This section describes the concepts that are introduced with this Functional Cluster.

During execution of an implementation of Adaptive Platform APIs, different abnormal conditions might be detected and need to be handled and/or reported. Based on their nature, the following types of unsuccessful operations are distinguished within

<span id="page-24-9"></span><span id="page-24-5"></span>**[SWS\_CORE\_00020]**{DRAFT} **Semantics of an Error** dAn Error is the inability of an assumed-bug-free API function to fulfill its specified purpose; it is often a consequence of invalid and/or unexpected (i.e. possibly valid, but received in unexpected

<span id="page-24-6"></span><span id="page-24-4"></span>**[SWS\_CORE\_00021]**{DRAFT} **Semantics of a Violation** dA Violation is the consequence of failed pre- or post-conditions of internal state of the application framework. They are the Adaptive Platform's analog to a failed assertion. A [Violation](#page-24-4) is non-

<span id="page-24-10"></span><span id="page-24-7"></span>**[SWS\_CORE\_00022]**{DRAFT} **Semantics of a Corruption** dA Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (including even, for instance, a detected bit flip). A [Corrup-](#page-24-10)

<span id="page-24-8"></span>**[SWS\_CORE\_00023]**{DRAFT} **Semantics of a Failed Default Allocation** dA Failed Default Allocation is the inability of the framework's default memory allocation mechanism to satisfy an allocation request. A Failed Default Alloca-

It is expected that a [Violation](#page-24-4) or [Corruption](#page-24-10) might occur during development of the framework, when new features are just coming together, but will not be experienced by a user (i.e. an application developer), unless there is something seriously wrong in the system's environment (e.g. faulty hardware: [Corruption](#page-24-10)), or basic assumptions about resource requirements are violated ([Violation](#page-24-4)), or possibly the user runs the

The C language largely relies on error codes for any kind of error handling. While it also has the setjmp/longjmp facility for performing "non-local gotos", its use for error

25 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

framework in a configuration that is not supported by its vendor ([Violation](#page-24-4)).

circumstances) input data. An [Error](#page-24-9) is recoverable.c*[\(RS\\_AP\\_00142\)](#page-20-0)*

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

[operations"](#page-24-2)) are to be treated in different ways.

opment of certain safety-critical software in the automotive industry.

<span id="page-25-0"></span>**7.2.1.3 Handling of unsuccessful operations in the Adaptive Platform**

The types of unsuccessful operations defined in section [7.2.1.1](#page-24-2) (["Types of unsuccessful](#page-24-2)

26 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

facility without any type safety.

<span id="page-26-2"></span>**[SWS\_CORE\_00002] Handling of Errors** dAn [Error](#page-24-9) shall be returned from the function as an instance of [ara::core::Result](#page-56-5) or [ara::core::Future](#page-93-3).c*[\(RS\\_AP\\_-](#page-20-0)*

<span id="page-26-3"></span>**[SWS\_CORE\_00003] Handling of Violations** dIf a [Violation](#page-24-4) is detected, then the

• explicitly terminating the process abnormally via a call to [ara::core::Abort](#page-183-0)

<span id="page-26-4"></span>**[SWS\_CORE\_00004] Handling of Corruptions** dIf a [Corruption](#page-24-10) is detected, it shall result in unsuccessful process termination, in an implementation-defined way.c*[\(RS\\_-](#page-20-0)*

*Note: It can either be abnormal or normal unsuccessful termination, depending on the implementation's ability to detect the* [Corruption](#page-24-10) *and to react to it by cleaning up*

<span id="page-26-5"></span>**[SWS\_CORE\_00005] Handling of failed default allocations** dA "failed default allo-

For handling [Errors](#page-24-9), there are a number of data types defined that help in dealing

As its name implies, [ara::core::ErrorCode](#page-51-4) is a form of error code; however, it is a class type, loosely modeled on std::error\_code, and thus allows much more sophisticated handling of errors than the simple error codes as used in typical C APIs. It always contains a low-level error code value and a reference to an error do-

The error code value is an enumeration, typically a scoped one. When stored into a [ara::core::ErrorCode](#page-51-4), it is type-erased into an integral type and thus handled similarly to a C-style error code. The error domain reference defines the context for which the error code value is applicable and thus provides some measure of type

An [ara::core::ErrorCode](#page-51-4) also contains a support data value, which *can* be defined by an implementation of the Adaptive Platform to give a vendor-specific addi-

27 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

cation" shall be treated the same as a [Violation](#page-24-4).c*[\(RS\\_AP\\_00142\)](#page-20-0) Note: An error of a custom allocator is not subject to this definition.*

with them. These are described in the following subsections.

• throwing an exception that is not a subclass of [ara::core::Exception](#page-54-4)

*[00142,](#page-20-0) [RS\\_AP\\_00139,](#page-20-1) [RS\\_AP\\_00128\)](#page-10-3)*

operation shall be terminated by either:

<span id="page-26-0"></span>**7.2.1.4 Facilities for Error Handling**

tional piece of data about the error.

<span id="page-26-1"></span>**7.2.1.4.1 ErrorCode**

main.

safety.

c*[\(RS\\_AP\\_00142\)](#page-20-0)*

*[AP\\_00142\)](#page-20-0)*

*resources.*

<span id="page-27-1"></span>**[SWS\_CORE\_10302]**{DRAFT} **Semantics of ErrorCode** dThe type [ara::core::-](#page-51-4) [ErrorCode](#page-51-4) provides a class interface for storing an error condition. It shall contain

• error domain: reference to the context for which the *error code value* is applicable

• support data value: an optional vendor-specific additional piece of data about the

[ara::core::ErrorCode](#page-51-4) instances are usually not created directly, but only via the

An [ara::core::ErrorCode](#page-51-4) is not restricted to any known set of error domains. Its internal type erasure of the enumeration makes sure that it is a simple (i.e., non-

However, comparison of two [ara::core::ErrorCode](#page-51-4) instances only considers the error code value and the error domain reference; the support data value member is not considered for checking equality. This is due to the way [ara::core:-](#page-51-4) [:ErrorCode](#page-51-4) instances are usually compared against a known set of errors for which

Each of these comparisons will create a temporary [ara::core::ErrorCode](#page-51-4) object for the right-hand side of the comparison, and then compare ec against that. Such automatically created instances naturally do not contain any meaningful support data

<span id="page-27-0"></span>**[SWS\_CORE\_10301]**{DRAFT} **Comparison of ara::core::ErrorCode instances** dAny comparison of two [ara::core::ErrorCode](#page-51-4) instances shall consider only the

This frequent creation of temporary [ara::core::ErrorCode](#page-51-4) instances is expected to be so fast as to induce no noticeable runtime cost. This is usually ensured by

<span id="page-27-2"></span>**[SWS\_CORE\_10300]**{DRAFT} **ErrorCode type properties** dClass [ara::core::-](#page-51-4) [ErrorCode](#page-51-4) shall be a *literal type*, as defined in section 3.9-10 [basic.types] of [\[4,](#page-7-7) the

28 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

• error code value: an integral representation of a low-level error code

forwarding form of the function [ara::core::Result::FromError](#page-59-3).

templated) type which can contain arbitrary errors from arbitrary domains.

these properties:

error

c*[\(RS\\_AP\\_00119\)](#page-10-4)*

to check:

value.

<sup>3</sup> // ...

<sup>5</sup> // ...

following members:

• error code value

• error domain

c*[\(RS\\_AP\\_00119\)](#page-10-4)*

<sup>1</sup> ErrorCode ec = ...

<sup>2</sup> if (ec == MyEnum::some\_error)

[ara::core::ErrorCode](#page-51-4) being a *literal type*.

C++14 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<sup>4</sup> else if (ec == AnotherEnum::another\_error)

[ara::core::ErrorDomain](#page-46-6) is the abstract base class for concrete error domains that are defined within Functional Clusters or even Adaptive Applications. This class is

An error domain has an associated error code enumeration and an associated base exception type. Both these are usually defined in the same namespace as the [ara:-](#page-46-6) [:core::ErrorDomain](#page-46-6) subclass. For normalized access to these associated types, type aliases with standardized names are defined within the [ara::core::Error-](#page-46-6)[Domain](#page-46-6) subclass. This makes the ErrorDomain subclass the root of all data about

<span id="page-28-1"></span>**[SWS\_CORE\_10303]**{DRAFT} **Semantics of ErrorDomain** dThe type [ara::](#page-46-6) [core::ErrorDomain](#page-46-6) defines a context for a set of error conditions.c*[\(RS\\_AP\\_00119\)](#page-10-4)*

Identity of error domains is defined in terms of unique identifiers. AUTOSAR-defined error domains are given standardized identifiers; user-defined error domains are also

The [ara::core::ErrorDomain](#page-46-6) class definition requires this unique identifier to be of unsigned 64 bit integer type (std::uint64\_t). The range of possible values is large enough to apply UUID-like generation patterns (for UID-64) even if typical UUIDs have 128 bits and are thus larger than that. When a new error domain is created (either an AUTOSAR defined or an user defined one) an according Id shall be randomly generated, which represents this error domain. The uniqueness and standardization of such an Id per error domain is mandatory, since the exchange of information on occured errors between callee and caller (potentially located at different ECUs) is based

<span id="page-28-2"></span>**[SWS\_CORE\_10401]**{DRAFT} **Identity of ErrorDomains** dTwo instances of [ara:-](#page-46-6) [:core::ErrorDomain](#page-46-6) shall compare equal if and only if their unique identifiers are

Given this definition of identity of error domains, it usually makes sense to have only one single instance of each [ara::core::ErrorDomain](#page-46-6) subclass. While new instances of these subclasses can be created by calling their constructors, the recommended way to gain access to these subclasses is to call their global accessor functions. For instance, the error domain class [ara::core::FutureErrorDomain](#page-89-4) is referenced by calling [ara::core::GetFutureErrorDomain](#page-91-3); within any process space, this will always return a reference to the same global instance of this class.

For error domains that are modeled in ARXML (as [ApApplicationErrorDomain](#page-184-1)), the C++ language binding will create a C++ class for each such [ApApplication-](#page-184-1)[ErrorDomain](#page-184-1). This C++ class will be a subclass of [ara::core::ErrorDomain](#page-46-6),

ara::core has two pre-defined error domains, called [ara::core::CoreErrorDo](#page-85-5)[main](#page-85-5) (containing the set of errors returned by non-Future/Promise facilities from the

29 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

loosely based on std::error\_category, but differs significantly from it.

<span id="page-28-0"></span>**7.2.1.4.2 ErrorDomain**

required to define unique identifiers.

errors.

on this Id.

the same.c*[\(RS\\_AP\\_00119\)](#page-10-4)*

and its name will follow a standard scheme.

ara::core Functional Cluster) and [ara::core::FutureErrorDomain](#page-89-4) (containing

Application programmers usually do not interact with class [ara::core::ErrorDo](#page-46-6)[main](#page-46-6) or its subclasses directly; most access is done via [ara::core::ErrorCode](#page-51-4).

As [ara::core::ErrorDomain](#page-46-6) subclasses are expected to be implicitly referred to from within constant (i.e. compile-time) expressions (typically involving [ara::core:-](#page-51-4)

<span id="page-29-3"></span>**[SWS\_CORE\_10400]**{DRAFT} **ErrorDomain type properties** dClass [ara::core:-](#page-46-6) [:ErrorDomain](#page-46-6) and all its subclasses shall be *literal types*, as defined in section 3.9-10

The [ara::core::Result](#page-56-5) type follows the ValueOrError concept from the C++ proposal p0786 [\[5\]](#page-7-8). It either contains a value (of type ValueType), or an error (of type ErrorType). Both ValueType and ErrorType are template parameters of [ara:-](#page-56-5) [:core::Result](#page-56-5), and due to their templated nature, both value and error can be of any type. However, ErrorType is defaulted to [ara::core::ErrorCode](#page-51-4), and it is

[ara::core::Result](#page-56-5) acts as a "wrapper type" that connects the exception-less API approach using [ara::core::ErrorCode](#page-51-4) with C++ exceptions. As there is a direct mapping between [ara::core::ErrorCode](#page-51-4) and a domain-specific exception type, [ara::core::Result](#page-56-5) allows to "transform" its embedded [ara::core::Er](#page-51-4)[rorCode](#page-51-4) into the appropriate exception type, by calling [ara::core::Result::-](#page-67-3)

<span id="page-29-2"></span>**[SWS\_CORE\_10600]**{DRAFT} **Semantics of ara::core::Result** dThe type [ara::](#page-56-5) [core::Result](#page-56-5) shall provide a means to handle both return values and errors from synchronous function calls in an exception-less way, by providing an encapsulated

• an error *E*, where *E* may be any C++ type; default is [ara::core::ErrorCode](#page-51-4).

[ara::core::Future](#page-93-3) and its companion class [ara::core::Promise](#page-103-4) are closely modeled on std::future and std::promise, but have been adapted to interoperate with [ara::core::Result](#page-56-5). Similar to [ara::core::Result](#page-56-5) described in section [7.2.1.4.3,](#page-29-0) the class [ara::core::Future](#page-93-3) either contains a value, or an error (the Fu-

30 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

expected that this assignment is kept throughout the Adaptive Platform.

errors equivalent to those defined by std::future\_errc).

[:ErrorCode](#page-51-4)), they are expected to be *literal types*.

<span id="page-29-0"></span>**7.2.1.4.3 Result**

[ValueOrThrow](#page-67-3).

return type which may be either:

<span id="page-29-1"></span>**7.2.1.4.4 Future and Promise**

• a value *V*, where *V* may be any C++ type; or

c*[\(RS\\_AP\\_00119,](#page-10-4) [RS\\_AP\\_00142,](#page-20-0) [RS\\_AP\\_00128,](#page-10-3) [RS\\_AP\\_00119\)](#page-10-4)*

[basic.types] of [\[4,](#page-7-7) the C++14 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

ture first has to be in "ready" state, though). Class [ara::core::Promise](#page-103-4) has been adapted in two aspects: std::promise::set\_exception has been removed, and [ara::core::Promise::SetError](#page-106-3) has been introduced in its stead. For [ara::](#page-93-3) [core::Future](#page-93-3), there is a new member function [ara::core::Future::GetRe](#page-95-3)[sult](#page-95-3) that is similar to [ara::core::Future::get](#page-95-4), but never throws an exception

Thus, [ara::core::Future](#page-93-3) as return type allows the same dual approach to error handling as [ara::core::Result](#page-56-5), in that it either works exception-based (with [ara::core::Future::get](#page-95-4)), or exception-free (with [ara::core::Future::Ge-](#page-95-3)

[ara::core::Result](#page-56-5) is a type used for returning values or errors from a *synchronous* function call, whereas [ara::core::Future](#page-93-3) is a type used for returning values or

<span id="page-30-2"></span>**[SWS\_CORE\_10800]**{DRAFT} **Semantics of ara::core::Future and ara::core::Promise** dThe types [ara::core::Future](#page-93-3) and [ara::core::Promise](#page-103-4) shall provide a means to handle both return values and errors from asynchronous function calls in an exception-less way. Together, they provide a means to store a value type *T* or an error type *E* which may be asynchronously retrieved in a thread-safe

By using the classes listed above, all APIs of the Adaptive Platform can be used with either an exception-based or an exception-less error handling workflow. However, no API function will ever treat an [Error](#page-24-9) by throwing an exception directly; it will always return an error code in the form of a [ara::core::Result](#page-56-5) or [ara::core::Future](#page-93-3) return value instead. It is then possible for the caller to "transform" the [Error](#page-24-9) into an exception, typically via the member function [ara::core::Result::ValueOrThrow](#page-67-3).

When working with a C++ compiler that does not support exceptions at all (or one that has been configured to disable them with an option such as g++'s -fnoexceptions), all API functions still show the same behavior. What *does* differ then is that [ara::core::Result::ValueOrThrow](#page-67-3) is not defined – this member function is

The Adaptive Platform defines a base exception type [ara::core::Exception](#page-54-4) for all exceptions defined in the standard. This exception takes a [ara::core::ErrorCode](#page-51-4) object as mandatory constructor argument, similar to the way std::system\_error

31 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

manner at a later point in time.c*[\(RS\\_AP\\_00138,](#page-20-2) [RS\\_AP\\_00128\)](#page-10-3)*

and returns a [ara::core::Result](#page-56-5) instead.

errors from an *asynchronous* function call.

<span id="page-30-0"></span>**7.2.1.5 Duality of ErrorCode and exceptions**

only defined when the compiler does support exceptions.

takes a std::error\_code argument for construction.

<span id="page-30-1"></span>**7.2.1.6 Exception hierarchy**

[tResult](#page-95-3)).

Below this exception base type, there is an additional layer of exception base types,

For error domains that are modeled in ARXML, the C++ language binding will generate an exception class in addition to the ErrorDomain subclass (which is described in section [7.2.1.4.2\)](#page-28-0). This exception class also conforms to a standard naming scheme: <shortname> of [ApApplicationErrorDomain](#page-184-1) plus "Exception" suffix (this makes it distinguishable from the ErrorDomain subclass itself). It is located in the same

Any new software module with significant logical separation from all existing modules

All these are to reside not in the ara::core namespace, but in the "target" one.

<span id="page-31-2"></span>**[SWS\_CORE\_10999]**{DRAFT} **Custom error domain scope** dThe [ara::core::-](#page-46-6) [ErrorDomain](#page-46-6) subclass and the corresponding enumeration, exception base class, global accessor function, and the MakeErrorCode overload shall be defined in the same namespace as the software module for which they are being specified.c*[\(RS\\_-](#page-10-5)*

*Note: This is to help making sure that the C++ ADL mechanism works as expected by*

An error domain defined in the way specified in this section is suitable to be used for

Throughout this section, the character sequence <SN> is a placeholder for the *short-*

The error condition enumeration describes all known error conditions of the new software module. It should be reasonably fine-grained to allow users to differentiate error

32 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

of the Adaptive Platform should define one or more own error domains.

namespace as the corresponding ErrorDomain subclass.

one for each error domain.

<span id="page-31-0"></span>**7.2.1.7 Creating new error domains**

• an error condition enumeration

• an [ara::core::ErrorDomain](#page-46-6) subclass

• a global MakeErrorCode function overload

the [ApApplicationErrorDomain](#page-184-1) model element.

conditions that they might want to handle in different ways.

*name* of the [ApApplicationErrorDomain](#page-184-1).

<span id="page-31-1"></span>**7.2.1.7.1 Error condition enumeration**

• a global ErrorDomain subclass accessor function

An error domain consists of:

*[AP\\_00130\)](#page-10-5)*

*other parts of this standard.*

• an exception base class

<span id="page-32-2"></span>**[SWS\_CORE\_10900]**{DRAFT} **Error condition enumeration type** dEach error domain shall define an error condition enum class with the base type [ara::core::-](#page-46-7) [ErrorDomain::CodeType](#page-46-7) that holds all error conditions of that error domain.c*[\(RS\\_-](#page-10-5)*

<span id="page-32-3"></span>**[SWS\_CORE\_10901]**{DRAFT} **Error condition enumeration naming** dError domain error condition enumerations shall follow the naming scheme <SN>Errc, where <SN>

<span id="page-32-4"></span>**[SWS\_CORE\_10902]**{DRAFT} **Error condition enumeration contents** dError domain error condition enumerations shall not contain any values that indicate success.c

<span id="page-32-5"></span>**[SWS\_CORE\_10903]**{DRAFT} **Error condition enumeration numbers** dError domain error condition enumerations shall keep the number 0 unassigned.c*[\(RS\\_AP\\_-](#page-10-5)*

As a complement to the error condition enumeration, an exception base class for this error domain also needs to be defined. This exception base class is used for the

Additional exception types can be defined by the software module, but all these then

<span id="page-32-6"></span>**[SWS\_CORE\_10910]**{DRAFT} **ErrorDomain exception base type** dEach error domain shall define an exception base type that is a subclass of [ara::core::Excep-](#page-54-4)

<span id="page-32-7"></span>**[SWS\_CORE\_10911]**{DRAFT} **ErrorDomain exception base type naming** dAll error domain exception base types specified by [\[SWS\\_CORE\\_10910\]](#page-32-6) shall follow the naming scheme <SN>Exception, where <SN> is the shortname of the [ApApplica-](#page-184-1)

<span id="page-32-8"></span>**[SWS\_CORE\_10912]**{DRAFT} **ErrorDomain exception type hierarchy** dAll additional exception types defined by a software module shall have the exception base

Then, a new class is created that derives from [ara::core::ErrorDomain](#page-46-6) and overrides all the pure virtual member functions. In addition to that, it also needs to define in its scope a type alias called Errc for the error condition enumeration, as well as another type alias called Exception for the exception base class for this new error

33 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

type specified by [\[SWS\\_CORE\\_10910\]](#page-32-6) as a base class.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

"transformation" of an [ara::core::ErrorCode](#page-51-4) object into an exception.

is the shortname of the [ApApplicationErrorDomain](#page-184-1).c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*[AP\\_00130\)](#page-10-5)*

*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-32-0"></span>**7.2.1.7.2 Exception base class**

derive from this base type.

[tion](#page-54-4).c*[\(RS\\_AP\\_00130\)](#page-10-5)*

[tionErrorDomain](#page-184-1).c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-32-1"></span>**7.2.1.7.3 ErrorDomain subclass**

domain.

*[00130\)](#page-10-5)*

<span id="page-33-0"></span>**[SWS\_CORE\_10930]**{DRAFT} **ErrorDomain subclass type** dEach error domain shall define a class type that derives publicly from [ara::core::ErrorDomain](#page-46-6).c

<span id="page-33-1"></span>**[SWS\_CORE\_10931]**{DRAFT} **ErrorDomain subclass naming** dAll subclasses of [ara::core::ErrorDomain](#page-46-6) shall follow the naming scheme <SN>ErrorDomain, where <SN> is the shortname of the [ApApplicationErrorDomain](#page-184-1).c*[\(RS\\_AP\\_-](#page-10-5)*

<span id="page-33-2"></span>**[SWS\_CORE\_10932]**{DRAFT} **ErrorDomain subclass non-extensibility** dAll subclasses of [ara::core::ErrorDomain](#page-46-6) shall be final.c*[\(RS\\_AP\\_00130,](#page-10-5) [RS\\_AP\\_-](#page-20-3)*

<span id="page-33-3"></span>**[SWS\_CORE\_10933]**{DRAFT} **ErrorDomain subclass Errc symbol** dAll subclasses of [ara::core::ErrorDomain](#page-46-6) shall contain in their scope a type alias called Errc that refers to the error condition enumeration defined by [\[SWS\\_CORE\\_10900\]](#page-32-2).c*[\(RS\\_-](#page-10-5)*

<span id="page-33-4"></span>**[SWS\_CORE\_10934]**{DRAFT} **ErrorDomain subclass Exception symbol** dAll subclasses of [ara::core::ErrorDomain](#page-46-6) shall contain in their scope a type alias called Exception that refers to the exception base type defined by [\[SWS\\_CORE\\_10910\]](#page-32-6).c

All ErrorDomain subclasses are usable from within constant expressions, see [\[SWS\\_CORE\\_10400\]](#page-29-3). In particular, this includes that ErrorDomain subclasses can

In order to further ease working with error domains, all member functions of the ErrorDomain subclass are required to be noexcept, with the obvious exception of

<span id="page-33-5"></span>**[SWS\_CORE\_10950]**{DRAFT} **ErrorDomain subclass member function property** dWith the exception of [ara::core::ErrorDomain::ThrowAsException](#page-50-2), all public member functions of all ErrorDomain subclasses shall be noexcept.c*[\(RS\\_AP\\_-](#page-10-5)*

The virtual member function [ara::core::ErrorDomain::Name](#page-50-3) returns the short-

<span id="page-33-6"></span>**[SWS\_CORE\_10951]**{DRAFT} **ErrorDomain subclass shortname retrieval** dThe return value of an error domain's [ara::core::ErrorDomain::Name](#page-50-3) member function shall be equal to the shortname of the [ApApplicationErrorDomain](#page-184-1).c*[\(RS\\_-](#page-10-5)*

Each error domain has an identifier that is used to determine equality of error domains. The error domains that are pre-defined by the Adaptive Platform have standardized identifiers. Application-specific error domains should make sure their identifiers are

<span id="page-33-7"></span>**[SWS\_CORE\_10952]**{DRAFT} **ErrorDomain subclass unique identifier retrieval** dThe return value of an error domain's [ara::core::ErrorDomain::Id](#page-49-4) mem-

34 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

name of the [ApApplicationErrorDomain](#page-184-1), mostly for logging purposes.

*[\(RS\\_AP\\_00130\)](#page-10-5)*

*[00130\)](#page-10-5)*

*[00140\)](#page-20-3)*

*[AP\\_00130\)](#page-10-5)*

*[00130\)](#page-10-5)*

*[AP\\_00130\)](#page-10-5)*

system-wide unique.

*[\(RS\\_AP\\_00130\)](#page-10-5)*

be defined as constexpr global variables.

[ara::core::ErrorDomain::ThrowAsException](#page-50-2).

ber function shall be a unique identifier that follows the rules defined by

<span id="page-34-2"></span>**[SWS\_CORE\_10953]**{DRAFT} **Throwing ErrorCodes as exceptions** dThe type of an exception thrown by the ErrorDomain subclass's implementation of [ara::](#page-50-2) [core::ErrorDomain::ThrowAsException](#page-50-2) shall derive from that ErrorDomain subclass's Exception type alias defined by [\[SWS\\_CORE\\_10934\]](#page-33-4).c*[\(RS\\_AP\\_00130\)](#page-10-5)*

A global accessor function for the new error domain class is to be defined. For an error domain class MyErrorDomain, the accessor function is named GetMyError-Domain. This accessor function returns a reference to a single global instance of that class. This accessor function shall be fully constexpr-capable; this in turn implies that the ErrorDomain subclass also shall be constexpr-constructible (see

<span id="page-34-3"></span>**[SWS\_CORE\_10980]**{DRAFT} **ErrorDomain subclass accessor function** dFor all subclasses of [ara::core::ErrorDomain](#page-46-6), there shall be a global constexpr function that returns a reference-to-const to a singleton instance of it.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-34-4"></span>**[SWS\_CORE\_10981]**{DRAFT} **ErrorDomain subclass accessor function naming** dAll [ara::core::ErrorDomain](#page-46-6) subclass accessor functions shall follow the naming scheme Get<SN>ErrorDomain, where <SN> is the shortname of the [ApApplica-](#page-184-1)

<span id="page-34-5"></span>**[SWS\_CORE\_10982]**{DRAFT} **ErrorDomain subclass accessor function** dAll [ara::core::ErrorDomain](#page-46-6) subclass accessor functions shall have a return type of

And finally, a global factory function MakeErrorCode needs to be defined, which is implicitly used by the convenience constructors of class [ara::core::ErrorCode](#page-51-4). This factory function will make use of the global accessor function for the error domain subclass, and call the type-erased constructor of class [ara::core::ErrorCode](#page-51-4).

<span id="page-34-6"></span>**[SWS\_CORE\_10990]**{DRAFT} **MakeErrorCode overload for new error domains** dFor all subclasses of [ara::core::ErrorDomain](#page-46-6), there shall be a constexpr overload of the global function MakeErrorCode that creates an [ara::core::Er](#page-51-4)[rorCode](#page-51-4) instance for a given error condition value within the [ara::core::Error-](#page-46-6)

<span id="page-34-7"></span>**[SWS\_CORE\_10991]**{DRAFT} **MakeErrorCode overload signature** dAll overloads

35 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

of the global function MakeErrorCode shall have the following signature:

An ErrorDomain can "transform" an ErrorCode into an exception.

<span id="page-34-0"></span>**7.2.1.7.4 Global ErrorDomain subclass accessor function**

[\[SWS\\_CORE\\_00010\]](#page-36-2).c*[\(RS\\_AP\\_00130\)](#page-10-5)*

[\[SWS\\_CORE\\_10400\]](#page-29-3)).

[tionErrorDomain](#page-184-1).c*[\(RS\\_AP\\_00130\)](#page-10-5)*

const ErrorDomain&.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-34-1"></span>**7.2.1.7.5 Global MakeErrorCode overload**

[Domain](#page-46-6) subclass's error condition range.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

constexpr ErrorCode MakeErrorCode(<SN>Errc code, ErrorDomain::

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

36 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

where <SN> is the shortname of the [ApApplicationErrorDomain](#page-184-1).c*[\(RS\\_AP\\_-](#page-10-5)*

SupportDataType data) noexcept;

<span id="page-35-0"></span>**7.2.1.7.6 C++ pseudo code example**

using Errc = <SN>Errc;

using Exception = <SN>Exception;

constexpr <SN>ErrorDomain() noexcept;

const noexcept override;

noexcept(false) override;

const char\* Name() const noexcept override;

ErrorDomain::SupportDataType data) noexcept;

namespace my

// ...

*[00130\)](#page-10-5)*

 { 

{

 }; 

{

 }; 

{

 }; 

} // namespace my

user-defined IDs.

<span id="page-35-1"></span>**7.2.1.8 AUTOSAR error domains**

public:

public:

User-defined IDs have their top-bit set to 0 and can use the remaining 63 bits to provide uniqueness. IDs with their top-bit set to 1 are reserved for AUTOSAR and stack vendor

<span id="page-36-2"></span>**[SWS\_CORE\_00010]**{DRAFT} **Error domain identifier** dAll error domains shall have a system-wide unique identifier that is represented as a 64-bit unsigned integer value.c

<span id="page-36-3"></span>**[SWS\_CORE\_00011]**{DRAFT} **AUTOSAR error domain range** dError domain identifiers where bit #63 is set to 1 and bit #62 is set to 0 are reserved for AUTOSAR-defined

<span id="page-36-6"></span>**[SWS\_CORE\_00016]**{DRAFT} **Vendor-defined error domain range** dError domain identifiers where the top 32 bits (i.e. bit #63..#32) are equal to 0xc000'0000 are reserved for vendor-specific error domains. Bits #31..#16 hold the vendor's numerical identifier, and bits #15..#0 can be used by each vendor for error domain identifiers.c

<span id="page-36-4"></span>**[SWS\_CORE\_00013] The Future error domain** dThere shall be an error domain [ara::core::FutureErrorDomain](#page-89-4) for all errors originating from the interaction of the classes [ara::core::Future](#page-93-3) and [ara::core::Promise](#page-103-4). It shall have the

<span id="page-36-5"></span>**[SWS\_CORE\_00014] The Core error domain** dThere shall be an error domain [ara::core::CoreErrorDomain](#page-85-5) for errors originating from non-Future/Promise facilities of ara::core. It shall have the shortname Core and the identifier

An *async-signal-safe* function is one that can be safely called from within a POSIX

[\[6,](#page-7-9) The POSIX standard] defines a set of functions that are guaranteed to be asyncsignal-safe; all functions not on that list need to be assumed unsuitable to be called within a signal handler. This includes all ARA APIs, as it is not specified (and in general not possible to determine) which other functions (whether from POSIX or from other

Usage of any ARA API within a signal handler will result in undefined behavior of the

If a [Violation](#page-24-4) has been detected by the implementation of an API function, [\[SWS\\_CORE\\_00003\]](#page-26-3) mandates to abort this operation immediately. It allows two ways

37 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

shortname Future and the identifier 0x8000'0000'0000'0013.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

use.

*[\(RS\\_AP\\_00130\)](#page-10-5)*

*[\(RS\\_AP\\_00130\)](#page-10-5)*

error domains.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

0x8000'0000'0000'0014.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

standards or implementations) are called within them.

application, unless otherwise specified.

<span id="page-36-1"></span>**7.2.3 Explicit Operation Abortion**

<span id="page-36-0"></span>**7.2.2 Async signal safety**

signal handler.

to do this; either by throwing certain kinds of exceptions (if the implementation supports

Calling [ara::core::Abort](#page-183-0) will result in an [Explicit Operation Abortion](#page-7-10), which usually leads to an Unexpected Termination as defined by [\[7\]](#page-7-11). This section

Like std::abort, calling [ara::core::Abort](#page-183-0) is meant to terminate the current process abnormally and immediately, without performing stack unwinding and without call-

<span id="page-37-1"></span>**[SWS\_CORE\_12402]**{DRAFT} **"Noreturn" property for Abort** dThe function [ara:-](#page-183-0)

<span id="page-37-2"></span>**[SWS\_CORE\_12403]**{DRAFT} **Logging of Explicit Operation Abortion** dCalling [ara::core::Abort](#page-183-0) shall result in a log message, which shall contain the string that has been passed to the function as argument, being output to the process's standard

<span id="page-37-4"></span>**[SWS\_CORE\_12407]**{DRAFT} **Thread-safety of Explicit Operation Abortion** dWhile a call to [ara::core::Abort](#page-183-0) is in progress, other calls to this function shall

[ara::core::Abort](#page-183-0) provides a means to add a "hook" into the system, by calling [ara::core::SetAbortHandler](#page-182-3), similar to the way std::atexit allows to install a callback for the std::exit mechanism. Unlike std::atexit, however, it is only

<span id="page-37-3"></span>**[SWS\_CORE\_12404]**{DRAFT} **AbortHandler invocation** dCalling [ara::core::-](#page-183-0) [Abort](#page-183-0) shall invoke the AbortHandler – if it has been set – after the log message as

This handler can be installed with [ara::core::SetAbortHandler](#page-182-3). It is invoked in turn when [ara::core::Abort](#page-183-0) is called, and it may perform arbitrary operations and

The use of non-local goto operations, including std::longjmp, is strongly discouraged and also expressively prohibited by MISRA, the AUTOSAR C++14 Coding Guide-

38 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

possible to set exactly *one* handler with [ara::core::SetAbortHandler](#page-182-3).

then has these four principal choices for its final statements: it can either

• perform a non-local goto operation such as std::longjmp.

C++ exceptions), or by calling [ara::core::Abort](#page-183-0).

[:core::Abort](#page-183-0) shall not return to its caller.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

per [\[SWS\\_CORE\\_12403\]](#page-37-2) has been output.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

• defer function return by entering an infinite loop, or

defines the behavior of this mechanism.

ing destructors of static objects.

error stream.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-37-0"></span>**7.2.3.1 AbortHandler**

• terminate the process, or

• return from the function call, or

lines, and most other coding guidelines as well.

block the calling threads.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

Similarly, deferring function return by entering an infinite loop is discouraged as well; while this still leads to the desired outcome that the *operation* which caused a [Viola](#page-24-4)[tion](#page-24-4) has been aborted, it will do so at the cost of "defunct'ing" the calling thread and risking the destabilization of the software, which already has encountered a [Viola-](#page-24-4)

An AbortHandler that terminates the process is strongly advised to do so by calling std::abort. This will make sure that the Unexpected Termination is properly

If the AbortHandler returns, or if no AbortHandler is defined at all, then the final

<span id="page-38-1"></span>**[SWS\_CORE\_12405]**{DRAFT} **Final action without AbortHandler** dIf there is no custom [ara::core::AbortHandler](#page-182-4) that has been installed with [ara::core:-](#page-182-3) [:SetAbortHandler](#page-182-3), then the implementation of [ara::core::Abort](#page-183-0) shall call

<span id="page-38-2"></span>**[SWS\_CORE\_12406]**{DRAFT} **Final action with a returning AbortHandler** dIf there is a custom [ara::core::AbortHandler](#page-182-4) that has been installed with [ara::core:-](#page-182-3) [:SetAbortHandler](#page-182-3) and it returns, then the implementation of [ara::core::Abort](#page-183-0)

In addition to the [ara::core::AbortHandler](#page-182-4), or alternatively to it, the application

The signal handler for SIGABRT has the same choices of actions as the [ara::core:-](#page-182-4) [:AbortHandler](#page-182-4): it can terminate the process, return from the function call, defer function return by entering an infinite loop, or perform a non-local goto operation. The same caveats as for the [ara::core::AbortHandler](#page-182-4) apply here: non-local goto

If the SIGABRT handler does not return, it should in general terminate abnormally with SIGABRT. To do this without entering an infinite loop, it should restore the default disposition of SIGABRT with std::signal(SIGABRT, SIG\_DFL) and then re-raise

This "second step" of influence that the SIGABRT handler provides allows applications that are already handling other synchronous signals such as SIGSEGV or SIGFPE to

39 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

can also influence this mechanism by installing a signal handler for SIGABRT.

seen by Execution Management as an Abnormal Termination as well.

action of [ara::core::Abort](#page-183-0) is to call std::abort.

std::abort().c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-38-0"></span>**7.2.3.2 SIGABRT handler**

treat SIGABRT the same way.

shall call std::abort().c*[\(RS\\_AP\\_00130\)](#page-10-5)*

operations and infinite loops should be avoided.

SIGABRT with e.g. std::raise(SIGABORT).

[tion](#page-24-4).

Instances of [ara::core::InstanceSpecifier](#page-157-5) are used to identify service port prototype instances within the AUTOSAR meta-model and are therefore used in the ara::com API and elsewhere. A detailed description and background can be found in [\[8\]](#page-8-0) sections 6.1 ("Instance Identifiers") and 9.4.4 ("Usage of meta-model identifiers

[ara::core::InstanceSpecifier](#page-157-5) can conceptually be understood to be a wrapper for a string representation of a valid meta-model path. It is designed to be either constructed from a string representation via a factory method [ara::core::Instance-](#page-159-3)[Specifier::Create](#page-159-3), which provides an exception-free solution, or directly by using the constructor, which might throw an exception if the string representation is invalid.

<span id="page-39-5"></span>**[SWS\_CORE\_10200] Valid InstanceSpecifier representations** dThe content of a valid [ara::core::InstanceSpecifier](#page-157-5) consists of a "/"-separated list of model element names starting from an Executable to the respective PortPrototype to

<span id="page-39-6"></span>**[SWS\_CORE\_10201] Validation of meta-model paths** dThe construction mechanisms of class [ara::core::InstanceSpecifier](#page-157-5) shall reject meta-model paths that are syntactically invalid according to the syntax rules defined in

<span id="page-39-7"></span>**[SWS\_CORE\_10202] Construction of InstanceSpecifier objects** dAPIs for construction of [ara::core::InstanceSpecifier](#page-157-5) objects shall be available in both

A [ara::core::ScaleLinearAndTexttable](#page-163-3) type is a struct type that emulates an enumeration type with extended capabilities, such as those given in [\[9,](#page-8-1) the C++17

In particular, it can hold the values of the enumeration, but also any value of the under-

In addition to AUTOSAR-devised data types, which are mentioned in the previous sections, the Adaptive Platform also contains a number of generic data types and helper

40 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

which the [ara::core::InstanceSpecifier](#page-157-5) shall apply.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-39-0"></span>**7.2.4 Advanced data types**

<span id="page-39-2"></span>**7.2.4.1.1 InstanceSpecifier**

within ara::com based application code").

[\[SWS\\_CORE\\_10200\]](#page-39-5).c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-39-3"></span>**7.2.4.1.2 ScaleLinearAndTexttable**

standard]

functions.

potentially-throwing and non-throwing form.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

lying type of the Enumeration Data Type with which it was defined.

<span id="page-39-4"></span>**7.2.4.2 Types derived from the base C++ standard**

<span id="page-39-1"></span>**7.2.4.1 AUTOSAR types**

Some types are already contained in [\[4,](#page-7-7) the C++14 standard]; however, types with almost identical behavior are re-defined within the ara::core namespace. The reason for this is that the memory allocation behavior of the std:: types is often unsuitable for automotive purposes. Thus, the ara::core ones define their own memory allocation behavior, and perform some other necessary adaptions as well, including about

<span id="page-40-3"></span>**[SWS\_CORE\_00040]**{DRAFT} **Errors originating from C++ standard classes** dFor the classes in ara::core specified below in terms of the corresponding classes of the C++ standard, all functions that are specified by [\[4,](#page-7-7) the C++14 standard], [\[9,](#page-8-1) the C++17 standard], or [\[10,](#page-8-2) the draft C++20 standard] to throw any exceptions, are instead spec-

This section describes the [ara::core::Array](#page-112-6) type that represents a container

[ara::core::Array](#page-112-6) is an almost-equivalent of std::array, and most type proper-

• std::array::at has been omitted (in order to avoid mandatory exception han-

<span id="page-40-4"></span>**[SWS\_CORE\_11200] Array base behavior** d[ara::core::Array](#page-112-6) and all its member functions and supporting constructs shall behave identical to those of header <array> from [\[4,](#page-7-7) the C++14 standard], except for the differences specified in this document.c

The C++ std::chrono library defines a number of concepts and types for handling time and durations. One of these concepts is that of a "clock" which is able to create snapshots of specific "time points". When talking about clocks and time points, the three qualities *resolution*, *precision*, and *accuracy* are distinguished within this docu-

• The resolution relates to the smallest increment that can be expressed with

41 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

ified to be the cause of a [Violation](#page-24-4) when they do so.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

Examples for such data types are: Array, Vector, Map, and String.

ties of std::array apply to [ara::core::Array](#page-112-6) as well.

These differences to std::array are intended:

the throwing of exceptions.

<span id="page-40-0"></span>**7.2.4.2.1 Array**

dling)

*[\(RS\\_AP\\_00130\)](#page-10-5)*

ment as follows:

<span id="page-40-1"></span>**7.2.4.2.2 SteadyClock**

<span id="page-40-2"></span>**7.2.4.2.2.1 Definitions of terms**

<span id="page-40-5"></span>the clock's measurement data type.

which encapsulates fixed size arrays.

For clocks of the POSIX clock\_gettime API, the [resolution](#page-40-5) is implicitly defined as nanoseconds by the API's usage of struct timespec with its time-

<span id="page-41-1"></span>For C++ clocks of the std::chrono APIs, the [resolution](#page-40-5) is variable.

• The precision of a clock is the smallest time interval that its timer is able to measure. The [precision](#page-41-1) is implementation-defined and depends on the properties and capabilities of the physical machine as well as the operating system.

<span id="page-41-3"></span><span id="page-41-2"></span>• The accuracy of a clock is the relation between the reported value and the truth.

In addition to that, the epoch is an important property of a clock as well, as it defines the base of the time range that can originate from a clock. Clocks that measure calendar time often use "Unix time", which is given as number of seconds (without leap

Clocks that place more emphasis on high [precision](#page-41-1) often do not relate to calendar time at all, but generate timestamps as offsets from something like the power-up time

The C++ std::chrono library defines a number of standard clocks. Amongst these is std::chrono::steady\_clock, which represents a monotonic clock whose time

However, the C++ standard does not place any requirements on the [resolution](#page-40-5), [precision](#page-41-1), and [accuracy](#page-41-2) of this clock. The undefinedness of its [resolution](#page-40-5) can pose some difficulties for application programmers, but these can usually be solved by agreeing on a common – or minimum – [resolution](#page-40-5). The [precision](#page-41-1) and [ac](#page-41-2)[curacy](#page-41-2) are always dependent on the physical properties of the machine and of the

The Adaptive Platform defines [ara::core::SteadyClock](#page-155-3) as a std::chronocompatible clock with nanosecond [resolution](#page-40-5) and a std::int64\_t datatype. Its [precision](#page-41-1) and [accuracy](#page-41-2) are still implementation-defined and can be given as characteristic values of a concrete platform. Its [epoch](#page-41-3) is the power-up time of the ECU. With these properties, timestamps generated by [ara::core::SteadyClock](#page-155-3) will not

It is the standard clock of the Adaptive Platform and should be used for most timekeep-

The properties of [ara::core::SteadyClock](#page-155-3) imply that a type alias to std::chrono::steady\_clock is a conforming implementation of [ara::core:-](#page-155-3) [:SteadyClock](#page-155-3), if std::chrono::steady\_clock::period is equivalent to std::nano, and std::chrono::steady\_clock::rep is a 64-bit signed integer

42 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

seconds) since the "Unix Epoch", which is 1970-01-01, 00:00:00 UTC.

<span id="page-41-0"></span>**7.2.4.2.2.2 Clocks in the Adaptive Platform**

points are strictly increasing with a fixed interval.

overflow until 292 years after its [epoch](#page-41-3).

type such as std::int64\_t.

spec::tv\_nsec field.

of the system.

operating system.

ing purposes.

<span id="page-42-7"></span>**[SWS\_CORE\_11800] SteadyClock type requirements** dClass [ara::core::-](#page-155-3) [SteadyClock](#page-155-3) shall meet the requirements of *TrivialClock* from [\[4,](#page-7-7) the C++14 stan-

<span id="page-42-8"></span>**[SWS\_CORE\_11801] Epoch of SteadyClock** dThe [epoch](#page-41-3) of [ara::core::-](#page-155-3)

These types have been defined in or proposed for a newer C++ standard, and the Adaptive Platform includes them into the ara::core namespace, usually because

[ara::core::Byte](#page-174-4) is a type that is able to hold a "byte" of the machine. It is an own

The definitions of this section have been carefully set up in a way to make std::byte from [\[9,](#page-8-1) the C++17 standard] a conforming implementation, but also allow a class-

Unlike std::byte from [\[9,](#page-8-1) the C++17 standard], it is implementation-defined whether [ara::core::Byte](#page-174-4) can be used for type aliasing without triggering Undefined Behav-

<span id="page-42-2"></span>**[SWS\_CORE\_10100] Type property of ara::core::Byte** dThe type [ara:-](#page-174-4) [:core::Byte](#page-174-4) shall not be an integral type. In particular, the value std::is\_integral<ara::core::Byte>::value shall be 0.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-42-3"></span>**[SWS\_CORE\_10101] Size of type ara::core::Byte** dThe size (in bytes) of an instance of type [ara::core::Byte](#page-174-4) (determined with sizeof(ara::core::Byte)) shall be

<span id="page-42-4"></span>**[SWS\_CORE\_10102] Value range of type ara::core::Byte** dThe value of an instance of type [ara::core::Byte](#page-174-4) shall be constrained to the range

<span id="page-42-5"></span>**[SWS\_CORE\_10103] Creation of ara::core::Byte instances** dAn instance of type [ara::core::Byte](#page-174-4) shall be creatable from an integral type with brace-initialization syntax. This initialization shall also be possible when called in a constant expression. If the initializer value is outside the value range of type [ara::core::Byte](#page-174-4) (see

<span id="page-42-6"></span>**[SWS\_CORE\_10104] Default-constructed ara::core::Byte instances** dAn instance of type [ara::core::Byte](#page-174-4) shall be constructible without giving an initializer value.

43 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[0..std::numeric\_limits<unsigned char>::max()].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

[\[SWS\\_CORE\\_10102\]](#page-42-4)), the behavior is undefined.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

Examples for such data types are: Optional, StringView, Span, and Variant.

[SteadyClock](#page-155-3) shall be the system start-up.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-42-0"></span>**7.2.4.3 Types derived from newer C++ standards**

they are necessary for certain constructs of the Manifest.

dard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-42-1"></span>**7.2.4.3.1 ara::core::Byte**

ior.

1.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

type distinct from any other type.

based implementation with only C++14 means.

Such a variable definition shall incur no runtime cost, and the value of the instance

<span id="page-43-1"></span>**[SWS\_CORE\_10105] Destructor of type ara::core::Byte** dThe destructor of type

<span id="page-43-2"></span>**[SWS\_CORE\_10106] Implicit conversion from other types** dThe type [ara::](#page-174-4) [core::Byte](#page-174-4) shall not be implicitly convertible from any other type.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-43-3"></span>**[SWS\_CORE\_10107] Implicit conversion to other types** dThe type [ara::core:-](#page-174-4) [:Byte](#page-174-4) shall allow no implicit conversion to any other type, including bool.c*[\(RS\\_AP\\_-](#page-10-5)*

<span id="page-43-4"></span>**[SWS\_CORE\_10108] Conversion to unsigned char** dThe type [ara::core::Byte](#page-174-4) shall allow conversion to unsigned char with a static\_cast<> expression. This conversion shall also be possible when called in a constant expression.c*[\(RS\\_AP\\_-](#page-10-5)*

<span id="page-43-5"></span>**[SWS\_CORE\_10109] Equality comparison for ara::core::Byte** dThe type [ara::](#page-174-4) [core::Byte](#page-174-4) shall be comparable for equality with other instances of type [ara::](#page-174-4) [core::Byte](#page-174-4). This comparison shall also be possible when called in a constant ex-

<span id="page-43-6"></span>**[SWS\_CORE\_10110] Non-equality comparison for ara::core::Byte** dThe type [ara::core::Byte](#page-174-4) shall be comparable for non-equality with other instances of type [ara::core::Byte](#page-174-4). This comparison shall also be possible when called in a constant

This section describes the global initialization and shutdown of the ARA framework. Before the framework is initialized, and after the it is deinitialized, not all ARA function-

While it is usually possible for a framework implementation to initialize all parts of the framework in an "initialize on first use" fashion, this might not always be desirable, as it

For this reason, there exist initialization and shutdown functions that may be used by the framework vendor to initialize/shutdown the framework to an extent that no lazy

On the other hand, another framework implementation might well have empty implementations of these functions, e.g. if this framework chooses to fully adopt the "initialize

<span id="page-43-7"></span>**[SWS\_CORE\_15003]**{DRAFT} **Startup and initialization of ARA** dThe [ara::](#page-181-5) [core::Initialize](#page-181-5) function shall initiate the start-up of the ARA framework, which

44 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

shall have indeterminate content.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

[ara::core::Byte](#page-174-4) shall be trivial.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*[00130\)](#page-10-5)*

*[00130\)](#page-10-5)*

pression.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

expression.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

ality may be available.

on first use" idiom.

<span id="page-43-0"></span>**7.2.5 Initialization and Shutdown**

initialization during runtime is necessary.

might include (but is not limited to):

introduces potentially noticeable delays during runtime.

• initialization of ARA framework specific data structures

• orderly shutdown of spawned background threads

• deallocation of dynamically allocated memory

• deallocation of other system resources

<span id="page-44-2"></span>**[SWS\_CORE\_15004]**{DRAFT} **Shutdown and de-initialization of ARA** dThe [ara:-](#page-181-6) [:core::Deinitialize](#page-181-6) function shall initiate the shutdown of the ARA framework,

An error returned by [ara::core::Deinitialize](#page-181-6) is the only way for the ARA to report an error that is guaranteed to be available, e.g. in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during deinitialization without ara::log. A typical error case to be reported here is that the user is

Calling [ara::core::Deinitialize](#page-181-6) while ARA APIs are still being called concur-

For a proper shutdown, it is also expected that [ara::core::Deinitialize](#page-181-6) is called

<span id="page-44-0"></span>**[SWS\_CORE\_15001]**{DRAFT} **Handling of interaction with the ARA of an un- /deinitialized runtime** dA call to any ARA API (other than the ones mentioned in [\[SWS\\_CORE\\_15002\]](#page-44-1)) without prior call to [ara::core::Initialize](#page-181-5) shall be treated by the Functional Cluster implementation as a [Violation](#page-24-4).c*[\(RS\\_AP\\_00142\)](#page-20-0)*

The rationale to treat this as a [Violation](#page-24-4) is that such occurrences cannot be handled by the caller of the API at the point in time where the error is detected. Aborting execution is the only way to signal this kind of systematic error and prevent later failures.

<span id="page-44-1"></span>**[SWS\_CORE\_15002]**{DRAFT} **Special ara::core types to be used without initialization** dA small subset of ara::core types and functions shall be usable indepen-

• [ara::core::ErrorCode](#page-51-4) and all its member functions and supporting con-

• ara::core::StringView and all its member functions and supporting con-

• [ara::core::Result](#page-56-5) and all its member functions and supporting constructs,

45 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

dently of initialization with [ara::core::Initialize](#page-181-5). These are:

except for [ara::core::Result::ValueOrThrow](#page-67-3)

rently results in undefined behavior of the application and the framework.

• initialization of system resources

• spawning of background threads

which might include (but is not limited to):

still holding some resource from the ARA.

before the statically initialized data is destructed.

structs (including global operators)

structs (including global operators)

c*[\(RS\\_Main\\_00011\)](#page-20-4)*

c*[\(RS\\_Main\\_00011\)](#page-20-4)*

• [ara::core::ErrorDomain](#page-46-6) and all its member functions and its subclasses, as long as they adhere to [\[SWS\\_CORE\\_10400\]](#page-29-3), but excluding <Prefix>Er-

The rationale for the exception for this subset is the intended use before initialization and that these types are used as part of the initialization ([ara::core::Result](#page-56-5),

46 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rorDomain::ThrowAsException.

[ara::core::ErrorCode](#page-51-4), [ara::core::ErrorDomain](#page-46-6)).

c*[\(RS\\_AP\\_00142\)](#page-20-0)*

<span id="page-46-0"></span>**8 API specification**

<span id="page-46-1"></span>**8.1 C++ language binding**

<span id="page-46-2"></span>**8.1.1 ErrorDomain data type**

<span id="page-46-3"></span>**[SWS\_CORE\_00110]**{DRAFT} d

*Scope:* namespace ara::core

<span id="page-46-4"></span>**[SWS\_CORE\_00121]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Syntax:* using IdType = std::uint64\_t; *Header file:* #include "ara/core/error\_domain.h"

*Description:* Alias type for a unique ErrorDomain identifier type .

*Kind:* type alias *Symbol:* IdType

*Derived from:* std::uint64\_t

<span id="page-46-5"></span>**[SWS\_CORE\_00122]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Kind:* type alias *Symbol:* CodeType

*Derived from:* std::int32\_t

*Syntax:* class ErrorDomain {...}; *Header file:* #include "ara/core/error\_domain.h" *Description:* Encapsulation of an error domain.

*Kind:* class *Symbol:* ErrorDomain

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

class for error domain implementations.

symbols have public visibility unless otherwise noted.

All symbols described in this chapter reside within the namespace ara::core. All

This section describes the ara::core::ErrorDomain type that constitutes a base

mapping of such error code values to textual representations.

<span id="page-46-7"></span>5

47 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-46-6"></span>An error domain is the controlling entity for ErrorCode's error code values, and defines the

<span id="page-46-8"></span>This class is a literal type, and subclasses are strongly advised to be literal types as well.

<span id="page-47-4"></span>4

*Syntax:* using CodeType = std::int32\_t; *Header file:* #include "ara/core/error\_domain.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-47-0"></span>**[SWS\_CORE\_00123]**{DRAFT} d

<span id="page-47-1"></span>**[SWS\_CORE\_00131]**{DRAFT} d

<span id="page-47-2"></span>**[SWS\_CORE\_00132]**{DRAFT} d

<span id="page-47-3"></span>**[SWS\_CORE\_00135]**{DRAFT} d

*Symbol:* ErrorDomain(IdType id)

*Kind:* function

*Kind:* function

*Kind:* function

*Scope:* class ara::core::ErrorDomain *Derived from:* <implementation-defined>

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* ErrorDomain(const ErrorDomain &) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy construction shall be disabled. .

*Symbol:* ErrorDomain(ErrorDomain &&) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move construction shall be disabled. .

*Syntax:* [ErrorDomain](#page-46-6) [\(ErrorDomain](#page-46-6) &&)=delete;

5

48 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Alias type for vendor-specific supplementary data .

*Syntax:* [ErrorDomain](#page-46-6) (const [ErrorDomain](#page-46-6) &)=delete;

*Kind:* type alias *Symbol:* SupportDataType

*Description:* Alias type for a domain-specific error code value .

*Syntax:* using SupportDataType = <implementation-defined>;

4

This dtor is non-virtual (and trivial) so that this class can be a literal type. While this class has

*Syntax:* explicit constexpr ErrorDomain [\(IdType](#page-46-8) id) noexcept; *Parameters (in):* id the unique identifier

Identifiers are expected to be system-wide unique.

virtual functions, no polymorphic destruction is needed.

*Syntax:* [ErrorDomain&](#page-46-6) operator= (const [ErrorDomain](#page-46-6) &)=delete;

*Syntax:* [ErrorDomain&](#page-46-6) operator= [\(ErrorDomain](#page-46-6) &&)=delete;

49 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Description:* Construct a new instance with the given identifier.

*Visibility:* protected

*Exception Safety:* noexcept

<span id="page-48-2"></span>**[SWS\_CORE\_00136]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* operator=(const ErrorDomain &) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy assignment shall be disabled. .

*Syntax:* ~ErrorDomain () noexcept=default;

*Kind:* function *Symbol:* ~ErrorDomain()

*Visibility:* protected

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-48-0"></span>**[SWS\_CORE\_00133]**{DRAFT} d

<span id="page-48-1"></span>**[SWS\_CORE\_00134]**{DRAFT} d

*Symbol:* operator=(ErrorDomain &&) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move assignment shall be disabled. .

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-49-0"></span>**[SWS\_CORE\_00137]**{DRAFT} d

*Symbol:* operator==(const ErrorDomain &other)

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* operator!=(const ErrorDomain &other)

*Header file:* #include "ara/core/error\_domain.h"

*Scope:* class ara::core::ErrorDomain

*Parameters (in):* other the other instance

*Description:* Compare for equality with another ErrorDomain instance.

*Parameters (in):* other the other instance

*Description:* Compare for non-equality with another ErrorDomain instance.

*Syntax:* constexpr IdType Id () const noexcept; *Return value:* IdType the identifier

*Syntax:* constexpr bool operator== (const [ErrorDomain](#page-46-6) &other) const noexcept;

*Syntax:* constexpr bool operator!= (const [ErrorDomain](#page-46-6) &other) const noexcept;

*Return value:* bool true if other is not equal to \*this, false otherwise

50 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Two ErrorDomain instances compare equal when their identifiers (returned by Id()) are equal.

*Return value:* bool true if other is equal to \*this, false otherwise

*Scope:* class ara::core::ErrorDomain

*Kind:* function

*Exception Safety:* noexcept

<span id="page-49-1"></span>**[SWS\_CORE\_00138]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-49-2"></span>**[SWS\_CORE\_00151]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the unique domain identifier.

<span id="page-49-4"></span>*Kind:* function *Symbol:* Id()

*Exception Safety:* noexcept

<span id="page-49-3"></span>**[SWS\_CORE\_00152]**{DRAFT} d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

<span id="page-50-0"></span>**[SWS\_CORE\_00153]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-50-1"></span>**[SWS\_CORE\_00154]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Throw the given error as exception.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Exception Safety:* noexcept(false)

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the name of this error domain.

*Symbol:* Message(CodeType errorCode) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

<span id="page-50-2"></span>clients.

*Description:* Return a textual representation of the given error code.

SWS\_CORE\_00003.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

noexcept(false)=0; *Parameters (in):* errorCode the ErrorCode

*Syntax:* virtual const char\* Name () const noexcept=0;

*Return value:* const char \* the name as a null-terminated string, never nullptr

*Syntax:* virtual const char\* Message [\(CodeType](#page-46-7) errorCode) const noexcept=0;

*Return value:* const char \* the text as a null-terminated string, never nullptr

*Syntax:* virtual void ThrowAsException (const [ErrorCode](#page-51-4) &errorCode) const

The thrown exception will contain the given ErrorCode.

51 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* errorCode the domain-specific error code

<span id="page-50-3"></span>The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

It is a Violation if the errorCode did not originate from this error domain, and thus be subject to

The returned pointer remains owned by the ErrorDomain subclass and shall not be freed by

This function will determine the appropriate exception type for the given ErrorCode and throw it.

This section describes the ara::core::ErrorCode type which holds a domain-

*Symbol:* ErrorCode(EnumT e, ErrorDomain::SupportDataType data=ErrorDomain::SupportDataType())

[Domain::SupportDataType\(](#page-47-4))) noexcept;

*Parameters (in):* e a domain-specific error code value

*Template param:* EnumT an enum type that contains error code values

*Symbol:* ErrorCode(ErrorDomain::CodeType value, const ErrorDomain &domain, ErrorDomain::Support

*Syntax:* constexpr ErrorCode [\(ErrorDomain::CodeType](#page-46-7) value, const [ErrorDomain](#page-46-6)

5

52 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

DataType data=ErrorDomain::SupportDataType())

*Parameters (in):* value a domain-specific error code value

<span id="page-51-4"></span>An ErrorCode contains a raw error code value and an error domain. The raw error code value is

constexpr ErrorCode (EnumT e, [ErrorDomain::SupportDataType](#page-47-4) data[=Error](#page-47-4)

data optional vendor-specific supplementary error context data

This constructor does not participate in overload resolution unless EnumT is an enum type.

&domain, [ErrorDomain::SupportDataType](#page-47-4) data[=ErrorDomain::SupportData](#page-47-4)

domain the ErrorDomain associated with value

<span id="page-51-0"></span>**8.1.2 ErrorCode data type**

<span id="page-51-1"></span>**[SWS\_CORE\_00501]**{DRAFT} d

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130,](#page-10-5) [RS\\_AP\\_00140\)](#page-20-3)*

<span id="page-51-2"></span>**[SWS\_CORE\_00512]**{DRAFT} d

*Scope:* class ara::core::ErrorCode *Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

[Type\(](#page-47-4))) noexcept;

*Kind:* function

*Exception Safety:* noexcept

<span id="page-51-3"></span>**[SWS\_CORE\_00513]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Syntax:* class ErrorCode final {...}; *Header file:* #include "ara/core/error\_code.h" *Description:* Encapsulation of an error code.

specific to this error domain.

*Kind:* class *Symbol:* ErrorCode

specific error.

4

*Exception Safety:* noexcept

<span id="page-52-0"></span>**[SWS\_CORE\_00514]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the raw error code value.

*Kind:* function *Symbol:* Value()

*Exception Safety:* noexcept

<span id="page-52-1"></span>**[SWS\_CORE\_00515]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Kind:* function *Symbol:* Domain()

*Exception Safety:* noexcept

<span id="page-52-2"></span>**[SWS\_CORE\_00516]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Description:* Return the supplementary error context data.

*Kind:* function *Symbol:* SupportData()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

*Syntax:* constexpr ErrorDomain::CodeType Value () const noexcept;

*Syntax:* constexpr const ErrorDomain& Domain () const noexcept;

*Syntax:* constexpr ErrorDomain::SupportDataType SupportData () const noexcept;

53 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The underlying type and the meaning of the returned value are implementation-defined.

*Return value:* ErrorDomain::SupportDataType the supplementary error context data

*Return value:* const ErrorDomain & the ErrorDomain

*Description:* Return the domain with which this ErrorCode is associated.

*Return value:* ErrorDomain::CodeType the raw error code value

data optional vendor-specific supplementary error context data

This function will determine the appropriate exception type for this ErrorCode and throw it. The

<span id="page-53-1"></span>**[SWS\_CORE\_00518]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Syntax:* StringView Message () const noexcept;

*Description:* Return a textual representation of this ErrorCode.

*Syntax:* void ThrowAsException () const;

*Header file:* #include "ara/core/error\_code.h" *Description:* Throw this error as exception.

<span id="page-53-0"></span>**8.1.2.1 ErrorCode global operators**

<span id="page-53-3"></span>**[SWS\_CORE\_00571]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Return value:* StringView the error message text

thrown exception will contain this ErrorCode.

*Syntax:* constexpr bool operator== (const [ErrorCode](#page-51-4) &lhs, const [ErrorCode](#page-51-4) &rhs)

are equal. The result of SupportData() is not considered for equality.

54 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if the two instances compare equal, false

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

*Parameters (in):* lhs the left hand side of the comparison

*Symbol:* operator==(const ErrorCode &lhs, const ErrorCode &rhs)

noexcept;

*Header file:* #include "ara/core/error\_code.h" *Description:* Global operator== for ErrorCode.

*Kind:* function *Symbol:* Message()

*Exception Safety:* noexcept

<span id="page-53-2"></span>**[SWS\_CORE\_00519]**{DRAFT} d

*Symbol:* ThrowAsException() *Scope:* class ara::core::ErrorCode

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-54-1"></span>**[SWS\_CORE\_00572]**{DRAFT} d

*Scope:* namespace ara::core

*Symbol:* operator!=(const ErrorCode &lhs, const ErrorCode &rhs)

type for all exception types defined by the Adaptive Platform.

*Syntax:* class Exception : public exception {...};

*Syntax:* explicit Exception [\(ErrorCode](#page-51-4) err) noexcept; *Parameters (in):* err the ErrorCode

*Description:* Construct a new Exception object with a specific ErrorCode.

55 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

noexcept;

*Header file:* #include "ara/core/error\_code.h" *Description:* Global operator!= for ErrorCode.

*Syntax:* constexpr bool operator!= (const [ErrorCode](#page-51-4) &lhs, const [ErrorCode](#page-51-4) &rhs)

*Return value:* bool true if the two instances compare not equal, false

are equal. The result of SupportData() is not considered for equality.

This section describes the ara::core::Exception type that constitutes the base

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

*Parameters (in):* lhs the left hand side of the comparison

*Kind:* function

*Exception Safety:* noexcept

<span id="page-54-0"></span>**8.1.3 Exception data type**

<span id="page-54-2"></span>**[SWS\_CORE\_00601]**{DRAFT} d

*Scope:* namespace ara::core *Base class:* std::exception

<span id="page-54-3"></span>**[SWS\_CORE\_00611]**{DRAFT} d

*Symbol:* Exception(ErrorCode err) *Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/core/exception.h"

*Description:* Base type for all AUTOSAR exception types.

<span id="page-54-4"></span>*Kind:* class *Symbol:* Exception

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-55-0"></span>**[SWS\_CORE\_00612]**{DRAFT} d

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h" *Description:* Return the explanatory string.

*Syntax:* const char\* what () const noexcept override; *Return value:* const char \* a null-terminated string

*Syntax:* const [ErrorCode&](#page-51-4) Error () const noexcept;

*Description:* Return the embedded ErrorCode that was given to the constructor.

*Syntax:* [Exception&](#page-54-4) operator= [\(Exception](#page-54-4) const &other); *Parameters (in):* other the other instance

*Return value:* Exception & \*this

*Return value:* const ErrorCode & reference to the embedded ErrorCode

This function overrides the virtual function std::exception::what. All guarantees about the lifetime of the returned pointer that are given for std::exception::what are preserved.

This function is "protected" in order to prevent some opportunities for accidental slicing.

56 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* what()

*Exception Safety:* noexcept

<span id="page-55-1"></span>**[SWS\_CORE\_00613]**{DRAFT} d

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

*Symbol:* operator=(Exception const &other)

*Header file:* #include "ara/core/exception.h" *Description:* Copy assign from another instance.

*Scope:* class ara::core::Exception

*Kind:* function *Symbol:* Error()

*Exception Safety:* noexcept

<span id="page-55-2"></span>**[SWS\_CORE\_00614]**{DRAFT} d

*Kind:* function

*Visibility:* protected

This section describes the ara::core::Result<T, E> type (and its specialization

<span id="page-56-5"></span>typename E = ErrorCode the type of error

5

57 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

for T=void) that contains a value of type T or an error of type E.

*Syntax:* template <typename T, typename E = ErrorCode> class Result final {...}; *Template param:* typename T the type of value

*Description:* This class is a type that contains either a value or an error.

<span id="page-56-0"></span>**8.1.4 Result data type**

*Kind:* class *Symbol:* Result

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-56-1"></span>**[SWS\_CORE\_00701]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-56-2"></span>**[SWS\_CORE\_00711]**{DRAFT} d

*Scope:* class ara::core::Result

<span id="page-56-3"></span>**[SWS\_CORE\_00712]**{DRAFT} d

*Scope:* class ara::core::Result

<span id="page-56-4"></span>**[SWS\_CORE\_00721]**{DRAFT} d

*Symbol:* Result(const T &t)

*Kind:* function

*Syntax:* using error\_type = E; *Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

*Kind:* type alias *Symbol:* error\_type

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Syntax:* using value\_type = T; *Header file:* #include "ara/core/result.h" *Description:* Type alias for the type T of values .

*Kind:* type alias *Symbol:* value\_type

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

*Parameters (in):* t the value to put into the Result

*Parameters (in):* t the value to put into the Result

*Parameters (in):* e the error to put into the Result

*Parameters (in):* e the error to put into the Result

58 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Construct a new Result from the specified error (given as rvalue).

*Description:* Construct a new Result from the specified error (given as lvalue).

*Description:* Construct a new Result from the specified value (given as rvalue).

*Description:* Construct a new Result from the specified value (given as lvalue).

*Scope:* class ara::core::Result *Syntax:* Result (const T &t);

*Header file:* #include "ara/core/result.h"

<span id="page-57-0"></span>**[SWS\_CORE\_00722]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* Result (T &&t);

*Header file:* #include "ara/core/result.h"

<span id="page-57-1"></span>**[SWS\_CORE\_00723]**{DRAFT} d

*Symbol:* Result(const E &e) *Scope:* class ara::core::Result

<span id="page-57-2"></span>**[SWS\_CORE\_00724]**{DRAFT} d

*Kind:* function *Symbol:* Result(E &&e) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Syntax:* explicit Result (E &&e);

*Header file:* #include "ara/core/result.h"

<span id="page-57-3"></span>**[SWS\_CORE\_00725]**{DRAFT} d

*Syntax:* explicit Result (const E &e);

*Kind:* function

*Kind:* function *Symbol:* Result(T &&t)

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* Result(const Result &other) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-58-0"></span>**[SWS\_CORE\_00726]**{DRAFT} d

*Symbol:* Result(Result &&other) *Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-58-1"></span>**[SWS\_CORE\_00727]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* ~Result () noexcept;

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* ~Result()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-58-2"></span>**[SWS\_CORE\_00731]**{DRAFT} d

*Symbol:* FromValue(const T &t) *Scope:* class ara::core::Result

*Kind:* function

*Kind:* function

*Syntax:* [Result](#page-56-5) (const [Result](#page-56-5) &other);

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

destructible<E>::value is true.

*Syntax:* static [Result](#page-56-5) FromValue (const T &t);

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

5

59 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Move-construct a new Result from another instance.

*Syntax:* [Result](#page-56-5) [\(Result](#page-56-5) &&other) noexcept(std::is\_nothrow\_move\_constructible< T

>::value &&std::is\_nothrow\_move\_constructible< E >::value);

This destructor is trivial if std::is\_trivially\_destructible<T>::value && std::is\_trivially\_

*Description:* Copy-construct a new Result from another instance.

4

*Header file:* #include "ara/core/result.h"

<span id="page-59-0"></span>**[SWS\_CORE\_00732]**{DRAFT} d

*Symbol:* FromValue(T &&t) *Scope:* class ara::core::Result

<span id="page-59-1"></span>**[SWS\_CORE\_00733]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Symbol:* FromValue(Args &&... args) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-59-2"></span>**[SWS\_CORE\_00734]**{DRAFT} d

*Symbol:* FromError(const E &e) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Syntax:* static [Result](#page-56-5) FromError (const E &e);

*Description:* Build a new Result from the specified error (given as lvalue).

*Kind:* function

*Syntax:* template <typename... Args>

*Syntax:* static [Result](#page-56-5) FromValue (T &&t);

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Description:* Build a new Result from the specified value (given as lvalue).

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

static [Result](#page-56-5) FromValue (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Build a new Result from a value that is constructed in-place from the given arguments.

This function shall not participate in overload resolution unless: std::is\_constructible<T, Args&&...>::value is true, and the first type of the expanded parameter pack is not T, and the

<span id="page-59-3"></span>first type of the expanded parameter pack is not a specialization of Result

*Return value:* Result a Result that contains a value

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

60 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Build a new Result from the specified value (given as rvalue).

<span id="page-60-0"></span>**[SWS\_CORE\_00735]**{DRAFT} d

*Symbol:* FromError(E &&e) *Scope:* class ara::core::Result

<span id="page-60-1"></span>**[SWS\_CORE\_00736]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Symbol:* FromError(Args &&... args) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-60-2"></span>**[SWS\_CORE\_00741]**{DRAFT} d

*Symbol:* operator=(const Result &other)

*Syntax:* [Result&](#page-56-5) operator= (const [Result](#page-56-5) &other); *Parameters (in):* other the other instance

*Description:* Copy-assign another Result to this instance.

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-60-3"></span>**[SWS\_CORE\_00742]**{DRAFT} d

*Kind:* function

*Syntax:* template <typename... Args>

*Syntax:* static [Result](#page-56-5) FromError (E &&e);

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

static [Result](#page-56-5) FromError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result & \*this, containing the contents of other

61 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

first type of the expanded parameter pack is not a specialization of Result

*Return value:* Result a Result that contains an error

*Description:* Build a new Result from the specified error (given as rvalue).

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* operator=(Result &&other) *Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-61-0"></span>**[SWS\_CORE\_00743]**{DRAFT} d

*Symbol:* EmplaceValue(Args &&... args)

*Syntax:* template <typename... Args>

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* EmplaceError(Args &&... args)

*Syntax:* template <typename... Args>

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-61-2"></span>**[SWS\_CORE\_00745]**{DRAFT} d

<span id="page-61-1"></span>**[SWS\_CORE\_00744]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Syntax:* [Result&](#page-56-5) operator= [\(Result](#page-56-5) &&other) noexcept(std::is\_nothrow\_move\_

nothrow\_move\_assignable< E >::value);

*Return value:* Result & \*this, containing the contents of other

void EmplaceValue (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

62 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* other the other instance

*Description:* Move-assign another Result to this instance.

constructible< T >::value &&std::is\_nothrow\_move\_assignable< T >::value &&std::is\_nothrow\_move\_constructible< E >::value &&std::is\_

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* Swap(Result &other) *Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-62-0"></span>**[SWS\_CORE\_00751]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Syntax:* bool HasValue () const noexcept;

*Description:* Check whether \*this contains a value.

*Syntax:* explicit operator bool () const noexcept;

*Kind:* function *Symbol:* HasValue()

*Exception Safety:* noexcept

<span id="page-62-1"></span>**[SWS\_CORE\_00752]**{DRAFT} d

*Kind:* function *Symbol:* operator bool() *Scope:* class ara::core::Result

*Exception Safety:* noexcept

<span id="page-62-2"></span>**[SWS\_CORE\_00753]**{DRAFT} d

*Scope:* class ara::core::Result

*Kind:* function *Symbol:* operator\*()

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Syntax:* void Swap [\(Result](#page-56-5) &other) noexcept(std::is\_nothrow\_move\_constructible<

*Return value:* bool true if \*this contains a value, false otherwise

*Return value:* bool true if \*this contains a value, false otherwise

5

63 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

assignable< E >::value); *Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

T >::value &&std::is\_nothrow\_move\_assignable< T >::value &&std::is\_ nothrow\_move\_constructible< E >::value &&std::is\_nothrow\_move\_

4

This function's behavior is undefined if \*this does not contain a value.

*Return value:* const T & a const\_reference to the contained value

*Return value:* T && an rvalue reference to the contained value

*Return value:* const T \* a pointer to the contained value

*Return value:* const T & a const reference to the contained value

The behavior of this function is undefined if \*this does not contain a value.

64 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function's behavior is undefined if \*this does not contain a value.

This function's behavior is undefined if \*this does not contain a value.

*Syntax:* const T& operator\* () const &;

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-63-2"></span>**[SWS\_CORE\_00759]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* T&& operator\* () &&;

<span id="page-63-0"></span>**[SWS\_CORE\_00754]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-63-1"></span>**[SWS\_CORE\_00755]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Syntax:* const T& Value () const &;

*Kind:* function *Symbol:* Value()

*Syntax:* const T\* operator-> () const;

*Kind:* function *Symbol:* operator->()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Kind:* function *Symbol:* operator\*()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-64-0"></span>**[SWS\_CORE\_00756]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* T&& Value () &&;

<span id="page-64-1"></span>**[SWS\_CORE\_00757]**{DRAFT} d

*Scope:* class ara::core::Result

<span id="page-64-2"></span>**[SWS\_CORE\_00758]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* E&& Error () &&;

<span id="page-64-3"></span>**[SWS\_CORE\_00770]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Syntax:* Optional<T> Ok () const &;

*Kind:* function *Symbol:* Ok()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Kind:* function *Symbol:* Error()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Syntax:* const E& Error () const &;

*Kind:* function *Symbol:* Error()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Return value:* T && an rvalue reference to the contained value

*Return value:* const E & a const reference to the contained error

*Return value:* E && an rvalue reference to the contained error

*Return value:* Optional< T > an Optional with the value, if present

5

65 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

*Kind:* function *Symbol:* Value()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

*Return value:* Optional< T > an Optional with the value, if present

*Return value:* Optional< E > an Optional with the error, if present

*Return value:* Optional< E > an Optional with the error, if present

5

66 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return the contained value as an Optional.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-65-1"></span>**[SWS\_CORE\_00771]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* Optional<T> Ok () &&;

*Header file:* #include "ara/core/result.h"

<span id="page-65-2"></span>**[SWS\_CORE\_00772]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-65-3"></span>**[SWS\_CORE\_00773]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* Optional<E> Err () &&;

*Header file:* #include "ara/core/result.h"

*Symbol:* ValueOr(U &&defaultValue)

<span id="page-65-0"></span>**[SWS\_CORE\_00761]**{DRAFT} d

*Kind:* function

*Description:* Return the contained error as an Optional.

*Kind:* function *Symbol:* Err()

*Syntax:* Optional<E> Err () const &;

*Description:* Return the contained error as an Optional.

*Kind:* function *Symbol:* Err()

*Description:* Return the contained value as an Optional.

*Kind:* function *Symbol:* Ok()

4

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

T ValueOr (U &&defaultValue) const &;

*Template param:* U the type of defaultValue

T ValueOr (U &&defaultValue) &&; *Template param:* U the type of defaultValue

E ErrorOr (G &&defaultError) const &;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

67 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* G the type of defaultError

*Return value:* E the error

*Description:* Return the contained error or the given default error.

cast'd to E.

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

*Return value:* T the value

*Description:* Return the contained value or the given default value.

*Return value:* T the value

*Description:* Return the contained value or the given default value.

cast'd to T.

cast'd to T.

*Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-66-0"></span>**[SWS\_CORE\_00762]**{DRAFT} d

*Symbol:* ValueOr(U &&defaultValue) *Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-66-1"></span>**[SWS\_CORE\_00763]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-66-2"></span>**[SWS\_CORE\_00764]**{DRAFT} d

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-67-0"></span>**[SWS\_CORE\_00765]**{DRAFT} d

*Symbol:* CheckError(G &&error) *Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

<span id="page-67-2"></span>**[SWS\_CORE\_00769]**{DRAFT} d

<span id="page-67-1"></span>**[SWS\_CORE\_00766]**{DRAFT} d

*Kind:* function *Symbol:* ValueOrThrow() *Scope:* class ara::core::Result

*Kind:* function

E ErrorOr (G &&defaultError) &&; *Template param:* G the type of defaultError

*Return value:* E the error

*Description:* Return the contained error or the given default error.

error is returned, static\_cast'd to E.

bool CheckError (G &&error) const; *Template param:* G the type of the error argument error

*Return value:* bool true if \*this contains an error that is equivalent to the

*Parameters (in):* error the error to check

*Syntax:* const T& ValueOrThrow () const &noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Return value:* const T & a const reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

68 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return whether this instance contains the given error.

*Parameters (in):* defaultError the error to use if \*this does not contain an error

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

given error, false otherwise

<span id="page-67-3"></span>This call compares the argument error, static\_cast'd to E, with the return value from Error().

error

This function does not participate in overload resolution when the compiler toolchain does not

*Kind:* function *Symbol:* ValueOrThrow() *Scope:* class ara::core::Result

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/result.h"

<span id="page-68-0"></span>**[SWS\_CORE\_00767]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

<span id="page-68-1"></span>**[SWS\_CORE\_00768]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* Bind(F &&f)

*Kind:* function *Symbol:* Resolve(F &&f) *Scope:* class ara::core::Result *Syntax:* template <typename F>

*Syntax:* T&& ValueOrThrow () &&noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

T Resolve (F &&f) const; *Template param:* F the type of the Callable f

*Description:* Return the contained value or return the result of a function call.

*Parameters (in):* f the Callable *Return value:* T the value

*Return value:* T && an rvalue reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

error

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, it is returned. Otherwise, the specified callable is invoked and its return

value which is to be compatible to type T is returned from this function. The Callable is expected to be compatible to this interface: T f(const E&);

auto Bind (F &&f) const -> <see below>;

*Return value:* <see below> a new Result instance of the possibly transformed

5

69 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

type

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

4 *Description:* Apply the given Callable to the value of this instance, and return a new Result with the result of

This section defines the interface of the ara::core::Result template specialization

This specialization omits these member functions that are defined in the generic tem-

In addition, a number of function overloads collapse to a single, no-argument one.

class Result< void, E > final {...};

5

70 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* typename E the type of error

*Description:* Specialization of class Result for "void" values.

directly, where XXX can be any type that is suitable for use by class Result.

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(const T&); XXX f(const T&); meaning that the Callable either returns a Result<XXX> or a XXX

The return type of this function is decltype(f(Value())) for a template argument F that returns a Result type, and it is Result<decltype(f(Value())), E> for a template argument F that does not

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

the call.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

plate:

where the type T is "void".

• operator->

<span id="page-69-1"></span>**[SWS\_CORE\_00801]**{DRAFT} d

*Symbol:* Result< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

<span id="page-69-2"></span>**[SWS\_CORE\_00811]**{DRAFT} d

*Kind:* type alias *Symbol:* value\_type

*Derived from:* void

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Syntax:* using value\_type = void;

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

• Bind

return a Result type.

<span id="page-69-0"></span>**8.1.4.1 Result<void, E> template specialization**

4

*Description:* Type alias for the type T of values, always "void" for this specialization .

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Scope:* class ara::core::Result< void, E > *Syntax:* Result () noexcept;

*Description:* Construct a new Result with a "void" value.

*Header file:* #include "ara/core/result.h"

*Syntax:* using error\_type = E; *Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

<span id="page-70-0"></span>**[SWS\_CORE\_00812]**{DRAFT} d

<span id="page-70-1"></span>**[SWS\_CORE\_00821]**{DRAFT} d

*Kind:* function *Symbol:* Result()

*Exception Safety:* noexcept

<span id="page-70-2"></span>**[SWS\_CORE\_00823]**{DRAFT} d

*Symbol:* Result(const E &e)

<span id="page-70-3"></span>**[SWS\_CORE\_00824]**{DRAFT} d

*Kind:* function *Symbol:* Result(E &&e)

*Scope:* class ara::core::Result< void, E > *Syntax:* explicit Result (const E &e);

*Header file:* #include "ara/core/result.h"

*Parameters (in):* e the error to put into the Result

5

71 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Construct a new Result from the specified error (given as lvalue).

*Kind:* function

*Kind:* type alias *Symbol:* error\_type

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

*Syntax:* [Result](#page-56-5) [\(Result](#page-56-5) &&other) noexcept(std::is\_nothrow\_move\_constructible< E

This destructor is trivial if std::is\_trivially\_destructible<E>::value is true.

72 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Parameters (in):* other the other instance

*Description:* Copy-construct a new Result from another instance.

*Scope:* class ara::core::Result< void, E > *Syntax:* explicit Result (E &&e);

*Header file:* #include "ara/core/result.h"

*Symbol:* Result(const Result &other) *Scope:* class ara::core::Result< void, E > *Syntax:* [Result](#page-56-5) (const [Result](#page-56-5) &other);

*Header file:* #include "ara/core/result.h"

<span id="page-71-1"></span>**[SWS\_CORE\_00826]**{DRAFT} d

*Symbol:* Result(Result &&other)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-71-2"></span>**[SWS\_CORE\_00827]**{DRAFT} d

*Kind:* function *Symbol:* ~Result()

*Exception Safety:* noexcept

*Description:* Destructor.

*Scope:* class ara::core::Result< void, E >

*Scope:* class ara::core::Result< void, E > *Syntax:* ~Result () noexcept;

*Header file:* #include "ara/core/result.h"

>::value);

*Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Kind:* function

<span id="page-71-0"></span>**[SWS\_CORE\_00825]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-72-0"></span>**[SWS\_CORE\_00831]**{DRAFT} d

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Description:* Build a new Result with "void" as value.

*Syntax:* static [Result](#page-56-5) FromValue () noexcept;

*Return value:* Result a Result that contains a "void" value

*Kind:* function *Symbol:* FromValue()

*Exception Safety:* noexcept

<span id="page-72-1"></span>**[SWS\_CORE\_00834]**{DRAFT} d

*Symbol:* FromError(const E &e)

*Header file:* #include "ara/core/result.h"

<span id="page-72-2"></span>**[SWS\_CORE\_00835]**{DRAFT} d

*Symbol:* FromError(E &&e)

<span id="page-72-3"></span>**[SWS\_CORE\_00836]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Symbol:* FromError(Args &&... args) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

*Syntax:* static [Result](#page-56-5) FromError (E &&e);

*Kind:* function

*Scope:* class ara::core::Result< void, E >

*Syntax:* static [Result](#page-56-5) FromError (const E &e);

*Description:* Build a new Result from the specified error (given as lvalue).

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

static [Result](#page-56-5) FromError (Args &&... args); *Template param:* Args... the types of arguments given to this function 5

73 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Build a new Result from the specified error (given as rvalue).

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4 *Parameters (in):* args the parameter pack used for constructing the error

> This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

first type of the expanded parameter pack is not a specialization of Result

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result & \*this, containing the contents of other

*Syntax:* [Result&](#page-56-5) operator= [\(Result](#page-56-5) &&other) noexcept(std::is\_nothrow\_move\_

void EmplaceValue (Args &&... args) noexcept; 5

74 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* Result & \*this, containing the contents of other

constructible< E >::value &&std::is\_nothrow\_move\_assignable< E

*Return value:* Result a Result that contains an error

*Header file:* #include "ara/core/result.h"

<span id="page-73-0"></span>**[SWS\_CORE\_00841]**{DRAFT} d

*Symbol:* operator=(const Result &other) *Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Symbol:* operator=(Result &&other) *Scope:* class ara::core::Result< void, E >

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-73-2"></span>**[SWS\_CORE\_00843]**{DRAFT} d

*Symbol:* EmplaceValue(Args &&... args) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

*Kind:* function

<span id="page-73-1"></span>**[SWS\_CORE\_00842]**{DRAFT} d

*Kind:* function

*Syntax:* [Result&](#page-56-5) operator= (const [Result](#page-56-5) &other); *Parameters (in):* other the other instance

*Description:* Copy-assign another Result to this instance.

>::value);

*Description:* Move-assign another Result to this instance.

*Parameters (in):* other the other instance

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Syntax:* void Swap [\(Result](#page-56-5) &other) noexcept(std::is\_nothrow\_move\_constructible<

*Return value:* bool true if \*this contains a value, false otherwise 5

75 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

E >::value &&std::is\_nothrow\_move\_assignable< E >::value);

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/result.h"

*Symbol:* EmplaceError(Args &&... args) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

<span id="page-74-1"></span>**[SWS\_CORE\_00845]**{DRAFT} d

*Symbol:* Swap(Result &other)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-74-2"></span>**[SWS\_CORE\_00851]**{DRAFT} d

*Scope:* class ara::core::Result< void, E >

*Syntax:* bool HasValue () const noexcept;

*Kind:* function *Symbol:* HasValue()

*Scope:* class ara::core::Result< void, E >

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-74-0"></span>**[SWS\_CORE\_00844]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

*Return value:* bool true if \*this contains a value, false otherwise

This function only exists for helping with generic programming.

This function only exists for helping with generic programming.

76 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain a value.

*Exception Safety:* noexcept

<span id="page-75-0"></span>**[SWS\_CORE\_00852]**{DRAFT} d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept

<span id="page-75-1"></span>**[SWS\_CORE\_00853]**{DRAFT} d

*Kind:* function *Symbol:* operator\*()

*Return value:* None

*Description:* Do nothing.

<span id="page-75-2"></span>**[SWS\_CORE\_00855]**{DRAFT} d

*Kind:* function *Symbol:* Value()

*Return value:* None

*Description:* Do nothing.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Scope:* class ara::core::Result< void, E > *Syntax:* void operator\* () const;

*Scope:* class ara::core::Result< void, E > *Syntax:* void Value () const;

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

*Syntax:* explicit operator bool () const noexcept;

<span id="page-76-0"></span>**[SWS\_CORE\_00857]**{DRAFT} d

*Scope:* class ara::core::Result< void, E > *Syntax:* const E& Error () const &;

*Scope:* class ara::core::Result< void, E >

*Scope:* class ara::core::Result< void, E > *Syntax:* Optional<E> Err () const &;

*Scope:* class ara::core::Result< void, E > *Syntax:* Optional<E> Err () &&;

*Description:* Return the contained error as an Optional.

*Header file:* #include "ara/core/result.h"

*Description:* Return the contained error as an Optional.

*Header file:* #include "ara/core/result.h"

<span id="page-76-3"></span>**[SWS\_CORE\_00869]**{DRAFT} d

*Kind:* function *Symbol:* Err()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

<span id="page-76-1"></span>**[SWS\_CORE\_00858]**{DRAFT} d

*Syntax:* E&& Error () &&;

<span id="page-76-2"></span>**[SWS\_CORE\_00868]**{DRAFT} d

*Kind:* function *Symbol:* Err()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Kind:* function *Symbol:* Error()

*Return value:* const E & a const reference to the contained error

*Return value:* E && an rvalue reference to the contained error

*Return value:* Optional< E > an Optional with the error, if present

*Return value:* Optional< E > an Optional with the error, if present

77 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

*Kind:* function *Symbol:* Error()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-77-0"></span>**[SWS\_CORE\_00861]**{DRAFT} d

*Symbol:* ValueOr(U &&defaultValue) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

void ValueOr (U &&defaultValue) const;

E ErrorOr (G &&defaultError) const &;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

*Template param:* G the type of defaultError

E ErrorOr (G &&defaultError) &&; *Template param:* G the type of defaultError

*Parameters (in):* defaultError the error to use if \*this does not contain an error

78 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* E the error

*Description:* Return the contained error or the given default error.

*Return value:* E the error

*Description:* Return the contained error or the given default error.

error is returned, static\_cast'd to E.

cast'd to E.

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

This function only exists for helping with generic programming.

*Template param:* U the type of defaultValue

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Description:* Do nothing.

<span id="page-77-1"></span>**[SWS\_CORE\_00863]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-77-2"></span>**[SWS\_CORE\_00864]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

given error, false otherwise

This call compares the argument error, static\_cast'd to E, with the return value from Error().

error

This function does not participate in overload resolution when the compiler toolchain does not

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-78-0"></span>**[SWS\_CORE\_00865]**{DRAFT} d

*Symbol:* CheckError(G &&error)

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

<span id="page-78-2"></span>**[SWS\_CORE\_00867]**{DRAFT} d

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* Resolve(F &&f)

*Return value:* None

<span id="page-78-1"></span>**[SWS\_CORE\_00866]**{DRAFT} d

*Kind:* function *Symbol:* ValueOrThrow()

*Return value:* None

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

bool CheckError (G &&error) const; *Template param:* G the type of the error argument error

*Return value:* bool true if \*this contains an error that is equivalent to the

*Exceptions:* <TYPE> the exception type associated with the contained

5

79 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

*Syntax:* void ValueOrThrow () const noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

void Resolve (F &&f) const; *Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

*Kind:* function

4

This function only exists for helping with generic programming.

auto Bind (F &&f) const -> <see below>;

*Return value:* <see below> a new Result instance of the possibly transformed

XXX can be any type that is suitable for use by class Result.

type

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(); XXX f(); meaning that the Callable either returns a Result<XXX, E> or a XXX directly, where

The return type of this function is decltype(f()) for a template argument F that returns a Result type, and it is Result<decltype(f()), E> for a template argument F that does not return a Result

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

bool operator== (const [Result<](#page-56-5) T, E > &lhs, const [Result<](#page-56-5) T, E >

otherwise

rhs the right hand side of the comparison

*Template param:* F the type of the Callable f

*Description:* Call the given Callable, and return a new Result with the result of the call.

*Symbol:* operator==(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare equal, false

5

80 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename T, typename E>

&rhs);

*Parameters (in):* f the Callable

The Callable is expected to be compatible to this interface: void f(const E&);

If \*this contains a value, this function does nothing. Otherwise, the specified callable is invoked.

*Description:* Do nothing or call a function.

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

type.

<span id="page-79-0"></span>**8.1.4.2 Global function overloads**

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-79-1"></span>**[SWS\_CORE\_00780]**{DRAFT} d

*Kind:* function

<span id="page-79-2"></span>**[SWS\_CORE\_00870]**{DRAFT} d

*Kind:* function *Symbol:* Bind(F &&f)

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

bool operator!= (const [Result<](#page-56-5) T, E > &lhs, const [Result<](#page-56-5) T, E >

otherwise

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

rhs the right hand side of the comparison

bool operator== (const [Result<](#page-56-5) T, E > &lhs, const T &rhs);

value, false otherwise

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

rhs the value to compare with *Return value:* bool true if the Result's value compares equal to the rhs

Result contains a value of the same type, and the values compare equal.

5

81 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Compare two Result instances for equality.

*Syntax:* template <typename T, typename E>

*Description:* Compare two Result instances for inequality.

*Symbol:* operator==(const Result< T, E > &lhs, const T &rhs)

*Description:* Compare a Result instance for equality to a value.

*Symbol:* operator==(const T &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

&rhs);

*Symbol:* operator!=(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare unequal, false

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-80-0"></span>**[SWS\_CORE\_00781]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-80-1"></span>**[SWS\_CORE\_00782]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-80-2"></span>**[SWS\_CORE\_00783]**{DRAFT} d

*Kind:* function

*Kind:* function

*Kind:* function

4

rhs the Result instance *Return value:* bool true if the Result's value compares equal to the lhs

bool operator== (const T &lhs, const [Result<](#page-56-5) T, E > &rhs);

Result contains a value of the same type, and the values compare equal.

bool operator!= (const [Result<](#page-56-5) T, E > &lhs, const T &rhs);

rhs the value to compare with *Return value:* bool true if the Result's value compares unequal to the

Result contains a value of the same type, and the values compare equal.

bool operator!= (const T &lhs, const [Result<](#page-56-5) T, E > &rhs);

Result contains a value of the same type, and the values compare equal.

82 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rhs the Result instance *Return value:* bool true if the Result's value compares unequal to the

value, false otherwise

rhs value, false otherwise

lhs value, false otherwise

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-81-0"></span>**[SWS\_CORE\_00784]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-81-1"></span>**[SWS\_CORE\_00785]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for equality to a value.

*Symbol:* operator!=(const Result< T, E > &lhs, const T &rhs)

*Description:* Compare a Result instance for inequality to a value.

*Symbol:* operator!=(const T &lhs, const Result< T, E > &rhs)

*Description:* Compare a Result instance for inequality to a value.

*Parameters (in):* lhs the value to compare with

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the value to compare with

<span id="page-82-0"></span>**[SWS\_CORE\_00786]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-82-1"></span>**[SWS\_CORE\_00787]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-82-2"></span>**[SWS\_CORE\_00788]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Symbol:* operator==(const Result< T, E > &lhs, const E &rhs)

*Description:* Compare a Result instance for equality to an error.

*Symbol:* operator==(const E &lhs, const Result< T, E > &rhs)

*Description:* Compare a Result instance for equality to an error.

*Symbol:* operator!=(const Result< T, E > &lhs, const E &rhs)

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the error to compare with

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

bool operator== (const [Result<](#page-56-5) T, E > &lhs, const E &rhs);

error, false otherwise

error, false otherwise

rhs error, false otherwise

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

rhs the error to compare with *Return value:* bool true if the Result's error compares equal to the rhs

Result contains an error of the same type, and the errors compare equal.

bool operator== (const E &lhs, const [Result<](#page-56-5) T, E > &rhs);

Result contains an error of the same type, and the errors compare equal.

bool operator!= (const [Result<](#page-56-5) T, E > &lhs, const E &rhs);

rhs the error to compare with *Return value:* bool true if the Result's error compares unequal to the

5

83 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rhs the Result instance *Return value:* bool true if the Result's error compares equal to the lhs

*Syntax:* template <typename T, typename E>

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

Result contains an error of the same type, and the errors compare equal.

bool operator!= (const E &lhs, const [Result<](#page-56-5) T, E > &rhs);

Result contains an error of the same type, and the errors compare equal.

void swap [\(Result<](#page-56-5) T, E > &lhs, [Result<](#page-56-5) T, E > &rhs)

rhs another instance

This section describes the ara::core::CoreErrorDomain type that derives from ara::core::ErrorDomain and contains the errors that can originate from within the

84 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

noexcept(noexcept(lhs.Swap(rhs)));

rhs the Result instance *Return value:* bool true if the Result's error compares unequal to the lhs

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

error, false otherwise

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

*Description:* Compare a Result instance for inequality to an error.

*Symbol:* operator!=(const E &lhs, const Result< T, E > &rhs)

*Description:* Compare a Result instance for inequality to an error.

*Symbol:* swap(Result< T, E > &lhs, Result< T, E > &rhs)

*Syntax:* template <typename T, typename E>

*Description:* Swap the contents of the two given arguments.

*Parameters (in):* lhs one instance

*Parameters (in):* lhs the error to compare with

*Syntax:* template <typename T, typename E>

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-83-1"></span>**[SWS\_CORE\_00789]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-83-2"></span>**[SWS\_CORE\_00796]**{DRAFT} d

*Scope:* namespace ara::core

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

*Kind:* function

*Return value:* None

<span id="page-83-0"></span>**8.1.5 Core Error Domain**

CORE Functional Cluster.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

<span id="page-84-0"></span>**8.1.5.1 CORE error codes**

<span id="page-84-2"></span>**[SWS\_CORE\_05200]**{DRAFT} d

*Scope:* namespace ara::core *Underlying type:* ErrorDomain::CodeType

*Header file:* #include "ara/core/core\_error\_domain.h"

*Syntax:* enum class CoreErrc : ErrorDomain::CodeType {...};

*Description:* An enumeration that defines all errors of the CORE Functional Cluster.

*Syntax:* class CoreException : public Exception {...};

*Syntax:* explicit CoreException [\(ErrorCode](#page-51-4) err) noexcept;

85 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* err the ErrorCode

*Description:* Construct a new CoreException from an ErrorCode.

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Exception type thrown for CORE errors.

<span id="page-84-5"></span>kInvalidArgument= 22 an invalid argument was passed to a function kInvalidMetaModelShortname= 137 given string is not a valid model element shortname

kInvalidMetaModelPath= 138 missing or invalid path to model element

*Kind:* enumeration *Symbol:* CoreErrc

<span id="page-84-1"></span>**8.1.5.2 CoreException type**

<span id="page-84-3"></span>**[SWS\_CORE\_05211]**{DRAFT} d

*Symbol:* CoreException *Scope:* namespace ara::core

<span id="page-84-4"></span>**[SWS\_CORE\_05212]**{DRAFT} d

*Symbol:* CoreException(ErrorCode err) *Scope:* class ara::core::CoreException

*Header file:* #include "ara/core/core\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

*Base class:* Exception

*Kind:* class

*Values:*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-85-0"></span>**8.1.5.3 CoreErrorDomain type**

<span id="page-85-1"></span>**[SWS\_CORE\_05221]**{DRAFT} d

<span id="page-85-5"></span>*Symbol:* CoreErrorDomain *Scope:* namespace ara::core

*Unique ID:* 0x8000'0000'0000'0014

*Header file:* #include "ara/core/core\_error\_domain.h"

*Scope:* class ara::core::CoreErrorDomain

*Scope:* class ara::core::CoreErrorDomain

*Syntax:* using Exception = CoreException; *Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Alias for the exception base class.

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Syntax:* using Errc = CoreErrc;

*Syntax:* class CoreErrorDomain final : public ErrorDomain {...};

*Description:* An error domain for errors originating from the CORE Functional Cluster .

*Base class:* ErrorDomain

<span id="page-85-2"></span>**[SWS\_CORE\_05231]**{DRAFT} d

<span id="page-85-3"></span>**[SWS\_CORE\_05232]**{DRAFT} d

*Derived from:* CoreException

<span id="page-85-4"></span>**[SWS\_CORE\_05241]**{DRAFT} d

*Symbol:* CoreErrorDomain()

*Scope:* class ara::core::CoreErrorDomain

*Syntax:* constexpr CoreErrorDomain () noexcept;

5

86 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

*Exception Safety:* noexcept

*Kind:* type alias *Symbol:* Exception

*Kind:* type alias *Symbol:* Errc

*Derived from:* CoreErrc

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

*Header file:* #include "ara/core/core\_error\_domain.h"

*Scope:* class ara::core::CoreErrorDomain

*Syntax:* const char\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Syntax:* const char\* Message [\(ErrorDomain::CodeType](#page-46-7) errorCode) const noexcept

*Syntax:* void ThrowAsException (const [ErrorCode](#page-51-4) &errorCode) const override;

87 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* const char \* "Core"

*Header file:* #include "ara/core/core\_error\_domain.h"

*Symbol:* Message(ErrorDomain::CodeType errorCode)

override;

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Translate an error code value into a text message.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode instance

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h"

*Parameters (in):* errorCode the error code value

*Return value:* const char \* the text message, never nullptr

*Scope:* class ara::core::CoreErrorDomain

*Description:* Default constructor.

<span id="page-86-0"></span>**[SWS\_CORE\_05242]**{DRAFT} d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

<span id="page-86-1"></span>**[SWS\_CORE\_05243]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-86-2"></span>**[SWS\_CORE\_05244]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-87-0"></span>**8.1.5.4 GetCoreErrorDomain accessor function**

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Return a reference to the global CoreErrorDomain.

<span id="page-87-1"></span>**8.1.5.5 MakeErrorCode overload for CoreErrorDomain**

*Symbol:* MakeErrorCode(CoreErrc code, ErrorDomain::SupportDataType data)

*Return value:* ErrorCode a new ErrorCode instance

to provide and retrieve the results of asynchronous method calls.

[DataType](#page-47-4) data) noexcept;

*Header file:* #include "ara/core/core\_error\_domain.h"

users.

<span id="page-87-2"></span>**8.1.6 Future and Promise data types**

*Description:* Create a new ErrorCode within CoreErrorDomain.

*Syntax:* constexpr ErrorCode MakeErrorCode [\(CoreErrc](#page-84-5) code, [ErrorDomain::Support](#page-47-4)

This section describes the Future and Promise class templates used in ara::core

Whenever there is a mention of a standard C++14 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[4\]](#page-7-7). Whenever there is a mention of an experimental C++ item such as std::-

88 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

experimental::future::is\_ready, the implied source material is [\[11\]](#page-8-3).

data optional vendor-specific error data

This function is used internally by constructors of ErrorCode. It is usually not used directly by

*Parameters (in):* code the CoreErrorDomain-specific error code value

*Syntax:* constexpr const ErrorDomain& GetCoreErrorDomain () noexcept;

*Return value:* const ErrorDomain & the CoreErrorDomain

<span id="page-87-3"></span>**[SWS\_CORE\_05280]**{DRAFT} d

*Symbol:* GetCoreErrorDomain() *Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-87-4"></span>**[SWS\_CORE\_05290]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

Futures are technically referred to as "asynchronous return objects", and Promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[4\]](#page-7-7), section 30.6.4. The description also applies to the shared state behind ara::core::Future and ara:-

• The text *", as used by async when policy is* launch::deferred*"* is removed

• Paragraph 10, referring to *"*promise::set\_value\_at\_thread\_exit*"*, is re-

<span id="page-88-4"></span>broken\_promise= 101 the asynchronous task abandoned its shared state future\_already\_retrieved= 102 the contents of the shared state were already accessed promise\_already\_satisfied= 103 attempt to store a value into the shared state twice

no\_state= 104 attempt to access Promise or Future without an

*Description:* Specifies the types of internal errors that can occur upon calling Future::get or Future::Get

These definitions are equivalent to the ones from std::future\_errc.

89 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

associated state

Class ara::core::Future and ara::core::Promise are closely modeled on std::future and std::promise. Consequently, the behavior of ara::core:- :Future and ara::core::Promise is expected to be same as that of std:: future and std::promise from [\[4,](#page-7-7) the C++14 standard] and the corresponding std::experimental:: classes from [\[11\]](#page-8-3), except for the deviations from the std::

classes that result from the integration with ara::core::Result.

*Syntax:* enum class future\_errc : std::int32\_t {...};

*Header file:* #include "ara/core/future\_error\_domain.h"

Result.

<span id="page-88-1"></span>**8.1.6.2 FutureException type**

<span id="page-88-3"></span>**[SWS\_CORE\_00411]**{DRAFT} d

:core::Promise, with the following changes:

from paragraph 2.

<span id="page-88-0"></span>**8.1.6.1 future\_errc enumeration**

<span id="page-88-2"></span>**[SWS\_CORE\_00400]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* enumeration *Symbol:* future\_errc

*Underlying type:* std::int32\_t

*Values:*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

moved.

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Base class:* Exception

*Symbol:* FutureException *Scope:* namespace ara::core

<span id="page-89-1"></span>**[SWS\_CORE\_00412]**{DRAFT} d

*Symbol:* FutureException(ErrorCode err) *Scope:* class ara::core::FutureException

*Header file:* #include "ara/core/future\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-89-0"></span>**8.1.6.3 FutureErrorDomain type**

<span id="page-89-2"></span>**[SWS\_CORE\_00421]**{DRAFT} d

<span id="page-89-4"></span>*Symbol:* FutureErrorDomain *Scope:* namespace ara::core

*Unique ID:* 0x8000'0000'0000'0013

*Header file:* #include "ara/core/future\_error\_domain.h"

*Scope:* class ara::core::FutureErrorDomain

*Base class:* ErrorDomain

<span id="page-89-3"></span>**[SWS\_CORE\_00431]**{DRAFT} d

*Kind:* type alias *Symbol:* Errc

*Kind:* class

*Syntax:* class FutureException : public Exception {...};

*Syntax:* explicit FutureException [\(ErrorCode](#page-51-4) err) noexcept;

*Syntax:* class FutureErrorDomain final : public ErrorDomain {...};

5

90 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Error domain for errors originating from classes Future and Promise. .

*Parameters (in):* err the ErrorCode

*Description:* Construct a new FutureException from an ErrorCode.

*Description:* Exception type thrown by Future and Promise classes.

*Header file:* #include "ara/core/future\_error\_domain.h"

4

*Derived from:* future\_errc

<span id="page-90-0"></span>**[SWS\_CORE\_00432]**{DRAFT} d

*Derived from:* FutureException

<span id="page-90-1"></span>**[SWS\_CORE\_00441]**{DRAFT} d

*Symbol:* FutureErrorDomain()

*Description:* Default constructor.

<span id="page-90-2"></span>**[SWS\_CORE\_00442]**{DRAFT} d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

<span id="page-90-3"></span>**[SWS\_CORE\_00443]**{DRAFT} d

*Scope:* class ara::core::FutureErrorDomain

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

*Syntax:* constexpr FutureErrorDomain () noexcept;

*Syntax:* const char\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

91 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* const char \* "Future"

*Header file:* #include "ara/core/future\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

*Kind:* type alias *Symbol:* Exception

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Syntax:* using Errc = future\_errc;

*Scope:* class ara::core::FutureErrorDomain

*Syntax:* using Exception = FutureException; *Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the exception base class.

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-91-1"></span>**[SWS\_CORE\_00444]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Exception Safety:* noexcept(false)

<span id="page-91-2"></span>**[SWS\_CORE\_00480]**{DRAFT} d

<span id="page-91-3"></span>*Symbol:* GetFutureErrorDomain() *Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* Message(ErrorDomain::CodeType errorCode)

override;

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Translate an error code value into a text message.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-91-0"></span>**8.1.6.4 FutureErrorDomain accessor function**

*Header file:* #include "ara/core/future\_error\_domain.h"

*Parameters (in):* errorCode the error code value

*Return value:* const char \* the text message, never nullptr

*Syntax:* void ThrowAsException (const [ErrorCode](#page-51-4) &errorCode) const

*Syntax:* constexpr const ErrorDomain& GetFutureErrorDomain () noexcept; *Return value:* const ErrorDomain & reference to the FutureErrorDomain instance

92 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Obtain the reference to the single global FutureErrorDomain instance.

noexcept(false) override; *Parameters (in):* errorCode the ErrorCode instance

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Syntax:* const char\* Message [\(ErrorDomain::CodeType](#page-46-7) errorCode) const noexcept

*Scope:* class ara::core::FutureErrorDomain

<span id="page-92-0"></span>**8.1.6.5 MakeErrorCode overload for FutureErrorDomain**

*Symbol:* MakeErrorCode(future\_errc code, ErrorDomain::SupportDataType data)

*Return value:* ErrorCode the new ErrorCode instance

*Syntax:* enum class future\_status : std::uint8\_t {...}; *Values:* ready the shared state is ready

*Description:* Specifies the state of a Future as returned by wait\_for() and wait\_until().

equivalent to std::future\_status::deferred is available here.

The numerical values of the enum items are implementation-defined.

93 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* constexpr ErrorCode MakeErrorCode [\(future\\_errc](#page-88-4) code, [Error](#page-47-4) [Domain::SupportDataType](#page-47-4) data) noexcept; *Parameters (in):* code an enumeration value from future\_errc

*Description:* Create a new ErrorCode for FutureErrorDomain with the given support data type.

data a vendor-defined supplementary value

<span id="page-92-6"></span>timeout the shared state did not become ready before the

These definitions are equivalent to the ones from std::future\_status. However, no item

specified timeout has passed

<span id="page-92-5"></span>**[SWS\_CORE\_00490]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-92-1"></span>**8.1.6.6 future\_status enumeration**

*Header file:* #include "ara/core/future.h"

<span id="page-92-4"></span>**[SWS\_CORE\_00361]**{DRAFT} d

*Kind:* enumeration *Symbol:* future\_status *Scope:* namespace ara::core

*Underlying type:* std::uint8\_t

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-92-2"></span>**8.1.6.7 Future data type**

<span id="page-92-3"></span>**[SWS\_CORE\_00321]**{DRAFT} d

*Kind:* class *Symbol:* Future

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/future.h"

<span id="page-93-0"></span>**[SWS\_CORE\_00322]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Syntax:* Future () noexcept=default;

*Kind:* function *Symbol:* Future()

*Exception Safety:* noexcept

<span id="page-93-2"></span>**[SWS\_CORE\_00334]**{DRAFT} d

<span id="page-93-1"></span>**[SWS\_CORE\_00323]**{DRAFT} d

*Symbol:* Future(Future &&other) *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* Future(const Future &) *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Syntax:* [Future](#page-93-3) (const [Future](#page-93-3) &)=delete;

*Syntax:* [Future](#page-93-3) [\(Future](#page-93-3) &&other) noexcept;

*Parameters (in):* other the other instance

5

94 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

*Syntax:* template <typename T, typename E = ErrorCode> class Future final {...}; *Template param:* typename T the type of values

<span id="page-93-3"></span>typename E = ErrorCode the type of errors

*Description:* Provides ara::core specific Future operations to collect the results of an asynchronous call.

This function shall behave the same as the corresponding std::future function.

4

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

95 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Move construct from another instance.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-94-2"></span>**[SWS\_CORE\_00333]**{DRAFT} d

*Scope:* class ara::core::Future *Syntax:* ~Future () noexcept;

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Kind:* function *Symbol:* ~Future()

*Exception Safety:* noexcept

<span id="page-94-3"></span>**[SWS\_CORE\_00335]**{DRAFT} d

<span id="page-94-0"></span>**[SWS\_CORE\_00325]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-94-1"></span>**[SWS\_CORE\_00326]**{DRAFT} d

*Symbol:* operator=(const Future &) *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Symbol:* operator=(Future &&other) *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Syntax:* [Future&](#page-93-3) operator= (const [Future](#page-93-3) &)=delete;

*Syntax:* [Future&](#page-93-3) operator= [\(Future](#page-93-3) &&other) noexcept; *Parameters (in):* other the other instance

*Return value:* Future & \*this

*Description:* Copy assignment operator shall be disabled.

*Kind:* function

Promise via Promise::SetError

Promise via Promise::SetError

*Kind:* function *Symbol:* get()

*Syntax:* T get ();

*Description:* Get the value.

<span id="page-95-2"></span>**[SWS\_CORE\_00336]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* GetResult()

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-95-0"></span>**[SWS\_CORE\_00327]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Syntax:* bool valid () const noexcept;

*Kind:* function *Symbol:* valid()

*Exception Safety:* noexcept

<span id="page-95-1"></span>**[SWS\_CORE\_00328]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Return value:* T value of type T

<span id="page-95-3"></span>support C++ exceptions.

*Syntax:* [Result<](#page-56-5)T, E> GetResult () noexcept;

never throw an exception.

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Return value:* Result< T, E > a Result with either a value or an error

*Errors:* Domain:error the error that has been put into the corresponding

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

96 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Errors:* Domain:error the error that has been put into the corresponding

<span id="page-95-4"></span>This function shall behave the same as the corresponding std::future function.

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

*Kind:* function *Symbol:* wait()

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Future *Syntax:* void wait () const;

<span id="page-96-0"></span>**[SWS\_CORE\_00329]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-96-1"></span>**[SWS\_CORE\_00330]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-96-2"></span>**[SWS\_CORE\_00331]**{DRAFT} d

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/future.h"

*Description:* Wait for a value or an error to be available.

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Syntax:* template <typename Rep, typename Period>

&timeoutDuration) const; *Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

Duration > &deadline) const; *Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Syntax:* template <typename Clock, typename Duration>

This function shall behave the same as the corresponding std::future function.

[future\\_status](#page-92-6) wait\_for (const std::chrono::duration< Rep, Period >

value is available

*Return value:* future\_status status that indicates whether the timeout hit or if a

This function shall behave the same as the corresponding std::future function.

[future\\_status](#page-92-6) wait\_until (const std::chrono::time\_point< Clock,

This function shall behave the same as the corresponding std::future function.

or if a value is available

*Return value:* future\_status status that indicates whether the time was reached

97 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

auto then (F &&func) -> Future< <see below> >;

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

func may be called in the context of this call or in the context of Promise::set\_value() or

auto then (F &&func, ExecutorT &&executor) -> Future< <see below> >;

executor the execution context in which to execute the

Callable func

continuation

ExecutorT the type of the executor argument

When func is called, it is guaranteed that get() and GetResult() will not block. func is called in the context of the provided execution context executor. The return type of depends on the return type of func (aka continuation).

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

98 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

continuation

*Return value:* Future< <see below> > a new Future instance for the result of the

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

*Kind:* function *Symbol:* then(F &&func) *Scope:* class ara::core::Future *Syntax:* template <typename F>

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-97-0"></span>**[SWS\_CORE\_00332]**{DRAFT} d

<span id="page-97-1"></span>**[SWS\_CORE\_00337]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Symbol:* then(F &&func, ExecutorT &&executor)

*Syntax:* template <typename F, typename ExecutorT>

*Template param:* F the type of the func argument

*Return value:* Future< <see below> > a new Future instance for the result of the

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

*Kind:* function

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* is\_ready()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Future

*Syntax:* bool is\_ready () const;

*Header file:* #include "ara/core/future.h"

cialization where the type T is void.

<span id="page-98-1"></span>**[SWS\_CORE\_06221]**{DRAFT} d

*Symbol:* Future< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

<span id="page-98-2"></span>**[SWS\_CORE\_06222]**{DRAFT} d

*Kind:* function *Symbol:* Future()

*Exception Safety:* noexcept

<span id="page-98-3"></span>**[SWS\_CORE\_06234]**{DRAFT} d

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future< void, E > *Syntax:* Future () noexcept;

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Description:* Return whether the asynchronous operation has finished.

<span id="page-98-0"></span>**8.1.6.7.1 Future<void, E> template specialization**

*Return value:* bool true if the Future contains a value or an error, false

The behavior of this function is undefined if valid() returns false.

This section defines the interface of the ara::core::Future<T,E> template spe-

This function shall behave the same as the corresponding std::future function.

99 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

class Future< void, E > final {...};

*Template param:* typename E the type of error

*Description:* Specialization of class Future for "void" values.

otherwise

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* Future(const Future &other) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

<span id="page-99-0"></span>**[SWS\_CORE\_06223]**{DRAFT} d

*Symbol:* Future(Future &&other)

*Header file:* #include "ara/core/future.h"

*Description:* Move construct from another instance.

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Symbol:* operator=(const Future &other) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Description:* Copy assignment operator shall be disabled.

*Syntax:* [Future&](#page-93-3) operator= (const [Future](#page-93-3) &other)=delete;

*Scope:* class ara::core::Future< void, E >

*Syntax:* [Future](#page-93-3) [\(Future](#page-93-3) &&other) noexcept;

*Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

100 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

*Exception Safety:* noexcept

<span id="page-99-2"></span>**[SWS\_CORE\_06233]**{DRAFT} d

*Syntax:* ~Future ();

<span id="page-99-3"></span>**[SWS\_CORE\_06235]**{DRAFT} d

<span id="page-99-1"></span>**[SWS\_CORE\_06225]**{DRAFT} d

*Kind:* function

*Kind:* function *Symbol:* ~Future()

*Syntax:* [Future](#page-93-3) (const [Future](#page-93-3) &other)=delete;

*Kind:* function

*Exception Safety:* noexcept

<span id="page-100-0"></span>**[SWS\_CORE\_06226]**{DRAFT} d

*Syntax:* void get ();

*Description:* Get the value.

<span id="page-100-2"></span>**[SWS\_CORE\_06236]**{DRAFT} d

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* GetResult()

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-100-1"></span>**[SWS\_CORE\_06227]**{DRAFT} d

*Kind:* function *Symbol:* get()

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* operator=(Future &&other) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

support C++ exceptions.

*Syntax:* [Result<](#page-56-5)void, E> GetResult () noexcept;

never throw an exception.

*Return value:* Result< void, E > a Result with either a value or an error

*Errors:* Domain:error the error that has been put into the corresponding

101 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* [Future&](#page-93-3) operator= [\(Future](#page-93-3) &&other) noexcept; *Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::future function.

*Errors:* Domain:error the error that has been put into the corresponding

This function shall behave the same as the corresponding std::future function.

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

Promise via Promise::SetError

Promise via Promise::SetError

*Return value:* Future & \*this

*Kind:* function *Symbol:* valid()

*Exception Safety:* noexcept

<span id="page-101-0"></span>**[SWS\_CORE\_06228]**{DRAFT} d

<span id="page-101-1"></span>**[SWS\_CORE\_06229]**{DRAFT} d

*Kind:* function

*Kind:* function *Symbol:* wait()

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Future< void, E > *Syntax:* bool valid () const noexcept;

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future< void, E > *Syntax:* void wait () const;

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

<span id="page-101-2"></span>**[SWS\_CORE\_06230]**{DRAFT} d

*Kind:* function

*Description:* Wait for a value or an error to be available.

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Syntax:* template <typename Rep, typename Period>

&timeoutDuration) const; *Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

*Header file:* #include "ara/core/future.h"

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

[future\\_status](#page-92-6) wait\_for (const std::chrono::duration< Rep, Period >

value is available

*Return value:* future\_status status that indicates whether the timeout hit or if a

5

102 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function shall behave the same as the corresponding std::future function.

4

*Return value:* future\_status status that indicates whether the time was reached

auto then (F &&func) -> Future< <see below> >;

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

func may be called in the context of this call or in the context of Promise::set\_value() or

auto then (F &&func, ExecutorT &&executor) -> Future< <see below> >;

executor the execution context in which to execute the

Callable func

ExecutorT the type of the executor argument

5

103 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* Future< <see below> > a new Future instance for the result of the

[future\\_status](#page-92-6) wait\_until (const std::chrono::time\_point< Clock,

This function shall behave the same as the corresponding std::future function.

or if a value is available

continuation

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/future.h"

<span id="page-102-0"></span>**[SWS\_CORE\_06231]**{DRAFT} d

*Kind:* function *Symbol:* then(F &&func)

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-102-1"></span>**[SWS\_CORE\_06237]**{DRAFT} d

*Symbol:* then(F &&func, ExecutorT &&executor) *Scope:* class ara::core::Future< void, E >

*Syntax:* template <typename F, typename ExecutorT>

*Template param:* F the type of the func argument

*Parameters (in):* func a callable to register

*Kind:* function

*Syntax:* template <typename Clock, typename Duration>

Duration > &deadline) const; *Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

4

known as implicit Result unwrapping. Otherwise it is Future<U,E>.

*Return value:* bool true if the Future contains a value or an error, false

The behavior of this function is undefined if valid() returns false.

<span id="page-103-4"></span>typename E = ErrorCode the type of error

104 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

otherwise

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

When func is called, it is guaranteed that get() and GetResult() will not block. func is called in the context of the provided execution context executor. The return type of depends on the return type of func (aka continuation).

Let U be the return type of the continuation (i.e. a type equivalent to std::result\_of\_ t<std::decay\_t<F>(Future<T,E>)>). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is

continuation

*Return value:* Future< <see below> > a new Future instance for the result of the

*Description:* Register a callable that gets called when the Future becomes ready.

*Header file:* #include "ara/core/future.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-103-0"></span>**8.1.6.8 Promise data type**

*Kind:* class *Symbol:* Promise

<span id="page-103-1"></span>**[SWS\_CORE\_00340]**{DRAFT} d

*Scope:* namespace ara::core

<span id="page-103-2"></span>**[SWS\_CORE\_00341]**{DRAFT} d

*Header file:* #include "ara/core/promise.h"

*Description:* ara::core specific variant of std::promise class

<span id="page-103-3"></span>**[SWS\_CORE\_06232]**{DRAFT} d

*Scope:* class ara::core::Future< void, E > *Syntax:* bool is\_ready () const;

*Description:* Return whether the asynchronous operation has finished.

*Syntax:* template <typename T, typename E = ErrorCode> class Promise final {...}; *Template param:* typename T the type of value

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* is\_ready()

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

105 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* Promise()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* Promise ();

*Description:* Default constructor.

<span id="page-104-0"></span>**[SWS\_CORE\_00342]**{DRAFT} d

*Symbol:* Promise(Promise &&other) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* [Promise](#page-103-4) [\(Promise](#page-103-4) &&other) noexcept;

*Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move constructor.

<span id="page-104-2"></span>**[SWS\_CORE\_00350]**{DRAFT} d

<span id="page-104-1"></span>**[SWS\_CORE\_00349]**{DRAFT} d

*Scope:* class ara::core::Promise *Syntax:* ~Promise () noexcept;

*Header file:* #include "ara/core/promise.h" *Description:* Destructor for Promise objects.

*Kind:* function *Symbol:* ~Promise()

*Exception Safety:* noexcept

*Symbol:* Promise(const Promise &) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy constructor shall be disabled.

*Syntax:* [Promise](#page-103-4) (const [Promise](#page-103-4) &)=delete;

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-105-0"></span>**[SWS\_CORE\_00343]**{DRAFT} d

*Symbol:* operator=(Promise &&other) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* [Promise&](#page-103-4) operator= [\(Promise](#page-103-4) &&other) noexcept; *Parameters (in):* other the other instance

*Syntax:* [Promise&](#page-103-4) operator= (const [Promise](#page-103-4) &)=delete;

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

106 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* Promise & \*this

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move assignment.

<span id="page-105-2"></span>**[SWS\_CORE\_00351]**{DRAFT} d

<span id="page-105-3"></span>**[SWS\_CORE\_00352]**{DRAFT} d

*Symbol:* swap(Promise &other) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

<span id="page-105-1"></span>**[SWS\_CORE\_00344]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* operator=(const Promise &) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Description:* Copy assignment operator shall be disabled.

*Syntax:* void swap [\(Promise](#page-103-4) &other) noexcept;

*Description:* Swap the contents of this instance with another one's.

*Parameters (in):* other the other instance

*Kind:* function

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

<span id="page-106-3"></span>5

107 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function *Symbol:* get\_future()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Promise

<span id="page-106-0"></span>**[SWS\_CORE\_00345]**{DRAFT} d

<span id="page-106-1"></span>**[SWS\_CORE\_00346]**{DRAFT} d

<span id="page-106-2"></span>**[SWS\_CORE\_00353]**{DRAFT} d

*Symbol:* SetError(E &&error) *Scope:* class ara::core::Promise

*Kind:* function

*Symbol:* set\_value(T &&value) *Scope:* class ara::core::Promise

*Syntax:* void set\_value (T &&value);

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* set\_value(const T &value) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* void set\_value (const T &value);

*Parameters (in):* value the value to store

*Description:* Copy a value into the shared state and make the state ready.

*Parameters (in):* value the value to store

*Description:* Move a value into the shared state and make the state ready.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/promise.h" *Description:* Return the associated Future.

*Syntax:* [Future<](#page-93-3)T, E> get\_future ();

*Return value:* Future< T, E > a Future

4

*Syntax:* void SetError (E &&error);

*Header file:* #include "ara/core/promise.h"

*Return value:* None

<span id="page-107-0"></span>**[SWS\_CORE\_00354]**{DRAFT} d

<span id="page-107-1"></span>**[SWS\_CORE\_00355]**{DRAFT} d

<span id="page-107-2"></span>**[SWS\_CORE\_00356]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Symbol:* SetResult(Result< T, E > &&result)

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* SetError(const E &error) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* void SetError (const E &error);

*Symbol:* SetResult(const Result< T, E > &result)

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

*Parameters (in):* error the error to store

*Description:* Copy an error into the shared state and make the state ready.

*Syntax:* void SetResult (const [Result<](#page-56-5) T, E > &result); *Parameters (in):* result the result to store

*Description:* Copy a Result into the shared state and make the state ready.

*Syntax:* void SetResult [\(Result<](#page-56-5) T, E > &&result); *Parameters (in):* result the result to store

*Description:* Move a Result into the shared state and make the state ready.

108 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-108-0"></span>**8.1.6.8.1 Promise<void, E> template specialization**

*Template param:* typename E the type of error

*Description:* Specialization of class Promise for "void" values.

cialization where the type T is void.

<span id="page-108-1"></span>**[SWS\_CORE\_06340]**{DRAFT} d

*Symbol:* Promise< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

<span id="page-108-2"></span>**[SWS\_CORE\_06341]**{DRAFT} d

*Syntax:* Promise ();

*Description:* Default constructor.

<span id="page-108-3"></span>**[SWS\_CORE\_06342]**{DRAFT} d

*Symbol:* Promise(Promise &&other) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Syntax:* [Promise](#page-103-4) [\(Promise](#page-103-4) &&other) noexcept;

*Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move constructor.

<span id="page-108-4"></span>**[SWS\_CORE\_06350]**{DRAFT} d

*Kind:* function *Symbol:* Promise()

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

This section defines the interface of the ara::core::Promise<T,E> template spe-

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

109 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

class Promise< void, E > final {...};

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* Promise(const Promise &)

*Header file:* #include "ara/core/promise.h" *Description:* Copy constructor shall be disabled.

<span id="page-109-1"></span>**[SWS\_CORE\_06349]**{DRAFT} d

*Syntax:* ~Promise ();

<span id="page-109-0"></span>**[SWS\_CORE\_06343]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move assignment.

<span id="page-109-2"></span>**[SWS\_CORE\_06351]**{DRAFT} d

*Symbol:* operator=(const Promise &) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Description:* Copy assignment operator shall be disabled.

*Kind:* function

*Kind:* function *Symbol:* ~Promise()

*Scope:* class ara::core::Promise< void, E >

*Scope:* class ara::core::Promise< void, E >

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

110 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/promise.h" *Description:* Destructor for Promise objects.

*Symbol:* operator=(Promise &&other) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Syntax:* [Promise&](#page-103-4) operator= [\(Promise](#page-103-4) &&other) noexcept; *Parameters (in):* other the other instance

*Syntax:* [Promise&](#page-103-4) operator= (const [Promise](#page-103-4) &)=delete;

*Return value:* Promise & \*this

*Syntax:* [Promise](#page-103-4) (const [Promise](#page-103-4) &)=delete;

<span id="page-110-2"></span>**[SWS\_CORE\_06352]**{DRAFT} d

*Symbol:* swap(Promise &other)

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E > *Syntax:* [Future<](#page-93-3)void, E> get\_future ();

*Scope:* class ara::core::Promise< void, E >

*Syntax:* void set\_value ();

*Header file:* #include "ara/core/promise.h" *Description:* Make the shared state ready.

*Header file:* #include "ara/core/promise.h" *Description:* Return the associated Future.

*Return value:* Future< void, E > a Future

<span id="page-110-0"></span>**[SWS\_CORE\_06344]**{DRAFT} d

<span id="page-110-1"></span>**[SWS\_CORE\_06345]**{DRAFT} d

<span id="page-110-3"></span>**[SWS\_CORE\_06353]**{DRAFT} d

*Symbol:* SetError(E &&error)

*Scope:* class ara::core::Promise< void, E >

*Kind:* function

*Kind:* function *Symbol:* set\_value()

*Return value:* None

*Kind:* function *Symbol:* get\_future()

*Syntax:* void swap [\(Promise](#page-103-4) &other) noexcept;

*Description:* Swap the contents of this instance with another one's.

*Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

5

111 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

*Syntax:* void SetError (E &&error);

*Header file:* #include "ara/core/promise.h"

*Return value:* None

<span id="page-111-0"></span>**[SWS\_CORE\_06354]**{DRAFT} d

<span id="page-111-1"></span>**[SWS\_CORE\_06355]**{DRAFT} d

<span id="page-111-2"></span>**[SWS\_CORE\_06356]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* SetError(const E &error)

*Scope:* class ara::core::Promise< void, E > *Syntax:* void SetError (const E &error);

*Header file:* #include "ara/core/promise.h"

*Symbol:* SetResult(const Result< void, E > &result) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Symbol:* SetResult(Result< void, E > &&result) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

*Parameters (in):* error the error to store

*Description:* Copy an error into the shared state and make the state ready.

*Syntax:* void SetResult (const [Result<](#page-56-5) void, E > &result); *Parameters (in):* result the result to store

*Description:* Copy a Result into the shared state and make the state ready.

*Syntax:* void SetResult [\(Result<](#page-56-5) void, E > &&result); *Parameters (in):* result the result to store

*Description:* Move a Result into the shared state and make the state ready.

112 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This section describes the ara::core::Array type that represents a container

<span id="page-112-7"></span>std::size\_t N the number of elements in the array

<span id="page-112-0"></span>**8.1.7 Array data type**

<span id="page-112-1"></span>**8.1.7.1 Class Array**

<span id="page-112-2"></span>**[SWS\_CORE\_01201]** d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-112-3"></span>**[SWS\_CORE\_01210]** d

*Derived from:* T&

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-112-5"></span>**[SWS\_CORE\_01212]** d

<span id="page-112-4"></span>**[SWS\_CORE\_01211]** d

*Kind:* type alias *Symbol:* const\_reference *Scope:* class ara::core::Array

*Derived from:* const T&

*Kind:* type alias *Symbol:* reference

*Scope:* class ara::core::Array

*Syntax:* using reference = T&; *Header file:* #include "ara/core/array.h"

*Description:* Alias type for a reference to an element.

*Syntax:* using const\_reference = const T&;

*Description:* Alias type for a const\_reference to an element.

113 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/array.h"

*Kind:* class *Symbol:* Array

which encapsulates fixed size arrays.

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h" *Description:* Encapsulation of fixed size arrays.

*Syntax:* template <typename T, std::size\_t N>

<span id="page-112-6"></span>class Array final {...};

*Template param:* typename T the type of element in the array

<span id="page-113-4"></span>*Kind:* type alias *Symbol:* iterator

*Derived from:* T\*

<span id="page-113-0"></span>**[SWS\_CORE\_01213]** d

<span id="page-113-5"></span>*Kind:* type alias *Symbol:* const\_iterator *Scope:* class ara::core::Array

*Derived from:* const T\*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-113-3"></span>**[SWS\_CORE\_01216]** d

<span id="page-113-2"></span>**[SWS\_CORE\_01215]** d

*Kind:* type alias *Symbol:* difference\_type *Scope:* class ara::core::Array

*Derived from:* std::ptrdiff\_t

*Header file:* #include "ara/core/array.h"

<span id="page-113-1"></span>**[SWS\_CORE\_01214]** d

<span id="page-113-6"></span>*Kind:* type alias *Symbol:* size\_type

*Derived from:* std::size\_t

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Scope:* class ara::core::Array

*Syntax:* using iterator = T\*; *Header file:* #include "ara/core/array.h"

*Description:* The type of an iterator to elements.

*Syntax:* using const\_iterator = const T\*;

*Description:* The type of a const\_iterator to elements.

*Syntax:* using size\_type = std::size\_t;

*Description:* Alias for the type of parameters that indicate an index into the Array.

*Syntax:* using difference\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Array.

114 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/array.h"

*Kind:* type alias *Symbol:* value\_type

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-114-0"></span>**[SWS\_CORE\_01217]** d

*Derived from:* T\*

<span id="page-114-1"></span>**[SWS\_CORE\_01218]** d

<span id="page-114-6"></span>*Kind:* type alias *Symbol:* const\_pointer *Scope:* class ara::core::Array

*Derived from:* const T\*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-114-3"></span>**[SWS\_CORE\_01220]** d

<span id="page-114-2"></span>**[SWS\_CORE\_01219]** d

<span id="page-114-4"></span>*Kind:* type alias *Symbol:* reverse\_iterator *Scope:* class ara::core::Array

<span id="page-114-5"></span>*Kind:* type alias *Symbol:* pointer

*Scope:* class ara::core::Array

*Syntax:* using pointer = T\*; *Header file:* #include "ara/core/array.h"

*Description:* Alias type for a pointer to an element.

*Syntax:* using const\_pointer = const T\*;

*Description:* Alias type for a pointer to a const element.

*Header file:* #include "ara/core/array.h"

*Derived from:* std::reverse\_iterator<iterator>

*Description:* The type of a reverse\_iterator to elements.

*Header file:* #include "ara/core/array.h"

*Syntax:* using reverse\_iterator = std::reverse\_iterator<iterator>;

115 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Scope:* class ara::core::Array

*Syntax:* using value\_type = T; *Header file:* #include "ara/core/array.h"

*Description:* Alias for the type of elements in this Array.

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-115-0"></span>**[SWS\_CORE\_01241]** d

*Kind:* function *Symbol:* fill(const T &u) *Scope:* class ara::core::Array

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-115-1"></span>**[SWS\_CORE\_01242]** d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-115-2"></span>**[SWS\_CORE\_01250]** d

*Kind:* function *Symbol:* begin()

*Scope:* class ara::core::Array

*Syntax:* [iterator](#page-113-4) begin () noexcept;

<span id="page-115-3"></span>*Symbol:* const\_reverse\_iterator *Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* void fill (const T &u);

*Header file:* #include "ara/core/array.h"

*Symbol:* swap(Array< T, N > &other) *Scope:* class ara::core::Array

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/array.h"

*Derived from:* std::reverse\_iterator<const\_iterator>

*Description:* The type of a const\_reverse\_iterator to elements.

*Parameters (in):* u the value

*Description:* Assign the given value to all elements of this Array.

*Syntax:* using const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

*Syntax:* void swap [\(Array<](#page-112-6) T, N > &other) noexcept(noexcept(swap(std::declval<

The noexcept specification shall make use of ADL for the swap() call.

5

116 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

T & >(), std::declval< T & >())));

*Parameters (inout):* other the other Array

*Description:* Exchange the contents of this Array with those of other.

4

*Return value:* iterator the iterator

*Syntax:* [const\\_iterator](#page-113-5) begin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Array.

*Description:* Return an iterator pointing to the first element of this Array.

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-116-3"></span>**[SWS\_CORE\_01254]** d

<span id="page-116-2"></span>**[SWS\_CORE\_01253]** d

*Kind:* function *Symbol:* end()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

<span id="page-116-1"></span>**[SWS\_CORE\_01252]** d

*Kind:* function *Symbol:* end()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* [iterator](#page-113-4) end () noexcept;

*Return value:* iterator the iterator

*Syntax:* [const\\_iterator](#page-113-5) end () const noexcept;

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

117 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return an iterator pointing past the last element of this Array.

<span id="page-116-0"></span>**[SWS\_CORE\_01251]** d

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-117-2"></span>**[SWS\_CORE\_01257]** d

*Kind:* function *Symbol:* rend()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

<span id="page-117-1"></span>**[SWS\_CORE\_01256]** d

*Kind:* function *Symbol:* rend()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* [reverse\\_iterator](#page-114-4) rend () noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

*Syntax:* [const\\_reverse\\_iterator](#page-115-3) rend () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

5

118 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a reverse\_iterator pointing past the first element of this Array.

<span id="page-117-0"></span>**[SWS\_CORE\_01255]** d

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* [reverse\\_iterator](#page-114-4) rbegin () noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Array.

*Syntax:* [const\\_reverse\\_iterator](#page-115-3) rbegin () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

4

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-118-3"></span>**[SWS\_CORE\_01261]** d

<span id="page-118-2"></span>**[SWS\_CORE\_01260]** d

*Kind:* function *Symbol:* crbegin()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

<span id="page-118-1"></span>**[SWS\_CORE\_01259]** d

*Kind:* function *Symbol:* cend()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

<span id="page-118-0"></span>**[SWS\_CORE\_01258]** d

*Kind:* function *Symbol:* cbegin()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* [const\\_iterator](#page-113-5) cbegin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Syntax:* [const\\_iterator](#page-113-5) cend () const noexcept;

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

*Syntax:* [const\\_reverse\\_iterator](#page-115-3) crbegin () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

119 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a const\_iterator pointing to the first element of this Array.

*Kind:* function *Symbol:* crend()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-119-2"></span>**[SWS\_CORE\_01264]** d

*Kind:* function *Symbol:* empty()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

<span id="page-119-1"></span>**[SWS\_CORE\_01263]** d

*Kind:* function *Symbol:* max\_size()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

<span id="page-119-0"></span>**[SWS\_CORE\_01262]** d

*Kind:* function *Symbol:* size()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* [const\\_reverse\\_iterator](#page-115-3) crend () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Syntax:* constexpr size\_type size () const noexcept;

*Syntax:* constexpr size\_type max\_size () const noexcept;

*Description:* Return the maximum number of elements supported by this Array.

*Syntax:* constexpr bool empty () const noexcept;

*Return value:* bool true if this Array contains 0 elements, false otherwise

5

120 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* size\_type N

*Description:* Return the number of elements in this Array.

*Return value:* size\_type N

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

4

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-120-3"></span>**[SWS\_CORE\_01268]** d

<span id="page-120-2"></span>**[SWS\_CORE\_01267]** d

*Kind:* function *Symbol:* front()

*Scope:* class ara::core::Array *Syntax:* [reference](#page-112-7) front ();

*Header file:* #include "ara/core/array.h"

<span id="page-120-1"></span>**[SWS\_CORE\_01266]** d

*Kind:* function

*Symbol:* operator[](size\_type n) *Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

<span id="page-120-0"></span>**[SWS\_CORE\_01265]** d

*Kind:* function

*Symbol:* operator[](size\_type n) *Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Description:* Return whether this Array is empty.

*Syntax:* [reference](#page-112-7) operator[] [\(size\\_type](#page-113-6) n);

*Parameters (in):* n the index into this Array

*Syntax:* constexpr const\_reference operator[] [\(size\\_type](#page-113-6) n) const;

*Parameters (in):* n the index into this Array *Return value:* const\_reference the const\_reference

*Description:* Return a const\_reference to the n-th element of this Array.

*Return value:* reference the reference

The behavior of this function is undefined if the Array is empty.

121 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a reference to the first element of this Array.

*Return value:* reference the reference

*Description:* Return a reference to the n-th element of this Array.

*Kind:* function *Symbol:* front()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-121-2"></span>**[SWS\_CORE\_01271]** d

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

*Scope:* class ara::core::Array

*Syntax:* [pointer](#page-114-5) data () noexcept;

*Return value:* pointer the pointer

<span id="page-121-1"></span>**[SWS\_CORE\_01270]** d

*Kind:* function *Symbol:* back()

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

<span id="page-121-0"></span>**[SWS\_CORE\_01269]** d

*Kind:* function *Symbol:* back()

*Scope:* class ara::core::Array *Syntax:* [reference](#page-112-7) back ();

*Header file:* #include "ara/core/array.h"

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* constexpr const\_reference front () const; *Return value:* const\_reference the reference

*Description:* Return a const\_reference to the first element of this Array.

*Return value:* reference the reference

*Description:* Return a reference to the last element of this Array.

*Syntax:* constexpr const\_reference back () const; *Return value:* const\_reference the reference

*Description:* Return a const\_reference to the last element of this Array.

The behavior of this function is undefined if the Array is empty.

The behavior of this function is undefined if the Array is empty.

The behavior of this function is undefined if the Array is empty.

5

122 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

4

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-122-3"></span>**[SWS\_CORE\_01291]** d

*Kind:* function

*Scope:* namespace ara::core

<span id="page-122-1"></span>**[SWS\_CORE\_01272]** d

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

<span id="page-122-0"></span>**8.1.7.2 Global functions**

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-122-2"></span>**[SWS\_CORE\_01290]** d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Description:* Return a pointer to the first element of this Array.

*Syntax:* [const\\_pointer](#page-114-6) data () const noexcept;

*Return value:* const\_pointer the const\_pointer

*Symbol:* operator==(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are equal, false otherwise

5

123 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

bool operator== (const [Array<](#page-112-6) T, N > &lhs, const [Array<](#page-112-6) T, N > &rhs);

N the number of elements in the Array

rhs the right-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have equal content.

*Symbol:* operator!=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Description:* Return a const\_pointer to the first element of this Array.

4

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are non-equal, false otherwise

bool operator!= (const [Array<](#page-112-6) T, N > &lhs, const [Array<](#page-112-6) T, N > &rhs);

bool operator< (const [Array<](#page-112-6) T, N > &lhs, const [Array<](#page-112-6) T, N > &rhs);

bool operator> (const [Array<](#page-112-6) T, N > &lhs, const [Array<](#page-112-6) T, N > &rhs);

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have non-equal content.

*Symbol:* operator<(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Symbol:* operator>(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of elemenr in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if rhs is less than lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than the contents of lhs.

124 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is less than rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than the contents of rhs.

*Syntax:* template <typename T, std::size\_t N>

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-123-2"></span>**[SWS\_CORE\_01294]** d

<span id="page-123-1"></span>**[SWS\_CORE\_01293]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-123-0"></span>**[SWS\_CORE\_01292]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

bool operator<= (const [Array<](#page-112-6) T, N > &lhs, const [Array<](#page-112-6) T, N > &rhs);

bool operator>= (const [Array<](#page-112-6) T, N > &lhs, const [Array<](#page-112-6) T, N > &rhs);

N the number of elements in the Array

rhs the right-hand side of the comparison

*Return value:* bool true if rhs is less than or equal to lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than or equal to the contents of lhs.

void swap [\(Array<](#page-112-6) T, N > &lhs, [Array<](#page-112-6) T, N > &rhs)

N the number of elements in the Arrays

rhs the right-hand side of the call

5

125 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

noexcept(noexcept(lhs.swap(rhs))); *Template param:* T the type of element in the Arrays

*Parameters (in):* lhs the left-hand side of the call

N the number of elements in the Array

rhs the right-hand side of the comparison

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than or equal to the contents of rhs.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-124-1"></span>**[SWS\_CORE\_01296]** d

*Kind:* function

*Return value:* None

*Scope:* namespace ara::core

*Exception Safety:* conditionally noexcept

<span id="page-124-0"></span>**[SWS\_CORE\_01295]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

*Symbol:* operator<=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Symbol:* operator>=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

*Symbol:* swap(Array< T, N > &lhs, Array< T, N > &rhs)

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

4

These definitions implement the standard interface of tuple-like types for class Array.

The specializations of the std::tuple\_size and std::tuple\_element traits are

struct tuple\_size< ara::core::Array< T, N > > : public integral\_

size\_t N the number of elements in the Array

This specialization shall meet the C++14 UnaryTypeTrait requirements with a Base

struct tuple\_element< I, ara::core::Array< T, N > > {...};

size\_t N the number of elements in the Array

typename T the type of element in the Array

The implementation shall flag the condition I >= N as a compile error.

126 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

size\_t I the index into the Array whose type is desired

*Header file:* #include "ara/core/array.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-125-0"></span>**8.1.7.3 Tuple interface**

put into the std namespace:

<span id="page-125-1"></span>**[SWS\_CORE\_01280]** d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-125-3"></span>**[SWS\_CORE\_01285]** d

<span id="page-125-2"></span>**[SWS\_CORE\_01281]** d

*Kind:* struct

*Scope:* namespace std

*Header file:* #include "ara/core/array.h"

*Kind:* struct

*Scope:* namespace std

*Header file:* #include "ara/core/array.h"

*Description:* Overload of std::swap for ara::core::Array.

*Symbol:* tuple\_size< ara::core::Array< T, N > >

*Syntax:* template <typename T, size\_t N>

*Description:* Specialization of std::tuple\_size for ara::core::Array.

*Symbol:* tuple\_element< I, ara::core::Array< T, N > >

*Syntax:* template <size\_t I, typename T, size\_t N>

*Description:* Specialization of std::tuple\_element for ara::core::Array.

constant< size\_t, N > {...}; *Template param:* typename T the type of element in the Array

Characteristic of std::integral\_constant<std::size\_t, N>.

*Kind:* type alias *Symbol:* type

*Syntax:* using type = T; *Header file:* #include "ara/core/array.h"

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

2

<sup>1</sup> using std::get;

<span id="page-126-0"></span>**[SWS\_CORE\_01282]** d

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-126-1"></span>**[SWS\_CORE\_01283]** d

*Kind:* function

*Symbol:* get(Array< T, N > &&a) *Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/core/array.h"

<sup>4</sup> int& e = get<0>(array);

*Symbol:* get(Array< T, N > &a) *Scope:* namespace ara::core

*Scope:* struct std::tuple\_element< I, ara::core::Array< T, N > >

*Description:* Alias for the type of the Array element with the given index.

<sup>3</sup> ara::core::Array<int, 4> array = {1, 2, 3, 4};

*Parameters (in):* a the Array

*Description:* Overload of std::get for an lvalue mutable ara::core::Array.

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

The overloads of std::get are contained in the ara::core namespace; they can

For ADL lookup to work in C++14, get needs to be called without namespace qualifi-

either be called explicitly (i.e. namespace-qualified), or be invoked via ADL.

cation, similar to the way that swap is recommended to be called, e.g.:

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

constexpr T& get [\(Array<](#page-112-6) T, N > &a) noexcept;

*Return value:* T & a reference to the Ith element of the Array

T the type of element in the Array

The implementation shall flag the condition I >= N as a compile error.

constexpr T&& get [\(Array<](#page-112-6) T, N > &&a) noexcept; 5

127 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

N the number of elements in the Array

I the index into the Array whose element is desired

4

*Return value:* T && an rvalue reference to the Ith element of the Array

The implementation shall flag the condition I >= N as a compile error.

constexpr T const& get (const [Array<](#page-112-6) T, N > &a) noexcept;

T the type of element in the Array

*Return value:* T const & a const\_reference to the Ith element of the Array

The implementation shall flag the condition I >= N as a compile error.

This section describes the ara::core::Vector type that represents a container

<span id="page-127-2"></span>**[SWS\_CORE\_01301]**{DRAFT} **Vector class template** dThe namespace ara::-

128 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

template <typename T, typename Allocator = /\* implementation-defined \*/>

N the number of elements in the Array

I the index into the Array whose element is desired

*Parameters (in):* a the Array

*Description:* Overload of std::get for an rvalue ara::core::Array.

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

*Parameters (in):* a the Array

*Description:* Overload of std::get for an lvalue const ara::core::Array.

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-127-1"></span>**[SWS\_CORE\_01284]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-127-0"></span>**8.1.8 Vector data type**

which can change in size.

class Vector { ... };

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Exception Safety:* noexcept

*Header file:* #include "ara/core/array.h"

*Symbol:* get(const Array< T, N > &a) *Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

core shall provide a class template Vector:

T the type of element in the Array

N the number of elements in the Array

I the index into the Array whose element is desired

All members of this class shall behave identical to those of std::vector from [\[4\]](#page-7-7) section 23.3.6, except that the default value for the Allocator template argument is

<span id="page-128-0"></span>**[SWS\_CORE\_01390]**{DRAFT} **Global operator== for Vector** dThe namespace

<span id="page-128-1"></span>**[SWS\_CORE\_01391]**{DRAFT} **Global operator!= for Vector** dThe namespace

<span id="page-128-2"></span>**[SWS\_CORE\_01392]**{DRAFT} **Global operator< for Vector** dThe namespace

<span id="page-128-3"></span>**[SWS\_CORE\_01393]**{DRAFT} **Global operator<= for Vector** dThe namespace

<span id="page-128-4"></span>**[SWS\_CORE\_01394]**{DRAFT} **Global operator> for Vector** dThe namespace

<span id="page-128-5"></span>**[SWS\_CORE\_01395]**{DRAFT} **Global operator>= for Vector** dThe namespace

129 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

const Vector<T, Allocator>& rhs);

const Vector<T, Allocator>& rhs);

const Vector<T, Allocator>& rhs);

const Vector<T, Allocator>& rhs);

const Vector<T, Allocator>& rhs);

const Vector<T, Allocator>& rhs);

ara::core shall provide a function template operator== for Vector:

ara::core shall provide a function template operator!= for Vector:

ara::core shall provide a function template operator< for Vector:

ara::core shall provide a function template operator<= for Vector:

ara::core shall provide a function template operator> for Vector:

ara::core shall provide a function template operator>= for Vector:

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

bool operator>(const Vector<T, Allocator>& lhs,

bool operator>=(const Vector<T, Allocator>& lhs,

bool operator<(const Vector<T, Allocator>& lhs,

bool operator<=(const Vector<T, Allocator>& lhs,

bool operator==(const Vector<T, Allocator>& lhs,

bool operator!=(const Vector<T, Allocator>& lhs,

implementation-defined.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-129-1"></span>**[SWS\_CORE\_01396]**{DRAFT} **swap overload for Vector** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::Map type that represents a container which

<span id="page-129-2"></span>**[SWS\_CORE\_01400]**{DRAFT} **Map class template** dThe namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::map in header <map> from [\[4\]](#page-7-7) section 23.4.2, except that the default value for the Allocator template argument is implementation-defined. All supporting symbols shall be contained within namespace

<span id="page-129-3"></span>**[SWS\_CORE\_01496]**{DRAFT} **swap overload for Map** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type Map. Its

void swap(Map<K, V, C, Allocator>& lhs, Map<K, V, C, Allocator>& rhs);

130 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

void swap(Vector<T, Allocator>& lhs, Vector<T, Allocator>& rhs);

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

typename Allocator = /\* implementation-defined \*/

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-129-0"></span>**8.1.9 Map data type**

typename K, typename V,

class Map { ... };

interface shall be equivalent to:

typename Allocator

typename K, typename V, typename C,

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

ara::core.

template <

>

template <

>

Vector. Its interface shall be equivalent to:

contains key-value pairs with unique keys.

typename C = std::less<K>,

shall provide a class template Map:

template <typename T, typename Allocator>

This section describes the class template ara::core::Optional that provides access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 item std::optional, the im-

The class template ara::core::Optional manages optional values, i.e. values that may or may not be present. The existence can be evaluated during both compile-time

**Note:** Mandatory record elements are declared directly with the corresponding [Im-](#page-184-2)

<span id="page-130-4"></span>**[SWS\_CORE\_01033]**{DRAFT} **Optional class template** dThe namespace ara::-

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <optional> from [\[9\]](#page-8-1) section 23.6, with the exceptions as given below. All supporting symbols shall be contained within

<span id="page-130-2"></span>**[SWS\_CORE\_01030]**{DRAFT} **value member function overloads** dContrary to the description in [\[9\]](#page-8-1), no member functions with this name exist in ara::core::Op-

<span id="page-130-3"></span>**[SWS\_CORE\_01031]**{DRAFT} **class bad\_optional\_access** dNo class named bad\_optional\_access is defined in the ara::core namespace.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-130-5"></span>**[SWS\_CORE\_01096]**{DRAFT} **swap overload for Optional** dThere shall be an overload of the swap function within the namespace ara::core for arguments of

This section describes the ara::core::Variant type that represents a type-safe

<span id="page-130-6"></span>**[SWS\_CORE\_01601]**{DRAFT} **Variant class template** dThe namespace ara::-

131 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

[plementationDataType](#page-184-2) without using ara::core::Optional.

core shall provide a class template Optional:

type Optional. Its interface shall be equivalent to:

core shall provide a class template Variant:

void swap(Optional<T>& lhs, Optional<T>& rhs);

<span id="page-130-0"></span>**8.1.10 Optional data type**

plied source material is [\[9\]](#page-8-1).

template <typename T> class Optional { ... };

namespace ara::core.

tional.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

template <typename T>

<span id="page-130-1"></span>**8.1.11 Variant data type**

union.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

and runtime.

All members and supporting constructs (such as global relational operators) of this class shall behave identical to those of header <variant> from [\[9\]](#page-8-1) section 23.7. All

<span id="page-131-2"></span>**[SWS\_CORE\_01696]**{DRAFT} **swap overload for Variant** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::StringView type that constitutes a readonly view over a contiguous sequence of characters, the storage of which is owned by

<span id="page-131-3"></span>**[SWS\_CORE\_02001]**{DRAFT} **StringView class** dThe namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <string\_view> from [\[9\]](#page-8-1) section 24.4.

This section describes the ara::core::String type and its complement ara::-

These types are closely modeled on std::string and std::basic\_string respectively from [\[4,](#page-7-7) the C++14 standard], with a number of additions coming from [\[9,](#page-8-1)

<span id="page-131-4"></span>**[SWS\_CORE\_03000]**{DRAFT} **BasicString type** dThe namespace ara::core

132 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

All supporting symbols shall be contained within namespace ara::core.

core::BasicString which both represent sequences of characters.

template <typename Allocator = /\* implementation-defined \*/>

supporting symbols shall be contained within namespace ara::core.

void swap(Variant<Ts...>& lhs, Variant<Ts...>& rhs);

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

template <typename... Ts> class Variant { ... };

template <typename... Ts>

<span id="page-131-0"></span>**8.1.12 StringView data type**

shall provide a class StringView:

class StringView { ... };

<span id="page-131-1"></span>**8.1.13 String data types**

the C++17 standard].

shall provide a template type BasicString:

class BasicString { ... };

another object.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

Variant. Its interface shall be equivalent to:

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::basic\_string in header <string> from [\[4,](#page-7-7) the C++14 standard] section 21.3, except that the default value for the Allocator template argument is implementation-defined. The character type is fixed to char, and the traits type is fixed to std::char\_traits<char>. All supporting

<span id="page-132-0"></span>**[SWS\_CORE\_03001]**{DRAFT} **String type** dThe namespace ara::core shall pro-

<span id="page-132-1"></span>**[SWS\_CORE\_03301]**{DRAFT} **Implicit conversion to StringView** dAn operator shall be defined for BasicString that provides implicit conversion to StringView:

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-2"></span>**[SWS\_CORE\_03302]**{DRAFT} **Constructor from StringView** dA constructor shall

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-3"></span>**[SWS\_CORE\_03303]**{DRAFT} **Constructor from implicit StringView** dA constructor shall be defined for BasicString that accepts any type that is implicitly con-

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-4"></span>**[SWS\_CORE\_03304]**{DRAFT} **operator= from StringView** dAn operator= member function shall be defined for BasicString that accepts a StringView argument by

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-5"></span>**[SWS\_CORE\_03305]**{DRAFT} **Assignment from StringView** dA member function

133 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

shall be defined for BasicString that allows assignment from StringView:

be defined for BasicString that accepts a StringView argument by value:

symbols shall be contained within namespace ara::core.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

vide a type alias String:

vertible to StringView:

template <typename T>

value:

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

using String = BasicString<>;

operator StringView() const noexcept;

explicit BasicString(StringView sv);

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

BasicString& operator=(StringView sv);

BasicString& assign(StringView sv);

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

BasicString(const T& t, size\_type pos, size\_type n,

const Allocator& a = Allocator());

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-0"></span>**[SWS\_CORE\_03306]**{DRAFT} **Assignment from implicit StringView** dA member function shall be defined for BasicString that allows assignment from any type that

BasicString& assign(const T& t, size\_type pos, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-1"></span>**[SWS\_CORE\_03307]**{DRAFT} **operator+ from StringView** dAn operator+= member function shall be defined for BasicString that accepts a StringView argument

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-2"></span>**[SWS\_CORE\_03308]**{DRAFT} **Concatenation of StringView** dA member function

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-3"></span>**[SWS\_CORE\_03309]**{DRAFT} **Concatenation of implicit StringView** dA member function shall be defined for BasicString that allows concatenation of any type that

BasicString& append(const T& t, size\_type pos, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-4"></span>**[SWS\_CORE\_03310]**{DRAFT} **Insertion of StringView** dA member function shall

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-5"></span>**[SWS\_CORE\_03311]**{DRAFT} **Insertion of implicit StringView** dA member function shall be defined for BasicString that allows insertion of any type that is implicitly

134 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

be defined for BasicString that allows insertion of a StringView:

BasicString& insert(size\_type pos, StringView sv);

shall be defined for BasicString that allows concatenation of a StringView:

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

BasicString& operator+=(StringView sv);

BasicString& append(StringView sv);

is implicitly convertible to StringView:

template <typename T>

convertible to StringView:

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

is implicitly convertible to StringView:

template <typename T>

by value:

template <typename T>

template <typename T>

a StringView:

a StringView:

with the contents of a StringView:

BasicString& insert(size\_type pos1, const T& t,

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

size\_type pos2, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-134-0"></span>**[SWS\_CORE\_03312]**{DRAFT} **Replacement with StringView** dA member function shall be defined for BasicString that allows replacement of a subsequence of \*this

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-134-1"></span>**[SWS\_CORE\_03313]**{DRAFT} **Replacement with implicit StringView** dA member function shall be defined for BasicString that allows replacement of a subsequence of \*this with the contents of any type that is implicitly convertible to StringView:

size\_type pos2, size\_type n2 = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-134-2"></span>**[SWS\_CORE\_03314]**{DRAFT} **Replacement of iterator range with StringView** dA member function shall be defined for BasicString that allows replacement of an

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-134-3"></span>**[SWS\_CORE\_03315]**{DRAFT} **Forward-find a StringView** dA member function shall be defined for BasicString that allows forward-searching for the contents of

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-134-4"></span>**[SWS\_CORE\_03316]**{DRAFT} **Reverse-find a StringView** dA member function shall be defined for BasicString that allows reverse-searching for the contents of

size\_type rfind(StringView sv, size\_type pos = npos) const noexcept;

This function shall behave the same as the corresponding std::basic\_string func-

135 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

size\_type find(StringView sv, size\_type pos = 0) const noexcept;

BasicString& replace(const\_iterator i1, const\_iterator i2, StringView sv);

BasicString& replace(size\_type pos1, size\_type n1, const T& t,

iterator-bounded subsequence of \*this with the contents of a StringView:

BasicString& replace(size\_type pos1, size\_type n1, StringView sv);

<span id="page-135-0"></span>**[SWS\_CORE\_03317]**{DRAFT} **Forward-find of character set within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-135-1"></span>**[SWS\_CORE\_03318]**{DRAFT} **Reverse-find of character set within a StringView** dA member function shall be defined for BasicString that allows reverse-searching

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-135-2"></span>**[SWS\_CORE\_03319]**{DRAFT} **Forward-find of character set not within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-135-3"></span>**[SWS\_CORE\_03320]**{DRAFT} **Reverse-find of character set not within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-135-4"></span>**[SWS\_CORE\_03321]**{DRAFT} **Comparison with a StringView** dA member function shall be defined for BasicString that allows comparison with the contents of a

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-135-5"></span>**[SWS\_CORE\_03322]**{DRAFT} **Comparison of subsequence with a StringView** dA member function shall be defined for BasicString that allows comparison of a

136 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

int compare(size\_type pos1, size\_type n1, StringView sv) const;

forward-searching for any of the characters not contained in a StringView:

reverse-searching for any of the characters not contained in a StringView:

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

forward-searching for any of the characters within a StringView:

size\_type find\_first\_of(StringView sv,

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

for any of the characters within a StringView:

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

size\_type find\_first\_not\_of(StringView sv,

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

size\_type find\_last\_not\_of(StringView sv,

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

int compare(StringView sv) const noexcept;

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

subsequence of \*this with the contents of a StringView:

StringView:

size\_type find\_last\_of(StringView sv,

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-136-3"></span>**[SWS\_CORE\_03323]**{DRAFT} **Comparison of subsequence with a subsequence of a StringView** dA member function shall be defined for BasicString that allows comparison of a subsequence of \*this with the contents of a subsequence of any type

size\_type pos2, size\_type n2 = npos) const;

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-136-2"></span>**[SWS\_CORE\_03296]**{DRAFT} **swap overload for BasicString** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

void swap(BasicString<Allocator>& lhs, BasicString<Allocator>& rhs);

This section describes the [ara::core::Span](#page-137-3) type that constitutes a view over a contiguous sequence of objects, the storage of which is owned by another object.

This specification is based on the draft standard of std::span in revision N4835 (sec-

• The type alias Span::index\_type has been renamed into Span::-

• Some compile-time checks are now being imposed on implementations, following

• All symbols from section 22.7.3.8 (span.tuple) have been omitted, following the

• The std::array-based constructors have been made more flexible, following

• Constructors have been added that take a [ara::core::Array](#page-112-6), with semantics

that are the same as those of the constructors that take a std::array.

• A number of global MakeSpan factory function overloads have been added.

137 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

tion from [\[9,](#page-8-1) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-10-5)*

BasicString. Its interface shall be equivalent to:

tion 22.7), but has been adapted in several ways:

size\_type, following the P1872R0 proposal.

the proposed resolution of LWG issue 3103.

the proposed resolution of LWG issue 3255.

proposed resolution of LWG issue 3212.

<span id="page-136-1"></span>**[SWS\_CORE\_01901]**{DRAFT} d

template <typename Allocator>

<span id="page-136-0"></span>**8.1.14 Span data type**

int compare(size\_type pos1, size\_type n1, const T& t,

that is implicitly convertible to StringView:

template <typename T>

*Syntax:* constexpr std::size\_t dynamic\_extent = std::numeric\_limits<std::size\_

The constant is always set to std::numeric\_limits<std::size\_t>::max().

std::size\_t Extent = dynamic\_extent the extent to use for this Span

5

138 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-137-4"></span>The type T is required to be a complete object type that is not an abstract class type.

*Syntax:* template <typename T, std::size\_t Extent = dynamic\_extent>

*Template param:* typename T the type of elements in the Span

*Kind:* variable *Symbol:* dynamic\_extent *Scope:* namespace ara::core

*Type:* std::size\_t

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

t>::max();

*Description:* A constant for creating Spans with dynamic sizes.

<span id="page-137-3"></span>class Span {...};

*Description:* A view over a contiguous sequence of objects.

*Header file:* #include "ara/core/span.h"

<span id="page-137-0"></span>**[SWS\_CORE\_01900]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

<span id="page-137-1"></span>**[SWS\_CORE\_01911]**{DRAFT} d

<span id="page-137-2"></span>**[SWS\_CORE\_01912]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* type alias *Symbol:* value\_type

*Syntax:* using element\_type = T; *Header file:* #include "ara/core/span.h"

*Description:* Alias for the type of elements in this Span.

*Derived from:* typename std::remove\_cv<element\_type>::type

*Kind:* type alias *Symbol:* element\_type *Scope:* class ara::core::Span

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* class *Symbol:* Span

4

*Syntax:* using value\_type = typename std::remove\_cv<element\_type>::type;

*Description:* Alias for the type of parameters that indicate a size or a number of values.

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Span.

139 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/span.h"

<span id="page-138-2"></span>**[SWS\_CORE\_01921]**{DRAFT} d

*Scope:* class ara::core::Span

<span id="page-138-0"></span>**[SWS\_CORE\_01914]**{DRAFT} d

*Kind:* type alias *Symbol:* difference\_type *Scope:* class ara::core::Span

*Derived from:* std::ptrdiff\_t

<span id="page-138-1"></span>**[SWS\_CORE\_01915]**{DRAFT} d

*Scope:* class ara::core::Span *Derived from:* element\_type\*

<span id="page-138-3"></span>**[SWS\_CORE\_01922]**{DRAFT} d

*Header file:* #include "ara/core/span.h"

*Syntax:* using pointer = element\_type\*;

*Description:* Alias type for a pointer to an element.

<span id="page-138-4"></span>*Kind:* type alias *Symbol:* pointer

*Header file:* #include "ara/core/span.h"

*Header file:* #include "ara/core/span.h"

<span id="page-138-5"></span>*Kind:* type alias *Symbol:* size\_type

*Derived from:* std::size\_t

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Description:* Alias for the type of values in this Span.

*Syntax:* using size\_type = std::size\_t;

*Syntax:* using difference\_type = std::ptrdiff\_t;

*Kind:* type alias *Symbol:* const\_pointer *Scope:* class ara::core::Span *Derived from:* const element\_type\*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/span.h"

<span id="page-139-0"></span>**[SWS\_CORE\_01916]**{DRAFT} d

*Scope:* class ara::core::Span *Derived from:* element\_type&

<span id="page-139-2"></span>**[SWS\_CORE\_01923]**{DRAFT} d

*Kind:* type alias *Symbol:* const\_reference *Scope:* class ara::core::Span *Derived from:* const element\_type&

*Header file:* #include "ara/core/span.h"

*Header file:* #include "ara/core/span.h"

<span id="page-139-1"></span>**[SWS\_CORE\_01917]**{DRAFT} d

*Scope:* class ara::core::Span *Derived from:* <implementation-defined>

*Header file:* #include "ara/core/span.h"

*Description:* The type of an iterator to elements.

*Kind:* type alias *Symbol:* iterator

*Kind:* type alias *Symbol:* reference

*Syntax:* using const\_pointer = const element\_type\*;

*Description:* Alias type for a pointer to a constant element.

*Syntax:* using reference = element\_type&;

*Syntax:* using const\_reference = const element\_type&;

*Syntax:* using iterator = <implementation-defined>;

ConstexprIterator.

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

140 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Alias type for a reference to a constant element.

*Description:* Alias type for a reference to an element.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-140-0"></span>**[SWS\_CORE\_01918]**{DRAFT} d

*Header file:* #include "ara/core/span.h"

<span id="page-140-1"></span>**[SWS\_CORE\_01919]**{DRAFT} d

*Derived from:* std::reverse\_iterator<iterator>

*Description:* The type of a reverse\_iterator to elements.

*Header file:* #include "ara/core/span.h"

<span id="page-140-2"></span>**[SWS\_CORE\_01920]**{DRAFT} d

*Symbol:* const\_reverse\_iterator *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-140-3"></span>**[SWS\_CORE\_01931]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* variable *Symbol:* extent

*Type:* size\_type

*Derived from:* std::reverse\_iterator<const\_iterator>

*Description:* The type of a const\_reverse\_iterator to elements.

*Kind:* type alias

*Kind:* type alias *Symbol:* reverse\_iterator *Scope:* class ara::core::Span

*Description:* The type of a const\_iterator to elements.

ConstexprIterator.

*Syntax:* using const\_iterator = <implementation-defined>;

*Syntax:* using reverse\_iterator = std::reverse\_iterator<iterator>;

*Syntax:* using const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

5

141 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

*Kind:* type alias *Symbol:* const\_iterator *Scope:* class ara::core::Span *Derived from:* <implementation-defined>

4

This constructor shall not participate in overload resolution unless (Extent == dynamic\_extent ||

count the number of elements to take from ptr

lastElem pointer to past the last element

5

142 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[ptr, ptr + count) shall be a valid range. If extent is not equal to dynamic\_extent, then count shall

*Syntax:* static constexpr size\_type extent = Extent;

*Description:* A constant reflecting the configured Extent of this Span.

*Header file:* #include "ara/core/span.h"

<span id="page-141-0"></span>**[SWS\_CORE\_01941]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Default constructor.

*Syntax:* constexpr Span () noexcept;

Extent == 0) is true.

*Syntax:* constexpr Span [\(pointer](#page-138-4) ptr, [size\\_type](#page-138-5) count);

*Syntax:* constexpr Span [\(pointer](#page-138-4) firstElem, [pointer](#page-138-4) lastElem); *Parameters (in):* firstElem pointer to the first element

*Parameters (in):* ptr the pointer

*Description:* Construct a new Span from the given pointer and size.

be equal to Extent.

*Symbol:* Span(pointer firstElem, pointer lastElem)

*Kind:* function *Symbol:* Span()

*Exception Safety:* noexcept

<span id="page-141-1"></span>**[SWS\_CORE\_01942]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-141-2"></span>**[SWS\_CORE\_01943]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Symbol:* Span(pointer ptr, size\_type count)

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

constexpr Span (element\_type(&arr)[N]) noexcept;

constexpr Span (std::array< U, N > &arr) noexcept;

N the size of the std::array

143 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* U the type of elements within the std::array

[firstElem, lastElem) shall be a valid range. If extent is not equal to dynamic\_extent, then (last

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(std::data(arr))>(\*)[] is convertible to

*Description:* Construct a new Span from the open range between [firstElem, lastElem).

Elem - firstElem) shall be equal to extent.

*Template param:* N the size of the raw array

*Parameters (in):* arr the raw array

*Description:* Construct a new Span from the given raw array.

*Syntax:* template <typename U, std::size\_t N>

*Description:* Construct a new Span from the given std::array.

*Parameters (in):* arr the std::array

to T(\*)[].

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-142-0"></span>**[SWS\_CORE\_01944]**{DRAFT} d

*Symbol:* Span(element\_type(&arr)[N]) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* template <std::size\_t N>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-142-1"></span>**[SWS\_CORE\_01953]**{DRAFT} d

*Symbol:* Span(std::array< U, N > &arr)

*Header file:* #include "ara/core/span.h"

T(\*)[].

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

<span id="page-142-2"></span>**[SWS\_CORE\_01954]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-143-0"></span>**[SWS\_CORE\_01945]**{DRAFT} d

*Symbol:* Span(Array< U, N > &arr) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-143-1"></span>**[SWS\_CORE\_01946]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* Span(const std::array< U, N > &arr)

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* arr the std::array

*Description:* Construct a new Span from the given const std::array.

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given Array.

to T(\*)[].

*Symbol:* Span(const Array< U, N > &arr)

*Syntax:* template <typename U, std::size\_t N>

*Parameters (in):* arr the array

constexpr Span (const std::array< U, N > &arr) noexcept;

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(std::data(arr))>(\*)[] is convertible to

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible

N the size of the std::array

constexpr Span [\(Array<](#page-112-6) U, N > &arr) noexcept;

N the size of the Array

constexpr Span (const [Array<](#page-112-6) U, N > &arr) noexcept;

N the size of the Array

5

144 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* U the type of elements within the Array

*Template param:* U the type of elements within the Array

*Template param:* U the type of elements within the std::array

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

T(\*)[].

4

This constructor shall not participate in overload resolution unless: extent == dynamic\_extent || N == extent is true, and std::remove\_pointer\_t<decltype(ara::core::data(arr))>(\*)[] is convertible

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. This constructor shall not participate in overload resolution unless: extent == dynamic\_extent is true, Container is not a specialization of Span, Container is not a specialization of Array, Container is not a specialization of std::array, std::is\_array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_pointer\_

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. This constructor shall not participate in overload resolution unless: extent == dynamic\_extent is true, Container is not a specialization of Span, Container is not a specialization of Array, Container is not a specialization of std::array, std::is\_array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_

pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible to T(\*)[].

145 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/span.h"

<span id="page-144-0"></span>**[SWS\_CORE\_01947]**{DRAFT} d

*Symbol:* Span(Container &cont) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-144-1"></span>**[SWS\_CORE\_01948]**{DRAFT} d

*Symbol:* Span(const Container &cont) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-144-2"></span>**[SWS\_CORE\_01949]**{DRAFT} d

*Syntax:* template <typename Container>

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Description:* Construct a new Span from the given const Array.

to T(\*)[].

*Syntax:* template <typename Container>

*Description:* Construct a new Span from the given container.

constexpr Span (Container &cont);

t<decltype(ara::core::data(cont))>(\*)[] is convertible to T(\*)[].

constexpr Span (const Container &cont);

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Construct a new Span from the given const container.

*Template param:* Container the type of container *Parameters (in):* cont the container

*Kind:* function

*Exception Safety:* noexcept

<span id="page-145-0"></span>**[SWS\_CORE\_01950]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-145-1"></span>**[SWS\_CORE\_01951]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* ~Span () noexcept=default;

*Kind:* function *Symbol:* ~Span()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-145-2"></span>**[SWS\_CORE\_01952]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* Span(const Span &other) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* Span(const Span< U, N > &s)

*Header file:* #include "ara/core/span.h" *Description:* Converting constructor.

*Scope:* class ara::core::Span

*Syntax:* constexpr [Span](#page-137-3) (const [Span](#page-137-3) &other) noexcept=default;

constexpr [Span](#page-137-3) (const [Span<](#page-137-3) U, N > &s) noexcept;

146 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

N the Extent of the other Span

This ctor allows construction of a cv-qualified Span from a normal Span, and also of a

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent ||

*Template param:* U the type of elements within the other Span

dynamic\_extent-Span<> from a static extent-one.

Extent == N is true, U(\*)[] is convertible to T(\*)[]

*Parameters (in):* s the other Span instance

*Parameters (in):* other the other instance

*Description:* Copy construct a new Span from another instance.

*Syntax:* template <typename U, std::size\_t N>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-146-0"></span>**[SWS\_CORE\_01961]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-146-1"></span>**[SWS\_CORE\_01962]**{DRAFT} d

*Symbol:* first(size\_type count) *Scope:* class ara::core::Span

const;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h"

<span id="page-146-2"></span>**[SWS\_CORE\_01963]**{DRAFT} d

*Kind:* function

*Syntax:* template <std::size\_t Count>

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the first elements of this Span.

*Kind:* function *Symbol:* first()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* operator=(const Span &other)

*Header file:* #include "ara/core/span.h" *Description:* Copy assignment operator.

*Syntax:* constexpr [Span&](#page-137-3) operator= (const [Span](#page-137-3) &other) noexcept=default;

constexpr Span[<element\\_type,](#page-137-4) Count> first () const;

The implementation shall ensure that (Count <= Extent) is true. The behavior of this function is undefined if (Count > size()).

*Syntax:* constexpr Span[<element\\_type,](#page-137-4) dynamic\_extent> first [\(size\\_type](#page-138-5) count)

The behavior of this function is undefined if (count > size()).

147 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

the subspan

*Parameters (in):* count the number of elements to take over

*Description:* Return a subspan containing only the first elements of this Span.

*Template param:* Count the number of elements to take over

*Parameters (in):* other the other instance

*Return value:* Span & \*this

*Scope:* class ara::core::Span

*Kind:* function *Symbol:* last()

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-147-0"></span>**[SWS\_CORE\_01964]**{DRAFT} d

*Symbol:* last(size\_type count) *Scope:* class ara::core::Span

const;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h"

<span id="page-147-1"></span>**[SWS\_CORE\_01965]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* subspan()

*Kind:* function

*Syntax:* template <std::size\_t Count>

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the last elements of this Span.

constexpr Span[<element\\_type,](#page-137-4) Count> last () const;

The implementation shall ensure that (Count <= Extent) is true. The behavior of this function is undefined if (Count > size()).

*Syntax:* constexpr Span[<element\\_type,](#page-137-4) dynamic\_extent> last [\(size\\_type](#page-138-5) count)

The behavior of this function is undefined if (count > size()).

*Syntax:* template <std::size\_t Offset, std::size\_t Count = dynamic\_extent>

5

148 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* Offset offset into this Span from which to start

*Return value:* Span< element\_type, <see below> > the subspan

the subspan

constexpr auto subspan () const -> Span< element\_type, <see below> >;

Count the number of elements to take over

*Parameters (in):* count the number of elements to take over

*Description:* Return a subspan containing only the last elements of this Span.

*Template param:* Count the number of elements to take over

4

Count != dynamic\_extent ? Count : (Extent != dynamic\_extent ? Extent - Offset : dynamic\_

The behavior of this function is undefined unless (Offset <= size() && (Count == dynamic\_

The implementation shall ensure that (Offset <= Extent && (Count == dynamic\_extent || Count

The second template argument of the returned Span type is:

*Syntax:* constexpr Span[<element\\_type,](#page-137-4) dynamic\_extent> subspan [\(size\\_type](#page-138-5) offset, [size\\_type](#page-138-5) count=dynamic\_extent) const;

*Return value:* size\_type the number of elements contained in this Span

5

149 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

count the number of elements to take over

the subspan

The behavior of this function is undefined unless (offset <= size() && (count == dynamic\_extent

*Parameters (in):* offset offset into this Span from which to start

*Description:* Return a subspan of this Span.

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-148-0"></span>**[SWS\_CORE\_01966]**{DRAFT} d

*Scope:* class ara::core::Span

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-148-1"></span>**[SWS\_CORE\_01967]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Return the size of this Span.

*Kind:* function *Symbol:* size()

*Exception Safety:* noexcept

<span id="page-148-2"></span>**[SWS\_CORE\_01968]**{DRAFT} d

*Kind:* function *Symbol:* size\_bytes()

*Kind:* function

extent)

<= Extent - Offset)) is true.

*Symbol:* subspan(size\_type offset, size\_type count=dynamic\_extent)

|| count <= size() - offset)) is true.

*Syntax:* constexpr size\_type size () const noexcept;

extent || Count <= size() - Offset)) is true.

4

*Return value:* bool true if this Span contains 0 elements, false otherwise

*Return value:* size\_type the number of bytes covered by this Span

*Syntax:* constexpr size\_type size\_bytes () const noexcept;

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Description:* Return the size of this Span in bytes.

*Syntax:* constexpr bool empty () const noexcept;

*Syntax:* constexpr reference operator[] [\(size\\_type](#page-138-5) idx) const; *Parameters (in):* idx the index into this Span

*Return value:* reference the reference

*Description:* Return a reference to the n-th element of this Span.

*Syntax:* constexpr reference front () const;

*Return value:* reference the reference

The behavior of this function is undefined if empty() is true.

150 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a reference to the first element of this Span.

*Exception Safety:* noexcept

<span id="page-149-1"></span>**[SWS\_CORE\_01969]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Description:* Return whether this Span is empty.

*Kind:* function *Symbol:* empty()

*Exception Safety:* noexcept

<span id="page-149-2"></span>**[SWS\_CORE\_01970]**{DRAFT} d

*Symbol:* operator[](size\_type idx) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-149-0"></span>**[SWS\_CORE\_01959]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* front()

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-150-0"></span>**[SWS\_CORE\_01960]**{DRAFT} d

*Scope:* class ara::core::Span

<span id="page-150-1"></span>**[SWS\_CORE\_01971]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

<span id="page-150-2"></span>**[SWS\_CORE\_01972]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

<span id="page-150-3"></span>**[SWS\_CORE\_01973]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function *Symbol:* end()

*Header file:* #include "ara/core/span.h"

*Syntax:* constexpr reference back () const;

*Return value:* reference the reference

*Syntax:* constexpr pointer data () const noexcept; *Return value:* pointer the pointer

*Syntax:* constexpr iterator begin () const noexcept; *Return value:* iterator the iterator

*Description:* Return an iterator pointing to the first element of this Span.

5

151 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return a pointer to the start of the memory block covered by this Span.

The behavior of this function is undefined if empty() is true.

*Description:* Return a reference to the last element of this Span.

*Kind:* function *Symbol:* back()

4

*Syntax:* constexpr iterator end () const noexcept; *Return value:* iterator the iterator

*Description:* Return an iterator pointing past the last element of this Span.

*Syntax:* constexpr const\_iterator cbegin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Span.

*Syntax:* constexpr const\_iterator cend () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Span.

*Syntax:* constexpr reverse\_iterator rbegin () const noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Span.

152 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Exception Safety:* noexcept

<span id="page-151-0"></span>**[SWS\_CORE\_01974]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* cbegin()

*Exception Safety:* noexcept

<span id="page-151-1"></span>**[SWS\_CORE\_01975]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* cend()

*Exception Safety:* noexcept

<span id="page-151-2"></span>**[SWS\_CORE\_01976]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/span.h"

<span id="page-152-0"></span>**[SWS\_CORE\_01977]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* constexpr reverse\_iterator rend () const noexcept; *Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing past the first element of this Span.

*Syntax:* constexpr const\_reverse\_iterator crbegin () const noexcept;

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Span.

*Syntax:* constexpr const\_reverse\_iterator crend () const noexcept;

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Span.

Some global factory functions for [ara::core::Span](#page-137-3) allow to create instances without explicitly mentioning the template parameter type – this type is being deduced from the

153 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* const\_reverse\_iterator the reverse\_iterator

*Kind:* function *Symbol:* rend()

*Exception Safety:* noexcept

<span id="page-152-1"></span>**[SWS\_CORE\_01978]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* crbegin()

*Exception Safety:* noexcept

<span id="page-152-2"></span>**[SWS\_CORE\_01979]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* crend()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

functions' arguments:

<span id="page-152-3"></span>**[SWS\_CORE\_01990]**{DRAFT} d

constexpr Span<T> MakeSpan (T \*ptr, typename Span< T >::size\_type

count the number of elements to take from ptr

constexpr Span<T> MakeSpan (T \*firstElem, T \*lastElem);

lastElem pointer to past the last element

constexpr Span<T, N> MakeSpan (T(&arr)[N]) noexcept;

N the size of the raw array

154 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

<span id="page-153-0"></span>**[SWS\_CORE\_01991]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

<span id="page-153-1"></span>**[SWS\_CORE\_01992]**{DRAFT} d

*Symbol:* MakeSpan(T(&arr)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Kind:* function

count);

*Symbol:* MakeSpan(T \*firstElem, T \*lastElem)

*Symbol:* MakeSpan(T \*ptr, typename Span< T >::size\_type count)

*Template param:* T the type of elements

*Template param:* T the type of elements *Parameters (in):* firstElem pointer to the first element

*Description:* Create a new Span from the open range between [firstElem, lastElem).

*Return value:* Span< T > the new Span

*Syntax:* template <typename T, std::size\_t N>

*Description:* Create a new Span from the given raw array.

*Template param:* T the type of elements

*Parameters (in):* arr the raw array *Return value:* Span< T, N > the new Span

*Parameters (in):* ptr the pointer

*Return value:* Span< T > the new Span

*Description:* Create a new Span from the given pointer and size.

constexpr Span<typename Container::value\_type> MakeSpan (Container

the new Span

constexpr Span<typename Container::value\_type const> MakeSpan (const

These global functions allow to "convert" a Span<T> into a Span<Byte>, thereby gaining access to the in-memory representation of the object referenced by a Span

Unlike std::byte from [\[9,](#page-8-1) the C++17 standard], it is implementation-defined whether [ara::core::Byte](#page-174-4) can be used for type aliasing without triggering Undefined Behavior. This may also affect [ara::core::as\\_bytes](#page-154-3) and [ara::core::as\\_](#page-155-4) [writable\\_bytes](#page-155-4) in particular. Implementations usually provide a way to make this

<span id="page-154-3"></span>5

155 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

the new Span

<span id="page-154-1"></span>**[SWS\_CORE\_01993]**{DRAFT} d

*Symbol:* MakeSpan(Container &cont) *Scope:* namespace ara::core

*Syntax:* template <typename Container>

&cont);

*Return value:* Span< typename Container::value\_ type >

*Symbol:* MakeSpan(const Container &cont)

*Syntax:* template <typename Container>

*Return value:* Span< typename Container::value\_ type const >

*Header file:* #include "ara/core/span.h"

<span id="page-154-0"></span>**[SWS\_CORE\_01980]**{DRAFT} d

*Kind:* function

Container &cont);

*Description:* Create a new Span from the given const container.

safe by loosening the aliasing restrictions of the C++ compiler.

*Symbol:* as\_bytes(Span< ElementType, Extent > s)

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Create a new Span from the given container.

*Header file:* #include "ara/core/span.h"

<span id="page-154-2"></span>**[SWS\_CORE\_01994]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Template param:* Container the type of container *Parameters (in):* cont the container

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

instance.

4

*Description:* Return a read-only Span<Byte> over the object representation of the input Span<T>

[Span](#page-137-3)[<Byte,](#page-174-4) Extent == dynamic\_extent ? dynamic\_extent :

sizeof(ElementType) \* Extent> as\_writable\_bytes [\(Span<](#page-137-3) ElementType,

<span id="page-155-3"></span>The time points of this clock cannot decrease as physical time moves forward and the time

156 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-155-4"></span>a Span<Byte>

[Span<](#page-137-3)const [Byte,](#page-174-4) Extent == dynamic\_extent ? dynamic\_extent :

sizeof(ElementType) \* Extent> as\_bytes [\(Span<](#page-137-3) ElementType, Extent > s)

a Span<const Byte>

*Syntax:* template <typename ElementType, std::size\_t Extent>

*Parameters (in):* s the input Span<T>

extent ? dynamic\_extent :sizeof(ElementType) \*Extent >

*Symbol:* as\_writable\_bytes(Span< ElementType, Extent > s)

*Return value:* Span< Byte, Extent==dynamic\_extent

*Header file:* #include "ara/core/span.h"

<span id="page-155-0"></span>**8.1.15 SteadyClock data type**

*Scope:* namespace ara::core

*Syntax:* class SteadyClock final {...}; *Header file:* #include "ara/core/steady\_clock.h" *Description:* This clock represents a monotonic clock.

between ticks of this clock is constant.

Type) \*Extent >

Extent > s) noexcept; *Parameters (in):* s the input Span<T>

? dynamic\_extent :sizeof(Element

*Description:* Return a writable Span<Byte> over the object representation of the input Span<T>

*Syntax:* template <typename ElementType, std::size\_t Extent>

*Scope:* namespace ara::core

*Exception Safety:* noexcept

<span id="page-155-1"></span>**[SWS\_CORE\_01981]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-155-2"></span>**[SWS\_CORE\_06401]** d

*Kind:* class *Symbol:* SteadyClock

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

noexcept;

*Return value:* Span< const Byte, Extent==dynamic\_

*Header file:* #include "ara/core/span.h"

<span id="page-156-1"></span>**[SWS\_CORE\_06412]** d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-156-3"></span>**[SWS\_CORE\_06414]** d

<span id="page-156-4"></span>*Kind:* type alias *Symbol:* time\_point

<span id="page-156-0"></span>**[SWS\_CORE\_06411]** d

*Kind:* type alias *Symbol:* duration

<span id="page-156-2"></span>**[SWS\_CORE\_06413]** d

*Kind:* type alias *Symbol:* period

*Derived from:* std::nano

*Kind:* type alias *Symbol:* rep

*Derived from:* std::int64\_t

*Scope:* class ara::core::SteadyClock

*Scope:* class ara::core::SteadyClock

*Scope:* class ara::core::SteadyClock *Derived from:* std::chrono::duration<rep, period>

*Scope:* class ara::core::SteadyClock

*Header file:* #include "ara/core/steady\_clock.h"

*Derived from:* std::chrono::time\_point<SteadyClock, duration>

*Description:* std::chrono::time\_point<ara::core::SteadyClock>

*Header file:* #include "ara/core/steady\_clock.h" *Description:* std::chrono::duration<rep, period>

*Syntax:* using period = std::nano; *Header file:* #include "ara/core/steady\_clock.h"

*Syntax:* using rep = std::int64\_t; *Header file:* #include "ara/core/steady\_clock.h"

*Description:* An arithmetic type representing the number of ticks in the clock's duration .

*Description:* A std::ratio type representing the tick period of the clock, in seconds .

*Syntax:* using duration = std::chrono::duration<rep, period>;

*Syntax:* using time\_point = std::chrono::time\_point<SteadyClock, duration>;

157 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-157-1"></span>**[SWS\_CORE\_06431]** d

*Kind:* variable *Symbol:* is\_steady

*Type:* bool

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-157-2"></span>**[SWS\_CORE\_06432]** d

*Kind:* function *Symbol:* now()

*Exception Safety:* noexcept

path to a meta model element.

*Symbol:* InstanceSpecifier *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00140,](#page-20-3) [RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-157-3"></span>**[SWS\_CORE\_08001]** d

<span id="page-157-4"></span>**[SWS\_CORE\_08021]** d

*Kind:* class

*Scope:* class ara::core::SteadyClock

*Scope:* class ara::core::SteadyClock

*Header file:* #include "ara/core/steady\_clock.h"

<span id="page-157-0"></span>**8.1.16 InstanceSpecifier data type**

*Syntax:* static [time\\_point](#page-156-4) now () noexcept;

*Syntax:* class InstanceSpecifier final {...};

<span id="page-157-5"></span>shortname-path wrapper.

*Header file:* #include "ara/core/instance\_specifier.h"

*Return value:* time\_point a time\_point

*Description:* Return a time\_point representing the current value of the clock.

This section defines the ara::core::InstanceSpecifier type that describes the

*Description:* class representing an AUTOSAR Instance Specifier, which is basically an AUTOSAR

158 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Header file:* #include "ara/core/steady\_clock.h" *Description:* steady clock flag, always true

*Syntax:* static constexpr bool is\_steady = true;

where path separator is '/'. Lifetime of underlying string has to exceed the lifetime of the constructed

meta-model identifier/short name path.

InstanceSpecifier.

*Kind:* function

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-158-2"></span>**[SWS\_CORE\_08024]** d

*Kind:* function

<span id="page-158-1"></span>**[SWS\_CORE\_08023]** d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move constructor.

<span id="page-158-0"></span>**[SWS\_CORE\_08022]** d

*Kind:* function

*Description:* Copy constructor.

*Symbol:* InstanceSpecifier(StringView metaModelIdentifier)

*Syntax:* explicit InstanceSpecifier (StringView metaModelIdentifier);

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

*Exceptions:* CoreException in case the given metaModelIdentifier is not a valid

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* throwing ctor from meta-model string

*Symbol:* InstanceSpecifier(const InstanceSpecifier &other)

*Syntax:* [InstanceSpecifier](#page-157-5) (const [InstanceSpecifier](#page-157-5) &other);

*Syntax:* [InstanceSpecifier](#page-157-5) [\(InstanceSpecifier](#page-157-5) &&other) noexcept;

*Syntax:* [InstanceSpecifier&](#page-157-5) operator= (const [InstanceSpecifier](#page-157-5) &other);

5

159 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* InstanceSpecifier(InstanceSpecifier &&other)

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator=(const InstanceSpecifier &other)

*Scope:* class ara::core::InstanceSpecifier

4

*Parameters (in):* other the other instance

*Syntax:* [InstanceSpecifier&](#page-157-5) operator= [\(InstanceSpecifier](#page-157-5) &&other);

*Syntax:* static [Result](#page-56-5)[<InstanceSpecifier>](#page-157-5) Create (StringView metaModel

*Return value:* Result< InstanceSpecifier > a Result, containing either a syntactically valid

5

160 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-159-3"></span>InstanceSpecifier, or an ErrorCode

CoreErrc::kInvalidMetaModelPath if the metaModelIdentifier is not a valid path to a model element

missing or contains invalid characters

if any of the path elements of metaModelIdentifier is

*Parameters (in):* metaModelIdentifier stringified form of InstanceSpecifier

*Parameters (in):* other the other instance

*Return value:* InstanceSpecifier & \*this *Header file:* #include "ara/core/instance\_specifier.h"

*Return value:* InstanceSpecifier & \*this *Header file:* #include "ara/core/instance\_specifier.h"

*Description:* Copy assignment operator.

*Symbol:* operator=(InstanceSpecifier &&other) *Scope:* class ara::core::InstanceSpecifier

*Description:* Move assignment operator.

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-159-0"></span>**[SWS\_CORE\_08029]** d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-159-1"></span>**[SWS\_CORE\_08032]** d

*Errors:*

*Kind:* function

*Symbol:* ~InstanceSpecifier()

c*[\(RS\\_AP\\_00134,](#page-20-5) [RS\\_Main\\_00320\)](#page-21-0)*

*Scope:* class ara::core::InstanceSpecifier

*Syntax:* ~InstanceSpecifier () noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* Create(StringView metaModelIdentifier) *Scope:* class ara::core::InstanceSpecifier

Identifier);

Shortname

CoreErrc::kInvalidMetaModel

<span id="page-159-2"></span>**[SWS\_CORE\_08025]** d

*Kind:* function

exactly the same model element, false otherwise.

exactly the same model element as other, false

exactly the same model element, true otherwise.

otherwise.

4

*Syntax:* bool operator== (const [InstanceSpecifier](#page-157-5) &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case both InstanceSpecifiers are denoting

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* Create a new instance of this class.

c*[\(RS\\_Main\\_00150,](#page-20-6) [RS\\_AP\\_00137,](#page-20-7) [RS\\_AP\\_00136\)](#page-20-8)*

*Symbol:* operator==(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool operator== (StringView other) const noexcept;

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool true in case this InstanceSpecifier is denoting

*Syntax:* bool operator!= (const [InstanceSpecifier](#page-157-5) &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool false in case both InstanceSpecifiers are denoting

5

161 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Scope:* class ara::core::InstanceSpecifier

<span id="page-160-0"></span>**[SWS\_CORE\_08042]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-160-1"></span>**[SWS\_CORE\_08043]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-160-2"></span>**[SWS\_CORE\_08044]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* operator==(StringView other) *Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator!=(const InstanceSpecifier &other)

*Scope:* class ara::core::InstanceSpecifier

exactly the same model element as other, true

otherwise.

than other, false otherwise.

the constructor.

underlying string is only guaranteed for the lifetime of the underlying string of the StringView passed to

4

*Header file:* #include "ara/core/instance\_specifier.h"

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-161-1"></span>**[SWS\_CORE\_08045]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-161-2"></span>**[SWS\_CORE\_08046]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-161-0"></span>**[SWS\_CORE\_08041]** d

*Kind:* function *Symbol:* ToString()

*Symbol:* operator!=(StringView other) *Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator<(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Syntax:* StringView ToString () const noexcept;

collecting identifiers in maps).

*Scope:* class ara::core::InstanceSpecifier

*Description:* uneq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool operator!= (StringView other) const noexcept;

*Description:* uneq operator to compare with other InstanceSpecifier string representation.

*Syntax:* bool operator< (const [InstanceSpecifier](#page-157-5) &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case this InstanceSpecifier is lexically lower

*Description:* lower than operator to compare with other InstanceSpecifier for ordering purposes (f.i. when

*Return value:* StringView stringified form of InstanceSpecifier. Lifetime of the

5

162 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* other string representation to compare this one with. *Return value:* bool false in case this InstanceSpecifier is denoting

4

*Syntax:* bool operator== (StringView lhs, const [InstanceSpecifier](#page-157-5) &rhs)

*Syntax:* bool operator!= (StringView lhs, const [InstanceSpecifier](#page-157-5) &rhs)

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation not equals lhs

This section defines the ara::core::ScaleLinearAndTexttable type that represents a type that can hold the values of an enumerator and also the values of the

163 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* lhs stringified form of a InstanceSpecifier

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation equals lhs

*Parameters (in):* lhs stringified form of a InstanceSpecifier

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-162-2"></span>**[SWS\_CORE\_08081]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

<span id="page-162-3"></span>**[SWS\_CORE\_08082]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-162-1"></span>**[SWS\_CORE\_08101]**{DRAFT} d

c*[\(RS\\_Main\\_00320\)](#page-21-0)*

*Scope:* namespace ara::core

*Scope:* namespace ara::core

*Header file:* #include "ara/core/instance\_specifier.h"

*Description:* method to return the stringified form of InstanceSpecifier

*Symbol:* operator==(StringView lhs, const InstanceSpecifier &rhs)

*Description:* Non-member function operator== to allow StringView on lhs.

*Symbol:* operator!=(StringView lhs, const InstanceSpecifier &rhs)

*Description:* Non-member function operator!= to allow StringView on lhs.

underlying type of the enumerator with which it was defined.

noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

<span id="page-162-0"></span>**8.1.17 ScaleLinearAndTexttable data type**

noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-163-0"></span>**[SWS\_CORE\_08111]**{DRAFT} d

*Kind:* type alias *Symbol:* UnderlyingType

*Symbol:* ScaleLinearAndTexttable *Scope:* namespace ara::core *Syntax:* template <typename T>

<span id="page-163-3"></span>class ScaleLinearAndTexttable final {...};

<span id="page-163-4"></span>same as that of a regular enum type in C++17. The type T is required to be an enum type.

*Syntax:* using UnderlyingType = typename std::underlying\_type<T>::type;

*Syntax:* constexpr ScaleLinearAndTexttable () noexcept=default;

*Symbol:* ScaleLinearAndTexttable(const ScaleLinearAndTexttable &other)

&other) noexcept=default;

*Syntax:* constexpr [ScaleLinearAndTexttable](#page-163-3) (const [ScaleLinearAndTexttable](#page-163-3)

5

164 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

As with built-in enum types, this constructor leaves the value in an indeterminate state.

The definitions of this class have been carefully set up so that the behavior of this class is the

*Template param:* typename T the type of the enum

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h" *Description:* A wrapper type extending the capabilities of an enum.

*Scope:* class ara::core::ScaleLinearAndTexttable *Derived from:* typename std::underlying\_type<T>::type

*Description:* The enum's underlying type.

*Symbol:* ScaleLinearAndTexttable()

*Scope:* class ara::core::ScaleLinearAndTexttable

*Scope:* class ara::core::ScaleLinearAndTexttable

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

<span id="page-163-1"></span>**[SWS\_CORE\_08121]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Default constructor.

<span id="page-163-2"></span>**[SWS\_CORE\_08123]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

4

*Syntax:* constexpr [ScaleLinearAndTexttable](#page-163-3) [\(ScaleLinearAndTexttable](#page-163-3) &&other)

*Syntax:* constexpr ScaleLinearAndTexttable (const T &v) noexcept;

*Syntax:* explicit constexpr ScaleLinearAndTexttable (const [UnderlyingType](#page-163-4) &v)

165 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* v a value from the enum's underlying type

*Parameters (in):* v a value from the enum

*Parameters (in):* other the other instance

*Symbol:* ScaleLinearAndTexttable(ScaleLinearAndTexttable &&other)

noexcept=default; *Parameters (in):* other the other instance

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Scope:* class ara::core::ScaleLinearAndTexttable

*Symbol:* ScaleLinearAndTexttable(const T &v) *Scope:* class ara::core::ScaleLinearAndTexttable

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h" *Description:* Create an instance from a value of the enum.

*Symbol:* ScaleLinearAndTexttable(const UnderlyingType &v)

*Scope:* class ara::core::ScaleLinearAndTexttable

noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Description:* Create an instance from a value of the enum's underlying type.

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Description:* Copy constructor.

<span id="page-164-0"></span>**[SWS\_CORE\_08124]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move constructor.

<span id="page-164-1"></span>**[SWS\_CORE\_08127]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-164-2"></span>**[SWS\_CORE\_08128]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-165-1"></span>**[SWS\_CORE\_08125]**{DRAFT} d

*Symbol:* operator=(const ScaleLinearAndTexttable &other)

*Return value:* ScaleLinearAndTexttable & \*this

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Symbol:* operator=(ScaleLinearAndTexttable &&other) *Scope:* class ara::core::ScaleLinearAndTexttable

*Return value:* ScaleLinearAndTexttable & \*this

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

&&other) noexcept=default; *Parameters (in):* other the other instance

*Parameters (in):* other the other instance

*Syntax:* constexpr [ScaleLinearAndTexttable&](#page-163-3) operator= (const [ScaleLinearAnd](#page-163-3)

*Syntax:* constexpr [ScaleLinearAndTexttable&](#page-163-3) operator= [\(ScaleLinearAndTexttable](#page-163-3)

*Syntax:* constexpr ScaleLinearAndTexttable& operator= (const T &v) noexcept;

166 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[Texttable](#page-163-3) &other) noexcept=default;

*Scope:* class ara::core::ScaleLinearAndTexttable

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Description:* Copy assignment operator.

<span id="page-165-2"></span>**[SWS\_CORE\_08126]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move assignment operator.

<span id="page-165-3"></span>**[SWS\_CORE\_08129]**{DRAFT} d

*Symbol:* operator=(const T &v)

*Scope:* class ara::core::ScaleLinearAndTexttable

*Return value:* ScaleLinearAndTexttable & \*this

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h" *Description:* Assign the given enum value to this instance.

*Parameters (in):* v the enum value

*Kind:* function

*Exception Safety:* noexcept

<span id="page-165-0"></span>**[SWS\_CORE\_08122]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-166-0"></span>**[SWS\_CORE\_08141]**{DRAFT} d

*Symbol:* operator UnderlyingType()

*Scope:* class ara::core::ScaleLinearAndTexttable

*Return value:* UnderlyingType the value

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h" *Description:* Conversion operator to the enum's underlying type.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-166-1"></span>**[SWS\_CORE\_08180]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

&rhs)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-166-2"></span>**[SWS\_CORE\_08181]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* ~ScaleLinearAndTexttable()

*Scope:* class ara::core::ScaleLinearAndTexttable

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Syntax:* ~ScaleLinearAndTexttable () noexcept=default;

*Syntax:* explicit constexpr operator UnderlyingType () const noexcept;

*Symbol:* operator==(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is equal to the numerical value of rhs.

*Symbol:* operator==(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

*Return value:* bool true if lhs is equal to rhs, false otherwise

const [ScaleLinearAndTexttable<](#page-163-3) T > &rhs) noexcept;

5

167 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

constexpr bool operator== (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

rhs the right-hand side of the comparison

4

const T &rhs) noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is equal to the numerical value of rhs.

*Symbol:* operator==(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[Texttable<](#page-163-3) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is equal to the numerical value of rhs.

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is not equal to rhs, false otherwise

5

168 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if lhs is equal to rhs, false otherwise

*Symbol:* operator!=(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

const [ScaleLinearAndTexttable<](#page-163-3) T > &rhs) noexcept;

*Return value:* bool true if lhs is equal to rhs, false otherwise

constexpr bool operator== (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

rhs the right-hand side of the comparison

constexpr bool operator== (const T &lhs, const [ScaleLinearAnd](#page-163-3)

rhs the right-hand side of the comparison

constexpr bool operator!= (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

rhs the right-hand side of the comparison

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Exception Safety:* noexcept

<span id="page-167-0"></span>**[SWS\_CORE\_08182]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-167-1"></span>**[SWS\_CORE\_08183]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

&rhs)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

constexpr bool operator!= (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

rhs the right-hand side of the comparison

constexpr bool operator!= (const T &lhs, const [ScaleLinearAnd](#page-163-3)

rhs the right-hand side of the comparison

*Description:* Return true if the numerical value of lhs is not equal to the numerical value of rhs.

*Symbol:* operator!=(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

*Template param:* T the type of the enum value

*Symbol:* operator!=(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[Texttable<](#page-163-3) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is not equal to the numerical value of rhs.

*Return value:* bool true if lhs is not equal to rhs, false otherwise

*Symbol:* operator<(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T > &rhs)

5

169 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is not equal to the numerical value of rhs.

*Return value:* bool true if lhs is not equal to rhs, false otherwise

const T &rhs) noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-168-0"></span>**[SWS\_CORE\_08184]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-168-1"></span>**[SWS\_CORE\_08185]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-168-2"></span>**[SWS\_CORE\_08186]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4

const [ScaleLinearAndTexttable<](#page-163-3) T > &rhs) noexcept;

*Template param:* T the type of the enum value

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is less than the numerical value of rhs.

*Symbol:* operator<(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is less than the numerical value of rhs.

*Symbol:* operator<(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Description:* Return true if the numerical value of lhs is less than the numerical value of rhs.

*Return value:* bool true if lhs is less than rhs, false otherwise

170 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

T > &rhs) noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Return value:* bool true if lhs is less than rhs, false otherwise

const T &rhs) noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Return value:* bool true if lhs is less than rhs, false otherwise

constexpr bool operator< (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

constexpr bool operator< (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

constexpr bool operator< (const T &lhs, const [ScaleLinearAndTexttable<](#page-163-3)

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Syntax:* template <typename T>

*Exception Safety:* noexcept

<span id="page-169-0"></span>**[SWS\_CORE\_08187]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-169-1"></span>**[SWS\_CORE\_08188]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-170-0"></span>**[SWS\_CORE\_08189]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

&rhs)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Symbol:* operator<=(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

*Template param:* T the type of the enum value

*Symbol:* operator<=(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

*Template param:* T the type of the enum value

*Symbol:* operator<=(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[Texttable<](#page-163-3) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Parameters (in):* lhs the left-hand side of the comparison

const T &rhs) noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Parameters (in):* lhs the left-hand side of the comparison

const [ScaleLinearAndTexttable<](#page-163-3) T > &rhs) noexcept;

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the numerical value of lhs is less than or equal to the numerical value of rhs.

constexpr bool operator<= (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

constexpr bool operator<= (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

rhs the right-hand side of the comparison

constexpr bool operator<= (const T &lhs, const [ScaleLinearAnd](#page-163-3)

rhs the right-hand side of the comparison

5

171 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the numerical value of lhs is less than or equal to the numerical value of rhs.

rhs the right-hand side of the comparison

*Kind:* function

*Exception Safety:* noexcept

<span id="page-170-1"></span>**[SWS\_CORE\_08190]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-170-2"></span>**[SWS\_CORE\_08191]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

4 *Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the numerical value of lhs is less than or equal to the numerical value of rhs.

*Symbol:* operator>(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T > &rhs)

const [ScaleLinearAndTexttable<](#page-163-3) T > &rhs) noexcept;

*Template param:* T the type of the enum value

*Symbol:* operator>(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than rhs, false otherwise

172 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* Return true if the numerical value of lhs is greater than the numerical value of rhs.

const T &rhs) noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than rhs, false otherwise

*Description:* Return true if the numerical value of lhs is greater than the numerical value of rhs.

constexpr bool operator> (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

constexpr bool operator> (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Exception Safety:* noexcept

<span id="page-171-0"></span>**[SWS\_CORE\_08192]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-171-1"></span>**[SWS\_CORE\_08193]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-171-2"></span>**[SWS\_CORE\_08194]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

constexpr bool operator> (const T &lhs, const [ScaleLinearAndTexttable<](#page-163-3)

constexpr bool operator>= (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

otherwise

constexpr bool operator>= (const [ScaleLinearAndTexttable<](#page-163-3) T > &lhs,

rhs the right-hand side of the comparison

5

173 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

rhs the right-hand side of the comparison

rhs the right-hand side of the comparison

*Kind:* function

*Exception Safety:* noexcept

<span id="page-172-0"></span>**[SWS\_CORE\_08195]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

&rhs)

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-172-1"></span>**[SWS\_CORE\_08196]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Symbol:* operator>(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

*Template param:* T the type of the enum value

*Template param:* T the type of the enum value

*Symbol:* operator>=(const ScaleLinearAndTexttable< T > &lhs, const T &rhs)

*Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

const T &rhs) noexcept;

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than or equal to rhs, false

*Description:* Return true if the numerical value of lhs is greater than or equal to the numerical value of rhs.

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than rhs, false otherwise

*Symbol:* operator>=(const ScaleLinearAndTexttable< T > &lhs, const ScaleLinearAndTexttable< T >

const [ScaleLinearAndTexttable<](#page-163-3) T > &rhs) noexcept;

*Description:* Return true if the numerical value of lhs is greater than the numerical value of rhs.

T > &rhs) noexcept;

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

4

*Description:* Return true if the numerical value of lhs is greater than or equal to the numerical value of rhs.

otherwise

constexpr bool operator>= (const T &lhs, const [ScaleLinearAnd](#page-163-3)

rhs the right-hand side of the comparison

struct hash< ara::core::ScaleLinearAndTexttable< T > > {...};

otherwise

*Return value:* bool true if lhs is greater than or equal to rhs, false

*Exception Safety:* noexcept

<span id="page-173-0"></span>**[SWS\_CORE\_08197]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-173-1"></span>**[SWS\_CORE\_08198]**{DRAFT} d

*Scope:* namespace std

<span id="page-173-2"></span>**[SWS\_CORE\_08199]**{DRAFT} d

*Kind:* function

*Syntax:* template <typename T>

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Symbol:* hash< ara::core::ScaleLinearAndTexttable< T > >

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

*Template param:* typename T the type of the enum

*Description:* Specialization of std::hash for ara::core::ScaleLinearAndTexttable.

*Symbol:* operator()(ara::core::ScaleLinearAndTexttable< T > const &v) *Scope:* struct std::hash< ara::core::ScaleLinearAndTexttable< T > >

const noexcept;

*Syntax:* size\_t operator() [\(ara::core::ScaleLinearAndTexttable<](#page-163-3) T > const &v)

5

174 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Symbol:* operator>=(const T &lhs, const ScaleLinearAndTexttable< T > &rhs)

[Texttable<](#page-163-3) T > &rhs) noexcept; *Template param:* T the type of the enum value

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is greater than or equal to rhs, false

*Description:* Return true if the numerical value of lhs is greater than or equal to the numerical value of rhs.

4

The exact setup of this type is implementation-defined; the specifications in section

The data types ara::core::in\_place\_t, ara::core::in\_place\_type\_t, and ara::core::in\_place\_index\_t are disambiguation tags that can be passed to certain constructors of ara::core::Optional and ara::core::Variant to indicate that the contained type shall be constructed in-place, i.e. without any copy

They are equivalent to std::in\_place\_t, std::in\_place\_type\_t, and std:: in\_place\_index\_t from [\[9\]](#page-8-1). All these symbols are provided here in order to give the necessary support for implementing ara::core::Optional and ara::core:- :Variant in a way that is highly compatible with the corresponding classes from [\[9,](#page-8-1)

175 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* v the ScaleLinearAndTexttable

*Return value:* size\_t the hash value

*Description:* Calculate a hash value for the given ScaleLinearAndTexttable.

*Header file:* #include "ara/core/scale\_linear\_and\_texttable.h"

[7.2.4.3.1](#page-42-1) (["ara::core::Byte"](#page-42-1)) define the expected behavior.

*Syntax:* using Byte = <implementation-defined>;

*Exception Safety:* noexcept

<span id="page-174-0"></span>**8.1.18 Generic helpers**

<span id="page-174-1"></span>**8.1.18.1 ara::core::Byte**

<span id="page-174-3"></span>**[SWS\_CORE\_04200]** d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

operation taking place.

the C++17 standard].

<span id="page-174-4"></span>*Kind:* type alias *Symbol:* Byte

*Scope:* namespace ara::core *Derived from:* <implementation-defined>

*Header file:* #include "ara/core/utility.h" *Description:* A non-integral binary type.

<span id="page-174-2"></span>**8.1.18.2 In-place disambiguation tags**

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

An instance of this type can be passed to certain constructors of ara::core::Optional to denote the intention that construction of the contained type shall be done in-place, i.e. without any

<span id="page-175-0"></span>**8.1.18.2.1 in\_place\_t tag**

<span id="page-175-2"></span>**[SWS\_CORE\_04011]** d

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-175-5"></span>**[SWS\_CORE\_04021]** d

<span id="page-175-4"></span>**[SWS\_CORE\_04013]** d

*Kind:* variable *Symbol:* in\_place

*Type:* in\_place\_t

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

<span id="page-175-1"></span>**8.1.18.2.2 in\_place\_type\_t tag**

<span id="page-175-3"></span>**[SWS\_CORE\_04012]** d

*Kind:* function *Symbol:* in\_place\_t()

*Scope:* struct ara::core::in\_place\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Syntax:* explicit in\_place\_t ()=default;

*Syntax:* constexpr in\_place\_t in\_place;

176 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Description:* The singleton instance of in\_place\_t.

*Kind:* struct *Symbol:* in\_place\_t

*Scope:* namespace ara::core

*Syntax:* struct in\_place\_t {...}; *Header file:* #include "ara/core/utility.h"

*Description:* Denote an operation to be performed in-place.

copying taking place.

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-176-3"></span>**[SWS\_CORE\_04031]** d

<span id="page-176-2"></span>**[SWS\_CORE\_04023]** d

*Kind:* variable *Symbol:* in\_place\_type *Scope:* namespace ara::core *Type:* in\_place\_type\_t< T > *Syntax:* template <typename T>

<span id="page-176-1"></span>**[SWS\_CORE\_04022]** d

*Kind:* function

*Symbol:* in\_place\_type\_t()

*Scope:* struct ara::core::in\_place\_type\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Header file:* #include "ara/core/utility.h"

<span id="page-176-0"></span>**8.1.18.2.3 in\_place\_index\_t tag**

*Symbol:* in\_place\_type\_t *Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/utility.h"

struct in\_place\_type\_t {...};

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Description:* Denote a type-distinguishing operation to be performed in-place.

*Template param:* typename T –

copying taking place.

*Syntax:* explicit in\_place\_type\_t ()=default;

constexpr in\_place\_type\_t<T> in\_place\_type;

177 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* typename T the type to address

*Description:* The singleton instances (one for each T) of in\_place\_type\_t.

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

ous containers.

<span id="page-177-3"></span>**[SWS\_CORE\_04110]** d

<span id="page-177-2"></span>**[SWS\_CORE\_04033]** d

*Kind:* variable *Symbol:* in\_place\_index *Scope:* namespace ara::core *Type:* in\_place\_index\_t< I >

<span id="page-177-1"></span>**[SWS\_CORE\_04032]** d

*Kind:* function

*Symbol:* in\_place\_index\_t()

*Scope:* struct ara::core::in\_place\_index\_t

*Syntax:* template <std::size\_t I>

<span id="page-177-0"></span>**8.1.18.3 Non-member container access**

*Header file:* #include "ara/core/utility.h"

*Template param:* std::size\_t I the index to address

*Description:* The singleton instances (one for each I) of in\_place\_index\_t.

constexpr in\_place\_index\_t<I> in\_place\_index {};

These global functions allow uniform access to the data and size properties of contigu-

178 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

They are equivalent to std::data, std::size, and std::empty from [\[9\]](#page-8-1).

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Symbol:* in\_place\_index\_t *Scope:* namespace ara::core

*Syntax:* template <std::size\_t I>

*Header file:* #include "ara/core/utility.h"

*Template param:* std::size\_t I –

copying taking place.

*Syntax:* explicit in\_place\_index\_t ()=default;

struct in\_place\_index\_t {...};

*Description:* Denote an index-distinguishing operation to be performed in-place.

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-178-1"></span>**[SWS\_CORE\_04112]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-178-2"></span>**[SWS\_CORE\_04113]** d

*Header file:* #include "ara/core/utility.h"

*Symbol:* data(T(&array)[N]) *Scope:* namespace ara::core

<span id="page-178-0"></span>**[SWS\_CORE\_04111]** d

*Kind:* function

*Symbol:* data(Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* data(const Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Syntax:* template <typename Container>

*Syntax:* template <typename T, std::size\_t N>

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Return value:* decltype(c.data()) a pointer to the first element of the container

*Description:* Return a const\_pointer to the block of memory that contains the elements of a container.

constexpr T\* data (T(&array)[N]) noexcept;

*Return value:* T \* a pointer to the first element of the array

*Description:* Return a pointer to the block of memory that contains the elements of a raw array.

179 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

N the number of elements in the array

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array

*Return value:* decltype(c.data()) a pointer to the first element of the container

*Description:* Return a pointer to the block of memory that contains the elements of a container.

constexpr auto data (Container &c) -> decltype(c.data());

constexpr auto data (const Container &c) -> decltype(c.data());

constexpr const E\* data (std::initializer\_list< E > il) noexcept;

constexpr auto size (const Container &c) -> decltype(c.size());

constexpr std::size\_t size (const T(&array)[N]) noexcept;

N the number of elements in the array

180 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* const E \* a pointer to the first element of the std::initializer\_list

*Description:* Return a pointer to the block of memory that contains the elements of a std::initializer\_list.

*Parameters (in):* il the std::initializer\_list

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container *Return value:* decltype(c.size()) the size of the container

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-179-1"></span>**[SWS\_CORE\_04121]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-179-2"></span>**[SWS\_CORE\_04130]** d

<span id="page-179-0"></span>**[SWS\_CORE\_04120]** d

*Kind:* function

*Symbol:* data(std::initializer\_list< E > il)

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

*Symbol:* size(const Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a container.

*Symbol:* size(const T(&array)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a raw array.

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array *Return value:* std::size\_t the size of the array, i.e. N

*Syntax:* template <typename Container>

constexpr auto empty (const Container &c) -> decltype(c.empty());

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-180-0"></span>**[SWS\_CORE\_04131]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

<span id="page-180-1"></span>**[SWS\_CORE\_04132]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-10-5)*

*Symbol:* empty(const Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* empty(const T(&array)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* empty(std::initializer\_list< E > il)

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

*Syntax:* template <typename Container>

*Description:* Return whether the given container is empty.

*Syntax:* template <typename T, std::size\_t N>

*Return value:* bool false

*Description:* Return whether the given raw array is empty.

*Parameters (in):* array the raw array

*Template param:* T the type of array elements

*Template param:* Container a type with a empty() method *Parameters (in):* c an instance of Container

*Return value:* decltype(c.empty()) true if the container is empty, false otherwise

constexpr bool empty (const T(&array)[N]) noexcept;

N the number of elements in the array

As raw arrays cannot have zero elements in C++, this function always returns false.

constexpr bool empty (std::initializer\_list< E > il) noexcept;

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* bool true if the std::initializer\_list is empty, false otherwise

181 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

*Parameters (in):* il the std::initializer\_list

*Description:* Return whether the given std::initializer\_list is empty.

<span id="page-181-0"></span>**8.1.19 Initialization and Shutdown**

<span id="page-181-3"></span>**[SWS\_CORE\_10001]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/initialization.h" *Description:* (Pre-)Initialization of the ARA Framework.

*Syntax:* [Result<](#page-56-5)void> Initialize () noexcept;

*Syntax:* [Result<](#page-56-5)void> Deinitialize () noexcept;

*Kind:* function *Symbol:* Initialize()

*Exception Safety:* noexcept

<span id="page-181-4"></span>**[SWS\_CORE\_10002]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/initialization.h" *Description:* Shutdown of the ARA Framework.

<span id="page-181-1"></span>**8.1.20 Abnormal process termination**

<span id="page-181-2"></span>**[SWS\_CORE\_00053]**{DRAFT} d

*Kind:* function *Symbol:* Deinitialize()

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00011\)](#page-20-4)*

c*[\(RS\\_Main\\_00011\)](#page-20-4)*

Applications.

This section describes the global initialization and shutdown functions that initialize resp. deinitialize data structures and threads of the AUTOSAR Runtime for Adaptive

*Return value:* Result< void > a Result with an error code, in case an error

<span id="page-181-6"></span>where it is guaranteed that static initialization has completed.

*Return value:* Result< void > a Result with an error code, in case an error

destruction of statically initialized data has not yet started.

This section describes the APIs that constitute the explicit abnormal termination facility.

182 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

occurred

<span id="page-181-5"></span>Prior to this call, interaction with the ARA is not allowed with the exception of types intended to

ara::core::Result but not the function ValueOrThrow, ara::core::ErrorDomain and subclasses, but not the function ThrowAsException. It is strongly recommended to make this call in a place

occurred

After this call, no interaction with the ARA is allowed with the exception of types intendent to be

ara::core::Result but not the function ValueOrThrow, ara::core::ErrorDomain and subclasses, but not the function ThrowAsException. As a prerequisite to calling this API it is expected that the use of ARA interfaces is completed (with the given exceptions). It is strongly recommended to make this call in a place where it is guaranteed that the static initialization has completed and

used independently of initialization: ara::core::ErrorCode, ara::core::StringView,

be used independently of initialization: ara::core::ErrorCode, ara::core::StringView,

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00132\)](#page-20-9)*

c*[\(RS\\_AP\\_00132\)](#page-20-9)*

c*[\(RS\\_AP\\_00132\)](#page-20-9)*

<span id="page-182-0"></span>**[SWS\_CORE\_00052]** d

<span id="page-182-2"></span>**[SWS\_CORE\_00051]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

*Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

<span id="page-182-1"></span>**[SWS\_CORE\_00050]** d

*Kind:* type alias *Symbol:* AbortHandler *Scope:* namespace ara::core

*Derived from:* decltype(&AbortHandlerPrototype)

*Description:* The type of a handler for SetAbortHandler().

*Symbol:* SetAbortHandler(AbortHandler handler)

*Header file:* #include "ara/core/abort.h"

*Symbol:* AbortHandlerPrototype() *Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

*Syntax:* void AbortHandlerPrototype () noexcept;

*Description:* A function declaration with the correct prototype for SetAbortHandler().

<span id="page-182-4"></span>"noexcept" appears in an alias-declaration. There is no implementation of this function.

*Syntax:* using AbortHandler = decltype(&AbortHandlerPrototype);

*Syntax:* [AbortHandler](#page-182-4) SetAbortHandler [\(AbortHandler](#page-182-4) handler) noexcept; *Parameters (in):* handler a custom Abort handler (or nullptr)

*Description:* Set a custom global Abort handler function and return the previously installed one.

an implementation-defined sequence.

*Return value:* AbortHandler the previously installed Abort handler (or nullptr if

By setting nullptr, the implementation may restore the default handler instead.

183 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

This function can be called from multiple threads simultaneously; these calls are performed in

<span id="page-182-3"></span>none was installed)

This declaration exists only for providing a function type that includes "noexcept" and that acts

This compensates for the fact that the C++ standard (up to and including C++14) prohibits that

as base type for a type alias, which is defined in SWS\_CORE\_00050.

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* thread-safe

*Symbol:* Abort(const char \*text) *Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h" *Description:* Abort the current operation.

c*[\(RS\\_AP\\_00127,](#page-10-6) [RS\\_AP\\_00132,](#page-20-9) [RS\\_AP\\_00136\)](#page-20-8)*

*Syntax:* void Abort (const char \*text) noexcept;

*Parameters (in):* text a custom text to include in the log message being

184 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

with automatic storage duration are not called.

<span id="page-183-0"></span>output

This function will never return to its caller. The stack is not unwound: destructors of variables

<span id="page-184-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

namespace (ordered)

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Class* **ApApplicationErrorDomain**

<span id="page-184-1"></span>**Tags:**

*Class* **ImplementationDataType**

C-code.

*Element*, *Referrable*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

atp.Status=draft

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ApplicationErrorDomains

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

*Note* This meta-class represents the ability to define a global error domain for an ApApplicationError.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

value PositiveUnlimitedInteger 1 attr This attribute identifies the error category.

<span id="page-184-2"></span>**Table A.1: ApApplicationErrorDomain**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

5

185 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

SymbolProps \* aggr This aggregation defines the namespace of the Ap

ApplicationErrorDomain **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.2: ImplementationDataType**

186 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

DataType.

definitions.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

*Class* **ImplementationDataType**

<span id="page-186-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapter [8](#page-46-0) (["API specification"](#page-46-0)))

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

[ara::core::Initialize](#page-181-5) and [ara::core::Deinitialize](#page-181-6) initialize and deinitialize other Functional Clusters as necessary for the particular implementation. All Functional Clusters where this is necessary thus need to provide internal interfaces for

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

187 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

provider. Additional interfaces, parameters and return values can be added.

<span id="page-186-1"></span>**B.1 Overview**

<span id="page-186-2"></span>**B.2 Interface Tables**

<span id="page-186-3"></span>**B.2.1 Functional Cluster initialization**

their initialization and deinitialization.

appear as hyperlinks in the document.

<span id="page-186-4"></span>**C History of Specification Items**

might depend e.g. on the used Operating System.

can also be used for interaction between Functional Clusters.

<span id="page-187-0"></span>**C.1 Specification Item History of this document compared to**

5

188 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**AUTOSAR R20-11.**

<span id="page-187-1"></span>**C.1.1 Added Traceables in R21-11**

[\[SWS\\_CORE\\_00020\]](#page-24-5) Semantics of an Error [\[SWS\\_CORE\\_00021\]](#page-24-6) Semantics of a Violation [\[SWS\\_CORE\\_00022\]](#page-24-7) Semantics of a Corruption

[\[SWS\\_CORE\\_00023\]](#page-24-8) Semantics of a Failed Default Allocation

**Number Heading**

[\[SWS\\_CORE\\_01922\]](#page-138-3) [\[SWS\\_CORE\\_01923\]](#page-139-2) [\[SWS\\_CORE\\_01953\]](#page-142-1) [\[SWS\\_CORE\\_01954\]](#page-142-2) [\[SWS\\_CORE\\_01959\]](#page-149-0) [\[SWS\\_CORE\\_01960\]](#page-150-0) [\[SWS\\_CORE\\_08101\]](#page-162-1) [\[SWS\\_CORE\\_08111\]](#page-163-0) [\[SWS\\_CORE\\_08121\]](#page-163-1) [\[SWS\\_CORE\\_08122\]](#page-165-0) [\[SWS\\_CORE\\_08123\]](#page-163-2) [\[SWS\\_CORE\\_08124\]](#page-164-0) [\[SWS\\_CORE\\_08125\]](#page-165-1) [\[SWS\\_CORE\\_08126\]](#page-165-2) [\[SWS\\_CORE\\_08127\]](#page-164-1) [\[SWS\\_CORE\\_08128\]](#page-164-2) [\[SWS\\_CORE\\_08129\]](#page-165-3) [\[SWS\\_CORE\\_08141\]](#page-166-0) [\[SWS\\_CORE\\_08180\]](#page-166-1) [\[SWS\\_CORE\\_08181\]](#page-166-2) [\[SWS\\_CORE\\_08182\]](#page-167-0) [\[SWS\\_CORE\\_08183\]](#page-167-1) [\[SWS\\_CORE\\_08184\]](#page-168-0) [\[SWS\\_CORE\\_08185\]](#page-168-1) [\[SWS\\_CORE\\_08186\]](#page-168-2) [\[SWS\\_CORE\\_08187\]](#page-169-0) [\[SWS\\_CORE\\_08188\]](#page-169-1) [\[SWS\\_CORE\\_08189\]](#page-170-0) [\[SWS\\_CORE\\_08190\]](#page-170-1) [\[SWS\\_CORE\\_08191\]](#page-170-2)

4

[\[SWS\\_CORE\\_10301\]](#page-27-0) Comparison of ara::core::ErrorCode instances

[\[SWS\\_CORE\\_10800\]](#page-30-2) Semantics of ara::core::Future and ara::core::Promise

[\[SWS\\_CORE\\_15002\]](#page-44-1) Special ara::core types to be used without initialization

[\[SWS\\_CORE\\_15001\]](#page-44-0) Handling of interaction with the ARA of an un-/deinitialized runtime

**Table C.1: Added Traceables in R21-11**

5

189 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_10302\]](#page-27-1) Semantics of ErrorCode [\[SWS\\_CORE\\_10303\]](#page-28-1) Semantics of ErrorDomain [\[SWS\\_CORE\\_10401\]](#page-28-2) Identity of ErrorDomains

[\[SWS\\_CORE\\_10600\]](#page-29-2) Semantics of ara::core::Result

[\[SWS\\_CORE\\_15003\]](#page-43-7) Startup and initialization of ARA

<span id="page-188-0"></span>**C.1.2 Changed Traceables in R21-11**

[\[SWS\\_CORE\\_00002\]](#page-26-2) Handling of Errors [\[SWS\\_CORE\\_00003\]](#page-26-3) Handling of Violations [\[SWS\\_CORE\\_00013\]](#page-36-4) The Future error domain [\[SWS\\_CORE\\_00014\]](#page-36-5) The Core error domain

**Number Heading**

[\[SWS\\_CORE\\_15004\]](#page-44-2) Shutdown and de-initialization of ARA

[\[SWS\\_CORE\\_90004\]](#page-23-2) Implementation-defined declaration classifiers

[\[SWS\\_CORE\\_00040\]](#page-40-3) Errors originating from C++ standard classes

**Number Heading**

[\[SWS\\_CORE\\_08192\]](#page-171-0) [\[SWS\\_CORE\\_08193\]](#page-171-1) [\[SWS\\_CORE\\_08194\]](#page-171-2) [\[SWS\\_CORE\\_08195\]](#page-172-0) [\[SWS\\_CORE\\_08196\]](#page-172-1) [\[SWS\\_CORE\\_08197\]](#page-173-0) [\[SWS\\_CORE\\_08198\]](#page-173-1) [\[SWS\\_CORE\\_08199\]](#page-173-2)

[\[SWS\\_CORE\\_90020\]](#page-23-3)

[\[SWS\\_CORE\\_00050\]](#page-182-1) [\[SWS\\_CORE\\_00051\]](#page-182-2) [\[SWS\\_CORE\\_00052\]](#page-182-0) [\[SWS\\_CORE\\_00053\]](#page-181-2) [\[SWS\\_CORE\\_00110\]](#page-46-3) [\[SWS\\_CORE\\_00121\]](#page-46-4) [\[SWS\\_CORE\\_00122\]](#page-46-5)

4

5

190 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00123\]](#page-47-0) [\[SWS\\_CORE\\_00131\]](#page-47-1) [\[SWS\\_CORE\\_00132\]](#page-47-2) [\[SWS\\_CORE\\_00133\]](#page-48-0) [\[SWS\\_CORE\\_00134\]](#page-48-1) [\[SWS\\_CORE\\_00135\]](#page-47-3) [\[SWS\\_CORE\\_00136\]](#page-48-2) [\[SWS\\_CORE\\_00137\]](#page-49-0) [\[SWS\\_CORE\\_00138\]](#page-49-1) [\[SWS\\_CORE\\_00151\]](#page-49-2) [\[SWS\\_CORE\\_00152\]](#page-49-3) [\[SWS\\_CORE\\_00153\]](#page-50-0) [\[SWS\\_CORE\\_00154\]](#page-50-1) [\[SWS\\_CORE\\_00321\]](#page-92-3) [\[SWS\\_CORE\\_00322\]](#page-93-0) [\[SWS\\_CORE\\_00323\]](#page-93-1) [\[SWS\\_CORE\\_00325\]](#page-94-0) [\[SWS\\_CORE\\_00326\]](#page-94-1) [\[SWS\\_CORE\\_00327\]](#page-95-0) [\[SWS\\_CORE\\_00328\]](#page-95-1) [\[SWS\\_CORE\\_00329\]](#page-96-0) [\[SWS\\_CORE\\_00330\]](#page-96-1) [\[SWS\\_CORE\\_00331\]](#page-96-2) [\[SWS\\_CORE\\_00332\]](#page-97-0) [\[SWS\\_CORE\\_00333\]](#page-94-2) [\[SWS\\_CORE\\_00334\]](#page-93-2) [\[SWS\\_CORE\\_00335\]](#page-94-3) [\[SWS\\_CORE\\_00336\]](#page-95-2) [\[SWS\\_CORE\\_00337\]](#page-97-1) [\[SWS\\_CORE\\_00340\]](#page-103-1) [\[SWS\\_CORE\\_00341\]](#page-103-2) [\[SWS\\_CORE\\_00342\]](#page-104-0) [\[SWS\\_CORE\\_00343\]](#page-105-0) [\[SWS\\_CORE\\_00344\]](#page-105-1) [\[SWS\\_CORE\\_00345\]](#page-106-0) [\[SWS\\_CORE\\_00346\]](#page-106-1) [\[SWS\\_CORE\\_00349\]](#page-104-1) [\[SWS\\_CORE\\_00350\]](#page-104-2) [\[SWS\\_CORE\\_00351\]](#page-105-2)

4

5

191 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00352\]](#page-105-3) [\[SWS\\_CORE\\_00353\]](#page-106-2) [\[SWS\\_CORE\\_00354\]](#page-107-0) [\[SWS\\_CORE\\_00355\]](#page-107-1) [\[SWS\\_CORE\\_00356\]](#page-107-2) [\[SWS\\_CORE\\_00361\]](#page-92-4) [\[SWS\\_CORE\\_00400\]](#page-88-2) [\[SWS\\_CORE\\_00411\]](#page-88-3) [\[SWS\\_CORE\\_00412\]](#page-89-1) [\[SWS\\_CORE\\_00421\]](#page-89-2) [\[SWS\\_CORE\\_00431\]](#page-89-3) [\[SWS\\_CORE\\_00432\]](#page-90-0) [\[SWS\\_CORE\\_00441\]](#page-90-1) [\[SWS\\_CORE\\_00442\]](#page-90-2) [\[SWS\\_CORE\\_00443\]](#page-90-3) [\[SWS\\_CORE\\_00444\]](#page-91-1) [\[SWS\\_CORE\\_00480\]](#page-91-2) [\[SWS\\_CORE\\_00490\]](#page-92-5) [\[SWS\\_CORE\\_00501\]](#page-51-1) [\[SWS\\_CORE\\_00512\]](#page-51-2) [\[SWS\\_CORE\\_00513\]](#page-51-3) [\[SWS\\_CORE\\_00514\]](#page-52-0) [\[SWS\\_CORE\\_00515\]](#page-52-1) [\[SWS\\_CORE\\_00516\]](#page-52-2) [\[SWS\\_CORE\\_00518\]](#page-53-1) [\[SWS\\_CORE\\_00519\]](#page-53-2) [\[SWS\\_CORE\\_00571\]](#page-53-3) [\[SWS\\_CORE\\_00572\]](#page-54-1) [\[SWS\\_CORE\\_00601\]](#page-54-2) [\[SWS\\_CORE\\_00611\]](#page-54-3) [\[SWS\\_CORE\\_00612\]](#page-55-0) [\[SWS\\_CORE\\_00613\]](#page-55-1) [\[SWS\\_CORE\\_00614\]](#page-55-2) [\[SWS\\_CORE\\_00701\]](#page-56-1) [\[SWS\\_CORE\\_00711\]](#page-56-2) [\[SWS\\_CORE\\_00712\]](#page-56-3) [\[SWS\\_CORE\\_00721\]](#page-56-4) [\[SWS\\_CORE\\_00722\]](#page-57-0) [\[SWS\\_CORE\\_00723\]](#page-57-1)

4

5

192 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00724\]](#page-57-2) [\[SWS\\_CORE\\_00725\]](#page-57-3) [\[SWS\\_CORE\\_00726\]](#page-58-0) [\[SWS\\_CORE\\_00727\]](#page-58-1) [\[SWS\\_CORE\\_00731\]](#page-58-2) [\[SWS\\_CORE\\_00732\]](#page-59-0) [\[SWS\\_CORE\\_00733\]](#page-59-1) [\[SWS\\_CORE\\_00734\]](#page-59-2) [\[SWS\\_CORE\\_00735\]](#page-60-0) [\[SWS\\_CORE\\_00736\]](#page-60-1) [\[SWS\\_CORE\\_00741\]](#page-60-2) [\[SWS\\_CORE\\_00742\]](#page-60-3) [\[SWS\\_CORE\\_00743\]](#page-61-0) [\[SWS\\_CORE\\_00744\]](#page-61-1) [\[SWS\\_CORE\\_00745\]](#page-61-2) [\[SWS\\_CORE\\_00751\]](#page-62-0) [\[SWS\\_CORE\\_00752\]](#page-62-1) [\[SWS\\_CORE\\_00753\]](#page-62-2) [\[SWS\\_CORE\\_00754\]](#page-63-0) [\[SWS\\_CORE\\_00755\]](#page-63-1) [\[SWS\\_CORE\\_00756\]](#page-64-0) [\[SWS\\_CORE\\_00757\]](#page-64-1) [\[SWS\\_CORE\\_00758\]](#page-64-2) [\[SWS\\_CORE\\_00759\]](#page-63-2) [\[SWS\\_CORE\\_00761\]](#page-65-0) [\[SWS\\_CORE\\_00762\]](#page-66-0) [\[SWS\\_CORE\\_00763\]](#page-66-1) [\[SWS\\_CORE\\_00764\]](#page-66-2) [\[SWS\\_CORE\\_00765\]](#page-67-0) [\[SWS\\_CORE\\_00766\]](#page-67-1) [\[SWS\\_CORE\\_00767\]](#page-68-0) [\[SWS\\_CORE\\_00768\]](#page-68-1) [\[SWS\\_CORE\\_00769\]](#page-67-2) [\[SWS\\_CORE\\_00770\]](#page-64-3) [\[SWS\\_CORE\\_00771\]](#page-65-1) [\[SWS\\_CORE\\_00772\]](#page-65-2) [\[SWS\\_CORE\\_00773\]](#page-65-3) [\[SWS\\_CORE\\_00780\]](#page-79-1) [\[SWS\\_CORE\\_00781\]](#page-80-0)

4

5

193 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00782\]](#page-80-1) [\[SWS\\_CORE\\_00783\]](#page-80-2) [\[SWS\\_CORE\\_00784\]](#page-81-0) [\[SWS\\_CORE\\_00785\]](#page-81-1) [\[SWS\\_CORE\\_00786\]](#page-82-0) [\[SWS\\_CORE\\_00787\]](#page-82-1) [\[SWS\\_CORE\\_00788\]](#page-82-2) [\[SWS\\_CORE\\_00789\]](#page-83-1) [\[SWS\\_CORE\\_00796\]](#page-83-2) [\[SWS\\_CORE\\_00801\]](#page-69-1) [\[SWS\\_CORE\\_00811\]](#page-69-2) [\[SWS\\_CORE\\_00812\]](#page-70-0) [\[SWS\\_CORE\\_00821\]](#page-70-1) [\[SWS\\_CORE\\_00823\]](#page-70-2) [\[SWS\\_CORE\\_00824\]](#page-70-3) [\[SWS\\_CORE\\_00825\]](#page-71-0) [\[SWS\\_CORE\\_00826\]](#page-71-1) [\[SWS\\_CORE\\_00827\]](#page-71-2) [\[SWS\\_CORE\\_00831\]](#page-72-0) [\[SWS\\_CORE\\_00834\]](#page-72-1) [\[SWS\\_CORE\\_00835\]](#page-72-2) [\[SWS\\_CORE\\_00836\]](#page-72-3) [\[SWS\\_CORE\\_00841\]](#page-73-0) [\[SWS\\_CORE\\_00842\]](#page-73-1) [\[SWS\\_CORE\\_00843\]](#page-73-2) [\[SWS\\_CORE\\_00844\]](#page-74-0) [\[SWS\\_CORE\\_00845\]](#page-74-1) [\[SWS\\_CORE\\_00851\]](#page-74-2) [\[SWS\\_CORE\\_00852\]](#page-75-0) [\[SWS\\_CORE\\_00853\]](#page-75-1) [\[SWS\\_CORE\\_00855\]](#page-75-2) [\[SWS\\_CORE\\_00857\]](#page-76-0) [\[SWS\\_CORE\\_00858\]](#page-76-1) [\[SWS\\_CORE\\_00861\]](#page-77-0) [\[SWS\\_CORE\\_00863\]](#page-77-1) [\[SWS\\_CORE\\_00864\]](#page-77-2) [\[SWS\\_CORE\\_00865\]](#page-78-0) [\[SWS\\_CORE\\_00866\]](#page-78-1) [\[SWS\\_CORE\\_00867\]](#page-78-2)

4

5

194 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00868\]](#page-76-2) [\[SWS\\_CORE\\_00869\]](#page-76-3) [\[SWS\\_CORE\\_00870\]](#page-79-2) [\[SWS\\_CORE\\_01201\]](#page-112-2) [\[SWS\\_CORE\\_01210\]](#page-112-3) [\[SWS\\_CORE\\_01211\]](#page-112-4) [\[SWS\\_CORE\\_01212\]](#page-112-5) [\[SWS\\_CORE\\_01213\]](#page-113-0) [\[SWS\\_CORE\\_01214\]](#page-113-1) [\[SWS\\_CORE\\_01215\]](#page-113-2) [\[SWS\\_CORE\\_01216\]](#page-113-3) [\[SWS\\_CORE\\_01217\]](#page-114-0) [\[SWS\\_CORE\\_01218\]](#page-114-1) [\[SWS\\_CORE\\_01219\]](#page-114-2) [\[SWS\\_CORE\\_01220\]](#page-114-3) [\[SWS\\_CORE\\_01241\]](#page-115-0) [\[SWS\\_CORE\\_01242\]](#page-115-1) [\[SWS\\_CORE\\_01250\]](#page-115-2) [\[SWS\\_CORE\\_01251\]](#page-116-0) [\[SWS\\_CORE\\_01252\]](#page-116-1) [\[SWS\\_CORE\\_01253\]](#page-116-2) [\[SWS\\_CORE\\_01254\]](#page-116-3) [\[SWS\\_CORE\\_01255\]](#page-117-0) [\[SWS\\_CORE\\_01256\]](#page-117-1) [\[SWS\\_CORE\\_01257\]](#page-117-2) [\[SWS\\_CORE\\_01258\]](#page-118-0) [\[SWS\\_CORE\\_01259\]](#page-118-1) [\[SWS\\_CORE\\_01260\]](#page-118-2) [\[SWS\\_CORE\\_01261\]](#page-118-3) [\[SWS\\_CORE\\_01262\]](#page-119-0) [\[SWS\\_CORE\\_01263\]](#page-119-1) [\[SWS\\_CORE\\_01264\]](#page-119-2) [\[SWS\\_CORE\\_01265\]](#page-120-0) [\[SWS\\_CORE\\_01266\]](#page-120-1) [\[SWS\\_CORE\\_01267\]](#page-120-2) [\[SWS\\_CORE\\_01268\]](#page-120-3) [\[SWS\\_CORE\\_01269\]](#page-121-0) [\[SWS\\_CORE\\_01270\]](#page-121-1) [\[SWS\\_CORE\\_01271\]](#page-121-2)

4

5

195 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_01272\]](#page-122-1) [\[SWS\\_CORE\\_01280\]](#page-125-1) [\[SWS\\_CORE\\_01281\]](#page-125-2) [\[SWS\\_CORE\\_01282\]](#page-126-0) [\[SWS\\_CORE\\_01283\]](#page-126-1) [\[SWS\\_CORE\\_01284\]](#page-127-1) [\[SWS\\_CORE\\_01285\]](#page-125-3) [\[SWS\\_CORE\\_01290\]](#page-122-2) [\[SWS\\_CORE\\_01291\]](#page-122-3) [\[SWS\\_CORE\\_01292\]](#page-123-0) [\[SWS\\_CORE\\_01293\]](#page-123-1) [\[SWS\\_CORE\\_01294\]](#page-123-2) [\[SWS\\_CORE\\_01295\]](#page-124-0) [\[SWS\\_CORE\\_01296\]](#page-124-1) [\[SWS\\_CORE\\_01900\]](#page-137-0) [\[SWS\\_CORE\\_01901\]](#page-136-1) [\[SWS\\_CORE\\_01911\]](#page-137-1) [\[SWS\\_CORE\\_01912\]](#page-137-2) [\[SWS\\_CORE\\_01914\]](#page-138-0) [\[SWS\\_CORE\\_01915\]](#page-138-1) [\[SWS\\_CORE\\_01916\]](#page-139-0) [\[SWS\\_CORE\\_01917\]](#page-139-1) [\[SWS\\_CORE\\_01918\]](#page-140-0) [\[SWS\\_CORE\\_01919\]](#page-140-1) [\[SWS\\_CORE\\_01920\]](#page-140-2) [\[SWS\\_CORE\\_01921\]](#page-138-2) [\[SWS\\_CORE\\_01931\]](#page-140-3) [\[SWS\\_CORE\\_01941\]](#page-141-0) [\[SWS\\_CORE\\_01942\]](#page-141-1) [\[SWS\\_CORE\\_01943\]](#page-141-2) [\[SWS\\_CORE\\_01944\]](#page-142-0) [\[SWS\\_CORE\\_01945\]](#page-143-0) [\[SWS\\_CORE\\_01946\]](#page-143-1) [\[SWS\\_CORE\\_01947\]](#page-144-0) [\[SWS\\_CORE\\_01948\]](#page-144-1) [\[SWS\\_CORE\\_01949\]](#page-144-2) [\[SWS\\_CORE\\_01950\]](#page-145-0) [\[SWS\\_CORE\\_01951\]](#page-145-1) [\[SWS\\_CORE\\_01952\]](#page-145-2)

4

5

196 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_03000\]](#page-131-4) BasicString type

[\[SWS\\_CORE\\_04011\]](#page-175-2) [\[SWS\\_CORE\\_04012\]](#page-175-3) [\[SWS\\_CORE\\_04013\]](#page-175-4) [\[SWS\\_CORE\\_04021\]](#page-175-5) [\[SWS\\_CORE\\_04022\]](#page-176-1) [\[SWS\\_CORE\\_04023\]](#page-176-2) [\[SWS\\_CORE\\_04031\]](#page-176-3) [\[SWS\\_CORE\\_04032\]](#page-177-1) [\[SWS\\_CORE\\_04033\]](#page-177-2) [\[SWS\\_CORE\\_04110\]](#page-177-3) [\[SWS\\_CORE\\_04111\]](#page-178-0) [\[SWS\\_CORE\\_04112\]](#page-178-1)

[\[SWS\\_CORE\\_01961\]](#page-146-0) [\[SWS\\_CORE\\_01962\]](#page-146-1) [\[SWS\\_CORE\\_01963\]](#page-146-2) [\[SWS\\_CORE\\_01964\]](#page-147-0) [\[SWS\\_CORE\\_01965\]](#page-147-1) [\[SWS\\_CORE\\_01966\]](#page-148-0) [\[SWS\\_CORE\\_01967\]](#page-148-1) [\[SWS\\_CORE\\_01968\]](#page-148-2) [\[SWS\\_CORE\\_01969\]](#page-149-1) [\[SWS\\_CORE\\_01970\]](#page-149-2) [\[SWS\\_CORE\\_01971\]](#page-150-1) [\[SWS\\_CORE\\_01972\]](#page-150-2) [\[SWS\\_CORE\\_01973\]](#page-150-3) [\[SWS\\_CORE\\_01974\]](#page-151-0) [\[SWS\\_CORE\\_01975\]](#page-151-1) [\[SWS\\_CORE\\_01976\]](#page-151-2) [\[SWS\\_CORE\\_01977\]](#page-152-0) [\[SWS\\_CORE\\_01978\]](#page-152-1) [\[SWS\\_CORE\\_01979\]](#page-152-2) [\[SWS\\_CORE\\_01980\]](#page-154-0) [\[SWS\\_CORE\\_01981\]](#page-155-1) [\[SWS\\_CORE\\_01990\]](#page-152-3) [\[SWS\\_CORE\\_01991\]](#page-153-0) [\[SWS\\_CORE\\_01992\]](#page-153-1) [\[SWS\\_CORE\\_01993\]](#page-154-1) [\[SWS\\_CORE\\_01994\]](#page-154-2)

4

5

197 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_04113\]](#page-178-2) [\[SWS\\_CORE\\_04120\]](#page-179-0) [\[SWS\\_CORE\\_04121\]](#page-179-1) [\[SWS\\_CORE\\_04130\]](#page-179-2) [\[SWS\\_CORE\\_04131\]](#page-180-0) [\[SWS\\_CORE\\_04132\]](#page-180-1) [\[SWS\\_CORE\\_04200\]](#page-174-3) [\[SWS\\_CORE\\_05200\]](#page-84-2) [\[SWS\\_CORE\\_05211\]](#page-84-3) [\[SWS\\_CORE\\_05212\]](#page-84-4) [\[SWS\\_CORE\\_05221\]](#page-85-1) [\[SWS\\_CORE\\_05231\]](#page-85-2) [\[SWS\\_CORE\\_05232\]](#page-85-3) [\[SWS\\_CORE\\_05241\]](#page-85-4) [\[SWS\\_CORE\\_05242\]](#page-86-0) [\[SWS\\_CORE\\_05243\]](#page-86-1) [\[SWS\\_CORE\\_05244\]](#page-86-2) [\[SWS\\_CORE\\_05280\]](#page-87-3) [\[SWS\\_CORE\\_05290\]](#page-87-4) [\[SWS\\_CORE\\_06221\]](#page-98-1) [\[SWS\\_CORE\\_06222\]](#page-98-2) [\[SWS\\_CORE\\_06223\]](#page-99-0) [\[SWS\\_CORE\\_06225\]](#page-99-1) [\[SWS\\_CORE\\_06226\]](#page-100-0) [\[SWS\\_CORE\\_06227\]](#page-100-1) [\[SWS\\_CORE\\_06228\]](#page-101-0) [\[SWS\\_CORE\\_06229\]](#page-101-1) [\[SWS\\_CORE\\_06230\]](#page-101-2) [\[SWS\\_CORE\\_06231\]](#page-102-0) [\[SWS\\_CORE\\_06232\]](#page-103-3) [\[SWS\\_CORE\\_06233\]](#page-99-2) [\[SWS\\_CORE\\_06234\]](#page-98-3) [\[SWS\\_CORE\\_06235\]](#page-99-3) [\[SWS\\_CORE\\_06236\]](#page-100-2) [\[SWS\\_CORE\\_06237\]](#page-102-1) [\[SWS\\_CORE\\_06340\]](#page-108-1) [\[SWS\\_CORE\\_06341\]](#page-108-2) [\[SWS\\_CORE\\_06342\]](#page-108-3) [\[SWS\\_CORE\\_06343\]](#page-109-0)

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-42-2) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-42-3) Size of type ara::core::Byte

[\[SWS\\_CORE\\_10102\]](#page-42-4) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-42-5) Creation of ara::core::Byte instances

5

198 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_06344\]](#page-110-0) [\[SWS\\_CORE\\_06345\]](#page-110-1) [\[SWS\\_CORE\\_06349\]](#page-109-1) [\[SWS\\_CORE\\_06350\]](#page-108-4) [\[SWS\\_CORE\\_06351\]](#page-109-2) [\[SWS\\_CORE\\_06352\]](#page-110-2) [\[SWS\\_CORE\\_06353\]](#page-110-3) [\[SWS\\_CORE\\_06354\]](#page-111-0) [\[SWS\\_CORE\\_06355\]](#page-111-1) [\[SWS\\_CORE\\_06356\]](#page-111-2) [\[SWS\\_CORE\\_06401\]](#page-155-2) [\[SWS\\_CORE\\_06411\]](#page-156-0) [\[SWS\\_CORE\\_06412\]](#page-156-1) [\[SWS\\_CORE\\_06413\]](#page-156-2) [\[SWS\\_CORE\\_06414\]](#page-156-3) [\[SWS\\_CORE\\_06431\]](#page-157-1) [\[SWS\\_CORE\\_06432\]](#page-157-2) [\[SWS\\_CORE\\_08001\]](#page-157-3) [\[SWS\\_CORE\\_08021\]](#page-157-4) [\[SWS\\_CORE\\_08022\]](#page-158-0) [\[SWS\\_CORE\\_08023\]](#page-158-1) [\[SWS\\_CORE\\_08024\]](#page-158-2) [\[SWS\\_CORE\\_08025\]](#page-159-2) [\[SWS\\_CORE\\_08029\]](#page-159-0) [\[SWS\\_CORE\\_08032\]](#page-159-1) [\[SWS\\_CORE\\_08041\]](#page-161-0) [\[SWS\\_CORE\\_08042\]](#page-160-0) [\[SWS\\_CORE\\_08043\]](#page-160-1) [\[SWS\\_CORE\\_08044\]](#page-160-2) [\[SWS\\_CORE\\_08045\]](#page-161-1) [\[SWS\\_CORE\\_08046\]](#page-161-2) [\[SWS\\_CORE\\_08081\]](#page-162-2) [\[SWS\\_CORE\\_08082\]](#page-162-3) [\[SWS\\_CORE\\_10001\]](#page-181-3) [\[SWS\\_CORE\\_10002\]](#page-181-4)

4

[\[SWS\\_CORE\\_10104\]](#page-42-6) Default-constructed ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-43-1) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-43-2) Implicit conversion from other types [\[SWS\\_CORE\\_10107\]](#page-43-3) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-43-4) Conversion to unsigned char

[\[SWS\\_CORE\\_10109\]](#page-43-5) Equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-43-6) Non-equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10200\]](#page-39-5) Valid InstanceSpecifier representations

[\[SWS\\_CORE\\_10202\]](#page-39-7) Construction of InstanceSpecifier objects

[\[SWS\\_CORE\\_10911\]](#page-32-7) ErrorDomain exception base type naming

[\[SWS\\_CORE\\_10932\]](#page-33-2) ErrorDomain subclass non-extensibility [\[SWS\\_CORE\\_10933\]](#page-33-3) ErrorDomain subclass Errc symbol

[\[SWS\\_CORE\\_10934\]](#page-33-4) ErrorDomain subclass Exception symbol

[\[SWS\\_CORE\\_10951\]](#page-33-6) ErrorDomain subclass shortname retrieval [\[SWS\\_CORE\\_10952\]](#page-33-7) ErrorDomain subclass unique identifier retrieval

[\[SWS\\_CORE\\_10982\]](#page-34-5) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10953\]](#page-34-2) Throwing ErrorCodes as exceptions [\[SWS\\_CORE\\_10980\]](#page-34-3) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-34-7) MakeErrorCode overload signature

[\[SWS\\_CORE\\_12403\]](#page-37-2) Logging of Explicit Operation Abortion

[\[SWS\\_CORE\\_10999\]](#page-31-2) Custom error domain scope [\[SWS\\_CORE\\_11800\]](#page-42-7) SteadyClock type requirements

[\[SWS\\_CORE\\_10950\]](#page-33-5) ErrorDomain subclass member function property

[\[SWS\\_CORE\\_10981\]](#page-34-4) ErrorDomain subclass accessor function naming

[\[SWS\\_CORE\\_10990\]](#page-34-6) MakeErrorCode overload for new error domains

**Table C.2: Changed Traceables in R21-11**

199 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_10201\]](#page-39-6) Validation of meta-model paths

[\[SWS\\_CORE\\_10300\]](#page-27-2) ErrorCode type properties [\[SWS\\_CORE\\_10400\]](#page-29-3) ErrorDomain type properties [\[SWS\\_CORE\\_10900\]](#page-32-2) Error condition enumeration type [\[SWS\\_CORE\\_10901\]](#page-32-3) Error condition enumeration naming [\[SWS\\_CORE\\_10910\]](#page-32-6) ErrorDomain exception base type

[\[SWS\\_CORE\\_10930\]](#page-33-0) ErrorDomain subclass type [\[SWS\\_CORE\\_10931\]](#page-33-1) ErrorDomain subclass naming

**Number Heading**

<span id="page-199-0"></span>**C.1.3 Deleted Traceables in R21-11**

**AUTOSAR R19-11.**

<span id="page-199-2"></span>**C.2.1 Added Traceables in R20-11**

[\[SWS\\_CORE\\_00011\]](#page-36-3) AUTOSAR error domain range [\[SWS\\_CORE\\_00016\]](#page-36-6) Vendor-defined error domain range

**Number Heading**

[\[SWS\\_CORE\\_00053\]](#page-181-2) [\[SWS\\_CORE\\_00337\]](#page-97-1) [\[SWS\\_CORE\\_00355\]](#page-107-1) [\[SWS\\_CORE\\_00356\]](#page-107-2) [\[SWS\\_CORE\\_00614\]](#page-55-2) [\[SWS\\_CORE\\_00764\]](#page-66-2) [\[SWS\\_CORE\\_00770\]](#page-64-3) [\[SWS\\_CORE\\_00771\]](#page-65-1) [\[SWS\\_CORE\\_00772\]](#page-65-2) [\[SWS\\_CORE\\_00773\]](#page-65-3) [\[SWS\\_CORE\\_00864\]](#page-77-2) [\[SWS\\_CORE\\_00868\]](#page-76-2) [\[SWS\\_CORE\\_00869\]](#page-76-3) [\[SWS\\_CORE\\_00870\]](#page-79-2) [\[SWS\\_CORE\\_01210\]](#page-112-3) [\[SWS\\_CORE\\_01211\]](#page-112-4) [\[SWS\\_CORE\\_01212\]](#page-112-5) [\[SWS\\_CORE\\_01213\]](#page-113-0) [\[SWS\\_CORE\\_01214\]](#page-113-1) [\[SWS\\_CORE\\_01215\]](#page-113-2) [\[SWS\\_CORE\\_01216\]](#page-113-3) [\[SWS\\_CORE\\_01217\]](#page-114-0) [\[SWS\\_CORE\\_01218\]](#page-114-1) [\[SWS\\_CORE\\_01219\]](#page-114-2) **Table C.3: Deleted Traceables in R21-11**

<span id="page-199-1"></span>**C.2 Specification Item History of this document compared to**

5

200 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[SWS\_CORE\_01913]

4

5

201 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_01220\]](#page-114-3) [\[SWS\\_CORE\\_01241\]](#page-115-0) [\[SWS\\_CORE\\_01242\]](#page-115-1) [\[SWS\\_CORE\\_01250\]](#page-115-2) [\[SWS\\_CORE\\_01251\]](#page-116-0) [\[SWS\\_CORE\\_01252\]](#page-116-1) [\[SWS\\_CORE\\_01253\]](#page-116-2) [\[SWS\\_CORE\\_01254\]](#page-116-3) [\[SWS\\_CORE\\_01255\]](#page-117-0) [\[SWS\\_CORE\\_01256\]](#page-117-1) [\[SWS\\_CORE\\_01257\]](#page-117-2) [\[SWS\\_CORE\\_01258\]](#page-118-0) [\[SWS\\_CORE\\_01259\]](#page-118-1) [\[SWS\\_CORE\\_01260\]](#page-118-2) [\[SWS\\_CORE\\_01261\]](#page-118-3) [\[SWS\\_CORE\\_01262\]](#page-119-0) [\[SWS\\_CORE\\_01263\]](#page-119-1) [\[SWS\\_CORE\\_01264\]](#page-119-2) [\[SWS\\_CORE\\_01265\]](#page-120-0) [\[SWS\\_CORE\\_01266\]](#page-120-1) [\[SWS\\_CORE\\_01267\]](#page-120-2) [\[SWS\\_CORE\\_01268\]](#page-120-3) [\[SWS\\_CORE\\_01269\]](#page-121-0) [\[SWS\\_CORE\\_01270\]](#page-121-1) [\[SWS\\_CORE\\_01271\]](#page-121-2) [\[SWS\\_CORE\\_01272\]](#page-122-1) [\[SWS\\_CORE\\_01280\]](#page-125-1) [\[SWS\\_CORE\\_01281\]](#page-125-2) [\[SWS\\_CORE\\_01282\]](#page-126-0) [\[SWS\\_CORE\\_01283\]](#page-126-1) [\[SWS\\_CORE\\_01284\]](#page-127-1) [\[SWS\\_CORE\\_01285\]](#page-125-3) [\[SWS\\_CORE\\_01290\]](#page-122-2) [\[SWS\\_CORE\\_01291\]](#page-122-3) [\[SWS\\_CORE\\_01292\]](#page-123-0) [\[SWS\\_CORE\\_01293\]](#page-123-1) [\[SWS\\_CORE\\_01294\]](#page-123-2) [\[SWS\\_CORE\\_01295\]](#page-124-0) [\[SWS\\_CORE\\_01980\]](#page-154-0)

4

**Number Heading**

[\[SWS\\_CORE\\_10300\]](#page-27-2) ErrorCode type properties [\[SWS\\_CORE\\_10400\]](#page-29-3) ErrorDomain type properties [\[SWS\\_CORE\\_10900\]](#page-32-2) Error condition enumeration type [\[SWS\\_CORE\\_10901\]](#page-32-3) Error condition enumeration naming [\[SWS\\_CORE\\_10902\]](#page-32-4) Error condition enumeration contents [\[SWS\\_CORE\\_10903\]](#page-32-5) Error condition enumeration numbers [\[SWS\\_CORE\\_10910\]](#page-32-6) ErrorDomain exception base type

[\[SWS\\_CORE\\_10930\]](#page-33-0) ErrorDomain subclass type [\[SWS\\_CORE\\_10931\]](#page-33-1) ErrorDomain subclass naming

[\[SWS\\_CORE\\_10911\]](#page-32-7) ErrorDomain exception base type naming [\[SWS\\_CORE\\_10912\]](#page-32-8) ErrorDomain exception type hierarchy

[\[SWS\\_CORE\\_10932\]](#page-33-2) ErrorDomain subclass non-extensibility [\[SWS\\_CORE\\_10933\]](#page-33-3) ErrorDomain subclass Errc symbol

[\[SWS\\_CORE\\_10934\]](#page-33-4) ErrorDomain subclass Exception symbol

[\[SWS\\_CORE\\_10951\]](#page-33-6) ErrorDomain subclass shortname retrieval [\[SWS\\_CORE\\_10952\]](#page-33-7) ErrorDomain subclass unique identifier retrieval

[\[SWS\\_CORE\\_10953\]](#page-34-2) Throwing ErrorCodes as exceptions [\[SWS\\_CORE\\_10980\]](#page-34-3) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10950\]](#page-33-5) ErrorDomain subclass member function property

[\[SWS\\_CORE\\_10981\]](#page-34-4) ErrorDomain subclass accessor function naming

5

202 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_01981\]](#page-155-1) [\[SWS\\_CORE\\_04023\]](#page-176-2) [\[SWS\\_CORE\\_04033\]](#page-177-2) [\[SWS\\_CORE\\_06237\]](#page-102-1) [\[SWS\\_CORE\\_06355\]](#page-111-1) [\[SWS\\_CORE\\_06356\]](#page-111-2) [\[SWS\\_CORE\\_06401\]](#page-155-2) [\[SWS\\_CORE\\_06411\]](#page-156-0) [\[SWS\\_CORE\\_06412\]](#page-156-1) [\[SWS\\_CORE\\_06413\]](#page-156-2) [\[SWS\\_CORE\\_06414\]](#page-156-3) [\[SWS\\_CORE\\_06431\]](#page-157-1) [\[SWS\\_CORE\\_06432\]](#page-157-2) [\[SWS\\_CORE\\_08022\]](#page-158-0) [\[SWS\\_CORE\\_08023\]](#page-158-1) [\[SWS\\_CORE\\_08024\]](#page-158-2) [\[SWS\\_CORE\\_08025\]](#page-159-2) [\[SWS\\_CORE\\_08081\]](#page-162-2) [\[SWS\\_CORE\\_08082\]](#page-162-3)

4

**Table C.4: Added Traceables in R20-11**

5

203 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_10982\]](#page-34-5) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-34-7) MakeErrorCode overload signature

[\[SWS\\_CORE\\_10999\]](#page-31-2) Custom error domain scope

[\[SWS\\_CORE\\_11800\]](#page-42-7) SteadyClock type requirements

[\[SWS\\_CORE\\_12402\]](#page-37-1) "Noreturn" property for Abort

[\[SWS\\_CORE\\_12403\]](#page-37-2) Logging of Explicit Operation Abortion

[\[SWS\\_CORE\\_12406\]](#page-38-2) Final action with a returning AbortHandler [\[SWS\\_CORE\\_12407\]](#page-37-4) Thread-safety of Explicit Operation Abortion

[\[SWS\\_CORE\\_90002\]](#page-22-3) Prevent multiple inclusion of header file

[\[SWS\\_CORE\\_12405\]](#page-38-1) Final action without AbortHandler

[\[SWS\\_CORE\\_11200\]](#page-40-4) Array base behavior

[\[SWS\\_CORE\\_11801\]](#page-42-8) Epoch of SteadyClock

[\[SWS\\_CORE\\_12404\]](#page-37-3) AbortHandler invocation

[\[SWS\\_CORE\\_90001\]](#page-22-2) Include folder structure

<span id="page-202-0"></span>**C.2.2 Changed Traceables in R20-11**

[\[SWS\\_CORE\\_00010\]](#page-36-2) Error domain identifier

**Number Heading**

[\[SWS\\_CORE\\_90003\]](#page-23-1)

[\[SWS\\_CORE\\_00050\]](#page-182-1) [\[SWS\\_CORE\\_00051\]](#page-182-2) [\[SWS\\_CORE\\_00052\]](#page-182-0) [\[SWS\\_CORE\\_00110\]](#page-46-3) [\[SWS\\_CORE\\_00121\]](#page-46-4) [\[SWS\\_CORE\\_00122\]](#page-46-5) [\[SWS\\_CORE\\_00123\]](#page-47-0) [\[SWS\\_CORE\\_00131\]](#page-47-1) [\[SWS\\_CORE\\_00132\]](#page-47-2) [\[SWS\\_CORE\\_00133\]](#page-48-0) [\[SWS\\_CORE\\_00134\]](#page-48-1) [\[SWS\\_CORE\\_00135\]](#page-47-3) [\[SWS\\_CORE\\_00136\]](#page-48-2) [\[SWS\\_CORE\\_00137\]](#page-49-0) [\[SWS\\_CORE\\_00138\]](#page-49-1)

[\[SWS\\_CORE\\_10990\]](#page-34-6) MakeErrorCode overload for new error domains

4

5

204 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00151\]](#page-49-2) [\[SWS\\_CORE\\_00152\]](#page-49-3) [\[SWS\\_CORE\\_00153\]](#page-50-0) [\[SWS\\_CORE\\_00154\]](#page-50-1) [\[SWS\\_CORE\\_00321\]](#page-92-3) [\[SWS\\_CORE\\_00322\]](#page-93-0) [\[SWS\\_CORE\\_00323\]](#page-93-1) [\[SWS\\_CORE\\_00325\]](#page-94-0) [\[SWS\\_CORE\\_00326\]](#page-94-1) [\[SWS\\_CORE\\_00327\]](#page-95-0) [\[SWS\\_CORE\\_00328\]](#page-95-1) [\[SWS\\_CORE\\_00329\]](#page-96-0) [\[SWS\\_CORE\\_00330\]](#page-96-1) [\[SWS\\_CORE\\_00331\]](#page-96-2) [\[SWS\\_CORE\\_00332\]](#page-97-0) [\[SWS\\_CORE\\_00333\]](#page-94-2) [\[SWS\\_CORE\\_00334\]](#page-93-2) [\[SWS\\_CORE\\_00335\]](#page-94-3) [\[SWS\\_CORE\\_00336\]](#page-95-2) [\[SWS\\_CORE\\_00340\]](#page-103-1) [\[SWS\\_CORE\\_00341\]](#page-103-2) [\[SWS\\_CORE\\_00342\]](#page-104-0) [\[SWS\\_CORE\\_00343\]](#page-105-0) [\[SWS\\_CORE\\_00344\]](#page-105-1) [\[SWS\\_CORE\\_00345\]](#page-106-0) [\[SWS\\_CORE\\_00346\]](#page-106-1) [\[SWS\\_CORE\\_00349\]](#page-104-1) [\[SWS\\_CORE\\_00350\]](#page-104-2) [\[SWS\\_CORE\\_00351\]](#page-105-2) [\[SWS\\_CORE\\_00352\]](#page-105-3) [\[SWS\\_CORE\\_00353\]](#page-106-2) [\[SWS\\_CORE\\_00354\]](#page-107-0) [\[SWS\\_CORE\\_00361\]](#page-92-4) [\[SWS\\_CORE\\_00400\]](#page-88-2) [\[SWS\\_CORE\\_00411\]](#page-88-3) [\[SWS\\_CORE\\_00412\]](#page-89-1) [\[SWS\\_CORE\\_00421\]](#page-89-2) [\[SWS\\_CORE\\_00431\]](#page-89-3) [\[SWS\\_CORE\\_00432\]](#page-90-0)

4

5

205 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00441\]](#page-90-1) [\[SWS\\_CORE\\_00442\]](#page-90-2) [\[SWS\\_CORE\\_00443\]](#page-90-3) [\[SWS\\_CORE\\_00444\]](#page-91-1) [\[SWS\\_CORE\\_00480\]](#page-91-2) [\[SWS\\_CORE\\_00490\]](#page-92-5) [\[SWS\\_CORE\\_00501\]](#page-51-1) [\[SWS\\_CORE\\_00512\]](#page-51-2) [\[SWS\\_CORE\\_00513\]](#page-51-3) [\[SWS\\_CORE\\_00514\]](#page-52-0) [\[SWS\\_CORE\\_00515\]](#page-52-1) [\[SWS\\_CORE\\_00516\]](#page-52-2) [\[SWS\\_CORE\\_00518\]](#page-53-1) [\[SWS\\_CORE\\_00519\]](#page-53-2) [\[SWS\\_CORE\\_00571\]](#page-53-3) [\[SWS\\_CORE\\_00572\]](#page-54-1) [\[SWS\\_CORE\\_00601\]](#page-54-2) [\[SWS\\_CORE\\_00611\]](#page-54-3) [\[SWS\\_CORE\\_00612\]](#page-55-0) [\[SWS\\_CORE\\_00613\]](#page-55-1) [\[SWS\\_CORE\\_00701\]](#page-56-1) [\[SWS\\_CORE\\_00711\]](#page-56-2) [\[SWS\\_CORE\\_00712\]](#page-56-3) [\[SWS\\_CORE\\_00721\]](#page-56-4) [\[SWS\\_CORE\\_00722\]](#page-57-0) [\[SWS\\_CORE\\_00723\]](#page-57-1) [\[SWS\\_CORE\\_00724\]](#page-57-2) [\[SWS\\_CORE\\_00725\]](#page-57-3) [\[SWS\\_CORE\\_00726\]](#page-58-0) [\[SWS\\_CORE\\_00727\]](#page-58-1) [\[SWS\\_CORE\\_00731\]](#page-58-2) [\[SWS\\_CORE\\_00732\]](#page-59-0) [\[SWS\\_CORE\\_00733\]](#page-59-1) [\[SWS\\_CORE\\_00734\]](#page-59-2) [\[SWS\\_CORE\\_00735\]](#page-60-0) [\[SWS\\_CORE\\_00736\]](#page-60-1) [\[SWS\\_CORE\\_00741\]](#page-60-2) [\[SWS\\_CORE\\_00742\]](#page-60-3) [\[SWS\\_CORE\\_00743\]](#page-61-0)

4

5

206 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00744\]](#page-61-1) [\[SWS\\_CORE\\_00745\]](#page-61-2) [\[SWS\\_CORE\\_00751\]](#page-62-0) [\[SWS\\_CORE\\_00752\]](#page-62-1) [\[SWS\\_CORE\\_00753\]](#page-62-2) [\[SWS\\_CORE\\_00754\]](#page-63-0) [\[SWS\\_CORE\\_00755\]](#page-63-1) [\[SWS\\_CORE\\_00756\]](#page-64-0) [\[SWS\\_CORE\\_00757\]](#page-64-1) [\[SWS\\_CORE\\_00758\]](#page-64-2) [\[SWS\\_CORE\\_00759\]](#page-63-2) [\[SWS\\_CORE\\_00761\]](#page-65-0) [\[SWS\\_CORE\\_00762\]](#page-66-0) [\[SWS\\_CORE\\_00763\]](#page-66-1) [\[SWS\\_CORE\\_00765\]](#page-67-0) [\[SWS\\_CORE\\_00766\]](#page-67-1) [\[SWS\\_CORE\\_00767\]](#page-68-0) [\[SWS\\_CORE\\_00768\]](#page-68-1) [\[SWS\\_CORE\\_00769\]](#page-67-2) [\[SWS\\_CORE\\_00780\]](#page-79-1) [\[SWS\\_CORE\\_00781\]](#page-80-0) [\[SWS\\_CORE\\_00782\]](#page-80-1) [\[SWS\\_CORE\\_00783\]](#page-80-2) [\[SWS\\_CORE\\_00784\]](#page-81-0) [\[SWS\\_CORE\\_00785\]](#page-81-1) [\[SWS\\_CORE\\_00786\]](#page-82-0) [\[SWS\\_CORE\\_00787\]](#page-82-1) [\[SWS\\_CORE\\_00788\]](#page-82-2) [\[SWS\\_CORE\\_00789\]](#page-83-1) [\[SWS\\_CORE\\_00796\]](#page-83-2) [\[SWS\\_CORE\\_00801\]](#page-69-1) [\[SWS\\_CORE\\_00811\]](#page-69-2) [\[SWS\\_CORE\\_00812\]](#page-70-0) [\[SWS\\_CORE\\_00821\]](#page-70-1) [\[SWS\\_CORE\\_00823\]](#page-70-2) [\[SWS\\_CORE\\_00824\]](#page-70-3) [\[SWS\\_CORE\\_00825\]](#page-71-0) [\[SWS\\_CORE\\_00826\]](#page-71-1) [\[SWS\\_CORE\\_00827\]](#page-71-2)

4

5

207 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_01390\]](#page-128-0) Global operator== for Vector [\[SWS\\_CORE\\_01391\]](#page-128-1) Global operator!= for Vector [\[SWS\\_CORE\\_01392\]](#page-128-2) Global operator< for Vector [\[SWS\\_CORE\\_01393\]](#page-128-3) Global operator<= for Vector [\[SWS\\_CORE\\_01394\]](#page-128-4) Global operator> for Vector [\[SWS\\_CORE\\_01395\]](#page-128-5) Global operator>= for Vector

[\[SWS\\_CORE\\_00831\]](#page-72-0) [\[SWS\\_CORE\\_00834\]](#page-72-1) [\[SWS\\_CORE\\_00835\]](#page-72-2) [\[SWS\\_CORE\\_00836\]](#page-72-3) [\[SWS\\_CORE\\_00841\]](#page-73-0) [\[SWS\\_CORE\\_00842\]](#page-73-1) [\[SWS\\_CORE\\_00843\]](#page-73-2) [\[SWS\\_CORE\\_00844\]](#page-74-0) [\[SWS\\_CORE\\_00845\]](#page-74-1) [\[SWS\\_CORE\\_00851\]](#page-74-2) [\[SWS\\_CORE\\_00852\]](#page-75-0) [\[SWS\\_CORE\\_00853\]](#page-75-1) [\[SWS\\_CORE\\_00855\]](#page-75-2) [\[SWS\\_CORE\\_00857\]](#page-76-0) [\[SWS\\_CORE\\_00858\]](#page-76-1) [\[SWS\\_CORE\\_00861\]](#page-77-0) [\[SWS\\_CORE\\_00863\]](#page-77-1) [\[SWS\\_CORE\\_00865\]](#page-78-0) [\[SWS\\_CORE\\_00866\]](#page-78-1) [\[SWS\\_CORE\\_00867\]](#page-78-2) [\[SWS\\_CORE\\_01201\]](#page-112-2) [\[SWS\\_CORE\\_01296\]](#page-124-1)

[\[SWS\\_CORE\\_01900\]](#page-137-0) [\[SWS\\_CORE\\_01901\]](#page-136-1) [\[SWS\\_CORE\\_01911\]](#page-137-1) [\[SWS\\_CORE\\_01912\]](#page-137-2) [SWS\_CORE\_01913] [\[SWS\\_CORE\\_01914\]](#page-138-0) [\[SWS\\_CORE\\_01915\]](#page-138-1) [\[SWS\\_CORE\\_01916\]](#page-139-0) [\[SWS\\_CORE\\_01917\]](#page-139-1) [\[SWS\\_CORE\\_01918\]](#page-140-0) [\[SWS\\_CORE\\_01919\]](#page-140-1)

4

5

208 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_01920\]](#page-140-2) [\[SWS\\_CORE\\_01921\]](#page-138-2) [\[SWS\\_CORE\\_01931\]](#page-140-3) [\[SWS\\_CORE\\_01941\]](#page-141-0) [\[SWS\\_CORE\\_01942\]](#page-141-1) [\[SWS\\_CORE\\_01943\]](#page-141-2) [\[SWS\\_CORE\\_01944\]](#page-142-0) [\[SWS\\_CORE\\_01945\]](#page-143-0) [\[SWS\\_CORE\\_01946\]](#page-143-1) [\[SWS\\_CORE\\_01947\]](#page-144-0) [\[SWS\\_CORE\\_01948\]](#page-144-1) [\[SWS\\_CORE\\_01949\]](#page-144-2) [\[SWS\\_CORE\\_01950\]](#page-145-0) [\[SWS\\_CORE\\_01951\]](#page-145-1) [\[SWS\\_CORE\\_01952\]](#page-145-2) [\[SWS\\_CORE\\_01961\]](#page-146-0) [\[SWS\\_CORE\\_01962\]](#page-146-1) [\[SWS\\_CORE\\_01963\]](#page-146-2) [\[SWS\\_CORE\\_01964\]](#page-147-0) [\[SWS\\_CORE\\_01965\]](#page-147-1) [\[SWS\\_CORE\\_01966\]](#page-148-0) [\[SWS\\_CORE\\_01967\]](#page-148-1) [\[SWS\\_CORE\\_01968\]](#page-148-2) [\[SWS\\_CORE\\_01969\]](#page-149-1) [\[SWS\\_CORE\\_01970\]](#page-149-2) [\[SWS\\_CORE\\_01971\]](#page-150-1) [\[SWS\\_CORE\\_01972\]](#page-150-2) [\[SWS\\_CORE\\_01973\]](#page-150-3) [\[SWS\\_CORE\\_01974\]](#page-151-0) [\[SWS\\_CORE\\_01975\]](#page-151-1) [\[SWS\\_CORE\\_01976\]](#page-151-2) [\[SWS\\_CORE\\_01977\]](#page-152-0) [\[SWS\\_CORE\\_01978\]](#page-152-1) [\[SWS\\_CORE\\_01979\]](#page-152-2) [\[SWS\\_CORE\\_01990\]](#page-152-3) [\[SWS\\_CORE\\_01991\]](#page-153-0) [\[SWS\\_CORE\\_01992\]](#page-153-1) [\[SWS\\_CORE\\_01993\]](#page-154-1) [\[SWS\\_CORE\\_01994\]](#page-154-2)

4

[\[SWS\\_CORE\\_03323\]](#page-136-3) Comparison of subsequence with a subsequence of a StringView

5

209 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_04011\]](#page-175-2) [\[SWS\\_CORE\\_04012\]](#page-175-3) [\[SWS\\_CORE\\_04013\]](#page-175-4) [\[SWS\\_CORE\\_04021\]](#page-175-5) [\[SWS\\_CORE\\_04022\]](#page-176-1) [\[SWS\\_CORE\\_04031\]](#page-176-3) [\[SWS\\_CORE\\_04032\]](#page-177-1) [\[SWS\\_CORE\\_04110\]](#page-177-3) [\[SWS\\_CORE\\_04111\]](#page-178-0) [\[SWS\\_CORE\\_04112\]](#page-178-1) [\[SWS\\_CORE\\_04113\]](#page-178-2) [\[SWS\\_CORE\\_04120\]](#page-179-0) [\[SWS\\_CORE\\_04121\]](#page-179-1) [\[SWS\\_CORE\\_04130\]](#page-179-2) [\[SWS\\_CORE\\_04131\]](#page-180-0) [\[SWS\\_CORE\\_04132\]](#page-180-1) [\[SWS\\_CORE\\_04200\]](#page-174-3) [\[SWS\\_CORE\\_05200\]](#page-84-2) [\[SWS\\_CORE\\_05211\]](#page-84-3) [\[SWS\\_CORE\\_05212\]](#page-84-4) [\[SWS\\_CORE\\_05221\]](#page-85-1) [\[SWS\\_CORE\\_05231\]](#page-85-2) [\[SWS\\_CORE\\_05232\]](#page-85-3) [\[SWS\\_CORE\\_05241\]](#page-85-4) [\[SWS\\_CORE\\_05242\]](#page-86-0) [\[SWS\\_CORE\\_05243\]](#page-86-1) [\[SWS\\_CORE\\_05244\]](#page-86-2) [\[SWS\\_CORE\\_05280\]](#page-87-3) [\[SWS\\_CORE\\_05290\]](#page-87-4) [\[SWS\\_CORE\\_06221\]](#page-98-1) [\[SWS\\_CORE\\_06222\]](#page-98-2) [\[SWS\\_CORE\\_06223\]](#page-99-0) [\[SWS\\_CORE\\_06225\]](#page-99-1)

[\[SWS\\_CORE\\_03303\]](#page-132-3) Constructor from implicit StringView [\[SWS\\_CORE\\_03306\]](#page-133-0) Assignment from implicit StringView [\[SWS\\_CORE\\_03309\]](#page-133-3) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-134-1) Replacement with implicit StringView

[\[SWS\\_CORE\\_03311\]](#page-133-5) Insertion of implicit StringView

4

**Number Heading**

[\[SWS\\_CORE\\_10109\]](#page-43-5) Equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-43-6) Non-equality comparison for ara::core::Byte

**Table C.5: Changed Traceables in R20-11**

210 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_06226\]](#page-100-0) [\[SWS\\_CORE\\_06227\]](#page-100-1) [\[SWS\\_CORE\\_06228\]](#page-101-0) [\[SWS\\_CORE\\_06229\]](#page-101-1) [\[SWS\\_CORE\\_06230\]](#page-101-2) [\[SWS\\_CORE\\_06231\]](#page-102-0) [\[SWS\\_CORE\\_06232\]](#page-103-3) [\[SWS\\_CORE\\_06233\]](#page-99-2) [\[SWS\\_CORE\\_06234\]](#page-98-3) [\[SWS\\_CORE\\_06235\]](#page-99-3) [\[SWS\\_CORE\\_06236\]](#page-100-2) [\[SWS\\_CORE\\_06340\]](#page-108-1) [\[SWS\\_CORE\\_06341\]](#page-108-2) [\[SWS\\_CORE\\_06342\]](#page-108-3) [\[SWS\\_CORE\\_06343\]](#page-109-0) [\[SWS\\_CORE\\_06344\]](#page-110-0) [\[SWS\\_CORE\\_06345\]](#page-110-1) [\[SWS\\_CORE\\_06349\]](#page-109-1) [\[SWS\\_CORE\\_06350\]](#page-108-4) [\[SWS\\_CORE\\_06351\]](#page-109-2) [\[SWS\\_CORE\\_06352\]](#page-110-2) [\[SWS\\_CORE\\_06353\]](#page-110-3) [\[SWS\\_CORE\\_06354\]](#page-111-0) [\[SWS\\_CORE\\_08001\]](#page-157-3) [\[SWS\\_CORE\\_08021\]](#page-157-4) [\[SWS\\_CORE\\_08029\]](#page-159-0) [\[SWS\\_CORE\\_08032\]](#page-159-1) [\[SWS\\_CORE\\_08041\]](#page-161-0) [\[SWS\\_CORE\\_08042\]](#page-160-0) [\[SWS\\_CORE\\_08043\]](#page-160-1) [\[SWS\\_CORE\\_08044\]](#page-160-2) [\[SWS\\_CORE\\_08045\]](#page-161-1) [\[SWS\\_CORE\\_08046\]](#page-161-2) [\[SWS\\_CORE\\_10001\]](#page-181-3) [\[SWS\\_CORE\\_10002\]](#page-181-4)

<span id="page-210-0"></span>**C.2.3 Deleted Traceables in R20-11**

**AUTOSAR R19-03.**

<span id="page-210-2"></span>**C.3.1 Added Traceables in R19-11**

[\[SWS\\_CORE\\_00003\]](#page-26-3) Handling of Violations [\[SWS\\_CORE\\_00004\]](#page-26-4) Handling of Corruptions

[\[SWS\\_CORE\\_00014\]](#page-36-5) The Core error domain

[\[SWS\\_CORE\\_00005\]](#page-26-5) Handling of failed default allocations

**Number Heading**

[\[SWS\\_CORE\\_00050\]](#page-182-1) [\[SWS\\_CORE\\_00051\]](#page-182-2) [\[SWS\\_CORE\\_00052\]](#page-182-0) [\[SWS\\_CORE\\_00131\]](#page-47-1) [\[SWS\\_CORE\\_00132\]](#page-47-2) [\[SWS\\_CORE\\_00133\]](#page-48-0) [\[SWS\\_CORE\\_00134\]](#page-48-1) [\[SWS\\_CORE\\_00135\]](#page-47-3) [\[SWS\\_CORE\\_00136\]](#page-48-2) [\[SWS\\_CORE\\_00137\]](#page-49-0) [\[SWS\\_CORE\\_00138\]](#page-49-1) [\[SWS\\_CORE\\_00151\]](#page-49-2) [\[SWS\\_CORE\\_00152\]](#page-49-3) [\[SWS\\_CORE\\_00153\]](#page-50-0) [\[SWS\\_CORE\\_00154\]](#page-50-1) [\[SWS\\_CORE\\_00322\]](#page-93-0) [\[SWS\\_CORE\\_00323\]](#page-93-1) [\[SWS\\_CORE\\_00325\]](#page-94-0) [\[SWS\\_CORE\\_00326\]](#page-94-1) [\[SWS\\_CORE\\_00327\]](#page-95-0) [\[SWS\\_CORE\\_00328\]](#page-95-1) [\[SWS\\_CORE\\_00329\]](#page-96-0) [\[SWS\\_CORE\\_00330\]](#page-96-1) [\[SWS\\_CORE\\_00331\]](#page-96-2) [\[SWS\\_CORE\\_00332\]](#page-97-0)

<span id="page-210-1"></span>**C.3 Specification Item History of this document compared to**

5

211 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

none

4

5

212 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00333\]](#page-94-2) [\[SWS\\_CORE\\_00334\]](#page-93-2) [\[SWS\\_CORE\\_00335\]](#page-94-3) [\[SWS\\_CORE\\_00336\]](#page-95-2) [\[SWS\\_CORE\\_00341\]](#page-103-2) [\[SWS\\_CORE\\_00342\]](#page-104-0) [\[SWS\\_CORE\\_00343\]](#page-105-0) [\[SWS\\_CORE\\_00344\]](#page-105-1) [\[SWS\\_CORE\\_00345\]](#page-106-0) [\[SWS\\_CORE\\_00346\]](#page-106-1) [\[SWS\\_CORE\\_00349\]](#page-104-1) [\[SWS\\_CORE\\_00350\]](#page-104-2) [\[SWS\\_CORE\\_00351\]](#page-105-2) [\[SWS\\_CORE\\_00352\]](#page-105-3) [\[SWS\\_CORE\\_00353\]](#page-106-2) [\[SWS\\_CORE\\_00354\]](#page-107-0) [\[SWS\\_CORE\\_00412\]](#page-89-1) [\[SWS\\_CORE\\_00441\]](#page-90-1) [\[SWS\\_CORE\\_00442\]](#page-90-2) [\[SWS\\_CORE\\_00443\]](#page-90-3) [\[SWS\\_CORE\\_00444\]](#page-91-1) [\[SWS\\_CORE\\_00480\]](#page-91-2) [\[SWS\\_CORE\\_00490\]](#page-92-5) [\[SWS\\_CORE\\_00512\]](#page-51-2) [\[SWS\\_CORE\\_00513\]](#page-51-3) [\[SWS\\_CORE\\_00514\]](#page-52-0) [\[SWS\\_CORE\\_00515\]](#page-52-1) [\[SWS\\_CORE\\_00516\]](#page-52-2) [\[SWS\\_CORE\\_00518\]](#page-53-1) [\[SWS\\_CORE\\_00519\]](#page-53-2) [\[SWS\\_CORE\\_00571\]](#page-53-3) [\[SWS\\_CORE\\_00572\]](#page-54-1) [\[SWS\\_CORE\\_00611\]](#page-54-3) [\[SWS\\_CORE\\_00612\]](#page-55-0) [\[SWS\\_CORE\\_00613\]](#page-55-1) [\[SWS\\_CORE\\_00721\]](#page-56-4) [\[SWS\\_CORE\\_00722\]](#page-57-0) [\[SWS\\_CORE\\_00723\]](#page-57-1) [\[SWS\\_CORE\\_00724\]](#page-57-2)

4

5

213 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00725\]](#page-57-3) [\[SWS\\_CORE\\_00726\]](#page-58-0) [\[SWS\\_CORE\\_00727\]](#page-58-1) [\[SWS\\_CORE\\_00731\]](#page-58-2) [\[SWS\\_CORE\\_00732\]](#page-59-0) [\[SWS\\_CORE\\_00733\]](#page-59-1) [\[SWS\\_CORE\\_00734\]](#page-59-2) [\[SWS\\_CORE\\_00735\]](#page-60-0) [\[SWS\\_CORE\\_00736\]](#page-60-1) [\[SWS\\_CORE\\_00741\]](#page-60-2) [\[SWS\\_CORE\\_00742\]](#page-60-3) [\[SWS\\_CORE\\_00743\]](#page-61-0) [\[SWS\\_CORE\\_00744\]](#page-61-1) [\[SWS\\_CORE\\_00745\]](#page-61-2) [\[SWS\\_CORE\\_00751\]](#page-62-0) [\[SWS\\_CORE\\_00752\]](#page-62-1) [\[SWS\\_CORE\\_00753\]](#page-62-2) [\[SWS\\_CORE\\_00754\]](#page-63-0) [\[SWS\\_CORE\\_00755\]](#page-63-1) [\[SWS\\_CORE\\_00756\]](#page-64-0) [\[SWS\\_CORE\\_00757\]](#page-64-1) [\[SWS\\_CORE\\_00758\]](#page-64-2) [\[SWS\\_CORE\\_00759\]](#page-63-2) [\[SWS\\_CORE\\_00761\]](#page-65-0) [\[SWS\\_CORE\\_00762\]](#page-66-0) [\[SWS\\_CORE\\_00763\]](#page-66-1) [\[SWS\\_CORE\\_00765\]](#page-67-0) [\[SWS\\_CORE\\_00766\]](#page-67-1) [\[SWS\\_CORE\\_00767\]](#page-68-0) [\[SWS\\_CORE\\_00768\]](#page-68-1) [\[SWS\\_CORE\\_00769\]](#page-67-2) [\[SWS\\_CORE\\_00780\]](#page-79-1) [\[SWS\\_CORE\\_00781\]](#page-80-0) [\[SWS\\_CORE\\_00782\]](#page-80-1) [\[SWS\\_CORE\\_00783\]](#page-80-2) [\[SWS\\_CORE\\_00784\]](#page-81-0) [\[SWS\\_CORE\\_00785\]](#page-81-1) [\[SWS\\_CORE\\_00786\]](#page-82-0) [\[SWS\\_CORE\\_00787\]](#page-82-1)

4

5

214 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_00788\]](#page-82-2) [\[SWS\\_CORE\\_00789\]](#page-83-1) [\[SWS\\_CORE\\_00796\]](#page-83-2) [\[SWS\\_CORE\\_00821\]](#page-70-1) [\[SWS\\_CORE\\_00823\]](#page-70-2) [\[SWS\\_CORE\\_00824\]](#page-70-3) [\[SWS\\_CORE\\_00825\]](#page-71-0) [\[SWS\\_CORE\\_00826\]](#page-71-1) [\[SWS\\_CORE\\_00827\]](#page-71-2) [\[SWS\\_CORE\\_00831\]](#page-72-0) [\[SWS\\_CORE\\_00834\]](#page-72-1) [\[SWS\\_CORE\\_00835\]](#page-72-2) [\[SWS\\_CORE\\_00836\]](#page-72-3) [\[SWS\\_CORE\\_00841\]](#page-73-0) [\[SWS\\_CORE\\_00842\]](#page-73-1) [\[SWS\\_CORE\\_00843\]](#page-73-2) [\[SWS\\_CORE\\_00844\]](#page-74-0) [\[SWS\\_CORE\\_00845\]](#page-74-1) [\[SWS\\_CORE\\_00851\]](#page-74-2) [\[SWS\\_CORE\\_00852\]](#page-75-0) [\[SWS\\_CORE\\_00853\]](#page-75-1) [\[SWS\\_CORE\\_00855\]](#page-75-2) [\[SWS\\_CORE\\_00857\]](#page-76-0) [\[SWS\\_CORE\\_00858\]](#page-76-1) [\[SWS\\_CORE\\_00861\]](#page-77-0) [\[SWS\\_CORE\\_00863\]](#page-77-1) [\[SWS\\_CORE\\_00865\]](#page-78-0) [\[SWS\\_CORE\\_00866\]](#page-78-1) [\[SWS\\_CORE\\_00867\]](#page-78-2) [\[SWS\\_CORE\\_01941\]](#page-141-0) [\[SWS\\_CORE\\_01942\]](#page-141-1) [\[SWS\\_CORE\\_01943\]](#page-141-2) [\[SWS\\_CORE\\_01944\]](#page-142-0) [\[SWS\\_CORE\\_01945\]](#page-143-0) [\[SWS\\_CORE\\_01946\]](#page-143-1) [\[SWS\\_CORE\\_01947\]](#page-144-0) [\[SWS\\_CORE\\_01948\]](#page-144-1) [\[SWS\\_CORE\\_01949\]](#page-144-2) [\[SWS\\_CORE\\_01950\]](#page-145-0)

4

5

215 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_03000\]](#page-131-4) BasicString type

[\[SWS\\_CORE\\_04012\]](#page-175-3) [\[SWS\\_CORE\\_04022\]](#page-176-1) [\[SWS\\_CORE\\_04032\]](#page-177-1) [\[SWS\\_CORE\\_04110\]](#page-177-3) [\[SWS\\_CORE\\_04111\]](#page-178-0) [\[SWS\\_CORE\\_04112\]](#page-178-1) [\[SWS\\_CORE\\_04113\]](#page-178-2) [\[SWS\\_CORE\\_04120\]](#page-179-0) [\[SWS\\_CORE\\_04121\]](#page-179-1) [\[SWS\\_CORE\\_04130\]](#page-179-2) [\[SWS\\_CORE\\_04131\]](#page-180-0) [\[SWS\\_CORE\\_04132\]](#page-180-1)

[\[SWS\\_CORE\\_01951\]](#page-145-1) [\[SWS\\_CORE\\_01952\]](#page-145-2) [\[SWS\\_CORE\\_01961\]](#page-146-0) [\[SWS\\_CORE\\_01962\]](#page-146-1) [\[SWS\\_CORE\\_01963\]](#page-146-2) [\[SWS\\_CORE\\_01964\]](#page-147-0) [\[SWS\\_CORE\\_01965\]](#page-147-1) [\[SWS\\_CORE\\_01966\]](#page-148-0) [\[SWS\\_CORE\\_01967\]](#page-148-1) [\[SWS\\_CORE\\_01968\]](#page-148-2) [\[SWS\\_CORE\\_01969\]](#page-149-1) [\[SWS\\_CORE\\_01970\]](#page-149-2) [\[SWS\\_CORE\\_01971\]](#page-150-1) [\[SWS\\_CORE\\_01972\]](#page-150-2) [\[SWS\\_CORE\\_01973\]](#page-150-3) [\[SWS\\_CORE\\_01974\]](#page-151-0) [\[SWS\\_CORE\\_01975\]](#page-151-1) [\[SWS\\_CORE\\_01976\]](#page-151-2) [\[SWS\\_CORE\\_01977\]](#page-152-0) [\[SWS\\_CORE\\_01978\]](#page-152-1) [\[SWS\\_CORE\\_01979\]](#page-152-2) [\[SWS\\_CORE\\_01990\]](#page-152-3) [\[SWS\\_CORE\\_01991\]](#page-153-0) [\[SWS\\_CORE\\_01992\]](#page-153-1) [\[SWS\\_CORE\\_01993\]](#page-154-1) [\[SWS\\_CORE\\_01994\]](#page-154-2)

4

5

216 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

**Number Heading**

[\[SWS\\_CORE\\_04200\]](#page-174-3) [\[SWS\\_CORE\\_05200\]](#page-84-2) [\[SWS\\_CORE\\_05211\]](#page-84-3) [\[SWS\\_CORE\\_05212\]](#page-84-4) [\[SWS\\_CORE\\_05221\]](#page-85-1) [\[SWS\\_CORE\\_05231\]](#page-85-2) [\[SWS\\_CORE\\_05232\]](#page-85-3) [\[SWS\\_CORE\\_05241\]](#page-85-4) [\[SWS\\_CORE\\_05242\]](#page-86-0) [\[SWS\\_CORE\\_05243\]](#page-86-1) [\[SWS\\_CORE\\_05244\]](#page-86-2) [\[SWS\\_CORE\\_05280\]](#page-87-3) [\[SWS\\_CORE\\_05290\]](#page-87-4) [\[SWS\\_CORE\\_06221\]](#page-98-1) [\[SWS\\_CORE\\_06222\]](#page-98-2) [\[SWS\\_CORE\\_06223\]](#page-99-0) [\[SWS\\_CORE\\_06225\]](#page-99-1) [\[SWS\\_CORE\\_06226\]](#page-100-0) [\[SWS\\_CORE\\_06227\]](#page-100-1) [\[SWS\\_CORE\\_06228\]](#page-101-0) [\[SWS\\_CORE\\_06229\]](#page-101-1) [\[SWS\\_CORE\\_06230\]](#page-101-2) [\[SWS\\_CORE\\_06231\]](#page-102-0) [\[SWS\\_CORE\\_06232\]](#page-103-3) [\[SWS\\_CORE\\_06233\]](#page-99-2) [\[SWS\\_CORE\\_06234\]](#page-98-3) [\[SWS\\_CORE\\_06235\]](#page-99-3) [\[SWS\\_CORE\\_06236\]](#page-100-2) [\[SWS\\_CORE\\_06340\]](#page-108-1) [\[SWS\\_CORE\\_06341\]](#page-108-2) [\[SWS\\_CORE\\_06342\]](#page-108-3) [\[SWS\\_CORE\\_06343\]](#page-109-0) [\[SWS\\_CORE\\_06344\]](#page-110-0) [\[SWS\\_CORE\\_06345\]](#page-110-1) [\[SWS\\_CORE\\_06349\]](#page-109-1) [\[SWS\\_CORE\\_06350\]](#page-108-4) [\[SWS\\_CORE\\_06351\]](#page-109-2) [\[SWS\\_CORE\\_06352\]](#page-110-2) [\[SWS\\_CORE\\_06353\]](#page-110-3)

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-42-2) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-42-3) Size of type ara::core::Byte

[\[SWS\\_CORE\\_10102\]](#page-42-4) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-42-5) Creation of ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-43-1) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-43-2) Implicit conversion from other types [\[SWS\\_CORE\\_10107\]](#page-43-3) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-43-4) Conversion to unsigned char

[\[SWS\\_CORE\\_10104\]](#page-42-6) Default-constructed ara::core::Byte instances

[\[SWS\\_CORE\\_10109\]](#page-43-5) Equality comparison for byte ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-43-6) Non-equality comparison for byte ara::core::Byte

[\[SWS\\_CORE\\_10200\]](#page-39-5) Valid InstanceSpecifier representations

[\[SWS\\_CORE\\_10202\]](#page-39-7) Construction of InstanceSpecifier objects

[\[SWS\\_CORE\\_00040\]](#page-40-3) Errors originating from C++ standard classes

[\[SWS\\_CORE\\_03296\]](#page-136-2) swap overload for BasicString [\[SWS\\_CORE\\_03301\]](#page-132-1) Implicit conversion to StringView

**Table C.6: Added Traceables in R19-11**

5

217 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_10201\]](#page-39-6) Validation of meta-model paths

<span id="page-216-0"></span>**C.3.2 Changed Traceables in R19-11**

[\[SWS\\_CORE\\_00002\]](#page-26-2) Handling of Errors

[\[SWS\\_CORE\\_03001\]](#page-132-0) String type

**Number Heading**

[\[SWS\\_CORE\\_06354\]](#page-111-0) [\[SWS\\_CORE\\_08021\]](#page-157-4) [\[SWS\\_CORE\\_08029\]](#page-159-0) [\[SWS\\_CORE\\_08032\]](#page-159-1) [\[SWS\\_CORE\\_08041\]](#page-161-0) [\[SWS\\_CORE\\_08042\]](#page-160-0) [\[SWS\\_CORE\\_08043\]](#page-160-1) [\[SWS\\_CORE\\_08044\]](#page-160-2) [\[SWS\\_CORE\\_08045\]](#page-161-1) [\[SWS\\_CORE\\_08046\]](#page-161-2) [\[SWS\\_CORE\\_10001\]](#page-181-3) [\[SWS\\_CORE\\_10002\]](#page-181-4)

4

**Number Heading**

[\[SWS\\_CORE\\_03302\]](#page-132-2) Constructor from StringView

[\[SWS\\_CORE\\_03304\]](#page-132-4) operator= from StringView [\[SWS\\_CORE\\_03305\]](#page-132-5) Assignment from StringView

[\[SWS\\_CORE\\_03307\]](#page-133-1) operator+ from StringView [\[SWS\\_CORE\\_03308\]](#page-133-2) Concatenation of StringView

[\[SWS\\_CORE\\_03310\]](#page-133-4) Insertion of StringView

[\[SWS\\_CORE\\_03303\]](#page-132-3) Constructor from implicit StringView

[\[SWS\\_CORE\\_03306\]](#page-133-0) Assignment from implicit StringView

[\[SWS\\_CORE\\_03309\]](#page-133-3) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-134-1) Replacement with implicit StringView

[\[SWS\\_CORE\\_03314\]](#page-134-2) Replacement of iterator range with StringView

[\[SWS\\_CORE\\_03317\]](#page-135-0) Forward-find of character set within a StringView [\[SWS\\_CORE\\_03318\]](#page-135-1) Reverse-find of character set within a StringView [\[SWS\\_CORE\\_03319\]](#page-135-2) Forward-find of character set not within a StringView [\[SWS\\_CORE\\_03320\]](#page-135-3) Reverse-find of character set not within a StringView

[\[SWS\\_CORE\\_03322\]](#page-135-5) Comparison of subsequence with a StringView

[\[SWS\\_CORE\\_03323\]](#page-136-3) Comparison of subsequence with a subsequence of a StringView

**Table C.7: Changed Traceables in R19-11**

**Table C.8: Deleted Traceables in R19-11**

218 of 218 Document ID 903: AUTOSAR\_SWS\_AdaptivePlatformCore

[\[SWS\\_CORE\\_03311\]](#page-133-5) Insertion of implicit StringView [\[SWS\\_CORE\\_03312\]](#page-134-0) Replacement with StringView

[\[SWS\\_CORE\\_03315\]](#page-134-3) Forward-find a StringView [\[SWS\\_CORE\\_03316\]](#page-134-4) Reverse-find a StringView

[\[SWS\\_CORE\\_03321\]](#page-135-4) Comparison with a StringView

<span id="page-217-0"></span>**C.3.3 Deleted Traceables in R19-11**

[SWS\_CORE\_00001] Handling of Fatal Errors [SWS\_CORE\_00012] The POSIX error domain

**Number Heading**