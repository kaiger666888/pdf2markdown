• Rework error handling definitions • Add specifications of BasicString and

Byte, and add overloads and template specializations for ErrorCode, Result, Future, and

InstanceSpecifier arguments, and rework the specification of its construction mechanism

• Rework ErrorCode to get rid of "User

• Replace PosixErrorDomain with

• Changed Document Status from

• Add specification of the template specialization Result<void, E>

Document ID 903: AUTOSAR\_SWS\_CoreTypes

• Rename FutureErrorDomain

• Add bits about validity of

Message" and make "SupportDataType" implementation-defined

CoreErrorDomain

accessor function

Final to published

Promise

**Document Title** Specification of Core Types for

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

1 of 136

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 903

Adaptive Platform

• Add chapter 2 with acronyms

• Add classes representing the

the error handling approach

current specifications

other modules • Add chapter 7

8

chapter 8

• Initial Release

— AUTOSAR CONFIDENTIAL —

the C++ standard

• Add chapter 4 with limitations of the

• Add chapter 5 with dependencies to

approach to error handling to chapter

• Adapt classes Future and Promise to

• Add global functions for initialization and shutdown of the framework • Add class InstanceSpecifier to

• Add more types and functions from

Document ID 903: AUTOSAR\_SWS\_CoreTypes

2018-10-31 18-10

2018-03-29 18-03

2 of 136

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 136

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-5-1) 6

[3 Related documentation](#page-5-2) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Dependencies to other modules](#page-6-3) 7

[6 Requirements Tracing](#page-7-0) 8

[7 Functional Specification](#page-15-0) 16

[8 API specification](#page-26-0) 27

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

8.1 [ErrorDomain](#page-26-1) data type . . . . . . . . . . . . . . . . . . . . . . . . . . 27 8.2 [ErrorCode](#page-31-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 8.2.1 ErrorCode [global operators](#page-34-0) . . . . . . . . . . . . . . . . . . 35 8.3 [Exception](#page-35-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 8.4 Result [data type](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 8.4.1 Result<void, E> [template specialization](#page-48-0) . . . . . . . . . 49 [8.4.2 Global function overloads](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58 [8.5 Core Error Domain](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.5.1 CORE error codes](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . 63

[7.1 Error handling](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Types of unsuccessful operations](#page-15-2) . . . . . . . . . . . . . . . 16 [7.1.2 Traditional error handling in C and C++](#page-15-3) . . . . . . . . . . . . 16 [7.1.3 Handling of unsuccessful operations in the Adaptive Platform](#page-16-0) 17 [7.1.3.1 ErrorCode](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3.2 ErrorDomain](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3.3 Result](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.3.4 Future and Promise](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [7.1.4 Duality of ErrorCode and exceptions](#page-20-0) . . . . . . . . . . . . . . 21 [7.1.5 Exception hierarchy](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.6 Creating new error domains](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [7.1.7 AUTOSAR error domains](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.2 Advanced data types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 AUTOSAR types](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1.1 InstanceSpecifier](#page-22-3) . . . . . . . . . . . . . . . . . . . . 23 [7.2.2 Types derived from the C++ standard](#page-23-0) . . . . . . . . . . . . . 24 [7.2.2.1 Types taken from the C++11 standard](#page-23-1) . . . . . . . . 24 [7.2.2.2 Types taken from newer C++ standards](#page-24-0) . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-5-3) . . . . . . . . . . . . 6

[4.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Applicability to car domains](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

4 of 136

8.5.2 [CoreException](#page-62-2) type . . . . . . . . . . . . . . . . . . . . . . 63 8.5.3 [CoreErrorDomain](#page-63-0) type . . . . . . . . . . . . . . . . . . . . 64 8.5.4 [GetCoreErrorDomain](#page-65-0) accessor function . . . . . . . . . . 66 8.5.5 MakeErrorCode overload for [CoreErrorDomain](#page-65-1) . . . . . 66 8.6 Future and Promise [data types](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 8.6.1 [future\\_errc](#page-66-1) enumeration . . . . . . . . . . . . . . . . . . 67 8.6.2 [FutureException](#page-67-0) type . . . . . . . . . . . . . . . . . . . . 68 8.6.3 [FutureErrorDomain](#page-68-0) type . . . . . . . . . . . . . . . . . . 69 8.6.4 [FutureErrorDomain](#page-70-0) accessor function . . . . . . . . . . . 71 8.6.5 MakeErrorCode overload for [FutureErrorDomain](#page-70-1) . . . . 71 8.6.6 [future\\_status](#page-70-2) enumeration . . . . . . . . . . . . . . . . . 71 8.6.7 Future [data type](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 8.6.7.1 Future<void, E> [template specialization](#page-76-0) . . . . . 77 8.6.8 [Promise](#page-81-0) data type . . . . . . . . . . . . . . . . . . . . . . . 82 8.6.8.1 Promise<void, E> [template specialization](#page-85-0) . . . . 86

8.7 Array [data type](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 8.8 Vector [data type](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 8.9 Map [data type](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 8.10 [Optional](#page-91-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 8.11 Variant [data type](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 8.12 [StringView](#page-93-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.13 String data types](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 8.14 Span [data type](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 8.15 [InstanceSpecifier](#page-114-0) data type . . . . . . . . . . . . . . . . . . . . . 115 [8.16 Generic helpers](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [8.16.1 ara::core::Byte](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [8.16.2 In-place disambiguation tags](#page-118-2) . . . . . . . . . . . . . . . . . . 119 8.16.2.1 [in\\_place\\_t](#page-119-0) tag . . . . . . . . . . . . . . . . . . . . 120 8.16.2.2 [in\\_place\\_type\\_t](#page-119-1) tag . . . . . . . . . . . . . . . . 120 8.16.2.3 [in\\_place\\_index\\_t](#page-120-0) tag . . . . . . . . . . . . . . . 121

[8.16.3 Non-member container access](#page-121-0) . . . . . . . . . . . . . . . . . 122 [8.17 Initialization and Shutdown](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [8.18 Abnormal process termination](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . 126

[R19-03.](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [A.1.1 Added Traceables in R19-11](#page-127-2) . . . . . . . . . . . . . . . . . . 128 [A.1.2 Changed Traceables in R19-11](#page-134-0) . . . . . . . . . . . . . . . . . 135 [A.1.3 Deleted Traceables in R19-11](#page-135-0) . . . . . . . . . . . . . . . . . 136

[A History of Specification Items](#page-127-0) 128

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

[A.1 Specification Item History of this document compared to AUTOSAR](#page-127-1)

5 of 136

Core Types defines common classes and functionality used by multiple Functional

The glossary below includes acronyms and abbreviations relevant to the Core Types

UUID *Universally Unique Identifier*, a 128-bit number used to identify information in computer systems

<span id="page-5-3"></span>**3.1 Input documents & related standards and norms**

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2018/p0786r1.pdf>

<span id="page-5-9"></span>[6] N4659: Working Draft, Standard for ProgrammingLanguage C++

<span id="page-5-10"></span>[7] N4820: Working Draft, Standard for Programming Language C++

<span id="page-5-11"></span>[8] N3857: Improvements to std::future<T> and Related APIs

<https://isocpp.org/files/papers/N3857.pdf>

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<http://www.open-std.org/JTC1/SC22/WG21/docs/papers/2019/n4820.pdf>

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-5-8"></span>[5] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-5-0"></span>**1 Introduction**

Clusters as part of their public interfaces.

<span id="page-5-1"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-5-4) AUTOSAR glossary].

**Abbreviation / Acronym: Description:**

<span id="page-5-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-5-7"></span>[4] Explanation of ara::com API

<http://www.iso.org>

<span id="page-5-5"></span>[2] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-5-6"></span>[3] ValueOrError and ValueOrNone types

AUTOSAR\_EXP\_ARAComAPI

<span id="page-5-4"></span>[1] Glossary

6 of 136

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter [7](#page-15-0) (["Functional Specification"](#page-15-0)) describes some behavior informally that

This Functional Cluster only depends on [\[2\]](#page-5-5), in particular the C++11 standard library.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-6-0"></span>**4 Constraints and assumptions**

should rather be given as specification items.

<span id="page-6-3"></span>**5 Dependencies to other modules**

<span id="page-6-1"></span>**4.1 Limitations**

this term.

"implementation-defined".

<span id="page-6-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

7 of 136

[\[SWS\\_CORE\\_00010\]](#page-22-4) [\[SWS\\_CORE\\_00013\]](#page-22-5) [\[SWS\\_CORE\\_00014\]](#page-22-6) [\[SWS\\_CORE\\_00040\]](#page-23-2) [\[SWS\\_CORE\\_00110\]](#page-26-2) [\[SWS\\_CORE\\_00121\]](#page-26-3) [\[SWS\\_CORE\\_00122\]](#page-26-4) [\[SWS\\_CORE\\_00123\]](#page-27-0) [\[SWS\\_CORE\\_00131\]](#page-27-1) [\[SWS\\_CORE\\_00132\]](#page-27-2) [\[SWS\\_CORE\\_00133\]](#page-28-0) [\[SWS\\_CORE\\_00134\]](#page-28-1) [\[SWS\\_CORE\\_00135\]](#page-27-3) [\[SWS\\_CORE\\_00136\]](#page-28-2) [\[SWS\\_CORE\\_00137\]](#page-29-0) [\[SWS\\_CORE\\_00138\]](#page-29-1) [\[SWS\\_CORE\\_00151\]](#page-29-2) [\[SWS\\_CORE\\_00152\]](#page-30-0) [\[SWS\\_CORE\\_00153\]](#page-30-1) [\[SWS\\_CORE\\_00154\]](#page-30-2) [\[SWS\\_CORE\\_00321\]](#page-71-1) [\[SWS\\_CORE\\_00322\]](#page-71-2) [\[SWS\\_CORE\\_00323\]](#page-72-0) [\[SWS\\_CORE\\_00325\]](#page-72-1)

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-7-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

environment.

<span id="page-7-2"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

8 of 136

**Requirement Description Satisfied by**

shall represent a rich and modern programming

<span id="page-7-3"></span><span id="page-7-1"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_CORE\\_00052\]](#page-126-0) **[RS\_AP\_00128]** Error reporting. [\[SWS\\_CORE\\_00002\]](#page-16-1)

[\[SWS\\_CORE\\_00326\]](#page-73-0) [\[SWS\\_CORE\\_00327\]](#page-73-1) [\[SWS\\_CORE\\_00328\]](#page-74-0) [\[SWS\\_CORE\\_00329\]](#page-74-1) [\[SWS\\_CORE\\_00330\]](#page-74-2) [\[SWS\\_CORE\\_00331\]](#page-75-0) [\[SWS\\_CORE\\_00332\]](#page-75-1) [\[SWS\\_CORE\\_00333\]](#page-72-2) [\[SWS\\_CORE\\_00334\]](#page-71-3) [\[SWS\\_CORE\\_00335\]](#page-72-3) [\[SWS\\_CORE\\_00336\]](#page-73-2) [\[SWS\\_CORE\\_00340\]](#page-81-1) [\[SWS\\_CORE\\_00341\]](#page-81-2) [\[SWS\\_CORE\\_00342\]](#page-81-3) [\[SWS\\_CORE\\_00343\]](#page-82-0) [\[SWS\\_CORE\\_00344\]](#page-83-0) [\[SWS\\_CORE\\_00345\]](#page-83-1) [\[SWS\\_CORE\\_00346\]](#page-84-0) [\[SWS\\_CORE\\_00349\]](#page-82-1) [\[SWS\\_CORE\\_00350\]](#page-82-2) [\[SWS\\_CORE\\_00351\]](#page-82-3) [\[SWS\\_CORE\\_00352\]](#page-83-2) [\[SWS\\_CORE\\_00353\]](#page-84-1) [\[SWS\\_CORE\\_00354\]](#page-84-2) [\[SWS\\_CORE\\_00361\]](#page-70-3) [\[SWS\\_CORE\\_00400\]](#page-66-2) [\[SWS\\_CORE\\_00411\]](#page-67-1) [\[SWS\\_CORE\\_00412\]](#page-67-2) [\[SWS\\_CORE\\_00421\]](#page-68-1) [\[SWS\\_CORE\\_00431\]](#page-68-2) [\[SWS\\_CORE\\_00432\]](#page-68-3) [\[SWS\\_CORE\\_00441\]](#page-68-4) [\[SWS\\_CORE\\_00442\]](#page-69-0) [\[SWS\\_CORE\\_00443\]](#page-69-1) [\[SWS\\_CORE\\_00444\]](#page-69-2) [\[SWS\\_CORE\\_00480\]](#page-70-4) [\[SWS\\_CORE\\_00490\]](#page-70-5) [\[SWS\\_CORE\\_00501\]](#page-31-1) [\[SWS\\_CORE\\_00512\]](#page-31-2) [\[SWS\\_CORE\\_00513\]](#page-32-0) [\[SWS\\_CORE\\_00514\]](#page-32-1) [\[SWS\\_CORE\\_00515\]](#page-32-2) [\[SWS\\_CORE\\_00516\]](#page-33-0) [\[SWS\\_CORE\\_00518\]](#page-33-1) [\[SWS\\_CORE\\_00519\]](#page-33-2) [\[SWS\\_CORE\\_00571\]](#page-34-1) [\[SWS\\_CORE\\_00572\]](#page-34-2) [\[SWS\\_CORE\\_00601\]](#page-35-1)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

9 of 136

[\[SWS\\_CORE\\_00611\]](#page-35-2) [\[SWS\\_CORE\\_00612\]](#page-35-3) [\[SWS\\_CORE\\_00613\]](#page-35-4) [\[SWS\\_CORE\\_00701\]](#page-36-1) [\[SWS\\_CORE\\_00711\]](#page-36-2) [\[SWS\\_CORE\\_00712\]](#page-36-3) [\[SWS\\_CORE\\_00721\]](#page-37-0) [\[SWS\\_CORE\\_00722\]](#page-37-1) [\[SWS\\_CORE\\_00723\]](#page-37-2) [\[SWS\\_CORE\\_00724\]](#page-37-3) [\[SWS\\_CORE\\_00725\]](#page-38-0) [\[SWS\\_CORE\\_00726\]](#page-38-1) [\[SWS\\_CORE\\_00727\]](#page-38-2) [\[SWS\\_CORE\\_00731\]](#page-39-0) [\[SWS\\_CORE\\_00732\]](#page-39-1) [\[SWS\\_CORE\\_00733\]](#page-39-2) [\[SWS\\_CORE\\_00734\]](#page-40-0) [\[SWS\\_CORE\\_00735\]](#page-40-1) [\[SWS\\_CORE\\_00736\]](#page-40-2) [\[SWS\\_CORE\\_00742\]](#page-41-0) [\[SWS\\_CORE\\_00743\]](#page-41-1) [\[SWS\\_CORE\\_00744\]](#page-42-0) [\[SWS\\_CORE\\_00745\]](#page-42-1) [\[SWS\\_CORE\\_00751\]](#page-42-2) [\[SWS\\_CORE\\_00752\]](#page-43-0) [\[SWS\\_CORE\\_00753\]](#page-43-1) [\[SWS\\_CORE\\_00754\]](#page-44-0) [\[SWS\\_CORE\\_00755\]](#page-44-1) [\[SWS\\_CORE\\_00756\]](#page-44-2) [\[SWS\\_CORE\\_00757\]](#page-44-3) [\[SWS\\_CORE\\_00758\]](#page-45-0) [\[SWS\\_CORE\\_00759\]](#page-43-2) [\[SWS\\_CORE\\_00761\]](#page-45-1) [\[SWS\\_CORE\\_00762\]](#page-45-2) [\[SWS\\_CORE\\_00763\]](#page-46-0) [\[SWS\\_CORE\\_00765\]](#page-46-1) [\[SWS\\_CORE\\_00766\]](#page-46-2) [\[SWS\\_CORE\\_00767\]](#page-47-0) [\[SWS\\_CORE\\_00768\]](#page-47-1) [\[SWS\\_CORE\\_00769\]](#page-47-2) [\[SWS\\_CORE\\_00780\]](#page-57-1) [\[SWS\\_CORE\\_00781\]](#page-58-0) [\[SWS\\_CORE\\_00782\]](#page-58-1) [\[SWS\\_CORE\\_00783\]](#page-58-2) [\[SWS\\_CORE\\_00784\]](#page-59-0) [\[SWS\\_CORE\\_00785\]](#page-59-1) [\[SWS\\_CORE\\_00786\]](#page-60-0) [\[SWS\\_CORE\\_00787\]](#page-60-1)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

10 of 136

[\[SWS\\_CORE\\_00788\]](#page-60-2) [\[SWS\\_CORE\\_00789\]](#page-61-0) [\[SWS\\_CORE\\_00796\]](#page-61-1) [\[SWS\\_CORE\\_00801\]](#page-48-1) [\[SWS\\_CORE\\_00811\]](#page-48-2) [\[SWS\\_CORE\\_00812\]](#page-49-0) [\[SWS\\_CORE\\_00821\]](#page-49-1) [\[SWS\\_CORE\\_00823\]](#page-49-2) [\[SWS\\_CORE\\_00824\]](#page-49-3) [\[SWS\\_CORE\\_00825\]](#page-50-0) [\[SWS\\_CORE\\_00826\]](#page-50-1) [\[SWS\\_CORE\\_00827\]](#page-50-2) [\[SWS\\_CORE\\_00831\]](#page-50-3) [\[SWS\\_CORE\\_00834\]](#page-51-0) [\[SWS\\_CORE\\_00835\]](#page-51-1) [\[SWS\\_CORE\\_00836\]](#page-51-2) [\[SWS\\_CORE\\_00842\]](#page-52-0) [\[SWS\\_CORE\\_00843\]](#page-52-1) [\[SWS\\_CORE\\_00844\]](#page-53-0) [\[SWS\\_CORE\\_00845\]](#page-53-1) [\[SWS\\_CORE\\_00851\]](#page-53-2) [\[SWS\\_CORE\\_00852\]](#page-54-0) [\[SWS\\_CORE\\_00853\]](#page-54-1) [\[SWS\\_CORE\\_00855\]](#page-54-2) [\[SWS\\_CORE\\_00857\]](#page-55-0) [\[SWS\\_CORE\\_00858\]](#page-55-1) [\[SWS\\_CORE\\_00861\]](#page-55-2) [\[SWS\\_CORE\\_00863\]](#page-56-0) [\[SWS\\_CORE\\_00865\]](#page-56-1) [\[SWS\\_CORE\\_00866\]](#page-56-2) [\[SWS\\_CORE\\_00867\]](#page-57-2) [\[SWS\\_CORE\\_01030\]](#page-92-1) [\[SWS\\_CORE\\_01031\]](#page-92-2) [\[SWS\\_CORE\\_01033\]](#page-91-1) [\[SWS\\_CORE\\_01096\]](#page-92-3) [\[SWS\\_CORE\\_01201\]](#page-88-1) [\[SWS\\_CORE\\_01296\]](#page-89-1) [\[SWS\\_CORE\\_01301\]](#page-89-2) [\[SWS\\_CORE\\_01390\]](#page-89-3) [\[SWS\\_CORE\\_01391\]](#page-89-4) [\[SWS\\_CORE\\_01392\]](#page-89-5) [\[SWS\\_CORE\\_01393\]](#page-90-1) [\[SWS\\_CORE\\_01394\]](#page-90-2) [\[SWS\\_CORE\\_01395\]](#page-90-3) [\[SWS\\_CORE\\_01396\]](#page-90-4) [\[SWS\\_CORE\\_01400\]](#page-90-5) [\[SWS\\_CORE\\_01496\]](#page-91-2) [\[SWS\\_CORE\\_01601\]](#page-92-4)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

11 of 136

[\[SWS\\_CORE\\_01696\]](#page-92-5) [\[SWS\\_CORE\\_01900\]](#page-98-1) [\[SWS\\_CORE\\_01901\]](#page-98-2) [\[SWS\\_CORE\\_01911\]](#page-99-0) [\[SWS\\_CORE\\_01912\]](#page-99-1) [\[SWS\\_CORE\\_01913\]](#page-99-2) [\[SWS\\_CORE\\_01914\]](#page-100-0) [\[SWS\\_CORE\\_01915\]](#page-100-1) [\[SWS\\_CORE\\_01916\]](#page-100-2) [\[SWS\\_CORE\\_01917\]](#page-101-0) [\[SWS\\_CORE\\_01918\]](#page-101-1) [\[SWS\\_CORE\\_01919\]](#page-101-2) [\[SWS\\_CORE\\_01920\]](#page-102-0) [\[SWS\\_CORE\\_01921\]](#page-100-3) [\[SWS\\_CORE\\_01931\]](#page-102-1) [\[SWS\\_CORE\\_01941\]](#page-102-2) [\[SWS\\_CORE\\_01942\]](#page-102-3) [\[SWS\\_CORE\\_01943\]](#page-103-0) [\[SWS\\_CORE\\_01944\]](#page-103-1) [\[SWS\\_CORE\\_01945\]](#page-103-2) [\[SWS\\_CORE\\_01946\]](#page-104-0) [\[SWS\\_CORE\\_01947\]](#page-104-1) [\[SWS\\_CORE\\_01948\]](#page-105-0) [\[SWS\\_CORE\\_01949\]](#page-105-1) [\[SWS\\_CORE\\_01950\]](#page-105-2) [\[SWS\\_CORE\\_01951\]](#page-106-0) [\[SWS\\_CORE\\_01952\]](#page-106-1) [\[SWS\\_CORE\\_01961\]](#page-106-2) [\[SWS\\_CORE\\_01962\]](#page-107-0) [\[SWS\\_CORE\\_01963\]](#page-107-1) [\[SWS\\_CORE\\_01964\]](#page-107-2) [\[SWS\\_CORE\\_01965\]](#page-108-0) [\[SWS\\_CORE\\_01966\]](#page-108-1) [\[SWS\\_CORE\\_01967\]](#page-108-2) [\[SWS\\_CORE\\_01968\]](#page-109-0) [\[SWS\\_CORE\\_01969\]](#page-109-1) [\[SWS\\_CORE\\_01970\]](#page-109-2) [\[SWS\\_CORE\\_01971\]](#page-110-0) [\[SWS\\_CORE\\_01972\]](#page-110-1) [\[SWS\\_CORE\\_01973\]](#page-110-2) [\[SWS\\_CORE\\_01974\]](#page-111-0) [\[SWS\\_CORE\\_01975\]](#page-111-1) [\[SWS\\_CORE\\_01976\]](#page-111-2) [\[SWS\\_CORE\\_01977\]](#page-112-0) [\[SWS\\_CORE\\_01978\]](#page-112-1) [\[SWS\\_CORE\\_01979\]](#page-112-2) [\[SWS\\_CORE\\_01990\]](#page-112-3) [\[SWS\\_CORE\\_01991\]](#page-113-0)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

12 of 136

[\[SWS\\_CORE\\_01992\]](#page-113-1) [\[SWS\\_CORE\\_01993\]](#page-114-1) [\[SWS\\_CORE\\_01994\]](#page-114-2) [\[SWS\\_CORE\\_02001\]](#page-93-2) [\[SWS\\_CORE\\_03000\]](#page-93-3) [\[SWS\\_CORE\\_03001\]](#page-93-4) [\[SWS\\_CORE\\_03296\]](#page-97-0) [\[SWS\\_CORE\\_03301\]](#page-93-5) [\[SWS\\_CORE\\_03302\]](#page-94-0) [\[SWS\\_CORE\\_03303\]](#page-94-1) [\[SWS\\_CORE\\_03304\]](#page-94-2) [\[SWS\\_CORE\\_03305\]](#page-94-3) [\[SWS\\_CORE\\_03306\]](#page-94-4) [\[SWS\\_CORE\\_03307\]](#page-94-5) [\[SWS\\_CORE\\_03308\]](#page-95-0) [\[SWS\\_CORE\\_03309\]](#page-95-1) [\[SWS\\_CORE\\_03310\]](#page-95-2) [\[SWS\\_CORE\\_03311\]](#page-95-3) [\[SWS\\_CORE\\_03312\]](#page-95-4) [\[SWS\\_CORE\\_03313\]](#page-95-5) [\[SWS\\_CORE\\_03314\]](#page-96-0) [\[SWS\\_CORE\\_03315\]](#page-96-1) [\[SWS\\_CORE\\_03316\]](#page-96-2) [\[SWS\\_CORE\\_03317\]](#page-96-3) [\[SWS\\_CORE\\_03318\]](#page-96-4) [\[SWS\\_CORE\\_03319\]](#page-97-1) [\[SWS\\_CORE\\_03320\]](#page-97-2) [\[SWS\\_CORE\\_03321\]](#page-97-3) [\[SWS\\_CORE\\_03322\]](#page-97-4) [\[SWS\\_CORE\\_03323\]](#page-97-5) [\[SWS\\_CORE\\_04011\]](#page-119-2) [\[SWS\\_CORE\\_04012\]](#page-119-3) [\[SWS\\_CORE\\_04013\]](#page-119-4) [\[SWS\\_CORE\\_04021\]](#page-119-5) [\[SWS\\_CORE\\_04022\]](#page-120-1) [\[SWS\\_CORE\\_04031\]](#page-120-2) [\[SWS\\_CORE\\_04032\]](#page-120-3) [\[SWS\\_CORE\\_04110\]](#page-121-1) [\[SWS\\_CORE\\_04111\]](#page-121-2) [\[SWS\\_CORE\\_04112\]](#page-121-3) [\[SWS\\_CORE\\_04113\]](#page-122-0) [\[SWS\\_CORE\\_04120\]](#page-122-1) [\[SWS\\_CORE\\_04121\]](#page-122-2) [\[SWS\\_CORE\\_04130\]](#page-123-0) [\[SWS\\_CORE\\_04131\]](#page-123-1) [\[SWS\\_CORE\\_04132\]](#page-123-2) [\[SWS\\_CORE\\_04200\]](#page-118-3) [\[SWS\\_CORE\\_05200\]](#page-62-3)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

13 of 136

[\[SWS\\_CORE\\_05211\]](#page-62-4) [\[SWS\\_CORE\\_05212\]](#page-62-5) [\[SWS\\_CORE\\_05221\]](#page-63-1) [\[SWS\\_CORE\\_05231\]](#page-63-2) [\[SWS\\_CORE\\_05232\]](#page-63-3) [\[SWS\\_CORE\\_05241\]](#page-64-0) [\[SWS\\_CORE\\_05242\]](#page-64-1) [\[SWS\\_CORE\\_05243\]](#page-64-2) [\[SWS\\_CORE\\_05244\]](#page-65-2) [\[SWS\\_CORE\\_05280\]](#page-65-3) [\[SWS\\_CORE\\_05290\]](#page-65-4) [\[SWS\\_CORE\\_06221\]](#page-76-1) [\[SWS\\_CORE\\_06222\]](#page-76-2) [\[SWS\\_CORE\\_06223\]](#page-77-0) [\[SWS\\_CORE\\_06225\]](#page-77-1) [\[SWS\\_CORE\\_06226\]](#page-78-0) [\[SWS\\_CORE\\_06227\]](#page-78-1) [\[SWS\\_CORE\\_06228\]](#page-79-0) [\[SWS\\_CORE\\_06229\]](#page-79-1) [\[SWS\\_CORE\\_06230\]](#page-79-2) [\[SWS\\_CORE\\_06231\]](#page-80-0) [\[SWS\\_CORE\\_06232\]](#page-80-1) [\[SWS\\_CORE\\_06233\]](#page-77-2) [\[SWS\\_CORE\\_06234\]](#page-76-3) [\[SWS\\_CORE\\_06235\]](#page-77-3) [\[SWS\\_CORE\\_06236\]](#page-78-2) [\[SWS\\_CORE\\_06340\]](#page-85-1) [\[SWS\\_CORE\\_06341\]](#page-85-2) [\[SWS\\_CORE\\_06342\]](#page-85-3) [\[SWS\\_CORE\\_06343\]](#page-86-0) [\[SWS\\_CORE\\_06344\]](#page-87-0) [\[SWS\\_CORE\\_06345\]](#page-87-1) [\[SWS\\_CORE\\_06349\]](#page-86-1) [\[SWS\\_CORE\\_06350\]](#page-86-2) [\[SWS\\_CORE\\_06351\]](#page-86-3) [\[SWS\\_CORE\\_06352\]](#page-87-2) [\[SWS\\_CORE\\_06353\]](#page-88-2) [\[SWS\\_CORE\\_06354\]](#page-88-3) [\[SWS\\_CORE\\_10100\]](#page-24-1) [\[SWS\\_CORE\\_10101\]](#page-24-2) [\[SWS\\_CORE\\_10102\]](#page-24-3) [\[SWS\\_CORE\\_10103\]](#page-24-4) [\[SWS\\_CORE\\_10104\]](#page-24-5) [\[SWS\\_CORE\\_10105\]](#page-24-6) [\[SWS\\_CORE\\_10106\]](#page-24-7) [\[SWS\\_CORE\\_10107\]](#page-24-8) [\[SWS\\_CORE\\_10108\]](#page-25-0) [\[SWS\\_CORE\\_10109\]](#page-25-1) [\[SWS\\_CORE\\_10110\]](#page-25-2) [\[SWS\\_CORE\\_10200\]](#page-23-3) [\[SWS\\_CORE\\_10201\]](#page-23-4) [\[SWS\\_CORE\\_10202\]](#page-23-5)

[\[SWS\\_CORE\\_00050\]](#page-125-1) [\[SWS\\_CORE\\_00051\]](#page-125-2) [\[SWS\\_CORE\\_00052\]](#page-126-0)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

<span id="page-13-0"></span>**[RS\_AP\_00132]** noexcept behavior of API

14 of 136

functions

[\[SWS\\_CORE\\_08029\]](#page-115-0)

[\[SWS\\_CORE\\_08032\]](#page-115-1)

[\[SWS\\_CORE\\_08032\]](#page-115-1)

[\[SWS\\_CORE\\_00002\]](#page-16-1)

[\[SWS\\_CORE\\_00501\]](#page-31-1) [\[SWS\\_CORE\\_08001\]](#page-114-3)

[\[SWS\\_CORE\\_00002\]](#page-16-1) [\[SWS\\_CORE\\_00003\]](#page-16-2) [\[SWS\\_CORE\\_00004\]](#page-17-1) [\[SWS\\_CORE\\_00005\]](#page-17-2)

[\[SWS\\_CORE\\_10001\]](#page-124-1) [\[SWS\\_CORE\\_10002\]](#page-124-2)

[\[SWS\\_CORE\\_08032\]](#page-115-1)

[\[SWS\\_CORE\\_08001\]](#page-114-3) [\[SWS\\_CORE\\_08021\]](#page-115-2) [\[SWS\\_CORE\\_08029\]](#page-115-0) [\[SWS\\_CORE\\_08041\]](#page-117-0) [\[SWS\\_CORE\\_08042\]](#page-116-0) [\[SWS\\_CORE\\_08043\]](#page-116-1) [\[SWS\\_CORE\\_08044\]](#page-116-2) [\[SWS\\_CORE\\_08045\]](#page-117-1) [\[SWS\\_CORE\\_08046\]](#page-117-2)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Requirement Description Satisfied by**

<span id="page-14-7"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_CORE\\_00052\]](#page-126-0)

development of reliable systems

deployment and reallocation of AUTOSAR Application Software

to specify system development

— AUTOSAR CONFIDENTIAL —

<span id="page-14-4"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-14-6"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-14-1"></span>**[RS\_AP\_00139]** Return type of synchronous

<span id="page-14-0"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-14-8"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-14-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

15 of 136

<span id="page-14-3"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

<span id="page-14-2"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

destructors

function calls.

operations.

This chapter describes the concepts that are introduced with this Functional Cluster, which only consists of data types and helper functions. Particular emphasis is put on

During execution of an implementation of Adaptive Platform APIs, different abnormal conditions might be detected and need to be handled and/or reported. Based on their nature, the following types of unsuccessful operations are distinguished within

<span id="page-15-4"></span>An Error is the inability of an assumed-bug-free API function to fulfill its specified purpose; it is often a consequence of invalid and/or unexpected (i.e. possibly valid, but received in unexpected circumstances) input data. An [Error](#page-15-4) is considered to be

<span id="page-15-5"></span>A Violation is the consequence of failed pre- or post-conditions of internal state of the application framework. They are the Adaptive Platform's analog to a failed asser-

<span id="page-15-6"></span>A Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (including even, for instance, a detected

A failed default allocation is the inability of the framework's default memory

It is expected that a [Violation](#page-15-5) or [Corruption](#page-15-6) might occur during development of the framework, when new features are just coming together, but will not be experienced by a user (i.e. an application developer), unless there is something seriously wrong in the system's environment (e.g. faulty hardware: [Corruption](#page-15-6)), or basic assumptions about resource requirements are violated ([Violation](#page-15-5)), or possibly the user runs the

The C language largely relies on error codes for any kind of error handling. While it also has the setjmp/longjmp facility for performing "non-local gotos", its use for error handling is not widespread, mostly due to the difficulty of reliably avoiding resource

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

framework in a configuration that is not supported by its vendor ([Violation](#page-15-5)).

<span id="page-15-0"></span>**7 Functional Specification**

<span id="page-15-2"></span>**7.1.1 Types of unsuccessful operations**

tion. A [Violation](#page-15-5) is considered to be non-recoverable.

allocation mechanism to satisfy an allocation request.

<span id="page-15-3"></span>**7.1.2 Traditional error handling in C and C++**

Error codes in C come in several flavors:

bit flip). A [Corruption](#page-15-6) is considered to be non-recoverable.

error handling.

<span id="page-15-1"></span>**7.1 Error handling**

the Adaptive Platform:

recoverable.

leaks.

16 of 136

Typically, these error codes in C are plain int variables, making them a very low-level

C++ inherited these approaches to error handling from C (not least due to the inheritance of the C standard library as part of the C++ standard), but it also introduced exceptions as an alternative means of error propagation. There are many advantages of using exceptions for error propagation, which is why the C++ standard library gen-

Notwithstanding the advantages of exceptions, error codes are still in widespread use in C++, even within the standard library. Some of that can be explained with concerns about binary compatibility with C, but many new libraries still prefer error codes to

• with exceptions, it can be difficult to reason about a program's control flow

• exceptions have much higher runtime cost than error codes (either in general, or

The first of these reasons concerns both humans and code analysis tools. Because exceptions are, in effect, a kind of hidden control flow, a C++ function that seems to contain only a single return statement might in fact have many additional function returns due to exceptions. That can make such a function hard to review for humans,

The second one is even more critical in the context of developing safety-critical software. The specification of C++ exceptions pose significant problems for C++ compiler vendors that want their products be certified for development of safety-critical software. In fact, ASIL-certified C++ compilers generally do not support exceptions at all. One particular problem with exceptions is that exception handling, as specified for C++, implies the use of dynamic memory allocation, which generally has non-predictable or even unbounded execution time. This makes exceptions currently unsuitable for devel-

The types of unsuccessful operations defined in section [7.1.1](#page-15-2) (["Types of unsuccessful](#page-15-2)

**[SWS\_CORE\_00002] Handling of Errors** dAn [Error](#page-15-4) shall be returned from the function as an instance of ara::core::Result or ara::core::Future.c*[\(RS\\_AP\\_-](#page-14-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

• return values

• out parameters

• error singletons (e.g. errno)

erally relies on them for error propagation.

exceptions. Reasons for that include:

only in the exception-thrown case)

but also hard to analyse for static code analysis tools.

<span id="page-16-1"></span>[operations"](#page-15-2)) are to be treated in different ways.

<span id="page-16-2"></span>*[00142,](#page-14-0) [RS\\_AP\\_00139,](#page-14-1) [RS\\_AP\\_00128\)](#page-7-1)*

17 of 136

opment of certain safety-critical software in the automotive industry.

<span id="page-16-0"></span>**7.1.3 Handling of unsuccessful operations in the Adaptive Platform**

facility without any type safety.

**[SWS\_CORE\_00003] Handling of Violations** dIf a [Violation](#page-15-5) is detected, its occurrence shall be logged as a message of FATAL severity (if logging is enabled for the respective Functional Cluster of the Adaptive Platform implementation), then the

• throwing an exception that is not a subclass of ara::core::Exception

• explicitly terminating the process abnormally via a call to ara::core::Abort

<span id="page-17-1"></span>**[SWS\_CORE\_00004] Handling of Corruptions** dIf a [Corruption](#page-15-6) is detected, it shall result in unsuccessful process termination, in an implementation-defined way.c*[\(RS\\_-](#page-14-0)*

*Note: It can either be abnormal or normal unsuccessful termination, depending on the implementation's ability to detect the* [Corruption](#page-15-6) *and to react to it by cleaning up*

**[SWS\_CORE\_00005] Handling of failed default allocations** dA "failed default allo-

For handling [Errors](#page-15-4), there are a number of data types defined that help in dealing

As its name implies, ara::core::ErrorCode is a form of error code; however, it is a class type, loosely modeled on std::error\_code, and thus allows much more sophisticated handling of errors than the simple error codes as used in typical C APIs. It always contains a low-level error code value and a reference to an error do-

The error code value is an enumeration, typically a scoped one. When stored into a ara::core::ErrorCode, it is type-erased into an integral type and thus handled similarly to a C-style error code. The error domain reference defines the context for which the error code value is applicable and thus provides some measure of type

An ara::core::ErrorCode also contains a support data value, which *can* be defined by an implementation of the Adaptive Platform to give a vendor-specific addi-

ara::core::ErrorCode instances are usually not created directly, but only via the

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

forwarding form of the function ara::core::Result::FromError.

cation" shall be treated the same as a [Violation](#page-15-5).c*[\(RS\\_AP\\_00142\)](#page-14-0) Note: An error of a custom allocator is not subject to this definition.*

with them. These are described in the following subsections.

operation shall be terminated by either:

c*[\(RS\\_AP\\_00142\)](#page-14-0)*

*[AP\\_00142\)](#page-14-0)*

<span id="page-17-2"></span>*resources.*

<span id="page-17-0"></span>**7.1.3.1 ErrorCode**

tional piece of data about the error.

main.

safety.

18 of 136

An ara::core::ErrorCode is not restricted to any known set of error domains. Its internal type erasure of the enumeration makes sure that it is a simple (i.e., non-

However, comparison of two ara::core::ErrorCode instances only considers the error code value and the error domain reference; the support data value member is not considered for checking equality. This is due to the way ara::core::ErrorCode instances are usually compared against a known set of

Each of these comparisons will create a temporary ara::core::ErrorCode object for the right-hand side of the comparison, and then compare ec against that. Such automatically created instances naturally do not contain any meaningful support data

As ara::core::ErrorCode is fully constexpr-capable, creation of this temporary instance is usually free of any runtime cost (assuming that the ErrorDomain subclass

ara::core::ErrorDomain is the abstract base class for concrete error domains that are defined within Functional Clusters or even Adaptive Applications. This class is

An error domain has an associated error code enumeration and an associated base exception type. Both these are usually defined in the same namespace as the ara::core::ErrorDomain subclass. For normalized access to these associated types, type aliases with standardized names are defined within the ara::core::ErrorDomain subclass. This makes the ErrorDomain subclass the

Identity of error domains is defined in terms of unique identifiers. AUTOSAR-defined error domains are given standardized identifiers; user-defined error domains are also

The ara::core::ErrorDomain class definition requires this unique identifier to be of unsigned 64 bit integer type (std::uint64\_t). The range of possible values is large enough to apply UUID-like generation patterns (for UID-64) even if typical UUIDs have 128 bits and are thus larger than that. When a new error domain is created (either an AUTOSAR defined or an user defined one) an according Id shall be randomly generated, which represents this error domain. The uniqueness and standardization of such an Id per error domain is mandatory, since the exchange of information on oc-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

loosely based on std::error\_category, but differs significantly from it.

templated) type which can contain arbitrary errors from arbitrary domains.

errors for which to check:

<sup>3</sup> // ...

<sup>5</sup> // ...

<span id="page-18-0"></span>**7.1.3.2 ErrorDomain**

root of all data about errors.

required to define unique identifiers.

value.

19 of 136

<sup>1</sup> ErrorCode ec = ...

<sup>2</sup> if (ec == MyEnum::some\_error)

<sup>4</sup> else if (ec == AnotherEnum::another\_error)

has also been made constexpr-capable, see below).

cured errors between callee and caller (potentially located at different ECUs) is based

Given this definition of identity of error domains, it usually makes sense to have only one single instance of each ara::core::ErrorDomain subclass. While new instances of these subclasses can be created by calling their constructors, the recommended way to gain access to these subclasses is to call their global accessor functions. For instance, the error domain class ara::core::FutureErrorDomain is referenced by calling ara::core::GetFutureErrorDomain; within any process space, this will always return a reference to the same global instance of this class.

For error domains that are modelled in ARXML (as ApApplicationErrorDomain), the C++ language binding will create a C++ class for each such ApApplicationErrorDomain. This C++ class will be a subclass of ara::core::ErrorDomain, and its name

ara::core has two pre-defined error domains, called CoreErrorDomain (containing the set of errors returned by non-Future/Promise facilities from the ara::core Functional Cluster) and FutureErrorDomain (containing errors equivalent to those

Application programmers usually do not interact with class ara::core::ErrorDomain or its subclasses directly; most access is done via

The ara::core::Result type follows the ValueOrError concept from the C++ proposal p0786 [\[3\]](#page-5-6). It either contains a value (of type ValueType), or an error (of type ErrorType). Both ValueType and ErrorType are template parameters of ara::core::Result, and due to their templated nature, both value and error can be of any type. However, ErrorType is defaulted to ara::core::ErrorCode, and it is

ara::core::Result acts as a "wrapper type" that connects the exceptionless API approach using ara::core::ErrorCode with C++ exceptions. As there is a direct mapping between ara::core::ErrorCode and a domainspecific exception type, ara::core::Result allows to "transform" its embedded ara::core::ErrorCode into the appropriate exception type, by calling

ara::core::Future and its companion class ara::core::Promise are closely modeled on std::future and std::promise, but have been adapted to interoperate with ara::core::Result. Similar to ara::core::Result described in sec-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

expected that this assignment is kept throughout the Adaptive Platform.

on this Id.

will follow a standard scheme.

defined by std::future\_errc).

ara::core::Result::ValueOrThrow.

<span id="page-19-1"></span>**7.1.3.4 Future and Promise**

20 of 136

ara::core::ErrorCode.

<span id="page-19-0"></span>**7.1.3.3 Result**

tion [7.1.3.3,](#page-19-0) the class ara::core::Future either contains a value, or an error (the Future first has to be in "ready" state, though). Class ara::core::Promise has been adapted in two aspects: Promise::set\_exception has been removed, and Promise::SetError has been introduced in its stead. For ara::core::Future, there is a new member function Future::GetResult that is similar to Future::get, but never throws an exception and returns a ara::core::Result in-

Thus, ara::core::Future as return type allows the same dual approach to error handling as ara::core::Result, in that it either works exception-based (with Fu-

ara::core::Result is a type used for returning values or errors from a *synchronous* function call, whereas ara::core::Future is a type used for returning values or

By using the classes listed above, all APIs of the Adaptive Platform can be used with either an exception-based or an exception-less error handling workflow. However, no API function will ever treat an [Error](#page-15-4) by throwing an exception directly; it will always return an error code in the form of a ara::core::Result or ara::core::Future return value instead. It is then possible for the caller to "transform" the [Error](#page-15-4) into an exception, typically via the member function ara::core::Result::ValueOrThrow.

When working with a C++ compiler that does not support exceptions at all (or one that has been configured to disable them with an option such as g++'s -fnoexceptions), all API functions still show the same behavior. What *does* differ then is that ara::core::Result::ValueOrThrow is not defined – this member function is

The Adaptive Platform defines a base exception type ara::core::Exception for all exceptions defined in the standard. This exception takes a ara::core::ErrorCode object as mandatory constructor argument, similar to the way std::system\_error

Below this exception base type, there is an additional layer of exception base types,

For error domains that are modeled in ARXML, the C++ language binding will generate an exception class in addition to the ErrorDomain subclass (which is described in section [7.1.3.2\)](#page-18-0). This exception class also conforms to a standard naming scheme: <shortname> of ApApplicationErrorDomain plus "Exception" suffix (this makes it distin-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

ture::get), or exception-free (with Future::GetResult).

errors from an *asynchronous* function call.

<span id="page-20-0"></span>**7.1.4 Duality of ErrorCode and exceptions**

only defined when the compiler does support exceptions.

takes a std::error\_code argument for construction.

<span id="page-20-1"></span>**7.1.5 Exception hierarchy**

one for each error domain.

21 of 136

stead.

guishable from the ErrorDomain subclass itself). It is located in the same namespace

Any new software module with significant logical separation from all existing modules

Defining an own error domain firstly consists of defining an enumeration describing all known error situations of the new software module. Then, a new class must be created that derives from ara::core::ErrorDomain and defines all the mandatory members. One of these members is a type alias (called Errc) for the enumeration; another member is a type alias (called Exception) for an exception base class for

In addition, a global accessor function for the new error domain class should be defined. For an error domain class MyErrorDomain, the accessor function should be named something like GetMyErrorDomain. This accessor function should return a reference to a single global instance of that class. This accessor function should be fully constexpr-capable; this in turn implies that the ErrorDomain subclass also

And finally, a global factory function ara::core::MakeErrorCode should be defined, which is implicitly used by the convenience constructors of class ara::core::ErrorCode. This factory function will make use of the global accessor function for the error domain subclass, and call the type-erased constructor of class

Each error domain has an identifier that is used to determine equality of error domains. The error domains that are pre-defined by the Adaptive Platform have standardized identifiers. Application-specific error domains should make sure their identifiers are

<sup>5</sup> enum class <ApApplicationErrorDomain.SN>Errc : ara::core::ErrorDomain::

<sup>13</sup> <ApApplicationErrorDomain.SN>Exception(ara::core::ErrorCode&& err);

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

The following C++ pseudo code illustrates how these definitions come together:

<sup>10</sup> class <ApApplicationErrorDomain.SN>Exception : public ara::core::

<sup>2</sup> // How to define <ApApplicationErrorDomain.SN>?

of the Adaptive Platform should define one or more own error domains.

as the corresponding ErrorDomain subclass.

<span id="page-21-0"></span>**7.1.6 Creating new error domains**

should be constexpr-constructible.

<sup>3</sup> // How to define enum values?

ara::core::ErrorCode.

CodeType

Exception

system-wide unique.

1

4

<sup>6</sup> {

<sup>8</sup> }; 9

<sup>11</sup> {

<sup>14</sup> };

22 of 136

<sup>7</sup> // ...

<sup>12</sup> public:

this new error domain.

<sup>16</sup> class <ApApplicationErrorDomain.SN>ErrorDomain : public ara::core::

<sup>19</sup> using Errc = <ApApplicationErrorDomain.SN>Errc;

<sup>23</sup> char const\* Name() const noexcept override;

noexcept override;

ErrorDomain();

<span id="page-22-0"></span>**7.1.7 AUTOSAR error domains**

bit of their identifier set to 0.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

0x8000'0000'0000'0014.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-22-1"></span>**7.2 Advanced data types**

<span id="page-22-2"></span>**7.2.1 AUTOSAR types**

23 of 136

<span id="page-22-3"></span>**7.2.1.1 InstanceSpecifier**

noexcept(false) override;

<sup>20</sup> using Exception = <ApApplicationErrorDomain.SN>Exception;

<sup>22</sup> constexpr <ApApplicationErrorDomain.SN>ErrorDomain() noexcept;

<sup>28</sup> constexpr ErrorDomain const& Get<ApApplicationErrorDomain.SN>

<sup>24</sup> char const\* Message(ara::core::ErrorDomain::CodeType errorCode) const

<sup>25</sup> void ThrowAsException(ara::core::ErrorCode const& errorCode) const

<sup>30</sup> constexpr ErrorCode MakeErrorCode(<ApApplicationErrorDomain.SN>Errc code, ara::core::ErrorDomain::SupportDataType data) noexcept;

<span id="page-22-4"></span>**[SWS\_CORE\_00010]**{DRAFT} **AUTOSAR error domain range** dAll error domains shall have a system-wide unique identifier that is represented as a 64-bit unsigned integer value. Identifiers that have their top bit (i.e. bit #63) set are reserved for AUTOSAR-defined error domains; all user-defined error domains shall have the top

<span id="page-22-5"></span>**[SWS\_CORE\_00013] The Future error domain** dThere shall be an error domain ara::core::FutureErrorDomain for all errors originating from the interaction of the classes ara::core::Future and ara::core::Promise. It shall have the

**[SWS\_CORE\_00014] The Core error domain** dThere shall be an error domain ara::core::CoreErrorDomain for errors originating from non-Future/Promise facilities of ara::core. It shall have the shortname Core and the identifier

Instances of ara::core::InstanceSpecifier are used to identify service port prototype instances within the AUTOSAR meta-model and are therefore used in the

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-22-6"></span>shortname Future and the identifier 0x8000'0000'0000'0013.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

15

21

<sup>26</sup> }; 27

29

<sup>17</sup> {

<sup>18</sup> public:

ErrorDomain

ara::com API and elsewhere. A detailed description and background can be found in

ara::core::InstanceSpecifier can conceptually be understood to be a wrapper for a string representation of a valid meta-model path. It is designed to be either constructed from a string representation via a factory method ara::core::InstanceSpecifier::Create, which provides an exception-free solution, or directly by using the constructor, which might throw an exception if the

<span id="page-23-3"></span>**[SWS\_CORE\_10200] Valid InstanceSpecifier representations** dThe content of a valid InstanceSpecifier consists of a "/"-separated list of model element names starting from an Executable to the respective PortPrototype to which the In-

<span id="page-23-4"></span>**[SWS\_CORE\_10201] Validation of meta-model paths** dThe construction mechanisms of class InstanceSpecifier shall reject meta-model paths that are syntactically invalid according to the syntax rules defined in [\[SWS\\_CORE\\_10200\]](#page-23-3).c*[\(RS\\_AP\\_-](#page-7-2)*

**[SWS\_CORE\_10202] Construction of InstanceSpecifier objects** dAPIs for construction of InstanceSpecifier objects shall be available in both potentially-

In addition to AUTOSAR-devised data types, which are mentioned in the previous sections, the Adaptive Platform also contains a number of generic data types and helper

**[SWS\_CORE\_00040]**{DRAFT} **Errors originating from C++ standard classes** dFor the classes in ara::core specified below in terms of the corresponding classes of the C++ standard, all functions that are specified by [\[5,](#page-5-8) the C++11 standard], [\[6,](#page-5-9) the C++17 standard], or [\[7,](#page-5-10) the draft C++20 standard] to throw any exceptions, are instead speci-

These types are already contained in the [\[5,](#page-5-8) C++11 standard]; however, types with almost identical behavior are re-defined within the ara::core namespace. The reason for this is that the memory allocation behavior of the std:: types is often unsuitable for automotive purposes. Thus, the ara::core ones define their own memory allocation

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

fied to be the cause of a [Violation](#page-15-5) when they do so.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

[\[4\]](#page-5-7) chapter 8.4.4.

<span id="page-23-5"></span>*[00130\)](#page-7-2)*

<span id="page-23-2"></span>functions.

behavior.

24 of 136

string representation is invalid.

stanceSpecifier shall apply.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

throwing and non-throwing form.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-23-0"></span>**7.2.2 Types derived from the C++ standard**

<span id="page-23-1"></span>**7.2.2.1 Types taken from the C++11 standard**

Examples for such data types are: Vector, Map, and String.

<span id="page-24-0"></span>**7.2.2.2 Types taken from newer C++ standards**

<span id="page-24-9"></span>**7.2.2.2.1 ara::core::Byte**

<span id="page-24-1"></span>ior.

<span id="page-24-8"></span>*[00130\)](#page-7-2)*

25 of 136

1.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

type distinct from any other type.

based implementation with only C++11 means.

they are necessary for certain constructs of the Manifest.

These types have been defined in or proposed for a newer C++ standard, and the Adaptive Platform includes them into the ara::core namespace, usually because

ara::core::Byte is a type that is able to hold a "byte" of the machine. It is an own

The definitions of this section have been carefully set up in a way to make std::byte from [\[6,](#page-5-9) the C++17 standard] a conforming implementation, but also allow a class-

Unlike std::byte from [\[6,](#page-5-9) the C++17 standard], it is implementation-defined whether ara::core::Byte can be used for type aliasing without triggering Undefined Behav-

**[SWS\_CORE\_10100] Type property of ara::core::Byte** dThe type ara::core::Byte shall not be an integral type. In particular, the value std::is\_integral<ara::core::Byte>::value shall be 0.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-24-2"></span>**[SWS\_CORE\_10101] Size of type ara::core::Byte** dThe size (in bytes) of an instance of type ara::core::Byte (determined with sizeof(ara::core::Byte)) shall be

<span id="page-24-3"></span>**[SWS\_CORE\_10102] Value range of type ara::core::Byte** dThe value of an instance of type ara::core::Byte shall be constrained to the range

<span id="page-24-4"></span>**[SWS\_CORE\_10103] Creation of ara::core::Byte instances** dAn instance of type ara::core::Byte shall be creatable from an integral type with brace-initialization syntax. This initialization shall also be possible when called in a constant expression. If the initializer value is outside the value range of type ara::core::Byte (see

**[SWS\_CORE\_10104] Default-constructed ara::core::Byte instances** dAn instance of type ara::core::Byte shall be constructible without giving an initializer value. Such a variable definition shall incur no runtime cost, and the value of the instance

<span id="page-24-6"></span>**[SWS\_CORE\_10105] Destructor of type ara::core::Byte** dThe destructor of type

<span id="page-24-7"></span>**[SWS\_CORE\_10106] Implicit conversion from other types** dThe type ara::core::Byte shall not be implicitly convertible from any other type.c*[\(RS\\_AP\\_-](#page-7-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

[0..std::numeric\_limits<unsigned char>::max()].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-24-5"></span>[\[SWS\\_CORE\\_10102\]](#page-24-3)), the behavior is undefined.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

shall have indeterminate content.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

ara::core::Byte shall be trivial.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

Examples for such data types are: StringView, Span, Optional, and Variant.

**[SWS\_CORE\_10107] Implicit conversion to other types** dThe type ara::core::Byte shall allow no implicit conversion to any other type, includ-

<span id="page-25-0"></span>**[SWS\_CORE\_10108] Conversion to unsigned char** dThe type ara::core::Byte shall allow conversion to unsigned char with a static\_cast<> expression. This conversion shall also be possible when called in a constant expression.c*[\(RS\\_AP\\_-](#page-7-2)*

**[SWS\_CORE\_10109] Equality comparison for byte ara::core::Byte** dThe type ara::core::Byte shall be comparable for equality with other instances of type ara::core::Byte. This comparison shall also be possible when called in a con-

<span id="page-25-2"></span>**[SWS\_CORE\_10110] Non-equality comparison for byte ara::core::Byte** dThe type ara::core::Byte shall be comparable for non-equality with other instances of type ara::core::Byte. This comparison shall also be possible when called in a constant

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

ing bool.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

stant expression.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

expression.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-25-1"></span>*[00130\)](#page-7-2)*

26 of 136

All symbols described in this chapter reside within the namespace ara::core. All

This section describes the ara::core::ErrorDomain type that constitutes a base

mapping of such error code values to textual representations.

*Syntax:* using ara::core::ErrorDomain::IdType = std::uint64\_t;

*Syntax:* using ara::core::ErrorDomain::CodeType = std::int32\_t;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

An error domain is the controlling entity for ErrorCode's error code values, and defines the

This class is a literal type, and subclasses are strongly advised to be literal types as well.

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 ErrorDomain data type**

<span id="page-26-2"></span>class for error domain implementations.

*Symbol:* ara::core::ErrorDomain *Scope:* namespace ara::core

*Syntax:* class ErrorDomain {...}; *Header file:* #include "ara/core/error\_domain.h" *Description:* Encapsulation of an error domain.

**[SWS\_CORE\_00110]**{DRAFT} d

**[SWS\_CORE\_00121]**{DRAFT} d

*Symbol:* ara::core::ErrorDomain::IdType *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* ara::core::ErrorDomain::CodeType *Scope:* class ara::core::ErrorDomain

*Description:* Alias type for a unique ErrorDomain identifier type .

*Kind:* type alias

*Derived from:* std::uint64\_t

<span id="page-26-4"></span>**[SWS\_CORE\_00122]**{DRAFT} d

*Kind:* type alias

*Derived from:* std::int32\_t

*Kind:* class

<span id="page-26-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

27 of 136

symbols have public visibility unless otherwise noted.

4

*Syntax:* using ara::core::ErrorDomain::SupportDataType = IMPLEMENTATION\_

*Header file:* #include "ara/core/error\_domain.h"

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-27-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

28 of 136

<span id="page-27-0"></span>**[SWS\_CORE\_00123]**{DRAFT} d

**[SWS\_CORE\_00131]**{DRAFT} d

<span id="page-27-2"></span>**[SWS\_CORE\_00132]**{DRAFT} d

<span id="page-27-3"></span>**[SWS\_CORE\_00135]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move construction shall be disabled. .

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy construction shall be disabled. .

*Kind:* function

*Kind:* type alias

*Description:* Alias type for a domain-specific error code value .

*Symbol:* ara::core::ErrorDomain::SupportDataType

DEFINED; *Header file:* #include "ara/core/error\_domain.h"

*Description:* Alias type for vendor-specific supplementary data .

*Symbol:* ara::core::ErrorDomain::ErrorDomain(ErrorDomain const &)

*Syntax:* ErrorDomain (ErrorDomain const &)=delete;

*Symbol:* ara::core::ErrorDomain::ErrorDomain(ErrorDomain &&)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* ErrorDomain (ErrorDomain &&)=delete;

*Scope:* class ara::core::ErrorDomain *Derived from:* IMPLEMENTATION\_DEFINED

*Kind:* function

*Visibility:* protected

*Exception Safety:* noexcept

<span id="page-28-2"></span>**[SWS\_CORE\_00136]**{DRAFT} d

*Kind:* function

*Visibility:* protected

*Description:* Destructor.

<span id="page-28-0"></span>**[SWS\_CORE\_00133]**{DRAFT} d

<span id="page-28-1"></span>**[SWS\_CORE\_00134]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy assignment shall be disabled. .

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

29 of 136

*Symbol:* ara::core::ErrorDomain::ErrorDomain(IdType id)

*Description:* Construct a new instance with the given identifier.

*Syntax:* explicit constexpr ErrorDomain (IdType id) noexcept; *Parameters (in):* id the unique identifier

Identifiers are expected to be system-wide unique.

virtual functions, no polymorphic destruction is needed.

This dtor is non-virtual (and trivial) so that this class can be a literal type. While this class has

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Symbol:* ara::core::ErrorDomain::~ErrorDomain()

*Symbol:* ara::core::ErrorDomain::operator=(ErrorDomain const &)

*Symbol:* ara::core::ErrorDomain::operator=(ErrorDomain &&)

*Syntax:* ErrorDomain& operator= (ErrorDomain &&)=delete;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* ErrorDomain& operator= (ErrorDomain const &)=delete;

*Scope:* class ara::core::ErrorDomain

*Syntax:* ~ErrorDomain ()=default; *Header file:* #include "ara/core/error\_domain.h"

4

*Syntax:* constexpr bool operator== (ErrorDomain const &other) const noexcept;

*Syntax:* constexpr bool operator!= (ErrorDomain const &other) const noexcept;

*Return value:* bool true if other is not equal to \*this, false otherwise

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Two ErrorDomain instances compare equal when their identifiers (returned by Id()) are equal.

*Return value:* bool true if other is equal to \*this, false otherwise

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move assignment shall be disabled. .

*Symbol:* ara::core::ErrorDomain::operator==(ErrorDomain const &other)

*Parameters (in):* other the other instance

*Description:* Compare for equality with another ErrorDomain instance.

*Symbol:* ara::core::ErrorDomain::operator!=(ErrorDomain const &other)

*Parameters (in):* other the other instance

*Description:* Compare for non-equality with another ErrorDomain instance.

*Syntax:* constexpr IdType Id () const noexcept; *Return value:* IdType the identifier

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-29-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

30 of 136

<span id="page-29-0"></span>**[SWS\_CORE\_00137]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-29-1"></span>**[SWS\_CORE\_00138]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00151]**{DRAFT} d

*Symbol:* ara::core::ErrorDomain::Id() *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

4

*Return value:* char const \* the name as a null-terminated string, never nullptr

*Syntax:* virtual char const\* Message (CodeType errorCode) const noexcept=0;

*Return value:* char const \* the text as a null-terminated string, never nullptr

*Parameters (in):* errorCode the domain-specific error code

*Symbol:* ara::core::ErrorDomain::ThrowAsException(ErrorCode const &errorCode)

*Syntax:* virtual void ThrowAsException (ErrorCode const &errorCode) const

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

It is a Violation if the errorCode did not originate from this error domain, and thus be subject to

The returned pointer remains owned by the ErrorDomain subclass and shall not be freed by

*Description:* Return the unique domain identifier.

*Symbol:* ara::core::ErrorDomain::Name() *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the name of this error domain.

*Syntax:* virtual char const\* Name () const noexcept=0;

*Symbol:* ara::core::ErrorDomain::Message(CodeType errorCode)

*Description:* Return a textual representation of the given error code.

SWS\_CORE\_00003.

noexcept(false)=0; *Parameters (in):* errorCode the ErrorCode

<span id="page-30-0"></span>**[SWS\_CORE\_00152]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-30-1"></span>**[SWS\_CORE\_00153]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

clients.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-30-2"></span>**[SWS\_CORE\_00154]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

31 of 136

4

This section describes the ara::core::ErrorCode type which holds a domain-

*Symbol:* ara::core::ErrorCode::ErrorCode(EnumT e, ErrorDomain::SupportDataType data=Error

*Template param:* EnumT an enum type that contains error code values

5

— AUTOSAR CONFIDENTIAL —

Domain::SupportDataType()) noexcept;

*Parameters (in):* e a domain-specific error code value

The thrown exception will contain the given ErrorCode.

This function will determine the appropriate exception type for the given ErrorCode and throw it.

An ErrorCode contains a raw error code value and an error domain. The raw error code value is

constexpr ErrorCode (EnumT e, ErrorDomain::SupportDataType data=Error

data optional vendor-specific supplementary error context data

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-31-1"></span>specific error.

*Exception Safety:* noexcept(false)

<span id="page-31-0"></span>**8.2 ErrorCode data type**

**[SWS\_CORE\_00501]**{DRAFT} d

*Symbol:* ara::core::ErrorCode *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00130,](#page-7-2) [RS\\_AP\\_00140\)](#page-14-2)*

<span id="page-31-2"></span>**[SWS\_CORE\_00512]**{DRAFT} d

*Scope:* class ara::core::ErrorCode *Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h"

*Kind:* function

*Exception Safety:* noexcept

32 of 136

*Syntax:* class ErrorCode final {...}; *Header file:* #include "ara/core/error\_code.h" *Description:* Encapsulation of an error code.

specific to this error domain.

Domain::SupportDataType())

*Kind:* class

*Header file:* #include "ara/core/error\_domain.h" *Description:* Throw the given error as exception.

4

*Symbol:* ara::core::ErrorCode::ErrorCode(ErrorDomain::CodeType value, ErrorDomain const &domain, ErrorDomain::SupportDataType data=ErrorDomain::SupportDataType())

*Syntax:* constexpr ErrorCode (ErrorDomain::CodeType value, ErrorDomain const

This constructor does not participate in overload resolution unless EnumT is an enum type.

&domain, ErrorDomain::SupportDataType data=ErrorDomain::SupportData

data optional vendor-specific supplementary error context data

value a domain-specific error code value domain the ErrorDomain associated with value

*Description:* Construct a new ErrorCode instance with parameters.

Type()) noexcept;

*Description:* Construct a new ErrorCode instance with parameters.

*Syntax:* constexpr ErrorDomain::CodeType Value () const noexcept;

*Syntax:* constexpr ErrorDomain const& Domain () const noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* ErrorDomain const & the ErrorDomain

*Return value:* ErrorDomain::CodeType the raw error code value

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-32-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

33 of 136

<span id="page-32-0"></span>**[SWS\_CORE\_00513]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Symbol:* ara::core::ErrorCode::Value() *Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the raw error code value.

*Symbol:* ara::core::ErrorCode::Domain() *Scope:* class ara::core::ErrorCode

*Kind:* function

*Exception Safety:* noexcept

<span id="page-32-1"></span>**[SWS\_CORE\_00514]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00515]**{DRAFT} d

*Kind:* function

4

*Syntax:* constexpr ErrorDomain::SupportDataType SupportData () const noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

The underlying type and the meaning of the returned value are implementation-defined.

*Return value:* ErrorDomain::SupportDataType the supplementary error context data

*Exception Safety:* noexcept

<span id="page-33-0"></span>**[SWS\_CORE\_00516]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-33-1"></span>**[SWS\_CORE\_00518]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-33-2"></span>**[SWS\_CORE\_00519]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

34 of 136

*Header file:* #include "ara/core/error\_code.h"

*Symbol:* ara::core::ErrorCode::SupportData()

*Header file:* #include "ara/core/error\_code.h"

*Symbol:* ara::core::ErrorCode::Message() *Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Syntax:* StringView Message () const noexcept;

*Description:* Return a textual representation of this ErrorCode.

*Symbol:* ara::core::ErrorCode::ThrowAsException()

*Syntax:* void ThrowAsException () const;

*Return value:* StringView the error message text

*Description:* Return the supplementary error context data.

*Scope:* class ara::core::ErrorCode

*Description:* Return the domain with which this ErrorCode is associated.

4

*Syntax:* constexpr bool operator== (ErrorCode const &lhs, ErrorCode const &rhs)

are equal. The result of SupportData() is not considered for equality.

*Syntax:* constexpr bool operator!= (ErrorCode const &lhs, ErrorCode const &rhs)

*Return value:* bool true if the two instances compare not equal, false

are equal. The result of SupportData() is not considered for equality.

— AUTOSAR CONFIDENTIAL —

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* bool true if the two instances compare equal, false

rhs the right hand side of the comparison

otherwise

Two ErrorCode instances compare equal if the results of their Value() and Domain() functions

thrown exception will contain this ErrorCode.

*Symbol:* ara::core::operator==(ErrorCode const &lhs, ErrorCode const &rhs)

*Symbol:* ara::core::operator!=(ErrorCode const &lhs, ErrorCode const &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Parameters (in):* lhs the left hand side of the comparison

This function will determine the appropriate exception type for this ErrorCode and throw it. The

*Description:* Throw this error as exception.

<span id="page-34-0"></span>**8.2.1 ErrorCode global operators**

<span id="page-34-1"></span>**[SWS\_CORE\_00571]**{DRAFT} d

*Scope:* namespace ara::core

noexcept;

*Header file:* #include "ara/core/error\_code.h" *Description:* Global operator== for ErrorCode.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-34-2"></span>**[SWS\_CORE\_00572]**{DRAFT} d

*Scope:* namespace ara::core

noexcept;

*Header file:* #include "ara/core/error\_code.h" *Description:* Global operator!= for ErrorCode.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

35 of 136

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

This section describes the ara::core::Exception type that constitutes the base

<span id="page-35-1"></span>type for all exception types defined by the Adaptive Platform.

*Syntax:* class Exception : public exception {...};

<span id="page-35-0"></span>**8.3 Exception data type**

**[SWS\_CORE\_00601]**{DRAFT} d

*Symbol:* ara::core::Exception *Scope:* namespace ara::core *Base class:* std::exception

<span id="page-35-2"></span>**[SWS\_CORE\_00611]**{DRAFT} d

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-35-3"></span>**[SWS\_CORE\_00612]**{DRAFT} d

*Symbol:* ara::core::Exception::what() *Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h" *Description:* Return the explanatory string.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-35-4"></span>**[SWS\_CORE\_00613]**{DRAFT} d

*Header file:* #include "ara/core/exception.h"

*Description:* Base type for all AUTOSAR exception types.

*Symbol:* ara::core::Exception::Exception(ErrorCode err)

*Syntax:* explicit Exception (ErrorCode err) noexcept; *Parameters (in):* err the ErrorCode

*Description:* Construct a new Exception object with a specific ErrorCode.

*Syntax:* char const\* what () const noexcept override; *Return value:* char const \* a null-terminated string

> This function overrides the virtual function std::exception::what. All guarantees about the lifetime of the returned pointer that are given for std::exception::what are preserved.

> > Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

36 of 136

*Kind:* function

*Exception Safety:* noexcept

<span id="page-36-0"></span>**8.4 Result data type**

**[SWS\_CORE\_00701]**{DRAFT} d

*Symbol:* ara::core::Result *Scope:* namespace ara::core

<span id="page-36-2"></span>**[SWS\_CORE\_00711]**{DRAFT} d

*Kind:* type alias

*Derived from:* T

<span id="page-36-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

37 of 136

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::value\_type *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type T of values .

**[SWS\_CORE\_00712]**{DRAFT} d

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Symbol:* ara::core::Exception::Error() *Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

*Syntax:* ErrorCode const& Error () const noexcept;

*Description:* Return the embedded ErrorCode that was given to the constructor.

<span id="page-36-1"></span>for T=void) that contains a value of type T or an error of type E.

*Syntax:* template <typename T, typename E = ErrorCode> class Result final {...}; *Template param:* typename T the type of value

*Description:* This class is a type that contains either a value or an error.

*Syntax:* using ara::core::Result< T, E >::value\_type = T;

*Return value:* ErrorCode const & reference to the embedded ErrorCode

This section describes the ara::core::Result<T, E> type (and its specialization

typename E = ErrorCode the type of error

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* type alias

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-37-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

38 of 136

*Symbol:* ara::core::Result::error\_type *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

*Symbol:* ara::core::Result::Result(T const &t)

<span id="page-37-0"></span>**[SWS\_CORE\_00721]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::Result(T &&t)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::Result(E const &e)

<span id="page-37-2"></span>**[SWS\_CORE\_00723]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-37-3"></span>**[SWS\_CORE\_00724]**{DRAFT} d

*Kind:* function

**[SWS\_CORE\_00722]**{DRAFT} d

*Kind:* function

*Kind:* function

*Syntax:* using ara::core::Result< T, E >::error\_type = E;

*Syntax:* ara::core::Result< T, E >::Result (T const &t);

*Description:* Construct a new Result from the specified value (given as lvalue).

*Syntax:* ara::core::Result< T, E >::Result (T &&t);

*Parameters (in):* t the value to put into the Result

*Syntax:* explicit ara::core::Result< T, E >::Result (E const &e); *Parameters (in):* e the error to put into the Result

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Construct a new Result from the specified error (given as lvalue).

*Description:* Construct a new Result from the specified value (given as rvalue).

*Parameters (in):* t the value to put into the Result

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

39 of 136

*Symbol:* ara::core::Result::Result(E &&e)

*Syntax:* explicit ara::core::Result< T, E >::Result (E &&e); *Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Syntax:* ara::core::Result< T, E >::Result (Result const &other);

*Syntax:* ara::core::Result< T, E >::Result (Result &&other) noexcept(std::is\_

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

nothrow\_move\_constructible< T >::value &&std::is\_nothrow\_move\_

*Parameters (in):* other the other instance

constructible< E >::value); *Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Syntax:* ara::core::Result< T, E >::~Result ();

*Description:* Copy-construct a new Result from another instance.

*Symbol:* ara::core::Result::Result(Result &&other)

*Symbol:* ara::core::Result::Result(Result const &other)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-38-0"></span>**[SWS\_CORE\_00725]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-38-1"></span>**[SWS\_CORE\_00726]**{DRAFT} d

*Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-38-2"></span>**[SWS\_CORE\_00727]**{DRAFT} d

*Symbol:* ara::core::Result::~Result() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Kind:* function

4

*Syntax:* static Result ara::core::Result< T, E >::FromValue (T const &t);

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Syntax:* static Result ara::core::Result< T, E >::FromValue (T &&t); *Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

5

— AUTOSAR CONFIDENTIAL —

*Return value:* Result a Result that contains a value

static Result ara::core::Result< T, E >::FromValue (Args &&... args);

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Build a new Result from the specified value (given as lvalue).

*Description:* Build a new Result from the specified value (given as rvalue).

*Symbol:* ara::core::Result::FromValue(Args &&... args)

*Syntax:* template <typename... Args>

destructible<E>::value is true.

This destructor is trivial if std::is\_trivially\_destructible<T>::value && std::is\_trivially\_

*Description:* Destructor.

**[SWS\_CORE\_00731]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::FromValue(T &&t)

**[SWS\_CORE\_00732]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-39-2"></span>**[SWS\_CORE\_00733]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Symbol:* ara::core::Result::FromValue(T const &t)

*Kind:* function

<span id="page-39-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-39-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

40 of 136

4

first type of the expanded parameter pack is not a specialization of Result

This function shall not participate in overload resolution unless: std::is\_constructible<T, Args&&...>::value is true, and the first type of the expanded parameter pack is not T, and the

*Description:* Build a new Result from a value that is constructed in-place from the given arguments.

*Syntax:* static Result ara::core::Result< T, E >::FromError (E const &e);

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Syntax:* static Result ara::core::Result< T, E >::FromError (E &&e); *Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

5

— AUTOSAR CONFIDENTIAL —

*Return value:* Result a Result that contains an error

static Result ara::core::Result< T, E >::FromError (Args &&... args);

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Build a new Result from the specified error (given as lvalue).

*Description:* Build a new Result from the specified error (given as rvalue).

*Symbol:* ara::core::Result::FromError(Args &&... args)

*Syntax:* template <typename... Args>

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-40-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

41 of 136

<span id="page-40-0"></span>**[SWS\_CORE\_00734]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::FromError(E &&e)

<span id="page-40-1"></span>**[SWS\_CORE\_00735]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00736]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Symbol:* ara::core::Result::FromError(E const &e)

*Kind:* function

4

first type of the expanded parameter pack is not a specialization of Result

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Syntax:* Result& ara::core::Result< T, E >::operator= (Result const &other);

*Return value:* Result & \*this, containing the contents of other

*Syntax:* Result& ara::core::Result< T, E >::operator= (Result &&other)

*Return value:* Result & \*this, containing the contents of other

noexcept(std::is\_nothrow\_move\_constructible< T >::value &&std::is\_ nothrow\_move\_assignable< T >::value &&std::is\_nothrow\_move\_ constructible< E >::value &&std::is\_nothrow\_move\_assignable< E

void ara::core::Result< T, E >::EmplaceValue (Args &&... args);

Document ID 903: AUTOSAR\_SWS\_CoreTypes

5

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-41-0"></span>c*()*

<span id="page-41-2"></span>**[SWS\_CORE\_00741]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00742]**{DRAFT} d

*Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-41-1"></span>**[SWS\_CORE\_00743]**{DRAFT} d

*Scope:* class ara::core::Result

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

42 of 136

*Symbol:* ara::core::Result::operator=(Result const &other)

*Description:* Copy-assign another Result to this instance.

*Symbol:* ara::core::Result::operator=(Result &&other)

>::value);

*Description:* Move-assign another Result to this instance.

*Symbol:* ara::core::Result::EmplaceValue(Args &&... args)

*Syntax:* template <typename... Args>

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

*Kind:* function

4

void ara::core::Result< T, E >::EmplaceError (Args &&... args);

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Syntax:* void ara::core::Result< T, E >::Swap (Result &other) noexcept(std::is\_

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

nothrow\_move\_constructible< T >::value &&std::is\_nothrow\_move\_ assignable< T >::value &&std::is\_nothrow\_move\_constructible< E >::value &&std::is\_nothrow\_move\_assignable< E >::value);

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::EmplaceError(Args &&... args)

*Syntax:* template <typename... Args>

*Symbol:* ara::core::Result::Swap(Result &other)

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

<span id="page-42-0"></span>**[SWS\_CORE\_00744]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-42-1"></span>**[SWS\_CORE\_00745]**{DRAFT} d

*Scope:* class ara::core::Result

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00751]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-42-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

43 of 136

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00752]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::operator \*() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Symbol:* ara::core::Result::operator \*() *Scope:* class ara::core::Result

<span id="page-43-2"></span>**[SWS\_CORE\_00759]**{DRAFT} d

*Kind:* function

*Description:* Check whether \*this contains a value.

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00753]**{DRAFT} d

*Kind:* function

<span id="page-43-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-43-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

44 of 136

*Symbol:* ara::core::Result::HasValue() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Symbol:* ara::core::Result::operator bool()

*Syntax:* bool ara::core::Result< T, E >::HasValue () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

*Syntax:* explicit ara::core::Result< T, E >::operator bool () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

*Syntax:* T const& ara::core::Result< T, E >::operator \* () const &; *Return value:* T const & a const\_reference to the contained value

*Syntax:* T&& ara::core::Result< T, E >::operator \* () &&;

*Return value:* T && an rvalue reference to the contained value

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This function's behavior is undefined if \*this does not contain a value.

4

This function's behavior is undefined if \*this does not contain a value.

This function's behavior is undefined if \*this does not contain a value.

*Syntax:* T const\* ara::core::Result< T, E >::operator-> () const; *Return value:* T const \* a pointer to the contained value

*Syntax:* T const& ara::core::Result< T, E >::Value () const &;

*Syntax:* T&& ara::core::Result< T, E >::Value () &&;

*Return value:* T const & a const reference to the contained value

*Return value:* T && an rvalue reference to the contained value

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain a value.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Symbol:* ara::core::Result::operator->() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

**[SWS\_CORE\_00755]**{DRAFT} d

*Symbol:* ara::core::Result::Value() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-44-2"></span>**[SWS\_CORE\_00756]**{DRAFT} d

*Symbol:* ara::core::Result::Value() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-44-3"></span>**[SWS\_CORE\_00757]**{DRAFT} d

*Kind:* function

*Kind:* function

**[SWS\_CORE\_00754]**{DRAFT} d

*Kind:* function

<span id="page-44-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-44-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

45 of 136

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-45-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

46 of 136

*Symbol:* ara::core::Result::Error() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

<span id="page-45-0"></span>**[SWS\_CORE\_00758]**{DRAFT} d

*Symbol:* ara::core::Result::Error() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

**[SWS\_CORE\_00761]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-45-2"></span>**[SWS\_CORE\_00762]**{DRAFT} d

*Kind:* function

*Kind:* function

*Syntax:* E const& ara::core::Result< T, E >::Error () const &;

*Syntax:* E&& ara::core::Result< T, E >::Error () &&;

*Symbol:* ara::core::Result::ValueOr(U &&defaultValue)

*Return value:* T the value

*Description:* Return the contained value or the given default value.

cast'd to T.

*Template param:* U the type of defaultValue

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

— AUTOSAR CONFIDENTIAL —

*Return value:* E const & a const reference to the contained error

*Return value:* E && an rvalue reference to the contained error

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

T ara::core::Result< T, E >::ValueOr (U &&defaultValue) const &;

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

Document ID 903: AUTOSAR\_SWS\_CoreTypes

T ara::core::Result< T, E >::ValueOr (U &&defaultValue) &&;

If \*this contains a value, it is returned. Otherwise, the specified default value is returned, static\_

E ara::core::Result< T, E >::ErrorOr (G &&defaultError) const;

bool ara::core::Result< T, E >::CheckError (G &&error) const;

This call compares the argument error, static\_cast'd to E, with the return value from Error().

given error, false otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Template param:* G the type of the error argument error

*Return value:* bool true if \*this contains an error that is equivalent to the

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

*Parameters (in):* defaultError the error to use if \*this does not contain an error

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

47 of 136

*Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-46-0"></span>**[SWS\_CORE\_00763]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-46-1"></span>**[SWS\_CORE\_00765]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-46-2"></span>**[SWS\_CORE\_00766]**{DRAFT} d

*Kind:* function

*Kind:* function

*Symbol:* ara::core::Result::ValueOr(U &&defaultValue)

*Return value:* T the value

*Description:* Return the contained value or the given default value.

cast'd to T.

*Symbol:* ara::core::Result::ErrorOr(G &&defaultError)

*Return value:* E the error

*Description:* Return the contained error or the given default error.

cast'd to E.

*Symbol:* ara::core::Result::CheckError(G &&error)

*Template param:* U the type of defaultValue

*Template param:* G the type of defaultError

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

48 of 136

*Symbol:* ara::core::Result::ValueOrThrow()

&noexcept(false);

*Description:* Return the contained value or throw an exception.

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Template param:* F the type of the Callable f

*Description:* Return the contained value or return the result of a function call.

*Parameters (in):* f the Callable *Return value:* T the value

support C++ exceptions.

*Syntax:* T const& ara::core::Result< T, E >::ValueOrThrow () const

*Return value:* T const & a const reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

*Syntax:* T&& ara::core::Result< T, E >::ValueOrThrow () &&noexcept(false); *Return value:* T && an rvalue reference to the contained value *Exceptions:* <TYPE> the exception type associated with the contained

T ara::core::Result< T, E >::Resolve (F &&f) const;

value which is to be compatible to type T is returned from this function. The Callable is expected to be compatible to this interface: T f(E const&);

— AUTOSAR CONFIDENTIAL —

error

This function does not participate in overload resolution when the compiler toolchain does not

error

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, it is returned. Otherwise, the specified callable is invoked and its return

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-47-2"></span>**[SWS\_CORE\_00769]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-47-0"></span>**[SWS\_CORE\_00767]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

<span id="page-47-1"></span>**[SWS\_CORE\_00768]**{DRAFT} d

*Symbol:* ara::core::Result::Resolve(F &&f)

*Kind:* function

*Symbol:* ara::core::Result::ValueOrThrow()

*Kind:* function

auto ara::core::Result< T, E >::Bind (F &&f) const -> SEE\_BELOW;

type

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(T const&); XXX f(T const&); meaning that the Callable either returns a Result<XXX> or a XXX

The return type of this function is decltype(f(Value())) for a template argument F that returns a Result type, and it is Result<decltype(f(Value())), E> for a template argument F that does not

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

*Return value:* SEE\_BELOW a new Result instance of the possibly transformed

*Description:* Apply the given Callable to the value of this instance, and return a new Result with the result of

This section defines the interface of the ara::core::Result template specialization

This specialization omits these member functions that are defined in the generic tem-

In addition, a number of function overloads collapse to a single, no-argument one.

class Result< void, E > final {...};

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Template param:* typename E the type of error

*Description:* Specialization of class Result for "void" values.

directly, where XXX can be any type that is suitable for use by class Result.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

plate:

where the type T is "void".

• operator->

<span id="page-48-1"></span>**[SWS\_CORE\_00801]**{DRAFT} d

*Symbol:* ara::core::Result< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/result.h"

<span id="page-48-2"></span>**[SWS\_CORE\_00811]**{DRAFT} d

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

49 of 136

• Bind

*Symbol:* ara::core::Result::Bind(F &&f) *Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

the call.

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

return a Result type.

<span id="page-48-0"></span>**8.4.1 Result<void, E> template specialization**

*Kind:* type alias

*Derived from:* void

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Symbol:* ara::core::Result< void, E >::value\_type *Scope:* class ara::core::Result< void, E >

*Symbol:* ara::core::Result< void, E >::error\_type *Scope:* class ara::core::Result< void, E >

*Symbol:* ara::core::Result< void, E >::Result() *Scope:* class ara::core::Result< void, E > *Syntax:* Result () noexcept;

*Description:* Construct a new Result with a "void" value.

*Symbol:* ara::core::Result< void, E >::Result(E const &e)

*Parameters (in):* e the error to put into the Result

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Construct a new Result from the specified error (given as lvalue).

*Scope:* class ara::core::Result< void, E > *Syntax:* explicit Result (E const &e);

*Header file:* #include "ara/core/result.h"

<span id="page-49-3"></span>**[SWS\_CORE\_00824]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

<span id="page-49-1"></span>**[SWS\_CORE\_00821]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00823]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

<span id="page-49-0"></span>**[SWS\_CORE\_00812]**{DRAFT} d

*Kind:* type alias

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-49-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

50 of 136

*Syntax:* using ara::core::Result< void, E >::value\_type = void;

*Description:* Type alias for the type T of values, always "void" for this specialization .

*Syntax:* using ara::core::Result< void, E >::error\_type = E;

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-50-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-50-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

51 of 136

*Symbol:* ara::core::Result< void, E >::Result(E &&e)

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Symbol:* ara::core::Result< void, E >::Result(Result const &other)

*Parameters (in):* other the other instance

*Description:* Copy-construct a new Result from another instance.

*Symbol:* ara::core::Result< void, E >::Result(Result &&other)

*Description:* Move-construct a new Result from another instance.

*Parameters (in):* other the other instance

>::value);

*Symbol:* ara::core::Result< void, E >::~Result() *Scope:* class ara::core::Result< void, E >

*Syntax:* Result (Result &&other) noexcept(std::is\_nothrow\_move\_constructible< E

This destructor is trivial if std::is\_trivially\_destructible<E>::value is true.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Scope:* class ara::core::Result< void, E > *Syntax:* explicit Result (E &&e);

*Scope:* class ara::core::Result< void, E > *Syntax:* Result (Result const &other);

*Scope:* class ara::core::Result< void, E >

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00827]**{DRAFT} d

*Syntax:* ~Result ();

*Description:* Destructor.

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Header file:* #include "ara/core/result.h"

<span id="page-50-1"></span>**[SWS\_CORE\_00826]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

<span id="page-50-0"></span>**[SWS\_CORE\_00825]**{DRAFT} d

*Kind:* function

**[SWS\_CORE\_00831]**{DRAFT} d

<span id="page-51-0"></span>**[SWS\_CORE\_00834]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result< void, E >::FromValue() *Scope:* class ara::core::Result< void, E > *Syntax:* static Result FromValue ();

*Description:* Build a new Result with "void" as value.

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

<span id="page-51-1"></span>**[SWS\_CORE\_00835]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::Result< void, E >::FromError(E const &e)

*Syntax:* static Result FromError (E const &e);

*Symbol:* ara::core::Result< void, E >::FromError(E &&e)

*Syntax:* static Result FromError (E &&e);

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

<span id="page-51-2"></span>**[SWS\_CORE\_00836]**{DRAFT} d

*Kind:* function

*Description:* Build a new Result from the specified error (given as lvalue).

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

static Result FromError (Args &&... args); *Template param:* Args... the types of arguments given to this function 5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Build a new Result from the specified error (given as rvalue).

*Symbol:* ara::core::Result< void, E >::FromError(Args &&... args)

*Return value:* Result a Result that contains a "void" value

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

52 of 136

4 *Parameters (in):* args the parameter pack used for constructing the error

> This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, and the

first type of the expanded parameter pack is not a specialization of Result

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result a Result that contains an error

*Symbol:* ara::core::Result< void, E >::operator=(Result const &other)

*Return value:* Result & \*this, containing the contents of other

*Syntax:* Result& operator= (Result &&other) noexcept(std::is\_nothrow\_move\_

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* Result & \*this, containing the contents of other

constructible< E >::value &&std::is\_nothrow\_move\_assignable< E

*Syntax:* Result& operator= (Result const &other); *Parameters (in):* other the other instance

*Symbol:* ara::core::Result< void, E >::operator=(Result &&other)

*Parameters (in):* other the other instance

*Symbol:* ara::core::Result< void, E >::EmplaceValue(Args &&... args)

*Description:* Copy-assign another Result to this instance.

*Header file:* #include "ara/core/result.h"

<span id="page-52-2"></span>**[SWS\_CORE\_00841]**{DRAFT} d

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-52-1"></span>**[SWS\_CORE\_00843]**{DRAFT} d

*Scope:* class ara::core::Result< void, E >

*Kind:* function

>::value);

*Description:* Move-assign another Result to this instance.

<span id="page-52-0"></span>**[SWS\_CORE\_00842]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

53 of 136

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*()*

4

void EmplaceValue (Args &&... args) noexcept; *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&... args); *Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Syntax:* void Swap (Result &other) noexcept(std::is\_nothrow\_move\_constructible<

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

E >::value &&std::is\_nothrow\_move\_assignable< E >::value);

*Symbol:* ara::core::Result< void, E >::EmplaceError(Args &&... args)

*Symbol:* ara::core::Result< void, E >::Swap(Result &other)

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

*Scope:* class ara::core::Result< void, E >

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

<span id="page-53-2"></span>**[SWS\_CORE\_00851]**{DRAFT} d

*Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

<span id="page-53-1"></span>**[SWS\_CORE\_00845]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

54 of 136

**[SWS\_CORE\_00844]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Return value:* None *Exception Safety:* noexcept

<span id="page-53-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00852]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00853]**{DRAFT} d

*Kind:* function

*Return value:* None

*Description:* Do nothing.

<span id="page-54-2"></span>**[SWS\_CORE\_00855]**{DRAFT} d

*Symbol:* ara::core::Result< void, E >::Value() *Scope:* class ara::core::Result< void, E > *Syntax:* void Value () const;

*Kind:* function

<span id="page-54-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-54-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

55 of 136

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result< void, E >::HasValue() *Scope:* class ara::core::Result< void, E >

*Description:* Check whether \*this contains a value.

*Symbol:* ara::core::Result< void, E >::operator bool()

*Syntax:* explicit operator bool () const noexcept;

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Symbol:* ara::core::Result< void, E >::operator \*() *Scope:* class ara::core::Result< void, E > *Syntax:* void operator \* () const;

*Syntax:* bool HasValue () const noexcept;

*Return value:* bool true if \*this contains a value, false otherwise

*Return value:* bool true if \*this contains a value, false otherwise

This function only exists for helping with generic programming.

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

The behavior of this function is undefined if \*this does not contain a value.

4

This function only exists for helping with generic programming.

*Return value:* E const & a const reference to the contained error

*Return value:* E && an rvalue reference to the contained error

void ValueOr (U &&defaultValue) const;

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-55-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Description:* Do nothing.

<span id="page-55-0"></span>**[SWS\_CORE\_00857]**{DRAFT} d

*Symbol:* ara::core::Result< void, E >::Error() *Scope:* class ara::core::Result< void, E > *Syntax:* E const& Error () const &;

*Symbol:* ara::core::Result< void, E >::Error() *Scope:* class ara::core::Result< void, E >

*Symbol:* ara::core::Result< void, E >::ValueOr(U &&defaultValue)

*Template param:* U the type of defaultValue

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

**[SWS\_CORE\_00858]**{DRAFT} d

*Syntax:* E&& Error () &&;

<span id="page-55-2"></span>**[SWS\_CORE\_00861]**{DRAFT} d

*Kind:* function

*Return value:* None

56 of 136

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename U>

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/result.h"

4

This function only exists for helping with generic programming.

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-56-1"></span>**[SWS\_CORE\_00865]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::Result< void, E >::ErrorOr(G &&defaultError)

*Return value:* E the error

*Description:* Return the contained error or the given default error.

*Symbol:* ara::core::Result< void, E >::CheckError(G &&error)

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00866]**{DRAFT} d

cast'd to E.

E ErrorOr (G &&defaultError) const;

bool CheckError (G &&error) const; *Template param:* G the type of the error argument error

*Return value:* bool true if \*this contains an error that is equivalent to the

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* defaultError the error to use if \*this does not contain an error

If \*this contains an error, it is returned. Otherwise, the specified default error is returned, static\_

given error, false otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This call compares the argument error, static\_cast'd to E, with the return value from Error().

*Template param:* G the type of defaultError

*Description:* Do nothing.

<span id="page-56-0"></span>**[SWS\_CORE\_00863]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-56-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

57 of 136

*Kind:* function

*Return value:* None

<span id="page-57-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Symbol:* ara::core::Result< void, E >::ValueOrThrow()

*Description:* Return the contained value or throw an exception.

*Symbol:* ara::core::Result< void, E >::Resolve(F &&f)

void Resolve (F &&f) const; *Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h" *Description:* Do nothing or call a function.

<span id="page-57-0"></span>**8.4.2 Global function overloads**

<span id="page-57-1"></span>**[SWS\_CORE\_00780]**{DRAFT} d

*Scope:* namespace ara::core

*Syntax:* template <typename T, typename E>

&rhs);

*Kind:* function

support C++ exceptions.

*Syntax:* void ValueOrThrow () const noexcept(false);

*Exceptions:* <TYPE> the exception type associated with the contained

error

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, this function does nothing. Otherwise, the specified callable is invoked.

bool operator== (Result< T, E > const &lhs, Result< T, E > const

Document ID 903: AUTOSAR\_SWS\_CoreTypes

rhs the right hand side of the comparison

5

— AUTOSAR CONFIDENTIAL —

The Callable is expected to be compatible to this interface: void f(E const&);

This function only exists for helping with generic programming.

*Symbol:* ara::core::operator==(Result< T, E > const &lhs, Result< T, E > const &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00867]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

58 of 136

4

otherwise

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

bool operator!= (Result< T, E > const &lhs, Result< T, E > const

otherwise

A Result that contains a value is unequal to every Result containing an error. A Result is equal to another Result only if both contain the same type, and the value of that type compares equal.

rhs the right hand side of the comparison

bool operator== (Result< T, E > const &lhs, T const &rhs);

value, false otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

rhs the value to compare with *Return value:* bool true if the Result's value compares equal to the rhs

Result contains a value of the same type, and the values compare equal.

— AUTOSAR CONFIDENTIAL —

*Return value:* bool true if the two instances compare equal, false

*Symbol:* ara::core::operator!=(Result< T, E > const &lhs, Result< T, E > const &rhs)

*Parameters (in):* lhs the left hand side of the comparison

*Return value:* bool true if the two instances compare unequal, false

*Header file:* #include "ara/core/result.h"

<span id="page-58-0"></span>**[SWS\_CORE\_00781]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00782]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-58-2"></span>**[SWS\_CORE\_00783]**{DRAFT} d

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-58-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

59 of 136

*Description:* Compare two Result instances for equality.

*Syntax:* template <typename T, typename E>

*Description:* Compare two Result instances for inequality.

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for equality to a value.

*Symbol:* ara::core::operator==(Result< T, E > const &lhs, T const &rhs)

*Parameters (in):* lhs the Result instance

&rhs);

value, false otherwise

rhs value, false otherwise

lhs value, false otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

60 of 136

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-59-0"></span>**[SWS\_CORE\_00784]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-59-1"></span>**[SWS\_CORE\_00785]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Symbol:* ara::core::operator==(T const &lhs, Result< T, E > const &rhs)

*Parameters (in):* lhs the value to compare with

bool operator== (T const &lhs, Result< T, E > const &rhs);

Result contains a value of the same type, and the values compare equal.

bool operator!= (Result< T, E > const &lhs, T const &rhs);

rhs the value to compare with *Return value:* bool true if the Result's value compares unequal to the

Result contains a value of the same type, and the values compare equal.

bool operator!= (T const &lhs, Result< T, E > const &rhs);

rhs the Result instance *Return value:* bool true if the Result's value compares unequal to the

5

— AUTOSAR CONFIDENTIAL —

rhs the Result instance *Return value:* bool true if the Result's value compares equal to the lhs

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for equality to a value.

*Symbol:* ara::core::operator!=(Result< T, E > const &lhs, T const &rhs)

*Parameters (in):* lhs the Result instance

*Symbol:* ara::core::operator!=(T const &lhs, Result< T, E > const &rhs)

*Parameters (in):* lhs the value to compare with

*Syntax:* template <typename T, typename E>

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for inequality to a value.

4

Result contains a value of the same type, and the values compare equal.

bool operator== (Result< T, E > const &lhs, E const &rhs);

rhs the error to compare with *Return value:* bool true if the Result's error compares equal to the rhs

Result contains an error of the same type, and the errors compare equal.

bool operator== (E const &lhs, Result< T, E > const &rhs);

Result contains an error of the same type, and the errors compare equal.

— AUTOSAR CONFIDENTIAL —

rhs the Result instance *Return value:* bool true if the Result's error compares equal to the lhs

A Result that contains no value is unequal to every value. A Result is equal to a value only if the

error, false otherwise

error, false otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

*Description:* Compare a Result instance for inequality to a value.

*Symbol:* ara::core::operator==(Result< T, E > const &lhs, E const &rhs)

*Parameters (in):* lhs the Result instance

*Symbol:* ara::core::operator==(E const &lhs, Result< T, E > const &rhs)

*Parameters (in):* lhs the error to compare with

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for equality to an error.

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for equality to an error.

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

61 of 136

<span id="page-60-0"></span>**[SWS\_CORE\_00786]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-60-1"></span>**[SWS\_CORE\_00787]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-60-2"></span>**[SWS\_CORE\_00788]**{DRAFT} d

*Kind:* function

*Kind:* function

rhs error, false otherwise

error, false otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

A Result that contains no error is unequal to every error. A Result is equal to an error only if the

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-61-0"></span>**[SWS\_CORE\_00789]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

<span id="page-61-1"></span>**[SWS\_CORE\_00796]**{DRAFT} d

*Scope:* namespace ara::core

*Exception Safety:* conditionally noexcept *Header file:* #include "ara/core/result.h"

*Kind:* function

*Return value:* None

62 of 136

*Kind:* function

*Symbol:* ara::core::operator!=(Result< T, E > const &lhs, E const &rhs)

*Parameters (in):* lhs the Result instance

*Symbol:* ara::core::operator!=(E const &lhs, Result< T, E > const &rhs)

*Parameters (in):* lhs the error to compare with

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for inequality to an error.

*Symbol:* ara::core::swap(Result< T, E > &lhs, Result< T, E > &rhs)

*Parameters (in):* lhs one instance

noexcept(noexcept(lhs.Swap(rhs)));

*Syntax:* template <typename T, typename E>

*Description:* Compare a Result instance for inequality to an error.

bool operator!= (Result< T, E > const &lhs, E const &rhs);

rhs the error to compare with *Return value:* bool true if the Result's error compares unequal to the

Result contains an error of the same type, and the errors compare equal.

bool operator!= (E const &lhs, Result< T, E > const &rhs);

Result contains an error of the same type, and the errors compare equal.

void swap (Result< T, E > &lhs, Result< T, E > &rhs)

rhs another instance

5

— AUTOSAR CONFIDENTIAL —

rhs the Result instance *Return value:* bool true if the Result's error compares unequal to the lhs

*Syntax:* template <typename T, typename E>

4

This section describes the ara::core::CoreErrorDomain type that derives from ara::core::ErrorDomain and contains the errors that can originate from within the

> kInvalidArgument= 22 an invalid argument was passed to a function kInvalidMetaModelShortname= 137 given string is not a valid model element shortname

kInvalidMetaModelPath= 138 missing or invalid path to model element

*Syntax:* enum class CoreErrc : ErrorDomain::CodeType {...};

*Description:* An enumeration that defines all errors of the CORE Functional Cluster.

*Syntax:* class CoreException : public Exception {...};

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Swap the contents of the two given arguments.

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-62-0"></span>**8.5 Core Error Domain**

CORE Functional Cluster.

<span id="page-62-1"></span>**8.5.1 CORE error codes**

<span id="page-62-3"></span>**[SWS\_CORE\_05200]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::core::CoreErrc *Scope:* namespace ara::core *Underlying type:* ErrorDomain::CodeType

*Values:*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-62-5"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

63 of 136

<span id="page-62-2"></span>**8.5.2 CoreException type**

*Kind:* class

<span id="page-62-4"></span>**[SWS\_CORE\_05211]**{DRAFT} d

*Symbol:* ara::core::CoreException *Scope:* namespace ara::core *Base class:* ara::core::Exception

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Exception type thrown for CORE errors.

**[SWS\_CORE\_05212]**{DRAFT} d

*Scope:* class ara::core::CoreException

*Header file:* #include "ara/core/core\_error\_domain.h"

*Symbol:* ara::core::CoreException::CoreException(ErrorCode err)

*Parameters (in):* err the ErrorCode

*Description:* Construct a new CoreException from an ErrorCode.

*Syntax:* explicit CoreException (ErrorCode err) noexcept;

*Syntax:* class CoreErrorDomain final : public ErrorDomain {...};

*Description:* An error domain for errors originating from the CORE Functional Cluster .

*Syntax:* using ara::core::CoreErrorDomain::Errc = CoreErrc;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

*Exception Safety:* noexcept

<span id="page-63-0"></span>**8.5.3 CoreErrorDomain type**

<span id="page-63-1"></span>**[SWS\_CORE\_05221]**{DRAFT} d

*Symbol:* ara::core::CoreErrorDomain *Scope:* namespace ara::core *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0014

<span id="page-63-2"></span>**[SWS\_CORE\_05231]**{DRAFT} d

<span id="page-63-3"></span>**[SWS\_CORE\_05232]**{DRAFT} d

*Kind:* type alias

*Derived from:* CoreErrc

*Header file:* #include "ara/core/core\_error\_domain.h"

*Symbol:* ara::core::CoreErrorDomain::Errc *Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

64 of 136

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-64-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

65 of 136

*Derived from:* CoreException

<span id="page-64-0"></span>**[SWS\_CORE\_05241]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Default constructor.

**[SWS\_CORE\_05242]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-64-2"></span>**[SWS\_CORE\_05243]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::CoreErrorDomain::Exception *Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h" *Description:* Alias for the exception base class.

*Symbol:* ara::core::CoreErrorDomain::CoreErrorDomain()

*Syntax:* constexpr CoreErrorDomain () noexcept;

*Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h"

*Symbol:* ara::core::CoreErrorDomain::Name() *Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h"

*Scope:* class ara::core::CoreErrorDomain

override;

*Syntax:* char const\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Symbol:* ara::core::CoreErrorDomain::Message(ErrorDomain::CodeType errorCode)

*Return value:* char const \* the text message, never nullptr

*Parameters (in):* errorCode the error code value

*Syntax:* char const\* Message (ErrorDomain::CodeType errorCode) const noexcept

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* char const \* "Core"

*Syntax:* using ara::core::CoreErrorDomain::Exception = CoreException;

4

*Symbol:* ara::core::CoreErrorDomain::ThrowAsException(ErrorCode const &errorCode)

*Syntax:* constexpr ErrorDomain const& GetCoreErrorDomain () noexcept;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* ErrorDomain const & the CoreErrorDomain

*Parameters (in):* errorCode the ErrorCode instance

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Syntax:* void ThrowAsException (ErrorCode const &errorCode) const override;

*Exception Safety:* noexcept

<span id="page-65-2"></span>**[SWS\_CORE\_05244]**{DRAFT} d

<span id="page-65-3"></span>**[SWS\_CORE\_05280]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-65-4"></span>**[SWS\_CORE\_05290]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

66 of 136

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Header file:* #include "ara/core/core\_error\_domain.h"

*Scope:* class ara::core::CoreErrorDomain

*Header file:* #include "ara/core/core\_error\_domain.h"

<span id="page-65-0"></span>**8.5.4 GetCoreErrorDomain accessor function**

*Symbol:* ara::core::GetCoreErrorDomain()

*Header file:* #include "ara/core/core\_error\_domain.h"

*Description:* Return a reference to the global CoreErrorDomain.

<span id="page-65-1"></span>**8.5.5 MakeErrorCode overload for CoreErrorDomain**

*Description:* Translate an error code value into a text message.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Scope:* namespace ara::core

*Symbol:* ara::core::MakeErrorCode(CoreErrc code, ErrorDomain::SupportDataType data)

DataType data) noexcept;

*Header file:* #include "ara/core/core\_error\_domain.h"

users.

<span id="page-66-0"></span>**8.6 Future and Promise data types**

ara::core::Promise, with the following changes:

from paragraph 2.

<span id="page-66-1"></span>**8.6.1 future\_errc enumeration**

<span id="page-66-2"></span>**[SWS\_CORE\_00400]**{DRAFT} d

moved.

67 of 136

*Description:* Create a new ErrorCode within CoreErrorDomain.

*Return value:* ErrorCode a new ErrorCode instance

to provide and retrieve the results of asynchronous method calls.

*Syntax:* constexpr ErrorCode MakeErrorCode (CoreErrc code, ErrorDomain::Support

This section describes the Future and Promise class templates used in ara::core

Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[5\]](#page-5-8). Whenever there is a mention of an experimental C++ item such as std::experimental::future::is\_ready, the implied source material is [\[8\]](#page-5-11).

Futures are technically referred to as "asynchronous return objects", and Promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[5\]](#page-5-8), section 30.6.4. The description also applies to the shared state behind ara::core::Future and

• The text *", as used by async when policy is* launch::deferred*"* is removed

• Paragraph 10, referring to *"*promise::set\_value\_at\_thread\_exit*"*, is re-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

data optional vendor-specific error data

This function is used internally by constructors of ErrorCode. It is usually not used directly by

*Parameters (in):* code the CoreErrorDomain-specific error code value

broken\_promise= 101 the asynchronous task abandoned its shared state future\_already\_retrieved= 102 the contents of the shared state were already accessed promise\_already\_satisfied= 103 attempt to store a value into the shared state twice

no\_state= 104 attempt to access Promise or Future without an

*Description:* Specifies the types of internal errors that can occur upon calling Future::get or Future::Get

These definitions are equivalent to the ones from std::future\_errc.

associated state

*Kind:* enumeration *Symbol:* ara::core::future\_errc *Scope:* namespace ara::core

*Syntax:* enum class future\_errc : int32\_t {...};

*Header file:* #include "ara/core/future\_error\_domain.h"

Result.

*Underlying type:* int32\_t

*Values:*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

68 of 136

<span id="page-67-0"></span>**8.6.2 FutureException type**

<span id="page-67-1"></span>**[SWS\_CORE\_00411]**{DRAFT} d

<span id="page-67-2"></span>**[SWS\_CORE\_00412]**{DRAFT} d

*Scope:* class ara::core::FutureException

*Header file:* #include "ara/core/future\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ara::core::FutureException *Scope:* namespace ara::core *Base class:* ara::core::Exception

*Header file:* #include "ara/core/future\_error\_domain.h"

*Syntax:* class FutureException : public Exception {...};

*Description:* Exception type thrown by Future and Promise classes.

*Symbol:* ara::core::FutureException::FutureException(ErrorCode err)

*Parameters (in):* err the ErrorCode

*Description:* Construct a new FutureException from an ErrorCode.

*Syntax:* explicit FutureException (ErrorCode err) noexcept;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* class

<span id="page-68-0"></span>**8.6.3 FutureErrorDomain type**

*Scope:* namespace ara::core *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0013

**[SWS\_CORE\_00431]**{DRAFT} d

*Kind:* type alias

*Derived from:* future\_errc

<span id="page-68-3"></span>**[SWS\_CORE\_00432]**{DRAFT} d

*Derived from:* FutureException

<span id="page-68-4"></span>**[SWS\_CORE\_00441]**{DRAFT} d

*Kind:* function

*Kind:* type alias

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* ara::core::FutureErrorDomain::Errc *Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Symbol:* ara::core::FutureErrorDomain::Exception *Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the exception base class.

*Symbol:* ara::core::FutureErrorDomain::FutureErrorDomain()

*Syntax:* constexpr FutureErrorDomain () noexcept;

*Scope:* class ara::core::FutureErrorDomain

*Symbol:* ara::core::FutureErrorDomain

*Syntax:* class FutureErrorDomain final : public ErrorDomain {...};

*Description:* Error domain for errors originating from classes Future and Promise. .

*Syntax:* using ara::core::FutureErrorDomain::Errc = future\_errc;

*Syntax:* using ara::core::FutureErrorDomain::Exception = FutureException;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-68-1"></span>**[SWS\_CORE\_00421]**{DRAFT} d

*Kind:* class

<span id="page-68-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

69 of 136

4

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Description:* Default constructor.

<span id="page-69-0"></span>**[SWS\_CORE\_00442]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-69-1"></span>**[SWS\_CORE\_00443]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-69-2"></span>**[SWS\_CORE\_00444]**{DRAFT} d

*Kind:* function

*Return value:* None

70 of 136

*Exception Safety:* noexcept(false)

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* ara::core::FutureErrorDomain::Name() *Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

*Scope:* class ara::core::FutureErrorDomain

override;

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Translate an error code value into a text message.

*Scope:* class ara::core::FutureErrorDomain

*Syntax:* char const\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Symbol:* ara::core::FutureErrorDomain::Message(ErrorDomain::CodeType errorCode)

*Return value:* char const \* the text message, never nullptr

*Symbol:* ara::core::FutureErrorDomain::ThrowAsException(ErrorCode const &errorCode)

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* void ThrowAsException (ErrorCode const &errorCode) const

noexcept(false) override; *Parameters (in):* errorCode the ErrorCode instance

*Parameters (in):* errorCode the error code value

*Syntax:* char const\* Message (ErrorDomain::CodeType errorCode) const noexcept

*Return value:* char const \* "Future"

4

*Syntax:* constexpr ErrorDomain const& GetFutureErrorDomain () noexcept; *Return value:* ErrorDomain const & reference to the FutureErrorDomain instance

*Symbol:* ara::core::MakeErrorCode(future\_errc code, ErrorDomain::SupportDataType data)

data a vendor-defined supplementary value

*Syntax:* constexpr ErrorCode MakeErrorCode (future\_errc code, Error Domain::SupportDataType data) noexcept; *Parameters (in):* code an enumeration value from future\_errc

*Description:* Create a new ErrorCode for FutureErrorDomain with the given support data type.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* ErrorCode the new ErrorCode instance

*Description:* Obtain the reference to the single global FutureErrorDomain instance.

<span id="page-70-1"></span>**8.6.5 MakeErrorCode overload for FutureErrorDomain**

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-70-0"></span>**8.6.4 FutureErrorDomain accessor function**

*Symbol:* ara::core::GetFutureErrorDomain()

*Header file:* #include "ara/core/future\_error\_domain.h"

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-70-4"></span>**[SWS\_CORE\_00480]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

<span id="page-70-5"></span>**[SWS\_CORE\_00490]**{DRAFT} d

*Scope:* namespace ara::core

<span id="page-70-2"></span>**8.6.6 future\_status enumeration**

<span id="page-70-3"></span>**[SWS\_CORE\_00361]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

71 of 136

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Description:* Throw the exception type corresponding to the given ErrorCode.

specified timeout has passed

timeout the shared state did not become ready before the

These definitions are equivalent to the ones from std::future\_status. However, no item

*Kind:* enumeration

*Underlying type:* uint8\_t

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-71-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-71-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

72 of 136

<span id="page-71-0"></span>**8.6.7 Future data type**

*Kind:* class

<span id="page-71-1"></span>**[SWS\_CORE\_00321]**{DRAFT} d

*Symbol:* ara::core::Future *Scope:* namespace ara::core

**[SWS\_CORE\_00322]**{DRAFT} d

*Symbol:* ara::core::Future::Future() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00334]**{DRAFT} d

*Header file:* #include "ara/core/future.h"

*Symbol:* ara::core::future\_status *Scope:* namespace ara::core

*Header file:* #include "ara/core/future.h"

*Syntax:* enum class future\_status : uint8\_t {...};

*Values:* ready the shared state is ready

*Description:* Specifies the state of a Future as returned by wait\_for() and wait\_until().

*Syntax:* template <typename T, typename E = ErrorCode> class Future final {...}; *Template param:* typename T the type of values

equivalent to std::future\_status::deferred is available here.

typename E = ErrorCode the type of errors

*Description:* Provides ara::core specific Future operations to collect the results of an asynchronous call.

This function shall behave the same as the corresponding std::future function.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Syntax:* ara::core::Future< T, E >::Future () noexcept=default;

The numerical values of the enum items are implementation-defined.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-72-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

73 of 136

*Scope:* class ara::core::Future

<span id="page-72-0"></span>**[SWS\_CORE\_00323]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Symbol:* ara::core::Future::~Future() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Syntax:* ara::core::Future< T, E >::~Future ();

*Symbol:* ara::core::Future::operator=(Future const &)

*Description:* Copy assignment operator shall be disabled.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-72-2"></span>**[SWS\_CORE\_00333]**{DRAFT} d

<span id="page-72-3"></span>**[SWS\_CORE\_00335]**{DRAFT} d

*Scope:* class ara::core::Future

**[SWS\_CORE\_00325]**{DRAFT} d

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Symbol:* ara::core::Future::Future(Future const &)

*Symbol:* ara::core::Future::Future(Future &&other)

*Description:* Move construct from another instance.

*Syntax:* ara::core::Future< T, E >::Future (Future const &)=delete;

*Syntax:* ara::core::Future< T, E >::Future (Future &&other) noexcept;

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

*Syntax:* Future& ara::core::Future< T, E >::operator= (Future const &)=delete;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* other the other instance

Promise via Promise::SetError

Promise via Promise::SetError

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00326]**{DRAFT} d

*Symbol:* ara::core::Future::get() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Description:* Get the value.

<span id="page-73-2"></span>**[SWS\_CORE\_00336]**{DRAFT} d

*Symbol:* ara::core::Future::GetResult() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-73-1"></span>**[SWS\_CORE\_00327]**{DRAFT} d

*Kind:* function

<span id="page-73-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

74 of 136

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Symbol:* ara::core::Future::operator=(Future &&other)

noexcept;

*Return value:* Future & \*this

*Syntax:* T ara::core::Future< T, E >::get ();

*Return value:* T value of type T

support C++ exceptions.

never throw an exception.

*Parameters (in):* other the other instance

*Syntax:* Future& ara::core::Future< T, E >::operator= (Future &&other)

This function shall behave the same as the corresponding std::future function.

*Errors:* Domain:error the error that has been put into the corresponding

*Syntax:* Result<T, E> ara::core::Future< T, E >::GetResult () noexcept; *Return value:* Result< T, E > a Result with either a value or an error

*Errors:* Domain:error the error that has been put into the corresponding

— AUTOSAR CONFIDENTIAL —

This function shall behave the same as the corresponding std::future function.

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

*Kind:* function

*Exception Safety:* noexcept

<span id="page-74-0"></span>**[SWS\_CORE\_00328]**{DRAFT} d

<span id="page-74-1"></span>**[SWS\_CORE\_00329]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-74-2"></span>**[SWS\_CORE\_00330]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::Future::wait() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Description:* Wait for a value or an error to be available.

*Syntax:* template <typename Rep, typename Period>

*Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

75 of 136

*Symbol:* ara::core::Future::valid() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Syntax:* bool ara::core::Future< T, E >::valid () const noexcept;

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Syntax:* void ara::core::Future< T, E >::wait () const;

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

*Symbol:* ara::core::Future::wait\_for(std::chrono::duration< Rep, Period > const &timeoutDuration)

future\_status ara::core::Future< T, E >::wait\_for

*Return value:* future\_status status that indicates whether the timeout hit or if a

— AUTOSAR CONFIDENTIAL —

This function shall behave the same as the corresponding std::future function.

(std::chrono::duration< Rep, Period > const &timeoutDuration) const;

value is available

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Symbol:* ara::core::Future::wait\_until(std::chrono::time\_point< Clock, Duration > const &deadline)

future\_status ara::core::Future< T, E >::wait\_until

This function shall behave the same as the corresponding std::future function.

*Return value:* future\_status status that indicates whether the time was reached

(std::chrono::time\_point< Clock, Duration > const &deadline) const;

auto ara::core::Future< T, E >::then (F &&func) -> Future< SEE\_BELOW

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_

This is known as implicit Result unwrapping. Otherwise it is Future<U,E>.

*Return value:* bool true if the Future contains a value or an error, false

5

— AUTOSAR CONFIDENTIAL —

func may be called in the context of this call or in the context of Promise::set\_value() or

of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

continuation

or if a value is available

*Syntax:* template <typename Clock, typename Duration>

*Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

*Syntax:* bool ara::core::Future< T, E >::is\_ready () const;

*Return value:* Future< SEE\_BELOW > a new Future instance for the result of the

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

76 of 136

<span id="page-75-1"></span>**[SWS\_CORE\_00332]**{DRAFT} d

*Symbol:* ara::core::Future::is\_ready() *Scope:* class ara::core::Future

*Kind:* function

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Symbol:* ara::core::Future::then(F &&func)

>;

*Header file:* #include "ara/core/future.h"

<span id="page-75-0"></span>**[SWS\_CORE\_00331]**{DRAFT} d

*Scope:* class ara::core::Future *Syntax:* template <typename F>

*Kind:* function

4

This section defines the interface of the ara::core::Future<T,E> template spe-

This function shall behave the same as the corresponding std::future function.

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

class Future< void, E > final {...};

*Template param:* typename E the type of error

*Symbol:* ara::core::Future< void, E >::Future(Future const &other)

*Description:* Specialization of class Future for "void" values.

*Symbol:* ara::core::Future< void, E >::Future() *Scope:* class ara::core::Future< void, E > *Syntax:* Future () noexcept;

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Scope:* class ara::core::Future< void, E >

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

*Header file:* #include "ara/core/future.h"

<span id="page-76-1"></span>cialization where the type T is void.

*Symbol:* ara::core::Future< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/future.h"

<span id="page-76-2"></span>**[SWS\_CORE\_06222]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_06234]**{DRAFT} d

*Kind:* function

**[SWS\_CORE\_06221]**{DRAFT} d

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-76-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

77 of 136

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Description:* Return whether the asynchronous operation has finished.

<span id="page-76-0"></span>**8.6.7.1 Future<void, E> template specialization**

4

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* Future (Future const &other)=delete;

*Symbol:* ara::core::Future< void, E >::Future(Future &&other)

*Parameters (in):* other the other instance

*Symbol:* ara::core::Future< void, E >::operator=(Future const &other)

*Syntax:* Future& operator= (Future const &other)=delete;

*Syntax:* Future (Future &&other) noexcept;

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

*Description:* Move construct from another instance.

*Symbol:* ara::core::Future< void, E >::~Future() *Scope:* class ara::core::Future< void, E >

<span id="page-77-0"></span>**[SWS\_CORE\_06223]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-77-2"></span>**[SWS\_CORE\_06233]**{DRAFT} d

*Syntax:* ~Future ();

<span id="page-77-3"></span>**[SWS\_CORE\_06235]**{DRAFT} d

<span id="page-77-1"></span>**[SWS\_CORE\_06225]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Scope:* class ara::core::Future< void, E >

*Description:* Copy assignment operator shall be disabled.

*Header file:* #include "ara/core/future.h"

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

78 of 136

Promise via Promise::SetError

Promise via Promise::SetError

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_06226]**{DRAFT} d

*Syntax:* void get ();

*Description:* Get the value.

<span id="page-78-2"></span>**[SWS\_CORE\_06236]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Get the result.

**[SWS\_CORE\_06227]**{DRAFT} d

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Return value:* None

<span id="page-78-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-78-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

79 of 136

*Symbol:* ara::core::Future< void, E >::operator=(Future &&other)

*Return value:* Future & \*this

*Syntax:* Future& operator= (Future &&other) noexcept; *Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::future function.

*Errors:* Domain:error the error that has been put into the corresponding

This function shall behave the same as the corresponding std::future function.

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

*Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Symbol:* ara::core::Future< void, E >::get() *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

support C++ exceptions.

*Symbol:* ara::core::Future< void, E >::GetResult() *Scope:* class ara::core::Future< void, E >

*Syntax:* Result<void, E> GetResult () noexcept;

never throw an exception.

*Return value:* Result< void, E > a Result with either a value or an error

*Errors:* Domain:error the error that has been put into the corresponding

— AUTOSAR CONFIDENTIAL —

*Kind:* function

*Exception Safety:* noexcept

<span id="page-79-0"></span>**[SWS\_CORE\_06228]**{DRAFT} d

<span id="page-79-1"></span>**[SWS\_CORE\_06229]**{DRAFT} d

*Kind:* function

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

80 of 136

*Symbol:* ara::core::Future< void, E >::valid() *Scope:* class ara::core::Future< void, E > *Syntax:* bool valid () const noexcept;

*Header file:* #include "ara/core/future.h"

*Symbol:* ara::core::Future< void, E >::wait() *Scope:* class ara::core::Future< void, E > *Syntax:* void wait () const;

*Description:* Wait for a value or an error to be available.

Duration) *Scope:* class ara::core::Future< void, E >

*Header file:* #include "ara/core/future.h"

<span id="page-79-2"></span>**[SWS\_CORE\_06230]**{DRAFT} d

*Syntax:* template <typename Rep, typename Period>

&timeoutDuration) const; *Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Header file:* #include "ara/core/future.h"

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

future\_status wait\_for (std::chrono::duration< Rep, Period > const

value is available

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Symbol:* ara::core::Future< void, E >::wait\_for(std::chrono::duration< Rep, Period > const &timeout

*Return value:* future\_status status that indicates whether the timeout hit or if a

— AUTOSAR CONFIDENTIAL —

This function shall behave the same as the corresponding std::future function.

*Symbol:* ara::core::Future< void, E >::wait\_until(std::chrono::time\_point< Clock, Duration > const

*Return value:* future\_status status that indicates whether the time was reached

auto then (F &&func) -> Future< SEE\_BELOW >;

*Return value:* Future< SEE\_BELOW > a new Future instance for the result of the

This function shall behave the same as the corresponding std::future function.

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation). Let U be the return type of the continuation (i.e. a type equivalent to std::result\_

This is known as implicit Result unwrapping. Otherwise it is Future<U,E>.

*Return value:* bool true if the Future contains a value or an error, false

5

— AUTOSAR CONFIDENTIAL —

func may be called in the context of this call or in the context of Promise::set\_value() or

of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping. If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>.

otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

future\_status wait\_until (std::chrono::time\_point< Clock, Duration >

continuation

or if a value is available

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-80-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

81 of 136

**[SWS\_CORE\_06232]**{DRAFT} d

*Symbol:* ara::core::Future< void, E >::is\_ready() *Scope:* class ara::core::Future< void, E > *Syntax:* bool is\_ready () const;

*Kind:* function

&deadline) *Scope:* class ara::core::Future< void, E >

*Symbol:* ara::core::Future< void, E >::then(F &&func)

*Scope:* class ara::core::Future< void, E > *Syntax:* template <typename F>

*Header file:* #include "ara/core/future.h"

*Header file:* #include "ara/core/future.h"

<span id="page-80-0"></span>**[SWS\_CORE\_06231]**{DRAFT} d

*Kind:* function

*Syntax:* template <typename Clock, typename Duration>

const &deadline) const; *Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

4

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

*Header file:* #include "ara/core/future.h"

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

82 of 136

<span id="page-81-0"></span>**8.6.8 Promise data type**

*Kind:* class

<span id="page-81-1"></span>**[SWS\_CORE\_00340]**{DRAFT} d

*Symbol:* ara::core::Promise *Scope:* namespace ara::core

*Header file:* #include "ara/core/future.h"

*Symbol:* ara::core::Promise::Promise() *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Description:* Default constructor.

<span id="page-81-3"></span>**[SWS\_CORE\_00342]**{DRAFT} d

*Scope:* class ara::core::Promise

*Kind:* function

<span id="page-81-2"></span>**[SWS\_CORE\_00341]**{DRAFT} d

*Kind:* function

*Description:* ara::core specific variant of std::promise class

*Syntax:* ara::core::Promise< T, E >::Promise ();

*Symbol:* ara::core::Promise::Promise(Promise &&other)

*Parameters (in):* other the other instance

*Description:* Return whether the asynchronous operation has finished.

*Syntax:* template <typename T, typename E = ErrorCode> class Promise {...}; *Template param:* typename T the type of value

typename E = ErrorCode the type of error

This function shall behave the same as the corresponding std::promise function.

*Syntax:* ara::core::Promise< T, E >::Promise (Promise &&other) noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

4

*Syntax:* ara::core::Promise< T, E >::Promise (Promise const &)=delete;

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Syntax:* Promise& ara::core::Promise< T, E >::operator= (Promise &&other)

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

83 of 136

*Description:* Move constructor.

<span id="page-82-2"></span>**[SWS\_CORE\_00350]**{DRAFT} d

<span id="page-82-1"></span>**[SWS\_CORE\_00349]**{DRAFT} d

<span id="page-82-0"></span>**[SWS\_CORE\_00343]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move assignment.

<span id="page-82-3"></span>**[SWS\_CORE\_00351]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy constructor shall be disabled.

*Symbol:* ara::core::Promise::~Promise() *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Destructor for Promise objects.

*Syntax:* ara::core::Promise< T, E >::~Promise ();

*Symbol:* ara::core::Promise::operator=(Promise &&other)

*Return value:* Promise & \*this

*Parameters (in):* other the other instance

noexcept;

*Kind:* function

*Header file:* #include "ara/core/promise.h"

*Symbol:* ara::core::Promise::Promise(Promise const &)

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Scope:* class ara::core::Promise

<span id="page-83-2"></span>**[SWS\_CORE\_00352]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Symbol:* ara::core::Promise::get\_future() *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Return the associated Future.

<span id="page-83-0"></span>**[SWS\_CORE\_00344]**{DRAFT} d

<span id="page-83-1"></span>**[SWS\_CORE\_00345]**{DRAFT} d

*Scope:* class ara::core::Promise

*Kind:* function

*Kind:* function

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

84 of 136

*Header file:* #include "ara/core/promise.h"

*Symbol:* ara::core::Promise::operator=(Promise const &)

&)=delete;

*Description:* Copy assignment operator shall be disabled.

*Symbol:* ara::core::Promise::swap(Promise &other)

*Parameters (in):* other the other instance

*Syntax:* Future<T, E> ara::core::Promise< T, E >::get\_future ();

*Description:* Swap the contents of this instance with another one's.

*Return value:* Future< T, E > a Future

*Symbol:* ara::core::Promise::set\_value(T const &value)

*Syntax:* Promise& ara::core::Promise< T, E >::operator= (Promise const

*Syntax:* void ara::core::Promise< T, E >::swap (Promise &other) noexcept;

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

Document ID 903: AUTOSAR\_SWS\_CoreTypes

must only be called once as it is not allowed to have multiple Futures per Promise.

5

— AUTOSAR CONFIDENTIAL —

4

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

*Syntax:* void ara::core::Promise< T, E >::set\_value (T const &value);

*Syntax:* void ara::core::Promise< T, E >::set\_value (T &&value);

*Syntax:* void ara::core::Promise< T, E >::SetError (E &&error);

*Syntax:* void ara::core::Promise< T, E >::SetError (E const &error);

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

*Parameters (in):* error the error to store

*Parameters (in):* value the value to store

*Description:* Move a value into the shared state and make the state ready.

*Parameters (in):* value the value to store

*Description:* Copy a value into the shared state and make the state ready.

*Return value:* None

<span id="page-84-0"></span>**[SWS\_CORE\_00346]**{DRAFT} d

**[SWS\_CORE\_00353]**{DRAFT} d

<span id="page-84-2"></span>**[SWS\_CORE\_00354]**{DRAFT} d

*Scope:* class ara::core::Promise

*Kind:* function

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

85 of 136

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Return value:* None

<span id="page-84-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Header file:* #include "ara/core/promise.h"

*Symbol:* ara::core::Promise::set\_value(T &&value)

*Symbol:* ara::core::Promise::SetError(E &&error)

*Symbol:* ara::core::Promise::SetError(E const &error)

4

This section defines the interface of the ara::core::Promise<T,E> template spe-

This function shall behave the same as the corresponding std::promise function.

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

class Promise< void, E > final {...};

*Template param:* typename E the type of error

*Symbol:* ara::core::Promise< void, E >::Promise(Promise &&other)

*Syntax:* Promise (Promise &&other) noexcept;

*Description:* Specialization of class Promise for "void" values.

*Symbol:* ara::core::Promise< void, E >::Promise() *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E >

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Header file:* #include "ara/core/promise.h"

cialization where the type T is void.

*Symbol:* ara::core::Promise< void, E > *Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/promise.h"

<span id="page-85-1"></span>**[SWS\_CORE\_06340]**{DRAFT} d

<span id="page-85-2"></span>**[SWS\_CORE\_06341]**{DRAFT} d

*Syntax:* Promise ();

*Description:* Default constructor.

<span id="page-85-3"></span>**[SWS\_CORE\_06342]**{DRAFT} d

*Kind:* function

*Kind:* function

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

86 of 136

*Description:* Copy an error into the shared state and make the state ready.

<span id="page-85-0"></span>**8.6.8.1 Promise<void, E> template specialization**

4

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

This function shall behave the same as the corresponding std::promise function.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* other the other instance

*Symbol:* ara::core::Promise< void, E >::Promise(Promise const &)

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-86-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

87 of 136

*Description:* Move constructor.

<span id="page-86-2"></span>**[SWS\_CORE\_06350]**{DRAFT} d

<span id="page-86-1"></span>**[SWS\_CORE\_06349]**{DRAFT} d

*Syntax:* ~Promise ();

<span id="page-86-0"></span>**[SWS\_CORE\_06343]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move assignment.

*Header file:* #include "ara/core/promise.h" *Description:* Destructor for Promise objects.

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

*Return value:* Promise & \*this

*Kind:* function

*Kind:* function

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h" *Description:* Copy constructor shall be disabled.

*Syntax:* Promise (Promise const &)=delete;

*Symbol:* ara::core::Promise< void, E >::~Promise() *Scope:* class ara::core::Promise< void, E >

*Symbol:* ara::core::Promise< void, E >::operator=(Promise &&other)

*Syntax:* Promise& operator= (Promise &&other) noexcept; *Parameters (in):* other the other instance

**[SWS\_CORE\_06351]**{DRAFT} d

<span id="page-87-2"></span>**[SWS\_CORE\_06352]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

88 of 136

*Scope:* class ara::core::Promise< void, E >

*Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h"

<span id="page-87-0"></span>**[SWS\_CORE\_06344]**{DRAFT} d

<span id="page-87-1"></span>**[SWS\_CORE\_06345]**{DRAFT} d

*Kind:* function

*Kind:* function

*Description:* Copy assignment operator shall be disabled.

*Symbol:* ara::core::Promise< void, E >::swap(Promise &other)

*Description:* Swap the contents of this instance with another one's.

*Symbol:* ara::core::Promise< void, E >::get\_future() *Scope:* class ara::core::Promise< void, E > *Syntax:* Future<void, E> get\_future ();

*Symbol:* ara::core::Promise< void, E >::set\_value() *Scope:* class ara::core::Promise< void, E >

*Header file:* #include "ara/core/promise.h" *Description:* Return the associated Future.

*Return value:* Future< void, E > a Future

*Parameters (in):* other the other instance

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

Document ID 903: AUTOSAR\_SWS\_CoreTypes

must only be called once as it is not allowed to have multiple Futures per Promise.

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* void swap (Promise &other) noexcept;

*Header file:* #include "ara/core/promise.h"

*Symbol:* ara::core::Promise< void, E >::operator=(Promise const &)

*Syntax:* Promise& operator= (Promise const &)=delete;

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

4

*Syntax:* void set\_value ();

<span id="page-88-2"></span>**[SWS\_CORE\_06353]**{DRAFT} d

<span id="page-88-3"></span>**[SWS\_CORE\_06354]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-88-0"></span>**8.7 Array data type**

class Array { ... };

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

89 of 136

<span id="page-88-1"></span>which encapsulates fixed size arrays.

shall provide a class template Array:

template <typename T, std::size\_t N>

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Header file:* #include "ara/core/promise.h" *Description:* Make the shared state ready.

*Symbol:* ara::core::Promise< void, E >::SetError(E &&error)

*Parameters (in):* error the error to store

*Description:* Move an error into the shared state and make the state ready.

*Symbol:* ara::core::Promise< void, E >::SetError(E const &error)

*Parameters (in):* error the error to store

*Description:* Copy an error into the shared state and make the state ready.

This section describes the ara::core::Array type that represents a container

**[SWS\_CORE\_01201]**{DRAFT} **Array class template** dThe namespace ara::core

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Scope:* class ara::core::Promise< void, E > *Syntax:* void SetError (E &&error);

*Header file:* #include "ara/core/promise.h"

*Scope:* class ara::core::Promise< void, E > *Syntax:* void SetError (E const &error);

*Header file:* #include "ara/core/promise.h"

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <array> from [\[5\]](#page-5-8) section 23.3. All

**[SWS\_CORE\_01296]**{DRAFT} **swap overload for Array** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::Vector type that represents a container

<span id="page-89-2"></span>**[SWS\_CORE\_01301]**{DRAFT} **Vector class template** dThe namespace

All members of this class shall behave identical to those of std::vector from [\[5\]](#page-5-8) section 23.3.6, except that the default value for the Allocator template argument is

**[SWS\_CORE\_01390]**{DRAFT} **Global operator== for Vector** dThe namespace

<span id="page-89-4"></span>**[SWS\_CORE\_01391]**{DRAFT} **Global operator!= for Vector** dThe namespace

<span id="page-89-5"></span>**[SWS\_CORE\_01392]**{DRAFT} **Global operator< for Vector** dThe namespace

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Vector<T, Allocator> const& rhs);

Vector<T, Allocator> const& rhs);

ara::core shall provide a function template operator== for Vector:

ara::core shall provide a function template operator!= for Vector:

ara::core shall provide a function template operator< for Vector:

template <typename T, typename Allocator = /\* implementation-defined \*/>

<span id="page-89-1"></span>supporting symbols shall be contained within namespace ara::core.

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

Array. Its interface shall be equivalent to:

<span id="page-89-0"></span>**8.8 Vector data type**

which can change in size.

class Vector { ... };

<span id="page-89-3"></span>implementation-defined.

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

90 of 136

template <typename T, std::size\_t N>

void swap(Array<T, N>& lhs, Array<T, N>& rhs);

ara::core shall provide a class template Vector:

template <typename T, typename Allocator>

template <typename T, typename Allocator>

bool operator==(Vector<T, Allocator> const& lhs,

bool operator!=(Vector<T, Allocator> const& lhs,

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

Vector. Its interface shall be equivalent to:

<span id="page-90-5"></span>contains key-value pairs with unique keys.

shall provide a class template Map:

template <typename T, typename Allocator>

bool operator>(Vector<T, Allocator> const& lhs,

bool operator>=(Vector<T, Allocator> const& lhs,

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-90-0"></span>**8.9 Map data type**

typename K,

template <

91 of 136

bool operator<(Vector<T, Allocator> const& lhs,

bool operator<=(Vector<T, Allocator> const& lhs,

Vector<T, Allocator> const& rhs);

ara::core shall provide a function template operator<= for Vector:

ara::core shall provide a function template operator> for Vector:

ara::core shall provide a function template operator>= for Vector:

<span id="page-90-1"></span>**[SWS\_CORE\_01393]**{DRAFT} **Global operator<= for Vector** dThe namespace

<span id="page-90-2"></span>**[SWS\_CORE\_01394]**{DRAFT} **Global operator> for Vector** dThe namespace

<span id="page-90-3"></span>**[SWS\_CORE\_01395]**{DRAFT} **Global operator>= for Vector** dThe namespace

<span id="page-90-4"></span>**[SWS\_CORE\_01396]**{DRAFT} **swap overload for Vector** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::Map type that represents a container which

**[SWS\_CORE\_01400]**{DRAFT} **Map class template** dThe namespace ara::core

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Vector<T, Allocator> const& rhs);

void swap(Vector<T, Allocator>& lhs, Vector<T, Allocator>& rhs);

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

Vector<T, Allocator> const& rhs);

Vector<T, Allocator> const& rhs);

typename V,

class Map { ... };

interface shall be equivalent to:

typename Allocator

<span id="page-91-0"></span>**8.10 Optional data type**

plied source material is [\[6\]](#page-5-9).

template <typename T> class Optional { ... };

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

92 of 136

and runtime.

typename K, typename V, typename C,

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-91-2"></span>ara::core.

template <

>

>

typename C = std::less<K>,

typename Allocator = /\* implementation-defined \*/

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::map in header <map> from [\[5\]](#page-5-8) section 23.4.2, except that the default value for the Allocator template argument is implementation-defined. All supporting symbols shall be contained within namespace

**[SWS\_CORE\_01496]**{DRAFT} **swap overload for Map** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type Map. Its

void swap(Map<K, V, C, Allocator>& lhs, Map<K, V, C, Allocator>& rhs);

This section describes the class template ara::core::Optional that provides access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 item std::optional, the im-

The class template ara::core::Optional manages optional values, i.e. values that may or may not be present. The existence can be evaluated during both compile-time

**Note:** Mandatory record elements are declared directly with the corresponding Im-

<span id="page-91-1"></span>**[SWS\_CORE\_01033]**{DRAFT} **Optional class template** dThe namespace

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

plementationDataType without using ara::core::Optional.

ara::core shall provide a class template Optional:

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <optional> from [\[6\]](#page-5-9) section 23.6, with the exceptions as given below. All supporting symbols shall be contained within

<span id="page-92-1"></span>**[SWS\_CORE\_01030]**{DRAFT} **value member function overloads** dContrary to the description in [\[6\]](#page-5-9), no member functions with this name exist in

**[SWS\_CORE\_01031]**{DRAFT} **class bad\_optional\_access** dNo class named bad\_optional\_access is defined in the ara::core namespace.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-92-3"></span>**[SWS\_CORE\_01096]**{DRAFT} **swap overload for Optional** dThere shall be an overload of the swap function within the namespace ara::core for arguments of

This section describes the ara::core::Variant type that represents a type-safe

**[SWS\_CORE\_01601]**{DRAFT} **Variant class template** dThe namespace

All members and supporting constructs (such as global relational operators) of this class shall behave identical to those of header <variant> from [\[6\]](#page-5-9) section 23.7. All

<span id="page-92-5"></span>**[SWS\_CORE\_01696]**{DRAFT} **swap overload for Variant** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

supporting symbols shall be contained within namespace ara::core.

void swap(Variant<Ts...>& lhs, Variant<Ts...>& rhs);

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

namespace ara::core.

template <typename T>

<span id="page-92-0"></span>**8.11 Variant data type**

template <typename... Ts> class Variant { ... };

template <typename... Ts>

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-92-4"></span>union.

93 of 136

<span id="page-92-2"></span>ara::core::Optional.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

type Optional. Its interface shall be equivalent to:

void swap(Optional<T>& lhs, Optional<T>& rhs);

ara::core shall provide a class template Variant:

Variant. Its interface shall be equivalent to:

This section describes the ara::core::StringView type that constitutes a readonly view over a contiguous sequence of characters, the storage of which is owned by

**[SWS\_CORE\_02001]**{DRAFT} **StringView class** dThe namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <string\_view> from [\[6\]](#page-5-9) section 24.4, except that non-const member functions are never declared with constexpr. (Note: This makes them compatible to C++11's semantics of constexpr member functions,

This section describes the ara::core::String type and its complement

These types are closely modeled on std::string and std::basic\_string respectively from [\[5,](#page-5-8) the C++11 standard], with a number of additions coming from [\[6,](#page-5-9)

**[SWS\_CORE\_03000]**{DRAFT} **BasicString type** dThe namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::basic\_string in header <string> from [\[5,](#page-5-8) the C++11 standard] section 21.3, except that the default value for the Allocator template argument is implementation-defined. The character type is fixed to char, and the traits type is fixed to std::char\_traits<char>. All supporting

<span id="page-93-4"></span>**[SWS\_CORE\_03001]**{DRAFT} **String type** dThe namespace ara::core shall pro-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

ara::core::BasicString which both represent sequences of characters.

template <typename Allocator = /\* implementation-defined \*/>

symbols shall be contained within namespace ara::core.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

All supporting symbols shall be contained within namespace ara::core.

<span id="page-93-0"></span>**8.12 StringView data type**

shall provide a class StringView:

which are always implicitly const.)

shall provide a template type BasicString:

<span id="page-93-1"></span>**8.13 String data types**

class BasicString { ... };

vide a type alias String:

<span id="page-93-5"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

94 of 136

using String = BasicString<>;

<span id="page-93-3"></span>the C++17 standard].

class StringView { ... };

<span id="page-93-2"></span>another object.

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

**[SWS\_CORE\_03301]**{DRAFT} **Implicit conversion to StringView** dAn operator shall be defined for BasicString that provides implicit conversion to StringView:

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-94-0"></span>**[SWS\_CORE\_03302]**{DRAFT} **Constructor from StringView** dA constructor shall

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-94-1"></span>**[SWS\_CORE\_03303]**{DRAFT} **Constructor from implicit StringView** dA constructor shall be defined for BasicString that accepts any type that is implicitly con-

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-94-2"></span>**[SWS\_CORE\_03304]**{DRAFT} **operator= from StringView** dAn operator= member function shall be defined for BasicString that accepts a StringView argument by

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-94-3"></span>**[SWS\_CORE\_03305]**{DRAFT} **Assignment from StringView** dA member function

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-94-4"></span>**[SWS\_CORE\_03306]**{DRAFT} **Assignment from implicit StringView** dA member function shall be defined for BasicString that allows assignment from any type that

BasicString& assign(T const& t, size\_type pos, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

shall be defined for BasicString that allows assignment from StringView:

be defined for BasicString that accepts a StringView argument by value:

operator StringView() const noexcept;

explicit BasicString(StringView sv);

vertible to StringView:

template <typename T>

value:

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

BasicString& operator=(StringView sv);

BasicString& assign(StringView sv);

is implicitly convertible to StringView:

template <typename T>

95 of 136

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-94-5"></span>tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

BasicString(T const& t, size\_type pos, size\_type n);

**[SWS\_CORE\_03307]**{DRAFT} **operator+ from StringView** dAn operator+= member function shall be defined for BasicString that accepts a StringView argument

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-95-0"></span>**[SWS\_CORE\_03308]**{DRAFT} **Concatenation of StringView** dA member function

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-95-1"></span>**[SWS\_CORE\_03309]**{DRAFT} **Concatenation of implicit StringView** dA member function shall be defined for BasicString that allows concatenation of any type that

BasicString& append(T const& t, size\_type pos, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-95-2"></span>**[SWS\_CORE\_03310]**{DRAFT} **Insertion of StringView** dA member function shall

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-95-3"></span>**[SWS\_CORE\_03311]**{DRAFT} **Insertion of implicit StringView** dA member function shall be defined for BasicString that allows insertion of any type that is implicitly

size\_type pos2, size\_type n = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-95-4"></span>**[SWS\_CORE\_03312]**{DRAFT} **Replacement with StringView** dA member function shall be defined for BasicString that allows replacement of a subsequence of \*this

This function shall behave the same as the corresponding std::basic\_string func-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

BasicString& replace(size\_type pos1, size\_type n1, StringView sv);

be defined for BasicString that allows insertion of a StringView:

BasicString& insert(size\_type pos, StringView sv);

BasicString& insert(size\_type pos1, T const& t,

shall be defined for BasicString that allows concatenation of a StringView:

by value:

BasicString& operator+=(StringView sv);

BasicString& append(StringView sv);

is implicitly convertible to StringView:

template <typename T>

convertible to StringView:

with the contents of a StringView:

template <typename T>

96 of 136

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-95-5"></span>tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

**[SWS\_CORE\_03313]**{DRAFT} **Replacement with implicit StringView** dA member function shall be defined for BasicString that allows replacement of a subsequence of \*this with the contents of any type that is implicitly convertible to StringView:

size\_type pos2, size\_type n2 = npos);

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-96-0"></span>**[SWS\_CORE\_03314]**{DRAFT} **Replacement of iterator range with StringView** dA member function shall be defined for BasicString that allows replacement of an

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-96-1"></span>**[SWS\_CORE\_03315]**{DRAFT} **Forward-find a StringView** dA member function shall be defined for BasicString that allows forward-searching for the contents of

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-96-2"></span>**[SWS\_CORE\_03316]**{DRAFT} **Reverse-find a StringView** dA member function shall be defined for BasicString that allows reverse-searching for the contents of

size\_type rfind(StringView sv, size\_type pos = npos) const noexcept;

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-96-3"></span>**[SWS\_CORE\_03317]**{DRAFT} **Forward-find of character set within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-96-4"></span>**[SWS\_CORE\_03318]**{DRAFT} **Reverse-find of character set within a StringView** dA member function shall be defined for BasicString that allows reverse-searching

— AUTOSAR CONFIDENTIAL —

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

Document ID 903: AUTOSAR\_SWS\_CoreTypes

size\_type find(StringView sv, size\_type pos = 0) const noexcept;

BasicString& replace(const\_iterator i1, const\_iterator i2, StringView sv);

BasicString& replace(size\_type pos1, size\_type n1, T const& t,

iterator-bounded subsequence of \*this with the contents of a StringView:

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

size\_type find\_first\_of(StringView sv,

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

for any of the characters within a StringView:

size\_type find\_last\_of(StringView sv,

forward-searching for any of the characters within a StringView:

template <typename T>

a StringView:

a StringView:

97 of 136

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-97-1"></span>**[SWS\_CORE\_03319]**{DRAFT} **Forward-find of character set not within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

**[SWS\_CORE\_03320]**{DRAFT} **Reverse-find of character set not within a StringView** dA member function shall be defined for BasicString that allows

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-97-3"></span>**[SWS\_CORE\_03321]**{DRAFT} **Comparison with a StringView** dA member function shall be defined for BasicString that allows comparison with the contents of a

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-97-4"></span>**[SWS\_CORE\_03322]**{DRAFT} **Comparison of subsequence with a StringView** dA member function shall be defined for BasicString that allows comparison of a

This function shall behave the same as the corresponding std::basic\_string func-

<span id="page-97-5"></span>**[SWS\_CORE\_03323]**{DRAFT} **Comparison of subsequence with a subsequence of a StringView** dA member function shall be defined for BasicString that allows comparison of a subsequence of \*this with the contents of a subsequence of any type

size\_type pos2, size\_type n2 = npos) const;

This function shall behave the same as the corresponding std::basic\_string func-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

int compare(size\_type pos1, size\_type n1, StringView sv) const;

forward-searching for any of the characters not contained in a StringView:

reverse-searching for any of the characters not contained in a StringView:

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

size\_type find\_first\_not\_of(StringView sv,

<span id="page-97-2"></span>tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

size\_type find\_last\_not\_of(StringView sv,

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

int compare(StringView sv) const noexcept;

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-97-0"></span>tion from [\[6,](#page-5-9) the C++17 standard].c*[\(RS\\_AP\\_00130\)](#page-7-2)*

that is implicitly convertible to StringView:

template <typename T>

98 of 136

subsequence of \*this with the contents of a StringView:

int compare(size\_type pos1, size\_type n1, T const& t,

StringView:

**[SWS\_CORE\_03296]**{DRAFT} **swap overload for BasicString** dThere shall be an overload of the swap function within the namespace ara::core for arguments of type

void swap(BasicString<Allocator>& lhs, BasicString<Allocator>& rhs);

This section describes the ara::core::Span type that constitutes a view over a contiguous sequence of objects, the storage of which is owned by another object.

This specification is based on the draft standard of std::span from [\[7\]](#page-5-10) section 22.7,

• These class members have been omitted: front(), back(), const\_pointer,

• All references to std::array have been replaced with ara::core::Array; support for std::array still exists with the generic Container-based functions,

• constexpr has been omitted from the assignment operator, because it would

• All symbols from section 22.7.3.7 (span.objectrep) have been omitted.

• All symbols from section 22.7.3.8 (span.tuple) have been omitted.

• These "friend" functions have been omitted: begin() and end().

• An additional type alias Span::size\_type has been added.

• A number of global MakeSpan function overloads have been added.

*Syntax:* constexpr std::size\_t ara::core::dynamic\_extent= std::numeric\_

The constant is always set to std::numeric\_limits<std::size\_t>::max().

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

limits<std::size\_t>::max();

*Description:* A constant for creating Spans with dynamic sizes.

with only a minuscule performance penalty.

make the operator implicitly const in C++11.

This function shall exchange the state of lhs with that of rhs.c*[\(RS\\_AP\\_00130\)](#page-7-2)*

BasicString. Its interface shall be equivalent to:

template <typename Allocator>

but has been adapted in several ways:

const\_reference.

<span id="page-98-2"></span>**[SWS\_CORE\_01901]**{DRAFT} d

*Symbol:* ara::core::dynamic\_extent *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Kind:* variable

*Type:* std::size\_t

<span id="page-98-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

99 of 136

<span id="page-98-0"></span>**8.14 Span data type**

**[SWS\_CORE\_01900]**{DRAFT} d

*Symbol:* ara::core::Span *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::element\_type

<span id="page-99-0"></span>**[SWS\_CORE\_01911]**{DRAFT} d

*Scope:* class ara::core::Span

<span id="page-99-1"></span>**[SWS\_CORE\_01912]**{DRAFT} d

*Kind:* type alias

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::value\_type *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::index\_type *Scope:* class ara::core::Span

<span id="page-99-2"></span>**[SWS\_CORE\_01913]**{DRAFT} d

*Kind:* type alias

*Derived from:* std::size\_t

*Description:* Alias for the type of elements in this Span.

*Derived from:* typename std::remove\_cv<element\_type>::type

*Description:* Alias for the type of values in this Span.

cv<element\_type>::type;

*Kind:* type alias

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

100 of 136

*Syntax:* template <typename T, std::size\_t Extent = dynamic\_extent>

std::size\_t Extent = dynamic\_extent the extent to use for this Span

*Template param:* typename T the type of elements in the Span

*Syntax:* using ara::core::Span< T, Extent >::element\_type = T;

*Syntax:* using ara::core::Span< T, Extent >::value\_type = typename std::remove\_

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

class Span {...};

*Description:* A view over a contiguous sequence of objects.

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

4

*Syntax:* using ara::core::Span< T, Extent >::difference\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Span.

*Syntax:* using ara::core::Span< T, Extent >::size\_type = index\_type;

*Syntax:* using ara::core::Span< T, Extent >::pointer = element\_type\*;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Alias for the type of parameters that indicate a size or a number of values.

*Notes:* This is an AUTOSAR addition that is not contained in std::span.

*Syntax:* using ara::core::Span< T, Extent >::index\_type = std::size\_t;

*Description:* Alias for the type of parameters that indicate an index into the Span.

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::difference\_type

<span id="page-100-0"></span>**[SWS\_CORE\_01914]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::size\_type *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* type alias

*Derived from:* std::ptrdiff\_t

<span id="page-100-3"></span>**[SWS\_CORE\_01921]**{DRAFT} d

*Kind:* type alias

*Derived from:* index\_type

<span id="page-100-1"></span>**[SWS\_CORE\_01915]**{DRAFT} d

*Symbol:* ara::core::Span::pointer *Scope:* class ara::core::Span *Derived from:* element\_type\*

*Header file:* #include "ara/core/span.h"

<span id="page-100-2"></span>**[SWS\_CORE\_01916]**{DRAFT} d

*Description:* Alias type for a pointer to an element.

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

101 of 136

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

102 of 136

*Symbol:* ara::core::Span::reference *Scope:* class ara::core::Span *Derived from:* element\_type&

*Header file:* #include "ara/core/span.h"

<span id="page-101-0"></span>**[SWS\_CORE\_01917]**{DRAFT} d

*Symbol:* ara::core::Span::iterator *Scope:* class ara::core::Span *Derived from:* implementation\_defined

*Header file:* #include "ara/core/span.h"

<span id="page-101-1"></span>**[SWS\_CORE\_01918]**{DRAFT} d

*Scope:* class ara::core::Span *Derived from:* implementation\_defined

*Header file:* #include "ara/core/span.h"

<span id="page-101-2"></span>**[SWS\_CORE\_01919]**{DRAFT} d

*Scope:* class ara::core::Span

*Symbol:* ara::core::Span::reverse\_iterator

*Kind:* type alias

*Symbol:* ara::core::Span::const\_iterator

defined;

*Description:* The type of a const\_iterator to elements.

ConstexprIterator.

*Kind:* type alias

*Description:* The type of an iterator to elements.

ConstexprIterator.

*Kind:* type alias

*Description:* Alias type for a reference to an element.

*Syntax:* using ara::core::Span< T, Extent >::reference = element\_type&;

*Syntax:* using ara::core::Span< T, Extent >::iterator = implementation\_defined;

*Syntax:* using ara::core::Span< T, Extent >::const\_iterator = implementation\_

5

— AUTOSAR CONFIDENTIAL —

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

Document ID 903: AUTOSAR\_SWS\_CoreTypes

4

*Syntax:* using ara::core::Span< T, Extent >::reverse\_iterator = std::reverse\_

*Syntax:* using ara::core::Span< T, Extent >::const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

*Syntax:* constexpr index\_type ara::core::Span< T, Extent >::extent= Extent;

*Syntax:* constexpr ara::core::Span< T, Extent >::Span () noexcept;

This constructor shall not participate in overload resolution unless Extent <= 0 is true.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Derived from:* std::reverse\_iterator<iterator>

*Header file:* #include "ara/core/span.h"

<span id="page-102-0"></span>**[SWS\_CORE\_01920]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-102-1"></span>**[SWS\_CORE\_01931]**{DRAFT} d

*Symbol:* ara::core::Span::extent *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* variable

*Type:* index\_type

<span id="page-102-2"></span>**[SWS\_CORE\_01941]**{DRAFT} d

*Symbol:* ara::core::Span::Span() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Default constructor.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-102-3"></span>**[SWS\_CORE\_01942]**{DRAFT} d

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

103 of 136

iterator<iterator>;

*Description:* The type of a reverse\_iterator to elements.

*Symbol:* ara::core::Span::const\_reverse\_iterator

*Derived from:* std::reverse\_iterator<const\_iterator>

*Description:* The type of a const\_reverse\_iterator to elements.

*Description:* A constant reflecting the configured Extent of this Span.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-103-0"></span>**[SWS\_CORE\_01943]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-103-1"></span>**[SWS\_CORE\_01944]**{DRAFT} d

*Scope:* class ara::core::Span

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-103-2"></span>**[SWS\_CORE\_01945]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

104 of 136

*Kind:* function

*Symbol:* ara::core::Span::Span(pointer ptr, index\_type count)

*Parameters (in):* ptr the pointer

*Description:* Construct a new Span from the given pointer and size.

shall be equal to Extent.

*Symbol:* ara::core::Span::Span(pointer firstElem, pointer lastElem)

pointer lastElem);

shall be equal to Extent.

*Symbol:* ara::core::Span::Span(element\_type(&arr)[N])

noexcept;

*Template param:* N the size of the raw array

*Parameters (in):* arr the raw array

*Description:* Construct a new Span from the given raw array.

convertible to T(\*)[].

*Parameters (in):* firstElem pointer to the first element

*Description:* Construct a new Span from the open range between [firstElem, lastElem).

count);

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (pointer ptr, index\_type

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (pointer firstElem,

lastElem pointer to past the last element

[first, last) shall be a valid range. If @ extent is not equal to dynamic\_extent, then (last - first)

constexpr ara::core::Span< T, Extent >::Span (element\_type(&arr)[N])

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, and std::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

count the number of elements to take from ptr

[ptr, ptr + count) shall be a valid range. If Extent is not equal to dynamic\_extent, then count

constexpr ara::core::Span< T, Extent >::Span (Array< value\_type, N >

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, and std::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

constexpr ara::core::Span< T, Extent >::Span (Array< value\_type, N >

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, and std::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

constexpr ara::core::Span< T, Extent >::Span (Container &cont);

Document ID 903: AUTOSAR\_SWS\_CoreTypes

5

— AUTOSAR CONFIDENTIAL —

*Kind:* function

*Exception Safety:* noexcept

<span id="page-104-0"></span>**[SWS\_CORE\_01946]**{DRAFT} d

*Scope:* class ara::core::Span

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-104-1"></span>**[SWS\_CORE\_01947]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

105 of 136

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

*Scope:* class ara::core::Span

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::Span(Array< value\_type, N > &arr)

&arr) noexcept;

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given Array.

convertible to T(\*)[].

*Symbol:* ara::core::Span::Span(Array< value\_type, N > const &arr)

const &arr) noexcept; *Template param:* N the size of the Array

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given const Array.

convertible to T(\*)[].

*Symbol:* ara::core::Span::Span(Container &cont)

*Syntax:* template <typename Container>

*Template param:* Container the type of container *Parameters (in):* cont the container

*Template param:* N the size of the Array

4

specialization of Span, Container is not a specialization of Array, std::is\_

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a

array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible

constexpr ara::core::Span< T, Extent >::Span (Container const &cont);

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a

array<Container>::value is false, ara::core::data(cont) and ara::core::size(cont) are both well-formed, and std::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible

specialization of Span, Container is not a specialization of Array, std::is\_

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (Span const &other)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Construct a new Span from the given container.

to T(\*)[].

*Symbol:* ara::core::Span::Span(Container const &cont)

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Construct a new Span from the given const container.

*Syntax:* template <typename Container>

to T(\*)[].

*Symbol:* ara::core::Span::Span(Span const &other)

noexcept=default; *Parameters (in):* other the other instance

*Description:* Copy construct a new Span from another instance.

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

106 of 136

<span id="page-105-1"></span>**[SWS\_CORE\_01949]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-105-2"></span>**[SWS\_CORE\_01950]**{DRAFT} d

<span id="page-105-0"></span>**[SWS\_CORE\_01948]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

constexpr ara::core::Span< T, Extent >::Span (Span< U, N > const &s)

This ctor allows construction of a cv-qualified Span from a normal Span, and also of a

*Template param:* U the type of elements within the other Span

dynamic\_extent-Span<> from a static extent-one.

*Syntax:* ara::core::Span< T, Extent >::~Span () noexcept=default;

*Syntax:* Span& ara::core::Span< T, Extent >::operator= (Span const &other)

*Notes:* This operator is not constexpr because that would make it implicitly const in C++11.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* s the other Span instance

N the Extent of the other Span

*Kind:* function

*Exception Safety:* noexcept

<span id="page-106-0"></span>**[SWS\_CORE\_01951]**{DRAFT} d

*Symbol:* ara::core::Span::~Span() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::operator=(Span const &other)

*Return value:* Span & \*this

noexcept=default; *Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-106-1"></span>**[SWS\_CORE\_01952]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Copy assignment operator.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-106-2"></span>**[SWS\_CORE\_01961]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

107 of 136

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Converting constructor.

*Symbol:* ara::core::Span::Span(Span< U, N > const &s)

*Syntax:* template <typename U, std::size\_t N>

noexcept;

constexpr Span<element\_type, Count> ara::core::Span< T, Extent

the subspan

constexpr Span<element\_type, Count> ara::core::Span< T, Extent >::last

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-107-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

108 of 136

*Symbol:* ara::core::Span::first() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-107-0"></span>**[SWS\_CORE\_01962]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

**[SWS\_CORE\_01963]**{DRAFT} d

*Symbol:* ara::core::Span::last() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-107-2"></span>**[SWS\_CORE\_01964]**{DRAFT} d

*Kind:* function

*Kind:* function

*Syntax:* template <std::size\_t Count>

*Symbol:* ara::core::Span::first(index\_type count)

*Return value:* Span< element\_type, dynamic\_extent >

*Syntax:* template <std::size\_t Count>

() const;

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the last elements of this Span.

>::first () const;

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the first elements of this Span.

*Description:* Return a subspan containing only the first elements of this Span.

*Template param:* Count the number of elements to take over

— AUTOSAR CONFIDENTIAL —

*Template param:* Count the number of elements to take over

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T, Extent >::first (index\_type count) const; *Parameters (in):* count the number of elements to take over

the subspan

constexpr auto ara::core::Span< T, Extent >::subspan () const -> Span<

Count != dynamic\_extent ? Count : (Extent != dynamic\_extent ? Extent - Offset : dynamic\_

Extent >::subspan (index\_type offset, index\_type count=dynamic\_extent)

the subspan

Document ID 903: AUTOSAR\_SWS\_CoreTypes

count the number of elements to take over

— AUTOSAR CONFIDENTIAL —

Count the number of elements to take over

*Kind:* function

<span id="page-108-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

109 of 136

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::subspan() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-108-1"></span>**[SWS\_CORE\_01966]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function

extent)

const;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-108-2"></span>**[SWS\_CORE\_01967]**{DRAFT} d

**[SWS\_CORE\_01965]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::Span::last(index\_type count)

*Return value:* Span< element\_type, dynamic\_extent >

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T, Extent >::last (index\_type count) const; *Parameters (in):* count the number of elements to take over

*Syntax:* template <std::size\_t Offset, std::size\_t Count = dynamic\_extent>

The second template argument of the returned Span type is:

*Template param:* Offset offset into this Span from which to start

*Symbol:* ara::core::Span::subspan(index\_type offset, index\_type count=dynamic\_extent)

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T,

*Parameters (in):* offset offset into this Span from which to start

*Description:* Return a subspan containing only the last elements of this Span.

element\_type, SEE\_BELOW >;

*Return value:* Span< element\_type, SEE\_BELOW > the subspan

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01968]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01969]**{DRAFT} d

*Symbol:* ara::core::Span::empty() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Description:* Return whether this Span is empty.

*Symbol:* ara::core::Span::operator[](index\_type idx)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-109-2"></span>**[SWS\_CORE\_01970]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function

<span id="page-109-0"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-109-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

110 of 136

*Symbol:* ara::core::Span::size() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Return the size of this Span.

*Symbol:* ara::core::Span::size\_bytes() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

*Description:* Return the size of this Span in bytes.

noexcept;

*Syntax:* constexpr index\_type ara::core::Span< T, Extent >::size () const

*Return value:* index\_type the number of elements contained in this Span

*Syntax:* constexpr index\_type ara::core::Span< T, Extent >::size\_bytes () const

*Syntax:* constexpr bool ara::core::Span< T, Extent >::empty () const noexcept; *Return value:* bool true if this Span contains 0 elements, false otherwise

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* index\_type the number of bytes covered by this Span

4 *Syntax:* constexpr reference ara::core::Span< T, Extent >::operator[] (index\_

type idx) const;

*Description:* Return a reference to the n-th element of this Span.

*Header file:* #include "ara/core/span.h"

<span id="page-110-0"></span>**[SWS\_CORE\_01971]**{DRAFT} d

*Symbol:* ara::core::Span::data() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

noexcept;

noexcept;

*Return value:* iterator the iterator

*Description:* Return an iterator pointing to the first element of this Span.

*Return value:* pointer the pointer

*Kind:* function

*Exception Safety:* noexcept

<span id="page-110-1"></span>**[SWS\_CORE\_01972]**{DRAFT} d

*Symbol:* ara::core::Span::begin() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-110-2"></span>**[SWS\_CORE\_01973]**{DRAFT} d

*Symbol:* ara::core::Span::end() *Scope:* class ara::core::Span

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

111 of 136

*Return value:* reference the reference

*Parameters (in):* idx the index into this Span

*Syntax:* constexpr pointer ara::core::Span< T, Extent >::data () const

*Syntax:* constexpr iterator ara::core::Span< T, Extent >::begin () const

*Syntax:* constexpr iterator ara::core::Span< T, Extent >::end () const

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Return a pointer to the start of the memory block covered by this Span.

4

*Syntax:* constexpr const\_iterator ara::core::Span< T, Extent >::cbegin () const

*Syntax:* constexpr const\_iterator ara::core::Span< T, Extent >::cend () const

*Syntax:* constexpr reverse\_iterator ara::core::Span< T, Extent >::rbegin ()

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* iterator the iterator

*Description:* Return an iterator pointing past the last element of this Span.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Span.

*Exception Safety:* noexcept

<span id="page-111-0"></span>**[SWS\_CORE\_01974]**{DRAFT} d

*Symbol:* ara::core::Span::cbegin() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

noexcept;

const noexcept;

*Return value:* reverse\_iterator the reverse\_iterator

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Span.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-111-1"></span>**[SWS\_CORE\_01975]**{DRAFT} d

*Symbol:* ara::core::Span::cend() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01976]**{DRAFT} d

*Symbol:* ara::core::Span::rbegin() *Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-111-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

112 of 136

*Header file:* #include "ara/core/span.h"

4

*Syntax:* constexpr reverse\_iterator ara::core::Span< T, Extent >::rend () const

*Syntax:* constexpr const\_reverse\_iterator ara::core::Span< T, Extent >::crbegin

*Syntax:* constexpr const\_reverse\_iterator ara::core::Span< T, Extent >::crend

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Return a reverse\_iterator pointing to the last element of this Span.

*Return value:* reverse\_iterator the reverse\_iterator

() const noexcept;

() const noexcept; *Return value:* const\_reverse\_iterator the reverse\_iterator

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Span.

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Span.

*Description:* Return a reverse\_iterator pointing past the first element of this Span.

*Header file:* #include "ara/core/span.h"

<span id="page-112-0"></span>**[SWS\_CORE\_01977]**{DRAFT} d

*Symbol:* ara::core::Span::rend() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

*Kind:* function

*Exception Safety:* noexcept

<span id="page-112-1"></span>**[SWS\_CORE\_01978]**{DRAFT} d

*Symbol:* ara::core::Span::crbegin() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-112-2"></span>**[SWS\_CORE\_01979]**{DRAFT} d

*Symbol:* ara::core::Span::crend() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-112-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

113 of 136

constexpr Span<T> MakeSpan (T \*ptr, typename Span< T >::index\_type

count the number of elements to take from ptr

constexpr Span<T> MakeSpan (T \*firstElem, T \*lastElem);

lastElem pointer to past the last element

constexpr Span<T, N> MakeSpan (T(&arr)[N]) noexcept;

N the size of the raw array

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**[SWS\_CORE\_01990]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

<span id="page-113-0"></span>**[SWS\_CORE\_01991]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::MakeSpan(T(&arr)[N])

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of elements

*Parameters (in):* arr the raw array *Return value:* Span< T, N > the new Span

**[SWS\_CORE\_01992]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

114 of 136

*Kind:* function

count);

*Symbol:* ara::core::MakeSpan(T \*ptr, typename Span< T >::index\_type count)

*Template param:* T the type of elements

*Parameters (in):* ptr the pointer

*Return value:* Span< T > the new Span

*Description:* Create a new Span from the given pointer and size.

*Symbol:* ara::core::MakeSpan(T \*firstElem, T \*lastElem)

*Template param:* T the type of elements *Parameters (in):* firstElem pointer to the first element

*Description:* Create a new Span from the open range between [firstElem, lastElem).

*Return value:* Span< T > the new Span

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-113-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

4

constexpr Span<typename Container::value\_type> MakeSpan (Container

constexpr Span<typename Container::value\_type const> MakeSpan

This section defines the ara::core::InstanceSpecifier type that describes the

— AUTOSAR CONFIDENTIAL —

the new Span

Document ID 903: AUTOSAR\_SWS\_CoreTypes

the new Span

*Description:* Create a new Span from the given raw array.

*Symbol:* ara::core::MakeSpan(Container &cont)

*Syntax:* template <typename Container>

&cont);

*Return value:* Span< typename Container::value\_ type >

*Description:* Create a new Span from the given container.

*Symbol:* ara::core::MakeSpan(Container const &cont)

(Container const &cont); *Template param:* Container the type of container *Parameters (in):* cont the container

*Syntax:* template <typename Container>

*Return value:* Span< typename Container::value\_ type const >

<span id="page-114-0"></span>**8.15 InstanceSpecifier data type**

*Description:* Create a new Span from the given const container.

*Header file:* #include "ara/core/span.h"

*Header file:* #include "ara/core/span.h"

**[SWS\_CORE\_01994]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Template param:* Container the type of container *Parameters (in):* cont the container

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-114-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-114-3"></span>path to a meta model element.

**[SWS\_CORE\_08001]** d

115 of 136

<span id="page-114-1"></span>**[SWS\_CORE\_01993]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

where path separator is '/'. Lifetime of underlying string has to exceed the lifetime of the constructed

Document ID 903: AUTOSAR\_SWS\_CoreTypes

meta-model identifier/short name path.

InstanceSpecifier.

*Kind:* class

<span id="page-115-2"></span>**[SWS\_CORE\_08021]** d

c*[\(RS\\_Main\\_00320\)](#page-14-3)*

<span id="page-115-0"></span>**[SWS\_CORE\_08029]** d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-115-1"></span>**[SWS\_CORE\_08032]** d

116 of 136

*Kind:* function

c*[\(RS\\_AP\\_00134,](#page-14-4) [RS\\_Main\\_00320\)](#page-14-3)*

*Kind:* function

*Symbol:* ara::core::InstanceSpecifier *Scope:* namespace ara::core

c*[\(RS\\_AP\\_00140,](#page-14-2) [RS\\_Main\\_00320\)](#page-14-3)*

*Syntax:* class InstanceSpecifier final {...};

shortname-path wrapper.

*Description:* class representing an AUTOSAR Instance Specifier, which is basically an AUTOSAR

*Symbol:* ara::core::InstanceSpecifier::InstanceSpecifier(StringView metaModelIdentifier)

*Syntax:* explicit InstanceSpecifier (StringView metaModelIdentifier);

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

*Exceptions:* CoreException in case the given metaModelIdentifier is not a valid

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* throwing ctor from meta-model string

*Symbol:* ara::core::InstanceSpecifier::~InstanceSpecifier()

*Symbol:* ara::core::InstanceSpecifier::Create(StringView metaModelIdentifier)

*Syntax:* static Result<InstanceSpecifier> Create (StringView metaModel

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* ~InstanceSpecifier () noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Scope:* class ara::core::InstanceSpecifier

Identifier);

InstanceSpecifier, or an ErrorCode

CoreErrc::kInvalidMetaModelPath if the metaModelIdentifier is not a valid path to a model element

missing or contains invalid characters

exactly the same model element, false else.

exactly the same model element as other, false else.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

if any of the path elements of metaModelIdentifier is

4

*Return value:* Result< InstanceSpecifier > a Result, containing either a syntactically valid

*Parameters (in):* metaModelIdentifier stringified form of InstanceSpecifier

*Symbol:* ara::core::InstanceSpecifier::operator==(InstanceSpecifier const &other)

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Symbol:* ara::core::InstanceSpecifier::operator==(StringView other)

*Syntax:* bool operator== (StringView other) const noexcept;

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is denoting

— AUTOSAR CONFIDENTIAL —

*Syntax:* bool operator== (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case both InstanceSpecifiers are denoting

CoreErrc::kInvalidMetaModel

Shortname

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* Create a new instance of this class.

c*[\(RS\\_Main\\_00150,](#page-14-5) [RS\\_AP\\_00137,](#page-14-6) [RS\\_AP\\_00136\)](#page-14-7)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Errors:*

<span id="page-116-0"></span>**[SWS\_CORE\_08042]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-116-1"></span>c*[\(RS\\_Main\\_00320\)](#page-14-3)*

**[SWS\_CORE\_08043]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-14-3)*

117 of 136

<span id="page-116-2"></span>**[SWS\_CORE\_08044]** d

exactly the same model element, true else.

exactly the same model element as other, true else.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-14-3)*

<span id="page-117-1"></span>**[SWS\_CORE\_08045]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-14-3)*

<span id="page-117-2"></span>**[SWS\_CORE\_08046]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-117-0"></span>c*[\(RS\\_Main\\_00320\)](#page-14-3)*

118 of 136

**[SWS\_CORE\_08041]** d

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

collecting identifiers in maps).

*Symbol:* ara::core::InstanceSpecifier::operator!=(InstanceSpecifier const &other)

*Description:* uneq operator to compare with other InstanceSpecifier instance.

*Symbol:* ara::core::InstanceSpecifier::operator!=(StringView other)

*Syntax:* bool operator!= (StringView other) const noexcept;

*Description:* uneq operator to compare with other InstanceSpecifier string representation.

*Symbol:* ara::core::InstanceSpecifier::operator<(InstanceSpecifier const &other)

*Syntax:* bool operator< (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is lexically lower

*Description:* lower than operator to compare with other InstanceSpecifier for ordering purposes (f.i. when

— AUTOSAR CONFIDENTIAL —

than other, false else.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool false in case this InstanceSpecifiers is denoting

*Syntax:* bool operator!= (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool false in case both InstanceSpecifiers are denoting

the constructor.

underlying string is only guaranteed for the lifetime of the underlying string of the StringView passed to

*Kind:* function

*Exception Safety:* noexcept

<span id="page-118-0"></span>**8.16 Generic helpers**

<span id="page-118-1"></span>**8.16.1 ara::core::Byte**

**[SWS\_CORE\_04200]** d

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

operation taking place.

119 of 136

*Kind:* type alias *Symbol:* ara::core::Byte *Scope:* namespace ara::core

c*[\(RS\\_Main\\_00320\)](#page-14-3)*

*Symbol:* ara::core::InstanceSpecifier::ToString() *Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* StringView ToString () const noexcept;

*Description:* method to return the stringified form of InstanceSpecifier

<span id="page-118-3"></span>[7.2.2.2.1](#page-24-9) (["ara::core::Byte"](#page-24-9)) define the expected behavior.

*Syntax:* using ara::core::Byte = IMPLEMENTATION\_DEFINED;

*Derived from:* typedef IMPLEMENTATION\_DEFINED

*Header file:* #include "ara/core/utility.h" *Description:* A non-integral binary type.

<span id="page-118-2"></span>**8.16.2 In-place disambiguation tags**

*Return value:* StringView stringified form of InstanceSpecifier. Lifetime of the

The exact setup of this type is implementation-defined; the specifications in section

The data types ara::core::in\_place\_t, ara::core::in\_place\_type\_t, and ara::core::in\_place\_index\_t are disambiguation tags that can be passed to certain constructors of ara::core::Optional and ara::core::Variant to indicate that the contained type shall be constructed in-place, i.e. without any copy

They are equivalent to std::in\_place\_t, std::in\_place\_type\_t, and std::in\_place\_index\_t from [\[6\]](#page-5-9), except that no variable templates are being defined, because they are not supported by [\[5,](#page-5-8) the C++11 standard]. All these symbols are provided here in order to give the necessary support for implementing

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

ara::core::Optional and ara::core::Variant in a way that is highly compat-

An instance of this type can be passed to certain constructors of ara::core::Optional to denote the intention that construction of the contained type shall be done in-place, i.e. without any

ible with the corresponding classes from [\[6,](#page-5-9) the C++17 standard].

<span id="page-119-0"></span>**8.16.2.1 in\_place\_t tag**

<span id="page-119-2"></span>**[SWS\_CORE\_04011]** d

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

120 of 136

<span id="page-119-5"></span>**[SWS\_CORE\_04021]** d

<span id="page-119-4"></span>**[SWS\_CORE\_04013]** d

*Kind:* variable

*Type:* in\_place\_t

*Symbol:* ara::core::in\_place *Scope:* namespace ara::core

<span id="page-119-1"></span>**8.16.2.2 in\_place\_type\_t tag**

*Header file:* #include "ara/core/utility.h"

*Description:* The singleton instance of in\_place\_t.

<span id="page-119-3"></span>**[SWS\_CORE\_04012]** d

*Kind:* function

*Kind:* struct

*Symbol:* ara::core::in\_place\_t *Scope:* namespace ara::core

*Syntax:* struct in\_place\_t {...}; *Header file:* #include "ara/core/utility.h"

*Symbol:* ara::core::in\_place\_t::in\_place\_t() *Scope:* struct ara::core::in\_place\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Syntax:* explicit in\_place\_t ()=default;

*Syntax:* constexpr in\_place\_t ara::core::in\_place;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Denote an operation to be performed in-place.

copying taking place.

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Syntax:* explicit ara::core::in\_place\_type\_t< T >::in\_place\_type\_t ()=default;

*Kind:* struct

<span id="page-120-1"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

121 of 136

<span id="page-120-3"></span>**[SWS\_CORE\_04032]** d

<span id="page-120-2"></span>**[SWS\_CORE\_04031]** d

*Kind:* struct

**[SWS\_CORE\_04022]** d

*Kind:* function

*Symbol:* ara::core::in\_place\_type\_t *Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/utility.h"

*Template param:* typename T –

copying taking place.

*Symbol:* ara::core::in\_place\_type\_t::in\_place\_type\_t()

*Scope:* struct ara::core::in\_place\_type\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

<span id="page-120-0"></span>**8.16.2.3 in\_place\_index\_t tag**

*Symbol:* ara::core::in\_place\_index\_t *Scope:* namespace ara::core *Syntax:* template <size\_t I>

*Header file:* #include "ara/core/utility.h"

*Template param:* size\_t I –

copying taking place.

struct in\_place\_index\_t {...};

*Description:* Denote an index-distinguishing operation to be performed in-place.

struct in\_place\_type\_t {...};

*Description:* Denote a type-distinguishing operation to be performed in-place.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

ous containers.

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-121-3"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

122 of 136

<span id="page-121-2"></span>**[SWS\_CORE\_04111]** d

*Kind:* function

**[SWS\_CORE\_04110]** d

*Kind:* function

*Symbol:* ara::core::in\_place\_index\_t::in\_place\_index\_t()

()=default;

*Syntax:* explicit ara::core::in\_place\_index\_t< I >::in\_place\_index\_t

These global functions allow uniform access to the data and size properties of contigu-

constexpr auto data (Container &c) -> decltype(c.data());

constexpr auto data (Container const &c) -> decltype(c.data());

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-121-1"></span>They are equivalent to std::data, std::size, and std::empty from [\[6\]](#page-5-9).

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Return value:* decltype(c.data()) a pointer to the first element of the container

*Description:* Return a const\_pointer to the block of memory that contains the elements of a container.

— AUTOSAR CONFIDENTIAL —

*Return value:* decltype(c.data()) a pointer to the first element of the container

*Description:* Return a pointer to the block of memory that contains the elements of a container.

*Scope:* struct ara::core::in\_place\_index\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

<span id="page-121-0"></span>**8.16.3 Non-member container access**

*Symbol:* ara::core::data(Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* ara::core::data(Container const &c)

*Syntax:* template <typename Container>

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Syntax:* template <typename Container>

**[SWS\_CORE\_04112]** d *Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-122-0"></span>**[SWS\_CORE\_04113]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

123 of 136

<span id="page-122-2"></span>**[SWS\_CORE\_04121]** d

<span id="page-122-1"></span>**[SWS\_CORE\_04120]** d

*Kind:* function

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

*Symbol:* ara::core::size(Container const &c)

*Syntax:* template <typename Container>

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a container.

*Symbol:* ara::core::data(T(&array)[N]) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* ara::core::data(std::initializer\_list< E > il)

*Syntax:* template <typename T, std::size\_t N>

constexpr T\* data (T(&array)[N]) noexcept;

*Return value:* T \* a pointer to the first element of the array

*Description:* Return a pointer to the block of memory that contains the elements of a raw array.

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* E const \* a pointer to the first element of the std::initializer\_list

*Description:* Return a pointer to the block of memory that contains the elements of a std::initializer\_list.

*Parameters (in):* il the std::initializer\_list

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container *Return value:* decltype(c.size()) the size of the container

N the number of elements in the array

constexpr E const\* data (std::initializer\_list< E > il) noexcept;

constexpr auto size (Container const &c) -> decltype(c.size());

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array

constexpr std::size\_t size (T const (&array)[N]) noexcept;

N the number of elements in the array

constexpr auto empty (Container const &c) -> decltype(c.empty());

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-123-1"></span>**[SWS\_CORE\_04131]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-123-2"></span>c*[\(RS\\_AP\\_00130\)](#page-7-2)*

124 of 136

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

<span id="page-123-0"></span>**[SWS\_CORE\_04130]** d

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* ara::core::size(T const (&array)[N])

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array *Return value:* std::size\_t the size of the array, i.e. N

*Template param:* Container a type with a empty() method *Parameters (in):* c an instance of Container

*Return value:* decltype(c.empty()) true if the container is empty, false otherwise

constexpr bool empty (T const (&array)[N]) noexcept;

N the number of elements in the array

As raw arrays cannot have zero elements in C++, this function always returns false.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a raw array.

*Symbol:* ara::core::empty(Container const &c)

*Syntax:* template <typename Container>

*Description:* Return whether the given container is empty.

*Symbol:* ara::core::empty(T const (&array)[N])

*Syntax:* template <typename T, std::size\_t N>

*Return value:* bool false

*Description:* Return whether the given raw array is empty.

*Parameters (in):* array the raw array

*Template param:* T the type of array elements

AUTOSAR Adaptive Runtime for Applications was successfully initialized. Note that this is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log failed to correctly initialize. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors

Document ID 903: AUTOSAR\_SWS\_CoreTypes

during initialization without ara::log.

constexpr bool empty (std::initializer\_list< E > il) noexcept;

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* bool true if the std::initializer\_list is empty, false otherwise

This section describes the global initialization and shutdown functions that initialize resp. deinitialize data structures and threads of the AUTOSAR Runtime for Adaptive

*Return value:* ara::core::Result< void > A Result object that indicates whether the

*Description:* Initializes data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

— AUTOSAR CONFIDENTIAL —

Prior to this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that static memory initialization has completed. Depending on the individual functional cluster specification, the calling application may have to provide additional configuration data (e.g., set an Application ID for Logging) or make additional initailization calls (e.g., start a FindService in ara::com) before other API calls to the respective functional cluster can be made. Such calls must be made after the call to Initialize(). Calls to ARA APIs made before static initialization has completed lead to undefinded behavior. Calls made after static initialization has completed but before Initialize() was called will be rejected by the functional cluster implementation with an error or, if no error to be reported is defined, lead

*Parameters (in):* il the std::initializer\_list

*Description:* Return whether the given std::initializer\_list is empty.

**[SWS\_CORE\_04132]** d *Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-7-2)*

<span id="page-124-1"></span>Applications.

*Symbol:* ara::core::empty(std::initializer\_list< E > il)

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

<span id="page-124-0"></span>**8.17 Initialization and Shutdown**

**[SWS\_CORE\_10001]**{DRAFT} d

*Symbol:* ara::core::Initialize() *Scope:* namespace ara::core

*Syntax:* Result<void> Initialize ();

*Header file:* #include "ara/core/initialization.h"

to undefined behavior.

*Kind:* function

c*[\(RS\\_Main\\_00011\)](#page-14-8)*

125 of 136

<span id="page-124-2"></span>**[SWS\_CORE\_10002]**{DRAFT} d

successfully destroyed. Typical error cases to be reported here are that the user is still holding some resource inside the ARA. Note that this Result is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during deinitialization without

*Kind:* function

c*[\(RS\\_Main\\_00011\)](#page-14-8)*

*Symbol:* ara::core::Deinitialize() *Scope:* namespace ara::core

*Syntax:* Result<void> Deinitialize ();

*Header file:* #include "ara/core/initialization.h"

<span id="page-125-0"></span>**8.18 Abnormal process termination**

**[SWS\_CORE\_00050]**{DRAFT} d

*Symbol:* ara::core::AbortHandler *Scope:* namespace ara::core *Derived from:* typedef void (\*)() noexcept

*Header file:* #include "ara/core/abort.h"

<span id="page-125-2"></span>**[SWS\_CORE\_00051]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Description:* The type of a handler for SetAbortHandler().

*Symbol:* ara::core::SetAbortHandler(AbortHandler handler)

*Kind:* type alias

c*[\(RS\\_AP\\_00132\)](#page-13-0)*

126 of 136

*Return value:* ara::core::Result< void > A Result object that indicates whether the ARA was

*Description:* Destroy all data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

destruction of statically initialized data will lead to undefined behavior.

<span id="page-125-1"></span>This section describes the APIs that constitute the explicit abnormal termination facility.

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* using ara::core::AbortHandler = void (\*)() noexcept;

ara::log.

After this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that the static initialization has completed and destruciton of statically initialized data has not yet started. Calls made to ARA APIs after a call to

ara::core::Deinitialize() but before destruction of statically initialized data will be rejected with an error or, if no error is defined, lead to undefined behavior. Calls made to ARA APIs after the

none was installed)

4

*Return value:* AbortHandler the previously installed Abort handler (or nullptr if

*Parameters (in):* text a custom text to include in the log message being

By setting nullptr, the implementation may restore the default handler instead.

This function can be called from multiple threads simultaneously; these calls are performed in

output

Before terminating, a log message with FATAL severity is being output, which includes the text

This function will never return to its caller. The stack is not unwound: destructors of variables

An application can add exactly one own "hook" into this mechanism by calling the function Set AbortHandler(). If such an Abort handler has been installed, it is called in turn when Abort() is invoked, but after the log message has been output. If there is no custom Abort handler, or if there is one and it returns, then the invocation of this function will terminate the process via

Any call of this function that is performed while another call is already in progress will block the

The text argument is expected to point to a null-terminated string with static storage duration. Note: The type of the text argument is a raw pointer (instead of a more "modern" type such as StringView) in order to increase the chances that the function call succeeds even in situations

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* AbortHandler SetAbortHandler (AbortHandler handler) noexcept; *Parameters (in):* handler a custom Abort handler (or nullptr)

*Description:* Set a custom global Abort handler function and return the previously installed one.

an implementation-defined sequence.

*Exception Safety:* noexcept *Thread Safety:* thread-safe

c*[\(RS\\_AP\\_00132\)](#page-13-0)*

*Header file:* #include "ara/core/abort.h"

<span id="page-126-0"></span>**[SWS\_CORE\_00052]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/abort.h"

*Description:* Terminate the current process abnormally.

std::abort().

calling thread.

c*[\(RS\\_AP\\_00127,](#page-7-3) [RS\\_AP\\_00132,](#page-13-0) [RS\\_AP\\_00136\)](#page-14-7)*

*Symbol:* ara::core::Abort(char const \*text)

*Syntax:* void Abort (char const \*text) noexcept;

given as argument to this function.

with automatic storage duration are not called.

when e.g. the stack has been corrupted.

— AUTOSAR CONFIDENTIAL —

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* thread-safe

127 of 136

<span id="page-127-0"></span>**A History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R19-03.**

<span id="page-127-2"></span>**A.1.1 Added Traceables in R19-11**

[\[SWS\\_CORE\\_00003\]](#page-16-2) Handling of Violations [\[SWS\\_CORE\\_00004\]](#page-17-1) Handling of Corruptions

[\[SWS\\_CORE\\_00014\]](#page-22-6) The Core error domain

[\[SWS\\_CORE\\_00005\]](#page-17-2) Handling of failed default allocations

**Number Heading**

[\[SWS\\_CORE\\_00050\]](#page-125-1) [\[SWS\\_CORE\\_00051\]](#page-125-2) [\[SWS\\_CORE\\_00052\]](#page-126-0) [\[SWS\\_CORE\\_00131\]](#page-27-1) [\[SWS\\_CORE\\_00132\]](#page-27-2) [\[SWS\\_CORE\\_00133\]](#page-28-0) [\[SWS\\_CORE\\_00134\]](#page-28-1) [\[SWS\\_CORE\\_00135\]](#page-27-3) [\[SWS\\_CORE\\_00136\]](#page-28-2) [\[SWS\\_CORE\\_00137\]](#page-29-0) [\[SWS\\_CORE\\_00138\]](#page-29-1) [\[SWS\\_CORE\\_00151\]](#page-29-2) [\[SWS\\_CORE\\_00152\]](#page-30-0) [\[SWS\\_CORE\\_00153\]](#page-30-1) [\[SWS\\_CORE\\_00154\]](#page-30-2) [\[SWS\\_CORE\\_00322\]](#page-71-2) [\[SWS\\_CORE\\_00323\]](#page-72-0) [\[SWS\\_CORE\\_00325\]](#page-72-1) [\[SWS\\_CORE\\_00326\]](#page-73-0) [\[SWS\\_CORE\\_00327\]](#page-73-1) [\[SWS\\_CORE\\_00328\]](#page-74-0) [\[SWS\\_CORE\\_00329\]](#page-74-1)

128 of 136

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-127-1"></span>**A.1 Specification Item History of this document compared to**

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

4

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Number Heading**

[\[SWS\\_CORE\\_00330\]](#page-74-2) [\[SWS\\_CORE\\_00331\]](#page-75-0) [\[SWS\\_CORE\\_00332\]](#page-75-1) [\[SWS\\_CORE\\_00333\]](#page-72-2) [\[SWS\\_CORE\\_00334\]](#page-71-3) [\[SWS\\_CORE\\_00335\]](#page-72-3) [\[SWS\\_CORE\\_00336\]](#page-73-2) [\[SWS\\_CORE\\_00341\]](#page-81-2) [\[SWS\\_CORE\\_00342\]](#page-81-3) [\[SWS\\_CORE\\_00343\]](#page-82-0) [\[SWS\\_CORE\\_00344\]](#page-83-0) [\[SWS\\_CORE\\_00345\]](#page-83-1) [\[SWS\\_CORE\\_00346\]](#page-84-0) [\[SWS\\_CORE\\_00349\]](#page-82-1) [\[SWS\\_CORE\\_00350\]](#page-82-2) [\[SWS\\_CORE\\_00351\]](#page-82-3) [\[SWS\\_CORE\\_00352\]](#page-83-2) [\[SWS\\_CORE\\_00353\]](#page-84-1) [\[SWS\\_CORE\\_00354\]](#page-84-2) [\[SWS\\_CORE\\_00412\]](#page-67-2) [\[SWS\\_CORE\\_00441\]](#page-68-4) [\[SWS\\_CORE\\_00442\]](#page-69-0) [\[SWS\\_CORE\\_00443\]](#page-69-1) [\[SWS\\_CORE\\_00444\]](#page-69-2) [\[SWS\\_CORE\\_00480\]](#page-70-4) [\[SWS\\_CORE\\_00490\]](#page-70-5) [\[SWS\\_CORE\\_00512\]](#page-31-2) [\[SWS\\_CORE\\_00513\]](#page-32-0) [\[SWS\\_CORE\\_00514\]](#page-32-1) [\[SWS\\_CORE\\_00515\]](#page-32-2) [\[SWS\\_CORE\\_00516\]](#page-33-0) [\[SWS\\_CORE\\_00518\]](#page-33-1) [\[SWS\\_CORE\\_00519\]](#page-33-2) [\[SWS\\_CORE\\_00571\]](#page-34-1) [\[SWS\\_CORE\\_00572\]](#page-34-2) [\[SWS\\_CORE\\_00611\]](#page-35-2) [\[SWS\\_CORE\\_00612\]](#page-35-3)

129 of 136

4

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Number Heading**

[\[SWS\\_CORE\\_00613\]](#page-35-4) [\[SWS\\_CORE\\_00721\]](#page-37-0) [\[SWS\\_CORE\\_00722\]](#page-37-1) [\[SWS\\_CORE\\_00723\]](#page-37-2) [\[SWS\\_CORE\\_00724\]](#page-37-3) [\[SWS\\_CORE\\_00725\]](#page-38-0) [\[SWS\\_CORE\\_00726\]](#page-38-1) [\[SWS\\_CORE\\_00727\]](#page-38-2) [\[SWS\\_CORE\\_00731\]](#page-39-0) [\[SWS\\_CORE\\_00732\]](#page-39-1) [\[SWS\\_CORE\\_00733\]](#page-39-2) [\[SWS\\_CORE\\_00734\]](#page-40-0) [\[SWS\\_CORE\\_00735\]](#page-40-1) [\[SWS\\_CORE\\_00736\]](#page-40-2) [\[SWS\\_CORE\\_00741\]](#page-41-2) [\[SWS\\_CORE\\_00742\]](#page-41-0) [\[SWS\\_CORE\\_00743\]](#page-41-1) [\[SWS\\_CORE\\_00744\]](#page-42-0) [\[SWS\\_CORE\\_00745\]](#page-42-1) [\[SWS\\_CORE\\_00751\]](#page-42-2) [\[SWS\\_CORE\\_00752\]](#page-43-0) [\[SWS\\_CORE\\_00753\]](#page-43-1) [\[SWS\\_CORE\\_00754\]](#page-44-0) [\[SWS\\_CORE\\_00755\]](#page-44-1) [\[SWS\\_CORE\\_00756\]](#page-44-2) [\[SWS\\_CORE\\_00757\]](#page-44-3) [\[SWS\\_CORE\\_00758\]](#page-45-0) [\[SWS\\_CORE\\_00759\]](#page-43-2) [\[SWS\\_CORE\\_00761\]](#page-45-1) [\[SWS\\_CORE\\_00762\]](#page-45-2) [\[SWS\\_CORE\\_00763\]](#page-46-0) [\[SWS\\_CORE\\_00765\]](#page-46-1) [\[SWS\\_CORE\\_00766\]](#page-46-2) [\[SWS\\_CORE\\_00767\]](#page-47-0) [\[SWS\\_CORE\\_00768\]](#page-47-1) [\[SWS\\_CORE\\_00769\]](#page-47-2) [\[SWS\\_CORE\\_00780\]](#page-57-1)

130 of 136

4

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Number Heading**

[\[SWS\\_CORE\\_00781\]](#page-58-0) [\[SWS\\_CORE\\_00782\]](#page-58-1) [\[SWS\\_CORE\\_00783\]](#page-58-2) [\[SWS\\_CORE\\_00784\]](#page-59-0) [\[SWS\\_CORE\\_00785\]](#page-59-1) [\[SWS\\_CORE\\_00786\]](#page-60-0) [\[SWS\\_CORE\\_00787\]](#page-60-1) [\[SWS\\_CORE\\_00788\]](#page-60-2) [\[SWS\\_CORE\\_00789\]](#page-61-0) [\[SWS\\_CORE\\_00796\]](#page-61-1) [\[SWS\\_CORE\\_00821\]](#page-49-1) [\[SWS\\_CORE\\_00823\]](#page-49-2) [\[SWS\\_CORE\\_00824\]](#page-49-3) [\[SWS\\_CORE\\_00825\]](#page-50-0) [\[SWS\\_CORE\\_00826\]](#page-50-1) [\[SWS\\_CORE\\_00827\]](#page-50-2) [\[SWS\\_CORE\\_00831\]](#page-50-3) [\[SWS\\_CORE\\_00834\]](#page-51-0) [\[SWS\\_CORE\\_00835\]](#page-51-1) [\[SWS\\_CORE\\_00836\]](#page-51-2) [\[SWS\\_CORE\\_00841\]](#page-52-2) [\[SWS\\_CORE\\_00842\]](#page-52-0) [\[SWS\\_CORE\\_00843\]](#page-52-1) [\[SWS\\_CORE\\_00844\]](#page-53-0) [\[SWS\\_CORE\\_00845\]](#page-53-1) [\[SWS\\_CORE\\_00851\]](#page-53-2) [\[SWS\\_CORE\\_00852\]](#page-54-0) [\[SWS\\_CORE\\_00853\]](#page-54-1) [\[SWS\\_CORE\\_00855\]](#page-54-2) [\[SWS\\_CORE\\_00857\]](#page-55-0) [\[SWS\\_CORE\\_00858\]](#page-55-1) [\[SWS\\_CORE\\_00861\]](#page-55-2) [\[SWS\\_CORE\\_00863\]](#page-56-0) [\[SWS\\_CORE\\_00865\]](#page-56-1) [\[SWS\\_CORE\\_00866\]](#page-56-2) [\[SWS\\_CORE\\_00867\]](#page-57-2) [\[SWS\\_CORE\\_01941\]](#page-102-2)

131 of 136

4

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Number Heading**

[\[SWS\\_CORE\\_03000\]](#page-93-3) BasicString type

[\[SWS\\_CORE\\_04012\]](#page-119-3)

132 of 136

[\[SWS\\_CORE\\_01942\]](#page-102-3) [\[SWS\\_CORE\\_01943\]](#page-103-0) [\[SWS\\_CORE\\_01944\]](#page-103-1) [\[SWS\\_CORE\\_01945\]](#page-103-2) [\[SWS\\_CORE\\_01946\]](#page-104-0) [\[SWS\\_CORE\\_01947\]](#page-104-1) [\[SWS\\_CORE\\_01948\]](#page-105-0) [\[SWS\\_CORE\\_01949\]](#page-105-1) [\[SWS\\_CORE\\_01950\]](#page-105-2) [\[SWS\\_CORE\\_01951\]](#page-106-0) [\[SWS\\_CORE\\_01952\]](#page-106-1) [\[SWS\\_CORE\\_01961\]](#page-106-2) [\[SWS\\_CORE\\_01962\]](#page-107-0) [\[SWS\\_CORE\\_01963\]](#page-107-1) [\[SWS\\_CORE\\_01964\]](#page-107-2) [\[SWS\\_CORE\\_01965\]](#page-108-0) [\[SWS\\_CORE\\_01966\]](#page-108-1) [\[SWS\\_CORE\\_01967\]](#page-108-2) [\[SWS\\_CORE\\_01968\]](#page-109-0) [\[SWS\\_CORE\\_01969\]](#page-109-1) [\[SWS\\_CORE\\_01970\]](#page-109-2) [\[SWS\\_CORE\\_01971\]](#page-110-0) [\[SWS\\_CORE\\_01972\]](#page-110-1) [\[SWS\\_CORE\\_01973\]](#page-110-2) [\[SWS\\_CORE\\_01974\]](#page-111-0) [\[SWS\\_CORE\\_01975\]](#page-111-1) [\[SWS\\_CORE\\_01976\]](#page-111-2) [\[SWS\\_CORE\\_01977\]](#page-112-0) [\[SWS\\_CORE\\_01978\]](#page-112-1) [\[SWS\\_CORE\\_01979\]](#page-112-2) [\[SWS\\_CORE\\_01990\]](#page-112-3) [\[SWS\\_CORE\\_01991\]](#page-113-0) [\[SWS\\_CORE\\_01992\]](#page-113-1) [\[SWS\\_CORE\\_01993\]](#page-114-1) [\[SWS\\_CORE\\_01994\]](#page-114-2)

4

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Number Heading**

[\[SWS\\_CORE\\_04022\]](#page-120-1) [\[SWS\\_CORE\\_04032\]](#page-120-3) [\[SWS\\_CORE\\_04110\]](#page-121-1) [\[SWS\\_CORE\\_04111\]](#page-121-2) [\[SWS\\_CORE\\_04112\]](#page-121-3) [\[SWS\\_CORE\\_04113\]](#page-122-0) [\[SWS\\_CORE\\_04120\]](#page-122-1) [\[SWS\\_CORE\\_04121\]](#page-122-2) [\[SWS\\_CORE\\_04130\]](#page-123-0) [\[SWS\\_CORE\\_04131\]](#page-123-1) [\[SWS\\_CORE\\_04132\]](#page-123-2) [\[SWS\\_CORE\\_04200\]](#page-118-3) [\[SWS\\_CORE\\_05200\]](#page-62-3) [\[SWS\\_CORE\\_05211\]](#page-62-4) [\[SWS\\_CORE\\_05212\]](#page-62-5) [\[SWS\\_CORE\\_05221\]](#page-63-1) [\[SWS\\_CORE\\_05231\]](#page-63-2) [\[SWS\\_CORE\\_05232\]](#page-63-3) [\[SWS\\_CORE\\_05241\]](#page-64-0) [\[SWS\\_CORE\\_05242\]](#page-64-1) [\[SWS\\_CORE\\_05243\]](#page-64-2) [\[SWS\\_CORE\\_05244\]](#page-65-2) [\[SWS\\_CORE\\_05280\]](#page-65-3) [\[SWS\\_CORE\\_05290\]](#page-65-4) [\[SWS\\_CORE\\_06221\]](#page-76-1) [\[SWS\\_CORE\\_06222\]](#page-76-2) [\[SWS\\_CORE\\_06223\]](#page-77-0) [\[SWS\\_CORE\\_06225\]](#page-77-1) [\[SWS\\_CORE\\_06226\]](#page-78-0) [\[SWS\\_CORE\\_06227\]](#page-78-1) [\[SWS\\_CORE\\_06228\]](#page-79-0) [\[SWS\\_CORE\\_06229\]](#page-79-1) [\[SWS\\_CORE\\_06230\]](#page-79-2) [\[SWS\\_CORE\\_06231\]](#page-80-0) [\[SWS\\_CORE\\_06232\]](#page-80-1) [\[SWS\\_CORE\\_06233\]](#page-77-2) [\[SWS\\_CORE\\_06234\]](#page-76-3)

133 of 136

4

**Number Heading**

[\[SWS\\_CORE\\_10100\]](#page-24-1) Type property of ara::core::Byte [\[SWS\\_CORE\\_10101\]](#page-24-2) Size of type ara::core::Byte

[\[SWS\\_CORE\\_10102\]](#page-24-3) Value range of type ara::core::Byte [\[SWS\\_CORE\\_10103\]](#page-24-4) Creation of ara::core::Byte instances

[\[SWS\\_CORE\\_10105\]](#page-24-6) Destructor of type ara::core::Byte [\[SWS\\_CORE\\_10106\]](#page-24-7) Implicit conversion from other types [\[SWS\\_CORE\\_10107\]](#page-24-8) Implicit conversion to other types [\[SWS\\_CORE\\_10108\]](#page-25-0) Conversion to unsigned char

[\[SWS\\_CORE\\_10104\]](#page-24-5) Default-constructed ara::core::Byte instances

[\[SWS\\_CORE\\_10109\]](#page-25-1) Equality comparison for byte ara::core::Byte [\[SWS\\_CORE\\_10110\]](#page-25-2) Non-equality comparison for byte ara::core::Byte

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

[\[SWS\\_CORE\\_10200\]](#page-23-3) Valid InstanceSpecifier representations

134 of 136

[\[SWS\\_CORE\\_06235\]](#page-77-3) [\[SWS\\_CORE\\_06236\]](#page-78-2) [\[SWS\\_CORE\\_06340\]](#page-85-1) [\[SWS\\_CORE\\_06341\]](#page-85-2) [\[SWS\\_CORE\\_06342\]](#page-85-3) [\[SWS\\_CORE\\_06343\]](#page-86-0) [\[SWS\\_CORE\\_06344\]](#page-87-0) [\[SWS\\_CORE\\_06345\]](#page-87-1) [\[SWS\\_CORE\\_06349\]](#page-86-1) [\[SWS\\_CORE\\_06350\]](#page-86-2) [\[SWS\\_CORE\\_06351\]](#page-86-3) [\[SWS\\_CORE\\_06352\]](#page-87-2) [\[SWS\\_CORE\\_06353\]](#page-88-2) [\[SWS\\_CORE\\_06354\]](#page-88-3) [\[SWS\\_CORE\\_08021\]](#page-115-2) [\[SWS\\_CORE\\_08029\]](#page-115-0) [\[SWS\\_CORE\\_08032\]](#page-115-1) [\[SWS\\_CORE\\_08041\]](#page-117-0) [\[SWS\\_CORE\\_08042\]](#page-116-0) [\[SWS\\_CORE\\_08043\]](#page-116-1) [\[SWS\\_CORE\\_08044\]](#page-116-2) [\[SWS\\_CORE\\_08045\]](#page-117-1) [\[SWS\\_CORE\\_08046\]](#page-117-2) [\[SWS\\_CORE\\_10001\]](#page-124-1) [\[SWS\\_CORE\\_10002\]](#page-124-2)

4

**Table A.1: Added Traceables in R19-11**

**Number Heading**

**Number Heading**

[\[SWS\\_CORE\\_10201\]](#page-23-4) Validation of meta-model paths

<span id="page-134-0"></span>**A.1.2 Changed Traceables in R19-11**

[\[SWS\\_CORE\\_00002\]](#page-16-1) Handling of Errors

[\[SWS\\_CORE\\_03001\]](#page-93-4) String type

[\[SWS\\_CORE\\_10202\]](#page-23-5) Construction of InstanceSpecifier objects

[\[SWS\\_CORE\\_00040\]](#page-23-2) Errors originating from C++ standard classes

[\[SWS\\_CORE\\_03296\]](#page-97-0) swap overload for BasicString [\[SWS\\_CORE\\_03301\]](#page-93-5) Implicit conversion to StringView [\[SWS\\_CORE\\_03302\]](#page-94-0) Constructor from StringView

[\[SWS\\_CORE\\_03304\]](#page-94-2) operator= from StringView [\[SWS\\_CORE\\_03305\]](#page-94-3) Assignment from StringView

[\[SWS\\_CORE\\_03307\]](#page-94-5) operator+ from StringView [\[SWS\\_CORE\\_03308\]](#page-95-0) Concatenation of StringView

[\[SWS\\_CORE\\_03310\]](#page-95-2) Insertion of StringView

[\[SWS\\_CORE\\_03303\]](#page-94-1) Constructor from implicit StringView

[\[SWS\\_CORE\\_03306\]](#page-94-4) Assignment from implicit StringView

[\[SWS\\_CORE\\_03309\]](#page-95-1) Concatenation of implicit StringView

[\[SWS\\_CORE\\_03313\]](#page-95-5) Replacement with implicit StringView

[\[SWS\\_CORE\\_03314\]](#page-96-0) Replacement of iterator range with StringView

[\[SWS\\_CORE\\_03317\]](#page-96-3) Forward-find of character set within a StringView [\[SWS\\_CORE\\_03318\]](#page-96-4) Reverse-find of character set within a StringView [\[SWS\\_CORE\\_03319\]](#page-97-1) Forward-find of character set not within a StringView [\[SWS\\_CORE\\_03320\]](#page-97-2) Reverse-find of character set not within a StringView

[\[SWS\\_CORE\\_03322\]](#page-97-4) Comparison of subsequence with a StringView

[\[SWS\\_CORE\\_03323\]](#page-97-5) Comparison of subsequence with a subsequence of a StringView

**Table A.2: Changed Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

[\[SWS\\_CORE\\_03311\]](#page-95-3) Insertion of implicit StringView [\[SWS\\_CORE\\_03312\]](#page-95-4) Replacement with StringView

[\[SWS\\_CORE\\_03315\]](#page-96-1) Forward-find a StringView [\[SWS\\_CORE\\_03316\]](#page-96-2) Reverse-find a StringView

[\[SWS\\_CORE\\_03321\]](#page-97-3) Comparison with a StringView

135 of 136

**Table A.3: Deleted Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-135-0"></span>**A.1.3 Deleted Traceables in R19-11**

[SWS\_CORE\_00001] Handling of Fatal Errors [SWS\_CORE\_00012] The POSIX error domain

**Number Heading**

136 of 136