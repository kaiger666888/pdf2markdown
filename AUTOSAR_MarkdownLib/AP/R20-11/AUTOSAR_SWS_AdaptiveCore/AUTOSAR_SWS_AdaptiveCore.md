• Add specifications about "Explicit

• Add specification about reserved

• Add section about async signal

• Extend error domain scope with vendor-defined error domains • Add specifications about defining

• Various extensions and fixes to the

• Rename document into "Adaptive

Operation Abortion"

safety of ARA APIs

own error domains

• Incorporate contents of

C++ data types

SWS\_General

Core"

1 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

• Add specification of class

symbol prefixes

SteadyClock

**Document Title** Specification of the Adaptive Core

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 903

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

2 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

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

3 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-6-1) 7

[3 Related documentation](#page-6-2) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-8-3) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Requirements Specification](#page-20-0) 21

[8 API specification](#page-41-0) 42

4 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[8.1 C++ language binding](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 8.1.1 [ErrorDomain](#page-41-2) data type . . . . . . . . . . . . . . . . . . . . 42 8.1.2 [ErrorCode](#page-46-0) data type . . . . . . . . . . . . . . . . . . . . . . 47 8.1.2.1 ErrorCode [global operators](#page-48-0) . . . . . . . . . . . . . 49 8.1.3 [Exception](#page-49-0) data type . . . . . . . . . . . . . . . . . . . . . . 50 8.1.4 Result [data type](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 8.1.4.1 Result<void, E> [template specialization](#page-64-0) . . . . . 65 [8.1.4.2 Global function overloads](#page-75-0) . . . . . . . . . . . . . . . 76

[7.1 General requirements for all Functional Clusters](#page-20-1) . . . . . . . . . . . . . 21 [7.2 Functional Specification](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Error handling](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1.1 Types of unsuccessful operations](#page-22-2) . . . . . . . . . . . 23 [7.2.1.2 Traditional error handling in C and C++](#page-22-3) . . . . . . . . 23

[7.2.1.3 Handling of unsuccessful operations in the Adaptive](#page-23-0)

[7.2.1.4 Duality of ErrorCode and exceptions](#page-27-0) . . . . . . . . . 28 [7.2.1.5 Exception hierarchy](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [7.2.1.6 Creating new error domains](#page-28-0) . . . . . . . . . . . . . . 29 [7.2.1.7 AUTOSAR error domains](#page-32-0) . . . . . . . . . . . . . . . 33 [7.2.2 Async signal safety](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.2.3 Explicit Operation Abortion](#page-33-1) . . . . . . . . . . . . . . . . . . . 34 [7.2.3.1 AbortHandler](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [7.2.3.2 SIGABRT handler](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [7.2.4 Advanced data types](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [7.2.4.1 AUTOSAR types](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [7.2.4.2 Types derived from the base C++ standard](#page-36-2) . . . . . 37 [7.2.4.3 Types derived from newer C++ standards](#page-39-0) . . . . . . 40

[Platform](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24

[3.1 Input documents & related standards and norms](#page-6-3) . . . . . . . . . . . . 7

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

[8.1.5 Core Error Domain](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.1.5.1 CORE error codes](#page-80-0) . . . . . . . . . . . . . . . . . . . 81 8.1.5.2 [CoreException](#page-80-1) type . . . . . . . . . . . . . . . . . 81 8.1.5.3 [CoreErrorDomain](#page-81-0) type . . . . . . . . . . . . . . . 82 8.1.5.4 [GetCoreErrorDomain](#page-83-0) accessor function . . . . . 84 8.1.5.5 MakeErrorCode overload for [CoreErrorDomain](#page-83-1) . 84 8.1.6 Future and Promise [data types](#page-84-0) . . . . . . . . . . . . . . . 85 8.1.6.1 [future\\_errc](#page-84-1) enumeration . . . . . . . . . . . . . . 85 8.1.6.2 [FutureException](#page-85-0) type . . . . . . . . . . . . . . . 86 8.1.6.3 [FutureErrorDomain](#page-85-1) type . . . . . . . . . . . . . . 86 8.1.6.4 [FutureErrorDomain](#page-87-0) accessor function . . . . . . 88 8.1.6.5 MakeErrorCode overload for [FutureErrorDomain](#page-88-0) 89 8.1.6.6 [future\\_status](#page-88-1) enumeration . . . . . . . . . . . . 89 8.1.6.7 Future [data type](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 8.1.6.8 Promise [data type](#page-100-0) . . . . . . . . . . . . . . . . . . . 101 8.1.7 Array [data type](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . 110

[8.1.7.1 Class Array](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . 110 [8.1.7.2 Global functions](#page-119-0) . . . . . . . . . . . . . . . . . . . . 120 [8.1.7.3 Tuple interface](#page-122-0) . . . . . . . . . . . . . . . . . . . . . 123 8.1.8 Vector [data type](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . 126 8.1.9 Map [data type](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 127 8.1.10 [Optional](#page-127-0) data type . . . . . . . . . . . . . . . . . . . . . . . 128 8.1.11 [Variant](#page-128-0) data type . . . . . . . . . . . . . . . . . . . . . . . 129 8.1.12 [StringView](#page-129-0) data type . . . . . . . . . . . . . . . . . . . . . 130 [8.1.13 String data types](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . 130 8.1.14 Span [data type](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 135 8.1.15 [SteadyClock](#page-151-0) data type . . . . . . . . . . . . . . . . . . . . 152 8.1.16 [InstanceSpecifier](#page-153-0) data type . . . . . . . . . . . . . . . . 154 [8.1.17 Generic helpers](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . 160 [8.1.17.1 ara::core::Byte](#page-159-1) . . . . . . . . . . . . . . . . . . . . . 160 [8.1.17.2 In-place disambiguation tags](#page-159-2) . . . . . . . . . . . . . 160 [8.1.17.3 Non-member container access](#page-162-0) . . . . . . . . . . . . 163 [8.1.18 Initialization and Shutdown](#page-166-0) . . . . . . . . . . . . . . . . . . . 167 [8.1.19 Abnormal process termination](#page-167-0) . . . . . . . . . . . . . . . . . 168

[A Mentioned Manifest Elements](#page-169-0) 170

[B Interfaces to other Functional Clusters \(informative\)](#page-170-0) 171

[C History of Specification Items](#page-170-4) 171

5 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[R19-11.](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [C.1.1 Added Traceables in R20-11](#page-171-1) . . . . . . . . . . . . . . . . . . 172 [C.1.2 Changed Traceables in R20-11](#page-174-0) . . . . . . . . . . . . . . . . . 175

[C.1 Specification Item History of this document compared to AUTOSAR](#page-171-0)

[B.1 Overview](#page-170-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [B.2 Interface Tables](#page-170-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [B.2.1 Functional Cluster initialization](#page-170-3) . . . . . . . . . . . . . . . . . 171

[C.1.3 Deleted Traceables in R20-11](#page-182-0) . . . . . . . . . . . . . . . . . 183

[R19-03.](#page-182-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [C.2.1 Added Traceables in R19-11](#page-182-2) . . . . . . . . . . . . . . . . . . 183 [C.2.2 Changed Traceables in R19-11](#page-189-0) . . . . . . . . . . . . . . . . . 190 [C.2.3 Deleted Traceables in R19-11](#page-190-0) . . . . . . . . . . . . . . . . . 191

[C.2 Specification Item History of this document compared to AUTOSAR](#page-182-1)

6 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

This document defines basic requirements that apply to all Functional Clusters of the

To aid in this, it also defines functionality that applies to the entire framework, including a set of common data types used by multiple Functional Clusters as part of their public

The glossary below includes acronyms and abbreviations relevant to Adaptive Core

<span id="page-6-11"></span>Explicit Operation Abortion Immediate abortion of an API call, which is initiated by calling

UUID *Universally Unique Identifier*, a 128-bit number used to identify information in computer systems

<span id="page-6-7"></span>[4] ISO/IEC 14882:2014, Information technology – Programming languages – C++

<span id="page-6-8"></span>[5] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-6-10"></span>[7] Standard for Information Technology–Portable Operating System Interface

7 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2018/p0786r1.pdf>

of a [Violation](#page-22-4).

<span id="page-6-3"></span>**3.1 Input documents & related standards and norms**

[ara::core::Abort](#page-168-0), usually as a consequence of the detection

<span id="page-6-0"></span>**1 Introduction**

<span id="page-6-1"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-6-4) AUTOSAR glossary].

**Term Description**

<span id="page-6-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-6-6"></span>[3] Functional Cluster Shortnames

<span id="page-6-9"></span>[6] ValueOrError and ValueOrNone types

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<http://www.iso.org>

<http://www.iso.org>

<span id="page-6-5"></span>[2] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_TR\_FunctionalClusterShortnames

Adaptive Platform.

interfaces.

<span id="page-6-4"></span>[1] Glossary

<span id="page-7-0"></span>[8] Specification of Execution Management

<span id="page-7-1"></span>[9] Explanation of ara::com API

AUTOSAR\_EXP\_ARAComAPI

AUTOSAR\_SWS\_ExecutionManagement

<https://isocpp.org/files/papers/N3857.pdf>

<span id="page-7-2"></span>[10] N4659: Working Draft, Standard for ProgrammingLanguage C++

<span id="page-7-3"></span>[11] N4820: Working Draft, Standard for Programming Language C++

<span id="page-7-4"></span>[12] N3857: Improvements to std::future<T> and Related APIs

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<http://www.open-std.org/JTC1/SC22/WG21/docs/papers/2019/n4820.pdf>

8 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<span id="page-8-0"></span>**4 Constraints and assumptions**

should rather be given as specification items.

<span id="page-8-3"></span>**5 Dependencies to other modules**

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter [7.2](#page-22-0) (["Functional Specification"](#page-22-0)) describes some behavior informally that

This Functional Cluster only depends on [\[2\]](#page-6-5), in particular the C++11 standard library.

9 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<span id="page-8-1"></span>**4.1 Limitations**

this term.

"implementation-defined".

<span id="page-8-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

[\[SWS\\_CORE\\_90001\]](#page-20-2) [\[SWS\\_CORE\\_90002\]](#page-20-3) [\[SWS\\_CORE\\_90003\]](#page-21-0)

[\[SWS\\_CORE\\_00010\]](#page-33-2) [\[SWS\\_CORE\\_00011\]](#page-33-3) [\[SWS\\_CORE\\_00013\]](#page-33-4) [\[SWS\\_CORE\\_00014\]](#page-33-5) [\[SWS\\_CORE\\_00016\]](#page-33-6) [\[SWS\\_CORE\\_00040\]](#page-36-3) [\[SWS\\_CORE\\_00110\]](#page-41-3) [\[SWS\\_CORE\\_00121\]](#page-41-4) [\[SWS\\_CORE\\_00122\]](#page-41-5) [\[SWS\\_CORE\\_00123\]](#page-42-0) [\[SWS\\_CORE\\_00131\]](#page-42-1) [\[SWS\\_CORE\\_00132\]](#page-42-2) [\[SWS\\_CORE\\_00133\]](#page-43-0) [\[SWS\\_CORE\\_00134\]](#page-43-1) [\[SWS\\_CORE\\_00135\]](#page-42-3) [\[SWS\\_CORE\\_00136\]](#page-43-2) [\[SWS\\_CORE\\_00137\]](#page-44-0) [\[SWS\\_CORE\\_00138\]](#page-44-1) [\[SWS\\_CORE\\_00151\]](#page-44-2) [\[SWS\\_CORE\\_00152\]](#page-45-0) [\[SWS\\_CORE\\_00153\]](#page-45-1) [\[SWS\\_CORE\\_00154\]](#page-45-2) [\[SWS\\_CORE\\_00321\]](#page-89-1) [\[SWS\\_CORE\\_00322\]](#page-89-2)

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-2"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-9-4"></span><span id="page-9-3"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

environment.

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

shall represent a rich and modern programming

Platform shall support source code portability for AUTOSAR

<span id="page-9-5"></span><span id="page-9-1"></span>**[RS\_AP\_00116]** Header file name. [\[SWS\\_CORE\\_90001\]](#page-20-2) **[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_CORE\\_00052\]](#page-168-1) **[RS\_AP\_00128]** Error reporting. [\[SWS\\_CORE\\_00002\]](#page-23-1)

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

10 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_00323\]](#page-90-0) [\[SWS\\_CORE\\_00325\]](#page-90-1) [\[SWS\\_CORE\\_00326\]](#page-91-0) [\[SWS\\_CORE\\_00327\]](#page-91-1) [\[SWS\\_CORE\\_00328\]](#page-92-0) [\[SWS\\_CORE\\_00329\]](#page-92-1) [\[SWS\\_CORE\\_00330\]](#page-92-2) [\[SWS\\_CORE\\_00331\]](#page-93-0) [\[SWS\\_CORE\\_00332\]](#page-94-0) [\[SWS\\_CORE\\_00333\]](#page-90-2) [\[SWS\\_CORE\\_00334\]](#page-89-3) [\[SWS\\_CORE\\_00335\]](#page-90-3) [\[SWS\\_CORE\\_00336\]](#page-91-2) [\[SWS\\_CORE\\_00337\]](#page-93-1) [\[SWS\\_CORE\\_00340\]](#page-100-1) [\[SWS\\_CORE\\_00341\]](#page-100-2) [\[SWS\\_CORE\\_00342\]](#page-100-3) [\[SWS\\_CORE\\_00343\]](#page-101-0) [\[SWS\\_CORE\\_00344\]](#page-102-0) [\[SWS\\_CORE\\_00345\]](#page-103-0) [\[SWS\\_CORE\\_00346\]](#page-103-1) [\[SWS\\_CORE\\_00349\]](#page-101-1) [\[SWS\\_CORE\\_00350\]](#page-101-2) [\[SWS\\_CORE\\_00351\]](#page-102-1) [\[SWS\\_CORE\\_00352\]](#page-102-2) [\[SWS\\_CORE\\_00353\]](#page-103-2) [\[SWS\\_CORE\\_00354\]](#page-103-3) [\[SWS\\_CORE\\_00355\]](#page-104-0) [\[SWS\\_CORE\\_00356\]](#page-104-1) [\[SWS\\_CORE\\_00361\]](#page-88-2) [\[SWS\\_CORE\\_00400\]](#page-84-2) [\[SWS\\_CORE\\_00411\]](#page-85-2) [\[SWS\\_CORE\\_00412\]](#page-85-3) [\[SWS\\_CORE\\_00421\]](#page-85-4) [\[SWS\\_CORE\\_00431\]](#page-86-0) [\[SWS\\_CORE\\_00432\]](#page-86-1) [\[SWS\\_CORE\\_00441\]](#page-86-2) [\[SWS\\_CORE\\_00442\]](#page-87-1) [\[SWS\\_CORE\\_00443\]](#page-87-2) [\[SWS\\_CORE\\_00444\]](#page-87-3) [\[SWS\\_CORE\\_00480\]](#page-87-4) [\[SWS\\_CORE\\_00490\]](#page-88-3) [\[SWS\\_CORE\\_00501\]](#page-46-1) [\[SWS\\_CORE\\_00512\]](#page-46-2) [\[SWS\\_CORE\\_00513\]](#page-46-3) [\[SWS\\_CORE\\_00514\]](#page-47-0) [\[SWS\\_CORE\\_00515\]](#page-47-1) [\[SWS\\_CORE\\_00516\]](#page-47-2)

**Requirement Description Satisfied by**

11 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_00518\]](#page-48-1) [\[SWS\\_CORE\\_00519\]](#page-48-2) [\[SWS\\_CORE\\_00571\]](#page-48-3) [\[SWS\\_CORE\\_00572\]](#page-49-1) [\[SWS\\_CORE\\_00601\]](#page-49-2) [\[SWS\\_CORE\\_00611\]](#page-50-0) [\[SWS\\_CORE\\_00612\]](#page-50-1) [\[SWS\\_CORE\\_00613\]](#page-50-2) [\[SWS\\_CORE\\_00614\]](#page-51-1) [\[SWS\\_CORE\\_00701\]](#page-51-2) [\[SWS\\_CORE\\_00711\]](#page-51-3) [\[SWS\\_CORE\\_00712\]](#page-52-0) [\[SWS\\_CORE\\_00721\]](#page-52-1) [\[SWS\\_CORE\\_00722\]](#page-52-2) [\[SWS\\_CORE\\_00723\]](#page-52-3) [\[SWS\\_CORE\\_00724\]](#page-53-0) [\[SWS\\_CORE\\_00725\]](#page-53-1) [\[SWS\\_CORE\\_00726\]](#page-53-2) [\[SWS\\_CORE\\_00727\]](#page-54-0) [\[SWS\\_CORE\\_00731\]](#page-54-1) [\[SWS\\_CORE\\_00732\]](#page-54-2) [\[SWS\\_CORE\\_00733\]](#page-54-3) [\[SWS\\_CORE\\_00734\]](#page-55-0) [\[SWS\\_CORE\\_00735\]](#page-55-1) [\[SWS\\_CORE\\_00736\]](#page-55-2) [\[SWS\\_CORE\\_00742\]](#page-56-0) [\[SWS\\_CORE\\_00743\]](#page-56-1) [\[SWS\\_CORE\\_00744\]](#page-57-0) [\[SWS\\_CORE\\_00745\]](#page-57-1) [\[SWS\\_CORE\\_00751\]](#page-57-2) [\[SWS\\_CORE\\_00752\]](#page-58-0) [\[SWS\\_CORE\\_00753\]](#page-58-1) [\[SWS\\_CORE\\_00754\]](#page-59-0) [\[SWS\\_CORE\\_00755\]](#page-59-1) [\[SWS\\_CORE\\_00756\]](#page-59-2) [\[SWS\\_CORE\\_00757\]](#page-59-3) [\[SWS\\_CORE\\_00758\]](#page-60-0) [\[SWS\\_CORE\\_00759\]](#page-58-2) [\[SWS\\_CORE\\_00761\]](#page-61-0) [\[SWS\\_CORE\\_00762\]](#page-61-1) [\[SWS\\_CORE\\_00763\]](#page-62-0) [\[SWS\\_CORE\\_00764\]](#page-62-1) [\[SWS\\_CORE\\_00765\]](#page-62-2) [\[SWS\\_CORE\\_00766\]](#page-63-0) [\[SWS\\_CORE\\_00767\]](#page-63-1) [\[SWS\\_CORE\\_00768\]](#page-64-1) [\[SWS\\_CORE\\_00769\]](#page-63-2) [\[SWS\\_CORE\\_00770\]](#page-60-1)

**Requirement Description Satisfied by**

12 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_00771\]](#page-60-2) [\[SWS\\_CORE\\_00772\]](#page-61-2) [\[SWS\\_CORE\\_00773\]](#page-61-3) [\[SWS\\_CORE\\_00780\]](#page-75-1) [\[SWS\\_CORE\\_00781\]](#page-75-2) [\[SWS\\_CORE\\_00782\]](#page-76-0) [\[SWS\\_CORE\\_00783\]](#page-76-1) [\[SWS\\_CORE\\_00784\]](#page-77-0) [\[SWS\\_CORE\\_00785\]](#page-77-1) [\[SWS\\_CORE\\_00786\]](#page-77-2) [\[SWS\\_CORE\\_00787\]](#page-78-0) [\[SWS\\_CORE\\_00788\]](#page-78-1) [\[SWS\\_CORE\\_00789\]](#page-79-1) [\[SWS\\_CORE\\_00796\]](#page-79-2) [\[SWS\\_CORE\\_00801\]](#page-65-0) [\[SWS\\_CORE\\_00811\]](#page-65-1) [\[SWS\\_CORE\\_00812\]](#page-65-2) [\[SWS\\_CORE\\_00821\]](#page-65-3) [\[SWS\\_CORE\\_00823\]](#page-66-0) [\[SWS\\_CORE\\_00824\]](#page-66-1) [\[SWS\\_CORE\\_00825\]](#page-66-2) [\[SWS\\_CORE\\_00826\]](#page-66-3) [\[SWS\\_CORE\\_00827\]](#page-67-0) [\[SWS\\_CORE\\_00831\]](#page-67-1) [\[SWS\\_CORE\\_00834\]](#page-67-2) [\[SWS\\_CORE\\_00835\]](#page-68-0) [\[SWS\\_CORE\\_00836\]](#page-68-1) [\[SWS\\_CORE\\_00842\]](#page-69-0) [\[SWS\\_CORE\\_00843\]](#page-69-1) [\[SWS\\_CORE\\_00844\]](#page-69-2) [\[SWS\\_CORE\\_00845\]](#page-70-0) [\[SWS\\_CORE\\_00851\]](#page-70-1) [\[SWS\\_CORE\\_00852\]](#page-70-2) [\[SWS\\_CORE\\_00853\]](#page-71-0) [\[SWS\\_CORE\\_00855\]](#page-71-1) [\[SWS\\_CORE\\_00857\]](#page-71-2) [\[SWS\\_CORE\\_00858\]](#page-71-3) [\[SWS\\_CORE\\_00861\]](#page-72-0) [\[SWS\\_CORE\\_00863\]](#page-73-0) [\[SWS\\_CORE\\_00864\]](#page-73-1) [\[SWS\\_CORE\\_00865\]](#page-73-2) [\[SWS\\_CORE\\_00866\]](#page-74-0) [\[SWS\\_CORE\\_00867\]](#page-74-1) [\[SWS\\_CORE\\_00868\]](#page-72-1) [\[SWS\\_CORE\\_00869\]](#page-72-2) [\[SWS\\_CORE\\_00870\]](#page-75-3) [\[SWS\\_CORE\\_01030\]](#page-128-1) [\[SWS\\_CORE\\_01031\]](#page-128-2)

**Requirement Description Satisfied by**

13 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_01033\]](#page-127-1) [\[SWS\\_CORE\\_01096\]](#page-128-3) [\[SWS\\_CORE\\_01201\]](#page-109-2) [\[SWS\\_CORE\\_01210\]](#page-109-3) [\[SWS\\_CORE\\_01211\]](#page-109-4) [\[SWS\\_CORE\\_01212\]](#page-110-0) [\[SWS\\_CORE\\_01213\]](#page-110-1) [\[SWS\\_CORE\\_01214\]](#page-110-2) [\[SWS\\_CORE\\_01215\]](#page-110-3) [\[SWS\\_CORE\\_01216\]](#page-111-0) [\[SWS\\_CORE\\_01217\]](#page-111-1) [\[SWS\\_CORE\\_01218\]](#page-111-2) [\[SWS\\_CORE\\_01219\]](#page-111-3) [\[SWS\\_CORE\\_01220\]](#page-112-0) [\[SWS\\_CORE\\_01241\]](#page-112-1) [\[SWS\\_CORE\\_01242\]](#page-112-2) [\[SWS\\_CORE\\_01250\]](#page-113-0) [\[SWS\\_CORE\\_01251\]](#page-113-1) [\[SWS\\_CORE\\_01252\]](#page-113-2) [\[SWS\\_CORE\\_01253\]](#page-113-3) [\[SWS\\_CORE\\_01254\]](#page-114-0) [\[SWS\\_CORE\\_01255\]](#page-114-1) [\[SWS\\_CORE\\_01256\]](#page-114-2) [\[SWS\\_CORE\\_01257\]](#page-115-0) [\[SWS\\_CORE\\_01258\]](#page-115-1) [\[SWS\\_CORE\\_01259\]](#page-115-2) [\[SWS\\_CORE\\_01260\]](#page-116-0) [\[SWS\\_CORE\\_01261\]](#page-116-1) [\[SWS\\_CORE\\_01262\]](#page-116-2) [\[SWS\\_CORE\\_01263\]](#page-116-3) [\[SWS\\_CORE\\_01264\]](#page-117-0) [\[SWS\\_CORE\\_01265\]](#page-117-1) [\[SWS\\_CORE\\_01266\]](#page-117-2) [\[SWS\\_CORE\\_01267\]](#page-118-0) [\[SWS\\_CORE\\_01268\]](#page-118-1) [\[SWS\\_CORE\\_01269\]](#page-118-2) [\[SWS\\_CORE\\_01270\]](#page-118-3) [\[SWS\\_CORE\\_01271\]](#page-119-1) [\[SWS\\_CORE\\_01272\]](#page-119-2) [\[SWS\\_CORE\\_01280\]](#page-122-1) [\[SWS\\_CORE\\_01281\]](#page-123-0) [\[SWS\\_CORE\\_01282\]](#page-124-0) [\[SWS\\_CORE\\_01283\]](#page-124-1) [\[SWS\\_CORE\\_01284\]](#page-124-2) [\[SWS\\_CORE\\_01285\]](#page-123-1) [\[SWS\\_CORE\\_01290\]](#page-119-3) [\[SWS\\_CORE\\_01291\]](#page-120-0) [\[SWS\\_CORE\\_01292\]](#page-120-1)

**Requirement Description Satisfied by**

14 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_01293\]](#page-121-0) [\[SWS\\_CORE\\_01294\]](#page-121-1) [\[SWS\\_CORE\\_01295\]](#page-121-2) [\[SWS\\_CORE\\_01296\]](#page-122-2) [\[SWS\\_CORE\\_01301\]](#page-125-1) [\[SWS\\_CORE\\_01390\]](#page-125-2) [\[SWS\\_CORE\\_01391\]](#page-125-3) [\[SWS\\_CORE\\_01392\]](#page-126-1) [\[SWS\\_CORE\\_01393\]](#page-126-2) [\[SWS\\_CORE\\_01394\]](#page-126-3) [\[SWS\\_CORE\\_01395\]](#page-126-4) [\[SWS\\_CORE\\_01396\]](#page-126-5) [\[SWS\\_CORE\\_01400\]](#page-127-2) [\[SWS\\_CORE\\_01496\]](#page-127-3) [\[SWS\\_CORE\\_01601\]](#page-128-4) [\[SWS\\_CORE\\_01696\]](#page-128-5) [\[SWS\\_CORE\\_01900\]](#page-134-1) [\[SWS\\_CORE\\_01901\]](#page-134-2) [\[SWS\\_CORE\\_01911\]](#page-135-0) [\[SWS\\_CORE\\_01912\]](#page-135-1) [\[SWS\\_CORE\\_01913\]](#page-135-2) [\[SWS\\_CORE\\_01914\]](#page-136-0) [\[SWS\\_CORE\\_01915\]](#page-136-1) [\[SWS\\_CORE\\_01916\]](#page-136-2) [\[SWS\\_CORE\\_01917\]](#page-137-0) [\[SWS\\_CORE\\_01918\]](#page-137-1) [\[SWS\\_CORE\\_01919\]](#page-137-2) [\[SWS\\_CORE\\_01920\]](#page-138-0) [\[SWS\\_CORE\\_01921\]](#page-136-3) [\[SWS\\_CORE\\_01931\]](#page-138-1) [\[SWS\\_CORE\\_01941\]](#page-138-2) [\[SWS\\_CORE\\_01942\]](#page-138-3) [\[SWS\\_CORE\\_01943\]](#page-139-0) [\[SWS\\_CORE\\_01944\]](#page-139-1) [\[SWS\\_CORE\\_01945\]](#page-139-2) [\[SWS\\_CORE\\_01946\]](#page-140-0) [\[SWS\\_CORE\\_01947\]](#page-140-1) [\[SWS\\_CORE\\_01948\]](#page-141-0) [\[SWS\\_CORE\\_01949\]](#page-141-1) [\[SWS\\_CORE\\_01950\]](#page-141-2) [\[SWS\\_CORE\\_01951\]](#page-142-0) [\[SWS\\_CORE\\_01952\]](#page-142-1) [\[SWS\\_CORE\\_01961\]](#page-142-2) [\[SWS\\_CORE\\_01962\]](#page-143-0) [\[SWS\\_CORE\\_01963\]](#page-143-1) [\[SWS\\_CORE\\_01964\]](#page-143-2) [\[SWS\\_CORE\\_01965\]](#page-144-0) [\[SWS\\_CORE\\_01966\]](#page-144-1)

**Requirement Description Satisfied by**

15 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_01967\]](#page-144-2) [\[SWS\\_CORE\\_01968\]](#page-145-0) [\[SWS\\_CORE\\_01969\]](#page-145-1) [\[SWS\\_CORE\\_01970\]](#page-145-2) [\[SWS\\_CORE\\_01971\]](#page-146-0) [\[SWS\\_CORE\\_01972\]](#page-146-1) [\[SWS\\_CORE\\_01973\]](#page-146-2) [\[SWS\\_CORE\\_01974\]](#page-146-3) [\[SWS\\_CORE\\_01975\]](#page-147-0) [\[SWS\\_CORE\\_01976\]](#page-147-1) [\[SWS\\_CORE\\_01977\]](#page-147-2) [\[SWS\\_CORE\\_01978\]](#page-148-0) [\[SWS\\_CORE\\_01979\]](#page-148-1) [\[SWS\\_CORE\\_01980\]](#page-150-0) [\[SWS\\_CORE\\_01981\]](#page-151-1) [\[SWS\\_CORE\\_01990\]](#page-148-2) [\[SWS\\_CORE\\_01991\]](#page-149-0) [\[SWS\\_CORE\\_01992\]](#page-149-1) [\[SWS\\_CORE\\_01993\]](#page-149-2) [\[SWS\\_CORE\\_01994\]](#page-150-1) [\[SWS\\_CORE\\_02001\]](#page-129-2) [\[SWS\\_CORE\\_03000\]](#page-129-3) [\[SWS\\_CORE\\_03001\]](#page-129-4) [\[SWS\\_CORE\\_03296\]](#page-133-0) [\[SWS\\_CORE\\_03301\]](#page-129-5) [\[SWS\\_CORE\\_03302\]](#page-130-0) [\[SWS\\_CORE\\_03303\]](#page-130-1) [\[SWS\\_CORE\\_03304\]](#page-130-2) [\[SWS\\_CORE\\_03305\]](#page-130-3) [\[SWS\\_CORE\\_03306\]](#page-130-4) [\[SWS\\_CORE\\_03307\]](#page-130-5) [\[SWS\\_CORE\\_03308\]](#page-131-0) [\[SWS\\_CORE\\_03309\]](#page-131-1) [\[SWS\\_CORE\\_03310\]](#page-131-2) [\[SWS\\_CORE\\_03311\]](#page-131-3) [\[SWS\\_CORE\\_03312\]](#page-131-4) [\[SWS\\_CORE\\_03313\]](#page-131-5) [\[SWS\\_CORE\\_03314\]](#page-132-0) [\[SWS\\_CORE\\_03315\]](#page-132-1) [\[SWS\\_CORE\\_03316\]](#page-132-2) [\[SWS\\_CORE\\_03317\]](#page-132-3) [\[SWS\\_CORE\\_03318\]](#page-132-4) [\[SWS\\_CORE\\_03319\]](#page-133-1) [\[SWS\\_CORE\\_03320\]](#page-133-2) [\[SWS\\_CORE\\_03321\]](#page-133-3) [\[SWS\\_CORE\\_03322\]](#page-133-4) [\[SWS\\_CORE\\_03323\]](#page-133-5) [\[SWS\\_CORE\\_04011\]](#page-159-3)

**Requirement Description Satisfied by**

16 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_04012\]](#page-160-0) [\[SWS\\_CORE\\_04013\]](#page-160-1) [\[SWS\\_CORE\\_04021\]](#page-160-2) [\[SWS\\_CORE\\_04022\]](#page-161-0) [\[SWS\\_CORE\\_04023\]](#page-161-1) [\[SWS\\_CORE\\_04031\]](#page-161-2) [\[SWS\\_CORE\\_04032\]](#page-162-1) [\[SWS\\_CORE\\_04033\]](#page-162-2) [\[SWS\\_CORE\\_04110\]](#page-162-3) [\[SWS\\_CORE\\_04111\]](#page-163-0) [\[SWS\\_CORE\\_04112\]](#page-163-1) [\[SWS\\_CORE\\_04113\]](#page-163-2) [\[SWS\\_CORE\\_04120\]](#page-164-0) [\[SWS\\_CORE\\_04121\]](#page-164-1) [\[SWS\\_CORE\\_04130\]](#page-164-2) [\[SWS\\_CORE\\_04131\]](#page-165-0) [\[SWS\\_CORE\\_04132\]](#page-165-1) [\[SWS\\_CORE\\_04200\]](#page-159-4) [\[SWS\\_CORE\\_05200\]](#page-80-2) [\[SWS\\_CORE\\_05211\]](#page-80-3) [\[SWS\\_CORE\\_05212\]](#page-80-4) [\[SWS\\_CORE\\_05221\]](#page-81-1) [\[SWS\\_CORE\\_05231\]](#page-81-2) [\[SWS\\_CORE\\_05232\]](#page-81-3) [\[SWS\\_CORE\\_05241\]](#page-81-4) [\[SWS\\_CORE\\_05242\]](#page-82-0) [\[SWS\\_CORE\\_05243\]](#page-82-1) [\[SWS\\_CORE\\_05244\]](#page-82-2) [\[SWS\\_CORE\\_05280\]](#page-83-2) [\[SWS\\_CORE\\_05290\]](#page-83-3) [\[SWS\\_CORE\\_06221\]](#page-94-1) [\[SWS\\_CORE\\_06222\]](#page-95-0) [\[SWS\\_CORE\\_06223\]](#page-95-1) [\[SWS\\_CORE\\_06225\]](#page-96-0) [\[SWS\\_CORE\\_06226\]](#page-96-1) [\[SWS\\_CORE\\_06227\]](#page-97-0) [\[SWS\\_CORE\\_06228\]](#page-97-1) [\[SWS\\_CORE\\_06229\]](#page-98-0) [\[SWS\\_CORE\\_06230\]](#page-98-1) [\[SWS\\_CORE\\_06231\]](#page-98-2) [\[SWS\\_CORE\\_06232\]](#page-99-0) [\[SWS\\_CORE\\_06233\]](#page-95-2) [\[SWS\\_CORE\\_06234\]](#page-95-3) [\[SWS\\_CORE\\_06235\]](#page-96-2) [\[SWS\\_CORE\\_06236\]](#page-97-2) [\[SWS\\_CORE\\_06237\]](#page-99-1) [\[SWS\\_CORE\\_06340\]](#page-104-2) [\[SWS\\_CORE\\_06341\]](#page-105-0)

**Requirement Description Satisfied by**

17 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_06342\]](#page-105-1) [\[SWS\\_CORE\\_06343\]](#page-106-0) [\[SWS\\_CORE\\_06344\]](#page-107-0) [\[SWS\\_CORE\\_06345\]](#page-107-1) [\[SWS\\_CORE\\_06349\]](#page-106-1) [\[SWS\\_CORE\\_06350\]](#page-105-2) [\[SWS\\_CORE\\_06351\]](#page-106-2) [\[SWS\\_CORE\\_06352\]](#page-106-3) [\[SWS\\_CORE\\_06353\]](#page-107-2) [\[SWS\\_CORE\\_06354\]](#page-108-0) [\[SWS\\_CORE\\_06355\]](#page-108-1) [\[SWS\\_CORE\\_06356\]](#page-108-2) [\[SWS\\_CORE\\_06401\]](#page-151-2) [\[SWS\\_CORE\\_06411\]](#page-152-0) [\[SWS\\_CORE\\_06412\]](#page-152-1) [\[SWS\\_CORE\\_06413\]](#page-152-2) [\[SWS\\_CORE\\_06414\]](#page-152-3) [\[SWS\\_CORE\\_06431\]](#page-153-1) [\[SWS\\_CORE\\_06432\]](#page-153-2) [\[SWS\\_CORE\\_10100\]](#page-39-1) [\[SWS\\_CORE\\_10101\]](#page-39-2) [\[SWS\\_CORE\\_10102\]](#page-39-3) [\[SWS\\_CORE\\_10103\]](#page-39-4) [\[SWS\\_CORE\\_10104\]](#page-39-5) [\[SWS\\_CORE\\_10105\]](#page-39-6) [\[SWS\\_CORE\\_10106\]](#page-39-7) [\[SWS\\_CORE\\_10107\]](#page-40-0) [\[SWS\\_CORE\\_10108\]](#page-40-1) [\[SWS\\_CORE\\_10109\]](#page-40-2) [\[SWS\\_CORE\\_10110\]](#page-40-3) [\[SWS\\_CORE\\_10200\]](#page-36-4) [\[SWS\\_CORE\\_10201\]](#page-36-5) [\[SWS\\_CORE\\_10202\]](#page-36-6) [\[SWS\\_CORE\\_10300\]](#page-25-0) [\[SWS\\_CORE\\_10400\]](#page-26-0) [\[SWS\\_CORE\\_10900\]](#page-28-1) [\[SWS\\_CORE\\_10901\]](#page-29-0) [\[SWS\\_CORE\\_10902\]](#page-29-1) [\[SWS\\_CORE\\_10903\]](#page-29-2) [\[SWS\\_CORE\\_10910\]](#page-29-3) [\[SWS\\_CORE\\_10911\]](#page-29-4) [\[SWS\\_CORE\\_10912\]](#page-29-5) [\[SWS\\_CORE\\_10930\]](#page-29-6) [\[SWS\\_CORE\\_10931\]](#page-30-0) [\[SWS\\_CORE\\_10932\]](#page-30-1) [\[SWS\\_CORE\\_10933\]](#page-30-2) [\[SWS\\_CORE\\_10934\]](#page-30-3) [\[SWS\\_CORE\\_10950\]](#page-30-4)

**Requirement Description Satisfied by**

18 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_10951\]](#page-30-5) [\[SWS\\_CORE\\_10952\]](#page-30-6) [\[SWS\\_CORE\\_10953\]](#page-30-7) [\[SWS\\_CORE\\_10980\]](#page-31-0) [\[SWS\\_CORE\\_10981\]](#page-31-1) [\[SWS\\_CORE\\_10982\]](#page-31-2) [\[SWS\\_CORE\\_10990\]](#page-31-3) [\[SWS\\_CORE\\_10991\]](#page-31-4) [\[SWS\\_CORE\\_10999\]](#page-28-2) [\[SWS\\_CORE\\_11200\]](#page-37-0) [\[SWS\\_CORE\\_11800\]](#page-38-0) [\[SWS\\_CORE\\_11801\]](#page-38-1) [\[SWS\\_CORE\\_12402\]](#page-34-1) [\[SWS\\_CORE\\_12403\]](#page-34-2) [\[SWS\\_CORE\\_12404\]](#page-34-3) [\[SWS\\_CORE\\_12405\]](#page-35-1) [\[SWS\\_CORE\\_12406\]](#page-35-2) [\[SWS\\_CORE\\_12407\]](#page-34-4)

[\[SWS\\_CORE\\_00050\]](#page-167-1) [\[SWS\\_CORE\\_00051\]](#page-167-2) [\[SWS\\_CORE\\_00052\]](#page-168-1) [\[SWS\\_CORE\\_00053\]](#page-167-3)

[\[SWS\\_CORE\\_08029\]](#page-155-0)

[\[SWS\\_CORE\\_08032\]](#page-155-1)

[\[SWS\\_CORE\\_08032\]](#page-155-1)

[\[SWS\\_CORE\\_00002\]](#page-23-1)

[\[SWS\\_CORE\\_00501\]](#page-46-1) [\[SWS\\_CORE\\_08001\]](#page-153-3) [\[SWS\\_CORE\\_10932\]](#page-30-1)

[\[SWS\\_CORE\\_00002\]](#page-23-1) [\[SWS\\_CORE\\_00003\]](#page-23-2) [\[SWS\\_CORE\\_00004\]](#page-24-0) [\[SWS\\_CORE\\_00005\]](#page-24-1)

[\[SWS\\_CORE\\_10001\]](#page-166-1) [\[SWS\\_CORE\\_10002\]](#page-166-2)

[\[SWS\\_CORE\\_08032\]](#page-155-1)

**Requirement Description Satisfied by**

<span id="page-18-8"></span>**[RS\_AP\_00132]** noexcept behavior of API

<span id="page-18-3"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-18-5"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-18-1"></span>**[RS\_AP\_00139]** Return type of synchronous

<span id="page-18-0"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-18-7"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-18-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-18-2"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

functions

destructors

function calls.

operations.

<span id="page-18-6"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_CORE\\_00052\]](#page-168-1)

development of reliable systems

deployment and reallocation of AUTOSAR Application Software

19 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_08001\]](#page-153-3) [\[SWS\\_CORE\\_08021\]](#page-154-0) [\[SWS\\_CORE\\_08022\]](#page-154-1) [\[SWS\\_CORE\\_08023\]](#page-154-2) [\[SWS\\_CORE\\_08024\]](#page-155-2) [\[SWS\\_CORE\\_08025\]](#page-155-3) [\[SWS\\_CORE\\_08029\]](#page-155-0) [\[SWS\\_CORE\\_08041\]](#page-157-0) [\[SWS\\_CORE\\_08042\]](#page-156-0) [\[SWS\\_CORE\\_08043\]](#page-156-1) [\[SWS\\_CORE\\_08044\]](#page-156-2) [\[SWS\\_CORE\\_08045\]](#page-157-1) [\[SWS\\_CORE\\_08046\]](#page-157-2) [\[SWS\\_CORE\\_08081\]](#page-158-0) [\[SWS\\_CORE\\_08082\]](#page-158-1)

**Requirement Description Satisfied by**

to specify system development

20 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<span id="page-19-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

<span id="page-20-0"></span>**7 Requirements Specification**

<span id="page-20-1"></span>**7.1 General requirements for all Functional Clusters**

specifications and it needs to be respected by platform vendors.

that refer to ARA libraries shall be written in the form

The Functional Cluster short names are defined in [\[3\]](#page-6-6).

#include "ara/exec/execution\_client.h"

use the #include guard symbol ARA\_LOG\_LOGGER\_H\_.

#include "ara/fc/header.h"

Client, which can be accessed with:

in [\[4,](#page-6-7) the C++14 standard] section 16.2.7.

system-wide unique.c*[\(RS\\_AP\\_00111\)](#page-9-2)*

therein:

ter set.

ARA\_<PATH>\_H\_

The goal of this section is to define a common set of basic requirements that apply to all Functional Clusters of the Adaptive Platform. It adds a common part to the

<span id="page-20-2"></span>**[SWS\_CORE\_90001] Include folder structure** dAll #include directives in header files

with "ara" as the first path element, "fc" being the remaining directory path of the implementation's *installed* header file, starting with the Functional Cluster short name, and "header.h" being the filename of the header file.c*[\(RS\\_AP\\_00116,](#page-9-1) [RS\\_AP\\_00111\)](#page-9-2)*

Example: Execution Management (short name "exec") provides class Execution-

The "..." form of #include statements shall be used, due to the recommendation given

<span id="page-20-3"></span>**[SWS\_CORE\_90002] Prevent multiple inclusion of header file** dAll public header files shall prevent multiple inclusion by using #include guards that are likely to be

While uniqueness can generally not be guaranteed, the likelihood of collisions can be decreased with a naming scheme that is regular and results in long symbol names.

The following #include guard naming scheme should be used by implementations for all header files that cover symbols within the ara namespace or a sub-namespace

where <PATH> is the relative path name of the header file within the location of the implementation's *installed* header files, starting with the Functional Cluster name (and omitting the file extension), and with all components of <PATH> separated by underscore ("\_") characters and containing only upper-case characters of the ASCII charac-

Example: The header file included with #include "ara/log/logger.h" should

21 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<span id="page-21-0"></span>**[SWS\_CORE\_90003]**{DRAFT} dC/C++ symbols that start with ARA are reserved for

The Adaptive Platform generally avoids the use of C/C++ preprocessor macros. However, in case macros are introduced at some later point in time, any such macro will start with the prefix ARA. Platform vendors should thus not define any symbols (both macros and C/C++ ones) with this prefix, lest they conflict with such future additions to

22 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

use by AUTOSAR.c*[\(RS\\_AP\\_00111\)](#page-9-2)*

the standard.

<span id="page-22-0"></span>**7.2 Functional Specification**

<span id="page-22-1"></span>**7.2.1 Error handling**

the Adaptive Platform:

recoverable.

leaks.

• return values

Particular emphasis is put on error handling.

<span id="page-22-2"></span>**7.2.1.1 Types of unsuccessful operations**

tion. A [Violation](#page-22-4) is considered to be non-recoverable.

allocation mechanism to satisfy an allocation request.

<span id="page-22-3"></span>**7.2.1.2 Traditional error handling in C and C++**

Error codes in C come in several flavors:

bit flip). A [Corruption](#page-22-6) is considered to be non-recoverable.

This section describes the concepts that are introduced with this Functional Cluster.

During execution of an implementation of Adaptive Platform APIs, different abnormal conditions might be detected and need to be handled and/or reported. Based on their nature, the following types of unsuccessful operations are distinguished within

<span id="page-22-5"></span>An Error is the inability of an assumed-bug-free API function to fulfill its specified purpose; it is often a consequence of invalid and/or unexpected (i.e. possibly valid, but received in unexpected circumstances) input data. An [Error](#page-22-5) is considered to be

<span id="page-22-4"></span>A Violation is the consequence of failed pre- or post-conditions of internal state of the application framework. They are the Adaptive Platform's analog to a failed asser-

<span id="page-22-6"></span>A Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (including even, for instance, a detected

A failed default allocation is the inability of the framework's default memory

It is expected that a [Violation](#page-22-4) or [Corruption](#page-22-6) might occur during development of the framework, when new features are just coming together, but will not be experienced by a user (i.e. an application developer), unless there is something seriously wrong in the system's environment (e.g. faulty hardware: [Corruption](#page-22-6)), or basic assumptions about resource requirements are violated ([Violation](#page-22-4)), or possibly the user runs the

The C language largely relies on error codes for any kind of error handling. While it also has the setjmp/longjmp facility for performing "non-local gotos", its use for error handling is not widespread, mostly due to the difficulty of reliably avoiding resource

23 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

framework in a configuration that is not supported by its vendor ([Violation](#page-22-4)).

• out parameters

• error singletons (e.g. errno)

erally relies on them for error propagation.

exceptions. Reasons for that include:

only in the exception-thrown case)

but also hard to analyse for static code analysis tools.

[operations"](#page-22-2)) are to be treated in different ways.

*[00142,](#page-18-0) [RS\\_AP\\_00139,](#page-18-1) [RS\\_AP\\_00128\)](#page-9-3)*

opment of certain safety-critical software in the automotive industry.

<span id="page-23-0"></span>**7.2.1.3 Handling of unsuccessful operations in the Adaptive Platform**

The types of unsuccessful operations defined in section [7.2.1.1](#page-22-2) (["Types of unsuccessful](#page-22-2)

<span id="page-23-1"></span>**[SWS\_CORE\_00002] Handling of Errors** dAn [Error](#page-22-5) shall be returned from the function as an instance of ara::core::Result or ara::core::Future.c*[\(RS\\_AP\\_-](#page-18-0)*

<span id="page-23-2"></span>**[SWS\_CORE\_00003] Handling of Violations** dIf a [Violation](#page-22-4) is detected, its occurrence shall be logged as a message of FATAL severity (if logging is enabled for

24 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

facility without any type safety.

Typically, these error codes in C are plain int variables, making them a very low-level

C++ inherited these approaches to error handling from C (not least due to the inheritance of the C standard library as part of the C++ standard), but it also introduced exceptions as an alternative means of error propagation. There are many advantages of using exceptions for error propagation, which is why the C++ standard library gen-

Notwithstanding the advantages of exceptions, error codes are still in widespread use in C++, even within the standard library. Some of that can be explained with concerns about binary compatibility with C, but many new libraries still prefer error codes to

• with exceptions, it can be difficult to reason about a program's control flow

• exceptions have much higher runtime cost than error codes (either in general, or

The first of these reasons concerns both humans and code analysis tools. Because exceptions are, in effect, a kind of hidden control flow, a C++ function that seems to contain only a single return statement might in fact have many additional function returns due to exceptions. That can make such a function hard to review for humans,

The second one is even more critical in the context of developing safety-critical software. The specification of C++ exceptions pose significant problems for C++ compiler vendors that want their products be certified for development of safety-critical software. In fact, ASIL-certified C++ compilers generally do not support exceptions at all. One particular problem with exceptions is that exception handling, as specified for C++, implies the use of dynamic memory allocation, which generally has non-predictable or even unbounded execution time. This makes exceptions currently unsuitable for devel-

the respective Functional Cluster of the Adaptive Platform implementation), then the

• explicitly terminating the process abnormally via a call to ara::core::Abort

<span id="page-24-0"></span>**[SWS\_CORE\_00004] Handling of Corruptions** dIf a [Corruption](#page-22-6) is detected, it shall result in unsuccessful process termination, in an implementation-defined way.c*[\(RS\\_-](#page-18-0)*

*Note: It can either be abnormal or normal unsuccessful termination, depending on the implementation's ability to detect the* [Corruption](#page-22-6) *and to react to it by cleaning up*

<span id="page-24-1"></span>**[SWS\_CORE\_00005] Handling of failed default allocations** dA "failed default allo-

For handling [Errors](#page-22-5), there are a number of data types defined that help in dealing

As its name implies, ara::core::ErrorCode is a form of error code; however, it is a class type, loosely modeled on std::error\_code, and thus allows much more sophisticated handling of errors than the simple error codes as used in typical C APIs. It always contains a low-level error code value and a reference to an error do-

The error code value is an enumeration, typically a scoped one. When stored into a ara::core::ErrorCode, it is type-erased into an integral type and thus handled similarly to a C-style error code. The error domain reference defines the context for which the error code value is applicable and thus provides some measure of type

An ara::core::ErrorCode also contains a support data value, which *can* be defined by an implementation of the Adaptive Platform to give a vendor-specific addi-

ara::core::ErrorCode instances are usually not created directly, but only via the

An ara::core::ErrorCode is not restricted to any known set of error domains. Its internal type erasure of the enumeration makes sure that it is a simple (i.e., non-

25 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

forwarding form of the function ara::core::Result::FromError.

templated) type which can contain arbitrary errors from arbitrary domains.

cation" shall be treated the same as a [Violation](#page-22-4).c*[\(RS\\_AP\\_00142\)](#page-18-0) Note: An error of a custom allocator is not subject to this definition.*

with them. These are described in the following subsections.

• throwing an exception that is not a subclass of ara::core::Exception

operation shall be terminated by either:

c*[\(RS\\_AP\\_00142\)](#page-18-0)*

*[AP\\_00142\)](#page-18-0)*

*resources.*

**7.2.1.3.1 ErrorCode**

tional piece of data about the error.

main.

safety.

However, comparison of two ara::core::ErrorCode instances only considers the error code value and the error domain reference; the support data value member is not considered for checking equality. This is due to the way ara::core:- :ErrorCode instances are usually compared against a known set of errors for which

Each of these comparisons will create a temporary ara::core::ErrorCode object for the right-hand side of the comparison, and then compare ec against that. Such automatically created instances naturally do not contain any meaningful support data

This frequent creation of temporary ara::core::ErrorCode instances is expected to be so fast as to induce no noticable runtime cost. This is usually ensured by ara:-

<span id="page-25-0"></span>**[SWS\_CORE\_10300]**{DRAFT} **ErrorCode type properties** dClass ara::core::- ErrorCode shall be a *literal type*, as defined in section 3.9-10 [basic.types] of [\[5,](#page-6-8) the

ara::core::ErrorDomain is the abstract base class for concrete error domains that are defined within Functional Clusters or even Adaptive Applications. This class is

An error domain has an associated error code enumeration and an associated base exception type. Both these are usually defined in the same namespace as the ara:- :core::ErrorDomain subclass. For normalized access to these associated types, type aliases with standardized names are defined within the ara::core::Error-Domain subclass. This makes the ErrorDomain subclass the root of all data about

Identity of error domains is defined in terms of unique identifiers. AUTOSAR-defined error domains are given standardized identifiers; user-defined error domains are also

The ara::core::ErrorDomain class definition requires this unique identifier to be of unsigned 64 bit integer type (std::uint64\_t). The range of possible values is large enough to apply UUID-like generation patterns (for UID-64) even if typical UUIDs have 128 bits and are thus larger than that. When a new error domain is created (either an AUTOSAR defined or an user defined one) an according Id shall be randomly generated, which represents this error domain. The uniqueness and standardization of such an Id per error domain is mandatory, since the exchange of information on oc-

26 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

loosely based on std::error\_category, but differs significantly from it.

to check:

value.

errors.

<sup>3</sup> // ...

<sup>5</sup> // ...

<sup>1</sup> ErrorCode ec = ...

<sup>2</sup> if (ec == MyEnum::some\_error)

:core::ErrorCode being a *literal type*.

C++11 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

required to define unique identifiers.

<span id="page-25-1"></span>**7.2.1.3.2 ErrorDomain**

<sup>4</sup> else if (ec == AnotherEnum::another\_error)

cured errors between callee and caller (potentially located at different ECUs) is based

Given this definition of identity of error domains, it usually makes sense to have only one single instance of each ara::core::ErrorDomain subclass. While new instances of these subclasses can be created by calling their constructors, the recommended way to gain access to these subclasses is to call their global accessor functions. For instance, the error domain class ara::core::FutureErrorDomain is referenced by calling ara::core::GetFutureErrorDomain; within any process space, this will always return a reference to the same global instance of this class.

For error domains that are modelled in ARXML (as ApApplicationErrorDomain), the C++ language binding will create a C++ class for each such ApApplicationErrorDomain. This C++ class will be a subclass of ara::core::ErrorDomain, and its name

ara::core has two pre-defined error domains, called CoreErrorDomain (containing the set of errors returned by non-Future/Promise facilities from the ara::core Functional Cluster) and FutureErrorDomain (containing errors equivalent to those

Application programmers usually do not interact with class ara::core::ErrorDomain or its subclasses directly; most access is done via ara::core::ErrorCode.

As ara::core::ErrorDomain subclasses are expected to be implicitly referred to from within constant (i.e. compile-time) expressions (typically involving ara::core:-

<span id="page-26-0"></span>**[SWS\_CORE\_10400]**{DRAFT} **ErrorDomain type properties** dClass ara::core:- :ErrorDomain and all its subclasses shall be *literal types*, as defined in section 3.9-10

The ara::core::Result type follows the ValueOrError concept from the C++ proposal p0786 [\[6\]](#page-6-9). It either contains a value (of type ValueType), or an error (of type ErrorType). Both ValueType and ErrorType are template parameters of ara:- :core::Result, and due to their templated nature, both value and error can be of any type. However, ErrorType is defaulted to ara::core::ErrorCode, and it is

ara::core::Result acts as a "wrapper type" that connects the exception-less API approach using ara::core::ErrorCode with C++ exceptions. As there is a direct mapping between ara::core::ErrorCode and a domain-specific exception type, ara::core::Result allows to "transform" its embedded ara::core::ErrorCode into the appropriate exception type, by calling ara::core::Result::-

27 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

expected that this assignment is kept throughout the Adaptive Platform.

on this Id.

will follow a standard scheme.

defined by std::future\_errc).

<span id="page-26-1"></span>**7.2.1.3.3 Result**

ValueOrThrow.

:ErrorCode), they are expected to be *literal types*.

[basic.types] of [\[5,](#page-6-8) the C++11 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

**7.2.1.3.4 Future and Promise**

ara::core::Future and its companion class ara::core::Promise are closely modeled on std::future and std::promise, but have been adapted to interoperate with ara::core::Result. Similar to ara::core::Result described in section [7.2.1.3.3,](#page-26-1) the class ara::core::Future either contains a value, or an error (the Future first has to be in "ready" state, though). Class ara::core::Promise has been adapted in two aspects: Promise::set\_exception has been removed, and Promise::SetError has been introduced in its stead. For ara::core::Future, there is a new member function Future::GetResult that is similar to Future:: get, but never throws an exception and returns a ara::core::Result instead.

Thus, ara::core::Future as return type allows the same dual approach to error handling as ara::core::Result, in that it either works exception-based (with Fu-

ara::core::Result is a type used for returning values or errors from a *synchronous* function call, whereas ara::core::Future is a type used for returning values or

By using the classes listed above, all APIs of the Adaptive Platform can be used with either an exception-based or an exception-less error handling workflow. However, no API function will ever treat an [Error](#page-22-5) by throwing an exception directly; it will always return an error code in the form of a ara::core::Result or ara::core::Future return value instead. It is then possible for the caller to "transform" the [Error](#page-22-5) into an exception, typically via the member function ara::core::Result::ValueOrThrow.

When working with a C++ compiler that does not support exceptions at all (or one that has been configured to disable them with an option such as g++'s -fnoexceptions), all API functions still show the same behavior. What *does* differ then is that ara::core::Result::ValueOrThrow is not defined – this member function is

The Adaptive Platform defines a base exception type ara::core::Exception for all exceptions defined in the standard. This exception takes a ara::core::ErrorCode object as mandatory constructor argument, similar to the way std::system\_error

Below this exception base type, there is an additional layer of exception base types,

28 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

ture::get), or exception-free (with Future::GetResult).

errors from an *asynchronous* function call.

<span id="page-27-0"></span>**7.2.1.4 Duality of ErrorCode and exceptions**

only defined when the compiler does support exceptions.

takes a std::error\_code argument for construction.

<span id="page-27-1"></span>**7.2.1.5 Exception hierarchy**

one for each error domain.

For error domains that are modeled in ARXML, the C++ language binding will generate an exception class in addition to the ErrorDomain subclass (which is described in section [7.2.1.3.2\)](#page-25-1). This exception class also conforms to a standard naming scheme: <shortname> of ApApplicationErrorDomain plus "Exception" suffix (this makes it distinguishable from the ErrorDomain subclass itself). It is located in the same namespace

Any new software module with significant logical separation from all existing modules

All these are to reside not in the ara::core namespace, but in the "target" one.

as the software module for which they are being specified.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-28-2"></span>**[SWS\_CORE\_10999]**{DRAFT} **Custom error domain scope** dThe ErrorDomain subclass and the corresponding enumeration, exception base class, global accessor function, and the MakeErrorCode overload shall be defined in the same namespace

*Note: This is to help making sure that the C++ ADL mechanism works as expected by*

An error domain defined in the way specified in this section is suitable to be used for

Throughout this section, the character sequence <SN> is a placeholder for the *short-*

The error condition enumeration describes all known error conditions of the new software module. It should be reasonably fine-grained to allow users to differentiate error

<span id="page-28-1"></span>**[SWS\_CORE\_10900]**{DRAFT} **Error condition enumeration type** dEach error domain shall define an error condition enum class with the base type ara::core::- ErrorDomain::CodeType that holds all error conditions of that error domain.c*[\(RS\\_-](#page-9-4)*

29 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

of the Adaptive Platform should define one or more own error domains.

as the corresponding ErrorDomain subclass.

<span id="page-28-0"></span>**7.2.1.6 Creating new error domains**

• an error condition enumeration

• an ara::core::ErrorDomain subclass

• a global MakeErrorCode function overload

the ApApplicationErrorDomain model element.

conditions that they might want to handle in different ways.

*name* of the ApApplicationErrorDomain.

**7.2.1.6.1 Error condition enumeration**

• a global ErrorDomain subclass accessor function

An error domain consists of:

*other parts of this standard.*

*[AP\\_00130\)](#page-9-4)*

• an exception base class

<span id="page-29-0"></span>**[SWS\_CORE\_10901]**{DRAFT} **Error condition enumeration naming** dError domain error condition enumerations shall follow the naming scheme <SN>Errc, where <SN>

<span id="page-29-1"></span>**[SWS\_CORE\_10902]**{DRAFT} **Error condition enumeration contents** dError domain error condition enumerations shall not contain any values that indicate success.c

<span id="page-29-2"></span>**[SWS\_CORE\_10903]**{DRAFT} **Error condition enumeration numbers** dError domain error condition enumerations shall keep the number 0 unassigned.c*[\(RS\\_AP\\_-](#page-9-4)*

As a complement to the error condition enumeration, an exception base class for this error domain also needs to be defined. This exception base class is used for the

Additional exception types can be defined by the software module, but all these then

<span id="page-29-3"></span>**[SWS\_CORE\_10910]**{DRAFT} **ErrorDomain exception base type** dEach error domain shall define an exception base type that is a subclass of ara::core::Excep-

<span id="page-29-4"></span>**[SWS\_CORE\_10911]**{DRAFT} **ErrorDomain exception base type naming** dAll error domain exception base types specified by [\[SWS\\_CORE\\_10910\]](#page-29-3) shall follow the naming scheme <SN>Exception, where <SN> is the shortname of the ApApplica-

<span id="page-29-5"></span>**[SWS\_CORE\_10912]**{DRAFT} **ErrorDomain exception type hierarchy** dAll additional exception types defined by a software module shall have the exception base

Then, a new class is created that derives from ara::core::ErrorDomain and overrides all the pure virtual member functions. In addition to that, it also needs to define in its scope a type alias called Errc for the error condition enumeration, as well as another type alias called Exception for the exception base class for this new error

<span id="page-29-6"></span>**[SWS\_CORE\_10930]**{DRAFT} **ErrorDomain subclass type** dEach error domain shall define a class type that derives publicly from ara::core::ErrorDomain.c

30 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

type specified by [\[SWS\\_CORE\\_10910\]](#page-29-3) as a base class.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

"transformation" of an ara::core::ErrorCode object into an exception.

is the shortname of the ApApplicationErrorDomain.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*[\(RS\\_AP\\_00130\)](#page-9-4)*

**7.2.1.6.2 Exception base class**

derive from this base type.

tion.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tionErrorDomain.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

**7.2.1.6.3 ErrorDomain subclass**

domain.

*[\(RS\\_AP\\_00130\)](#page-9-4)*

*[00130\)](#page-9-4)*

<span id="page-30-0"></span>**[SWS\_CORE\_10931]**{DRAFT} **ErrorDomain subclass naming** dAll subclasses of ara::core::ErrorDomain shall follow the naming scheme <SN>ErrorDomain, where <SN> is the shortname of the ApApplicationErrorDomain.c*[\(RS\\_AP\\_-](#page-9-4)*

<span id="page-30-1"></span>**[SWS\_CORE\_10932]**{DRAFT} **ErrorDomain subclass non-extensibility** dAll subclasses of ara::core::ErrorDomain shall be final.c*[\(RS\\_AP\\_00130,](#page-9-4) [RS\\_AP\\_-](#page-18-2)*

<span id="page-30-2"></span>**[SWS\_CORE\_10933]**{DRAFT} **ErrorDomain subclass Errc symbol** dAll subclasses of ara::core::ErrorDomain shall contain in their scope a type alias called Errc that refers to the error condition enumeration defined by [\[SWS\\_CORE\\_10900\]](#page-28-1).c*[\(RS\\_-](#page-9-4)*

<span id="page-30-3"></span>**[SWS\_CORE\_10934]**{DRAFT} **ErrorDomain subclass Exception symbol** dAll subclasses of ara::core::ErrorDomain shall contain in their scope a type alias called Exception that refers to the exception base type defined by [\[SWS\\_CORE\\_10910\]](#page-29-3).c

All ErrorDomain subclasses are usable from within constant expressions, see [\[SWS\\_CORE\\_10400\]](#page-26-0). In particular, this includes that ErrorDomain subclasses can

In order to further ease working with error domains, all member functions of the ErrorDomain subclass are required to be noexcept, with the obvious exception of

<span id="page-30-4"></span>**[SWS\_CORE\_10950]**{DRAFT} **ErrorDomain subclass member function property** dWith the exception of ara::core::ErrorDomain::ThrowAsException, all public member functions of all ErrorDomain subclasses shall be noexcept.c*[\(RS\\_AP\\_-](#page-9-4)*

The virtual member function ErrorDomain::Name() returns the shortname of the

<span id="page-30-5"></span>**[SWS\_CORE\_10951]**{DRAFT} **ErrorDomain subclass shortname retrieval** dThe return value of an error domain's Name() member function shall be equal to the short-

Each error domain has an identifier that is used to determine equality of error domains. The error domains that are pre-defined by the Adaptive Platform have standardized identifiers. Application-specific error domains should make sure their identifiers are

<span id="page-30-6"></span>**[SWS\_CORE\_10952]**{DRAFT} **ErrorDomain subclass unique identifier retrieval** dThe return value of an error domain's Id() member function shall be a unique identi-

<span id="page-30-7"></span>**[SWS\_CORE\_10953]**{DRAFT} **Throwing ErrorCodes as exceptions** dThe type of an exception thrown by the ErrorDomain subclass's implementation of ErrorDo-

31 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

fier that follows the rules defined by [\[SWS\\_CORE\\_00010\]](#page-33-2).c*[\(RS\\_AP\\_00130\)](#page-9-4)*

An ErrorDomain can "transform" an ErrorCode into an exception.

ApApplicationErrorDomain, mostly for logging purposes.

name of the ApApplicationErrorDomain.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*[00130\)](#page-9-4)*

*[00140\)](#page-18-2)*

*[AP\\_00130\)](#page-9-4)*

*[00130\)](#page-9-4)*

system-wide unique.

*[\(RS\\_AP\\_00130\)](#page-9-4)*

be defined as constexpr global variables.

ErrorDomain::ThrowAsException.

main::ThrowAsException shall derive from that ErrorDomain subclass's Excep-

A global accessor function for the new error domain class is to be defined. For an error domain class MyErrorDomain, the accessor function is named GetMyError-Domain. This accessor function returns a reference to a single global instance of that class. This accessor function shall be fully constexpr-capable; this in turn implies that the ErrorDomain subclass also shall be constexpr-constructible (see

<span id="page-31-0"></span>**[SWS\_CORE\_10980]**{DRAFT} **ErrorDomain subclass accessor function** dFor all subclasses of ara::core::ErrorDomain, there shall be a global constexpr function that returns a reference-to-const to a singleton instance of it.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-31-1"></span>**[SWS\_CORE\_10981]**{DRAFT} **ErrorDomain subclass accessor function naming** dAll ara::core::ErrorDomain subclass accessor functions shall follow the naming scheme Get<SN>ErrorDomain, where <SN> is the shortname of the ApApplica-

<span id="page-31-2"></span>**[SWS\_CORE\_10982]**{DRAFT} **ErrorDomain subclass accessor function** dAll ara::core::ErrorDomain subclass accessor functions shall have a return type of

And finally, a global factory function MakeErrorCode needs to be defined, which is implicitly used by the convenience constructors of class ara::core::ErrorCode. This factory function will make use of the global accessor function for the error domain subclass, and call the type-erased constructor of class ara::core::ErrorCode.

<span id="page-31-3"></span>**[SWS\_CORE\_10990]**{DRAFT} **MakeErrorCode overload for new error domains** dFor all subclasses of ara::core::ErrorDomain, there shall be a constexpr overload of the global function MakeErrorCode that creates an ara::core::ErrorCode instance for a given error condition value within the ara::core::Error-

<span id="page-31-4"></span>**[SWS\_CORE\_10991]**{DRAFT} **MakeErrorCode overload signature** dAll overloads

where <SN> is the shortname of the ApApplicationErrorDomain.c*[\(RS\\_AP\\_-](#page-9-4)*

32 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

of the global function MakeErrorCode shall have the following signature:

<sup>1</sup> constexpr ErrorCode MakeErrorCode(<SN>Errc code, ErrorDomain::

tion type alias defined by [\[SWS\\_CORE\\_10934\]](#page-30-3).c*[\(RS\\_AP\\_00130\)](#page-9-4)*

**7.2.1.6.4 Global ErrorDomain subclass accessor function**

[\[SWS\\_CORE\\_10400\]](#page-26-0)).

tionErrorDomain.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

const ErrorDomain&.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

**7.2.1.6.5 Global MakeErrorCode overload**

Domain subclass's error condition range.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

SupportDataType data) noexcept;

*[00130\)](#page-9-4)*

**7.2.1.6.6 C++ pseudo code example**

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

<span id="page-32-0"></span>**7.2.1.7 AUTOSAR error domains**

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

33 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<span id="page-33-2"></span>**[SWS\_CORE\_00010]**{DRAFT} **Error domain identifier** dAll error domains shall have a system-wide unique identifier that is represented as a 64-bit unsigned integer value.c

<span id="page-33-3"></span>**[SWS\_CORE\_00011]**{DRAFT} **AUTOSAR error domain range** dError domain identifiers where bit #63 is set to 1 and bit #62 is set to 0 are reserved for AUTOSAR-defined

<span id="page-33-6"></span>**[SWS\_CORE\_00016]**{DRAFT} **Vendor-defined error domain range** dError domain identifiers where the top 32 bits (i.e. bit #63..#32) are equal to 0xc000'0000 are reserved for vendor-specific error domains. Bits #31..#16 hold the vendor's numerical identifier, and bits #15..#0 can be used by each vendor for error domain identifiers.c

<span id="page-33-4"></span>**[SWS\_CORE\_00013] The Future error domain** dThere shall be an error domain ara::core::FutureErrorDomain for all errors originating from the interaction of the classes ara::core::Future and ara::core::Promise. It shall have the

<span id="page-33-5"></span>**[SWS\_CORE\_00014] The Core error domain** dThere shall be an error domain ara::core::CoreErrorDomain for errors originating from non-Future/Promise facilities of ara::core. It shall have the shortname Core and the identifier

An *async-signal-safe* function is one that can be safely called from within a POSIX

[\[7,](#page-6-10) The POSIX standard] defines a set of functions that are guaranteed to be asyncsignal-safe; all functions not on that list need to be assumed unsuitable to be called within a signal handler. This includes all ARA APIs, as it is not specified (and in general not possible to determine) which other functions (whether from POSIX or from other

Usage of any ARA API within a signal handler will result in undefined behavior of the

If a [Violation](#page-22-4) has been detected by the implementation of an API function, [\[SWS\\_CORE\\_00003\]](#page-23-2) mandates to abort this operation immediately. It allows two ways to do this; either by throwing certain kinds of exceptions (if the implementation supports

34 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

shortname Future and the identifier 0x8000'0000'0000'0013.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*[\(RS\\_AP\\_00130\)](#page-9-4)*

*[\(RS\\_AP\\_00130\)](#page-9-4)*

error domains.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

0x8000'0000'0000'0014.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

standards or implementations) are called within them.

C++ exceptions), or by calling [ara::core::Abort](#page-168-0).

application, unless otherwise specified.

<span id="page-33-1"></span>**7.2.3 Explicit Operation Abortion**

<span id="page-33-0"></span>**7.2.2 Async signal safety**

signal handler.

Calling [ara::core::Abort](#page-168-0) will result in an [Explicit Operation Abortion](#page-6-11), which usually leads to an Unexpected Termination as defined by [\[8\]](#page-7-0). This section

Like std::abort, calling [ara::core::Abort](#page-168-0) is meant to terminate the current process abnormally and immediately, without performing stack unwinding and without call-

<span id="page-34-1"></span>**[SWS\_CORE\_12402]**{DRAFT} **"Noreturn" property for Abort** dThe function [ara:-](#page-168-0)

<span id="page-34-2"></span>**[SWS\_CORE\_12403]**{DRAFT} **Logging of Explicit Operation Abortion** dUnless logging is deactivated for this Application, calling [ara::core::Abort](#page-168-0) shall result in a log message with FATAL severity, which shall contain the string that has been passed

<span id="page-34-4"></span>**[SWS\_CORE\_12407]**{DRAFT} **Thread-safety of Explicit Operation Abortion** dWhile a call to [ara::core::Abort](#page-168-0) is in progress, other calls to this function shall

[ara::core::Abort](#page-168-0) provides a means to add a "hook" into the system, by calling [ara::core::SetAbortHandler](#page-168-2), similar to the way std::atexit allows to install a callback for the std::exit mechanism. Unlike std::atexit, however, it is only

<span id="page-34-3"></span>**[SWS\_CORE\_12404]**{DRAFT} **AbortHandler invocation** dCalling [ara::core::-](#page-168-0) [Abort](#page-168-0) shall invoke the AbortHandler – if it has been set – after the log message as

This handler can be installed with [ara::core::SetAbortHandler](#page-168-2). It is invoked in turn when [ara::core::Abort](#page-168-0) is called, and it may perform arbitrary operations and

The use of non-local goto operations, including std::longjmp, is strongly discouraged and also expressively prohibited by MISRA, the AUTOSAR C++14 Coding Guide-

Similarly, deferring function return by entering an infinite loop is discouraged as well; [w](#page-22-4)hile this still leads to the desired outcome that the *operation* which caused a [Viola-](#page-22-4)

35 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

to the function as argument, being output via ara::log.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

possible to set exactly *one* handler with [ara::core::SetAbortHandler](#page-168-2).

then has these four principal choices for its final statements: it can either

• perform a non-local goto operation such as std::longjmp.

[:core::Abort](#page-168-0) shall not return to its caller.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

per [\[SWS\\_CORE\\_12403\]](#page-34-2) has been output.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

• defer function return by entering an infinite loop, or

defines the behavior of this mechanism.

block the calling threads.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-34-0"></span>**7.2.3.1 AbortHandler**

• terminate the process, or

• return from the function call, or

lines, and most other coding guidelines as well.

ing destructors of static objects.

[tion](#page-22-4) has been aborted, it will do so at the cost of "defunct'ing" the calling thread and risking the destabilization of the software, which already has encountered a [Viola-](#page-22-4)

An AbortHandler that terminates the process is strongly advised to do so by calling std::abort. This will make sure that the Unexpected Termination is properly

If the AbortHandler returns, or if no AbortHandler is defined at all, then the final

<span id="page-35-1"></span>**[SWS\_CORE\_12405]**{DRAFT} **Final action without AbortHandler** dIf there is no custom [ara::core::AbortHandler](#page-167-4) that has been installed with [ara::core:-](#page-168-2) [:SetAbortHandler](#page-168-2), then the implementation of [ara::core::Abort](#page-168-0) shall call

<span id="page-35-2"></span>**[SWS\_CORE\_12406]**{DRAFT} **Final action with a returning AbortHandler** dIf there is a custom [ara::core::AbortHandler](#page-167-4) that has been installed with [ara::core:-](#page-168-2) [:SetAbortHandler](#page-168-2) and it returns, then the implementation of [ara::core::Abort](#page-168-0)

In addition to the [ara::core::AbortHandler](#page-167-4), or alternatively to it, the application

The signal handler for SIGABRT has the same choices of actions as the [ara::core:-](#page-167-4) [:AbortHandler](#page-167-4): it can terminate the process, return from the function call, defer function return by entering an infinite loop, or perform a non-local goto operation. The same caveats as for the [ara::core::AbortHandler](#page-167-4) apply here: non-local goto

If the SIGABRT handler does not return, it should in general terminate abnormally with SIGABRT. To do this without entering an infinite loop, it should restore the default disposition of SIGABRT with std::signal(SIGABRT, SIG\_DFL) and then re-raise

This "second step" of influence that the SIGABRT handler provides allows applications that are already handling other synchronous signals such as SIGSEGV or SIGFPE to

36 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

can also influence this mechanism by installing a signal handler for SIGABRT.

seen by Execution Management as an Abnormal Termination as well.

action of [ara::core::Abort](#page-168-0) is to call std::abort.

std::abort().c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-35-0"></span>**7.2.3.2 SIGABRT handler**

treat SIGABRT the same way.

shall call std::abort().c*[\(RS\\_AP\\_00130\)](#page-9-4)*

operations and infinite loops should be avoided.

SIGABRT with e.g. std::raise(SIGABORT).

[tion](#page-22-4).

<span id="page-36-0"></span>**7.2.4 Advanced data types**

**7.2.4.1.1 InstanceSpecifier**

within ara::com based application code").

stanceSpecifier shall apply.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

throwing and non-throwing form.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-36-2"></span>**7.2.4.2 Types derived from the base C++ standard**

Instances of ara::core::InstanceSpecifier are used to identify service port prototype instances within the AUTOSAR meta-model and are therefore used in the ara::com API and elsewhere. A detailed description and background can be found in [\[9\]](#page-7-1) sections 6.1 ("Instance Identifiers") and 9.4.4 ("Usage of meta-model identifiers

ara::core::InstanceSpecifier can conceptually be understood to be a wrapper for a string representation of a valid meta-model path. It is designed to be either constructed from a string representation via a factory method ara::core::Instance-Specifier::Create, which provides an exception-free solution, or directly by using the constructor, which might throw an exception if the string representation is invalid.

<span id="page-36-4"></span>**[SWS\_CORE\_10200] Valid InstanceSpecifier representations** dThe content of a valid InstanceSpecifier consists of a "/"-separated list of model element names starting from an Executable to the respective PortPrototype to which the In-

<span id="page-36-5"></span>**[SWS\_CORE\_10201] Validation of meta-model paths** dThe construction mechanisms of class InstanceSpecifier shall reject meta-model paths that are syntactically invalid according to the syntax rules defined in [\[SWS\\_CORE\\_10200\]](#page-36-4).c*[\(RS\\_AP\\_-](#page-9-4)*

<span id="page-36-6"></span>**[SWS\_CORE\_10202] Construction of InstanceSpecifier objects** dAPIs for construction of InstanceSpecifier objects shall be available in both potentially-

In addition to AUTOSAR-devised data types, which are mentioned in the previous sections, the Adaptive Platform also contains a number of generic data types and helper

Some types are already contained in [\[5,](#page-6-8) the C++11 standard]; however, types with almost identical behavior are re-defined within the ara::core namespace. The reason for this is that the memory allocation behavior of the std:: types is often unsuitable for automotive purposes. Thus, the ara::core ones define their own memory allocation behavior, and perform some other necessary adaptions as well, including about

<span id="page-36-3"></span>**[SWS\_CORE\_00040]**{DRAFT} **Errors originating from C++ standard classes** dFor the classes in ara::core specified below in terms of the corresponding classes of the C++ standard, all functions that are specified by [\[5,](#page-6-8) the C++11 standard], [\[10,](#page-7-2) the

37 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<span id="page-36-1"></span>**7.2.4.1 AUTOSAR types**

*[00130\)](#page-9-4)*

functions.

the throwing of exceptions.

C++17 standard], or [\[11,](#page-7-3) the draft C++20 standard] to throw any exceptions, are instead

This section describes the [ara::core::Array](#page-109-5) type that represents a container

[ara::core::Array](#page-109-5) is an almost-equivalent of std::array, and most type proper-

• std::array::at has been omitted (in order to avoid mandatory exception han-

<span id="page-37-0"></span>**[SWS\_CORE\_11200]**{DRAFT} **Array base behavior** d[ara::core::Array](#page-109-5) and all its member functions and supporting constructs shall behave identical to those of header <array> from [\[4,](#page-6-7) the C++14 standard], except for the differences specified

The C++ std::chrono library defines a number of concepts and types for handling time and durations. One of these concepts is that of a "clock" which is able to create snapshots of specific "time points". When talking about clocks and time points, the three qualities *resolution*, *precision*, and *accuracy* are distinguished within this docu-

• The resolution relates to the smallest increment that can be expressed with

For clocks of the POSIX clock\_gettime API, the [resolution](#page-37-1) is implicitly defined as nanoseconds by the API's usage of struct timespec with its time-

<span id="page-37-2"></span>For C++ clocks of the std::chrono APIs, the [resolution](#page-37-1) is variable.

• The precision of a clock is the smallest time interval that its timer is able to measure. The [precision](#page-37-2) is implementation-defined and depends on the properties and capabilities of the physical machine as well as the operating system.

<span id="page-37-3"></span>• The accuracy of a clock is the relation between the reported value and the truth.

38 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

specified to be the cause of a [Violation](#page-22-4) when they do so.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

Examples for such data types are: Array, Vector, Map, and String.

ties of std::array apply to [ara::core::Array](#page-109-5) as well.

These differences to std::array are intended:

**7.2.4.2.1 Array**

dling)

which encapsulates fixed size arrays.

in this document.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

**7.2.4.2.2.1 Definitions of terms**

spec::tv\_nsec field.

<span id="page-37-1"></span>the clock's measurement data type.

**7.2.4.2.2 SteadyClock**

ment as follows:

<span id="page-38-2"></span>In addition to that, the epoch is an important property of a clock as well, as it defines the base of the time range that can originate from a clock. Clocks that measure calendar time often use "Unix time", which is given as number of seconds (without leap

Clocks that place more emphasis on high [precision](#page-37-2) often do not relate to calendar time at all, but generate timestamps as offsets from something like the power-up time

The C++ std::chrono library defines a number of standard clocks. Amongst these is std::chrono::steady\_clock, which represents a monotonic clock whose time

However, the C++ standard does not place any requirements on the [resolution](#page-37-1), [precision](#page-37-2), and [accuracy](#page-37-3) of this clock. The undefinedness of its [resolution](#page-37-1) can pose some difficulties for application programmers, but these can usually be solved by agreeing on a common – or minimum – [resolution](#page-37-1). The [precision](#page-37-2) and [ac](#page-37-3)[curacy](#page-37-3) are always dependent on the physical properties of the machine and of the

The Adaptive Platform defines [ara::core::SteadyClock](#page-151-3) as a std::chronocompatible clock with nanosecond [resolution](#page-37-1) and a std::int64\_t datatype. Its [precision](#page-37-2) and [accuracy](#page-37-3) are still implementation-defined and can be given as characteristic values of a concrete platform. Its [epoch](#page-38-2) is the power-up time of the ECU. With these properties, timestamps generated by [ara::core::SteadyClock](#page-151-3) will not

It is the standard clock of the Adaptive Platform and should be used for most timekeep-

The properties of [ara::core::SteadyClock](#page-151-3) imply that a type alias to std::chrono::steady\_clock is a conforming implementation of [ara::core:-](#page-151-3) [:SteadyClock](#page-151-3), if std::chrono::steady\_clock::period is equivalent to std::nano, and std::chrono::steady\_clock::rep is a 64-bit signed integer

<span id="page-38-0"></span>**[SWS\_CORE\_11800]**{DRAFT} **SteadyClock type requirements** dClass [ara::](#page-151-3) [core::SteadyClock](#page-151-3) shall meet the requirements of *TrivialClock* from [\[5,](#page-6-8) the C++11

<span id="page-38-1"></span>**[SWS\_CORE\_11801]**{DRAFT} **Epoch of SteadyClock** dThe [epoch](#page-38-2) of [ara::-](#page-151-3)

39 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[core::SteadyClock](#page-151-3) shall be the system start-up.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

seconds) since the "Unix Epoch", which is 1970-01-01, 00:00:00 UTC.

**7.2.4.2.2.2 Clocks in the Adaptive Platform**

points are strictly increasing with a fixed interval.

overflow until 292 years after its [epoch](#page-38-2).

type such as std::int64\_t.

standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

of the system.

operating system.

ing purposes.

<span id="page-39-0"></span>**7.2.4.3 Types derived from newer C++ standards**

they are necessary for certain constructs of the Manifest.

<span id="page-39-8"></span>**7.2.4.3.1 ara::core::Byte**

fined Behavior.

1.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

type distinct from any other type.

based implementation with only C++11 means.

These types have been defined in or proposed for a newer C++ standard, and the Adaptive Platform includes them into the ara::core namespace, usually because

ara::core::Byte is a type that is able to hold a "byte" of the machine. It is an own

The definitions of this section have been carefully set up in a way to make std::byte from [\[10,](#page-7-2) the C++17 standard] a conforming implementation, but also allow a class-

Unlike std::byte from [\[10,](#page-7-2) the C++17 standard], it is implementation-defined whether ara::core::Byte can be used for type aliasing without triggering Unde-

<span id="page-39-1"></span>**[SWS\_CORE\_10100] Type property of ara::core::Byte** dThe type ara:- :core::Byte shall not be an integral type. In particular, the value std::is\_integral<ara::core::Byte>::value shall be 0.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-39-2"></span>**[SWS\_CORE\_10101] Size of type ara::core::Byte** dThe size (in bytes) of an instance of type ara::core::Byte (determined with sizeof(ara::core::Byte)) shall be

<span id="page-39-3"></span>**[SWS\_CORE\_10102] Value range of type ara::core::Byte** dThe value of an instance of type ara::core::Byte shall be constrained to the range

<span id="page-39-4"></span>**[SWS\_CORE\_10103] Creation of ara::core::Byte instances** dAn instance of type ara::core::Byte shall be creatable from an integral type with brace-initialization syntax. This initialization shall also be possible when called in a constant expression. If the initializer value is outside the value range of type ara::core::Byte (see

<span id="page-39-5"></span>**[SWS\_CORE\_10104] Default-constructed ara::core::Byte instances** dAn instance of type ara::core::Byte shall be constructible without giving an initializer value. Such a variable definition shall incur no runtime cost, and the value of the instance

<span id="page-39-6"></span>**[SWS\_CORE\_10105] Destructor of type ara::core::Byte** dThe destructor of type

<span id="page-39-7"></span>**[SWS\_CORE\_10106] Implicit conversion from other types** dThe type ara:: core::Byte shall not be implicitly convertible from any other type.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

40 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[0..std::numeric\_limits<unsigned char>::max()].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

[\[SWS\\_CORE\\_10102\]](#page-39-3)), the behavior is undefined.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

shall have indeterminate content.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

ara::core::Byte shall be trivial.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

Examples for such data types are: Optional, StringView, Span, and Variant.

<span id="page-40-0"></span>**[SWS\_CORE\_10107] Implicit conversion to other types** dThe type ara::core:- :Byte shall allow no implicit conversion to any other type, including bool.c*[\(RS\\_AP\\_-](#page-9-4)*

<span id="page-40-1"></span>**[SWS\_CORE\_10108] Conversion to unsigned char** dThe type ara::core::Byte shall allow conversion to unsigned char with a static\_cast<> expression. This conversion shall also be possible when called in a constant expression.c*[\(RS\\_AP\\_-](#page-9-4)*

<span id="page-40-2"></span>**[SWS\_CORE\_10109] Equality comparison for ara::core::Byte** dThe type ara:: core::Byte shall be comparable for equality with other instances of type ara:: core::Byte. This comparison shall also be possible when called in a constant ex-

<span id="page-40-3"></span>**[SWS\_CORE\_10110] Non-equality comparison for ara::core::Byte** dThe type ara::core::Byte shall be comparable for non-equality with other instances of type ara::core::Byte. This comparison shall also be possible when called in a constant

41 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*[00130\)](#page-9-4)*

*[00130\)](#page-9-4)*

pression.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

expression.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-41-0"></span>**8 API specification**

<span id="page-41-1"></span>**8.1 C++ language binding**

<span id="page-41-2"></span>**8.1.1 ErrorDomain data type**

<span id="page-41-3"></span>**[SWS\_CORE\_00110]**{DRAFT} d

*Scope:* namespace ara::core

<span id="page-41-4"></span>**[SWS\_CORE\_00121]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Syntax:* using IdType = std::uint64\_t; *Header file:* #include "ara/core/error\_domain.h"

*Description:* Alias type for a unique ErrorDomain identifier type .

*Kind:* type alias *Symbol:* IdType

*Derived from:* std::uint64\_t

<span id="page-41-5"></span>**[SWS\_CORE\_00122]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Kind:* type alias *Symbol:* CodeType

*Syntax:* class ErrorDomain {...}; *Header file:* #include "ara/core/error\_domain.h" *Description:* Encapsulation of an error domain.

*Kind:* class *Symbol:* ErrorDomain

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

class for error domain implementations.

symbols have public visibility unless otherwise noted.

All symbols described in this chapter reside within the namespace ara::core. All

This section describes the ara::core::ErrorDomain type that constitutes a base

mapping of such error code values to textual representations.

5

42 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

An error domain is the controlling entity for ErrorCode's error code values, and defines the

This class is a literal type, and subclasses are strongly advised to be literal types as well.

4

*Derived from:* std::int32\_t

<span id="page-42-0"></span>**[SWS\_CORE\_00123]**{DRAFT} d

<span id="page-42-1"></span>**[SWS\_CORE\_00131]**{DRAFT} d

<span id="page-42-2"></span>**[SWS\_CORE\_00132]**{DRAFT} d

<span id="page-42-3"></span>**[SWS\_CORE\_00135]**{DRAFT} d

*Kind:* function

*Kind:* function

*Scope:* class ara::core::ErrorDomain *Derived from:* <implementation-defined>

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* ErrorDomain(const ErrorDomain &) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy construction shall be disabled. .

*Symbol:* ErrorDomain(ErrorDomain &&) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move construction shall be disabled. .

*Syntax:* ErrorDomain (ErrorDomain &&)=delete;

43 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Alias type for vendor-specific supplementary data .

*Syntax:* ErrorDomain (const ErrorDomain &)=delete;

*Kind:* type alias *Symbol:* SupportDataType

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* using CodeType = std::int32\_t; *Header file:* #include "ara/core/error\_domain.h"

*Description:* Alias type for a domain-specific error code value .

*Syntax:* using SupportDataType = <implementation-defined>;

*Kind:* function

*Visibility:* protected

*Exception Safety:* noexcept

<span id="page-43-2"></span>**[SWS\_CORE\_00136]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Syntax:* ~ErrorDomain ()=default; *Header file:* #include "ara/core/error\_domain.h"

*Symbol:* operator=(const ErrorDomain &) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy assignment shall be disabled. .

*Kind:* function *Symbol:* ~ErrorDomain()

*Visibility:* protected

*Description:* Destructor.

<span id="page-43-0"></span>**[SWS\_CORE\_00133]**{DRAFT} d

<span id="page-43-1"></span>**[SWS\_CORE\_00134]**{DRAFT} d

*Symbol:* operator=(ErrorDomain &&) *Scope:* class ara::core::ErrorDomain

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* ErrorDomain(IdType id) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Description:* Construct a new instance with the given identifier.

*Syntax:* explicit constexpr ErrorDomain (IdType id) noexcept; *Parameters (in):* id the unique identifier

Identifiers are expected to be system-wide unique.

virtual functions, no polymorphic destruction is needed.

*Syntax:* ErrorDomain& operator= (const ErrorDomain &)=delete;

*Syntax:* ErrorDomain& operator= (ErrorDomain &&)=delete;

5

44 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

This dtor is non-virtual (and trivial) so that this class can be a literal type. While this class has

4

*Syntax:* constexpr bool operator== (const ErrorDomain &other) const noexcept;

*Syntax:* constexpr bool operator!= (const ErrorDomain &other) const noexcept;

*Return value:* bool true if other is not equal to \*this, false otherwise

5

45 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

Two ErrorDomain instances compare equal when their identifiers (returned by Id()) are equal.

*Return value:* bool true if other is equal to \*this, false otherwise

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move assignment shall be disabled. .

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

*Scope:* class ara::core::ErrorDomain

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-44-0"></span>**[SWS\_CORE\_00137]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-44-1"></span>**[SWS\_CORE\_00138]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-44-2"></span>**[SWS\_CORE\_00151]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Kind:* function *Symbol:* Id()

*Exception Safety:* noexcept

4

*Return value:* const char \* the name as a null-terminated string, never nullptr

*Syntax:* virtual const char\* Message (CodeType errorCode) const noexcept=0;

*Return value:* const char \* the text as a null-terminated string, never nullptr

*Syntax:* virtual void ThrowAsException (const ErrorCode &errorCode) const

5

46 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* errorCode the domain-specific error code

The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

It is a Violation if the errorCode did not originate from this error domain, and thus be subject to

The returned pointer remains owned by the ErrorDomain subclass and shall not be freed by

*Description:* Return the unique domain identifier.

<span id="page-45-0"></span>**[SWS\_CORE\_00152]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the name of this error domain.

*Symbol:* Message(CodeType errorCode) *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

clients.

*Description:* Return a textual representation of the given error code.

SWS\_CORE\_00003.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

noexcept(false)=0; *Parameters (in):* errorCode the ErrorCode

*Syntax:* virtual const char\* Name () const noexcept=0;

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

<span id="page-45-1"></span>**[SWS\_CORE\_00153]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-45-2"></span>**[SWS\_CORE\_00154]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

4

This section describes the ara::core::ErrorCode type which holds a domain-

*Symbol:* ErrorCode(EnumT e, ErrorDomain::SupportDataType data=ErrorDomain::SupportDataType())

Domain::SupportDataType()) noexcept;

*Parameters (in):* e a domain-specific error code value

*Template param:* EnumT an enum type that contains error code values

47 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

The thrown exception will contain the given ErrorCode.

This function will determine the appropriate exception type for the given ErrorCode and throw it.

An ErrorCode contains a raw error code value and an error domain. The raw error code value is

constexpr ErrorCode (EnumT e, ErrorDomain::SupportDataType data=Error

data optional vendor-specific supplementary error context data

This constructor does not participate in overload resolution unless EnumT is an enum type.

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

specific error.

*Exception Safety:* noexcept(false)

<span id="page-46-0"></span>**8.1.2 ErrorCode data type**

<span id="page-46-1"></span>**[SWS\_CORE\_00501]**{DRAFT} d

*Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130,](#page-9-4) [RS\\_AP\\_00140\)](#page-18-2)*

<span id="page-46-2"></span>**[SWS\_CORE\_00512]**{DRAFT} d

*Scope:* class ara::core::ErrorCode *Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-46-3"></span>**[SWS\_CORE\_00513]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* class ErrorCode final {...}; *Header file:* #include "ara/core/error\_code.h" *Description:* Encapsulation of an error code.

specific to this error domain.

*Kind:* class *Symbol:* ErrorCode

*Header file:* #include "ara/core/error\_domain.h" *Description:* Throw the given error as exception.

*Symbol:* ErrorCode(ErrorDomain::CodeType value, const ErrorDomain &domain, ErrorDomain::Support

*Syntax:* constexpr ErrorCode (ErrorDomain::CodeType value, const ErrorDomain

&domain, ErrorDomain::SupportDataType data=ErrorDomain::SupportData

data optional vendor-specific supplementary error context data

value a domain-specific error code value domain the ErrorDomain associated with value

DataType data=ErrorDomain::SupportDataType())

*Syntax:* constexpr ErrorDomain::CodeType Value () const noexcept;

*Syntax:* constexpr const ErrorDomain& Domain () const noexcept;

48 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* const ErrorDomain & the ErrorDomain

*Description:* Return the domain with which this ErrorCode is associated.

*Return value:* ErrorDomain::CodeType the raw error code value

*Kind:* function

*Exception Safety:* noexcept

<span id="page-47-0"></span>**[SWS\_CORE\_00514]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the raw error code value.

*Kind:* function *Symbol:* Value()

*Exception Safety:* noexcept

<span id="page-47-1"></span>**[SWS\_CORE\_00515]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Kind:* function *Symbol:* Domain()

*Exception Safety:* noexcept

<span id="page-47-2"></span>**[SWS\_CORE\_00516]**{DRAFT} d

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

Type()) noexcept;

*Description:* Construct a new ErrorCode instance with parameters.

*Kind:* function *Symbol:* SupportData()

*Exception Safety:* noexcept

<span id="page-48-1"></span>**[SWS\_CORE\_00518]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Kind:* function *Symbol:* Message()

*Exception Safety:* noexcept

<span id="page-48-2"></span>**[SWS\_CORE\_00519]**{DRAFT} d

*Symbol:* ThrowAsException() *Scope:* class ara::core::ErrorCode

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Description:* Return the supplementary error context data.

*Syntax:* StringView Message () const noexcept;

*Description:* Return a textual representation of this ErrorCode.

*Syntax:* void ThrowAsException () const;

*Header file:* #include "ara/core/error\_code.h" *Description:* Throw this error as exception.

<span id="page-48-0"></span>**8.1.2.1 ErrorCode global operators**

<span id="page-48-3"></span>**[SWS\_CORE\_00571]**{DRAFT} d

*Return value:* StringView the error message text

thrown exception will contain this ErrorCode.

49 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* constexpr ErrorDomain::SupportDataType SupportData () const noexcept;

The underlying type and the meaning of the returned value are implementation-defined.

This function will determine the appropriate exception type for this ErrorCode and throw it. The

*Return value:* ErrorDomain::SupportDataType the supplementary error context data

*Kind:* function

*Exception Safety:* noexcept

<span id="page-49-1"></span>**[SWS\_CORE\_00572]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-49-0"></span>**8.1.3 Exception data type**

<span id="page-49-2"></span>**[SWS\_CORE\_00601]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core

*Symbol:* operator==(const ErrorCode &lhs, const ErrorCode &rhs)

*Symbol:* operator!=(const ErrorCode &lhs, const ErrorCode &rhs)

type for all exception types defined by the Adaptive Platform.

noexcept;

*Header file:* #include "ara/core/error\_code.h" *Description:* Global operator!= for ErrorCode.

noexcept;

*Header file:* #include "ara/core/error\_code.h" *Description:* Global operator== for ErrorCode.

*Syntax:* constexpr bool operator== (const ErrorCode &lhs, const ErrorCode &rhs)

are equal. The result of SupportData() is not considered for equality.

*Syntax:* constexpr bool operator!= (const ErrorCode &lhs, const ErrorCode &rhs)

*Return value:* bool true if the two instances compare not equal, false

are equal. The result of SupportData() is not considered for equality.

This section describes the ara::core::Exception type that constitutes the base

50 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare equal, false

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

*Parameters (in):* lhs the left hand side of the comparison

*Kind:* class *Symbol:* Exception

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core *Base class:* std::exception

<span id="page-50-0"></span>**[SWS\_CORE\_00611]**{DRAFT} d

*Symbol:* Exception(ErrorCode err) *Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-50-1"></span>**[SWS\_CORE\_00612]**{DRAFT} d

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h" *Description:* Return the explanatory string.

*Kind:* function *Symbol:* what()

*Exception Safety:* noexcept

<span id="page-50-2"></span>**[SWS\_CORE\_00613]**{DRAFT} d

*Scope:* class ara::core::Exception

*Kind:* function *Symbol:* Error()

*Header file:* #include "ara/core/exception.h"

*Description:* Base type for all AUTOSAR exception types.

*Syntax:* class Exception : public exception {...};

*Syntax:* explicit Exception (ErrorCode err) noexcept; *Parameters (in):* err the ErrorCode

*Description:* Construct a new Exception object with a specific ErrorCode.

*Syntax:* const char\* what () const noexcept override; *Return value:* const char \* a null-terminated string

*Syntax:* const ErrorCode& Error () const noexcept;

This function overrides the virtual function std::exception::what. All guarantees about the lifetime of the returned pointer that are given for std::exception::what are preserved.

5

51 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

4

This function is "protected" in order to prevent some opportunities for accidental slicing.

This section describes the ara::core::Result<T, E> type (and its specialization

typename E = ErrorCode the type of error

52 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* const ErrorCode & reference to the embedded ErrorCode

*Description:* Return the embedded ErrorCode that was given to the constructor.

*Syntax:* Exception& operator= (Exception const &other); *Parameters (in):* other the other instance

for T=void) that contains a value of type T or an error of type E.

*Syntax:* template <typename T, typename E = ErrorCode> class Result final {...}; *Template param:* typename T the type of value

*Description:* This class is a type that contains either a value or an error.

*Return value:* Exception & \*this

*Exception Safety:* noexcept

<span id="page-51-1"></span>**[SWS\_CORE\_00614]**{DRAFT} d

*Kind:* function

*Visibility:* protected

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-51-0"></span>**8.1.4 Result data type**

*Kind:* class *Symbol:* Result

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-51-2"></span>**[SWS\_CORE\_00701]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-51-3"></span>**[SWS\_CORE\_00711]**{DRAFT} d

*Header file:* #include "ara/core/exception.h"

*Symbol:* operator=(Exception const &other)

*Header file:* #include "ara/core/exception.h" *Description:* Copy assign from another instance.

*Scope:* class ara::core::Exception

*Kind:* type alias *Symbol:* value\_type

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Result

<span id="page-52-0"></span>**[SWS\_CORE\_00712]**{DRAFT} d

*Scope:* class ara::core::Result

<span id="page-52-1"></span>**[SWS\_CORE\_00721]**{DRAFT} d

*Symbol:* Result(const T &t) *Scope:* class ara::core::Result *Syntax:* Result (const T &t);

<span id="page-52-2"></span>**[SWS\_CORE\_00722]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* Result (T &&t);

*Header file:* #include "ara/core/result.h"

<span id="page-52-3"></span>**[SWS\_CORE\_00723]**{DRAFT} d

*Kind:* function *Symbol:* Result(T &&t)

*Header file:* #include "ara/core/result.h"

*Parameters (in):* t the value to put into the Result

*Parameters (in):* t the value to put into the Result

53 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Construct a new Result from the specified value (given as rvalue).

*Description:* Construct a new Result from the specified value (given as lvalue).

*Kind:* function

*Syntax:* using error\_type = E; *Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

*Kind:* type alias *Symbol:* error\_type

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* using value\_type = T; *Header file:* #include "ara/core/result.h" *Description:* Type alias for the type T of values .

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* Result(const E &e) *Scope:* class ara::core::Result

<span id="page-53-0"></span>**[SWS\_CORE\_00724]**{DRAFT} d

*Kind:* function *Symbol:* Result(E &&e) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Syntax:* explicit Result (E &&e);

*Header file:* #include "ara/core/result.h"

*Symbol:* Result(const Result &other) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-53-2"></span>**[SWS\_CORE\_00726]**{DRAFT} d

*Symbol:* Result(Result &&other) *Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

*Kind:* function

*Syntax:* Result (const Result &other);

<span id="page-53-1"></span>**[SWS\_CORE\_00725]**{DRAFT} d

*Kind:* function

*Syntax:* explicit Result (const E &e);

*Parameters (in):* e the error to put into the Result

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

*Syntax:* Result (Result &&other) noexcept(std::is\_nothrow\_move\_constructible< T

5

54 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

>::value &&std::is\_nothrow\_move\_constructible< E >::value);

*Description:* Copy-construct a new Result from another instance.

*Description:* Construct a new Result from the specified error (given as lvalue).

4

This destructor is trivial if std::is\_trivially\_destructible<T>::value && std::is\_trivially\_

*Description:* Move-construct a new Result from another instance.

destructible<E>::value is true.

*Syntax:* static Result FromValue (const T &t);

*Syntax:* static Result FromValue (T &&t);

*Description:* Build a new Result from the specified value (given as lvalue).

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

55 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Build a new Result from the specified value (given as rvalue).

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-54-0"></span>**[SWS\_CORE\_00727]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* ~Result ();

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* ~Result()

*Description:* Destructor.

<span id="page-54-1"></span>**[SWS\_CORE\_00731]**{DRAFT} d

*Symbol:* FromValue(const T &t) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-54-2"></span>**[SWS\_CORE\_00732]**{DRAFT} d

*Symbol:* FromValue(T &&t) *Scope:* class ara::core::Result

<span id="page-54-3"></span>**[SWS\_CORE\_00733]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* FromValue(Args &&... args) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-55-0"></span>**[SWS\_CORE\_00734]**{DRAFT} d

*Symbol:* FromError(const E &e) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-55-1"></span>**[SWS\_CORE\_00735]**{DRAFT} d

*Symbol:* FromError(E &&e) *Scope:* class ara::core::Result

<span id="page-55-2"></span>**[SWS\_CORE\_00736]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Syntax:* static Result FromError (const E &e);

*Syntax:* static Result FromError (E &&e);

*Description:* Build a new Result from the specified error (given as lvalue).

*Kind:* function

*Syntax:* template <typename... Args>

static Result FromValue (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Build a new Result from a value that is constructed in-place from the given arguments.

This function shall not participate in overload resolution unless: std::is\_constructible<T, Args&&...>::value is true, and the first type of the expanded parameter pack is not T, and the

first type of the expanded parameter pack is not a specialization of Result

*Return value:* Result a Result that contains a value

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

56 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Build a new Result from the specified error (given as rvalue).

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*()*

*Symbol:* FromError(Args &&... args) *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-56-2"></span>**[SWS\_CORE\_00741]**{DRAFT} d

*Symbol:* operator=(const Result &other)

*Syntax:* Result& operator= (const Result &other); *Parameters (in):* other the other instance

*Description:* Copy-assign another Result to this instance.

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* operator=(Result &&other) *Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-56-1"></span>**[SWS\_CORE\_00743]**{DRAFT} d

<span id="page-56-0"></span>**[SWS\_CORE\_00742]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

*Syntax:* template <typename... Args>

static Result FromError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result & \*this, containing the contents of other

*Syntax:* Result& operator= (Result &&other) noexcept(std::is\_nothrow\_move\_

57 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

nothrow\_move\_assignable< E >::value);

*Return value:* Result & \*this, containing the contents of other

*Parameters (in):* other the other instance

*Description:* Move-assign another Result to this instance.

constructible< T >::value &&std::is\_nothrow\_move\_assignable< T >::value &&std::is\_nothrow\_move\_constructible< E >::value &&std::is\_

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

first type of the expanded parameter pack is not a specialization of Result

*Return value:* Result a Result that contains an error

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* EmplaceValue(Args &&... args)

*Syntax:* template <typename... Args>

void EmplaceValue (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Syntax:* void Swap (Result &other) noexcept(std::is\_nothrow\_move\_constructible<

58 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

assignable< E >::value); *Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

T >::value &&std::is\_nothrow\_move\_assignable< T >::value &&std::is\_ nothrow\_move\_constructible< E >::value &&std::is\_nothrow\_move\_

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* EmplaceError(Args &&... args)

*Syntax:* template <typename... Args>

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-57-1"></span>**[SWS\_CORE\_00745]**{DRAFT} d

*Symbol:* Swap(Result &other) *Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-57-2"></span>**[SWS\_CORE\_00751]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-57-0"></span>**[SWS\_CORE\_00744]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function *Symbol:* HasValue()

*Exception Safety:* noexcept

<span id="page-58-0"></span>**[SWS\_CORE\_00752]**{DRAFT} d

*Kind:* function *Symbol:* operator bool() *Scope:* class ara::core::Result

*Exception Safety:* noexcept

<span id="page-58-1"></span>**[SWS\_CORE\_00753]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-58-2"></span>**[SWS\_CORE\_00759]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* T&& operator\* () &&;

*Kind:* function *Symbol:* operator\*()

*Kind:* function *Symbol:* operator\*()

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Syntax:* const T& operator\* () const &;

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Syntax:* bool HasValue () const noexcept;

*Description:* Check whether \*this contains a value.

*Syntax:* explicit operator bool () const noexcept;

*Return value:* bool true if \*this contains a value, false otherwise

*Return value:* bool true if \*this contains a value, false otherwise

*Return value:* const T & a const\_reference to the contained value

*Return value:* T && an rvalue reference to the contained value

5

59 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

This function's behavior is undefined if \*this does not contain a value.

4

This function's behavior is undefined if \*this does not contain a value.

This function's behavior is undefined if \*this does not contain a value.

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-59-0"></span>**[SWS\_CORE\_00754]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-59-1"></span>**[SWS\_CORE\_00755]**{DRAFT} d

*Scope:* class ara::core::Result

<span id="page-59-2"></span>**[SWS\_CORE\_00756]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* T&& Value () &&;

<span id="page-59-3"></span>**[SWS\_CORE\_00757]**{DRAFT} d

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Kind:* function *Symbol:* Value()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Syntax:* const T& Value () const &;

*Kind:* function *Symbol:* Value()

*Syntax:* const T\* operator-> () const;

*Return value:* const T \* a pointer to the contained value

*Return value:* const T & a const reference to the contained value

*Return value:* T && an rvalue reference to the contained value

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain a value.

60 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function *Symbol:* operator->()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function *Symbol:* Error()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Result

<span id="page-60-0"></span>**[SWS\_CORE\_00758]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* E&& Error () &&;

<span id="page-60-1"></span>**[SWS\_CORE\_00770]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-60-2"></span>**[SWS\_CORE\_00771]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* Optional<T> Ok () &&;

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* Ok()

*Syntax:* Optional<T> Ok () const &;

*Description:* Return the contained value as an Optional.

*Kind:* function *Symbol:* Ok()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Kind:* function *Symbol:* Error()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Syntax:* const E& Error () const &;

*Return value:* const E & a const reference to the contained error

*Return value:* E && an rvalue reference to the contained error

*Return value:* Optional< T > an Optional with the value, if present

*Return value:* Optional< T > an Optional with the value, if present

5

61 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

4

*Return value:* Optional< E > an Optional with the error, if present

*Return value:* Optional< E > an Optional with the error, if present

T ValueOr (U &&defaultValue) const &;

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

62 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

*Template param:* U the type of defaultValue

*Return value:* T the value

*Description:* Return the contained value or the given default value.

cast'd to T.

*Description:* Return the contained value as an Optional.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-61-2"></span>**[SWS\_CORE\_00772]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-61-3"></span>**[SWS\_CORE\_00773]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* Optional<E> Err () &&;

*Header file:* #include "ara/core/result.h"

*Symbol:* ValueOr(U &&defaultValue) *Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-61-1"></span>**[SWS\_CORE\_00762]**{DRAFT} d

<span id="page-61-0"></span>**[SWS\_CORE\_00761]**{DRAFT} d

*Kind:* function

*Description:* Return the contained error as an Optional.

*Kind:* function *Symbol:* Err()

*Syntax:* Optional<E> Err () const &;

*Description:* Return the contained error as an Optional.

*Kind:* function *Symbol:* Err()

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* ValueOr(U &&defaultValue) *Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-62-0"></span>**[SWS\_CORE\_00763]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-62-1"></span>**[SWS\_CORE\_00764]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-62-2"></span>**[SWS\_CORE\_00765]**{DRAFT} d

*Kind:* function

*Kind:* function

T ValueOr (U &&defaultValue) &&; *Template param:* U the type of defaultValue

E ErrorOr (G &&defaultError) const &;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

*Template param:* G the type of defaultError

E ErrorOr (G &&defaultError) &&; *Template param:* G the type of defaultError

*Parameters (in):* defaultError the error to use if \*this does not contain an error

63 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* E the error

*Description:* Return the contained error or the given default error.

*Return value:* E the error

*Description:* Return the contained error or the given default error.

error is returned, static\_cast'd to E.

cast'd to E.

*Return value:* T the value

*Description:* Return the contained value or the given default value.

cast'd to T.

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* CheckError(G &&error) *Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

<span id="page-63-2"></span>**[SWS\_CORE\_00769]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

<span id="page-63-1"></span>**[SWS\_CORE\_00767]**{DRAFT} d

*Kind:* function *Symbol:* ValueOrThrow() *Scope:* class ara::core::Result

<span id="page-63-0"></span>**[SWS\_CORE\_00766]**{DRAFT} d

*Kind:* function *Symbol:* ValueOrThrow() *Scope:* class ara::core::Result

bool CheckError (G &&error) const; *Template param:* G the type of the error argument error

*Return value:* bool true if \*this contains an error that is equivalent to the

given error, false otherwise

This call compares the argument error, static\_cast'd to E, with the return value from Error().

error

This function does not participate in overload resolution when the compiler toolchain does not

error

This function does not participate in overload resolution when the compiler toolchain does not

*Parameters (in):* error the error to check

*Syntax:* const T& ValueOrThrow () const &noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Syntax:* T&& ValueOrThrow () &&noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Return value:* const T & a const reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

*Return value:* T && an rvalue reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

64 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Return whether this instance contains the given error.

*Kind:* function *Symbol:* Resolve(F &&f) *Scope:* class ara::core::Result *Syntax:* template <typename F>

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

plate:

where the type T is "void".

• operator->

T Resolve (F &&f) const; *Template param:* F the type of the Callable f

*Description:* Return the contained value or return the result of a function call.

If \*this contains a value, it is returned. Otherwise, the specified callable is invoked and its return

value which is to be compatible to type T is returned from this function. The Callable is expected to be compatible to this interface: T f(const E&);

auto Bind (F &&f) const -> <see below>;

*Return value:* <see below> a new Result instance of the possibly transformed

*Description:* Apply the given Callable to the value of this instance, and return a new Result with the result of

This section defines the interface of the ara::core::Result template specialization

This specialization omits these member functions that are defined in the generic tem-

65 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

directly, where XXX can be any type that is suitable for use by class Result.

type

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(const T&); XXX f(const T&); meaning that the Callable either returns a Result<XXX> or a XXX

The return type of this function is decltype(f(Value())) for a template argument F that returns a Result type, and it is Result<decltype(f(Value())), E> for a template argument F that does not

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

return a Result type.

<span id="page-64-0"></span>**8.1.4.1 Result<void, E> template specialization**

*Parameters (in):* f the Callable *Return value:* T the value

*Header file:* #include "ara/core/result.h"

<span id="page-64-1"></span>**[SWS\_CORE\_00768]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

the call.

*Kind:* function *Symbol:* Bind(F &&f)

In addition, a number of function overloads collapse to a single, no-argument one.

class Result< void, E > final {...};

*Description:* Type alias for the type T of values, always "void" for this specialization .

66 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Template param:* typename E the type of error

*Description:* Specialization of class Result for "void" values.

• Bind

<span id="page-65-0"></span>**[SWS\_CORE\_00801]**{DRAFT} d

*Symbol:* Result< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

<span id="page-65-1"></span>**[SWS\_CORE\_00811]**{DRAFT} d

<span id="page-65-2"></span>**[SWS\_CORE\_00812]**{DRAFT} d

<span id="page-65-3"></span>**[SWS\_CORE\_00821]**{DRAFT} d

*Kind:* type alias *Symbol:* error\_type

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* type alias *Symbol:* value\_type

*Derived from:* void

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Syntax:* using value\_type = void; *Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Syntax:* using error\_type = E; *Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function *Symbol:* Result()

*Exception Safety:* noexcept

<span id="page-66-0"></span>**[SWS\_CORE\_00823]**{DRAFT} d

*Symbol:* Result(const E &e)

<span id="page-66-1"></span>**[SWS\_CORE\_00824]**{DRAFT} d

*Kind:* function *Symbol:* Result(E &&e)

*Scope:* class ara::core::Result< void, E > *Syntax:* explicit Result (const E &e);

*Scope:* class ara::core::Result< void, E > *Syntax:* explicit Result (E &&e);

*Header file:* #include "ara/core/result.h"

*Symbol:* Result(const Result &other) *Scope:* class ara::core::Result< void, E > *Syntax:* Result (const Result &other);

*Header file:* #include "ara/core/result.h"

<span id="page-66-3"></span>**[SWS\_CORE\_00826]**{DRAFT} d

<span id="page-66-2"></span>**[SWS\_CORE\_00825]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Parameters (in):* e the error to put into the Result

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Parameters (in):* other the other instance

67 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Copy-construct a new Result from another instance.

*Description:* Construct a new Result from the specified error (given as lvalue).

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Result< void, E > *Syntax:* Result () noexcept;

*Description:* Construct a new Result with a "void" value.

*Header file:* #include "ara/core/result.h"

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* Result(Result &&other)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-67-0"></span>**[SWS\_CORE\_00827]**{DRAFT} d

*Syntax:* ~Result ();

<span id="page-67-1"></span>**[SWS\_CORE\_00831]**{DRAFT} d

*Kind:* function *Symbol:* FromValue()

*Exception Safety:* noexcept

<span id="page-67-2"></span>**[SWS\_CORE\_00834]**{DRAFT} d

*Symbol:* FromError(const E &e)

*Scope:* class ara::core::Result< void, E >

*Syntax:* static Result FromError (const E &e);

*Parameters (in):* e the error to put into the Result

5

68 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function

*Description:* Destructor.

*Kind:* function *Symbol:* ~Result()

*Scope:* class ara::core::Result< void, E >

*Scope:* class ara::core::Result< void, E >

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Description:* Build a new Result with "void" as value.

*Syntax:* static Result FromValue () noexcept;

*Return value:* Result a Result that contains a "void" value

*Header file:* #include "ara/core/result.h"

>::value);

*Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Syntax:* Result (Result &&other) noexcept(std::is\_nothrow\_move\_constructible< E

This destructor is trivial if std::is\_trivially\_destructible<E>::value is true.

4

*Return value:* Result a Result that contains the error e

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

static Result FromError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the parameter pack used for constructing the error

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

first type of the expanded parameter pack is not a specialization of Result

5

69 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* Result a Result that contains an error

*Description:* Build a new Result from the specified error (given as rvalue).

*Description:* Build a new Result from the specified error (given as lvalue).

*Header file:* #include "ara/core/result.h"

<span id="page-68-0"></span>**[SWS\_CORE\_00835]**{DRAFT} d

*Symbol:* FromError(E &&e)

<span id="page-68-1"></span>**[SWS\_CORE\_00836]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Symbol:* FromError(Args &&... args) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

<span id="page-68-2"></span>**[SWS\_CORE\_00841]**{DRAFT} d

*Symbol:* operator=(const Result &other) *Scope:* class ara::core::Result< void, E >

*Syntax:* Result& operator= (const Result &other); *Parameters (in):* other the other instance

*Kind:* function

*Syntax:* static Result FromError (E &&e);

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

4

*Return value:* Result & \*this, containing the contents of other

*Syntax:* Result& operator= (Result &&other) noexcept(std::is\_nothrow\_move\_

void EmplaceValue (Args &&... args) noexcept; *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&... args);

5

70 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* Result & \*this, containing the contents of other

constructible< E >::value &&std::is\_nothrow\_move\_assignable< E

*Header file:* #include "ara/core/result.h"

*Symbol:* operator=(Result &&other) *Scope:* class ara::core::Result< void, E >

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-69-1"></span>**[SWS\_CORE\_00843]**{DRAFT} d

*Symbol:* EmplaceValue(Args &&... args) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

*Symbol:* EmplaceError(Args &&... args) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

<span id="page-69-2"></span>**[SWS\_CORE\_00844]**{DRAFT} d

*Kind:* function

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-69-0"></span>**[SWS\_CORE\_00842]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*()*

*Description:* Copy-assign another Result to this instance.

>::value);

*Description:* Move-assign another Result to this instance.

*Parameters (in):* other the other instance

4

*Syntax:* void Swap (Result &other) noexcept(std::is\_nothrow\_move\_constructible<

*Return value:* bool true if \*this contains a value, false otherwise

*Return value:* bool true if \*this contains a value, false otherwise

5

71 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

E >::value &&std::is\_nothrow\_move\_assignable< E >::value);

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Header file:* #include "ara/core/result.h"

<span id="page-70-0"></span>**[SWS\_CORE\_00845]**{DRAFT} d

*Symbol:* Swap(Result &other)

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-70-1"></span>**[SWS\_CORE\_00851]**{DRAFT} d

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Syntax:* bool HasValue () const noexcept;

*Description:* Check whether \*this contains a value.

*Scope:* class ara::core::Result< void, E >

*Syntax:* explicit operator bool () const noexcept;

*Kind:* function *Symbol:* HasValue()

*Exception Safety:* noexcept

<span id="page-70-2"></span>**[SWS\_CORE\_00852]**{DRAFT} d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept

*Scope:* class ara::core::Result< void, E >

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

4

This function only exists for helping with generic programming.

This function only exists for helping with generic programming.

*Return value:* const E & a const reference to the contained error

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain an error.

72 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

The behavior of this function is undefined if \*this does not contain a value.

*Header file:* #include "ara/core/result.h"

<span id="page-71-0"></span>**[SWS\_CORE\_00853]**{DRAFT} d

*Kind:* function *Symbol:* operator\*()

*Return value:* None

*Description:* Do nothing.

<span id="page-71-1"></span>**[SWS\_CORE\_00855]**{DRAFT} d

*Kind:* function *Symbol:* Value()

*Return value:* None

*Description:* Do nothing.

<span id="page-71-2"></span>**[SWS\_CORE\_00857]**{DRAFT} d

*Kind:* function *Symbol:* Error()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Description:* Check whether \*this contains a value.

*Scope:* class ara::core::Result< void, E > *Syntax:* void operator\* () const;

*Scope:* class ara::core::Result< void, E > *Syntax:* void Value () const;

*Scope:* class ara::core::Result< void, E > *Syntax:* const E& Error () const &;

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

<span id="page-71-3"></span>**[SWS\_CORE\_00858]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

*Kind:* function *Symbol:* Error()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Result< void, E >

*Scope:* class ara::core::Result< void, E > *Syntax:* Optional<E> Err () const &;

*Scope:* class ara::core::Result< void, E > *Syntax:* Optional<E> Err () &&;

*Description:* Return the contained error as an Optional.

*Header file:* #include "ara/core/result.h"

*Symbol:* ValueOr(U &&defaultValue) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename U>

<span id="page-72-0"></span>**[SWS\_CORE\_00861]**{DRAFT} d

*Kind:* function

*Description:* Return the contained error as an Optional.

*Header file:* #include "ara/core/result.h"

<span id="page-72-2"></span>**[SWS\_CORE\_00869]**{DRAFT} d

*Kind:* function *Symbol:* Err()

*Return value:* E && an rvalue reference to the contained error

*Return value:* Optional< E > an Optional with the error, if present

*Return value:* Optional< E > an Optional with the error, if present

void ValueOr (U &&defaultValue) const;

*Parameters (in):* defaultValue the value to use if \*this does not contain a value 5

73 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Template param:* U the type of defaultValue

The behavior of this function is undefined if \*this does not contain an error.

*Syntax:* E&& Error () &&;

<span id="page-72-1"></span>**[SWS\_CORE\_00868]**{DRAFT} d

*Kind:* function *Symbol:* Err()

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

4

This function only exists for helping with generic programming.

E ErrorOr (G &&defaultError) const &;

*Parameters (in):* defaultError the error to use if \*this does not contain an error

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

If \*this contains an error, it is std::move'd into the return value. Otherwise, the specified default

*Template param:* G the type of defaultError

E ErrorOr (G &&defaultError) &&; *Template param:* G the type of defaultError

*Parameters (in):* defaultError the error to use if \*this does not contain an error

74 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* E the error

*Description:* Return the contained error or the given default error.

*Return value:* E the error

*Description:* Return the contained error or the given default error.

error is returned, static\_cast'd to E.

cast'd to E.

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Description:* Do nothing.

<span id="page-73-0"></span>**[SWS\_CORE\_00863]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-73-1"></span>**[SWS\_CORE\_00864]**{DRAFT} d

*Symbol:* ErrorOr(G &&defaultError) *Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-73-2"></span>**[SWS\_CORE\_00865]**{DRAFT} d

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* CheckError(G &&error)

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

<span id="page-74-1"></span>**[SWS\_CORE\_00867]**{DRAFT} d

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h" *Description:* Do nothing or call a function.

*Kind:* function *Symbol:* Resolve(F &&f)

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-74-0"></span>**[SWS\_CORE\_00866]**{DRAFT} d

*Kind:* function *Symbol:* ValueOrThrow()

*Return value:* None

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

bool CheckError (G &&error) const; *Template param:* G the type of the error argument error

*Return value:* bool true if \*this contains an error that is equivalent to the

*Exceptions:* <TYPE> the exception type associated with the contained

given error, false otherwise

This call compares the argument error, static\_cast'd to E, with the return value from Error().

error

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, this function does nothing. Otherwise, the specified callable is invoked.

The Callable is expected to be compatible to this interface: void f(const E&);

This function only exists for helping with generic programming.

75 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

*Syntax:* void ValueOrThrow () const noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

void Resolve (F &&f) const; *Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

<span id="page-75-3"></span>**[SWS\_CORE\_00870]**{DRAFT} d

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

type.

<span id="page-75-0"></span>**8.1.4.2 Global function overloads**

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-75-2"></span>**[SWS\_CORE\_00781]**{DRAFT} d

<span id="page-75-1"></span>**[SWS\_CORE\_00780]**{DRAFT} d

*Kind:* function

auto Bind (F &&f) const -> <see below>;

*Return value:* <see below> a new Result instance of the possibly transformed

XXX can be any type that is suitable for use by class Result.

type

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(); XXX f(); meaning that the Callable either returns a Result<XXX, E> or a XXX directly, where

The return type of this function is decltype(f()) for a template argument F that returns a Result type, and it is Result<decltype(f()), E> for a template argument F that does not return a Result

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

bool operator== (const Result< T, E > &lhs, const Result< T, E >

otherwise

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

rhs the right hand side of the comparison

*Template param:* F the type of the Callable f

*Description:* Call the given Callable, and return a new Result with the result of the call.

*Symbol:* operator==(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare equal, false

76 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* template <typename T, typename E>

*Description:* Compare two Result instances for equality.

&rhs);

*Parameters (in):* f the Callable

*Kind:* function *Symbol:* Bind(F &&f)

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-76-0"></span>**[SWS\_CORE\_00782]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-76-1"></span>**[SWS\_CORE\_00783]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Symbol:* operator!=(const Result< T, E > &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare unequal, false

bool operator!= (const Result< T, E > &lhs, const Result< T, E >

otherwise

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

rhs the right hand side of the comparison

bool operator== (const Result< T, E > &lhs, const T &rhs);

value, false otherwise

value, false otherwise

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

rhs the value to compare with *Return value:* bool true if the Result's value compares equal to the rhs

Result contains a value of the same type, and the values compare equal.

bool operator== (const T &lhs, const Result< T, E > &rhs);

rhs the Result instance *Return value:* bool true if the Result's value compares equal to the lhs

5

77 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* template <typename T, typename E>

*Description:* Compare two Result instances for inequality.

*Symbol:* operator==(const Result< T, E > &lhs, const T &rhs)

*Description:* Compare a Result instance for equality to a value.

*Symbol:* operator==(const T &lhs, const Result< T, E > &rhs)

*Parameters (in):* lhs the value to compare with

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

&rhs);

4

Result contains a value of the same type, and the values compare equal.

bool operator!= (const Result< T, E > &lhs, const T &rhs);

rhs the value to compare with *Return value:* bool true if the Result's value compares unequal to the

Result contains a value of the same type, and the values compare equal.

bool operator!= (const T &lhs, const Result< T, E > &rhs);

Result contains a value of the same type, and the values compare equal.

78 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

rhs the Result instance *Return value:* bool true if the Result's value compares unequal to the

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

rhs value, false otherwise

lhs value, false otherwise

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

*Description:* Compare a Result instance for equality to a value.

*Symbol:* operator!=(const Result< T, E > &lhs, const T &rhs)

*Description:* Compare a Result instance for inequality to a value.

*Symbol:* operator!=(const T &lhs, const Result< T, E > &rhs)

*Description:* Compare a Result instance for inequality to a value.

*Parameters (in):* lhs the value to compare with

*Syntax:* template <typename T, typename E>

*Parameters (in):* lhs the Result instance

*Syntax:* template <typename T, typename E>

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-77-0"></span>**[SWS\_CORE\_00784]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-77-1"></span>**[SWS\_CORE\_00785]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-77-2"></span>**[SWS\_CORE\_00786]**{DRAFT} d

*Kind:* function

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-78-0"></span>**[SWS\_CORE\_00787]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-78-1"></span>**[SWS\_CORE\_00788]**{DRAFT} d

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

bool operator== (const Result< T, E > &lhs, const E &rhs);

error, false otherwise

error, false otherwise

rhs error, false otherwise

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

rhs the error to compare with *Return value:* bool true if the Result's error compares equal to the rhs

Result contains an error of the same type, and the errors compare equal.

bool operator== (const E &lhs, const Result< T, E > &rhs);

Result contains an error of the same type, and the errors compare equal.

bool operator!= (const Result< T, E > &lhs, const E &rhs);

rhs the error to compare with *Return value:* bool true if the Result's error compares unequal to the

5

79 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

rhs the Result instance *Return value:* bool true if the Result's error compares equal to the lhs

*Syntax:* template <typename T, typename E>

4

Result contains an error of the same type, and the errors compare equal.

bool operator!= (const E &lhs, const Result< T, E > &rhs);

Result contains an error of the same type, and the errors compare equal.

void swap (Result< T, E > &lhs, Result< T, E > &rhs)

rhs another instance

This section describes the ara::core::CoreErrorDomain type that derives from ara::core::ErrorDomain and contains the errors that can originate from within the

80 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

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

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-79-1"></span>**[SWS\_CORE\_00789]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-79-2"></span>**[SWS\_CORE\_00796]**{DRAFT} d

*Scope:* namespace ara::core

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

*Kind:* function

*Return value:* None

<span id="page-79-0"></span>**8.1.5 Core Error Domain**

CORE Functional Cluster.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

<span id="page-80-0"></span>**8.1.5.1 CORE error codes**

<span id="page-80-2"></span>**[SWS\_CORE\_05200]**{DRAFT} d

*Scope:* namespace ara::core *Underlying type:* ErrorDomain::CodeType

*Header file:* #include "ara/core/core\_error\_domain.h"

*Syntax:* enum class CoreErrc : ErrorDomain::CodeType {...};

*Description:* An enumeration that defines all errors of the CORE Functional Cluster.

*Syntax:* class CoreException : public Exception {...};

*Syntax:* explicit CoreException (ErrorCode err) noexcept;

81 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* err the ErrorCode

*Description:* Construct a new CoreException from an ErrorCode.

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Exception type thrown for CORE errors.

kInvalidArgument= 22 an invalid argument was passed to a function kInvalidMetaModelShortname= 137 given string is not a valid model element shortname

kInvalidMetaModelPath= 138 missing or invalid path to model element

*Kind:* enumeration *Symbol:* CoreErrc

<span id="page-80-1"></span>**8.1.5.2 CoreException type**

<span id="page-80-3"></span>**[SWS\_CORE\_05211]**{DRAFT} d

*Symbol:* CoreException *Scope:* namespace ara::core

<span id="page-80-4"></span>**[SWS\_CORE\_05212]**{DRAFT} d

*Symbol:* CoreException(ErrorCode err) *Scope:* class ara::core::CoreException

*Header file:* #include "ara/core/core\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

*Base class:* Exception

*Kind:* class

*Values:*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-81-0"></span>**8.1.5.3 CoreErrorDomain type**

<span id="page-81-1"></span>**[SWS\_CORE\_05221]**{DRAFT} d

*Symbol:* CoreErrorDomain *Scope:* namespace ara::core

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

<span id="page-81-2"></span>**[SWS\_CORE\_05231]**{DRAFT} d

<span id="page-81-3"></span>**[SWS\_CORE\_05232]**{DRAFT} d

*Derived from:* CoreException

<span id="page-81-4"></span>**[SWS\_CORE\_05241]**{DRAFT} d

*Symbol:* CoreErrorDomain()

*Scope:* class ara::core::CoreErrorDomain

5

82 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function

*Kind:* type alias *Symbol:* Exception

*Kind:* type alias *Symbol:* Errc

*Derived from:* CoreErrc

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

4

*Syntax:* constexpr CoreErrorDomain () noexcept;

*Syntax:* const char\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Syntax:* const char\* Message (ErrorDomain::CodeType errorCode) const noexcept

*Syntax:* void ThrowAsException (const ErrorCode &errorCode) const override;

5

83 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* const char \* "Core"

*Header file:* #include "ara/core/core\_error\_domain.h"

*Symbol:* Message(ErrorDomain::CodeType errorCode)

override;

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Translate an error code value into a text message.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Parameters (in):* errorCode the ErrorCode instance

*Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h"

*Parameters (in):* errorCode the error code value

*Return value:* const char \* the text message, never nullptr

*Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h"

*Scope:* class ara::core::CoreErrorDomain

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Description:* Default constructor.

<span id="page-82-0"></span>**[SWS\_CORE\_05242]**{DRAFT} d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

<span id="page-82-1"></span>**[SWS\_CORE\_05243]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-82-2"></span>**[SWS\_CORE\_05244]**{DRAFT} d

*Kind:* function

*Return value:* None

4

*Syntax:* constexpr const ErrorDomain& GetCoreErrorDomain () noexcept;

*Return value:* const ErrorDomain & the CoreErrorDomain

*Description:* Throw the exception type corresponding to the given ErrorCode.

<span id="page-83-0"></span>**8.1.5.4 GetCoreErrorDomain accessor function**

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Return a reference to the global CoreErrorDomain.

<span id="page-83-1"></span>**8.1.5.5 MakeErrorCode overload for CoreErrorDomain**

*Symbol:* MakeErrorCode(CoreErrc code, ErrorDomain::SupportDataType data)

*Return value:* ErrorCode a new ErrorCode instance

DataType data) noexcept;

*Header file:* #include "ara/core/core\_error\_domain.h"

users.

*Description:* Create a new ErrorCode within CoreErrorDomain.

*Syntax:* constexpr ErrorCode MakeErrorCode (CoreErrc code, ErrorDomain::Support

84 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

data optional vendor-specific error data

This function is used internally by constructors of ErrorCode. It is usually not used directly by

*Parameters (in):* code the CoreErrorDomain-specific error code value

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-83-2"></span>**[SWS\_CORE\_05280]**{DRAFT} d

*Symbol:* GetCoreErrorDomain() *Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-83-3"></span>**[SWS\_CORE\_05290]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-84-0"></span>**8.1.6 Future and Promise data types**

:core::Promise, with the following changes:

from paragraph 2.

<span id="page-84-1"></span>**8.1.6.1 future\_errc enumeration**

<span id="page-84-2"></span>**[SWS\_CORE\_00400]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* enumeration *Symbol:* future\_errc

*Underlying type:* int32\_t

*Values:*

moved.

This section describes the Future and Promise class templates used in ara::core

Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[5\]](#page-6-8). Whenever there is a mention of an experimental C++ item such as std::-

Futures are technically referred to as "asynchronous return objects", and Promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[5\]](#page-6-8), section 30.6.4. The description also applies to the shared state behind ara::core::Future and ara:-

• The text *", as used by async when policy is* launch::deferred*"* is removed

• Paragraph 10, referring to *"*promise::set\_value\_at\_thread\_exit*"*, is re-

broken\_promise= 101 the asynchronous task abandoned its shared state future\_already\_retrieved= 102 the contents of the shared state were already accessed promise\_already\_satisfied= 103 attempt to store a value into the shared state twice

no\_state= 104 attempt to access Promise or Future without an

5

85 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

associated state

Class ara::core::Future and ara::core::Promise are closely modeled on std::future and std::promise. Consequently, the behavior of ara::core:- :Future and ara::core::Promise is expected to be same as that of std:: future and std::promise from [\[5,](#page-6-8) the C++11 standard] and the corresponding std::experimental:: classes from [\[12\]](#page-7-4), except for the deviations from the std::

classes that result from the integration with ara::core::Result.

*Syntax:* enum class future\_errc : int32\_t {...};

*Header file:* #include "ara/core/future\_error\_domain.h"

experimental::future::is\_ready, the implied source material is [\[12\]](#page-7-4).

to provide and retrieve the results of asynchronous method calls.

4 *Description:* Specifies the types of internal errors that can occur upon calling Future::get or Future::Get

These definitions are equivalent to the ones from std::future\_errc.

*Syntax:* class FutureException : public Exception {...};

*Syntax:* explicit FutureException (ErrorCode err) noexcept;

86 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* err the ErrorCode

*Description:* Construct a new FutureException from an ErrorCode.

*Description:* Exception type thrown by Future and Promise classes.

*Header file:* #include "ara/core/future\_error\_domain.h"

Result.

<span id="page-85-0"></span>**8.1.6.2 FutureException type**

<span id="page-85-2"></span>**[SWS\_CORE\_00411]**{DRAFT} d

*Symbol:* FutureException *Scope:* namespace ara::core

<span id="page-85-3"></span>**[SWS\_CORE\_00412]**{DRAFT} d

*Symbol:* FutureException(ErrorCode err) *Scope:* class ara::core::FutureException

*Header file:* #include "ara/core/future\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-85-1"></span>**8.1.6.3 FutureErrorDomain type**

<span id="page-85-4"></span>**[SWS\_CORE\_00421]**{DRAFT} d

*Kind:* class

*Base class:* Exception

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* FutureErrorDomain *Scope:* namespace ara::core

*Unique ID:* 0x8000'0000'0000'0013

*Header file:* #include "ara/core/future\_error\_domain.h"

*Scope:* class ara::core::FutureErrorDomain

*Syntax:* using Errc = future\_errc;

*Scope:* class ara::core::FutureErrorDomain

*Syntax:* using Exception = FutureException; *Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the exception base class.

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Syntax:* class FutureErrorDomain final : public ErrorDomain {...};

*Description:* Error domain for errors originating from classes Future and Promise. .

*Base class:* ErrorDomain

<span id="page-86-0"></span>**[SWS\_CORE\_00431]**{DRAFT} d

*Kind:* type alias *Symbol:* Errc

*Derived from:* future\_errc

<span id="page-86-1"></span>**[SWS\_CORE\_00432]**{DRAFT} d

*Derived from:* FutureException

<span id="page-86-2"></span>**[SWS\_CORE\_00441]**{DRAFT} d

*Symbol:* FutureErrorDomain()

*Description:* Default constructor.

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

*Syntax:* constexpr FutureErrorDomain () noexcept;

87 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function

*Exception Safety:* noexcept

*Kind:* type alias *Symbol:* Exception

<span id="page-87-1"></span>**[SWS\_CORE\_00442]**{DRAFT} d

*Scope:* class ara::core::FutureErrorDomain

*Syntax:* const char\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Syntax:* const char\* Message (ErrorDomain::CodeType errorCode) const noexcept

*Return value:* const char \* "Future"

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* Message(ErrorDomain::CodeType errorCode)

override;

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Translate an error code value into a text message.

*Symbol:* ThrowAsException(const ErrorCode &errorCode)

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-87-0"></span>**8.1.6.4 FutureErrorDomain accessor function**

*Parameters (in):* errorCode the error code value

*Return value:* const char \* the text message, never nullptr

*Syntax:* void ThrowAsException (const ErrorCode &errorCode) const

88 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

noexcept(false) override; *Parameters (in):* errorCode the ErrorCode instance

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Scope:* class ara::core::FutureErrorDomain

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

<span id="page-87-2"></span>**[SWS\_CORE\_00443]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-87-3"></span>**[SWS\_CORE\_00444]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Exception Safety:* noexcept(false)

<span id="page-87-4"></span>**[SWS\_CORE\_00480]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-88-3"></span>**[SWS\_CORE\_00490]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* GetFutureErrorDomain() *Scope:* namespace ara::core

*Header file:* #include "ara/core/future\_error\_domain.h"

*Header file:* #include "ara/core/future\_error\_domain.h"

*Syntax:* enum class future\_status : uint8\_t {...};

*Values:* ready the shared state is ready

<span id="page-88-1"></span>**8.1.6.6 future\_status enumeration**

<span id="page-88-2"></span>**[SWS\_CORE\_00361]**{DRAFT} d

*Kind:* enumeration *Symbol:* future\_status *Scope:* namespace ara::core

*Underlying type:* uint8\_t

*Syntax:* constexpr const ErrorDomain& GetFutureErrorDomain () noexcept; *Return value:* const ErrorDomain & reference to the FutureErrorDomain instance

*Description:* Obtain the reference to the single global FutureErrorDomain instance.

<span id="page-88-0"></span>**8.1.6.5 MakeErrorCode overload for FutureErrorDomain**

*Symbol:* MakeErrorCode(future\_errc code, ErrorDomain::SupportDataType data)

*Return value:* ErrorCode the new ErrorCode instance

*Syntax:* constexpr ErrorCode MakeErrorCode (future\_errc code, Error Domain::SupportDataType data) noexcept; *Parameters (in):* code an enumeration value from future\_errc

*Description:* Create a new ErrorCode for FutureErrorDomain with the given support data type.

data a vendor-defined supplementary value

timeout the shared state did not become ready before the

5

89 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

specified timeout has passed

4

The numerical values of the enum items are implementation-defined.

equivalent to std::future\_status::deferred is available here.

typename E = ErrorCode the type of errors

*Description:* Provides ara::core specific Future operations to collect the results of an asynchronous call.

This function shall behave the same as the corresponding std::future function.

5

90 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

These definitions are equivalent to the ones from std::future\_status. However, no item

*Description:* Specifies the state of a Future as returned by wait\_for() and wait\_until().

*Syntax:* template <typename T, typename E = ErrorCode> class Future final {...}; *Template param:* typename T the type of values

*Header file:* #include "ara/core/future.h"

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-89-0"></span>**8.1.6.7 Future data type**

*Kind:* class *Symbol:* Future

<span id="page-89-1"></span>**[SWS\_CORE\_00321]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/future.h"

<span id="page-89-2"></span>**[SWS\_CORE\_00322]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Syntax:* Future () noexcept=default;

*Kind:* function *Symbol:* Future()

*Exception Safety:* noexcept

<span id="page-89-3"></span>**[SWS\_CORE\_00334]**{DRAFT} d

*Symbol:* Future(const Future &) *Scope:* class ara::core::Future

*Kind:* function

4

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

91 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* Future (const Future &)=delete;

*Syntax:* Future (Future &&other) noexcept;

*Parameters (in):* other the other instance

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

<span id="page-90-0"></span>**[SWS\_CORE\_00323]**{DRAFT} d

*Symbol:* Future(Future &&other) *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Description:* Move construct from another instance.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-90-2"></span>**[SWS\_CORE\_00333]**{DRAFT} d

*Scope:* class ara::core::Future *Syntax:* ~Future ();

<span id="page-90-3"></span>**[SWS\_CORE\_00335]**{DRAFT} d

<span id="page-90-1"></span>**[SWS\_CORE\_00325]**{DRAFT} d

*Symbol:* operator=(const Future &) *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Syntax:* Future& operator= (const Future &)=delete;

*Description:* Copy assignment operator shall be disabled.

*Kind:* function

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Kind:* function *Symbol:* ~Future()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-91-0"></span>**[SWS\_CORE\_00326]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* get()

*Syntax:* T get ();

*Description:* Get the value.

<span id="page-91-2"></span>**[SWS\_CORE\_00336]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* GetResult()

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-91-1"></span>**[SWS\_CORE\_00327]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* operator=(Future &&other) *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Syntax:* Future& operator= (Future &&other) noexcept; *Parameters (in):* other the other instance

*Return value:* T value of type T

support C++ exceptions.

*Syntax:* Result<T, E> GetResult () noexcept;

never throw an exception.

*Return value:* Result< T, E > a Result with either a value or an error

*Errors:* Domain:error the error that has been put into the corresponding

92 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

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

<span id="page-92-0"></span>**[SWS\_CORE\_00328]**{DRAFT} d

*Scope:* class ara::core::Future *Syntax:* void wait () const;

<span id="page-92-1"></span>**[SWS\_CORE\_00329]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-92-2"></span>**[SWS\_CORE\_00330]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/future.h"

*Description:* Wait for a value or an error to be available.

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Syntax:* template <typename Rep, typename Period>

&timeoutDuration) const; *Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Kind:* function *Symbol:* wait()

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Syntax:* bool valid () const noexcept;

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

future\_status wait\_for (const std::chrono::duration< Rep, Period >

value is available

*Return value:* future\_status status that indicates whether the timeout hit or if a

93 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

This function shall behave the same as the corresponding std::future function.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-93-1"></span>**[SWS\_CORE\_00337]**{DRAFT} d

*Scope:* class ara::core::Future

*Symbol:* then(F &&func, ExecutorT &&executor)

*Syntax:* template <typename F, typename ExecutorT>

*Template param:* F the type of the func argument

5

94 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Header file:* #include "ara/core/future.h"

<span id="page-93-0"></span>**[SWS\_CORE\_00331]**{DRAFT} d

*Kind:* function *Symbol:* then(F &&func) *Scope:* class ara::core::Future *Syntax:* template <typename F>

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

Duration > &deadline) const; *Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

future\_status wait\_until (const std::chrono::time\_point< Clock,

This function shall behave the same as the corresponding std::future function.

or if a value is available

continuation

*Return value:* future\_status status that indicates whether the time was reached

auto then (F &&func) -> Future< <see below> >;

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_

This is known as implicit Result unwrapping. Otherwise it is Future<U,E>.

func may be called in the context of this call or in the context of Promise::set\_value() or

of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

auto then (F &&func, ExecutorT &&executor) -> Future< <see below> >;

*Return value:* Future< <see below> > a new Future instance for the result of the

*Syntax:* template <typename Clock, typename Duration>

4

*Return value:* Future< <see below> > a new Future instance for the result of the

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

*Header file:* #include "ara/core/future.h"

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-94-0"></span>**[SWS\_CORE\_00332]**{DRAFT} d

*Scope:* class ara::core::Future

*Syntax:* bool is\_ready () const;

*Header file:* #include "ara/core/future.h"

cialization where the type T is void.

<span id="page-94-1"></span>**[SWS\_CORE\_06221]**{DRAFT} d

*Symbol:* Future< void, E > *Scope:* namespace ara::core

*Kind:* class

*Description:* Return whether the asynchronous operation has finished.

**8.1.6.7.1 Future<void, E> template specialization**

*Kind:* function *Symbol:* is\_ready()

ExecutorT the type of the executor argument

When func is called, it is guaranteed that get() and GetResult() will not block. func is called in the context of the provided execution context executor. The return type of depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_

This is known as implicit Result unwrapping. Otherwise it is Future<U,E>.

*Return value:* bool true if the Future contains a value or an error, false

The behavior of this function is undefined if valid() returns false.

This section defines the interface of the ara::core::Future<T,E> template spe-

5

95 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

executor the execution context in which to execute the

Callable func

continuation

of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

otherwise

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

4

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

96 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

class Future< void, E > final {...};

*Template param:* typename E the type of error

*Description:* Specialization of class Future for "void" values.

*Syntax:* template <typename E>

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future< void, E > *Syntax:* Future () noexcept;

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Symbol:* Future(const Future &other) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Syntax:* Future (const Future &other)=delete;

<span id="page-95-0"></span>**[SWS\_CORE\_06222]**{DRAFT} d

*Kind:* function *Symbol:* Future()

*Exception Safety:* noexcept

<span id="page-95-3"></span>**[SWS\_CORE\_06234]**{DRAFT} d

<span id="page-95-1"></span>**[SWS\_CORE\_06223]**{DRAFT} d

*Symbol:* Future(Future &&other)

*Header file:* #include "ara/core/future.h"

*Description:* Move construct from another instance.

*Scope:* class ara::core::Future< void, E >

*Syntax:* Future (Future &&other) noexcept;

*Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

<span id="page-95-2"></span>**[SWS\_CORE\_06233]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function *Symbol:* ~Future()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* ~Future ();

<span id="page-96-2"></span>**[SWS\_CORE\_06235]**{DRAFT} d

<span id="page-96-0"></span>**[SWS\_CORE\_06225]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-96-1"></span>**[SWS\_CORE\_06226]**{DRAFT} d

*Syntax:* void get ();

*Kind:* function *Symbol:* get()

*Return value:* None

*Kind:* function

*Scope:* class ara::core::Future< void, E >

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

*Errors:* Domain:error the error that has been put into the corresponding

5

97 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

Promise via Promise::SetError

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Symbol:* operator=(const Future &other) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Symbol:* operator=(Future &&other) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Scope:* class ara::core::Future< void, E >

*Description:* Copy assignment operator shall be disabled.

*Syntax:* Future& operator= (const Future &other)=delete;

*Syntax:* Future& operator= (Future &&other) noexcept; *Parameters (in):* other the other instance

*Return value:* Future & \*this

4

This function shall behave the same as the corresponding std::future function.

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

Promise via Promise::SetError

*Header file:* #include "ara/core/future.h"

support C++ exceptions.

*Syntax:* Result<void, E> GetResult () noexcept;

never throw an exception.

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Return value:* Result< void, E > a Result with either a value or an error

*Errors:* Domain:error the error that has been put into the corresponding

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

5

98 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Get the value.

<span id="page-97-2"></span>**[SWS\_CORE\_06236]**{DRAFT} d

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Kind:* function *Symbol:* GetResult()

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-97-0"></span>**[SWS\_CORE\_06227]**{DRAFT} d

*Scope:* class ara::core::Future< void, E > *Syntax:* bool valid () const noexcept;

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future< void, E >

*Kind:* function *Symbol:* valid()

*Exception Safety:* noexcept

<span id="page-97-1"></span>**[SWS\_CORE\_06228]**{DRAFT} d

*Kind:* function *Symbol:* wait()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

4

*Return value:* future\_status status that indicates whether the timeout hit or if a

This function shall behave the same as the corresponding std::future function.

future\_status wait\_until (const std::chrono::time\_point< Clock,

This function shall behave the same as the corresponding std::future function.

or if a value is available

*Return value:* future\_status status that indicates whether the time was reached

99 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

This function shall behave the same as the corresponding std::future function.

future\_status wait\_for (const std::chrono::duration< Rep, Period >

value is available

*Syntax:* void wait () const;

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

<span id="page-98-2"></span>**[SWS\_CORE\_06231]**{DRAFT} d

<span id="page-98-1"></span>**[SWS\_CORE\_06230]**{DRAFT} d

*Kind:* function

<span id="page-98-0"></span>**[SWS\_CORE\_06229]**{DRAFT} d

*Kind:* function

*Description:* Wait for a value or an error to be available.

*Symbol:* wait\_for(const std::chrono::duration< Rep, Period > &timeoutDuration)

*Syntax:* template <typename Rep, typename Period>

&timeoutDuration) const; *Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Symbol:* wait\_until(const std::chrono::time\_point< Clock, Duration > &deadline)

Duration > &deadline) const; *Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Syntax:* template <typename Clock, typename Duration>

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function *Symbol:* then(F &&func)

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-99-0"></span>**[SWS\_CORE\_06232]**{DRAFT} d

<span id="page-99-1"></span>**[SWS\_CORE\_06237]**{DRAFT} d

*Symbol:* then(F &&func, ExecutorT &&executor) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Syntax:* template <typename F, typename ExecutorT>

*Template param:* F the type of the func argument

*Return value:* Future< <see below> > a new Future instance for the result of the

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

*Kind:* function

*Scope:* class ara::core::Future< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/future.h"

auto then (F &&func) -> Future< <see below> >;

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_

This is known as implicit Result unwrapping. Otherwise it is Future<U,E>.

func may be called in the context of this call or in the context of Promise::set\_value() or

of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

auto then (F &&func, ExecutorT &&executor) -> Future< <see below> >;

executor the execution context in which to execute the

Callable func

continuation

of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

ExecutorT the type of the executor argument

When func is called, it is guaranteed that get() and GetResult() will not block. func is called in the context of the provided execution context executor. The return type of depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_

This is known as implicit Result unwrapping. Otherwise it is Future<U,E>.

100 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

continuation

*Return value:* Future< <see below> > a new Future instance for the result of the

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

*Kind:* function *Symbol:* is\_ready()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-100-0"></span>**8.1.6.8 Promise data type**

*Kind:* class *Symbol:* Promise

<span id="page-100-1"></span>**[SWS\_CORE\_00340]**{DRAFT} d

*Scope:* namespace ara::core

<span id="page-100-2"></span>**[SWS\_CORE\_00341]**{DRAFT} d

*Syntax:* Promise ();

*Description:* Default constructor.

<span id="page-100-3"></span>**[SWS\_CORE\_00342]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function *Symbol:* Promise()

*Header file:* #include "ara/core/promise.h"

*Description:* ara::core specific variant of std::promise class

*Scope:* class ara::core::Future< void, E > *Syntax:* bool is\_ready () const;

*Description:* Return whether the asynchronous operation has finished.

*Syntax:* template <typename T, typename E = ErrorCode> class Promise {...}; *Template param:* typename T the type of value

*Header file:* #include "ara/core/future.h"

*Return value:* bool true if the Future contains a value or an error, false

The behavior of this function is undefined if valid() returns false.

typename E = ErrorCode the type of error

This function shall behave the same as the corresponding std::promise function.

101 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

otherwise

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Description:* Move constructor.

<span id="page-101-2"></span>**[SWS\_CORE\_00350]**{DRAFT} d

<span id="page-101-1"></span>**[SWS\_CORE\_00349]**{DRAFT} d

<span id="page-101-0"></span>**[SWS\_CORE\_00343]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::Promise *Syntax:* ~Promise ();

*Header file:* #include "ara/core/promise.h" *Description:* Destructor for Promise objects.

*Symbol:* operator=(Promise &&other) *Scope:* class ara::core::Promise

*Syntax:* Promise& operator= (Promise &&other) noexcept; *Parameters (in):* other the other instance

*Return value:* Promise & \*this

*Kind:* function *Symbol:* ~Promise()

*Symbol:* Promise(const Promise &) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy constructor shall be disabled.

*Syntax:* Promise (const Promise &)=delete;

*Kind:* function

*Symbol:* Promise(Promise &&other) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* Promise (Promise &&other) noexcept;

*Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

5

102 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

4

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

103 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Description:* Move assignment.

<span id="page-102-1"></span>**[SWS\_CORE\_00351]**{DRAFT} d

<span id="page-102-2"></span>**[SWS\_CORE\_00352]**{DRAFT} d

*Symbol:* swap(Promise &other) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

<span id="page-102-0"></span>**[SWS\_CORE\_00344]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Return the associated Future.

*Syntax:* Future<T, E> get\_future ();

*Return value:* Future< T, E > a Future

*Kind:* function *Symbol:* get\_future()

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* operator=(const Promise &) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Description:* Copy assignment operator shall be disabled.

*Syntax:* void swap (Promise &other) noexcept;

*Description:* Swap the contents of this instance with another one's.

*Parameters (in):* other the other instance

*Syntax:* Promise& operator= (const Promise &)=delete;

*Kind:* function

*Header file:* #include "ara/core/promise.h"

<span id="page-103-0"></span>**[SWS\_CORE\_00345]**{DRAFT} d

<span id="page-103-1"></span>**[SWS\_CORE\_00346]**{DRAFT} d

<span id="page-103-2"></span>**[SWS\_CORE\_00353]**{DRAFT} d

*Symbol:* SetError(E &&error) *Scope:* class ara::core::Promise

<span id="page-103-3"></span>**[SWS\_CORE\_00354]**{DRAFT} d

*Syntax:* void SetError (E &&error);

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* set\_value(T &&value) *Scope:* class ara::core::Promise

*Syntax:* void set\_value (T &&value);

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* set\_value(const T &value) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* void set\_value (const T &value);

*Parameters (in):* value the value to store

*Description:* Copy a value into the shared state and make the state ready.

*Parameters (in):* value the value to store

*Description:* Move a value into the shared state and make the state ready.

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

104 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

*Return value:* None

<span id="page-104-0"></span>**[SWS\_CORE\_00355]**{DRAFT} d

<span id="page-104-1"></span>**[SWS\_CORE\_00356]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Symbol:* SetResult(Result< T, E > &&result)

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

cialization where the type T is void.

<span id="page-104-2"></span>**[SWS\_CORE\_06340]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* SetError(const E &error) *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Syntax:* void SetError (const E &error);

*Symbol:* SetResult(const Result< T, E > &result)

*Parameters (in):* error the error to store

*Description:* Copy an error into the shared state and make the state ready.

*Syntax:* void SetResult (const Result< T, E > &result); *Parameters (in):* result the result to store

*Description:* Copy a Result into the shared state and make the state ready.

*Syntax:* void SetResult (Result< T, E > &&result); *Parameters (in):* result the result to store

**8.1.6.8.1 Promise<void, E> template specialization**

This section defines the interface of the ara::core::Promise<T,E> template spe-

105 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Move a Result into the shared state and make the state ready.

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* Promise< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

<span id="page-105-0"></span>**[SWS\_CORE\_06341]**{DRAFT} d

*Syntax:* Promise ();

*Description:* Default constructor.

<span id="page-105-1"></span>**[SWS\_CORE\_06342]**{DRAFT} d

*Symbol:* Promise(Promise &&other) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Syntax:* Promise (Promise &&other) noexcept;

*Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move constructor.

<span id="page-105-2"></span>**[SWS\_CORE\_06350]**{DRAFT} d

*Symbol:* Promise(const Promise &)

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E >

*Syntax:* Promise (const Promise &)=delete;

*Kind:* function

*Kind:* function *Symbol:* Promise()

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

class Promise< void, E > final {...};

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

5

106 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Template param:* typename E the type of error

*Description:* Specialization of class Promise for "void" values.

4

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

107 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Copy constructor shall be disabled.

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h" *Description:* Destructor for Promise objects.

*Symbol:* operator=(Promise &&other) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Syntax:* Promise& operator= (Promise &&other) noexcept; *Parameters (in):* other the other instance

*Syntax:* Promise& operator= (const Promise &)=delete;

*Return value:* Promise & \*this

<span id="page-106-1"></span>**[SWS\_CORE\_06349]**{DRAFT} d

*Syntax:* ~Promise ();

<span id="page-106-0"></span>**[SWS\_CORE\_06343]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move assignment.

<span id="page-106-2"></span>**[SWS\_CORE\_06351]**{DRAFT} d

<span id="page-106-3"></span>**[SWS\_CORE\_06352]**{DRAFT} d

*Symbol:* operator=(const Promise &) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Description:* Copy assignment operator shall be disabled.

*Kind:* function

*Kind:* function *Symbol:* ~Promise()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* swap(Promise &other)

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E > *Syntax:* Future<void, E> get\_future ();

*Scope:* class ara::core::Promise< void, E >

*Syntax:* void set\_value ();

*Header file:* #include "ara/core/promise.h" *Description:* Make the shared state ready.

*Header file:* #include "ara/core/promise.h" *Description:* Return the associated Future.

*Return value:* Future< void, E > a Future

<span id="page-107-0"></span>**[SWS\_CORE\_06344]**{DRAFT} d

<span id="page-107-1"></span>**[SWS\_CORE\_06345]**{DRAFT} d

<span id="page-107-2"></span>**[SWS\_CORE\_06353]**{DRAFT} d

*Symbol:* SetError(E &&error)

*Scope:* class ara::core::Promise< void, E >

*Kind:* function

*Kind:* function *Symbol:* set\_value()

*Return value:* None

*Kind:* function *Symbol:* get\_future()

*Syntax:* void swap (Promise &other) noexcept;

*Description:* Swap the contents of this instance with another one's.

*Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

5

108 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

4

*Syntax:* void SetError (E &&error);

*Header file:* #include "ara/core/promise.h"

*Return value:* None

<span id="page-108-0"></span>**[SWS\_CORE\_06354]**{DRAFT} d

<span id="page-108-1"></span>**[SWS\_CORE\_06355]**{DRAFT} d

<span id="page-108-2"></span>**[SWS\_CORE\_06356]**{DRAFT} d

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* SetError(const E &error)

*Scope:* class ara::core::Promise< void, E > *Syntax:* void SetError (const E &error);

*Header file:* #include "ara/core/promise.h"

*Symbol:* SetResult(const Result< void, E > &result) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Symbol:* SetResult(Result< void, E > &&result) *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

*Parameters (in):* error the error to store

*Description:* Copy an error into the shared state and make the state ready.

*Syntax:* void SetResult (const Result< void, E > &result); *Parameters (in):* result the result to store

*Description:* Copy a Result into the shared state and make the state ready.

*Syntax:* void SetResult (Result< void, E > &&result); *Parameters (in):* result the result to store

5

109 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

4

This section describes the ara::core::Array type that represents a container

std::size\_t N the number of elements in the array

110 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Move a Result into the shared state and make the state ready.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-109-0"></span>**8.1.7 Array data type**

<span id="page-109-1"></span>**8.1.7.1 Class Array**

*Kind:* class *Symbol:* Array

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

which encapsulates fixed size arrays.

<span id="page-109-2"></span>**[SWS\_CORE\_01201]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h" *Description:* Encapsulation of fixed size arrays.

<span id="page-109-3"></span>**[SWS\_CORE\_01210]**{DRAFT} d

*Scope:* class ara::core::Array

<span id="page-109-4"></span>**[SWS\_CORE\_01211]**{DRAFT} d

*Syntax:* using reference = T&; *Header file:* #include "ara/core/array.h"

*Description:* Alias type for a reference to an element.

*Kind:* type alias *Symbol:* reference

*Derived from:* T&

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* template <typename T, std::size\_t N>

<span id="page-109-5"></span>class Array final {...};

*Template param:* typename T the type of element in the array

*Kind:* type alias *Symbol:* const\_reference *Scope:* class ara::core::Array

*Derived from:* const T&

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* using const\_reference = const T&;

*Description:* Alias type for a const\_reference to an element.

*Header file:* #include "ara/core/array.h"

<span id="page-110-0"></span>**[SWS\_CORE\_01212]**{DRAFT} d

*Scope:* class ara::core::Array

<span id="page-110-1"></span>**[SWS\_CORE\_01213]**{DRAFT} d

*Kind:* type alias *Symbol:* const\_iterator *Scope:* class ara::core::Array

*Derived from:* const T\*

*Syntax:* using iterator = T\*; *Header file:* #include "ara/core/array.h"

*Description:* The type of an iterator to elements.

*Syntax:* using const\_iterator = const T\*;

*Description:* The type of a const\_iterator to elements.

*Syntax:* using size\_type = std::size\_t;

*Description:* Alias for the type of parameters that indicate an index into the Array.

111 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Header file:* #include "ara/core/array.h"

<span id="page-110-2"></span>**[SWS\_CORE\_01214]**{DRAFT} d

*Scope:* class ara::core::Array

<span id="page-110-3"></span>**[SWS\_CORE\_01215]**{DRAFT} d

*Header file:* #include "ara/core/array.h"

*Kind:* type alias *Symbol:* size\_type

*Derived from:* std::size\_t

*Kind:* type alias *Symbol:* iterator

*Derived from:* T\*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* type alias *Symbol:* difference\_type *Scope:* class ara::core::Array

*Derived from:* std::ptrdiff\_t

<span id="page-111-0"></span>**[SWS\_CORE\_01216]**{DRAFT} d

*Scope:* class ara::core::Array

<span id="page-111-1"></span>**[SWS\_CORE\_01217]**{DRAFT} d

*Scope:* class ara::core::Array

<span id="page-111-2"></span>**[SWS\_CORE\_01218]**{DRAFT} d

*Kind:* type alias *Symbol:* const\_pointer *Scope:* class ara::core::Array

*Derived from:* const T\*

*Syntax:* using pointer = T\*; *Header file:* #include "ara/core/array.h"

*Description:* Alias type for a pointer to an element.

*Syntax:* using const\_pointer = const T\*;

*Description:* Alias type for a pointer to a const element.

112 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Header file:* #include "ara/core/array.h"

<span id="page-111-3"></span>**[SWS\_CORE\_01219]**{DRAFT} d

*Kind:* type alias *Symbol:* pointer

*Derived from:* T\*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* using value\_type = T; *Header file:* #include "ara/core/array.h"

*Description:* Alias for the type of elements in this Array.

*Kind:* type alias *Symbol:* value\_type

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Header file:* #include "ara/core/array.h"

*Syntax:* using difference\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Array.

*Kind:* type alias *Symbol:* reverse\_iterator *Scope:* class ara::core::Array

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Derived from:* std::reverse\_iterator<iterator>

*Description:* The type of a reverse\_iterator to elements.

*Header file:* #include "ara/core/array.h"

<span id="page-112-0"></span>**[SWS\_CORE\_01220]**{DRAFT} d

*Symbol:* const\_reverse\_iterator *Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* void fill (const T &u);

*Header file:* #include "ara/core/array.h"

*Symbol:* swap(Array< T, N > &other) *Scope:* class ara::core::Array

<span id="page-112-2"></span>**[SWS\_CORE\_01242]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-112-1"></span>**[SWS\_CORE\_01241]**{DRAFT} d

*Kind:* function *Symbol:* fill(const T &u) *Scope:* class ara::core::Array

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Derived from:* std::reverse\_iterator<const\_iterator>

*Description:* The type of a const\_reverse\_iterator to elements.

*Parameters (in):* u the value

*Description:* Assign the given value to all elements of this Array.

*Kind:* type alias

*Syntax:* using reverse\_iterator = std::reverse\_iterator<iterator>;

*Syntax:* using const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

*Syntax:* void swap (Array< T, N > &other) noexcept(noexcept(swap(std::declval<

5

113 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

T & >(), std::declval< T & >())));

*Parameters (inout):* other the other Array

4

The noexcept specification shall make use of ADL for the swap() call.

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/array.h"

<span id="page-113-0"></span>**[SWS\_CORE\_01250]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* iterator begin () noexcept;

*Return value:* iterator the iterator

*Syntax:* const\_iterator begin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Array.

*Description:* Return an iterator pointing to the first element of this Array.

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

<span id="page-113-1"></span>**[SWS\_CORE\_01251]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

<span id="page-113-2"></span>**[SWS\_CORE\_01252]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* iterator end () noexcept;

*Return value:* iterator the iterator

*Description:* Return an iterator pointing past the last element of this Array.

114 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function *Symbol:* end()

*Exception Safety:* noexcept

<span id="page-113-3"></span>**[SWS\_CORE\_01253]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Description:* Exchange the contents of this Array with those of other.

*Kind:* function *Symbol:* end()

*Exception Safety:* noexcept

<span id="page-114-0"></span>**[SWS\_CORE\_01254]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

<span id="page-114-1"></span>**[SWS\_CORE\_01255]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

<span id="page-114-2"></span>**[SWS\_CORE\_01256]**{DRAFT} d

*Scope:* class ara::core::Array

*Syntax:* reverse\_iterator rend () noexcept;

*Kind:* function *Symbol:* rend()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* const\_iterator end () const noexcept;

*Syntax:* reverse\_iterator rbegin () noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Array.

*Syntax:* const\_reverse\_iterator rbegin () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

5

115 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

4

*Return value:* reverse\_iterator the reverse\_iterator

*Syntax:* const\_reverse\_iterator rend () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Syntax:* const\_iterator cbegin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Syntax:* const\_iterator cend () const noexcept;

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Array.

116 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Return a const\_iterator pointing to the first element of this Array.

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

*Description:* Return a reverse\_iterator pointing past the first element of this Array.

*Exception Safety:* noexcept

<span id="page-115-0"></span>**[SWS\_CORE\_01257]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* rend()

*Exception Safety:* noexcept

<span id="page-115-1"></span>**[SWS\_CORE\_01258]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* cbegin()

*Exception Safety:* noexcept

<span id="page-115-2"></span>**[SWS\_CORE\_01259]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* cend()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Header file:* #include "ara/core/array.h"

<span id="page-116-0"></span>**[SWS\_CORE\_01260]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* const\_reverse\_iterator crbegin () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Array.

*Syntax:* const\_reverse\_iterator crend () const noexcept; *Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Syntax:* constexpr size\_type size () const noexcept;

*Return value:* size\_type N

*Description:* Return the number of elements in this Array.

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Array.

5

117 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function *Symbol:* crbegin()

*Exception Safety:* noexcept

<span id="page-116-1"></span>**[SWS\_CORE\_01261]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* crend()

*Exception Safety:* noexcept

<span id="page-116-2"></span>**[SWS\_CORE\_01262]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* size()

*Exception Safety:* noexcept

<span id="page-116-3"></span>**[SWS\_CORE\_01263]**{DRAFT} d

*Scope:* class ara::core::Array

*Kind:* function *Symbol:* max\_size()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

4

*Return value:* bool true if this Array contains 0 elements, false otherwise

*Syntax:* constexpr size\_type max\_size () const noexcept;

*Description:* Return the maximum number of elements supported by this Array.

*Syntax:* constexpr bool empty () const noexcept;

*Syntax:* reference operator[] (size\_type n);

*Parameters (in):* n the index into this Array

*Syntax:* constexpr const\_reference operator[] (size\_type n) const;

5

118 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* n the index into this Array *Return value:* const\_reference the const\_reference

*Return value:* reference the reference

*Description:* Return a reference to the n-th element of this Array.

*Return value:* size\_type N

*Exception Safety:* noexcept

<span id="page-117-0"></span>**[SWS\_CORE\_01264]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Description:* Return whether this Array is empty.

*Kind:* function *Symbol:* empty()

*Exception Safety:* noexcept

<span id="page-117-1"></span>**[SWS\_CORE\_01265]**{DRAFT} d

*Symbol:* operator[](size\_type n) *Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

<span id="page-117-2"></span>**[SWS\_CORE\_01266]**{DRAFT} d

*Symbol:* operator[](size\_type n) *Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Header file:* #include "ara/core/array.h"

4

The behavior of this function is undefined if the Array is empty.

The behavior of this function is undefined if the Array is empty.

The behavior of this function is undefined if the Array is empty.

119 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Return a const\_reference to the n-th element of this Array.

*Return value:* reference the reference

*Syntax:* constexpr const\_reference front () const; *Return value:* const\_reference the reference

*Description:* Return a const\_reference to the first element of this Array.

*Return value:* reference the reference

*Description:* Return a reference to the last element of this Array.

*Description:* Return a reference to the first element of this Array.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-118-0"></span>**[SWS\_CORE\_01267]**{DRAFT} d

*Scope:* class ara::core::Array *Syntax:* reference front ();

<span id="page-118-1"></span>**[SWS\_CORE\_01268]**{DRAFT} d

*Scope:* class ara::core::Array

<span id="page-118-2"></span>**[SWS\_CORE\_01269]**{DRAFT} d

*Scope:* class ara::core::Array *Syntax:* reference back ();

<span id="page-118-3"></span>**[SWS\_CORE\_01270]**{DRAFT} d

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* back()

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* front()

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* front()

*Kind:* function *Symbol:* back()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Array

<span id="page-119-1"></span>**[SWS\_CORE\_01271]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Syntax:* pointer data () noexcept;

*Return value:* pointer the pointer

*Description:* Return a pointer to the first element of this Array.

*Syntax:* const\_pointer data () const noexcept;

*Return value:* const\_pointer the const\_pointer

120 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Return a const\_pointer to the first element of this Array.

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

<span id="page-119-2"></span>**[SWS\_CORE\_01272]**{DRAFT} d

*Scope:* class ara::core::Array

*Header file:* #include "ara/core/array.h"

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

<span id="page-119-0"></span>**8.1.7.2 Global functions**

<span id="page-119-3"></span>**[SWS\_CORE\_01290]**{DRAFT} d

*Header file:* #include "ara/core/array.h"

*Syntax:* constexpr const\_reference back () const; *Return value:* const\_reference the reference

*Description:* Return a const\_reference to the last element of this Array.

The behavior of this function is undefined if the Array is empty.

bool operator== (const Array< T, N > &lhs, const Array< T, N > &rhs);

bool operator!= (const Array< T, N > &lhs, const Array< T, N > &rhs);

bool operator< (const Array< T, N > &lhs, const Array< T, N > &rhs);

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

N the number of elements in the Array

rhs the right-hand side of the comparison

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-120-0"></span>**[SWS\_CORE\_01291]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-120-1"></span>**[SWS\_CORE\_01292]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Kind:* function

*Symbol:* operator==(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are equal, false otherwise

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have equal content.

*Syntax:* template <typename T, std::size\_t N>

*Description:* Return true if the two Arrays have non-equal content.

*Symbol:* operator<(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if lhs is less than rhs, false otherwise

5

121 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* template <typename T, std::size\_t N>

*Symbol:* operator!=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if the Arrays are non-equal, false otherwise

4

bool operator> (const Array< T, N > &lhs, const Array< T, N > &rhs);

bool operator<= (const Array< T, N > &lhs, const Array< T, N > &rhs);

N the number of elements in the Array

rhs the right-hand side of the comparison

*Return value:* bool true if lhs is less than or equal to rhs, false otherwise

*Description:* Return true if the contents of lhs are lexicographically less than or equal to the contents of rhs.

122 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

N the number of elements in the Array

rhs the right-hand side of the comparison

*Description:* Return true if the contents of lhs are lexicographically less than the contents of rhs.

*Symbol:* operator>(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Symbol:* operator<=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of elemenr in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Return value:* bool true if rhs is less than lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than the contents of lhs.

*Syntax:* template <typename T, std::size\_t N>

*Header file:* #include "ara/core/array.h"

<span id="page-121-0"></span>**[SWS\_CORE\_01293]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-121-1"></span>**[SWS\_CORE\_01294]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-121-2"></span>**[SWS\_CORE\_01295]**{DRAFT} d

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

bool operator>= (const Array< T, N > &lhs, const Array< T, N > &rhs);

N the number of elements in the Array

rhs the right-hand side of the comparison

*Return value:* bool true if rhs is less than or equal to lhs, false otherwise

*Description:* Return true if the contents of rhs are lexicographically less than or equal to the contents of lhs.

void swap (Array< T, N > &lhs, Array< T, N > &rhs)

N the number of elements in the Arrays

rhs the right-hand side of the call

These definitions implement the standard interface of tuple-like types for class Array.

The specializations of the std::tuple\_size and std::tuple\_element traits are

123 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

noexcept(noexcept(lhs.swap(rhs))); *Template param:* T the type of element in the Arrays

*Parameters (in):* lhs the left-hand side of the call

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

<span id="page-122-2"></span>**[SWS\_CORE\_01296]**{DRAFT} d

*Scope:* namespace ara::core

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/array.h"

*Kind:* function

*Return value:* None

<span id="page-122-0"></span>**8.1.7.3 Tuple interface**

put into the std namespace:

<span id="page-122-1"></span>**[SWS\_CORE\_01280]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* operator>=(const Array< T, N > &lhs, const Array< T, N > &rhs)

*Template param:* T the type of element in the Array

*Parameters (in):* lhs the left-hand side of the comparison

*Syntax:* template <typename T, std::size\_t N>

*Symbol:* swap(Array< T, N > &lhs, Array< T, N > &rhs)

*Description:* Overload of std::swap for ara::core::Array.

*Syntax:* template <typename T, std::size\_t N>

struct tuple\_size< ara::core::Array< T, N > > : public integral\_

size\_t N the number of elements in the Array

This specialization shall meet the C++14 UnaryTypeTrait requirements with a Base

struct tuple\_element< I, ara::core::Array< T, N > > {...};

size\_t N the number of elements in the Array

typename T the type of element in the Array

The implementation shall flag the condition I >= N as a compile error.

The overloads of std::get are contained in the ara::core namespace; they can

For ADL lookup to work in C++14, get needs to be called without namespace qualifi-

124 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

either be called explicitly (i.e. namespace-qualified), or be invoked via ADL.

cation, similar to the way that swap is recommended to be called, e.g.:

size\_t I the index into the Array whose type is desired

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace std

*Header file:* #include "ara/core/array.h"

<span id="page-123-0"></span>**[SWS\_CORE\_01281]**{DRAFT} d

*Scope:* namespace std

*Header file:* #include "ara/core/array.h"

<span id="page-123-1"></span>**[SWS\_CORE\_01285]**{DRAFT} d

*Syntax:* using type = T; *Header file:* #include "ara/core/array.h"

*Kind:* type alias *Symbol:* type

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* struct

*Symbol:* tuple\_size< ara::core::Array< T, N > >

*Syntax:* template <typename T, size\_t N>

*Description:* Specialization of std::tuple\_size for ara::core::Array.

*Symbol:* tuple\_element< I, ara::core::Array< T, N > >

*Syntax:* template <size\_t I, typename T, size\_t N>

*Description:* Specialization of std::tuple\_element for ara::core::Array.

*Scope:* struct std::tuple\_element< I, ara::core::Array< T, N > >

*Description:* Alias for the type of the Array element with the given index.

constant< size\_t, N > {...}; *Template param:* typename T the type of element in the Array

Characteristic of std::integral\_constant<std::size\_t, N>.

<sup>1</sup> using std::get;

<sup>4</sup> int& e = get<0>(array);

<span id="page-124-0"></span>**[SWS\_CORE\_01282]**{DRAFT} d

*Symbol:* get(Array< T, N > &a) *Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-124-1"></span>**[SWS\_CORE\_01283]**{DRAFT} d

*Symbol:* get(Array< T, N > &&a) *Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-124-2"></span>**[SWS\_CORE\_01284]**{DRAFT} d

*Header file:* #include "ara/core/array.h"

*Header file:* #include "ara/core/array.h"

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<sup>3</sup> ara::core::Array<int, 4> array = {1, 2, 3, 4};

*Parameters (in):* a the Array

*Description:* Overload of std::get for an lvalue mutable ara::core::Array.

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

*Parameters (in):* a the Array

*Description:* Overload of std::get for an rvalue ara::core::Array.

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

constexpr T& get (Array< T, N > &a) noexcept;

*Return value:* T & a reference to the Ith element of the Array

T the type of element in the Array

The implementation shall flag the condition I >= N as a compile error.

constexpr T&& get (Array< T, N > &&a) noexcept;

*Return value:* T && an rvalue reference to the Ith element of the Array

The implementation shall flag the condition I >= N as a compile error.

125 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

T the type of element in the Array

N the number of elements in the Array

N the number of elements in the Array

I the index into the Array whose element is desired

I the index into the Array whose element is desired

2

*Kind:* function

*Exception Safety:* noexcept

<span id="page-125-0"></span>**8.1.8 Vector data type**

which can change in size.

class Vector { ... };

implementation-defined.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Template param:*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* get(const Array< T, N > &a) *Scope:* namespace ara::core

*Header file:* #include "ara/core/array.h"

core shall provide a class template Vector:

template <typename T, typename Allocator>

template <typename T, typename Allocator>

bool operator==(const Vector<T, Allocator>& lhs,

bool operator!=(const Vector<T, Allocator>& lhs,

*Syntax:* template <std::size\_t I, typename T, std::size\_t N>

*Parameters (in):* a the Array

*Description:* Overload of std::get for an lvalue const ara::core::Array.

constexpr T const& get (const Array< T, N > &a) noexcept;

T the type of element in the Array

*Return value:* T const & a const\_reference to the Ith element of the Array

The implementation shall flag the condition I >= N as a compile error.

This section describes the ara::core::Vector type that represents a container

<span id="page-125-1"></span>**[SWS\_CORE\_01301]**{DRAFT} **Vector class template** dThe namespace ara::-

All members of this class shall behave identical to those of std::vector from [\[5\]](#page-6-8) section 23.3.6, except that the default value for the Allocator template argument is

<span id="page-125-2"></span>**[SWS\_CORE\_01390]**{DRAFT} **Global operator== for Vector** dThe namespace

<span id="page-125-3"></span>**[SWS\_CORE\_01391]**{DRAFT} **Global operator!= for Vector** dThe namespace

126 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

const Vector<T, Allocator>& rhs);

const Vector<T, Allocator>& rhs);

ara::core shall provide a function template operator== for Vector:

ara::core shall provide a function template operator!= for Vector:

template <typename T, typename Allocator = /\* implementation-defined \*/>

N the number of elements in the Array

I the index into the Array whose element is desired

<span id="page-126-1"></span>**[SWS\_CORE\_01392]**{DRAFT} **Global operator< for Vector** dThe namespace

<span id="page-126-2"></span>**[SWS\_CORE\_01393]**{DRAFT} **Global operator<= for Vector** dThe namespace

<span id="page-126-3"></span>**[SWS\_CORE\_01394]**{DRAFT} **Global operator> for Vector** dThe namespace

<span id="page-126-4"></span>**[SWS\_CORE\_01395]**{DRAFT} **Global operator>= for Vector** dThe namespace

<span id="page-126-5"></span>**[SWS\_CORE\_01396]**{DRAFT} **swap overload for Vector** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::Map type that represents a container which

127 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

const Vector<T, Allocator>& rhs);

void swap(Vector<T, Allocator>& lhs, Vector<T, Allocator>& rhs);

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

const Vector<T, Allocator>& rhs);

const Vector<T, Allocator>& rhs);

ara::core shall provide a function template operator< for Vector:

ara::core shall provide a function template operator<= for Vector:

ara::core shall provide a function template operator> for Vector:

ara::core shall provide a function template operator>= for Vector:

const Vector<T, Allocator>& rhs);

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

Vector. Its interface shall be equivalent to:

contains key-value pairs with unique keys.

template <typename T, typename Allocator>

bool operator>(const Vector<T, Allocator>& lhs,

bool operator>=(const Vector<T, Allocator>& lhs,

bool operator<(const Vector<T, Allocator>& lhs,

bool operator<=(const Vector<T, Allocator>& lhs,

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-126-0"></span>**8.1.9 Map data type**

<span id="page-127-2"></span>**[SWS\_CORE\_01400]**{DRAFT} **Map class template** dThe namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::map in header <map> from [\[5\]](#page-6-8) section 23.4.2, except that the default value for the Allocator template argument is implementation-defined. All supporting symbols shall be contained within namespace

<span id="page-127-3"></span>**[SWS\_CORE\_01496]**{DRAFT} **swap overload for Map** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type Map. Its

void swap(Map<K, V, C, Allocator>& lhs, Map<K, V, C, Allocator>& rhs);

This section describes the class template ara::core::Optional that provides access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 item std::optional, the im-

The class template ara::core::Optional manages optional values, i.e. values that may or may not be present. The existence can be evaluated during both compile-time

**Note:** Mandatory record elements are declared directly with the corresponding [Im-](#page-169-1)

<span id="page-127-1"></span>**[SWS\_CORE\_01033]**{DRAFT} **Optional class template** dThe namespace ara::-

128 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[plementationDataType](#page-169-1) without using ara::core::Optional.

core shall provide a class template Optional:

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

typename Allocator = /\* implementation-defined \*/

shall provide a class template Map:

typename C = std::less<K>,

template <

>

typename K, typename V,

class Map { ... };

interface shall be equivalent to:

typename Allocator

<span id="page-127-0"></span>**8.1.10 Optional data type**

plied source material is [\[10\]](#page-7-2).

and runtime.

typename K, typename V, typename C,

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

ara::core.

template <

>

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <optional> from [\[10\]](#page-7-2) section 23.6, with the exceptions as given below. All supporting symbols shall be contained within

<span id="page-128-1"></span>**[SWS\_CORE\_01030]**{DRAFT} **value member function overloads** dContrary to the description in [\[10\]](#page-7-2), no member functions with this name exist in ara::core::Op-

<span id="page-128-2"></span>**[SWS\_CORE\_01031]**{DRAFT} **class bad\_optional\_access** dNo class named bad\_optional\_access is defined in the ara::core namespace.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-128-3"></span>**[SWS\_CORE\_01096]**{DRAFT} **swap overload for Optional** dThere shall be an overload of the swap function within the namespace ara::core for arguments of

This section describes the ara::core::Variant type that represents a type-safe

<span id="page-128-4"></span>**[SWS\_CORE\_01601]**{DRAFT} **Variant class template** dThe namespace ara::-

All members and supporting constructs (such as global relational operators) of this class shall behave identical to those of header <variant> from [\[10\]](#page-7-2) section 23.7. All

<span id="page-128-5"></span>**[SWS\_CORE\_01696]**{DRAFT} **swap overload for Variant** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

129 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

supporting symbols shall be contained within namespace ara::core.

void swap(Variant<Ts...>& lhs, Variant<Ts...>& rhs);

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

template <typename T> class Optional { ... };

namespace ara::core.

tional.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

template <typename T>

<span id="page-128-0"></span>**8.1.11 Variant data type**

template <typename... Ts> class Variant { ... };

template <typename... Ts>

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

union.

type Optional. Its interface shall be equivalent to:

core shall provide a class template Variant:

Variant. Its interface shall be equivalent to:

void swap(Optional<T>& lhs, Optional<T>& rhs);

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-129-0"></span>**8.1.12 StringView data type**

shall provide a class StringView:

which are always implicitly const.)

shall provide a template type BasicString:

class BasicString { ... };

vide a type alias String:

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

using String = BasicString<>;

<span id="page-129-1"></span>**8.1.13 String data types**

the C++17 standard].

class StringView { ... };

another object.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

This section describes the ara::core::StringView type that constitutes a readonly view over a contiguous sequence of characters, the storage of which is owned by

<span id="page-129-2"></span>**[SWS\_CORE\_02001]**{DRAFT} **StringView class** dThe namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <string\_view> from [\[10\]](#page-7-2) section 24.4, except that non-const member functions are never declared with constexpr. (Note: This makes them compatible to C++11's semantics of constexpr member functions,

This section describes the ara::core::String type and its complement ara::-

These types are closely modeled on std::string and std::basic\_string respectively from [\[5,](#page-6-8) the C++11 standard], with a number of additions coming from [\[10,](#page-7-2)

<span id="page-129-3"></span>**[SWS\_CORE\_03000]**{DRAFT} **BasicString type** dThe namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::basic\_string in header <string> from [\[5,](#page-6-8) the C++11 standard] section 21.3, except that the default value for the Allocator template argument is implementation-defined. The character type is fixed to char, and the traits type is fixed to std::char\_traits<char>. All supporting

<span id="page-129-4"></span>**[SWS\_CORE\_03001]**{DRAFT} **String type** dThe namespace ara::core shall pro-

<span id="page-129-5"></span>**[SWS\_CORE\_03301]**{DRAFT} **Implicit conversion to StringView** dAn operator shall be defined for BasicString that provides implicit conversion to StringView:

130 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

All supporting symbols shall be contained within namespace ara::core.

core::BasicString which both represent sequences of characters.

template <typename Allocator = /\* implementation-defined \*/>

symbols shall be contained within namespace ara::core.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

operator StringView() const noexcept;

explicit BasicString(StringView sv);

vertible to StringView:

template <typename T>

value:

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

BasicString& operator=(StringView sv);

BasicString& assign(StringView sv);

is implicitly convertible to StringView:

template <typename T>

by value:

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

BasicString(const T& t, size\_type pos, size\_type n,

const Allocator& a = Allocator());

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-130-0"></span>**[SWS\_CORE\_03302]**{DRAFT} **Constructor from StringView** dA constructor shall

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-130-1"></span>**[SWS\_CORE\_03303]**{DRAFT} **Constructor from implicit StringView** dA constructor shall be defined for BasicString that accepts any type that is implicitly con-

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-130-2"></span>**[SWS\_CORE\_03304]**{DRAFT} **operator= from StringView** dAn operator= member function shall be defined for BasicString that accepts a StringView argument by

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-130-3"></span>**[SWS\_CORE\_03305]**{DRAFT} **Assignment from StringView** dA member function

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-130-4"></span>**[SWS\_CORE\_03306]**{DRAFT} **Assignment from implicit StringView** dA member function shall be defined for BasicString that allows assignment from any type that

BasicString& assign(const T& t, size\_type pos, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-130-5"></span>**[SWS\_CORE\_03307]**{DRAFT} **operator+ from StringView** dAn operator+= member function shall be defined for BasicString that accepts a StringView argument

131 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

shall be defined for BasicString that allows assignment from StringView:

be defined for BasicString that accepts a StringView argument by value:

BasicString& operator+=(StringView sv);

BasicString& append(StringView sv);

is implicitly convertible to StringView:

template <typename T>

convertible to StringView:

with the contents of a StringView:

template <typename T>

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

BasicString& insert(size\_type pos1, const T& t,

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-131-0"></span>**[SWS\_CORE\_03308]**{DRAFT} **Concatenation of StringView** dA member function

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-131-1"></span>**[SWS\_CORE\_03309]**{DRAFT} **Concatenation of implicit StringView** dA member function shall be defined for BasicString that allows concatenation of any type that

BasicString& append(const T& t, size\_type pos, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-131-2"></span>**[SWS\_CORE\_03310]**{DRAFT} **Insertion of StringView** dA member function shall

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-131-3"></span>**[SWS\_CORE\_03311]**{DRAFT} **Insertion of implicit StringView** dA member function shall be defined for BasicString that allows insertion of any type that is implicitly

size\_type pos2, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-131-4"></span>**[SWS\_CORE\_03312]**{DRAFT} **Replacement with StringView** dA member function shall be defined for BasicString that allows replacement of a subsequence of \*this

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-131-5"></span>**[SWS\_CORE\_03313]**{DRAFT} **Replacement with implicit StringView** dA member function shall be defined for BasicString that allows replacement of a subsequence of \*this with the contents of any type that is implicitly convertible to StringView:

132 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

BasicString& replace(size\_type pos1, size\_type n1, StringView sv);

be defined for BasicString that allows insertion of a StringView:

BasicString& insert(size\_type pos, StringView sv);

shall be defined for BasicString that allows concatenation of a StringView:

template <typename T>

a StringView:

a StringView:

BasicString& replace(size\_type pos1, size\_type n1, const T& t,

iterator-bounded subsequence of \*this with the contents of a StringView:

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

size\_type find\_first\_of(StringView sv,

for any of the characters within a StringView:

size\_type find\_last\_of(StringView sv,

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

forward-searching for any of the characters within a StringView:

size\_type pos2, size\_type n2 = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-0"></span>**[SWS\_CORE\_03314]**{DRAFT} **Replacement of iterator range with StringView** dA member function shall be defined for BasicString that allows replacement of an

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-1"></span>**[SWS\_CORE\_03315]**{DRAFT} **Forward-find a StringView** dA member function shall be defined for BasicString that allows forward-searching for the contents of

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-2"></span>**[SWS\_CORE\_03316]**{DRAFT} **Reverse-find a StringView** dA member function shall be defined for BasicString that allows reverse-searching for the contents of

size\_type rfind(StringView sv, size\_type pos = npos) const noexcept;

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-3"></span>**[SWS\_CORE\_03317]**{DRAFT} **Forward-find of character set within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-132-4"></span>**[SWS\_CORE\_03318]**{DRAFT} **Reverse-find of character set within a StringView** dA member function shall be defined for BasicString that allows reverse-searching

This function shall behave the same as the corresponding std::basic\_string func-

133 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

size\_type find(StringView sv, size\_type pos = 0) const noexcept;

BasicString& replace(const\_iterator i1, const\_iterator i2, StringView sv);

<span id="page-133-1"></span>**[SWS\_CORE\_03319]**{DRAFT} **Forward-find of character set not within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-2"></span>**[SWS\_CORE\_03320]**{DRAFT} **Reverse-find of character set not within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-3"></span>**[SWS\_CORE\_03321]**{DRAFT} **Comparison with a StringView** dA member function shall be defined for BasicString that allows comparison with the contents of a

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-4"></span>**[SWS\_CORE\_03322]**{DRAFT} **Comparison of subsequence with a StringView** dA member function shall be defined for BasicString that allows comparison of a

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-5"></span>**[SWS\_CORE\_03323]**{DRAFT} **Comparison of subsequence with a subsequence of a StringView** dA member function shall be defined for BasicString that allows comparison of a subsequence of \*this with the contents of a subsequence of any type

size\_type pos2, size\_type n2 = npos) const;

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-133-0"></span>**[SWS\_CORE\_03296]**{DRAFT} **swap overload for BasicString** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

134 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

int compare(size\_type pos1, size\_type n1, StringView sv) const;

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

forward-searching for any of the characters not contained in a StringView:

reverse-searching for any of the characters not contained in a StringView:

size\_type find\_first\_not\_of(StringView sv,

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

size\_type find\_last\_not\_of(StringView sv,

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

int compare(StringView sv) const noexcept;

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

tion from [\[10,](#page-7-2) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-9-4)*

BasicString. Its interface shall be equivalent to:

that is implicitly convertible to StringView:

template <typename T>

subsequence of \*this with the contents of a StringView:

int compare(size\_type pos1, size\_type n1, const T& t,

StringView:

template <typename Allocator>

but has been adapted in several ways:

const\_reference.

<span id="page-134-2"></span>**[SWS\_CORE\_01901]**{DRAFT} d

*Kind:* variable *Symbol:* dynamic\_extent *Scope:* namespace ara::core

*Type:* std::size\_t

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-134-0"></span>**8.1.14 Span data type**

void swap(BasicString<Allocator>& lhs, BasicString<Allocator>& rhs);

This section describes the ara::core::Span type that constitutes a view over a contiguous sequence of objects, the storage of which is owned by another object.

This specification is based on the draft standard of std::span from [\[11\]](#page-7-3) section 22.7,

• These class members have been omitted: front(), back(), const\_pointer,

• All references to std::array have been replaced with ara::core::Array; support for std::array still exists with the generic Container-based functions,

• constexpr has been omitted from the assignment operator, because it would

• All symbols from section 22.7.3.8 (span.tuple) have been omitted.

• These "friend" functions have been omitted: begin() and end().

• An additional type alias Span::size\_type has been added.

• A number of global MakeSpan function overloads have been added.

*Syntax:* constexpr std::size\_t dynamic\_extent = std::numeric\_limits<std::size\_

The constant is always set to std::numeric\_limits<std::size\_t>::max().

135 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

with only a minuscule performance penalty.

make the operator implicitly const in C++11.

t>::max();

*Description:* A constant for creating Spans with dynamic sizes.

*Header file:* #include "ara/core/span.h"

<span id="page-134-1"></span>**[SWS\_CORE\_01900]**{DRAFT} d

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* class *Symbol:* Span

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Syntax:* using element\_type = T; *Header file:* #include "ara/core/span.h"

*Description:* Alias for the type of elements in this Span.

*Derived from:* typename std::remove\_cv<element\_type>::type

*Description:* Alias for the type of values in this Span.

*Syntax:* using index\_type = std::size\_t;

*Syntax:* using value\_type = typename std::remove\_cv<element\_type>::type;

5

136 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

<span id="page-135-0"></span>**[SWS\_CORE\_01911]**{DRAFT} d

<span id="page-135-1"></span>**[SWS\_CORE\_01912]**{DRAFT} d

*Scope:* class ara::core::Span

<span id="page-135-2"></span>**[SWS\_CORE\_01913]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* type alias *Symbol:* index\_type

*Derived from:* std::size\_t

*Header file:* #include "ara/core/span.h"

*Kind:* type alias *Symbol:* value\_type

*Kind:* type alias *Symbol:* element\_type *Scope:* class ara::core::Span

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Syntax:* template <typename T, std::size\_t Extent = dynamic\_extent>

std::size\_t Extent = dynamic\_extent the extent to use for this Span

*Template param:* typename T the type of elements in the Span

<span id="page-135-3"></span>class Span {...};

*Description:* A view over a contiguous sequence of objects.

4

*Description:* Alias for the type of parameters that indicate an index into the Span.

*Syntax:* using difference\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Span.

*Description:* Alias for the type of parameters that indicate a size or a number of values.

137 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Notes:* This is an AUTOSAR addition that is not contained in std::span.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-136-0"></span>**[SWS\_CORE\_01914]**{DRAFT} d

*Kind:* type alias *Symbol:* difference\_type *Scope:* class ara::core::Span

*Derived from:* std::ptrdiff\_t

<span id="page-136-3"></span>**[SWS\_CORE\_01921]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* using size\_type = index\_type;

*Syntax:* using pointer = element\_type\*;

*Description:* Alias type for a pointer to an element.

*Kind:* type alias *Symbol:* size\_type

*Derived from:* index\_type

<span id="page-136-1"></span>**[SWS\_CORE\_01915]**{DRAFT} d

*Scope:* class ara::core::Span *Derived from:* element\_type\*

<span id="page-136-2"></span>**[SWS\_CORE\_01916]**{DRAFT} d

*Header file:* #include "ara/core/span.h"

*Kind:* type alias *Symbol:* pointer

*Header file:* #include "ara/core/span.h"

*Kind:* type alias *Symbol:* reference

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Span *Derived from:* element\_type&

<span id="page-137-0"></span>**[SWS\_CORE\_01917]**{DRAFT} d

*Scope:* class ara::core::Span *Derived from:* implementation\_defined

<span id="page-137-1"></span>**[SWS\_CORE\_01918]**{DRAFT} d

*Header file:* #include "ara/core/span.h"

<span id="page-137-2"></span>**[SWS\_CORE\_01919]**{DRAFT} d

*Kind:* type alias *Symbol:* reverse\_iterator *Scope:* class ara::core::Span

*Description:* The type of a const\_iterator to elements.

ConstexprIterator.

*Kind:* type alias *Symbol:* const\_iterator *Scope:* class ara::core::Span *Derived from:* implementation\_defined

*Header file:* #include "ara/core/span.h"

*Description:* The type of an iterator to elements.

*Kind:* type alias *Symbol:* iterator

*Header file:* #include "ara/core/span.h"

*Syntax:* using reference = element\_type&;

*Syntax:* using iterator = implementation\_defined;

*Syntax:* using const\_iterator = implementation\_defined;

ConstexprIterator.

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

5

138 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Alias type for a reference to an element.

4

*Syntax:* using const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

This constructor shall not participate in overload resolution unless Extent <= 0 is true.

139 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* using reverse\_iterator = std::reverse\_iterator<iterator>;

*Derived from:* std::reverse\_iterator<iterator>

*Description:* The type of a reverse\_iterator to elements.

*Header file:* #include "ara/core/span.h"

<span id="page-138-0"></span>**[SWS\_CORE\_01920]**{DRAFT} d

*Symbol:* const\_reverse\_iterator *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-138-1"></span>**[SWS\_CORE\_01931]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* variable *Symbol:* extent

*Type:* index\_type

<span id="page-138-2"></span>**[SWS\_CORE\_01941]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Default constructor.

*Syntax:* constexpr Span () noexcept;

*Kind:* function *Symbol:* Span()

*Exception Safety:* noexcept

<span id="page-138-3"></span>**[SWS\_CORE\_01942]**{DRAFT} d

*Derived from:* std::reverse\_iterator<const\_iterator>

*Description:* The type of a const\_reverse\_iterator to elements.

*Syntax:* constexpr index\_type extent = Extent;

*Description:* A constant reflecting the configured Extent of this Span.

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* Span(pointer ptr, index\_type count)

*Syntax:* constexpr Span (pointer ptr, index\_type count);

*Syntax:* constexpr Span (pointer firstElem, pointer lastElem); *Parameters (in):* firstElem pointer to the first element

*Description:* Construct a new Span from the open range between [firstElem, lastElem).

*Template param:* N the size of the raw array

*Parameters (in):* arr the raw array

*Description:* Construct a new Span from the given raw array.

convertible to T(\*)[].

shall be equal to Extent.

count the number of elements to take from ptr

lastElem pointer to past the last element

constexpr Span (element\_type(&arr)[N]) noexcept;

140 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[first, last) shall be a valid range. If @ extent is not equal to dynamic\_extent, then (last - first)

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, and std::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

[ptr, ptr + count) shall be a valid range. If Extent is not equal to dynamic\_extent, then count

*Parameters (in):* ptr the pointer

*Description:* Construct a new Span from the given pointer and size.

shall be equal to Extent.

*Symbol:* Span(pointer firstElem, pointer lastElem)

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-139-0"></span>**[SWS\_CORE\_01943]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-139-1"></span>**[SWS\_CORE\_01944]**{DRAFT} d

*Symbol:* Span(element\_type(&arr)[N]) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* template <std::size\_t N>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-139-2"></span>**[SWS\_CORE\_01945]**{DRAFT} d

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

<span id="page-140-0"></span>**[SWS\_CORE\_01946]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

<span id="page-140-1"></span>**[SWS\_CORE\_01947]**{DRAFT} d

*Symbol:* Span(Container &cont) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* template <typename Container>

constexpr Span (Container &cont);

5

141 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Template param:* Container the type of container *Parameters (in):* cont the container

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* Span(Array< value\_type, N > &arr)

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Template param:* N the size of the Array

*Template param:* N the size of the Array

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given const Array.

convertible to T(\*)[].

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given Array.

*Symbol:* Span(const Array< value\_type, N > &arr)

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

convertible to T(\*)[].

constexpr Span (Array< value\_type, N > &arr) noexcept;

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, and std::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

constexpr Span (const Array< value\_type, N > &arr) noexcept;

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, and std::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

*Scope:* class ara::core::Span

4

specialization of Span, Container is not a specialization of Array, std::is\_

constexpr Span (const Container &cont);

*Template param:* Container the type of container *Parameters (in):* cont the container

*Syntax:* constexpr Span (const Span &other) noexcept=default;

*Parameters (in):* other the other instance

*Description:* Copy construct a new Span from another instance.

*Description:* Construct a new Span from the given const container.

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a

array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a

array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible

specialization of Span, Container is not a specialization of Array, std::is\_

142 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Construct a new Span from the given container.

to T(\*)[].

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-141-1"></span>**[SWS\_CORE\_01949]**{DRAFT} d

*Symbol:* Span(const Span &other) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-141-2"></span>**[SWS\_CORE\_01950]**{DRAFT} d

<span id="page-141-0"></span>**[SWS\_CORE\_01948]**{DRAFT} d

*Symbol:* Span(const Container &cont) *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* template <typename Container>

to T(\*)[].

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

<span id="page-142-0"></span>**[SWS\_CORE\_01951]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* operator=(const Span &other)

*Header file:* #include "ara/core/span.h" *Description:* Copy assignment operator.

*Scope:* class ara::core::Span

*Syntax:* ~Span () noexcept=default;

*Kind:* function *Symbol:* ~Span()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-142-1"></span>**[SWS\_CORE\_01952]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-142-2"></span>**[SWS\_CORE\_01961]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* Span(const Span< U, N > &s)

*Header file:* #include "ara/core/span.h" *Description:* Converting constructor.

*Syntax:* template <typename U, std::size\_t N>

constexpr Span (const Span< U, N > &s) noexcept;

N the Extent of the other Span

This ctor allows construction of a cv-qualified Span from a normal Span, and also of a

*Template param:* U the type of elements within the other Span

dynamic\_extent-Span<> from a static extent-one.

*Syntax:* Span& operator= (const Span &other) noexcept=default;

*Notes:* This operator is not constexpr because that would make it implicitly const in C++11.

143 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* other the other instance

*Return value:* Span & \*this

*Parameters (in):* s the other Span instance

*Scope:* class ara::core::Span

*Kind:* function *Symbol:* first()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-143-0"></span>**[SWS\_CORE\_01962]**{DRAFT} d

*Symbol:* first(index\_type count) *Scope:* class ara::core::Span

const;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h"

<span id="page-143-1"></span>**[SWS\_CORE\_01963]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-143-2"></span>**[SWS\_CORE\_01964]**{DRAFT} d

*Syntax:* template <std::size\_t Count>

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the last elements of this Span.

*Kind:* function *Symbol:* last()

*Kind:* function

*Syntax:* template <std::size\_t Count>

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the first elements of this Span.

constexpr Span<element\_type, Count> first () const;

*Syntax:* constexpr Span<element\_type, dynamic\_extent> first (index\_type count)

constexpr Span<element\_type, Count> last () const;

144 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Template param:* Count the number of elements to take over

the subspan

*Parameters (in):* count the number of elements to take over

*Description:* Return a subspan containing only the first elements of this Span.

*Template param:* Count the number of elements to take over

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Symbol:* last(index\_type count) *Scope:* class ara::core::Span

const;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h"

<span id="page-144-0"></span>**[SWS\_CORE\_01965]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-144-1"></span>**[SWS\_CORE\_01966]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function

extent)

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-144-2"></span>**[SWS\_CORE\_01967]**{DRAFT} d

*Kind:* function *Symbol:* subspan()

*Syntax:* constexpr Span<element\_type, dynamic\_extent> last (index\_type count)

*Syntax:* template <std::size\_t Offset, std::size\_t Count = dynamic\_extent>

The second template argument of the returned Span type is:

*Syntax:* constexpr Span<element\_type, dynamic\_extent> subspan (index\_type offset, index\_type count=dynamic\_extent) const;

145 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

count the number of elements to take over

the subspan

*Parameters (in):* offset offset into this Span from which to start

*Template param:* Offset offset into this Span from which to start

the subspan

constexpr auto subspan () const -> Span< element\_type, <see below> >;

Count != dynamic\_extent ? Count : (Extent != dynamic\_extent ? Extent - Offset : dynamic\_

Count the number of elements to take over

*Parameters (in):* count the number of elements to take over

*Description:* Return a subspan containing only the last elements of this Span.

*Return value:* Span< element\_type, <see below> > the subspan

*Symbol:* subspan(index\_type offset, index\_type count=dynamic\_extent)

*Kind:* function *Symbol:* size()

*Exception Safety:* noexcept

<span id="page-145-0"></span>**[SWS\_CORE\_01968]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Description:* Return the size of this Span in bytes.

*Syntax:* constexpr bool empty () const noexcept;

*Syntax:* constexpr reference operator[] (index\_type idx) const;

*Kind:* function *Symbol:* size\_bytes()

*Exception Safety:* noexcept

<span id="page-145-1"></span>**[SWS\_CORE\_01969]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Description:* Return whether this Span is empty.

*Kind:* function *Symbol:* empty()

*Exception Safety:* noexcept

<span id="page-145-2"></span>**[SWS\_CORE\_01970]**{DRAFT} d

*Symbol:* operator[](index\_type idx) *Scope:* class ara::core::Span

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Return the size of this Span.

*Syntax:* constexpr index\_type size () const noexcept;

*Syntax:* constexpr index\_type size\_bytes () const noexcept;

*Return value:* index\_type the number of bytes covered by this Span

*Return value:* bool true if this Span contains 0 elements, false otherwise

5

146 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* index\_type the number of elements contained in this Span

4

*Parameters (in):* idx the index into this Span

*Return value:* reference the reference

*Syntax:* constexpr pointer data () const noexcept; *Return value:* pointer the pointer

*Syntax:* constexpr iterator begin () const noexcept; *Return value:* iterator the iterator

*Description:* Return an iterator pointing to the first element of this Span.

*Syntax:* constexpr iterator end () const noexcept; *Return value:* iterator the iterator

*Description:* Return an iterator pointing past the last element of this Span.

147 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Description:* Return a pointer to the start of the memory block covered by this Span.

*Description:* Return a reference to the n-th element of this Span.

*Header file:* #include "ara/core/span.h"

<span id="page-146-0"></span>**[SWS\_CORE\_01971]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* data()

*Exception Safety:* noexcept

<span id="page-146-1"></span>**[SWS\_CORE\_01972]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* begin()

*Exception Safety:* noexcept

<span id="page-146-2"></span>**[SWS\_CORE\_01973]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* end()

*Exception Safety:* noexcept

<span id="page-146-3"></span>**[SWS\_CORE\_01974]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function *Symbol:* cbegin()

*Exception Safety:* noexcept

<span id="page-147-0"></span>**[SWS\_CORE\_01975]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* cend()

*Exception Safety:* noexcept

<span id="page-147-1"></span>**[SWS\_CORE\_01976]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* rbegin()

*Exception Safety:* noexcept

<span id="page-147-2"></span>**[SWS\_CORE\_01977]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function *Symbol:* rend()

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* constexpr const\_iterator cbegin () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Span.

*Syntax:* constexpr const\_iterator cend () const noexcept; *Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Span.

*Syntax:* constexpr reverse\_iterator rbegin () const noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Span.

*Syntax:* constexpr reverse\_iterator rend () const noexcept;

5

148 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

4

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing past the first element of this Span.

*Syntax:* constexpr const\_reverse\_iterator crbegin () const noexcept;

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Span.

*Syntax:* constexpr const\_reverse\_iterator crend () const noexcept;

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Span.

Some global factory functions for [ara::core::Span](#page-135-3) allow to create instances without explicitly mentioning the template parameter type – this type is being deduced from the

5

149 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Return value:* const\_reverse\_iterator the reverse\_iterator

*Symbol:* MakeSpan(T \*ptr, typename Span< T >::index\_type count)

*Exception Safety:* noexcept

<span id="page-148-0"></span>**[SWS\_CORE\_01978]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* crbegin()

*Exception Safety:* noexcept

<span id="page-148-1"></span>**[SWS\_CORE\_01979]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function *Symbol:* crend()

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

functions' arguments:

<span id="page-148-2"></span>**[SWS\_CORE\_01990]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Header file:* #include "ara/core/span.h"

4

constexpr Span<T> MakeSpan (T \*ptr, typename Span< T >::index\_type

count the number of elements to take from ptr

constexpr Span<T> MakeSpan (T \*firstElem, T \*lastElem);

lastElem pointer to past the last element

constexpr Span<T, N> MakeSpan (T(&arr)[N]) noexcept;

N the size of the raw array

150 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

<span id="page-149-0"></span>**[SWS\_CORE\_01991]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

<span id="page-149-1"></span>**[SWS\_CORE\_01992]**{DRAFT} d

*Symbol:* MakeSpan(T(&arr)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-149-2"></span>**[SWS\_CORE\_01993]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

count);

*Symbol:* MakeSpan(T \*firstElem, T \*lastElem)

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

Unlike std::byte from [\[10,](#page-7-2) the C++17 standard], it is implementation-defined whether [ara::core::Byte](#page-159-5) can be used for type aliasing without triggering Undefined Behavior. This may also affect [ara::core::as\\_bytes](#page-151-4) and [ara::core::](#page-151-5) [as\\_writable\\_bytes](#page-151-5) in particular. Implementations usually provide a way to make

151 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

the new Span

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

instance.

*Symbol:* MakeSpan(Container &cont) *Scope:* namespace ara::core

*Syntax:* template <typename Container>

&cont);

*Return value:* Span< typename Container::value\_ type >

*Symbol:* MakeSpan(const Container &cont)

*Syntax:* template <typename Container>

*Return value:* Span< typename Container::value\_ type const >

*Header file:* #include "ara/core/span.h"

<span id="page-150-0"></span>**[SWS\_CORE\_01980]**{DRAFT} d

Container &cont);

*Description:* Create a new Span from the given const container.

*Template param:* Container the type of container *Parameters (in):* cont the container

this safe by loosening the aliasing restrictions of the C++ compiler.

*Description:* Create a new Span from the given container.

*Header file:* #include "ara/core/span.h"

<span id="page-150-1"></span>**[SWS\_CORE\_01994]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Template param:* Container the type of container *Parameters (in):* cont the container

*Kind:* function

*Exception Safety:* noexcept

<span id="page-151-1"></span>**[SWS\_CORE\_01981]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* namespace ara::core

*Symbol:* as\_bytes(Span< ElementType, Extent > s)

noexcept;

*Return value:* Span< const Byte, Extent==dynamic\_

*Header file:* #include "ara/core/span.h"

*Syntax:* template <typename ElementType, std::size\_t Extent>

*Description:* Return a read-only Span<Byte> over the object representation of the input Span<T>

Span<Byte, Extent == dynamic\_extent ? dynamic\_extent :

sizeof(ElementType) \* Extent> as\_writable\_bytes (Span< ElementType,

<span id="page-151-5"></span>a Span<Byte>

*Parameters (in):* s the input Span<T>

extent ? dynamic\_extent :sizeof(ElementType) \*Extent >

*Symbol:* as\_writable\_bytes(Span< ElementType, Extent > s)

*Return value:* Span< Byte, Extent==dynamic\_extent

*Header file:* #include "ara/core/span.h"

<span id="page-151-0"></span>**8.1.15 SteadyClock data type**

<span id="page-151-2"></span>**[SWS\_CORE\_06401]**{DRAFT} d

*Scope:* namespace ara::core

*Syntax:* class SteadyClock final {...}; *Header file:* #include "ara/core/steady\_clock.h"

*Kind:* class *Symbol:* SteadyClock

Type) \*Extent >

Extent > s) noexcept; *Parameters (in):* s the input Span<T>

? dynamic\_extent :sizeof(Element

*Description:* Return a writable Span<Byte> over the object representation of the input Span<T>

<span id="page-151-3"></span>5

152 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Syntax:* template <typename ElementType, std::size\_t Extent>

Span<const Byte, Extent == dynamic\_extent ? dynamic\_extent :

sizeof(ElementType) \* Extent> as\_bytes (Span< ElementType, Extent > s)

<span id="page-151-4"></span>a Span<const Byte>

4

The time points of this clock cannot decrease as physical time moves forward and the time

*Description:* This clock represents a monotonic clock.

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-152-1"></span>**[SWS\_CORE\_06412]**{DRAFT} d

*Scope:* class ara::core::SteadyClock

*Syntax:* using rep = std::int64\_t; *Header file:* #include "ara/core/steady\_clock.h"

*Kind:* type alias *Symbol:* rep

*Derived from:* std::int64\_t

<span id="page-152-2"></span>**[SWS\_CORE\_06413]**{DRAFT} d

*Scope:* class ara::core::SteadyClock

*Syntax:* using period = std::nano; *Header file:* #include "ara/core/steady\_clock.h"

*Kind:* type alias *Symbol:* period

*Derived from:* std::nano

<span id="page-152-0"></span>**[SWS\_CORE\_06411]**{DRAFT} d

<span id="page-152-3"></span>**[SWS\_CORE\_06414]**{DRAFT} d

*Scope:* class ara::core::SteadyClock *Derived from:* std::chrono::duration<rep, period>

*Header file:* #include "ara/core/steady\_clock.h" *Description:* std::chrono::duration<rep, period>

*Kind:* type alias *Symbol:* duration

between ticks of this clock is constant.

*Description:* Arithmetic type representing the number of ticks in the clock's duration .

*Description:* A std::ratio type representing the tick period of the clock, in seconds .

*Syntax:* using duration = std::chrono::duration<rep, period>;

153 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* type alias *Symbol:* time\_point

<span id="page-153-1"></span>**[SWS\_CORE\_06431]**{DRAFT} d

<span id="page-153-2"></span>**[SWS\_CORE\_06432]**{DRAFT} d

*Scope:* class ara::core::SteadyClock

*Header file:* #include "ara/core/steady\_clock.h"

<span id="page-153-0"></span>**8.1.16 InstanceSpecifier data type**

*Syntax:* static time\_point now () noexcept;

*Return value:* time\_point a time\_point

*Description:* Return a time\_point representing the current value of the clock.

This section defines the ara::core::InstanceSpecifier type that describes the

154 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function *Symbol:* now()

*Exception Safety:* noexcept

path to a meta model element.

<span id="page-153-3"></span>**[SWS\_CORE\_08001]** d

*Scope:* class ara::core::SteadyClock

*Syntax:* constexpr bool is\_steady = true;

*Header file:* #include "ara/core/steady\_clock.h" *Description:* steady clock flag, always true

*Kind:* variable *Symbol:* is\_steady

*Type:* bool

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

*Scope:* class ara::core::SteadyClock

*Header file:* #include "ara/core/steady\_clock.h"

*Derived from:* std::chrono::time\_point<SteadyClock, duration>

*Description:* std::chrono::time\_point<ara::core::SteadyClock>

*Syntax:* using time\_point = std::chrono::time\_point<SteadyClock, duration>;

where path separator is '/'. Lifetime of underlying string has to exceed the lifetime of the constructed

meta-model identifier/short name path.

InstanceSpecifier.

*Kind:* class

<span id="page-154-0"></span>**[SWS\_CORE\_08021]** d

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

<span id="page-154-1"></span>**[SWS\_CORE\_08022]**{DRAFT} d

*Description:* Copy constructor.

<span id="page-154-2"></span>**[SWS\_CORE\_08023]**{DRAFT} d

*Kind:* function

*Kind:* function

*Kind:* function

*Symbol:* InstanceSpecifier *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00140,](#page-18-2) [RS\\_Main\\_00320\)](#page-19-0)*

*Syntax:* class InstanceSpecifier final {...};

shortname-path wrapper.

*Symbol:* InstanceSpecifier(StringView metaModelIdentifier)

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* throwing ctor from meta-model string

*Symbol:* InstanceSpecifier(const InstanceSpecifier &other)

*Syntax:* InstanceSpecifier (const InstanceSpecifier &other);

*Syntax:* InstanceSpecifier (InstanceSpecifier &&other) noexcept;

5

155 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* other the other instance

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* InstanceSpecifier(InstanceSpecifier &&other)

*Scope:* class ara::core::InstanceSpecifier

*Description:* class representing an AUTOSAR Instance Specifier, which is basically an AUTOSAR

*Syntax:* explicit InstanceSpecifier (StringView metaModelIdentifier);

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

*Exceptions:* CoreException in case the given metaModelIdentifier is not a valid

*Header file:* #include "ara/core/instance\_specifier.h"

4

*Syntax:* InstanceSpecifier& operator= (const InstanceSpecifier &other);

*Syntax:* InstanceSpecifier& operator= (InstanceSpecifier &&other);

156 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* other the other instance

*Return value:* InstanceSpecifier & \*this *Header file:* #include "ara/core/instance\_specifier.h"

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator=(const InstanceSpecifier &other)

*Return value:* InstanceSpecifier & \*this *Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Description:* Copy assignment operator.

*Symbol:* operator=(InstanceSpecifier &&other) *Scope:* class ara::core::InstanceSpecifier

*Description:* Move assignment operator.

<span id="page-155-3"></span>**[SWS\_CORE\_08025]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

<span id="page-155-0"></span>**[SWS\_CORE\_08029]** d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-155-1"></span>**[SWS\_CORE\_08032]** d

*Symbol:* ~InstanceSpecifier()

c*[\(RS\\_AP\\_00134,](#page-18-3) [RS\\_Main\\_00320\)](#page-19-0)*

*Scope:* class ara::core::InstanceSpecifier

*Syntax:* ~InstanceSpecifier () noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Description:* Move constructor.

<span id="page-155-2"></span>**[SWS\_CORE\_08024]**{DRAFT} d

*Kind:* function

InstanceSpecifier, or an ErrorCode

CoreErrc::kInvalidMetaModelPath if the metaModelIdentifier is not a valid path to a model element

missing or contains invalid characters

exactly the same model element, false else.

exactly the same model element as other, false else.

if any of the path elements of metaModelIdentifier is

*Kind:* function

<span id="page-156-0"></span>**[SWS\_CORE\_08042]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

<span id="page-156-1"></span>**[SWS\_CORE\_08043]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

<span id="page-156-2"></span>**[SWS\_CORE\_08044]** d

*Symbol:* operator==(StringView other) *Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Errors:*

*Symbol:* Create(StringView metaModelIdentifier) *Scope:* class ara::core::InstanceSpecifier

Identifier);

Shortname

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* Create a new instance of this class.

c*[\(RS\\_Main\\_00150,](#page-18-4) [RS\\_AP\\_00137,](#page-18-5) [RS\\_AP\\_00136\)](#page-18-6)*

*Symbol:* operator==(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool operator== (StringView other) const noexcept;

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is denoting

157 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Scope:* class ara::core::InstanceSpecifier

CoreErrc::kInvalidMetaModel

*Syntax:* static Result<InstanceSpecifier> Create (StringView metaModel

*Return value:* Result< InstanceSpecifier > a Result, containing either a syntactically valid

*Syntax:* bool operator== (const InstanceSpecifier &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case both InstanceSpecifiers are denoting

*Parameters (in):* metaModelIdentifier stringified form of InstanceSpecifier

exactly the same model element, true else.

exactly the same model element as other, true else.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

<span id="page-157-1"></span>**[SWS\_CORE\_08045]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

<span id="page-157-2"></span>**[SWS\_CORE\_08046]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

<span id="page-157-0"></span>**[SWS\_CORE\_08041]** d

*Symbol:* operator!=(StringView other) *Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* operator<(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

collecting identifiers in maps).

*Scope:* class ara::core::InstanceSpecifier

*Symbol:* operator!=(const InstanceSpecifier &other)

*Header file:* #include "ara/core/instance\_specifier.h"

*Description:* uneq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool operator!= (StringView other) const noexcept;

*Description:* uneq operator to compare with other InstanceSpecifier string representation.

*Syntax:* bool operator< (const InstanceSpecifier &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is lexically lower

*Description:* lower than operator to compare with other InstanceSpecifier for ordering purposes (f.i. when

158 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

than other, false else.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool false in case this InstanceSpecifiers is denoting

*Syntax:* bool operator!= (const InstanceSpecifier &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool false in case both InstanceSpecifiers are denoting

*Scope:* class ara::core::InstanceSpecifier

underlying string is only guaranteed for the lifetime of the underlying string of the StringView passed to

the constructor.

*Kind:* function *Symbol:* ToString()

*Exception Safety:* noexcept

<span id="page-158-0"></span>**[SWS\_CORE\_08081]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-158-1"></span>**[SWS\_CORE\_08082]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

c*[\(RS\\_Main\\_00320\)](#page-19-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* StringView ToString () const noexcept;

*Description:* method to return the stringified form of InstanceSpecifier

*Symbol:* operator==(StringView lhs, const InstanceSpecifier &rhs)

*Description:* Non-member function operator== to allow StringView on lhs.

*Symbol:* operator!=(StringView lhs, const InstanceSpecifier &rhs)

*Description:* Non-member function operator== to allow StringView on lhs.

noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* bool operator== (StringView lhs, const InstanceSpecifier &rhs)

*Syntax:* bool operator!= (StringView lhs, const InstanceSpecifier &rhs)

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation not equals lhs

159 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* lhs stringified form of a InstanceSpecifier

rhs an InstanceSpecifier *Return value:* bool true in case rhs string representation equals lhs

*Parameters (in):* lhs stringified form of a InstanceSpecifier

*Return value:* StringView stringified form of InstanceSpecifier. Lifetime of the

<span id="page-159-0"></span>**8.1.17 Generic helpers**

<span id="page-159-1"></span>**8.1.17.1 ara::core::Byte**

<span id="page-159-4"></span>**[SWS\_CORE\_04200]** d

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

operation taking place.

**8.1.17.2.1 in\_place\_t tag**

<span id="page-159-3"></span>**[SWS\_CORE\_04011]** d

*Kind:* struct *Symbol:* in\_place\_t

*Scope:* namespace ara::core

<span id="page-159-5"></span>*Kind:* type alias *Symbol:* Byte

*Scope:* namespace ara::core *Derived from:* <implementation-defined>

*Header file:* #include "ara/core/utility.h" *Description:* A non-integral binary type.

<span id="page-159-2"></span>**8.1.17.2 In-place disambiguation tags**

The exact setup of this type is implementation-defined; the specifications in section

The data types ara::core::in\_place\_t, ara::core::in\_place\_type\_t, and ara::core::in\_place\_index\_t are disambiguation tags that can be passed to certain constructors of ara::core::Optional and ara::core::Variant to indicate that the contained type shall be constructed in-place, i.e. without any copy

They are equivalent to std::in\_place\_t, std::in\_place\_type\_t, and std:: in\_place\_index\_t from [\[10\]](#page-7-2), except that no variable templates are being defined, because they are not supported by [\[5,](#page-6-8) the C++11 standard]. All these symbols are provided here in order to give the necessary support for implementing ara::core:- :Optional and ara::core::Variant in a way that is highly compatible with the

5

160 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[7.2.4.3.1](#page-39-8) (["ara::core::Byte"](#page-39-8)) define the expected behavior.

*Syntax:* using Byte = <implementation-defined>;

corresponding classes from [\[10,](#page-7-2) the C++17 standard].

4

An instance of this type can be passed to certain constructors of ara::core::Optional to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Syntax:* struct in\_place\_t {...}; *Header file:* #include "ara/core/utility.h"

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-160-2"></span>**[SWS\_CORE\_04021]** d

*Kind:* struct

*Symbol:* in\_place\_type\_t *Scope:* namespace ara::core *Syntax:* template <typename T>

<span id="page-160-1"></span>**[SWS\_CORE\_04013]** d

*Kind:* variable *Symbol:* in\_place

*Type:* in\_place\_t

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

**8.1.17.2.2 in\_place\_type\_t tag**

<span id="page-160-0"></span>**[SWS\_CORE\_04012]** d

*Kind:* function *Symbol:* in\_place\_t()

*Scope:* struct ara::core::in\_place\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Syntax:* explicit in\_place\_t ()=default;

*Syntax:* constexpr in\_place\_t in\_place;

struct in\_place\_type\_t {...};

5

161 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Template param:* typename T –

*Description:* The singleton instance of in\_place\_t.

*Description:* Denote an operation to be performed in-place.

copying taking place.

4

constexpr in\_place\_type\_t<T> in\_place\_type;

*Template param:* typename T the type to address

*Description:* The singleton instances (one for each T) of in\_place\_type\_t.

struct in\_place\_index\_t {...};

5

162 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Description:* Denote a type-distinguishing operation to be performed in-place.

copying taking place.

*Syntax:* explicit in\_place\_type\_t ()=default;

*Header file:* #include "ara/core/utility.h"

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-161-2"></span>**[SWS\_CORE\_04031]** d

*Kind:* struct

*Symbol:* in\_place\_index\_t *Scope:* namespace ara::core *Syntax:* template <size\_t I>

<span id="page-161-0"></span>**[SWS\_CORE\_04022]** d

*Kind:* function

*Symbol:* in\_place\_type\_t()

<span id="page-161-1"></span>**[SWS\_CORE\_04023]**{DRAFT} d

*Kind:* variable *Symbol:* in\_place\_type *Scope:* namespace ara::core *Type:* in\_place\_type\_t< T > *Syntax:* template <typename T>

*Scope:* struct ara::core::in\_place\_type\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Header file:* #include "ara/core/utility.h"

**8.1.17.2.3 in\_place\_index\_t tag**

4

constexpr in\_place\_index\_t<I> in\_place\_index {};

These global functions allow uniform access to the data and size properties of contigu-

163 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

They are equivalent to std::data, std::size, and std::empty from [\[10\]](#page-7-2).

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Template param:* size\_t I –

copying taking place.

*Syntax:* explicit in\_place\_index\_t ()=default;

*Description:* Denote an index-distinguishing operation to be performed in-place.

*Header file:* #include "ara/core/utility.h"

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

ous containers.

<span id="page-162-3"></span>**[SWS\_CORE\_04110]** d

<span id="page-162-1"></span>**[SWS\_CORE\_04032]** d

*Kind:* function

*Symbol:* in\_place\_index\_t()

<span id="page-162-2"></span>**[SWS\_CORE\_04033]**{DRAFT} d

*Kind:* variable *Symbol:* in\_place\_index *Scope:* namespace ara::core *Type:* in\_place\_index\_t< I >

*Scope:* struct ara::core::in\_place\_index\_t

*Syntax:* template <std::size\_t I>

<span id="page-162-0"></span>**8.1.17.3 Non-member container access**

*Header file:* #include "ara/core/utility.h"

*Template param:* std::size\_t I the index to address

*Description:* The singleton instances (one for each I) of in\_place\_index\_t.

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-163-1"></span>**[SWS\_CORE\_04112]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-163-2"></span>**[SWS\_CORE\_04113]** d

*Header file:* #include "ara/core/utility.h"

*Symbol:* data(T(&array)[N]) *Scope:* namespace ara::core

<span id="page-163-0"></span>**[SWS\_CORE\_04111]** d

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

164 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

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

165 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* const E \* a pointer to the first element of the std::initializer\_list

*Description:* Return a pointer to the block of memory that contains the elements of a std::initializer\_list.

*Parameters (in):* il the std::initializer\_list

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container *Return value:* decltype(c.size()) the size of the container

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-164-1"></span>**[SWS\_CORE\_04121]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-164-2"></span>**[SWS\_CORE\_04130]** d

<span id="page-164-0"></span>**[SWS\_CORE\_04120]** d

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

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-165-0"></span>**[SWS\_CORE\_04131]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

<span id="page-165-1"></span>**[SWS\_CORE\_04132]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-9-4)*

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

166 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Parameters (in):* il the std::initializer\_list

*Description:* Return whether the given std::initializer\_list is empty.

<span id="page-166-3"></span>AUTOSAR Adaptive Runtime for Applications was successfully initialized. Note that this is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log failed to correctly initialize. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors

successfully destroyed. Typical error cases to be reported here are that the user is still holding some resource inside the ARA. Note that this Result is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during deinitialization without

during initialization without ara::log.

<span id="page-166-0"></span>**8.1.18 Initialization and Shutdown**

<span id="page-166-1"></span>**[SWS\_CORE\_10001]**{DRAFT} d

*Scope:* namespace ara::core

*Syntax:* Result<void> Initialize () noexcept;

<span id="page-166-4"></span>to undefined behavior.

*Syntax:* Result<void> Deinitialize () noexcept;

*Kind:* function *Symbol:* Initialize()

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00011\)](#page-18-7)*

<span id="page-166-2"></span>**[SWS\_CORE\_10002]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function *Symbol:* Deinitialize()

*Header file:* #include "ara/core/initialization.h"

Applications.

This section describes the global initialization and shutdown functions that initialize resp. deinitialize data structures and threads of the AUTOSAR Runtime for Adaptive

*Return value:* ara::core::Result< void > A Result object that indicates whether the

*Description:* Initializes data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

*Return value:* ara::core::Result< void > A Result object that indicates whether the ARA was

5

167 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

ara::log.

Prior to this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that static memory initialization has completed. Depending on the individual functional cluster specification, the calling application may have to provide additional configuration data (e.g., set an Application ID for Logging) or make additional initailization calls (e.g., start a FindService in ara::com) before other API calls to the respective functional cluster can be made. Such calls must be made after the call to Initialize(). Calls to ARA APIs made before static initialization has completed lead to undefinded behavior. Calls made after static initialization has completed but before Initialize() was called will be rejected by the functional cluster implementation with an error or, if no error to be reported is defined, lead

4

*Description:* Destroy all data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

destruction of statically initialized data will lead to undefined behavior.

This section describes the APIs that constitute the explicit abnormal termination facility.

as base type for a type alias, which is defined in SWS\_CORE\_00050.

After this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that the static initialization has completed and destruciton of statically initialized data has not yet started. Calls made to ARA APIs after a call to

ara::core::Deinitialize() but before destruction of statically initialized data will be rejected with an error or, if no error is defined, lead to undefined behavior. Calls made to ARA APIs after the

This declaration exists only for providing a function type that includes "noexcept" and that acts

This compensates for the fact that the C++ standard (up to and including C++14) prohibits that

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00011\)](#page-18-7)*

*Header file:* #include "ara/core/initialization.h"

<span id="page-167-0"></span>**8.1.19 Abnormal process termination**

<span id="page-167-3"></span>**[SWS\_CORE\_00053]**{DRAFT} d

*Symbol:* AbortHandlerPrototype() *Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

*Syntax:* void AbortHandlerPrototype () noexcept;

*Description:* A function declaration with the correct prototype for SetAbortHandler().

<span id="page-167-4"></span>"noexcept" appears in an alias-declaration. There is no implementation of this function.

*Syntax:* using AbortHandler = decltype(&AbortHandlerPrototype);

168 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00132\)](#page-18-8)*

c*[\(RS\\_AP\\_00132\)](#page-18-8)*

<span id="page-167-2"></span>**[SWS\_CORE\_00051]** d

<span id="page-167-1"></span>**[SWS\_CORE\_00050]** d

*Kind:* type alias *Symbol:* AbortHandler *Scope:* namespace ara::core

*Derived from:* decltype(&AbortHandlerPrototype)

*Description:* The type of a handler for SetAbortHandler().

*Header file:* #include "ara/core/abort.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* thread-safe

c*[\(RS\\_AP\\_00132\)](#page-18-8)*

<span id="page-168-1"></span>**[SWS\_CORE\_00052]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* thread-safe

*Symbol:* Abort(const char \*text) *Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h" *Description:* Abort the current operation.

c*[\(RS\\_AP\\_00127,](#page-9-5) [RS\\_AP\\_00132,](#page-18-8) [RS\\_AP\\_00136\)](#page-18-6)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

*Symbol:* SetAbortHandler(AbortHandler handler)

*Syntax:* AbortHandler SetAbortHandler (AbortHandler handler) noexcept; *Parameters (in):* handler a custom Abort handler (or nullptr)

*Description:* Set a custom global Abort handler function and return the previously installed one.

an implementation-defined sequence.

*Syntax:* void Abort (const char \*text) noexcept;

*Return value:* AbortHandler the previously installed Abort handler (or nullptr if

*Parameters (in):* text a custom text to include in the log message being

169 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

with automatic storage duration are not called.

By setting nullptr, the implementation may restore the default handler instead.

This function can be called from multiple threads simultaneously; these calls are performed in

<span id="page-168-0"></span>output

This function will never return to its caller. The stack is not unwound: destructors of variables

<span id="page-168-2"></span>none was installed)

<span id="page-169-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Class* **ImplementationDataType**

<span id="page-169-1"></span>C-code.

*Element*, *Referrable*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

DataType.

definitions.

type.

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.1: ImplementationDataType**

170 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

<span id="page-170-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapter [8](#page-41-0) (["API specification"](#page-41-0)))

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

[ara::core::Initialize](#page-166-3) and [ara::core::Deinitialize](#page-166-4) initialize and deinitialize other Functional Clusters as necessary for the particular implementation. All Functional Clusters where this is necessary thus need to provide internal interfaces for

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

171 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

provider. Additional interfaces, parameters and return values can be added.

<span id="page-170-1"></span>**B.1 Overview**

<span id="page-170-2"></span>**B.2 Interface Tables**

<span id="page-170-3"></span>**B.2.1 Functional Cluster initialization**

their initialization and deinitialization.

appear as hyperlinks in the document.

<span id="page-170-4"></span>**C History of Specification Items**

might depend e.g. on the used Operating System.

can also be used for interaction between Functional Clusters.

<span id="page-171-0"></span>**C.1 Specification Item History of this document compared to**

5

172 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**AUTOSAR R19-11.**

<span id="page-171-1"></span>**C.1.1 Added Traceables in R20-11**

[\[SWS\\_CORE\\_00011\]](#page-33-3) AUTOSAR error domain range [\[SWS\\_CORE\\_00016\]](#page-33-6) Vendor-defined error domain range

**Number Heading**

[\[SWS\\_CORE\\_00053\]](#page-167-3) [\[SWS\\_CORE\\_00337\]](#page-93-1) [\[SWS\\_CORE\\_00355\]](#page-104-0) [\[SWS\\_CORE\\_00356\]](#page-104-1) [\[SWS\\_CORE\\_00614\]](#page-51-1) [\[SWS\\_CORE\\_00764\]](#page-62-1) [\[SWS\\_CORE\\_00770\]](#page-60-1) [\[SWS\\_CORE\\_00771\]](#page-60-2) [\[SWS\\_CORE\\_00772\]](#page-61-2) [\[SWS\\_CORE\\_00773\]](#page-61-3) [\[SWS\\_CORE\\_00864\]](#page-73-1) [\[SWS\\_CORE\\_00868\]](#page-72-1) [\[SWS\\_CORE\\_00869\]](#page-72-2) [\[SWS\\_CORE\\_00870\]](#page-75-3) [\[SWS\\_CORE\\_01210\]](#page-109-3) [\[SWS\\_CORE\\_01211\]](#page-109-4) [\[SWS\\_CORE\\_01212\]](#page-110-0) [\[SWS\\_CORE\\_01213\]](#page-110-1) [\[SWS\\_CORE\\_01214\]](#page-110-2) [\[SWS\\_CORE\\_01215\]](#page-110-3) [\[SWS\\_CORE\\_01216\]](#page-111-0) [\[SWS\\_CORE\\_01217\]](#page-111-1) [\[SWS\\_CORE\\_01218\]](#page-111-2) [\[SWS\\_CORE\\_01219\]](#page-111-3) [\[SWS\\_CORE\\_01220\]](#page-112-0) [\[SWS\\_CORE\\_01241\]](#page-112-1) [\[SWS\\_CORE\\_01242\]](#page-112-2) [\[SWS\\_CORE\\_01250\]](#page-113-0) [\[SWS\\_CORE\\_01251\]](#page-113-1) [\[SWS\\_CORE\\_01252\]](#page-113-2) [\[SWS\\_CORE\\_01253\]](#page-113-3) [\[SWS\\_CORE\\_01254\]](#page-114-0)

4

5

173 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_01255\]](#page-114-1) [\[SWS\\_CORE\\_01256\]](#page-114-2) [\[SWS\\_CORE\\_01257\]](#page-115-0) [\[SWS\\_CORE\\_01258\]](#page-115-1) [\[SWS\\_CORE\\_01259\]](#page-115-2) [\[SWS\\_CORE\\_01260\]](#page-116-0) [\[SWS\\_CORE\\_01261\]](#page-116-1) [\[SWS\\_CORE\\_01262\]](#page-116-2) [\[SWS\\_CORE\\_01263\]](#page-116-3) [\[SWS\\_CORE\\_01264\]](#page-117-0) [\[SWS\\_CORE\\_01265\]](#page-117-1) [\[SWS\\_CORE\\_01266\]](#page-117-2) [\[SWS\\_CORE\\_01267\]](#page-118-0) [\[SWS\\_CORE\\_01268\]](#page-118-1) [\[SWS\\_CORE\\_01269\]](#page-118-2) [\[SWS\\_CORE\\_01270\]](#page-118-3) [\[SWS\\_CORE\\_01271\]](#page-119-1) [\[SWS\\_CORE\\_01272\]](#page-119-2) [\[SWS\\_CORE\\_01280\]](#page-122-1) [\[SWS\\_CORE\\_01281\]](#page-123-0) [\[SWS\\_CORE\\_01282\]](#page-124-0) [\[SWS\\_CORE\\_01283\]](#page-124-1) [\[SWS\\_CORE\\_01284\]](#page-124-2) [\[SWS\\_CORE\\_01285\]](#page-123-1) [\[SWS\\_CORE\\_01290\]](#page-119-3) [\[SWS\\_CORE\\_01291\]](#page-120-0) [\[SWS\\_CORE\\_01292\]](#page-120-1) [\[SWS\\_CORE\\_01293\]](#page-121-0) [\[SWS\\_CORE\\_01294\]](#page-121-1) [\[SWS\\_CORE\\_01295\]](#page-121-2) [\[SWS\\_CORE\\_01980\]](#page-150-0) [\[SWS\\_CORE\\_01981\]](#page-151-1) [\[SWS\\_CORE\\_04023\]](#page-161-1) [\[SWS\\_CORE\\_04033\]](#page-162-2) [\[SWS\\_CORE\\_06237\]](#page-99-1) [\[SWS\\_CORE\\_06355\]](#page-108-1) [\[SWS\\_CORE\\_06356\]](#page-108-2) [\[SWS\\_CORE\\_06401\]](#page-151-2)

4

**Number Heading**

[\[SWS\\_CORE\\_10300\]](#page-25-0) ErrorCode type properties [\[SWS\\_CORE\\_10400\]](#page-26-0) ErrorDomain type properties [\[SWS\\_CORE\\_10900\]](#page-28-1) Error condition enumeration type [\[SWS\\_CORE\\_10901\]](#page-29-0) Error condition enumeration naming [\[SWS\\_CORE\\_10902\]](#page-29-1) Error condition enumeration contents [\[SWS\\_CORE\\_10903\]](#page-29-2) Error condition enumeration numbers [\[SWS\\_CORE\\_10910\]](#page-29-3) ErrorDomain exception base type

[\[SWS\\_CORE\\_10930\]](#page-29-6) ErrorDomain subclass type [\[SWS\\_CORE\\_10931\]](#page-30-0) ErrorDomain subclass naming

[\[SWS\\_CORE\\_10911\]](#page-29-4) ErrorDomain exception base type naming [\[SWS\\_CORE\\_10912\]](#page-29-5) ErrorDomain exception type hierarchy

[\[SWS\\_CORE\\_10932\]](#page-30-1) ErrorDomain subclass non-extensibility [\[SWS\\_CORE\\_10933\]](#page-30-2) ErrorDomain subclass Errc symbol

[\[SWS\\_CORE\\_10934\]](#page-30-3) ErrorDomain subclass Exception symbol

[\[SWS\\_CORE\\_10951\]](#page-30-5) ErrorDomain subclass shortname retrieval [\[SWS\\_CORE\\_10952\]](#page-30-6) ErrorDomain subclass unique identifier retrieval

[\[SWS\\_CORE\\_10982\]](#page-31-2) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10953\]](#page-30-7) Throwing ErrorCodes as exceptions [\[SWS\\_CORE\\_10980\]](#page-31-0) ErrorDomain subclass accessor function

[\[SWS\\_CORE\\_10991\]](#page-31-4) MakeErrorCode overload signature

[\[SWS\\_CORE\\_10999\]](#page-28-2) Custom error domain scope

[\[SWS\\_CORE\\_11200\]](#page-37-0) Array base behavior

[\[SWS\\_CORE\\_10950\]](#page-30-4) ErrorDomain subclass member function property

[\[SWS\\_CORE\\_10981\]](#page-31-1) ErrorDomain subclass accessor function naming

[\[SWS\\_CORE\\_10990\]](#page-31-3) MakeErrorCode overload for new error domains

5

174 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_06411\]](#page-152-0) [\[SWS\\_CORE\\_06412\]](#page-152-1) [\[SWS\\_CORE\\_06413\]](#page-152-2) [\[SWS\\_CORE\\_06414\]](#page-152-3) [\[SWS\\_CORE\\_06431\]](#page-153-1) [\[SWS\\_CORE\\_06432\]](#page-153-2) [\[SWS\\_CORE\\_08022\]](#page-154-1) [\[SWS\\_CORE\\_08023\]](#page-154-2) [\[SWS\\_CORE\\_08024\]](#page-155-2) [\[SWS\\_CORE\\_08025\]](#page-155-3) [\[SWS\\_CORE\\_08081\]](#page-158-0) [\[SWS\\_CORE\\_08082\]](#page-158-1)

4

**Table C.1: Added Traceables in R20-11**

5

175 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_90003\]](#page-21-0)

[\[SWS\\_CORE\\_00050\]](#page-167-1) [\[SWS\\_CORE\\_00051\]](#page-167-2) [\[SWS\\_CORE\\_00052\]](#page-168-1) [\[SWS\\_CORE\\_00110\]](#page-41-3) [\[SWS\\_CORE\\_00121\]](#page-41-4) [\[SWS\\_CORE\\_00122\]](#page-41-5) [\[SWS\\_CORE\\_00123\]](#page-42-0) [\[SWS\\_CORE\\_00131\]](#page-42-1) [\[SWS\\_CORE\\_00132\]](#page-42-2) [\[SWS\\_CORE\\_00133\]](#page-43-0) [\[SWS\\_CORE\\_00134\]](#page-43-1) [\[SWS\\_CORE\\_00135\]](#page-42-3) [\[SWS\\_CORE\\_00136\]](#page-43-2) [\[SWS\\_CORE\\_00137\]](#page-44-0) [\[SWS\\_CORE\\_00138\]](#page-44-1) [\[SWS\\_CORE\\_00151\]](#page-44-2) [\[SWS\\_CORE\\_00152\]](#page-45-0) [\[SWS\\_CORE\\_00153\]](#page-45-1) [\[SWS\\_CORE\\_00154\]](#page-45-2) [\[SWS\\_CORE\\_00321\]](#page-89-1)

[\[SWS\\_CORE\\_11800\]](#page-38-0) SteadyClock type requirements

[\[SWS\\_CORE\\_12402\]](#page-34-1) "Noreturn" property for Abort

[\[SWS\\_CORE\\_12403\]](#page-34-2) Logging of Explicit Operation Abortion

[\[SWS\\_CORE\\_12406\]](#page-35-2) Final action with a returning AbortHandler [\[SWS\\_CORE\\_12407\]](#page-34-4) Thread-safety of Explicit Operation Abortion

[\[SWS\\_CORE\\_90002\]](#page-20-3) Prevent multiple inclusion of header file

[\[SWS\\_CORE\\_12405\]](#page-35-1) Final action without AbortHandler

[\[SWS\\_CORE\\_11801\]](#page-38-1) Epoch of SteadyClock

[\[SWS\\_CORE\\_12404\]](#page-34-3) AbortHandler invocation

[\[SWS\\_CORE\\_90001\]](#page-20-2) Include folder structure

<span id="page-174-0"></span>**C.1.2 Changed Traceables in R20-11**

[\[SWS\\_CORE\\_00010\]](#page-33-2) Error domain identifier

**Number Heading**

4

5

176 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_00322\]](#page-89-2) [\[SWS\\_CORE\\_00323\]](#page-90-0) [\[SWS\\_CORE\\_00325\]](#page-90-1) [\[SWS\\_CORE\\_00326\]](#page-91-0) [\[SWS\\_CORE\\_00327\]](#page-91-1) [\[SWS\\_CORE\\_00328\]](#page-92-0) [\[SWS\\_CORE\\_00329\]](#page-92-1) [\[SWS\\_CORE\\_00330\]](#page-92-2) [\[SWS\\_CORE\\_00331\]](#page-93-0) [\[SWS\\_CORE\\_00332\]](#page-94-0) [\[SWS\\_CORE\\_00333\]](#page-90-2) [\[SWS\\_CORE\\_00334\]](#page-89-3) [\[SWS\\_CORE\\_00335\]](#page-90-3) [\[SWS\\_CORE\\_00336\]](#page-91-2) [\[SWS\\_CORE\\_00340\]](#page-100-1) [\[SWS\\_CORE\\_00341\]](#page-100-2) [\[SWS\\_CORE\\_00342\]](#page-100-3) [\[SWS\\_CORE\\_00343\]](#page-101-0) [\[SWS\\_CORE\\_00344\]](#page-102-0) [\[SWS\\_CORE\\_00345\]](#page-103-0) [\[SWS\\_CORE\\_00346\]](#page-103-1) [\[SWS\\_CORE\\_00349\]](#page-101-1) [\[SWS\\_CORE\\_00350\]](#page-101-2) [\[SWS\\_CORE\\_00351\]](#page-102-1) [\[SWS\\_CORE\\_00352\]](#page-102-2) [\[SWS\\_CORE\\_00353\]](#page-103-2) [\[SWS\\_CORE\\_00354\]](#page-103-3) [\[SWS\\_CORE\\_00361\]](#page-88-2) [\[SWS\\_CORE\\_00400\]](#page-84-2) [\[SWS\\_CORE\\_00411\]](#page-85-2) [\[SWS\\_CORE\\_00412\]](#page-85-3) [\[SWS\\_CORE\\_00421\]](#page-85-4) [\[SWS\\_CORE\\_00431\]](#page-86-0) [\[SWS\\_CORE\\_00432\]](#page-86-1) [\[SWS\\_CORE\\_00441\]](#page-86-2) [\[SWS\\_CORE\\_00442\]](#page-87-1) [\[SWS\\_CORE\\_00443\]](#page-87-2) [\[SWS\\_CORE\\_00444\]](#page-87-3)

4

5

177 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_00480\]](#page-87-4) [\[SWS\\_CORE\\_00490\]](#page-88-3) [\[SWS\\_CORE\\_00501\]](#page-46-1) [\[SWS\\_CORE\\_00512\]](#page-46-2) [\[SWS\\_CORE\\_00513\]](#page-46-3) [\[SWS\\_CORE\\_00514\]](#page-47-0) [\[SWS\\_CORE\\_00515\]](#page-47-1) [\[SWS\\_CORE\\_00516\]](#page-47-2) [\[SWS\\_CORE\\_00518\]](#page-48-1) [\[SWS\\_CORE\\_00519\]](#page-48-2) [\[SWS\\_CORE\\_00571\]](#page-48-3) [\[SWS\\_CORE\\_00572\]](#page-49-1) [\[SWS\\_CORE\\_00601\]](#page-49-2) [\[SWS\\_CORE\\_00611\]](#page-50-0) [\[SWS\\_CORE\\_00612\]](#page-50-1) [\[SWS\\_CORE\\_00613\]](#page-50-2) [\[SWS\\_CORE\\_00701\]](#page-51-2) [\[SWS\\_CORE\\_00711\]](#page-51-3) [\[SWS\\_CORE\\_00712\]](#page-52-0) [\[SWS\\_CORE\\_00721\]](#page-52-1) [\[SWS\\_CORE\\_00722\]](#page-52-2) [\[SWS\\_CORE\\_00723\]](#page-52-3) [\[SWS\\_CORE\\_00724\]](#page-53-0) [\[SWS\\_CORE\\_00725\]](#page-53-1) [\[SWS\\_CORE\\_00726\]](#page-53-2) [\[SWS\\_CORE\\_00727\]](#page-54-0) [\[SWS\\_CORE\\_00731\]](#page-54-1) [\[SWS\\_CORE\\_00732\]](#page-54-2) [\[SWS\\_CORE\\_00733\]](#page-54-3) [\[SWS\\_CORE\\_00734\]](#page-55-0) [\[SWS\\_CORE\\_00735\]](#page-55-1) [\[SWS\\_CORE\\_00736\]](#page-55-2) [\[SWS\\_CORE\\_00741\]](#page-56-2) [\[SWS\\_CORE\\_00742\]](#page-56-0) [\[SWS\\_CORE\\_00743\]](#page-56-1) [\[SWS\\_CORE\\_00744\]](#page-57-0) [\[SWS\\_CORE\\_00745\]](#page-57-1) [\[SWS\\_CORE\\_00751\]](#page-57-2)

4

5

178 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_00752\]](#page-58-0) [\[SWS\\_CORE\\_00753\]](#page-58-1) [\[SWS\\_CORE\\_00754\]](#page-59-0) [\[SWS\\_CORE\\_00755\]](#page-59-1) [\[SWS\\_CORE\\_00756\]](#page-59-2) [\[SWS\\_CORE\\_00757\]](#page-59-3) [\[SWS\\_CORE\\_00758\]](#page-60-0) [\[SWS\\_CORE\\_00759\]](#page-58-2) [\[SWS\\_CORE\\_00761\]](#page-61-0) [\[SWS\\_CORE\\_00762\]](#page-61-1) [\[SWS\\_CORE\\_00763\]](#page-62-0) [\[SWS\\_CORE\\_00765\]](#page-62-2) [\[SWS\\_CORE\\_00766\]](#page-63-0) [\[SWS\\_CORE\\_00767\]](#page-63-1) [\[SWS\\_CORE\\_00768\]](#page-64-1) [\[SWS\\_CORE\\_00769\]](#page-63-2) [\[SWS\\_CORE\\_00780\]](#page-75-1) [\[SWS\\_CORE\\_00781\]](#page-75-2) [\[SWS\\_CORE\\_00782\]](#page-76-0) [\[SWS\\_CORE\\_00783\]](#page-76-1) [\[SWS\\_CORE\\_00784\]](#page-77-0) [\[SWS\\_CORE\\_00785\]](#page-77-1) [\[SWS\\_CORE\\_00786\]](#page-77-2) [\[SWS\\_CORE\\_00787\]](#page-78-0) [\[SWS\\_CORE\\_00788\]](#page-78-1) [\[SWS\\_CORE\\_00789\]](#page-79-1) [\[SWS\\_CORE\\_00796\]](#page-79-2) [\[SWS\\_CORE\\_00801\]](#page-65-0) [\[SWS\\_CORE\\_00811\]](#page-65-1) [\[SWS\\_CORE\\_00812\]](#page-65-2) [\[SWS\\_CORE\\_00821\]](#page-65-3) [\[SWS\\_CORE\\_00823\]](#page-66-0) [\[SWS\\_CORE\\_00824\]](#page-66-1) [\[SWS\\_CORE\\_00825\]](#page-66-2) [\[SWS\\_CORE\\_00826\]](#page-66-3) [\[SWS\\_CORE\\_00827\]](#page-67-0) [\[SWS\\_CORE\\_00831\]](#page-67-1)

4

5

179 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_01390\]](#page-125-2) Global operator== for Vector [\[SWS\\_CORE\\_01391\]](#page-125-3) Global operator!= for Vector [\[SWS\\_CORE\\_01392\]](#page-126-1) Global operator< for Vector [\[SWS\\_CORE\\_01393\]](#page-126-2) Global operator<= for Vector [\[SWS\\_CORE\\_01394\]](#page-126-3) Global operator> for Vector [\[SWS\\_CORE\\_01395\]](#page-126-4) Global operator>= for Vector

[\[SWS\\_CORE\\_00834\]](#page-67-2) [\[SWS\\_CORE\\_00835\]](#page-68-0) [\[SWS\\_CORE\\_00836\]](#page-68-1) [\[SWS\\_CORE\\_00841\]](#page-68-2) [\[SWS\\_CORE\\_00842\]](#page-69-0) [\[SWS\\_CORE\\_00843\]](#page-69-1) [\[SWS\\_CORE\\_00844\]](#page-69-2) [\[SWS\\_CORE\\_00845\]](#page-70-0) [\[SWS\\_CORE\\_00851\]](#page-70-1) [\[SWS\\_CORE\\_00852\]](#page-70-2) [\[SWS\\_CORE\\_00853\]](#page-71-0) [\[SWS\\_CORE\\_00855\]](#page-71-1) [\[SWS\\_CORE\\_00857\]](#page-71-2) [\[SWS\\_CORE\\_00858\]](#page-71-3) [\[SWS\\_CORE\\_00861\]](#page-72-0) [\[SWS\\_CORE\\_00863\]](#page-73-0) [\[SWS\\_CORE\\_00865\]](#page-73-2) [\[SWS\\_CORE\\_00866\]](#page-74-0) [\[SWS\\_CORE\\_00867\]](#page-74-1) [\[SWS\\_CORE\\_01201\]](#page-109-2) [\[SWS\\_CORE\\_01296\]](#page-122-2)

[\[SWS\\_CORE\\_01900\]](#page-134-1) [\[SWS\\_CORE\\_01901\]](#page-134-2) [\[SWS\\_CORE\\_01911\]](#page-135-0) [\[SWS\\_CORE\\_01912\]](#page-135-1) [\[SWS\\_CORE\\_01913\]](#page-135-2) [\[SWS\\_CORE\\_01914\]](#page-136-0) [\[SWS\\_CORE\\_01915\]](#page-136-1) [\[SWS\\_CORE\\_01916\]](#page-136-2) [\[SWS\\_CORE\\_01917\]](#page-137-0) [\[SWS\\_CORE\\_01918\]](#page-137-1)

4

5

180 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_01919\]](#page-137-2) [\[SWS\\_CORE\\_01920\]](#page-138-0) [\[SWS\\_CORE\\_01921\]](#page-136-3) [\[SWS\\_CORE\\_01931\]](#page-138-1) [\[SWS\\_CORE\\_01941\]](#page-138-2) [\[SWS\\_CORE\\_01942\]](#page-138-3) [\[SWS\\_CORE\\_01943\]](#page-139-0) [\[SWS\\_CORE\\_01944\]](#page-139-1) [\[SWS\\_CORE\\_01945\]](#page-139-2) [\[SWS\\_CORE\\_01946\]](#page-140-0) [\[SWS\\_CORE\\_01947\]](#page-140-1) [\[SWS\\_CORE\\_01948\]](#page-141-0) [\[SWS\\_CORE\\_01949\]](#page-141-1) [\[SWS\\_CORE\\_01950\]](#page-141-2) [\[SWS\\_CORE\\_01951\]](#page-142-0) [\[SWS\\_CORE\\_01952\]](#page-142-1) [\[SWS\\_CORE\\_01961\]](#page-142-2) [\[SWS\\_CORE\\_01962\]](#page-143-0) [\[SWS\\_CORE\\_01963\]](#page-143-1) [\[SWS\\_CORE\\_01964\]](#page-143-2) [\[SWS\\_CORE\\_01965\]](#page-144-0) [\[SWS\\_CORE\\_01966\]](#page-144-1) [\[SWS\\_CORE\\_01967\]](#page-144-2) [\[SWS\\_CORE\\_01968\]](#page-145-0) [\[SWS\\_CORE\\_01969\]](#page-145-1) [\[SWS\\_CORE\\_01970\]](#page-145-2) [\[SWS\\_CORE\\_01971\]](#page-146-0) [\[SWS\\_CORE\\_01972\]](#page-146-1) [\[SWS\\_CORE\\_01973\]](#page-146-2) [\[SWS\\_CORE\\_01974\]](#page-146-3) [\[SWS\\_CORE\\_01975\]](#page-147-0) [\[SWS\\_CORE\\_01976\]](#page-147-1) [\[SWS\\_CORE\\_01977\]](#page-147-2) [\[SWS\\_CORE\\_01978\]](#page-148-0) [\[SWS\\_CORE\\_01979\]](#page-148-1) [\[SWS\\_CORE\\_01990\]](#page-148-2) [\[SWS\\_CORE\\_01991\]](#page-149-0)

4

[\[SWS\\_CORE\\_03323\]](#page-133-5) Comparison of subsequence with a subsequence of a StringView

5

181 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_03303\]](#page-130-1) Constructor from implicit StringView [\[SWS\\_CORE\\_03306\]](#page-130-4) Assignment from implicit StringView [\[SWS\\_CORE\\_03309\]](#page-131-1) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-131-5) Replacement with implicit StringView

[\[SWS\\_CORE\\_03311\]](#page-131-3) Insertion of implicit StringView

[\[SWS\\_CORE\\_01992\]](#page-149-1) [\[SWS\\_CORE\\_01993\]](#page-149-2) [\[SWS\\_CORE\\_01994\]](#page-150-1)

[\[SWS\\_CORE\\_04011\]](#page-159-3) [\[SWS\\_CORE\\_04012\]](#page-160-0) [\[SWS\\_CORE\\_04013\]](#page-160-1) [\[SWS\\_CORE\\_04021\]](#page-160-2) [\[SWS\\_CORE\\_04022\]](#page-161-0) [\[SWS\\_CORE\\_04031\]](#page-161-2) [\[SWS\\_CORE\\_04032\]](#page-162-1) [\[SWS\\_CORE\\_04110\]](#page-162-3) [\[SWS\\_CORE\\_04111\]](#page-163-0) [\[SWS\\_CORE\\_04112\]](#page-163-1) [\[SWS\\_CORE\\_04113\]](#page-163-2) [\[SWS\\_CORE\\_04120\]](#page-164-0) [\[SWS\\_CORE\\_04121\]](#page-164-1) [\[SWS\\_CORE\\_04130\]](#page-164-2) [\[SWS\\_CORE\\_04131\]](#page-165-0) [\[SWS\\_CORE\\_04132\]](#page-165-1) [\[SWS\\_CORE\\_04200\]](#page-159-4) [\[SWS\\_CORE\\_05200\]](#page-80-2) [\[SWS\\_CORE\\_05211\]](#page-80-3) [\[SWS\\_CORE\\_05212\]](#page-80-4) [\[SWS\\_CORE\\_05221\]](#page-81-1) [\[SWS\\_CORE\\_05231\]](#page-81-2) [\[SWS\\_CORE\\_05232\]](#page-81-3) [\[SWS\\_CORE\\_05241\]](#page-81-4) [\[SWS\\_CORE\\_05242\]](#page-82-0) [\[SWS\\_CORE\\_05243\]](#page-82-1) [\[SWS\\_CORE\\_05244\]](#page-82-2) [\[SWS\\_CORE\\_05280\]](#page-83-2)

4

5

182 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_05290\]](#page-83-3) [\[SWS\\_CORE\\_06221\]](#page-94-1) [\[SWS\\_CORE\\_06222\]](#page-95-0) [\[SWS\\_CORE\\_06223\]](#page-95-1) [\[SWS\\_CORE\\_06225\]](#page-96-0) [\[SWS\\_CORE\\_06226\]](#page-96-1) [\[SWS\\_CORE\\_06227\]](#page-97-0) [\[SWS\\_CORE\\_06228\]](#page-97-1) [\[SWS\\_CORE\\_06229\]](#page-98-0) [\[SWS\\_CORE\\_06230\]](#page-98-1) [\[SWS\\_CORE\\_06231\]](#page-98-2) [\[SWS\\_CORE\\_06232\]](#page-99-0) [\[SWS\\_CORE\\_06233\]](#page-95-2) [\[SWS\\_CORE\\_06234\]](#page-95-3) [\[SWS\\_CORE\\_06235\]](#page-96-2) [\[SWS\\_CORE\\_06236\]](#page-97-2) [\[SWS\\_CORE\\_06340\]](#page-104-2) [\[SWS\\_CORE\\_06341\]](#page-105-0) [\[SWS\\_CORE\\_06342\]](#page-105-1) [\[SWS\\_CORE\\_06343\]](#page-106-0) [\[SWS\\_CORE\\_06344\]](#page-107-0) [\[SWS\\_CORE\\_06345\]](#page-107-1) [\[SWS\\_CORE\\_06349\]](#page-106-1) [\[SWS\\_CORE\\_06350\]](#page-105-2) [\[SWS\\_CORE\\_06351\]](#page-106-2) [\[SWS\\_CORE\\_06352\]](#page-106-3) [\[SWS\\_CORE\\_06353\]](#page-107-2) [\[SWS\\_CORE\\_06354\]](#page-108-0) [\[SWS\\_CORE\\_08001\]](#page-153-3) [\[SWS\\_CORE\\_08021\]](#page-154-0) [\[SWS\\_CORE\\_08029\]](#page-155-0) [\[SWS\\_CORE\\_08032\]](#page-155-1) [\[SWS\\_CORE\\_08041\]](#page-157-0) [\[SWS\\_CORE\\_08042\]](#page-156-0) [\[SWS\\_CORE\\_08043\]](#page-156-1) [\[SWS\\_CORE\\_08044\]](#page-156-2) [\[SWS\\_CORE\\_08045\]](#page-157-1)

4

**Table C.2: Changed Traceables in R20-11**

<span id="page-182-1"></span>**C.2 Specification Item History of this document compared to**

5

183 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

<span id="page-182-0"></span>**C.1.3 Deleted Traceables in R20-11**

**AUTOSAR R19-03.**

<span id="page-182-2"></span>**C.2.1 Added Traceables in R19-11**

[\[SWS\\_CORE\\_00003\]](#page-23-2) Handling of Violations [\[SWS\\_CORE\\_00004\]](#page-24-0) Handling of Corruptions

[\[SWS\\_CORE\\_00014\]](#page-33-5) The Core error domain

[\[SWS\\_CORE\\_00005\]](#page-24-1) Handling of failed default allocations

**Number Heading**

[\[SWS\\_CORE\\_00050\]](#page-167-1) [\[SWS\\_CORE\\_00051\]](#page-167-2) [\[SWS\\_CORE\\_00052\]](#page-168-1) [\[SWS\\_CORE\\_00131\]](#page-42-1) [\[SWS\\_CORE\\_00132\]](#page-42-2) [\[SWS\\_CORE\\_00133\]](#page-43-0) [\[SWS\\_CORE\\_00134\]](#page-43-1) [\[SWS\\_CORE\\_00135\]](#page-42-3) [\[SWS\\_CORE\\_00136\]](#page-43-2) [\[SWS\\_CORE\\_00137\]](#page-44-0) [\[SWS\\_CORE\\_00138\]](#page-44-1) [\[SWS\\_CORE\\_00151\]](#page-44-2) [\[SWS\\_CORE\\_00152\]](#page-45-0) [\[SWS\\_CORE\\_00153\]](#page-45-1) [\[SWS\\_CORE\\_00154\]](#page-45-2)

[\[SWS\\_CORE\\_10109\]](#page-40-2) Equality comparison for ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-40-3) Non-equality comparison for ara::core::Byte

[\[SWS\\_CORE\\_08046\]](#page-157-2) [\[SWS\\_CORE\\_10001\]](#page-166-1) [\[SWS\\_CORE\\_10002\]](#page-166-2)

none

4

5

184 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_00322\]](#page-89-2) [\[SWS\\_CORE\\_00323\]](#page-90-0) [\[SWS\\_CORE\\_00325\]](#page-90-1) [\[SWS\\_CORE\\_00326\]](#page-91-0) [\[SWS\\_CORE\\_00327\]](#page-91-1) [\[SWS\\_CORE\\_00328\]](#page-92-0) [\[SWS\\_CORE\\_00329\]](#page-92-1) [\[SWS\\_CORE\\_00330\]](#page-92-2) [\[SWS\\_CORE\\_00331\]](#page-93-0) [\[SWS\\_CORE\\_00332\]](#page-94-0) [\[SWS\\_CORE\\_00333\]](#page-90-2) [\[SWS\\_CORE\\_00334\]](#page-89-3) [\[SWS\\_CORE\\_00335\]](#page-90-3) [\[SWS\\_CORE\\_00336\]](#page-91-2) [\[SWS\\_CORE\\_00341\]](#page-100-2) [\[SWS\\_CORE\\_00342\]](#page-100-3) [\[SWS\\_CORE\\_00343\]](#page-101-0) [\[SWS\\_CORE\\_00344\]](#page-102-0) [\[SWS\\_CORE\\_00345\]](#page-103-0) [\[SWS\\_CORE\\_00346\]](#page-103-1) [\[SWS\\_CORE\\_00349\]](#page-101-1) [\[SWS\\_CORE\\_00350\]](#page-101-2) [\[SWS\\_CORE\\_00351\]](#page-102-1) [\[SWS\\_CORE\\_00352\]](#page-102-2) [\[SWS\\_CORE\\_00353\]](#page-103-2) [\[SWS\\_CORE\\_00354\]](#page-103-3) [\[SWS\\_CORE\\_00412\]](#page-85-3) [\[SWS\\_CORE\\_00441\]](#page-86-2) [\[SWS\\_CORE\\_00442\]](#page-87-1) [\[SWS\\_CORE\\_00443\]](#page-87-2) [\[SWS\\_CORE\\_00444\]](#page-87-3) [\[SWS\\_CORE\\_00480\]](#page-87-4) [\[SWS\\_CORE\\_00490\]](#page-88-3) [\[SWS\\_CORE\\_00512\]](#page-46-2) [\[SWS\\_CORE\\_00513\]](#page-46-3) [\[SWS\\_CORE\\_00514\]](#page-47-0) [\[SWS\\_CORE\\_00515\]](#page-47-1) [\[SWS\\_CORE\\_00516\]](#page-47-2)

4

5

185 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_00518\]](#page-48-1) [\[SWS\\_CORE\\_00519\]](#page-48-2) [\[SWS\\_CORE\\_00571\]](#page-48-3) [\[SWS\\_CORE\\_00572\]](#page-49-1) [\[SWS\\_CORE\\_00611\]](#page-50-0) [\[SWS\\_CORE\\_00612\]](#page-50-1) [\[SWS\\_CORE\\_00613\]](#page-50-2) [\[SWS\\_CORE\\_00721\]](#page-52-1) [\[SWS\\_CORE\\_00722\]](#page-52-2) [\[SWS\\_CORE\\_00723\]](#page-52-3) [\[SWS\\_CORE\\_00724\]](#page-53-0) [\[SWS\\_CORE\\_00725\]](#page-53-1) [\[SWS\\_CORE\\_00726\]](#page-53-2) [\[SWS\\_CORE\\_00727\]](#page-54-0) [\[SWS\\_CORE\\_00731\]](#page-54-1) [\[SWS\\_CORE\\_00732\]](#page-54-2) [\[SWS\\_CORE\\_00733\]](#page-54-3) [\[SWS\\_CORE\\_00734\]](#page-55-0) [\[SWS\\_CORE\\_00735\]](#page-55-1) [\[SWS\\_CORE\\_00736\]](#page-55-2) [\[SWS\\_CORE\\_00741\]](#page-56-2) [\[SWS\\_CORE\\_00742\]](#page-56-0) [\[SWS\\_CORE\\_00743\]](#page-56-1) [\[SWS\\_CORE\\_00744\]](#page-57-0) [\[SWS\\_CORE\\_00745\]](#page-57-1) [\[SWS\\_CORE\\_00751\]](#page-57-2) [\[SWS\\_CORE\\_00752\]](#page-58-0) [\[SWS\\_CORE\\_00753\]](#page-58-1) [\[SWS\\_CORE\\_00754\]](#page-59-0) [\[SWS\\_CORE\\_00755\]](#page-59-1) [\[SWS\\_CORE\\_00756\]](#page-59-2) [\[SWS\\_CORE\\_00757\]](#page-59-3) [\[SWS\\_CORE\\_00758\]](#page-60-0) [\[SWS\\_CORE\\_00759\]](#page-58-2) [\[SWS\\_CORE\\_00761\]](#page-61-0) [\[SWS\\_CORE\\_00762\]](#page-61-1) [\[SWS\\_CORE\\_00763\]](#page-62-0) [\[SWS\\_CORE\\_00765\]](#page-62-2)

4

5

186 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_00766\]](#page-63-0) [\[SWS\\_CORE\\_00767\]](#page-63-1) [\[SWS\\_CORE\\_00768\]](#page-64-1) [\[SWS\\_CORE\\_00769\]](#page-63-2) [\[SWS\\_CORE\\_00780\]](#page-75-1) [\[SWS\\_CORE\\_00781\]](#page-75-2) [\[SWS\\_CORE\\_00782\]](#page-76-0) [\[SWS\\_CORE\\_00783\]](#page-76-1) [\[SWS\\_CORE\\_00784\]](#page-77-0) [\[SWS\\_CORE\\_00785\]](#page-77-1) [\[SWS\\_CORE\\_00786\]](#page-77-2) [\[SWS\\_CORE\\_00787\]](#page-78-0) [\[SWS\\_CORE\\_00788\]](#page-78-1) [\[SWS\\_CORE\\_00789\]](#page-79-1) [\[SWS\\_CORE\\_00796\]](#page-79-2) [\[SWS\\_CORE\\_00821\]](#page-65-3) [\[SWS\\_CORE\\_00823\]](#page-66-0) [\[SWS\\_CORE\\_00824\]](#page-66-1) [\[SWS\\_CORE\\_00825\]](#page-66-2) [\[SWS\\_CORE\\_00826\]](#page-66-3) [\[SWS\\_CORE\\_00827\]](#page-67-0) [\[SWS\\_CORE\\_00831\]](#page-67-1) [\[SWS\\_CORE\\_00834\]](#page-67-2) [\[SWS\\_CORE\\_00835\]](#page-68-0) [\[SWS\\_CORE\\_00836\]](#page-68-1) [\[SWS\\_CORE\\_00841\]](#page-68-2) [\[SWS\\_CORE\\_00842\]](#page-69-0) [\[SWS\\_CORE\\_00843\]](#page-69-1) [\[SWS\\_CORE\\_00844\]](#page-69-2) [\[SWS\\_CORE\\_00845\]](#page-70-0) [\[SWS\\_CORE\\_00851\]](#page-70-1) [\[SWS\\_CORE\\_00852\]](#page-70-2) [\[SWS\\_CORE\\_00853\]](#page-71-0) [\[SWS\\_CORE\\_00855\]](#page-71-1) [\[SWS\\_CORE\\_00857\]](#page-71-2) [\[SWS\\_CORE\\_00858\]](#page-71-3) [\[SWS\\_CORE\\_00861\]](#page-72-0)

4

5

187 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_00863\]](#page-73-0) [\[SWS\\_CORE\\_00865\]](#page-73-2) [\[SWS\\_CORE\\_00866\]](#page-74-0) [\[SWS\\_CORE\\_00867\]](#page-74-1) [\[SWS\\_CORE\\_01941\]](#page-138-2) [\[SWS\\_CORE\\_01942\]](#page-138-3) [\[SWS\\_CORE\\_01943\]](#page-139-0) [\[SWS\\_CORE\\_01944\]](#page-139-1) [\[SWS\\_CORE\\_01945\]](#page-139-2) [\[SWS\\_CORE\\_01946\]](#page-140-0) [\[SWS\\_CORE\\_01947\]](#page-140-1) [\[SWS\\_CORE\\_01948\]](#page-141-0) [\[SWS\\_CORE\\_01949\]](#page-141-1) [\[SWS\\_CORE\\_01950\]](#page-141-2) [\[SWS\\_CORE\\_01951\]](#page-142-0) [\[SWS\\_CORE\\_01952\]](#page-142-1) [\[SWS\\_CORE\\_01961\]](#page-142-2) [\[SWS\\_CORE\\_01962\]](#page-143-0) [\[SWS\\_CORE\\_01963\]](#page-143-1) [\[SWS\\_CORE\\_01964\]](#page-143-2) [\[SWS\\_CORE\\_01965\]](#page-144-0) [\[SWS\\_CORE\\_01966\]](#page-144-1) [\[SWS\\_CORE\\_01967\]](#page-144-2) [\[SWS\\_CORE\\_01968\]](#page-145-0) [\[SWS\\_CORE\\_01969\]](#page-145-1) [\[SWS\\_CORE\\_01970\]](#page-145-2) [\[SWS\\_CORE\\_01971\]](#page-146-0) [\[SWS\\_CORE\\_01972\]](#page-146-1) [\[SWS\\_CORE\\_01973\]](#page-146-2) [\[SWS\\_CORE\\_01974\]](#page-146-3) [\[SWS\\_CORE\\_01975\]](#page-147-0) [\[SWS\\_CORE\\_01976\]](#page-147-1) [\[SWS\\_CORE\\_01977\]](#page-147-2) [\[SWS\\_CORE\\_01978\]](#page-148-0) [\[SWS\\_CORE\\_01979\]](#page-148-1) [\[SWS\\_CORE\\_01990\]](#page-148-2) [\[SWS\\_CORE\\_01991\]](#page-149-0)

4

5

188 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

**Number Heading**

[\[SWS\\_CORE\\_03000\]](#page-129-3) BasicString type

[\[SWS\\_CORE\\_01992\]](#page-149-1) [\[SWS\\_CORE\\_01993\]](#page-149-2) [\[SWS\\_CORE\\_01994\]](#page-150-1)

[\[SWS\\_CORE\\_04012\]](#page-160-0) [\[SWS\\_CORE\\_04022\]](#page-161-0) [\[SWS\\_CORE\\_04032\]](#page-162-1) [\[SWS\\_CORE\\_04110\]](#page-162-3) [\[SWS\\_CORE\\_04111\]](#page-163-0) [\[SWS\\_CORE\\_04112\]](#page-163-1) [\[SWS\\_CORE\\_04113\]](#page-163-2) [\[SWS\\_CORE\\_04120\]](#page-164-0) [\[SWS\\_CORE\\_04121\]](#page-164-1) [\[SWS\\_CORE\\_04130\]](#page-164-2) [\[SWS\\_CORE\\_04131\]](#page-165-0) [\[SWS\\_CORE\\_04132\]](#page-165-1) [\[SWS\\_CORE\\_04200\]](#page-159-4) [\[SWS\\_CORE\\_05200\]](#page-80-2) [\[SWS\\_CORE\\_05211\]](#page-80-3) [\[SWS\\_CORE\\_05212\]](#page-80-4) [\[SWS\\_CORE\\_05221\]](#page-81-1) [\[SWS\\_CORE\\_05231\]](#page-81-2) [\[SWS\\_CORE\\_05232\]](#page-81-3) [\[SWS\\_CORE\\_05241\]](#page-81-4) [\[SWS\\_CORE\\_05242\]](#page-82-0) [\[SWS\\_CORE\\_05243\]](#page-82-1) [\[SWS\\_CORE\\_05244\]](#page-82-2) [\[SWS\\_CORE\\_05280\]](#page-83-2) [\[SWS\\_CORE\\_05290\]](#page-83-3) [\[SWS\\_CORE\\_06221\]](#page-94-1) [\[SWS\\_CORE\\_06222\]](#page-95-0) [\[SWS\\_CORE\\_06223\]](#page-95-1) [\[SWS\\_CORE\\_06225\]](#page-96-0) [\[SWS\\_CORE\\_06226\]](#page-96-1) [\[SWS\\_CORE\\_06227\]](#page-97-0) [\[SWS\\_CORE\\_06228\]](#page-97-1) [\[SWS\\_CORE\\_06229\]](#page-98-0)

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-39-1) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-39-2) Size of type ara::core::Byte

[\[SWS\\_CORE\\_10102\]](#page-39-3) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-39-4) Creation of ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-39-6) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-39-7) Implicit conversion from other types

[\[SWS\\_CORE\\_10104\]](#page-39-5) Default-constructed ara::core::Byte instances

5

189 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_06230\]](#page-98-1) [\[SWS\\_CORE\\_06231\]](#page-98-2) [\[SWS\\_CORE\\_06232\]](#page-99-0) [\[SWS\\_CORE\\_06233\]](#page-95-2) [\[SWS\\_CORE\\_06234\]](#page-95-3) [\[SWS\\_CORE\\_06235\]](#page-96-2) [\[SWS\\_CORE\\_06236\]](#page-97-2) [\[SWS\\_CORE\\_06340\]](#page-104-2) [\[SWS\\_CORE\\_06341\]](#page-105-0) [\[SWS\\_CORE\\_06342\]](#page-105-1) [\[SWS\\_CORE\\_06343\]](#page-106-0) [\[SWS\\_CORE\\_06344\]](#page-107-0) [\[SWS\\_CORE\\_06345\]](#page-107-1) [\[SWS\\_CORE\\_06349\]](#page-106-1) [\[SWS\\_CORE\\_06350\]](#page-105-2) [\[SWS\\_CORE\\_06351\]](#page-106-2) [\[SWS\\_CORE\\_06352\]](#page-106-3) [\[SWS\\_CORE\\_06353\]](#page-107-2) [\[SWS\\_CORE\\_06354\]](#page-108-0) [\[SWS\\_CORE\\_08021\]](#page-154-0) [\[SWS\\_CORE\\_08029\]](#page-155-0) [\[SWS\\_CORE\\_08032\]](#page-155-1) [\[SWS\\_CORE\\_08041\]](#page-157-0) [\[SWS\\_CORE\\_08042\]](#page-156-0) [\[SWS\\_CORE\\_08043\]](#page-156-1) [\[SWS\\_CORE\\_08044\]](#page-156-2) [\[SWS\\_CORE\\_08045\]](#page-157-1) [\[SWS\\_CORE\\_08046\]](#page-157-2) [\[SWS\\_CORE\\_10001\]](#page-166-1) [\[SWS\\_CORE\\_10002\]](#page-166-2)

4

**Table C.3: Added Traceables in R19-11**

**Number Heading**

[\[SWS\\_CORE\\_10107\]](#page-40-0) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-40-1) Conversion to unsigned char

[\[SWS\\_CORE\\_10201\]](#page-36-5) Validation of meta-model paths

<span id="page-189-0"></span>**C.2.2 Changed Traceables in R19-11**

[\[SWS\\_CORE\\_00002\]](#page-23-1) Handling of Errors

[\[SWS\\_CORE\\_03001\]](#page-129-4) String type

**Number Heading**

[\[SWS\\_CORE\\_10109\]](#page-40-2) Equality comparison for byte ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-40-3) Non-equality comparison for byte ara::core::Byte

[\[SWS\\_CORE\\_10200\]](#page-36-4) Valid InstanceSpecifier representations

[\[SWS\\_CORE\\_10202\]](#page-36-6) Construction of InstanceSpecifier objects

[\[SWS\\_CORE\\_00040\]](#page-36-3) Errors originating from C++ standard classes

[\[SWS\\_CORE\\_03296\]](#page-133-0) swap overload for BasicString [\[SWS\\_CORE\\_03301\]](#page-129-5) Implicit conversion to StringView [\[SWS\\_CORE\\_03302\]](#page-130-0) Constructor from StringView

[\[SWS\\_CORE\\_03304\]](#page-130-2) operator= from StringView [\[SWS\\_CORE\\_03305\]](#page-130-3) Assignment from StringView

[\[SWS\\_CORE\\_03307\]](#page-130-5) operator+ from StringView [\[SWS\\_CORE\\_03308\]](#page-131-0) Concatenation of StringView

[\[SWS\\_CORE\\_03310\]](#page-131-2) Insertion of StringView

[\[SWS\\_CORE\\_03303\]](#page-130-1) Constructor from implicit StringView

[\[SWS\\_CORE\\_03306\]](#page-130-4) Assignment from implicit StringView

[\[SWS\\_CORE\\_03309\]](#page-131-1) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-131-5) Replacement with implicit StringView

[\[SWS\\_CORE\\_03314\]](#page-132-0) Replacement of iterator range with StringView

[\[SWS\\_CORE\\_03317\]](#page-132-3) Forward-find of character set within a StringView [\[SWS\\_CORE\\_03318\]](#page-132-4) Reverse-find of character set within a StringView [\[SWS\\_CORE\\_03319\]](#page-133-1) Forward-find of character set not within a StringView [\[SWS\\_CORE\\_03320\]](#page-133-2) Reverse-find of character set not within a StringView

5

190 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_03311\]](#page-131-3) Insertion of implicit StringView [\[SWS\\_CORE\\_03312\]](#page-131-4) Replacement with StringView

[\[SWS\\_CORE\\_03315\]](#page-132-1) Forward-find a StringView [\[SWS\\_CORE\\_03316\]](#page-132-2) Reverse-find a StringView

[\[SWS\\_CORE\\_03321\]](#page-133-3) Comparison with a StringView

4

**Table C.4: Changed Traceables in R19-11**

**Table C.5: Deleted Traceables in R19-11**

191 of 191 Document ID 903: AUTOSAR\_SWS\_AdaptiveCore

[\[SWS\\_CORE\\_03323\]](#page-133-5) Comparison of subsequence with a subsequence of a StringView

[\[SWS\\_CORE\\_03322\]](#page-133-4) Comparison of subsequence with a StringView

**Number Heading**

**Number Heading**

<span id="page-190-0"></span>**C.2.3 Deleted Traceables in R19-11**

[SWS\_CORE\_00001] Handling of Fatal Errors [SWS\_CORE\_00012] The POSIX error domain