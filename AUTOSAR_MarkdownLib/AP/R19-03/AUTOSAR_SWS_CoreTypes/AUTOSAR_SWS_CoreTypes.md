• Add specification of the template specialization Result<void, E>

• Add chapter 4 with limitations of the

• Add chapter 5 with dependencies to

approach to error handling to chapter

• Adapt classes Future and Promise to

• Add global functions for initialization and shutdown of the framework • Add class InstanceSpecifier to

• Add more types and functions from

Document ID 903: AUTOSAR\_SWS\_CoreTypes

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

**Document Title** Specification of Core Types for

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 903

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 108

Adaptive Platform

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

2 of 108

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-4-1) 5

[3 Related documentation](#page-4-2) 5

[4 Constraints and assumptions](#page-5-0) 6

[5 Dependencies to other modules](#page-5-3) 6

[6 Requirements Tracing](#page-6-0) 7

[7 Functional Specification](#page-12-0) 13

[7.1 Error handling](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Types of errors](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Traditional error handling in C and C++](#page-12-3) . . . . . . . . . . . . 13 [7.1.3 Checked versus Unchecked Exceptions](#page-13-0) . . . . . . . . . . . . 14 [7.1.4 Error handling in the Adaptive Platform](#page-14-0) . . . . . . . . . . . . 15 [7.1.4.1 ErrorCode](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.4.2 ErrorDomain](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.4.3 Result](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.4.4 Future and Promise](#page-17-1) . . . . . . . . . . . . . . . . . . 18 [7.1.5 Duality of ErrorCode and exceptions](#page-17-2) . . . . . . . . . . . . . . 18 [7.1.6 Exception hierarchy](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.7 Creating new error domains](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [7.1.8 AUTOSAR error domains](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.2 Advanced data types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Types derived from the C++ standard](#page-20-2) . . . . . . . . . . . . . 21 [7.2.1.1 Types taken from the C++11 standard](#page-20-3) . . . . . . . . 21 [7.2.1.2 Types taken from newer C++ standards](#page-21-0) . . . . . . . 22

[7.3 Text encoding](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

8.1 [ErrorDomain](#page-22-1) data type . . . . . . . . . . . . . . . . . . . . . . . . . . 23 8.2 [ErrorCode](#page-27-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 8.3 [Exception](#page-30-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 8.4 Result [data type](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 8.4.1 Result<void, E> [template specialization](#page-43-0) . . . . . . . . . 44 [8.4.2 Global function overloads](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [8.5 Posix Error Domain](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.5.1 POSIX error codes](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . 53 8.5.2 [PosixException](#page-54-0) type . . . . . . . . . . . . . . . . . . . . . 55

[8 API specification](#page-22-0) 23

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

[3.1 Input documents & related standards and norms](#page-4-3) . . . . . . . . . . . . 5

[4.1 Limitations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Applicability to car domains](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 108

8.5.3 [PosixErrorDomain](#page-55-0) type . . . . . . . . . . . . . . . . . . . 56 8.5.4 [GetPosixDomain](#page-57-0) accessor function . . . . . . . . . . . . . 58 8.5.5 MakeErrorCode overload for [PosixErrorDomain](#page-57-1) . . . . 58 8.6 Future and Promise [data types](#page-58-0) . . . . . . . . . . . . . . . . . . . . . 59 8.6.1 [future\\_errc](#page-58-1) enumeration . . . . . . . . . . . . . . . . . . 59 8.6.2 [FutureException](#page-58-2) type . . . . . . . . . . . . . . . . . . . . 59 8.6.3 [FutureErrorDomain](#page-59-0) type . . . . . . . . . . . . . . . . . . 60 8.6.4 [GetFutureDomain](#page-61-0) accessor function . . . . . . . . . . . . 62 8.6.5 MakeErrorCode overload for [FutureErrorDomain](#page-62-0) . . . . 63 8.6.6 [future\\_status](#page-62-1) enumeration . . . . . . . . . . . . . . . . . 63 8.6.7 Future [data type](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . 63 8.6.8 [Promise](#page-67-0) data type . . . . . . . . . . . . . . . . . . . . . . . 68 8.7 Array [data type](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 8.8 Vector [data type](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 8.9 Map [data type](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 8.10 [Optional](#page-74-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 8.11 [Variant](#page-75-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 8.12 [StringView](#page-76-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . 77 8.13 String [data type](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 8.14 Span [data type](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 8.15 [InstanceSpecifier](#page-96-0) data type . . . . . . . . . . . . . . . . . . . . . 97 [8.16 Generic helpers](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [8.16.1 In-place disambiguation tags](#page-101-1) . . . . . . . . . . . . . . . . . . 102 8.16.1.1 [in\\_place\\_t](#page-101-2) tag . . . . . . . . . . . . . . . . . . . . 102 8.16.1.2 [in\\_place\\_type\\_t](#page-102-0) tag . . . . . . . . . . . . . . . . 103 8.16.1.3 [in\\_place\\_index\\_t](#page-102-1) tag . . . . . . . . . . . . . . . 103

[8.16.2 Non-member container access](#page-103-0) . . . . . . . . . . . . . . . . . 104 [8.17 Initialization and Shutdown](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . 107

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

4 of 108

Core Types defines common classes and functionality used by multiple Functional

The glossary below includes acronyms and abbreviations relevant to the Core Types

UUID *Universally Unique Identifier*, a 128-bit number used to identify information in computer systems

<span id="page-4-6"></span>[3] Guidelines for the use of the C++14 language in critical and safety-related sys-

<span id="page-4-7"></span>[4] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2018/p0786r1.pdf>

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<http://www.open-std.org/JTC1/SC22/WG21/docs/papers/2018/n4762.pdf>

<span id="page-4-11"></span>[8] ISO/IEC TS 19571:2016, Programming Languages – Technical specification for

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-4-9"></span>[6] N4659: Working Draft, Standard for ProgrammingLanguage C++

<span id="page-4-10"></span>[7] N4762: Working Draft, Standard for Programming Language C++

<span id="page-4-3"></span>**3.1 Input documents & related standards and norms**

<span id="page-4-0"></span>**1 Introduction**

Clusters as part of their public interfaces.

<span id="page-4-1"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-4-4) AUTOSAR glossary].

**Abbreviation / Acronym: Description:**

<span id="page-4-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-4-5"></span>[2] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_RS\_CPP14Guidelines

<span id="page-4-8"></span>[5] ValuedOrError and ValueOrNone types

C++ extensions for concurrency

AUTOSAR\_EXP\_ARAComAPI

<span id="page-4-4"></span>[1] Glossary

tems

<http://www.iso.org>

<http://www.iso.org>

5 of 108

<span id="page-4-12"></span>[9] Explanation of ara::com API

• The specification of Promise misses the specializations for <void> and <T&> that

• The specification of class Result uses an insufficient conditional noexcept classi-

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter [7](#page-12-0) (["Functional Specification"](#page-12-0)) describes some behavior informally that

This Functional Cluster only depends on [\[2\]](#page-4-5), in particular the C++11 standard library.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

• The specification lacks comparison operators for class ErrorCode.

fier that does not consider the properties of the <E> type.

<span id="page-5-0"></span>**4 Constraints and assumptions**

<span id="page-5-1"></span>**4.1 Limitations**

this term.

std::promise defines.

"implementation-defined".

<span id="page-5-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

6 of 108

should rather be given as specification items.

<span id="page-5-3"></span>**5 Dependencies to other modules**

[\[SWS\\_CORE\\_00002\]](#page-14-3)

[\[SWS\\_CORE\\_00010\]](#page-20-4) [\[SWS\\_CORE\\_00012\]](#page-20-5) [\[SWS\\_CORE\\_00013\]](#page-20-6) [\[SWS\\_CORE\\_00040\]](#page-20-7) [\[SWS\\_CORE\\_00110\]](#page-22-2) [\[SWS\\_CORE\\_00121\]](#page-22-3) [\[SWS\\_CORE\\_00122\]](#page-22-4) [\[SWS\\_CORE\\_00123\]](#page-23-0) [\[SWS\\_CORE\\_00131\]](#page-23-1) [\[SWS\\_CORE\\_00132\]](#page-23-2) [\[SWS\\_CORE\\_00133\]](#page-24-0) [\[SWS\\_CORE\\_00134\]](#page-24-1) [\[SWS\\_CORE\\_00135\]](#page-23-3) [\[SWS\\_CORE\\_00136\]](#page-24-2) [\[SWS\\_CORE\\_00137\]](#page-25-0) [\[SWS\\_CORE\\_00138\]](#page-25-1) [\[SWS\\_CORE\\_00151\]](#page-25-2) [\[SWS\\_CORE\\_00152\]](#page-26-0) [\[SWS\\_CORE\\_00153\]](#page-26-1) [\[SWS\\_CORE\\_00154\]](#page-26-2) [\[SWS\\_CORE\\_00200\]](#page-52-2) [\[SWS\\_CORE\\_00211\]](#page-54-1) [\[SWS\\_CORE\\_00212\]](#page-54-2) [\[SWS\\_CORE\\_00221\]](#page-55-1)

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-6-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

environment.

<span id="page-6-2"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

7 of 108

**Requirement Description Satisfied by**

shall represent a rich and modern programming

<span id="page-6-1"></span>**[RS\_AP\_00128]** Use of exceptions in API. [\[SWS\\_CORE\\_00001\]](#page-14-2)

[\[SWS\\_CORE\\_00231\]](#page-55-2) [\[SWS\\_CORE\\_00232\]](#page-55-3) [\[SWS\\_CORE\\_00241\]](#page-55-4) [\[SWS\\_CORE\\_00242\]](#page-56-0) [\[SWS\\_CORE\\_00243\]](#page-56-1) [\[SWS\\_CORE\\_00244\]](#page-56-2) [\[SWS\\_CORE\\_00280\]](#page-57-2) [\[SWS\\_CORE\\_00290\]](#page-57-3) [\[SWS\\_CORE\\_00321\]](#page-62-3) [\[SWS\\_CORE\\_00322\]](#page-63-0) [\[SWS\\_CORE\\_00323\]](#page-63-1) [\[SWS\\_CORE\\_00325\]](#page-64-0) [\[SWS\\_CORE\\_00326\]](#page-64-1) [\[SWS\\_CORE\\_00327\]](#page-65-0) [\[SWS\\_CORE\\_00328\]](#page-65-1) [\[SWS\\_CORE\\_00329\]](#page-66-0) [\[SWS\\_CORE\\_00330\]](#page-66-1) [\[SWS\\_CORE\\_00331\]](#page-66-2) [\[SWS\\_CORE\\_00332\]](#page-67-1) [\[SWS\\_CORE\\_00333\]](#page-64-2) [\[SWS\\_CORE\\_00334\]](#page-63-2) [\[SWS\\_CORE\\_00335\]](#page-64-3) [\[SWS\\_CORE\\_00336\]](#page-65-2) [\[SWS\\_CORE\\_00340\]](#page-67-2) [\[SWS\\_CORE\\_00341\]](#page-68-0) [\[SWS\\_CORE\\_00342\]](#page-68-1) [\[SWS\\_CORE\\_00343\]](#page-69-0) [\[SWS\\_CORE\\_00344\]](#page-70-0) [\[SWS\\_CORE\\_00345\]](#page-70-1) [\[SWS\\_CORE\\_00346\]](#page-70-2) [\[SWS\\_CORE\\_00349\]](#page-68-2) [\[SWS\\_CORE\\_00350\]](#page-68-3) [\[SWS\\_CORE\\_00351\]](#page-69-1) [\[SWS\\_CORE\\_00352\]](#page-69-2) [\[SWS\\_CORE\\_00353\]](#page-71-1) [\[SWS\\_CORE\\_00354\]](#page-71-2) [\[SWS\\_CORE\\_00361\]](#page-62-4) [\[SWS\\_CORE\\_00400\]](#page-58-3) [\[SWS\\_CORE\\_00411\]](#page-58-4) [\[SWS\\_CORE\\_00412\]](#page-59-1) [\[SWS\\_CORE\\_00421\]](#page-59-2) [\[SWS\\_CORE\\_00431\]](#page-59-3) [\[SWS\\_CORE\\_00432\]](#page-60-0) [\[SWS\\_CORE\\_00441\]](#page-60-1) [\[SWS\\_CORE\\_00442\]](#page-60-2) [\[SWS\\_CORE\\_00443\]](#page-60-3) [\[SWS\\_CORE\\_00444\]](#page-61-1) [\[SWS\\_CORE\\_00480\]](#page-61-2)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

8 of 108

[\[SWS\\_CORE\\_00490\]](#page-62-5) [\[SWS\\_CORE\\_00501\]](#page-27-1) [\[SWS\\_CORE\\_00511\]](#page-27-2) [\[SWS\\_CORE\\_00512\]](#page-28-0) [\[SWS\\_CORE\\_00513\]](#page-28-1) [\[SWS\\_CORE\\_00514\]](#page-29-0) [\[SWS\\_CORE\\_00515\]](#page-29-1) [\[SWS\\_CORE\\_00516\]](#page-29-2) [\[SWS\\_CORE\\_00517\]](#page-30-1) [\[SWS\\_CORE\\_00518\]](#page-30-2) [\[SWS\\_CORE\\_00601\]](#page-30-3) [\[SWS\\_CORE\\_00611\]](#page-31-0) [\[SWS\\_CORE\\_00612\]](#page-31-1) [\[SWS\\_CORE\\_00613\]](#page-31-2) [\[SWS\\_CORE\\_00701\]](#page-32-1) [\[SWS\\_CORE\\_00711\]](#page-32-2) [\[SWS\\_CORE\\_00712\]](#page-32-3) [\[SWS\\_CORE\\_00721\]](#page-33-0) [\[SWS\\_CORE\\_00722\]](#page-33-1) [\[SWS\\_CORE\\_00723\]](#page-33-2) [\[SWS\\_CORE\\_00724\]](#page-33-3) [\[SWS\\_CORE\\_00725\]](#page-34-0) [\[SWS\\_CORE\\_00726\]](#page-34-1) [\[SWS\\_CORE\\_00731\]](#page-34-2) [\[SWS\\_CORE\\_00732\]](#page-34-3) [\[SWS\\_CORE\\_00733\]](#page-35-0) [\[SWS\\_CORE\\_00734\]](#page-35-1) [\[SWS\\_CORE\\_00735\]](#page-35-2) [\[SWS\\_CORE\\_00736\]](#page-36-0) [\[SWS\\_CORE\\_00742\]](#page-36-1) [\[SWS\\_CORE\\_00743\]](#page-37-0) [\[SWS\\_CORE\\_00744\]](#page-37-1) [\[SWS\\_CORE\\_00745\]](#page-37-2) [\[SWS\\_CORE\\_00751\]](#page-38-0) [\[SWS\\_CORE\\_00752\]](#page-38-1) [\[SWS\\_CORE\\_00753\]](#page-38-2) [\[SWS\\_CORE\\_00754\]](#page-39-0) [\[SWS\\_CORE\\_00755\]](#page-39-1) [\[SWS\\_CORE\\_00756\]](#page-39-2) [\[SWS\\_CORE\\_00757\]](#page-39-3) [\[SWS\\_CORE\\_00758\]](#page-40-0) [\[SWS\\_CORE\\_00761\]](#page-40-1) [\[SWS\\_CORE\\_00762\]](#page-40-2) [\[SWS\\_CORE\\_00763\]](#page-41-0) [\[SWS\\_CORE\\_00765\]](#page-41-1) [\[SWS\\_CORE\\_00766\]](#page-41-2) [\[SWS\\_CORE\\_00767\]](#page-42-0) [\[SWS\\_CORE\\_00768\]](#page-42-1)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

9 of 108

[\[SWS\\_CORE\\_00796\]](#page-51-1) [\[SWS\\_CORE\\_00801\]](#page-43-1) [\[SWS\\_CORE\\_00811\]](#page-43-2) [\[SWS\\_CORE\\_00812\]](#page-44-0) [\[SWS\\_CORE\\_00821\]](#page-44-1) [\[SWS\\_CORE\\_00823\]](#page-44-2) [\[SWS\\_CORE\\_00824\]](#page-44-3) [\[SWS\\_CORE\\_00825\]](#page-45-0) [\[SWS\\_CORE\\_00826\]](#page-45-1) [\[SWS\\_CORE\\_00827\]](#page-45-2) [\[SWS\\_CORE\\_00831\]](#page-45-3) [\[SWS\\_CORE\\_00834\]](#page-46-0) [\[SWS\\_CORE\\_00835\]](#page-46-1) [\[SWS\\_CORE\\_00836\]](#page-46-2) [\[SWS\\_CORE\\_00842\]](#page-47-0) [\[SWS\\_CORE\\_00843\]](#page-47-1) [\[SWS\\_CORE\\_00844\]](#page-48-0) [\[SWS\\_CORE\\_00845\]](#page-48-1) [\[SWS\\_CORE\\_00851\]](#page-48-2) [\[SWS\\_CORE\\_00852\]](#page-49-0) [\[SWS\\_CORE\\_00855\]](#page-49-1) [\[SWS\\_CORE\\_00857\]](#page-49-2) [\[SWS\\_CORE\\_00858\]](#page-50-0) [\[SWS\\_CORE\\_00863\]](#page-50-1) [\[SWS\\_CORE\\_00865\]](#page-50-2) [\[SWS\\_CORE\\_00866\]](#page-51-2) [\[SWS\\_CORE\\_01030\]](#page-75-1) [\[SWS\\_CORE\\_01031\]](#page-75-2) [\[SWS\\_CORE\\_01033\]](#page-74-1) [\[SWS\\_CORE\\_01096\]](#page-75-3) [\[SWS\\_CORE\\_01201\]](#page-71-3) [\[SWS\\_CORE\\_01296\]](#page-72-1) [\[SWS\\_CORE\\_01301\]](#page-72-2) [\[SWS\\_CORE\\_01390\]](#page-72-3) [\[SWS\\_CORE\\_01391\]](#page-72-4) [\[SWS\\_CORE\\_01392\]](#page-72-5) [\[SWS\\_CORE\\_01393\]](#page-73-1) [\[SWS\\_CORE\\_01394\]](#page-73-2) [\[SWS\\_CORE\\_01395\]](#page-73-3) [\[SWS\\_CORE\\_01396\]](#page-73-4) [\[SWS\\_CORE\\_01400\]](#page-73-5) [\[SWS\\_CORE\\_01496\]](#page-74-2) [\[SWS\\_CORE\\_01601\]](#page-75-4) [\[SWS\\_CORE\\_01696\]](#page-75-5) [\[SWS\\_CORE\\_01900\]](#page-81-0) [\[SWS\\_CORE\\_01901\]](#page-80-1) [\[SWS\\_CORE\\_01911\]](#page-81-1) [\[SWS\\_CORE\\_01912\]](#page-81-2)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

10 of 108

[\[SWS\\_CORE\\_01913\]](#page-81-3) [\[SWS\\_CORE\\_01914\]](#page-82-0) [\[SWS\\_CORE\\_01915\]](#page-82-1) [\[SWS\\_CORE\\_01916\]](#page-82-2) [\[SWS\\_CORE\\_01917\]](#page-83-0) [\[SWS\\_CORE\\_01918\]](#page-83-1) [\[SWS\\_CORE\\_01919\]](#page-83-2) [\[SWS\\_CORE\\_01920\]](#page-84-0) [\[SWS\\_CORE\\_01921\]](#page-82-3) [\[SWS\\_CORE\\_01931\]](#page-84-1) [\[SWS\\_CORE\\_01941\]](#page-84-2) [\[SWS\\_CORE\\_01942\]](#page-84-3) [\[SWS\\_CORE\\_01943\]](#page-85-0) [\[SWS\\_CORE\\_01944\]](#page-85-1) [\[SWS\\_CORE\\_01945\]](#page-85-2) [\[SWS\\_CORE\\_01946\]](#page-86-0) [\[SWS\\_CORE\\_01947\]](#page-86-1) [\[SWS\\_CORE\\_01948\]](#page-87-0) [\[SWS\\_CORE\\_01949\]](#page-87-1) [\[SWS\\_CORE\\_01950\]](#page-87-2) [\[SWS\\_CORE\\_01951\]](#page-88-0) [\[SWS\\_CORE\\_01952\]](#page-88-1) [\[SWS\\_CORE\\_01961\]](#page-88-2) [\[SWS\\_CORE\\_01962\]](#page-89-0) [\[SWS\\_CORE\\_01963\]](#page-89-1) [\[SWS\\_CORE\\_01964\]](#page-89-2) [\[SWS\\_CORE\\_01965\]](#page-90-0) [\[SWS\\_CORE\\_01966\]](#page-90-1) [\[SWS\\_CORE\\_01967\]](#page-90-2) [\[SWS\\_CORE\\_01968\]](#page-91-0) [\[SWS\\_CORE\\_01969\]](#page-91-1) [\[SWS\\_CORE\\_01970\]](#page-91-2) [\[SWS\\_CORE\\_01971\]](#page-92-0) [\[SWS\\_CORE\\_01972\]](#page-92-1) [\[SWS\\_CORE\\_01973\]](#page-92-2) [\[SWS\\_CORE\\_01974\]](#page-93-0) [\[SWS\\_CORE\\_01975\]](#page-93-1) [\[SWS\\_CORE\\_01976\]](#page-93-2) [\[SWS\\_CORE\\_01977\]](#page-94-0) [\[SWS\\_CORE\\_01978\]](#page-94-1) [\[SWS\\_CORE\\_01979\]](#page-94-2) [\[SWS\\_CORE\\_01990\]](#page-94-3) [\[SWS\\_CORE\\_01991\]](#page-95-0) [\[SWS\\_CORE\\_01992\]](#page-95-1) [\[SWS\\_CORE\\_01993\]](#page-95-2) [\[SWS\\_CORE\\_01994\]](#page-96-1) [\[SWS\\_CORE\\_02001\]](#page-76-2) [\[SWS\\_CORE\\_03001\]](#page-76-3)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

11 of 108

[\[SWS\\_CORE\\_03296\]](#page-80-2) [\[SWS\\_CORE\\_03301\]](#page-76-4) [\[SWS\\_CORE\\_03302\]](#page-76-5) [\[SWS\\_CORE\\_03303\]](#page-77-0) [\[SWS\\_CORE\\_03304\]](#page-77-1) [\[SWS\\_CORE\\_03305\]](#page-77-2) [\[SWS\\_CORE\\_03306\]](#page-77-3) [\[SWS\\_CORE\\_03307\]](#page-77-4) [\[SWS\\_CORE\\_03308\]](#page-77-5) [\[SWS\\_CORE\\_03309\]](#page-77-6) [\[SWS\\_CORE\\_03310\]](#page-77-7) [\[SWS\\_CORE\\_03311\]](#page-78-0) [\[SWS\\_CORE\\_03312\]](#page-78-1) [\[SWS\\_CORE\\_03313\]](#page-78-2) [\[SWS\\_CORE\\_03314\]](#page-78-3) [\[SWS\\_CORE\\_03315\]](#page-78-4) [\[SWS\\_CORE\\_03316\]](#page-78-5) [\[SWS\\_CORE\\_03317\]](#page-78-6) [\[SWS\\_CORE\\_03318\]](#page-79-0) [\[SWS\\_CORE\\_03319\]](#page-79-1) [\[SWS\\_CORE\\_03320\]](#page-79-2) [\[SWS\\_CORE\\_03321\]](#page-79-3) [\[SWS\\_CORE\\_03322\]](#page-79-4) [\[SWS\\_CORE\\_03323\]](#page-79-5) [\[SWS\\_CORE\\_04011\]](#page-101-3) [\[SWS\\_CORE\\_04012\]](#page-101-4) [\[SWS\\_CORE\\_04013\]](#page-101-5) [\[SWS\\_CORE\\_04021\]](#page-102-2) [\[SWS\\_CORE\\_04022\]](#page-102-3) [\[SWS\\_CORE\\_04031\]](#page-102-4) [\[SWS\\_CORE\\_04032\]](#page-103-1) [\[SWS\\_CORE\\_04110\]](#page-103-2) [\[SWS\\_CORE\\_04111\]](#page-103-3) [\[SWS\\_CORE\\_04112\]](#page-104-0) [\[SWS\\_CORE\\_04113\]](#page-104-1) [\[SWS\\_CORE\\_04120\]](#page-104-2) [\[SWS\\_CORE\\_04121\]](#page-105-0) [\[SWS\\_CORE\\_04130\]](#page-105-1) [\[SWS\\_CORE\\_04131\]](#page-105-2) [\[SWS\\_CORE\\_04132\]](#page-106-1)

[\[SWS\\_CORE\\_10001\]](#page-106-2) [\[SWS\\_CORE\\_10002\]](#page-107-0)

[\[SWS\\_CORE\\_08001\]](#page-97-0) [\[SWS\\_CORE\\_08021\]](#page-97-1) [\[SWS\\_CORE\\_08022\]](#page-97-2) [\[SWS\\_CORE\\_08029\]](#page-97-3) [\[SWS\\_CORE\\_08031\]](#page-98-0) [\[SWS\\_CORE\\_08041\]](#page-100-0) [\[SWS\\_CORE\\_08042\]](#page-98-1) [\[SWS\\_CORE\\_08043\]](#page-98-2) [\[SWS\\_CORE\\_08044\]](#page-99-0) [\[SWS\\_CORE\\_08045\]](#page-99-1) [\[SWS\\_CORE\\_08046\]](#page-99-2) [\[SWS\\_CORE\\_08090\]](#page-100-1)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Requirement Description Satisfied by**

<span id="page-11-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

12 of 108

<span id="page-11-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

development of reliable systems

to specify system development

— AUTOSAR CONFIDENTIAL —

This chapter describes the concepts that are introduced with this Functional Cluster, which only consists of data types and helper functions. Particular emphasis is put on

During execution of an implementation of Adaptive Platform APIs, different error conditions might be detected and need to be handled and/or reported. Based on the nature and the handling of these errors, the following two types of errors can be distinguished:

**Fatal Error:** This kind of error cannot be handled properly by the Adaptive Applica-

tion and thus leads to termination of the Adaptive Application. Typical examples

• Unchecked Exceptions (according to [\[3,](#page-4-6) AUTOSAR CPP14 guidelines]), thrown by internal methods used to implement Adaptive Platform APIs (e.g.,

• errors which prevent any further operation of the respective process (e.g.,

• errors which are effectively configuration or programming errors (e.g., a vio-

Application and usually does not lead to termination of the Adaptive Application. In many cases, this kind of error is even explicitly modeled in the Manifest by

**Non-Fatal Error:** This kind of error can and should be handled by the Adaptive

The C language largely relies on error codes for any kind of error handling. While it also has the setjmp/longjmp facility for performing "non-local gotos", its use for error handling is not widespread, mostly due to the difficulty of reliably avoiding resource

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

An example might be a failure to read data from a network socket.

<span id="page-12-0"></span>**7 Functional Specification**

error handling.

leaks.

13 of 108

• return values

• out parameters

<span id="page-12-1"></span>**7.1 Error handling**

<span id="page-12-2"></span>**7.1.1 Types of errors**

for this kind of errors are:

due to out of memory situations)

encrypted communication channel not available)

lated pre- or post-condition of a function)

means of Checked Errors (see section [7.1.3\)](#page-13-0).

<span id="page-12-3"></span>**7.1.2 Traditional error handling in C and C++**

Error codes in C come in several flavors:

Typically, these error codes in C are plain int variables, making them a very low-level

C++ inherited these approaches to error handling from C (not least due to the inheritance of the C standard library as part of the C++ standard), but it also introduced exceptions as an alternative means of error propagation. There are many advantages of using exceptions for error propagation, which is why the C++ standard library gen-

Notwithstanding the advantages of exceptions, error codes are still in widespread use in C++, even within the standard library. Some of that can be explained with concerns about binary compatibility with C, but many new libraries still prefer error codes to

• with exceptions, it can be difficult to reason about a program's control flow

• exceptions have much higher runtime cost than error codes (either in general, or

The first of these reasons concerns both humans and code analysis tools. Because exceptions are, in effect, a kind of hidden control flow, a C++ function that seems to contain only a single return statement might in fact have many additional function returns due to exceptions. That can make such a function hard to review for humans,

The second one is even more critical in the context of developing safety-critical software. The specification of C++ exceptions pose significant problems for C++ compiler vendors that want their products be certified for development of safety-critical software. In fact, ASIL-certified C++ compilers generally do not support exceptions at all. One particular problem with exceptions is that exception handling, as specified for C++, implies the use of dynamic memory allocation, which generally has non-predictable or even unbounded execution time. This makes exceptions currently unsuitable for devel-

In [\[3,](#page-4-6) AUTOSAR CPP14 guidelines], there is a strict separation between Checked Exception and Unchecked Exception. These terms are inspired by the Java Pro-

Unchecked Exceptions can occur in almost any API call (except for API calls that are marked with noexcept, of course); they are never formally modeled in the AUTOSAR Manifest and are implementation specific. An Unchecked Exception represents an error from which a program typically cannot recover. It is an instance of

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

• error singletons (e.g. errno)

erally relies on them for error propagation.

exceptions. Reasons for that include:

only in the case of failure, i.e. exception-thrown)

but also hard to analyse for static code analysis tools.

<span id="page-13-0"></span>**7.1.3 Checked versus Unchecked Exceptions**

gramming Language's use of exceptions.

Fatal Error, as defined in section [7.1.1.](#page-12-2)

14 of 108

opment of certain safety-critical software in the automotive industry.

facility without any type safety.

In contrast, Checked Exceptions only occur in specific API calls, and their occurrence is formally specified in the API. A Checked Exception represents an error that is expected and from which the application can reasonably be expected to recover. It

In contrast to released versions of this document prior to R18-10 of the Adaptive Platform, Checked Exception errors are not directly reported via C++ exceptions.

A Checked Error can be viewed as a generalization of Checked Exception; it is an abstract "error" that "contains" both an error code and an exception, and it can be "realized" as either of them. The same holds for Unchecked Error and Unchecked

Within the Adaptive Platform, synchronous Checked Errors are reported via ara::core::Result objects containing an ara::core::ErrorCode. Asynchronous Checked Errors are reported via ara::core::Future objects that ef-

In case a Fatal Error is detected during execution of Adaptive Platform APIs, the fol-

<span id="page-14-2"></span>**[SWS\_CORE\_00001]**{DRAFT} **Handling of Fatal Errors** d The incident shall be logged (if logging is enabled for the respective Functional Cluster of the Adaptive Plat-

• raising an Unchecked Exception (which in turn shall lead to the respective process to be terminated by a call to std::terminate(), possibly after execu-

• explicitly terminating the process abnormally (e.g., by calling std::terminate

In case a Non-Fatal Error is detected durign execution of Adaptive Platform APIs, the

<span id="page-14-3"></span>**[SWS\_CORE\_00002]**{DRAFT} **Handling of Non-Fatal Errors** d The error shall be returned from the function as an instance of ara::core::Result. c*[\(RS\\_AP\\_00128\)](#page-6-1)*

As its name implies, ara::core::ErrorCode is a form of error code; however, it is a class type, loosely modeled on std::error\_code, and thus allows much more sophisticated handling of errors than the simple error codes as used in typical C APIs.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

form implementation), and the operation shall be terminated by either:

is an instance of Non-Fatal Error, as defined in section [7.1.1.](#page-12-2)

Therefore, they will henceforth be referenced as Checked Errors.

<span id="page-14-0"></span>**7.1.4 Error handling in the Adaptive Platform**

fectively contain ara::core::Result objects.

lowing error handling shall be performed:

tion of cleanup code), or by

following error handling shall be performed:

or std::abort)

c*[\(RS\\_AP\\_00128\)](#page-6-1)*

<span id="page-14-1"></span>**7.1.4.1 ErrorCode**

15 of 108

Exception.

It always contains a low-level error code value and a reference to an error do-

The error code value is an enumeration, typically a scoped one. When stored into a ara::core::ErrorCode, it is type-erased into an integral type and thus handled similarly to a C-style error code. The error domain reference defines the context for which the error code value is applicable and thus provides some measure of type

An ara::core::ErrorCode also contains a support data value, which *can* be defined by an implementation of the Adaptive Platform to give a vendor-specific addi-

In addition to that, ara::core::ErrorCode can also optionally contain a userdefined message string. This is stored in the form of a non-owning pointer, so the lifetime of this string must match or exceed that of the ara::core::ErrorCode object. Typically, a string literal should be used, to ensure it has static storage duration.

ara::core::ErrorCode instances are usually not created directly, but only via the

An ara::core::ErrorCode is not restricted to any known set of error domains. Its internal type erasure of the enumeration makes sure that it is a simple (i.e., non-

However, comparison of two ara::core::ErrorCode instances only considers the error code value and the error domain reference; the user-defined message and the support data value members are not considered for checking equality. This is due to the way ara::core::ErrorCode instances are usually compared

Each of these comparisons will create a temporary ara::core::ErrorCode object for the right-hand side of the comparison, and then compare ec against that. Such automatically created instances naturally do not contain any meaningful user-defined

As ara::core::ErrorCode is fully constexpr-capable, creation of this temporary instance is usually free of any runtime cost (assuming that the ErrorDomain subclass

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

forwarding form of the function ara::core::Result::FromError.

templated) type which can contain arbitrary errors from arbitrary domains.

main.

safety.

tional piece of data about the error.

against a known set of errors for which to check:

<sup>4</sup> else if (ec == AnotherEnum::another\_error)

has also been made constexpr-capable, see below).

<sup>2</sup> if (ec == MyEnum::some\_error)

message or support data value.

<sup>1</sup> ErrorCode ec = ...

<sup>3</sup> // ...

<sup>5</sup> // ...

16 of 108

ara::core::ErrorDomain is the abstract base class for concrete error domains that are defined within Functional Clusters or even Adaptive Applications. This class is

An error domain has an associated error code enumeration and an associated base exception type. Both these are usually defined in the same namespace as the ara::core::ErrorDomain subclass. For normalized access to these associated types, type aliases with standardized names are defined within the ara::core::ErrorDomain subclass. This makes the ErrorDomain subclass the

Identity of error domains is defined in terms of unique identifiers. AUTOSAR-defined error domains are given standardized identifiers; user-defined error domains are also

The ara::core::ErrorDomain class definition requires this unique identifier to be of unsigned 64 bit integer type (std::uint64\_t). The range of possible values is large enough to apply UUID-like generation patterns (for UID-64) even if typical UUIDs have 128 bits and are thus larger than that. When a new error domain is created (either an AUTOSAR defined or an user defined one) an according Id shall be randomly generated, which represents this error domain. The uniqueness and standardization of such an Id per error domain is mandatory, since the exchange of information on occured errors between callee and caller (potentially located at different ECUs) is based

Given this definition of identity of error domains, it usually makes sense to have only one single instance of each ara::core::ErrorDomain subclass. While new instances of these subclasses can be created by calling their constructors, the recommended way to gain access to these subclasses is to call their global accessor functions. For instance, the error domain class ara::core::FutureErrorDomain is referenced by calling ara::core::GetFutureDomain; within any process space,

For error domains that are modelled in ARXML (as ApApplicationErrorDomain), the C++ language binding will create a C++ class for each such ApApplicationErrorDomain. This C++ class will be a subclass of ara::core::ErrorDomain, and its name

ara::core has two pre-defined error domains, called PosixErrorDomain (containing the set of errors defined by the POSIX standard; these are equivalent to std::errc from [\[4\]](#page-4-7)) and FutureErrorDomain (containing errors equivalent to those

Application programmers usually do not interact with class ara::core::ErrorDomain or its subclasses directly; most access is done via

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

this will always return a reference to the same global instance of this class.

loosely based on std::error\_category, but differs significantly from it.

<span id="page-16-0"></span>**7.1.4.2 ErrorDomain**

root of all data about errors.

on this Id.

required to define unique identifiers.

will follow a standard scheme.

defined by std::future\_errc).

ara::core::ErrorCode.

17 of 108

The ara::core::Result type follows the ValueOrError concept from the C++ proposal p0786 [\[5\]](#page-4-8). It either contains a value (of type ValueType), or an error (of type ErrorType). Both ValueType and ErrorType are template parameters of ara::core::Result, and due to their templated nature, both value and error can be of any type. However, ErrorType is defaulted to ara::core::ErrorCode, and it is

ara::core::Result acts as a "wrapper type" that connects the exceptionless API approach using ara::core::ErrorCode with C++ exceptions. As there is a direct mapping between ara::core::ErrorCode and a domainspecific exception type, ara::core::Result allows to "transform" its embedded ara::core::ErrorCode into the appropriate exception type, by calling

ara::core::Future and its companion class ara::core::Promise are closely modeled on std::future and std::promise, but have been adapted to interoperate with ara::core::Result. Similar to ara::core::Result described in section [7.1.4.3,](#page-17-0) the class ara::core::Future either contains a value, or an error (the Future first has to be in "ready" state, though). Class ara::core::Promise has been adapted in two aspects: Promise::set\_exception has been removed, and Promise::SetError has been introduced in its stead. For ara::core::Future, there is a new member function Future::GetResult that is similar to Future::get, but never throws an exception and returns a ara::core::Result in-

Thus, ara::core::Future as return type allows the same dual approach to error handling as ara::core::Result, in that it either works exception-based (with Fu-

ara::core::Result is a type used for returning values or errors from a *synchronous* function call, whereas ara::core::Future is a type used for returning values or

By using the classes listed above, all APIs of the Adaptive Platform can be used with either an exception-based or an exception-less workflow. No API function will ever throw a Checked Exception; it will always return a Checked Error in the form of a ara::core::Result return value instead. The class ara::core::Result then

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

ture::get), or exception-free (with Future::GetResult).

allows "converting" an ara::core::ErrorCode into an exception.

errors from an *asynchronous* function call.

<span id="page-17-2"></span>**7.1.5 Duality of ErrorCode and exceptions**

expected that this assignment is kept throughout the Adaptive Platform.

ara::core::Result::ValueOrThrow.

<span id="page-17-1"></span>**7.1.4.4 Future and Promise**

stead.

18 of 108

<span id="page-17-0"></span>**7.1.4.3 Result**

When working with a C++ compiler that does not support exceptions at all (or one that has been configured to disable them with an option such as g++'s -fnoexceptions), all API functions still show the same behavior. What *does* differ then is that ara::core::Result::ValueOrThrow is not defined - this member function is

Any Unchecked Exceptions thrown from code from such a compiler will be transformed into calls to std::terminate. As an Unchecked Error is not assumed to be recoverable, termination of the application is the logical consequence. Orderly shutdown of the application in this case can be done through a C++ terminate han-

The Adaptive Platform defines a base exception type ara::core::Exception for all exceptions defined in the standard. This exception takes a ara::core::ErrorCode object as mandatory constructor argument, similar to the way std::system\_error

Below this exception base type, there an additional layer of exception base types, one

For error domains that are modelled in ARXML, the C++ language binding will generate an exception class in addition to the ErrorDomain subclass (which is described in section [7.1.4.2\)](#page-16-0). This exception class also conforms to a standard naming scheme: <shortname> of ApApplicationErrorDomain plus "Exception" suffix (this makes it distinguishable from the ErrorDomain subclass itself). It is located in the same namespace

Any new software module with significant logical separation from all existing modules

Defining an own error domain firstly consists of defining an enumeration describing all known error situations of the new software module. Then, a new class must be created that derives from ara::core::ErrorDomain and defines all the mandatory members. One of these members is a type alias (called Errc) for the enumeration; another member is a type alias (called Exception) for an exception base class for

In addition, a global accessor function for the new error domain class should be defined. For an error domain class MyErrorDomain, the accessor function should be named something like GetMyErrorDomain. This accessor function should return a reference to a single global instance of that class. This accessor function should be

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

of the Adaptive Platform should define one or more own error domains.

only defined when the compiler does support exceptions.

takes a std::error\_code argument for construction.

as the corresponding ErrorDomain subclass.

<span id="page-18-1"></span>**7.1.7 Creating new error domains**

dler.

<span id="page-18-0"></span>**7.1.6 Exception hierarchy**

for each error domain.

this new error domain.

19 of 108

fully constexpr-capable; this in turn implies that the ErrorDomain subclass also

And finally, a global factory function ara::core::MakeErrorCode should be defined, which is implicitly used by the convenience constructors of class ara::core::ErrorCode. This factory function will make use of the global accessor function for the error domain subclass, and call the type-erased constructor of class

Each error domain has an identifier that is used to determine equality of error domains. The error domains that are pre-defined by the Adaptive Platform have standardized identifiers. Application-specific error domains should make sure their identifiers are

<sup>5</sup> enum class <ApApplicationErrorDomain.SN>Errc : ara::core::ErrorDomain::

<sup>13</sup> <ApApplicationErrorDomain.SN>Exception(ara::core::ErrorCode&& err);

<sup>16</sup> class <ApApplicationErrorDomain.SN>ErrorDomain : public ara::core::

The following C++ pseudo code illustrates how these definitions come together:

<sup>10</sup> class <ApApplicationErrorDomain.SN>Exception : public ara::core::

<sup>2</sup> // How to define <ApApplicationErrorDomain.SN>?

<sup>19</sup> using Errc = <ApApplicationErrorDomain.SN>Errc;

<sup>23</sup> char const\* Name() const noexcept override;

noexcept override;

false) override;

<sup>20</sup> using Exception = <ApApplicationErrorDomain.SN>Exception;

<sup>22</sup> constexpr <ApApplicationErrorDomain.SN>ErrorDomain() noexcept;

<sup>24</sup> char const\* Message(ara::core::ErrorDomain::CodeType errorCode) const

<sup>25</sup> void ThrowAsException(ara::core::ErrorCode errorCode) const noexcept(

<sup>28</sup> constexpr ErrorDomain const& <ApApplicationErrorDomain.SN>ErrorDomain()

code, ara::core::ErrorDomain::SupportDataType data, char const\*

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<sup>30</sup> constexpr ErrorCode MakeErrorCode(<ApApplicationErrorDomain.SN>Errc

— AUTOSAR CONFIDENTIAL —

should be constexpr-constructible.

<sup>3</sup> // How to define enum values?

ara::core::ErrorCode.

CodeType

Exception

ErrorDomain

system-wide unique.

1

4

<sup>6</sup> {

<sup>8</sup> }; 9

<sup>11</sup> {

<sup>14</sup> }; 15

<sup>17</sup> {

21

<sup>26</sup> }; 27

29

20 of 108

;

message);

<sup>7</sup> // ...

<sup>12</sup> public:

<sup>18</sup> public:

<span id="page-20-4"></span>**[SWS\_CORE\_00010]**{DRAFT} **AUTOSAR error domain range** d All error domains shall have a system-wide unique identifier that is represented as a 64-bit unsigned integer value. Identifiers that have their top bit (i.e. bit #63) set are reserved for AUTOSAR-defined error domains; all user-defined error domains shall have the top

<span id="page-20-5"></span>**[SWS\_CORE\_00012]**{DRAFT} **The POSIX error domain** d There shall be an error domain ara::core::PosixErrorDomain for errors defined by POSIX.1 in terms of errno values. It shall have the shortname Posix and the identifier

<span id="page-20-6"></span>**[SWS\_CORE\_00013]**{DRAFT} **The Future error domain** d There shall be an error domain ara::core::FutureErrorDomain for all errors originating from the interaction of the classes ara::core::Future and ara::core::Promise. It shall have the shortname Future and the identifier 0x8000'0000'0000'0013. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

In addition to AUTOSAR-devised data types, which are mentioned in the previous sections, the Adaptive Platform also contains a number of generic data types and helper

**[SWS\_CORE\_00040]**{DRAFT} **Errors originating from C++ standard classes** d For the classes Array, Vector, Map, Variant, String, and StringView specified below in terms of the corresponding classes of the C++ standard, all functions that are specified by [\[4,](#page-4-7) the C++11 standard], [\[6,](#page-4-9) the C++17 standard], or [\[7,](#page-4-10) the draft C++20 standard] to throw any exceptions, are instead specified to generate an Unchecked Error, which shall be handled as described in [\[SWS\\_CORE\\_00001\]](#page-14-2). The exact type of a thrown

These types are already contained in the [\[4,](#page-4-7) C++11 standard]; however, types with almost identical behavior are re-defined within the ara::core namespace. The reason for this is that the memory allocation behavior of the std:: types is often unsuitable for automotive purposes. Thus, the ara::core ones define their own memory allocation

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-20-0"></span>**7.1.8 AUTOSAR error domains**

bit of their identifier set to 0. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

0x8000'0000'0000'0012. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-20-2"></span>**7.2.1 Types derived from the C++ standard**

exception is unspecified in these cases. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

Examples for such data types are: Vector, Map, and String.

<span id="page-20-3"></span>**7.2.1.1 Types taken from the C++11 standard**

<span id="page-20-1"></span>**7.2 Advanced data types**

<span id="page-20-7"></span>functions.

behavior.

21 of 108

<span id="page-21-0"></span>**7.2.1.2 Types taken from newer C++ standards**

<span id="page-21-1"></span>**7.3 Text encoding**

22 of 108

*code points* or *grapheme clusters*.

they are necessary for certain constructs of the Manifest.

These types have been defined in or proposed for a newer C++ standard, and the Adaptive Platform includes them into the ara::core namespace, usually because

The Adaptive Platform strongly encourages developers to use UTF-8 for all non-ASCII text – or, rather, because ASCII is a strict subset of UTF-8, to use UTF-8 for all text resources. The types ara::core::String and ara::core::StringView are wellsuited for this purpose, as they allow arbitrary 8-bit code units as their content. Please note, however, that e.g. ara::core::String::size() follows C++ tradition and returns the number of *code units* (i.e. bytes for UTF-8), not anything like the number of

There currently is no support within the ara::core namespace for "wide character" strings, including UTF-16-encoded ones. It is recommended to convert any textual data into a ara::core::String object with UTF-8 encoding for further processing.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Examples for such data types are: StringView, Span, Optional, and Variant.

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

<span id="page-22-0"></span>**8 API specification**

<span id="page-22-1"></span>**8.1 ErrorDomain data type**

<span id="page-22-2"></span>class for error domain implementations.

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

<span id="page-22-4"></span>**[SWS\_CORE\_00122]**{DRAFT} d

*Kind:* type alias

*Derived from:* std::int32\_t

*Kind:* class

<span id="page-22-3"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

23 of 108

symbols have public visibility unless otherwise noted.

4

*Syntax:* using ara::core::ErrorDomain::SupportDataType = std::int32\_t;

*Header file:* #include "ara/core/error\_domain.h"

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-23-3"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

24 of 108

<span id="page-23-0"></span>**[SWS\_CORE\_00123]**{DRAFT} d

*Kind:* type alias

*Derived from:* std::int32\_t

<span id="page-23-1"></span>**[SWS\_CORE\_00131]**{DRAFT} d

<span id="page-23-2"></span>**[SWS\_CORE\_00132]**{DRAFT} d

**[SWS\_CORE\_00135]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move construction shall be disabled. .

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy construction shall be disabled. .

*Kind:* function

*Description:* Alias type for a domain-specific error code value .

*Symbol:* ara::core::ErrorDomain::SupportDataType

*Description:* Alias type for vendor-specific supplementary data .

*Symbol:* ara::core::ErrorDomain::ErrorDomain(ErrorDomain const &)

*Syntax:* ErrorDomain (ErrorDomain const &)=delete;

*Symbol:* ara::core::ErrorDomain::ErrorDomain(ErrorDomain &&)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* ErrorDomain (ErrorDomain &&)=delete;

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Kind:* function

*Visibility:* protected

*Exception Safety:* noexcept

<span id="page-24-2"></span>**[SWS\_CORE\_00136]**{DRAFT} d

*Kind:* function

*Visibility:* protected

*Description:* Destructor.

<span id="page-24-0"></span>**[SWS\_CORE\_00133]**{DRAFT} d

<span id="page-24-1"></span>**[SWS\_CORE\_00134]**{DRAFT} d

*Kind:* function

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy assignment shall be disabled. .

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

25 of 108

*Symbol:* ara::core::ErrorDomain::ErrorDomain(IdType id)

*Description:* Construct a new instance with the given identifier.

*Syntax:* explicit constexpr ErrorDomain (IdType id) noexcept;

Identifiers are expected to be system-wide unique.

virtual functions, no polymorphic destruction is needed.

This dtor is non-virtual (and trivial) so that this class can be a literal type. While this class has

*Parameters (in):* id the unique identifier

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

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-25-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

26 of 108

<span id="page-25-0"></span>**[SWS\_CORE\_00137]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-25-1"></span>**[SWS\_CORE\_00138]**{DRAFT} d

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

The return value is undefined if the errorCode did not originate from this error domain. The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

*Description:* Return the unique domain identifier.

*Symbol:* ara::core::ErrorDomain::Name() *Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the name of this error domain.

*Syntax:* virtual char const\* Name () const noexcept=0;

*Symbol:* ara::core::ErrorDomain::Message(CodeType errorCode)

*Description:* Return a textual representation of the given error code.

noexcept(false)=0; *Parameters (in):* errorCode the ErrorCode

<span id="page-26-0"></span>**[SWS\_CORE\_00152]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-26-1"></span>**[SWS\_CORE\_00153]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-26-2"></span>**[SWS\_CORE\_00154]**{DRAFT} d

*Scope:* class ara::core::ErrorDomain

*Kind:* function

*Return value:* None

27 of 108

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

4

This section describes the ara::core::ErrorCode type that describes a domain-

*Symbol:* ara::core::ErrorCode::ErrorCode(EnumT e, ErrorDomain::SupportDataType data=0, char const

5

— AUTOSAR CONFIDENTIAL —

char const \*userMessage=nullptr) noexcept; *Template param:* EnumT an enum type that contains error code values

The thrown exception will contain the given ErrorCode.

This function will determine the appropriate exception type for the given ErrorCode and throw it.

An ErrorCode contains a raw error code value and an error domain. The raw error code value is

constexpr ErrorCode (EnumT e, ErrorDomain::SupportDataType data=0,

data optional vendor-specific supplementary error context data

userMessage an optional user-defined custom static message text (null-terminated)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

e a domain-specific error code value

*Exception Safety:* noexcept

<span id="page-27-0"></span>**8.2 ErrorCode data type**

<span id="page-27-1"></span>**[SWS\_CORE\_00501]**{DRAFT} d

*Symbol:* ara::core::ErrorCode *Scope:* namespace ara::core

<span id="page-27-2"></span>**[SWS\_CORE\_00511]**{DRAFT} d

*Scope:* class ara::core::ErrorCode *Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h"

*Kind:* function

*Exception Safety:* noexcept

*Syntax:* class ErrorCode {...}; *Header file:* #include "ara/core/error\_code.h" *Description:* Encapsulation of an error code.

specific to this error domain.

\*userMessage=nullptr)

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

specific error.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Parameters (in):*

28 of 108

*Header file:* #include "ara/core/error\_domain.h" *Description:* Throw the given error as exception.

4

*Symbol:* ara::core::ErrorCode::ErrorCode(EnumT e, char const \*userMessage, ErrorDomain::Support

*Symbol:* ara::core::ErrorCode::ErrorCode(ErrorDomain::CodeType value, ErrorDomain const &domain,

*Syntax:* constexpr ErrorCode (ErrorDomain::CodeType value, ErrorDomain const

5

— AUTOSAR CONFIDENTIAL —

ErrorDomain::SupportDataType data=0, char const \*userMessage=nullptr)

&domain, ErrorDomain::SupportDataType data=0, char const \*user

userMessage a user-defined custom static message text

data optional vendor-specific supplementary error context data

(null-terminated)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

value a domain-specific error code value domain the ErrorDomain associated with value

Domain::SupportDataType data=0) noexcept; *Template param:* EnumT an enum type that contains error code values

constexpr ErrorCode (EnumT e, char const \*userMessage, Error

userMessage a user-defined custom static message text

The lifetime of the text pointed to by userMessage must exceed that of all uses of Error

This constructor does not participate in overload resolution unless EnumT is an enum type.

(null-terminated)

data optional vendor-specific supplementary error context data

e a domain-specific error code value

This constructor does not participate in overload resolution unless EnumT is an enum type. The lifetime of the text pointed to by userMessage must exceed that of all uses of Error

*Description:* Construct a new ErrorCode instance with parameters.

DataType data=0)

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Parameters (in):*

29 of 108

<span id="page-28-0"></span>**[SWS\_CORE\_00512]**{DRAFT} d

*Scope:* class ara::core::ErrorCode *Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

Code::UserMessage() on this instance.

Message=nullptr) noexcept;

*Kind:* function

*Exception Safety:* noexcept

<span id="page-28-1"></span>**[SWS\_CORE\_00513]**{DRAFT} d

*Scope:* class ara::core::ErrorCode

*Kind:* function

*Exception Safety:* noexcept

Code::UserMessage() on this instance.

4

The lifetime of the text pointed to by userMessage must exceed that of all uses of Error

*Header file:* #include "ara/core/error\_code.h"

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-29-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

30 of 108

<span id="page-29-0"></span>**[SWS\_CORE\_00514]**{DRAFT} d

*Symbol:* ara::core::ErrorCode::Value() *Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the raw error code value.

*Symbol:* ara::core::ErrorCode::Domain() *Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Symbol:* ara::core::ErrorCode::SupportData()

*Header file:* #include "ara/core/error\_code.h"

*Scope:* class ara::core::ErrorCode

*Kind:* function

*Exception Safety:* noexcept

<span id="page-29-1"></span>**[SWS\_CORE\_00515]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00516]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Construct a new ErrorCode instance with parameters.

Code::UserMessage() on this instance.

*Syntax:* constexpr ErrorDomain::CodeType Value () const noexcept;

*Syntax:* constexpr ErrorDomain const& Domain () const noexcept;

*Syntax:* constexpr ErrorDomain::SupportDataType SupportData () const noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* ErrorDomain::SupportDataType the supplementary error context data

*Return value:* ErrorDomain const & the ErrorDomain

*Description:* Return the domain with which this ErrorCode is associated.

*Return value:* ErrorDomain::CodeType the raw error code value

4

The meaning of the returned value is implementation-defined.

*Return value:* StringView the user-specified message text, or an empty string

This section describes the ara::core::Exception type that constitutes the base

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

if none was given

*Description:* Return the supplementary error context data.

*Symbol:* ara::core::ErrorCode::UserMessage()

*Syntax:* constexpr StringView UserMessage () const noexcept;

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the user-specified message text.

*Symbol:* ara::core::ErrorCode::Message() *Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

*Syntax:* StringView Message () const noexcept;

*Description:* Return a textual representation of this ErrorCode.

<span id="page-30-3"></span>type for all exception types defined by the Adaptive Platform.

*Return value:* StringView the error message text

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

31 of 108

<span id="page-30-1"></span>**[SWS\_CORE\_00517]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-30-2"></span>**[SWS\_CORE\_00518]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-30-0"></span>**8.3 Exception data type**

**[SWS\_CORE\_00601]**{DRAFT} d

*Kind:* class

*Base class:* exception

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

32 of 108

*Symbol:* ara::core::Exception *Scope:* namespace ara::core

<span id="page-31-0"></span>**[SWS\_CORE\_00611]**{DRAFT} d

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-31-1"></span>**[SWS\_CORE\_00612]**{DRAFT} d

*Symbol:* ara::core::Exception::what() *Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h" *Description:* Return the explanatory string.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-31-2"></span>**[SWS\_CORE\_00613]**{DRAFT} d

*Symbol:* ara::core::Exception::Error() *Scope:* class ara::core::Exception

*Kind:* function

*Header file:* #include "ara/core/exception.h"

*Description:* Base type for all AUTOSAR exception types.

*Symbol:* ara::core::Exception::Exception(ErrorCode err)

*Syntax:* explicit Exception (ErrorCode err) noexcept; *Parameters (in):* err the ErrorCode

*Description:* Construct a new Exception object with a specific ErrorCode.

*Syntax:* char const\* what () const noexcept override; *Return value:* char const \* a null-terminated string

*Syntax:* ErrorCode const& Error () const noexcept;

This function overrides the virtual function std::exception::what. All guarantees about the lifetime of the returned pointer that are given for std::exception::what are preserved.

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* class Exception : public exception {...};

4

This section describes the ara::core::Result<T, E> type (and its specialization

*Return value:* ErrorCode const & reference to the embedded ErrorCode

*Description:* Return the embedded ErrorCode that was given to the constructor.

<span id="page-32-1"></span>for T=void) that contains a value of type T or an error of type E.

*Syntax:* template <typename T, typename E = ErrorCode> class Result {...}; *Template param:* T typename

*Description:* This class is a type that contains either a value or an error.

*Syntax:* using ara::core::Result< T, E >::value\_type = T;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

E = ErrorCode typename

*Exception Safety:* noexcept

<span id="page-32-0"></span>**8.4 Result data type**

**[SWS\_CORE\_00701]**{DRAFT} d

*Symbol:* ara::core::Result *Scope:* namespace ara::core

<span id="page-32-2"></span>**[SWS\_CORE\_00711]**{DRAFT} d

*Kind:* type alias

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

33 of 108

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::value\_type *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type T of values .

<span id="page-32-3"></span>**[SWS\_CORE\_00712]**{DRAFT} d

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Header file:* #include "ara/core/exception.h"

*Kind:* type alias

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-33-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

34 of 108

*Symbol:* ara::core::Result::error\_type *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

*Symbol:* ara::core::Result::Result(T const &t)

<span id="page-33-0"></span>**[SWS\_CORE\_00721]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::Result(T &&t)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::Result(E const &e)

<span id="page-33-2"></span>**[SWS\_CORE\_00723]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-33-3"></span>**[SWS\_CORE\_00724]**{DRAFT} d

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

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

35 of 108

*Symbol:* ara::core::Result::Result(E &&e)

*Syntax:* explicit ara::core::Result< T, E >::Result (E &&e); *Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Syntax:* ara::core::Result< T, E >::Result (Result const &other);

*Parameters (in):* other the other instance

*Syntax:* ara::core::Result< T, E >::Result (Result &&other);

*Syntax:* static Result ara::core::Result< T, E >::FromValue (T const &t);

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Description:* Build a new Result from the specified value (given as lvalue).

*Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Description:* Copy-construct a new Result from another instance.

*Symbol:* ara::core::Result::Result(Result &&other)

*Symbol:* ara::core::Result::FromValue(T const &t)

*Symbol:* ara::core::Result::Result(Result const &other)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-34-0"></span>**[SWS\_CORE\_00725]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-34-1"></span>**[SWS\_CORE\_00726]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-34-2"></span>**[SWS\_CORE\_00731]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-34-3"></span>**[SWS\_CORE\_00732]**{DRAFT} d

*Kind:* function

*Kind:* function

*Kind:* function

static Result ara::core::Result< T, E >::FromValue (Args &&...args);

This function shall not participate in overload resolution unless: std::is\_constructible<T, Args&&...>::value is true, and the first type of the expanded parameter pack is not T, andthe first

*Kind:* function

<span id="page-35-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

36 of 108

*Symbol:* ara::core::Result::FromValue(T &&t)

*Syntax:* static Result ara::core::Result< T, E >::FromValue (T &&t); *Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Build a new Result from a value that is constructed in-place from the given arguments.

*Syntax:* static Result ara::core::Result< T, E >::FromError (E const &e);

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Description:* Build a new Result from the specified error (given as lvalue).

type of the expanded parameter pack is not a specialization of Result

*Return value:* Result a Result that contains a value

*Description:* Build a new Result from the specified value (given as rvalue).

*Symbol:* ara::core::Result::FromValue(Args &&...args)

*Syntax:* template <typename... Args>

*Symbol:* ara::core::Result::FromError(E const &e)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00733]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-35-1"></span>**[SWS\_CORE\_00734]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-35-2"></span>**[SWS\_CORE\_00735]**{DRAFT} d

*Kind:* function

*Kind:* function

static Result ara::core::Result< T, E >::FromError (Args &&...args);

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, andthe

first type of the expanded parameter pack is not a specialization of Result

*Kind:* function

<span id="page-36-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*()*

37 of 108

*Symbol:* ara::core::Result::FromError(E &&e)

*Syntax:* static Result ara::core::Result< T, E >::FromError (E &&e); *Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Syntax:* Result& ara::core::Result< T, E >::operator= (Result const &other);

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* Result & \*this, containing the contents of other

*Return value:* Result a Result that contains an error

*Description:* Build a new Result from the specified error (given as rvalue).

*Symbol:* ara::core::Result::FromError(Args &&...args)

*Symbol:* ara::core::Result::operator=(Result const &other)

*Description:* Copy-assign another Result to this instance.

*Parameters (in):* other the other instance

*Syntax:* template <typename... Args>

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00736]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00741]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-36-1"></span>**[SWS\_CORE\_00742]**{DRAFT} d

*Kind:* function

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-37-0"></span>**[SWS\_CORE\_00743]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-37-1"></span>**[SWS\_CORE\_00744]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-37-2"></span>**[SWS\_CORE\_00745]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

38 of 108

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Symbol:* ara::core::Result::operator=(Result &&other)

*Description:* Move-assign another Result to this instance.

*Symbol:* ara::core::Result::EmplaceValue(Args &&...args)

*Symbol:* ara::core::Result::EmplaceError(Args &&...args)

*Syntax:* template <typename... Args>

*Syntax:* template <typename... Args>

*Parameters (in):* other the other instance

*Syntax:* Result& ara::core::Result< T, E >::operator= (Result &&other);

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

void ara::core::Result< T, E >::EmplaceValue (Args &&...args);

void ara::core::Result< T, E >::EmplaceError (Args &&...args);

*Return value:* Result & \*this, containing the contents of other

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

39 of 108

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::HasValue() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Symbol:* ara::core::Result::operator bool()

<span id="page-38-0"></span>**[SWS\_CORE\_00751]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-38-1"></span>**[SWS\_CORE\_00752]**{DRAFT} d

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result::operator\*() *Scope:* class ara::core::Result

*Description:* Check whether \*this contains a value.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-38-2"></span>**[SWS\_CORE\_00753]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::Result::Swap(Result &other)

*Syntax:* void ara::core::Result< T, E >::Swap (Result &other) noexcept( std::is\_nothrow\_move\_constructible< T >::value &&std::is\_nothrow\_move\_assignable< T >::value);

*Syntax:* bool ara::core::Result< T, E >::HasValue () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

*Syntax:* explicit ara::core::Result< T, E >::operator bool () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

4

This function's behavior is undefined if \*this does not contain a value.

This function's behavior is undefined if \*this does not contain a value.

*Syntax:* T const& ara::core::Result< T, E >::operator\* () const ; *Return value:* T const & a reference to the contained value

*Syntax:* T const\* ara::core::Result< T, E >::operator-> () const ; *Return value:* T const \* a pointer to the contained value

*Syntax:* T const& ara::core::Result< T, E >::Value () const &;

*Syntax:* T&& ara::core::Result< T, E >::Value ()&&;

*Return value:* T const & a const reference to the contained value

*Return value:* T && an rvalue reference to the contained value

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain a value.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Symbol:* ara::core::Result::operator->() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-39-1"></span>**[SWS\_CORE\_00755]**{DRAFT} d

*Symbol:* ara::core::Result::Value() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-39-2"></span>**[SWS\_CORE\_00756]**{DRAFT} d

*Symbol:* ara::core::Result::Value() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Kind:* function

*Kind:* function

<span id="page-39-0"></span>**[SWS\_CORE\_00754]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-39-3"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

40 of 108

**[SWS\_CORE\_00757]**{DRAFT} d

<span id="page-40-0"></span>**[SWS\_CORE\_00758]**{DRAFT} d

*Symbol:* ara::core::Result::Error() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

<span id="page-40-1"></span>**[SWS\_CORE\_00761]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-40-2"></span>**[SWS\_CORE\_00762]**{DRAFT} d

*Kind:* function

*Kind:* function

*Symbol:* ara::core::Result::Error() *Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Syntax:* E const& ara::core::Result< T, E >::Error () const &;

*Syntax:* E&& ara::core::Result< T, E >::Error ()&&;

*Symbol:* ara::core::Result::ValueOr(U &&defaultValue)

*Return value:* T the value

*Description:* Return the contained value or the given default value.

static\_cast'd to T.

*Template param:* U the type of defaultValue

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

— AUTOSAR CONFIDENTIAL —

*Return value:* E const & a const reference to the contained error

*Return value:* E && an rvalue reference to the contained error

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

T ara::core::Result< T, E >::ValueOr (U &&defaultValue) const &;

If \*this contains a value, it is returned. Otherwise, the specified default value is returned,

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

41 of 108

T ara::core::Result< T, E >::ValueOr (U &&defaultValue)&&;

If \*this contains a value, it is returned. Otherwise, the specified default value is returned,

E ara::core::Result< T, E >::ErrorOr (G &&defaultError) const ;

If \*this contains an error, it is returned. Otherwise, the specified default error is returned,

bool ara::core::Result< T, E >::CheckError (G &&error) const ;

This call compares the argument error, static\_cast'd to E, with the return value from Error().

given error, false otherwise

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

*Parameters (in):* defaultError the error to use if \*this does not contain an error

*Template param:* G the type of the error argument error

*Return value:* bool true if \*this contains an error that is equivalent to the

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

42 of 108

*Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

<span id="page-41-0"></span>**[SWS\_CORE\_00763]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-41-1"></span>**[SWS\_CORE\_00765]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-41-2"></span>**[SWS\_CORE\_00766]**{DRAFT} d

*Kind:* function

*Kind:* function

*Symbol:* ara::core::Result::ValueOr(U &&defaultValue)

*Return value:* T the value

*Description:* Return the contained value or the given default value.

static\_cast'd to T.

*Symbol:* ara::core::Result::ErrorOr(G &&defaultError)

*Return value:* E the error

*Description:* Return the contained error or the given default error.

static\_cast'd to E.

*Symbol:* ara::core::Result::CheckError(G &&error)

*Template param:* U the type of defaultValue

*Template param:* G the type of defaultError

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-42-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

43 of 108

*Symbol:* ara::core::Result::ValueOrThrow()

noexcept(false); *Return value:* T const & the value

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Template param:* F the type of the Callable f

*Description:* Return the contained value or return the result of a function call.

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

*Parameters (in):* f the Callable *Return value:* T the value

*Syntax:* T const& ara::core::Result< T, E >::ValueOrThrow () const

*Exceptions:* <TYPE> the exception type associated with the contained

T ara::core::Result< T, E >::Resolve (F &&f) const ;

value which is to be compatible to type T is returned from this function. The Callable is expected to be compatible to this interface: T f(E const&);

error

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, it is returned. Otherwise, the specified callable is invoked and its return

auto ara::core::Result< T, E >::Bind (F &&f) const -> SEE\_BELOW;

type

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* auto a new Result instance of the possibly transformed

5

— AUTOSAR CONFIDENTIAL —

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-42-0"></span>**[SWS\_CORE\_00767]**{DRAFT} d

*Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00768]**{DRAFT} d

*Symbol:* ara::core::Result::Bind(F &&f) *Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Symbol:* ara::core::Result::Resolve(F &&f)

*Kind:* function

4 *Description:* Apply the given Callable to the value of this instance, and return a new Result with the result of

This section defines the interface of the ara::core::Result template specialization

This specialization omits these member functions that are defined in the generic tem-

<span id="page-43-1"></span>In addition, a number of function overloads collapse to a single, no-argument one.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

class Result< void, E > {...};

directly, where XXX can be any type that is suitable for use by class Result.

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(T const&);XXX f(T const&); meaning that the Callable either returns a Result<XXX> or a XXX

The return type of this function is decltype(f(Value())) for a template argument F that returns a Result type, and it is Result<decltype(f(Value())), E> for a template argument F that does not

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

the call.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

• ValueOr

• Resolve

<span id="page-43-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

44 of 108

• Bind

plate:

where the type T is "void".

• operator\* and operator->

**[SWS\_CORE\_00801]**{DRAFT} d

*Symbol:* ara::core::Result< void, E > *Scope:* namespace ara::core

*Syntax:* template <typename E >

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00811]**{DRAFT} d

*Template param:* typename E

*Description:* Specialization of class Result for "void" values.

*Kind:* class

return a Result type.

<span id="page-43-0"></span>**8.4.1 Result<void, E> template specialization**

*Kind:* type alias

*Derived from:* void

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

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

<span id="page-44-3"></span>**[SWS\_CORE\_00824]**{DRAFT} d

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

<span id="page-44-1"></span>**[SWS\_CORE\_00821]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00823]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

<span id="page-44-0"></span>**[SWS\_CORE\_00812]**{DRAFT} d

*Kind:* type alias

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-44-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

45 of 108

*Syntax:* using ara::core::Result< void, E >::value\_type = void;

*Description:* Type alias for the type T of values, always "void" for this specialization .

*Syntax:* using ara::core::Result< void, E >::error\_type = E;

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-45-3"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

46 of 108

*Symbol:* ara::core::Result< void, E >::Result(E &&e)

*Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Symbol:* ara::core::Result< void, E >::Result(Result const &other)

*Parameters (in):* other the other instance

*Description:* Copy-construct a new Result from another instance.

*Symbol:* ara::core::Result< void, E >::Result(Result &&other)

*Description:* Move-construct a new Result from another instance.

*Parameters (in):* other the other instance

destructor. Otherwise, does nothing.

If the object contains an error and its type E is not trivially destructible (determined by std::is\_trivially\_destructible<E>), then this destructor destroys the contained value by calling its

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Scope:* class ara::core::Result< void, E > *Syntax:* explicit Result (E &&e);

*Scope:* class ara::core::Result< void, E > *Syntax:* Result (Result const &other);

*Scope:* class ara::core::Result< void, E > *Syntax:* Result (Result &&other);

*Symbol:* ara::core::Result< void, E >::~Result() *Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

<span id="page-45-2"></span>**[SWS\_CORE\_00827]**{DRAFT} d

*Syntax:* ~Result ();

*Description:* Destructor.

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Header file:* #include "ara/core/result.h"

<span id="page-45-1"></span>**[SWS\_CORE\_00826]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

<span id="page-45-0"></span>**[SWS\_CORE\_00825]**{DRAFT} d

*Kind:* function

**[SWS\_CORE\_00831]**{DRAFT} d

<span id="page-46-0"></span>**[SWS\_CORE\_00834]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result< void, E >::FromValue() *Scope:* class ara::core::Result< void, E > *Syntax:* static Result FromValue ();

*Description:* Build a new Result with "void" as value.

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

<span id="page-46-1"></span>**[SWS\_CORE\_00835]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::Result< void, E >::FromError(E const &e)

*Syntax:* static Result FromError (E const &e);

*Symbol:* ara::core::Result< void, E >::FromError(E &&e)

*Syntax:* static Result FromError (E &&e);

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

<span id="page-46-2"></span>**[SWS\_CORE\_00836]**{DRAFT} d

*Kind:* function

*Description:* Build a new Result from the specified error (given as lvalue).

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

static Result FromError (Args &&...args); *Template param:* Args... the types of arguments given to this function 5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Build a new Result from the specified error (given as rvalue).

*Symbol:* ara::core::Result< void, E >::FromError(Args &&...args)

*Return value:* Result a Result that contains a "void" value

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

47 of 108

4 *Parameters (in):* args the parameter pack used for constructing the error

> This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, andthe

first type of the expanded parameter pack is not a specialization of Result

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result a Result that contains an error

*Symbol:* ara::core::Result< void, E >::operator=(Result const &other)

*Return value:* Result & \*this, containing the contents of other

*Return value:* Result & \*this, containing the contents of other

void EmplaceValue (Args &&...args) noexcept; *Template param:* Args... the types of arguments given to this function 5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* Result& operator= (Result const &other); *Parameters (in):* other the other instance

*Symbol:* ara::core::Result< void, E >::operator=(Result &&other)

*Parameters (in):* other the other instance

*Symbol:* ara::core::Result< void, E >::EmplaceValue(Args &&...args)

*Syntax:* Result& operator= (Result &&other);

*Description:* Move-assign another Result to this instance.

*Description:* Copy-assign another Result to this instance.

*Header file:* #include "ara/core/result.h"

**[SWS\_CORE\_00841]**{DRAFT} d

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

<span id="page-47-1"></span>**[SWS\_CORE\_00843]**{DRAFT} d

*Kind:* function

<span id="page-47-0"></span>**[SWS\_CORE\_00842]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

48 of 108

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*()*

4 *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

void EmplaceError (Args &&...args);

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

std::is\_nothrow\_move\_constructible< E >::value &&std::is\_nothrow\_move\_assignable< E >::value);

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Symbol:* ara::core::Result< void, E >::EmplaceError(Args &&...args)

*Symbol:* ara::core::Result< void, E >::Swap(Result &other)

*Syntax:* void Swap (Result &other) noexcept(

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Symbol:* ara::core::Result< void, E >::HasValue() *Scope:* class ara::core::Result< void, E >

<span id="page-48-2"></span>**[SWS\_CORE\_00851]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-48-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

<span id="page-48-1"></span>**[SWS\_CORE\_00845]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

49 of 108

**[SWS\_CORE\_00844]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

4

*Return value:* bool true if \*this contains a value, false otherwise

*Return value:* bool true if \*this contains a value, false otherwise

This function only exists for helping with generic programming.

*Return value:* E const & a const reference to the contained error

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

The behavior of this function is undefined if \*this does not contain a value.

*Syntax:* bool HasValue () const noexcept;

*Exception Safety:* noexcept

**[SWS\_CORE\_00852]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00855]**{DRAFT} d

*Kind:* function

*Return value:* None

*Description:* Do nothing.

<span id="page-49-2"></span>**[SWS\_CORE\_00857]**{DRAFT} d

*Kind:* function

<span id="page-49-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-49-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

50 of 108

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Symbol:* ara::core::Result< void, E >::operator bool()

*Syntax:* explicit operator bool () const noexcept;

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

*Symbol:* ara::core::Result< void, E >::Value() *Scope:* class ara::core::Result< void, E > *Syntax:* void Value () const ;

*Symbol:* ara::core::Result< void, E >::Error() *Scope:* class ara::core::Result< void, E > *Syntax:* E const& Error () const &;

*Header file:* #include "ara/core/result.h"

*Header file:* #include "ara/core/result.h"

4

*Return value:* E && an rvalue reference to the contained error

E ErrorOr (G &&defaultError) const ;

bool CheckError (G &&error) const ; *Template param:* G the type of the error argument error

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* defaultError the error to use if \*this does not contain an error

If \*this contains an error, it is returned. Otherwise, the specified default error is returned,

*Template param:* G the type of defaultError

The behavior of this function is undefined if \*this does not contain an error.

The behavior of this function is undefined if \*this does not contain an error.

*Description:* Access the contained error.

*Symbol:* ara::core::Result< void, E >::Error() *Scope:* class ara::core::Result< void, E >

*Symbol:* ara::core::Result< void, E >::ErrorOr(G &&defaultError)

*Return value:* E the error

*Description:* Return the contained error or the given default error.

*Symbol:* ara::core::Result< void, E >::CheckError(G &&error)

*Parameters (in):* error the error to check

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

static\_cast'd to E.

<span id="page-50-0"></span>**[SWS\_CORE\_00858]**{DRAFT} d

*Syntax:* E&& Error ()&&;

**[SWS\_CORE\_00863]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Scope:* class ara::core::Result< void, E > *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-50-2"></span>**[SWS\_CORE\_00865]**{DRAFT} d

*Kind:* function

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-50-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

51 of 108

given error, false otherwise

This call compares the argument error, static\_cast'd to E, with the return value from Error().

error

This function does not participate in overload resolution when the compiler toolchain does not

4 *Return value:* bool true if \*this contains an error that is equivalent to the

*Exceptions:* <TYPE> the exception type associated with the contained

void swap (Result< T, E > &lhs, Result< T, E > &rhs)

rhs another instance

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Header file:* #include "ara/core/result.h"

<span id="page-51-2"></span>**[SWS\_CORE\_00866]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Description:* Return whether this instance contains the given error.

*Symbol:* ara::core::Result< void, E >::ValueOrThrow()

*Syntax:* void ValueOrThrow () noexcept(false);

*Description:* Return the contained value or throw an exception.

support C++ exceptions.

*Symbol:* ara::core::swap(Result< T, E > &lhs, Result< T, E > &rhs)

*Parameters (in):* lhs one instance

noexcept(noexcept(lhs.Swap(rhs)));

*Syntax:* template <typename T, typename E>

*Description:* Swap the contents of the two given arguments.

*Scope:* class ara::core::Result< void, E >

*Header file:* #include "ara/core/result.h"

<span id="page-51-0"></span>**8.4.2 Global function overloads**

<span id="page-51-1"></span>**[SWS\_CORE\_00796]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

52 of 108

This section describes the ara::core::PosixErrorDomain type that derives from ara::core::ErrorDomain and contains the errno-based errors that can occur in

address\_family\_not\_supported= 97 address family not supported (EAFNOSUPPORT)

address\_not\_available= 99 address not available (EADDRNOTAVAIL)

connection\_aborted= 103 connection aborted (ECONNABORTED) connection\_already\_in\_progress= 114 connection already in progress (EALREADY) connection\_refused= 111 connection refused (ECONNREFUSED) connection\_reset= 104 connection reset (ECONNRESET)

destination\_address\_required= 89 destination address required (EDESTADDRREQ)

inappropriate io control operation (ENOTTY)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

address\_in\_use= 98 address in use (EADDRINUSE)

already\_connected= 106 already connected (EISCONN) argument\_list\_too\_long= 7 argument list too long (E2BIG) argument\_out\_of\_domain= 33 argument out of domain (EDOM)

bad\_address= 14 bad address (EFAULT) bad\_file\_descriptor= 9 bad file descriptor (EBADF) bad\_message= 74 bad message (EBADMSG) broken\_pipe= 32 broken pipe (EPIPE)

cross\_device\_link= 18 cross-device link (EXDEV)

file\_exists= 17 file exists (EEXIST) file\_too\_large= 27 file too large (EFBIG)

identifier\_removed= 43 identifier removed (EIDRM) illegal\_byte\_sequence= 84 illegal byte sequence (EILSEQ)

interrupted= 4 interrupted (EINTR) 5

— AUTOSAR CONFIDENTIAL —

inappropriate\_io\_control\_operation=

25

device\_or\_resource\_busy= 16 device or resource busy (EBUSY) directory\_not\_empty= 39 directory not empty (ENOTEMPTY) executable\_format\_error= 8 executable format error (ENOEXEC)

filename\_too\_long= 36 filename too long (ENAMETOOLONG) function\_not\_supported= 38 function not supported (ENOSYS) host\_unreachable= 113 host unreachable (EHOSTUNREACH)

a POSIX system. It is a reformulation of std::generic\_category.

<span id="page-52-0"></span>**8.5 Posix Error Domain**

<span id="page-52-1"></span>**8.5.1 POSIX error codes**

<span id="page-52-2"></span>**[SWS\_CORE\_00200]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::core::PosixErrc *Scope:* namespace ara::core

*Values:*

53 of 108

4 invalid\_argument= 22 invalid argument (EINVAL) invalid\_seek= 29 invalid seek (ESPIPE) io\_error= 5 I/O error (EIO)

is\_a\_directory= 21 is a directory (EISDIR) message\_size= 90 message size (EMSGSIZE) network\_down= 100 network down (ENETDOWN) network\_reset= 102 network reset (ENETRESET)

network\_unreachable= 101 network unreachable (ENETUNREACH)

no\_protocol\_option= 92 no protocol option (ENOPROTOOPT) no\_space\_on\_device= 28 no space on device (ENOSPC) no\_stream\_resources= 63 no stream resources (ENOSR) no\_such\_device\_or\_address= 6 no such device or address (ENXIO)

no\_buffer\_space= 105 no buffer space (ENOBUFS) no\_child\_process= 10 no child process (ECHILD)

no\_lock\_available= 37 no lock available (ENOLCK) no\_message\_available= 61 no message available (ENODATA)

no\_message= 42 no message (ENOMSG)

no\_such\_device= 19 no such device (ENODEV)

no\_such\_process= 3 no such process (ESRCH) not\_a\_directory= 20 not a directory (ENOTDIR) not\_a\_socket= 88 not a socket (ENOTSOCK) not\_a\_stream= 60 not a stream (ENOSTR) not\_connected= 107 not connected (ENOTCONN) not\_enough\_memory= 12 not enough memory (ENOMEM) not\_supported= 202 not supported (ENOTSUP)

no\_such\_file\_or\_directory= 2 no such file or directory (ENOENT)

operation\_canceled= 125 operation canceled (ECANCELED) operation\_in\_progress= 115 operation in progress (EINPROGRESS) operation\_not\_permitted= 1 operation not permitted (EPERM)

owner\_dead= 130 owner dead (EOWNERDEAD) permission\_denied= 13 permission denied (EACCES) protocol\_error= 71 protocol error (EPROTO)

read\_only\_file\_system= 30 read-only file system (EROFS)

result\_out\_of\_range= 34 result out of range (ERANGE)

5

— AUTOSAR CONFIDENTIAL —

54 of 108

operation\_not\_supported= 95 operation not supported (EOPNOTSUPP) operation\_would\_block= 201 operation would block (EWOULDBLOCK)

protocol\_not\_supported= 93 protocol not supported (EPROTONOSUPPORT)

resource\_deadlock\_would\_occur= 35 resource deadlock would occur (EDEADLK) resource\_unavailable\_try\_again= 11 resource unavailable, try again (EAGAIN)

state\_not\_recoverable= 131 state not recoverable (ENOTRECOVERABLE)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

no\_link= 67 no link (ENOLINK)

4 stream\_timeout= 62 stream timeout (ETIME) text\_file\_busy= 26 text file busy (ETXTBSY) timed\_out= 110 timed out (ETIMEDOUT)

too\_many\_files\_open\_in\_system= 23 too many files open in system (ENFILE)

too\_many\_symbolic\_link\_levels= 40 too many symbolic link levels (ELOOP) value\_too\_large= 75 value too large (EOVERFLOW) wrong\_protocol\_type= 91 wrong protocol type (EPROTOTYPE)

too\_many\_files\_open= 24 too many files open (EMFILE) too\_many\_links= 31 too many links (EMLINK)

*Header file:* #include "ara/core/posix\_error\_domain.h"

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-54-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

55 of 108

<span id="page-54-0"></span>**8.5.2 PosixException type**

<span id="page-54-1"></span>**[SWS\_CORE\_00211]**{DRAFT} d

**[SWS\_CORE\_00212]**{DRAFT} d

*Scope:* class ara::core::PosixException

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ara::core::PosixException *Scope:* namespace ara::core *Base class:* ara::core::Exception

*Header file:* #include "ara/core/posix\_error\_domain.h" *Description:* Exception type thrown for POSIX errors.

*Kind:* class

*Description:* An enumeration that defines all errors from POSIX.1.

*Syntax:* class PosixException : public Exception {...};

*Symbol:* ara::core::PosixException::PosixException(ErrorCode err)

*Parameters (in):* err the ErrorCode

*Description:* Construct a new PosixException from an ErrorCode.

*Syntax:* explicit PosixException (ErrorCode err) noexcept;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-55-0"></span>**8.5.3 PosixErrorDomain type**

<span id="page-55-1"></span>**[SWS\_CORE\_00221]**{DRAFT} d

<span id="page-55-2"></span>**[SWS\_CORE\_00231]**{DRAFT} d

*Kind:* type alias

*Derived from:* PosixErrc

<span id="page-55-3"></span>**[SWS\_CORE\_00232]**{DRAFT} d

*Derived from:* PosixException

<span id="page-55-4"></span>**[SWS\_CORE\_00241]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* type alias

*Symbol:* ara::core::PosixErrorDomain *Scope:* namespace ara::core *Base class:* ara::core::ErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h" *Description:* An error domain for POSIX.1 errors.

*Symbol:* ara::core::PosixErrorDomain::Errc *Scope:* class ara::core::PosixErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Symbol:* ara::core::PosixErrorDomain::Exception *Scope:* class ara::core::PosixErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h" *Description:* Alias for the exception base class.

*Symbol:* ara::core::PosixErrorDomain::PosixErrorDomain()

*Syntax:* constexpr PosixErrorDomain () noexcept;

*Scope:* class ara::core::PosixErrorDomain

*Syntax:* class PosixErrorDomain final : public ErrorDomain {...};

*Syntax:* using ara::core::PosixErrorDomain::Errc = PosixErrc;

*Syntax:* using ara::core::PosixErrorDomain::Exception = PosixException;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

56 of 108

4

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Symbol:* ara::core::PosixErrorDomain::Name() *Scope:* class ara::core::PosixErrorDomain

*Syntax:* char const\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Symbol:* ara::core::PosixErrorDomain::Message(ErrorDomain::CodeType errorCode)

*Return value:* char const \* the text message, never nullptr

*Symbol:* ara::core::PosixErrorDomain::ThrowAsException(ErrorCode const &errorCode)

*Syntax:* void ThrowAsException (ErrorCode const &errorCode) const

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

noexcept(false) override; *Parameters (in):* errorCode the ErrorCode instance

*Parameters (in):* errorCode the error code value

*Syntax:* char const\* Message (ErrorDomain::CodeType errorCode) const noexcept

*Return value:* char const \* "Posix"

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Scope:* class ara::core::PosixErrorDomain

override;

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Scope:* class ara::core::PosixErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Description:* Translate an error code value into a text message.

*Description:* Default constructor.

<span id="page-56-0"></span>**[SWS\_CORE\_00242]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-1"></span>**[SWS\_CORE\_00243]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-2"></span>**[SWS\_CORE\_00244]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

57 of 108

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

4

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Syntax:* constexpr ErrorDomain const& GetPosixDomain () noexcept;

*Symbol:* ara::core::MakeErrorCode(PosixErrc code, ErrorDomain::SupportDataType data, char const

Domain::SupportDataType data, char const \*message) noexcept;

message optional user-provided message string

data optional vendor-specific error data

— AUTOSAR CONFIDENTIAL —

code the PosixErrorDomain-specific error code value

This function is used internally by constructors of ErrorCode. It is usually not used directly by

The lifetime of the text pointed to by message must exceed that of all uses of ErrorCode::User

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* constexpr ErrorCode MakeErrorCode (PosixErrc code, Error

*Return value:* ErrorCode a new ErrorCode instance

*Return value:* ErrorDomain const & the PosixErrorDomain

<span id="page-57-0"></span>**8.5.4 GetPosixDomain accessor function**

*Symbol:* ara::core::GetPosixDomain() *Scope:* namespace ara::core

*Header file:* #include "ara/core/posix\_error\_domain.h"

\*message)

*Header file:* #include "ara/core/posix\_error\_domain.h"

users.

*Description:* Create a new ErrorCode within PosixErrorDomain.

Message() on the new instance.

*Description:* Return a reference to the global PosixErrorDomain.

<span id="page-57-1"></span>**8.5.5 MakeErrorCode overload for PosixErrorDomain**

<span id="page-57-2"></span>**[SWS\_CORE\_00280]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-57-3"></span>**[SWS\_CORE\_00290]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

58 of 108

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-58-0"></span>**8.6 Future and Promise data types**

ara::core::Promise, with the following changes:

*Header file:* #include "ara/core/future\_error\_domain.h"

Result.

from paragraph 2.

<span id="page-58-1"></span>**8.6.1 future\_errc enumeration**

<span id="page-58-3"></span>**[SWS\_CORE\_00400]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::core::future\_errc *Scope:* namespace ara::core

moved.

*Values:*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

59 of 108

<span id="page-58-2"></span>**8.6.2 FutureException type**

<span id="page-58-4"></span>**[SWS\_CORE\_00411]**{DRAFT} d

to provide and retrieve the results of asynchronous method calls.

This section describes the Future and Promise class templates used in ara::core

Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[4\]](#page-4-7). Whenever there is a mention of an experimental C++ item such as std::experimental::future::is\_ready, the implied source material is [\[8\]](#page-4-11).

Futures are technically referred to as "asynchronous return objects", and Promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[4\]](#page-4-7), section 30.6.4. The description also applies to the shared state behind ara::core::Future and

• The text *", as used by async when policy is* launch::deferred*"* is removed

• Paragraph 10, referring to *"*promise::set\_value\_at\_thread\_exit*"*, is re-

broken\_promise= 101 the asynchronous task abandoned its shared state future\_already\_retrieved= 102 the contents of the shared state were already accessed promise\_already\_satisfied= 103 attempt to store a value into the shared state twice

no\_state= 104 attempt to access Promise or Future without an

*Description:* Specifies the types of internal errors that can occur upon calling Future::get or Future::Get

These definitions are equivalent to the ones from std::future\_errc.

— AUTOSAR CONFIDENTIAL —

associated state

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* class

<span id="page-59-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

60 of 108

*Symbol:* ara::core::FutureException *Scope:* namespace ara::core *Base class:* ara::core::Exception

**[SWS\_CORE\_00412]**{DRAFT} d

*Scope:* class ara::core::FutureException

*Header file:* #include "ara/core/future\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-59-0"></span>**8.6.3 FutureErrorDomain type**

*Symbol:* ara::core::FutureErrorDomain *Scope:* namespace ara::core *Base class:* ara::core::ErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* ara::core::FutureErrorDomain::Errc *Scope:* class ara::core::FutureErrorDomain

<span id="page-59-2"></span>**[SWS\_CORE\_00421]**{DRAFT} d

<span id="page-59-3"></span>**[SWS\_CORE\_00431]**{DRAFT} d

*Kind:* type alias

*Kind:* class

*Header file:* #include "ara/core/future\_error\_domain.h"

*Syntax:* class FutureException : public Exception {...};

*Description:* Exception type thrown by Future and Promise classes.

*Symbol:* ara::core::FutureException::FutureException(ErrorCode err)

*Parameters (in):* err the ErrorCode

*Description:* Construct a new FutureException from an ErrorCode.

*Syntax:* explicit FutureException (ErrorCode err) noexcept;

*Syntax:* class FutureErrorDomain final : public ErrorDomain {...};

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Error domain for errors originating from classes Future and Promise.

4

*Syntax:* using ara::core::FutureErrorDomain::Exception = FutureException;

*Syntax:* using ara::core::FutureErrorDomain::Errc = future\_errc;

*Derived from:* future\_errc

<span id="page-60-0"></span>**[SWS\_CORE\_00432]**{DRAFT} d

*Derived from:* FutureException

<span id="page-60-1"></span>**[SWS\_CORE\_00441]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Description:* Default constructor.

<span id="page-60-2"></span>**[SWS\_CORE\_00442]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00443]**{DRAFT} d

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-60-3"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

61 of 108

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Symbol:* ara::core::FutureErrorDomain::Exception *Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the exception base class.

*Symbol:* ara::core::FutureErrorDomain::FutureErrorDomain()

*Syntax:* constexpr FutureErrorDomain () noexcept;

*Syntax:* char const\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* char const \* "Future"

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* ara::core::FutureErrorDomain::Name() *Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-61-1"></span>**[SWS\_CORE\_00444]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::FutureErrorDomain

override;

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Translate an error code value into a text message.

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-61-0"></span>**8.6.4 GetFutureDomain accessor function**

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* ara::core::GetFutureDomain() *Scope:* namespace ara::core

<span id="page-61-2"></span>**[SWS\_CORE\_00480]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

62 of 108

*Symbol:* ara::core::FutureErrorDomain::Message(ErrorDomain::CodeType errorCode)

*Return value:* char const \* the text message, never nullptr

*Symbol:* ara::core::FutureErrorDomain::ThrowAsException(ErrorCode const &errorCode)

*Syntax:* void ThrowAsException (ErrorCode const &errorCode) const

*Syntax:* constexpr ErrorDomain const& GetFutureDomain () noexcept;

*Description:* Obtain the reference to the single global FutureErrorDomain instance.

*Return value:* ErrorDomain const & reference to the FutureErrorDomain instance

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

noexcept(false) override; *Parameters (in):* errorCode the ErrorCode instance

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Parameters (in):* errorCode the error code value

*Syntax:* char const\* Message (ErrorDomain::CodeType errorCode) const noexcept

<span id="page-62-0"></span>**8.6.5 MakeErrorCode overload for FutureErrorDomain**

\*message)

*Header file:* #include "ara/core/future\_error\_domain.h"

*Symbol:* ara::core::MakeErrorCode(future\_errc code, ErrorDomain::SupportDataType data, char const

*Description:* Create a new ErrorCode for FutureErrorDomain with the given support data type and message.

Domain::SupportDataType data, char const \*message) noexcept; code an enumeration value from future\_errc data a vendor-defined supplementary value

message a user-defined context message (can be nullptr)

The lifetime of the text pointed to by message must exceed that of all uses of ErrorCode::User

timeout the shared state did not become ready before the

These definitions are equivalent to the ones from std::future\_status. However, no item

specified timeout has passed

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* constexpr ErrorCode MakeErrorCode (future\_errc code, Error

*Return value:* ErrorCode the new ErrorCode instance

Message() on the new instance.

*Values:* ready the shared state is ready

*Description:* Specifies the state of a Future as returned by wait\_for() and wait\_until().

equivalent to std::future\_status::deferred is available here.

The numerical values of the enum items are implementation-defined.

— AUTOSAR CONFIDENTIAL —

<span id="page-62-5"></span>**[SWS\_CORE\_00490]**{DRAFT} d

*Scope:* namespace ara::core

<span id="page-62-1"></span>**8.6.6 future\_status enumeration**

*Symbol:* ara::core::future\_status *Scope:* namespace ara::core

*Header file:* #include "ara/core/future.h"

<span id="page-62-4"></span>**[SWS\_CORE\_00361]**{DRAFT} d

*Kind:* enumeration

*Kind:* function

*Exception Safety:* noexcept

*Parameters (in):*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

63 of 108

<span id="page-62-2"></span>**8.6.7 Future data type**

<span id="page-62-3"></span>**[SWS\_CORE\_00321]**{DRAFT} d

*Kind:* class

<span id="page-63-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-63-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

64 of 108

*Symbol:* ara::core::Future *Scope:* namespace ara::core

**[SWS\_CORE\_00322]**{DRAFT} d

*Symbol:* ara::core::Future::Future() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Symbol:* ara::core::Future::Future(Future const &)

*Symbol:* ara::core::Future::Future(Future &&other)

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_00334]**{DRAFT} d

*Scope:* class ara::core::Future

<span id="page-63-1"></span>**[SWS\_CORE\_00323]**{DRAFT} d

*Scope:* class ara::core::Future

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

*Kind:* function

*Header file:* #include "ara/core/future.h"

*Syntax:* template <typename T, typename E = ErrorCode> class Future {...}; *Template param:* T typename

E = ErrorCode typename

*Syntax:* ara::core::Future< T, E >::Future () noexcept=default;

*Syntax:* ara::core::Future< T, E >::Future (Future const &)=delete;

*Syntax:* ara::core::Future< T, E >::Future (Future &&other) noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* other the other instance

*Description:* Provides ara::core specific Future operations to collect the results of an asynchronous call.

This function shall behave the same as the corresponding std::future function.

4

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

*Syntax:* Future& ara::core::Future< T, E >::operator= (Future const &)=delete;

*Syntax:* Future& ara::core::Future< T, E >::operator= (Future &&other)

This function shall behave the same as the corresponding std::future function.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Header file:* #include "ara/core/future.h"

*Symbol:* ara::core::Future::~Future() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Syntax:* ara::core::Future< T, E >::~Future ();

*Symbol:* ara::core::Future::operator=(Future const &)

*Description:* Copy assignment operator shall be disabled.

*Symbol:* ara::core::Future::operator=(Future &&other)

noexcept;

*Return value:* Future & \*this

*Parameters (in):* other the other instance

**[SWS\_CORE\_00333]**{DRAFT} d

<span id="page-64-3"></span>**[SWS\_CORE\_00335]**{DRAFT} d

*Scope:* class ara::core::Future

<span id="page-64-0"></span>**[SWS\_CORE\_00325]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-64-1"></span>**[SWS\_CORE\_00326]**{DRAFT} d

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Kind:* function

<span id="page-64-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

65 of 108

*Description:* Move construct from another instance.

*Kind:* function

*Symbol:* ara::core::Future::get() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Description:* Get the value.

**[SWS\_CORE\_00336]**{DRAFT} d

*Symbol:* ara::core::Future::GetResult() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Exception Safety:* noexcept

*Description:* Get the result.

<span id="page-65-0"></span>**[SWS\_CORE\_00327]**{DRAFT} d

*Symbol:* ara::core::Future::valid() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-65-1"></span>**[SWS\_CORE\_00328]**{DRAFT} d

<span id="page-65-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

66 of 108

*Syntax:* T ara::core::Future< T, E >::get ();

support C++ exceptions.

never throw an exception.

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

*Return value:* T value of type T Domain:error the error that has been

*Syntax:* Result<T, E> ara::core::Future< T, E >::GetResult () noexcept;

*Syntax:* bool ara::core::Future< T, E >::valid () const noexcept;

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

— AUTOSAR CONFIDENTIAL —

*Return value:* Result< T, E > a Result with either a value or an error Domain:error

Error

This function does not participate in overload resolution when the compiler toolchain does not

Similar to get(), this call blocks until the value or an error is available. However, this call will

This function shall behave the same as the corresponding std::future function.

AUTOSAR AP Release 19-03

put into the corresponding Promise via Promise::Set

the error that has been put into the corresponding

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Promise via Promise::SetError

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

67 of 108

*Symbol:* ara::core::Future::wait() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-66-0"></span>**[SWS\_CORE\_00329]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-66-1"></span>**[SWS\_CORE\_00330]**{DRAFT} d

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-66-2"></span>**[SWS\_CORE\_00331]**{DRAFT} d

*Kind:* function

*Kind:* function

*Description:* Wait for a value or an error to be available.

*Syntax:* template <typename Rep, typename Period>

*Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Syntax:* template <typename Clock, typename Duration>

*Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Syntax:* void ara::core::Future< T, E >::wait () const ;

This function shall behave the same as the corresponding std::future function.

*Symbol:* ara::core::Future::wait\_for(std::chrono::duration< Rep, Period > const &timeoutDuration)

future\_status ara::core::Future< T, E >::wait\_for

*Return value:* future\_status status that indicates whether the timeout hit or if a

*Symbol:* ara::core::Future::wait\_until(std::chrono::time\_point< Clock, Duration > const &deadline)

future\_status ara::core::Future< T, E >::wait\_until

This function shall behave the same as the corresponding std::future function.

*Return value:* future\_status status that indicates whether the time was reached

— AUTOSAR CONFIDENTIAL —

(std::chrono::time\_point< Clock, Duration > const &deadline) const ;

or if a value is available

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This function shall behave the same as the corresponding std::future function.

(std::chrono::duration< Rep, Period > const &timeoutDuration) const ;

value is available

auto ara::core::Future< T, E >::then (F &&func) -> Future< SEE\_BELOW

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation).

Let U be the return type of the continuation (i.e. a type equivalent to

*Return value:* bool true if the Future contains a value or an error, false

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

func may be called in the context of this call or in the context of Promise::set\_value() or

std::result\_of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping.If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Result unwrapping.Otherwise it is Future<U,E>.

otherwise

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

continuation

*Kind:* function

<span id="page-67-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

68 of 108

<span id="page-67-0"></span>**8.6.8 Promise data type**

*Kind:* class

<span id="page-67-2"></span>**[SWS\_CORE\_00340]**{DRAFT} d

*Symbol:* ara::core::Promise *Scope:* namespace ara::core

**[SWS\_CORE\_00332]**{DRAFT} d

*Symbol:* ara::core::Future::is\_ready() *Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Symbol:* ara::core::Future::then(F &&func)

>;

*Header file:* #include "ara/core/future.h"

*Parameters (in):* func a callable to register

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

*Syntax:* bool ara::core::Future< T, E >::is\_ready () const ;

*Description:* Return whether the asynchronous operation has finished.

*Syntax:* template <typename T , typename E = ErrorCode> class Promise {...};

*Return value:* auto a new Future instance for the result of the

*Scope:* class ara::core::Future *Syntax:* template <typename F>

4

This function shall behave the same as the corresponding std::promise function.

= ErrorCode typename E

*Syntax:* ara::core::Promise< T, E >::Promise (Promise const &)=delete;

*Syntax:* ara::core::Promise< T, E >::Promise (Promise &&other) noexcept;

This function shall behave the same as the corresponding std::promise function.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Template param:* typename T

*Syntax:* ara::core::Promise< T, E >::Promise ();

*Symbol:* ara::core::Promise::Promise(Promise const &)

*Symbol:* ara::core::Promise::Promise(Promise &&other)

*Parameters (in):* other the other instance

*Description:* ara::core specific variant of std::promise class

*Header file:* #include "ara/core/future.h"

*Symbol:* ara::core::Promise::Promise() *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Description:* Default constructor.

<span id="page-68-3"></span>**[SWS\_CORE\_00350]**{DRAFT} d

<span id="page-68-1"></span>**[SWS\_CORE\_00342]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move constructor.

<span id="page-68-2"></span>**[SWS\_CORE\_00349]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy constructor shall be disabled.

*Kind:* function

<span id="page-68-0"></span>**[SWS\_CORE\_00341]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

69 of 108

This function shall behave the same as the corresponding std::promise function.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

70 of 108

*Symbol:* ara::core::Promise::~Promise() *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Destructor for Promise objects.

<span id="page-69-1"></span>**[SWS\_CORE\_00351]**{DRAFT} d

<span id="page-69-0"></span>**[SWS\_CORE\_00343]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Exception Safety:* noexcept

*Description:* Move assignment.

<span id="page-69-2"></span>**[SWS\_CORE\_00352]**{DRAFT} d

*Scope:* class ara::core::Promise

*Kind:* function

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Syntax:* ara::core::Promise< T, E >::~Promise ();

*Symbol:* ara::core::Promise::operator=(Promise const &)

&)=delete;

*Description:* Copy assignment operator shall be disabled.

*Symbol:* ara::core::Promise::operator=(Promise &&other)

*Return value:* Promise & \*this

*Parameters (in):* other the other instance

noexcept;

*Symbol:* ara::core::Promise::swap(Promise &other)

*Parameters (in):* other the other instance

*Syntax:* Promise& ara::core::Promise< T, E >::operator= (Promise const

*Syntax:* Promise& ara::core::Promise< T, E >::operator= (Promise &&other)

*Syntax:* void ara::core::Promise< T, E >::swap (Promise &other) noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This function shall behave the same as the corresponding std::promise function.

4

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

This function shall behave the same as the corresponding std::promise function.

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Header file:* #include "ara/core/promise.h"

*Symbol:* ara::core::Promise::get\_future() *Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Description:* Return the associated Future for type T and E.

*Symbol:* ara::core::Promise::set\_value(T const &value)

*Parameters (in):* value the value to store

<span id="page-70-0"></span>**[SWS\_CORE\_00344]**{DRAFT} d

<span id="page-70-1"></span>**[SWS\_CORE\_00345]**{DRAFT} d

**[SWS\_CORE\_00346]**{DRAFT} d

*Scope:* class ara::core::Promise

*Kind:* function

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy result into the Future.

*Symbol:* ara::core::Promise::set\_value(T &&value)

*Kind:* function

*Return value:* None

<span id="page-70-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

71 of 108

*Kind:* function

*Description:* Swap the contents of this instance with another one's.

*Syntax:* Future<T, E> ara::core::Promise< T, E >::get\_future (); *Return value:* Future< T, E > a Future for types T and E

*Syntax:* void ara::core::Promise< T, E >::set\_value (T const &value);

*Syntax:* void ara::core::Promise< T, E >::set\_value (T &&value);

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* value the value to store

4

This function shall behave the same as the corresponding std::promise function.

*Return value:* None

<span id="page-71-1"></span>**[SWS\_CORE\_00353]**{DRAFT} d

<span id="page-71-2"></span>**[SWS\_CORE\_00354]**{DRAFT} d

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy an error into the Future.

*Kind:* function

*Return value:* None

<span id="page-71-0"></span>**8.7 Array data type**

class Array { ... };

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

72 of 108

which encapsulates fixed size arrays.

shall provide a class template Array:

template <typename T, std::size\_t N>

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Move an error into the Future.

*Kind:* function

*Return value:* None

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Header file:* #include "ara/core/promise.h" *Description:* Move the result into the Future.

*Symbol:* ara::core::Promise::SetError(E &&error)

*Symbol:* ara::core::Promise::SetError(E const &error)

*Parameters (in):* error the error to store

*Syntax:* void ara::core::Promise< T, E >::SetError (E &&error);

*Syntax:* void ara::core::Promise< T, E >::SetError (E const &error);

This section describes the ara::core::Array type that represents a container

<span id="page-71-3"></span>**[SWS\_CORE\_01201]**{DRAFT} **Array class template** d The namespace ara::core

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* error the error to store

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <array> from [\[4\]](#page-4-7) section 23.3. All

**[SWS\_CORE\_01296]**{DRAFT} **swap overload for Array** d There shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::Vector type that represents a container

<span id="page-72-2"></span>**[SWS\_CORE\_01301]**{DRAFT} **Vector class template** d The namespace

All members of this class shall behave identical to those of std::vector from [\[4\]](#page-4-7) section 23.3.6, except that the default value for the Allocator template argument is

**[SWS\_CORE\_01390]**{DRAFT} **Global operator== for Vector** d The namespace

<span id="page-72-4"></span>**[SWS\_CORE\_01391]**{DRAFT} **Global operator!= for Vector** d The namespace

<span id="page-72-5"></span>**[SWS\_CORE\_01392]**{DRAFT} **Global operator< for Vector** d The namespace

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Vector<T, Allocator> const& rhs);

Vector<T, Allocator> const& rhs);

ara::core shall provide a function template operator== for Vector:

ara::core shall provide a function template operator!= for Vector:

ara::core shall provide a function template operator< for Vector:

template <typename T, typename Allocator = /\* implementation-defined \*/>

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-72-1"></span>supporting symbols shall be contained within namespace ara::core.

Array. Its interface shall be equivalent to:

<span id="page-72-0"></span>**8.8 Vector data type**

which can change in size.

class Vector { ... };

<span id="page-72-3"></span>implementation-defined.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

73 of 108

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

<span id="page-73-5"></span>contains key-value pairs with unique keys.

shall provide a class template Map:

template <typename T, typename Allocator>

bool operator>(Vector<T, Allocator> const& lhs,

bool operator>=(Vector<T, Allocator> const& lhs,

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-73-0"></span>**8.9 Map data type**

typename K,

template <

74 of 108

bool operator<(Vector<T, Allocator> const& lhs,

bool operator<=(Vector<T, Allocator> const& lhs,

Vector<T, Allocator> const& rhs);

ara::core shall provide a function template operator<= for Vector:

ara::core shall provide a function template operator> for Vector:

ara::core shall provide a function template operator>= for Vector:

<span id="page-73-1"></span>**[SWS\_CORE\_01393]**{DRAFT} **Global operator<= for Vector** d The namespace

<span id="page-73-2"></span>**[SWS\_CORE\_01394]**{DRAFT} **Global operator> for Vector** d The namespace

<span id="page-73-3"></span>**[SWS\_CORE\_01395]**{DRAFT} **Global operator>= for Vector** d The namespace

<span id="page-73-4"></span>**[SWS\_CORE\_01396]**{DRAFT} **swap overload for Vector** d There shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::Map type that represents a container which

**[SWS\_CORE\_01400]**{DRAFT} **Map class template** d The namespace ara::core

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Vector<T, Allocator> const& rhs);

void swap(Vector<T, Allocator>& lhs, Vector<T, Allocator>& rhs);

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

Vector<T, Allocator> const& rhs);

Vector<T, Allocator> const& rhs);

typename V,

class Map { ... };

interface shall be equivalent to:

typename Allocator

<span id="page-74-0"></span>**8.10 Optional data type**

plied source material is [\[6\]](#page-4-9).

template <typename T> class Optional { ... };

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

75 of 108

and runtime.

typename K, typename V, typename C,

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-74-2"></span>ara::core.

template <

>

>

typename C = std::less<K>,

typename Allocator = /\* implementation-defined \*/

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::map in header <map> from [\[4\]](#page-4-7) section 23.4.2, except that the default value for the Allocator template argument is implementation-defined. All supporting symbols shall be contained within namespace

**[SWS\_CORE\_01496]**{DRAFT} **swap overload for Map** d There shall be an overload of the swap function within the namespace ara::core for arguments of type Map. Its

void swap(Map<K, V, C, Allocator>& lhs, Map<K, V, C, Allocator>& rhs);

This section describes the class template ara::core::Optional that provides access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 item std::optional, the im-

The class template ara::core::Optional manages optional values, i.e. values that may or may not be present. The existence can be evaluated during both compile-time

**Note:** Mandatory record elements are declared directly with the corresponding Im-

<span id="page-74-1"></span>**[SWS\_CORE\_01033]**{DRAFT} **Optional class template** d The namespace

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

plementationDataType without using ara::core::Optional.

ara::core shall provide a class template Optional:

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <optional> from [\[6\]](#page-4-9) section 23.6, with the exceptions as given below. All supporting symbols shall be contained within

<span id="page-75-1"></span>**[SWS\_CORE\_01030]**{DRAFT} **value member function overloads** d Contrary to the description in [\[6\]](#page-4-9), no member functions with this name exist in

**[SWS\_CORE\_01031]**{DRAFT} **class bad\_optional\_access** d No class named bad\_optional\_access is defined in the ara::core namespace. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-75-3"></span>**[SWS\_CORE\_01096]**{DRAFT} **swap overload for Optional** d There shall be an overload of the swap function within the namespace ara::core for arguments of

This section describes the ara::core::Variant type that represents a type-safe

**[SWS\_CORE\_01601]**{DRAFT} **Variant class template** d The namespace

All members and supporting constructs (such as global relational operators) of this class shall behave identical to those of header <variant> from [\[6\]](#page-4-9) section 23.7. All

<span id="page-75-5"></span>**[SWS\_CORE\_01696]**{DRAFT} **swap overload for Variant** d There shall be an overload of the swap function within the namespace ara::core for arguments of type

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

supporting symbols shall be contained within namespace ara::core.

void swap(Variant<Ts...>& lhs, Variant<Ts...>& rhs);

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

namespace ara::core.

template <typename T>

<span id="page-75-0"></span>**8.11 Variant data type**

template <typename... Ts> class Variant { ... };

template <typename... Ts>

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-75-4"></span>union.

76 of 108

<span id="page-75-2"></span>ara::core::Optional. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

type Optional. Its interface shall be equivalent to:

void swap(Optional<T>& lhs, Optional<T>& rhs);

ara::core shall provide a class template Variant:

Variant. Its interface shall be equivalent to:

This section describes the ara::core::StringView type that constitutes a readonly view over a contiguous sequence of characters, the storage of which is owned by

**[SWS\_CORE\_02001]**{DRAFT} **StringView class** d The namespace ara::core

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <string\_view> from [\[6\]](#page-4-9) section 24.4, except that non-const member functions are never declared with constexpr. (Note: This makes them compatible to C++11's semantics of constexpr member functions,

This section describes the ara::core::String type that represents sequences of

This class is closely modeled on std::string with a number of additions which come

**[SWS\_CORE\_03001]**{DRAFT} **String class** d The namespace ara::core shall

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::string in header <string> from [\[4\]](#page-4-7) section 21.3, except that this class's Allocator is implementation-defined. All supporting

<span id="page-76-4"></span>**[SWS\_CORE\_03301]**{DRAFT} **Implicit conversion to StringView** d An operator

<span id="page-76-5"></span>**[SWS\_CORE\_03302]**{DRAFT} **Constructor from StringView** d A constructor shall

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

symbols shall be contained within namespace ara::core.

be defined that accepts a StringView argument by value:

operator StringView() const noexcept;

explicit String(StringView sv);

shall be defined that provides implicit conversion to StringView:

All supporting symbols shall be contained within namespace ara::core.

<span id="page-76-0"></span>**8.12 StringView data type**

shall provide a class StringView:

which are always implicitly const.)

<span id="page-76-1"></span>**8.13 String data type**

provide a class String:

class String { ... };

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

77 of 108

class StringView { ... };

<span id="page-76-2"></span>another object.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

characters.

<span id="page-76-3"></span>from [\[6\]](#page-4-9).

<span id="page-77-0"></span>**[SWS\_CORE\_03303]**{DRAFT} **Constructor from implicit StringView** d A constructor shall be defined that accepts any type that is implicitly convertible to

<span id="page-77-1"></span>**[SWS\_CORE\_03304]**{DRAFT} **operator= from StringView** d An operator= mem-

<span id="page-77-2"></span>**[SWS\_CORE\_03305]**{DRAFT} **Assignment from StringView** d A member function

<span id="page-77-3"></span>**[SWS\_CORE\_03306]**{DRAFT} **Assignment from implicit StringView** d A member function shall be defined that allows assignment from any type that is implicitly

<span id="page-77-4"></span>**[SWS\_CORE\_03307]**{DRAFT} **operator+ from StringView** d An operator+= mem-

<span id="page-77-5"></span>**[SWS\_CORE\_03308]**{DRAFT} **Concatenation of StringView** d A member function

<span id="page-77-6"></span>**[SWS\_CORE\_03309]**{DRAFT} **Concatenation of implicit StringView** d A member function shall be defined that allows concatenation of any type that is implicitly convert-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

String& append(T const& t, size\_type pos, size\_type n = npos);

String& assign(T const& t, size\_type pos, size\_type n = npos);

ber function shall be defined that accepts a StringView argument by value:

shall be defined that allows concatenation of a StringView:

ber function shall be defined that accepts a StringView argument by value:

String(T const& t, size\_type pos, size\_type n);

shall be defined that allows assignment from StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

ible to StringView:

<span id="page-77-7"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

78 of 108

template <typename T>

template <typename T>

String& operator=(StringView sv);

String& assign(StringView sv);

String& operator+=(StringView sv);

String& append(StringView sv);

convertible to StringView:

template <typename T>

**[SWS\_CORE\_03310]**{DRAFT} **Insertion of StringView** d A member function shall

<span id="page-78-0"></span>**[SWS\_CORE\_03311]**{DRAFT} **Insertion of implicit StringView** d A member function shall be defined that allows insertion of any type that is implicitly convertible to

size\_type pos2, size\_type n = npos);

String& replace(size\_type pos1, size\_type n1, StringView sv);

the contents of any type that is implicitly convertible to StringView:

String& replace(size\_type pos1, size\_type n1, T const& t,

subsequence of \*this with the contents of a StringView:

<span id="page-78-1"></span>**[SWS\_CORE\_03312]**{DRAFT} **Replacement with StringView** d A member function shall be defined that allows replacement of a subsequence of \*this with the con-

<span id="page-78-2"></span>**[SWS\_CORE\_03313]**{DRAFT} **Replacement with implicit StringView** d A member function shall be defined that allows replacement of a subsequence of \*this with

size\_type pos2, size\_type n2 = npos);

<span id="page-78-3"></span>**[SWS\_CORE\_03314]**{DRAFT} **Replacement of iterator range with StringView** d A member function shall be defined that allows replacement of an iterator-bounded

String& replace(const\_iterator i1, const\_iterator i2, StringView sv);

<span id="page-78-4"></span>**[SWS\_CORE\_03315]**{DRAFT} **Forward-find a StringView** d A member function shall be defined that allows forward-searching for the contents of a StringView:

<span id="page-78-5"></span>**[SWS\_CORE\_03316]**{DRAFT} **Reverse-find a StringView** d A member function shall be defined that allows reverse-searching for the contents of a StringView:

size\_type rfind(StringView sv, size\_type pos = npos) const noexcept;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

size\_type find(StringView sv, size\_type pos = 0) const noexcept;

be defined that allows insertion of a StringView:

String& insert(size\_type pos1, T const& t,

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-78-6"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

79 of 108

template <typename T>

tents of a StringView:

template <typename T>

String& insert(size\_type pos, StringView sv);

**[SWS\_CORE\_03317]**{DRAFT} **Forward-find of character set within a StringView** d A member function shall be defined that allows forward-searching for

<span id="page-79-0"></span>**[SWS\_CORE\_03318]**{DRAFT} **Reverse-find of character set within a StringView** d A member function shall be defined that allows reverse-searching for any of the char-

<span id="page-79-1"></span>**[SWS\_CORE\_03319]**{DRAFT} **Forward-find of character set not within a StringView** d A member function shall be defined that allows forward-searching for

<span id="page-79-2"></span>**[SWS\_CORE\_03320]**{DRAFT} **Reverse-find of character set not within a StringView** d A member function shall be defined that allows reverse-searching for

<span id="page-79-3"></span>**[SWS\_CORE\_03321]**{DRAFT} **Comparison with a StringView** d A member func-

<span id="page-79-4"></span>**[SWS\_CORE\_03322]**{DRAFT} **Comparison of subsequence with a StringView** d A member function shall be defined that allows comparison of a subsequence of \*this

<span id="page-79-5"></span>**[SWS\_CORE\_03323]**{DRAFT} **Comparison of subsequence with a subsequence of a StringView** d A member function shall be defined that allows comparison of a subsequence of \*this with the contents of a subsequence of any type that is implicitly

— AUTOSAR CONFIDENTIAL —

tion shall be defined that allows comparison with the contents of a StringView:

int compare(size\_type pos1, size\_type n1, StringView sv) const;

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

Document ID 903: AUTOSAR\_SWS\_CoreTypes

any of the characters within a StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

80 of 108

convertible to StringView:

acters within a StringView:

size\_type find\_first\_of(StringView sv,

size\_type find\_last\_of(StringView sv,

any of the characters not contained in a StringView:

any of the characters not contained in a StringView:

size\_type find\_last\_not\_of(StringView sv,

int compare(StringView sv) const noexcept;

with the contents of a StringView:

size\_type find\_first\_not\_of(StringView sv,

template <typename T>

<span id="page-80-0"></span>**8.14 Span data type**

but has been adapted in several ways:

<span id="page-80-1"></span>**[SWS\_CORE\_01901]**{DRAFT} d

*Symbol:* ara::core::dynamic\_extent *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Kind:* variable

*Type:* std::ptrdiff\_t

81 of 108

• Span::operator() has been removed.

with only a slight performance degradation.

make the operator implicitly const in C++11.

• An additional type alias Span::size\_type has been added.

*Syntax:* constexpr std::ptrdiff\_t ara::core::dynamic\_extent= -1;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

• A number of global MakeSpan function overloads have been added.

String. Its interface shall be equivalent to:

void swap(String& lhs, String& rhs);

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

int compare(size\_type pos1, size\_type n1, T const& t,

size\_type pos2, size\_type n2 = npos) const;

<span id="page-80-2"></span>**[SWS\_CORE\_03296]**{DRAFT} **swap overload for String** d There shall be an overload of the swap function within the namespace ara::core for arguments of type

This section describes the ara::core::Span type that constitutes a view over a contiguous sequence of objects, the storage of which is owned by another object.

This specification is based on the draft standard of std::span from [\[7\]](#page-4-10) section 21.7,

• All symbols from section 21.7.3.7 (span.comparison) have been removed.

• All symbols from section 21.7.3.8 (span.objectrep) have been removed.

• All references to std::array have been replaced with ara::core::Array; support for std::array still exists with the generic Container-based functions,

• constexpr has been removed from the assignment operator, because it would

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

4

The constant is always set to std::ptrdiff\_t(-1).

*Syntax:* template <typename T, std::ptrdiff\_t Extent = dynamic\_extent>

Extent = dynamic\_extent std::ptrdiff\_t

*Syntax:* using ara::core::Span< T, Extent >::element\_type = T;

*Syntax:* using ara::core::Span< T, Extent >::value\_type = typename std::remove\_cv<element\_type>::type;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* A constant for creating Spans with dynamic sizes.

class Span {...}; *Template param:* T typename

*Description:* A view over a contiguous sequence of objects.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-81-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-81-0"></span>**[SWS\_CORE\_01900]**{DRAFT} d

*Symbol:* ara::core::Span *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::element\_type

**[SWS\_CORE\_01911]**{DRAFT} d

*Scope:* class ara::core::Span

<span id="page-81-2"></span>**[SWS\_CORE\_01912]**{DRAFT} d

*Kind:* type alias

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::value\_type *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-81-3"></span>**[SWS\_CORE\_01913]**{DRAFT} d

*Description:* Alias for the type of elements in this Span.

*Derived from:* typename std::remove\_cv<element\_type>::type

*Description:* Alias for the type of values in this Span.

*Kind:* type alias

*Derived from:* T

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

82 of 108

*Kind:* class

*Kind:* type alias

*Derived from:* std::ptrdiff\_t

<span id="page-82-0"></span>**[SWS\_CORE\_01914]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::size\_type *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* type alias

*Derived from:* std::ptrdiff\_t

<span id="page-82-3"></span>**[SWS\_CORE\_01921]**{DRAFT} d

*Kind:* type alias

*Derived from:* index\_type

<span id="page-82-1"></span>**[SWS\_CORE\_01915]**{DRAFT} d

*Symbol:* ara::core::Span::pointer *Scope:* class ara::core::Span *Derived from:* element\_type\*

*Header file:* #include "ara/core/span.h"

**[SWS\_CORE\_01916]**{DRAFT} d

*Description:* Alias type for a pointer to an element.

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-82-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

83 of 108

*Symbol:* ara::core::Span::index\_type *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::difference\_type

*Syntax:* using ara::core::Span< T, Extent >::index\_type = std::ptrdiff\_t;

*Syntax:* using ara::core::Span< T, Extent >::difference\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Span.

*Syntax:* using ara::core::Span< T, Extent >::size\_type = index\_type;

*Syntax:* using ara::core::Span< T, Extent >::pointer = element\_type\*;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Alias for the type of parameters that indicate a size or a number of values.

*Description:* Alias for the type of parameters that indicate an index into the Span.

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

84 of 108

*Symbol:* ara::core::Span::reference *Scope:* class ara::core::Span *Derived from:* element\_type&

*Header file:* #include "ara/core/span.h"

<span id="page-83-0"></span>**[SWS\_CORE\_01917]**{DRAFT} d

*Symbol:* ara::core::Span::iterator *Scope:* class ara::core::Span *Derived from:* implementation\_defined

*Header file:* #include "ara/core/span.h"

<span id="page-83-1"></span>**[SWS\_CORE\_01918]**{DRAFT} d

*Scope:* class ara::core::Span *Derived from:* implementation\_defined

*Header file:* #include "ara/core/span.h"

<span id="page-83-2"></span>**[SWS\_CORE\_01919]**{DRAFT} d

*Scope:* class ara::core::Span

*Symbol:* ara::core::Span::reverse\_iterator

*Kind:* type alias

*Description:* The type of a const\_iterator to elements.

ConstexprIterator.

*Symbol:* ara::core::Span::const\_iterator

*Kind:* type alias

*Description:* The type of an iterator to elements.

ConstexprIterator.

*Syntax:* using ara::core::Span< T, Extent >::const\_iterator = implementation\_defined;

*Kind:* type alias

*Description:* Alias type for a reference to an element.

*Syntax:* using ara::core::Span< T, Extent >::reference = element\_type&;

*Syntax:* using ara::core::Span< T, Extent >::iterator = implementation\_defined;

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

Document ID 903: AUTOSAR\_SWS\_CoreTypes

5

— AUTOSAR CONFIDENTIAL —

4

*Syntax:* using ara::core::Span< T, Extent >::reverse\_iterator = std::reverse\_iterator<iterator>;

*Syntax:* using ara::core::Span< T, Extent >::const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

*Syntax:* constexpr index\_type ara::core::Span< T, Extent >::extent= Extent;

*Syntax:* constexpr ara::core::Span< T, Extent >::Span () noexcept;

This constructor shall not participate in overload resolution unless Extent <= 0 is true.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

*Derived from:* std::reverse\_iterator<iterator>

*Header file:* #include "ara/core/span.h"

<span id="page-84-0"></span>**[SWS\_CORE\_01920]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-84-1"></span>**[SWS\_CORE\_01931]**{DRAFT} d

*Symbol:* ara::core::Span::extent *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* variable

*Type:* index\_type

<span id="page-84-2"></span>**[SWS\_CORE\_01941]**{DRAFT} d

*Symbol:* ara::core::Span::Span() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Default constructor.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-84-3"></span>**[SWS\_CORE\_01942]**{DRAFT} d

*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

85 of 108

*Description:* The type of a reverse\_iterator to elements.

*Symbol:* ara::core::Span::const\_reverse\_iterator

*Derived from:* std::reverse\_iterator<const\_iterator>

*Description:* The type of a const\_reverse\_iterator to elements.

*Description:* A constant reflecting the configured Extent of this Span.

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-85-0"></span>**[SWS\_CORE\_01943]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-85-1"></span>**[SWS\_CORE\_01944]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

<span id="page-85-2"></span>**[SWS\_CORE\_01945]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

86 of 108

*Kind:* function

*Symbol:* ara::core::Span::Span(pointer ptr, index\_type count)

*Parameters (in):* ptr the pointer

*Description:* Construct a new Span from the given pointer and size.

shall be equal to Extent.

*Symbol:* ara::core::Span::Span(pointer firstElem, pointer lastElem)

pointer lastElem);

shall be equal to Extent.

*Symbol:* ara::core::Span::Span(element\_type(&arr)

noexcept;

*Template param:* N the size of the raw array

*Parameters (in):* arr the raw array

*Description:* Construct a new Span from the given raw array.

convertible to T(\*)[].

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Parameters (in):* firstElem pointer to the first element

*Description:* Construct a new Span from the open range between [firstElem, lastElem).

count);

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (pointer ptr, index\_type

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (pointer firstElem,

lastElem pointer to past the last element

[first, last) shall be a valid range. If @ extent is not equal to dynamic\_extent, then (last - first)

constexpr ara::core::Span< T, Extent >::Span (element\_type(&arr)[N])

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, andstd::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

Document ID 903: AUTOSAR\_SWS\_CoreTypes

— AUTOSAR CONFIDENTIAL —

count the number of elements to take from ptr

[ptr, ptr + count) shall be a valid range. If Extent is not equal to dynamic\_extent, then count

constexpr ara::core::Span< T, Extent >::Span (Array< value\_type, N >

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, andstd::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

constexpr ara::core::Span< T, Extent >::Span (Array< value\_type, N >

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, andstd::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

constexpr ara::core::Span< T, Extent >::Span (Container &cont);

Document ID 903: AUTOSAR\_SWS\_CoreTypes

5

— AUTOSAR CONFIDENTIAL —

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01946]**{DRAFT} d

*Scope:* class ara::core::Span

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01947]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

<span id="page-86-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

87 of 108

<span id="page-86-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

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

is false,ara::core::data(cont) and ara::core::size(cont) are both well-formed,

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a specialization of Span,Container is not a specialization of Array,std::is\_array<Container>::value

andstd::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible to T(\*)[].

constexpr ara::core::Span< T, Extent >::Span (Container const &cont);

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a specialization of Span,Container is not a specialization of Array,std::is\_array<Container>::value

andstd::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible to T(\*)[].

is false,ara::core::data(cont) and ara::core::size(cont) are both well-formed,

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (Span const &other)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Construct a new Span from the given container.

*Symbol:* ara::core::Span::Span(Container const &cont)

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Construct a new Span from the given const container.

*Syntax:* template <typename Container>

*Symbol:* ara::core::Span::Span(Span const &other)

noexcept=default; *Parameters (in):* other the other instance

*Description:* Copy construct a new Span from another instance.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

88 of 108

<span id="page-87-0"></span>**[SWS\_CORE\_01948]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-87-1"></span>**[SWS\_CORE\_01949]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-87-2"></span>**[SWS\_CORE\_01950]**{DRAFT} d

*Kind:* function

constexpr ara::core::Span< T, Extent >::Span (Span< U, N > const &s)

This ctor allows construction of a cv-qualified Span from a normal Span, and also of a

*Kind:* function

*Exception Safety:* noexcept

<span id="page-88-0"></span>**[SWS\_CORE\_01951]**{DRAFT} d

*Symbol:* ara::core::Span::~Span() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::operator=(Span const &other)

*Return value:* Span & \*this

noexcept=default; *Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-88-1"></span>**[SWS\_CORE\_01952]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Copy assignment operator.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-88-2"></span>**[SWS\_CORE\_01961]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

89 of 108

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Converting constructor.

*Symbol:* ara::core::Span::Span(Span< U, N > const &s)

noexcept;

*Syntax:* template <typename U, std::ptrdiff\_t N>

*Parameters (in):* s the other Span instance

*Template param:* U the type of elements within the other Span

dynamic\_extent-Span<> from a static extent-one.

*Syntax:* ara::core::Span< T, Extent >::~Span () noexcept=default;

*Syntax:* Span& ara::core::Span< T, Extent >::operator= (Span const &other)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

N the Extent of the other Span

constexpr Span<element\_type, Count> ara::core::Span< T, Extent

the subspan

constexpr Span<element\_type, Count> ara::core::Span< T, Extent >::last

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

90 of 108

*Symbol:* ara::core::Span::first() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-89-0"></span>**[SWS\_CORE\_01962]**{DRAFT} d

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-89-1"></span>**[SWS\_CORE\_01963]**{DRAFT} d

*Symbol:* ara::core::Span::last() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-89-2"></span>**[SWS\_CORE\_01964]**{DRAFT} d

*Kind:* function

*Kind:* function

*Syntax:* template <std::ptrdiff\_t Count>

*Symbol:* ara::core::Span::first(index\_type count)

*Return value:* Span< element\_type, dynamic\_extent >

*Syntax:* template <std::ptrdiff\_t Count>

() const ;

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the last elements of this Span.

>::first () const ;

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the first elements of this Span.

*Description:* Return a subspan containing only the first elements of this Span.

*Template param:* Count the number of elements to take over

— AUTOSAR CONFIDENTIAL —

*Template param:* Count the number of elements to take over

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T, Extent >::first (index\_type count) const ; *Parameters (in):* count the number of elements to take over

the subspan

constexpr auto ara::core::Span< T, Extent >::subspan () const -> Span<

Extent >::subspan (index\_type offset, index\_type count=dynamic\_extent)

the subspan

Document ID 903: AUTOSAR\_SWS\_CoreTypes

count the number of elements to take over

— AUTOSAR CONFIDENTIAL —

Count the number of elements to take over

Count != dynamic\_extent ? Count : (Extent != dynamic\_extent ? Extent - Offset :

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-90-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

91 of 108

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::Span::subspan() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

**[SWS\_CORE\_01966]**{DRAFT} d

*Scope:* class ara::core::Span

const ;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-90-2"></span>**[SWS\_CORE\_01967]**{DRAFT} d

*Kind:* function

<span id="page-90-0"></span>**[SWS\_CORE\_01965]**{DRAFT} d

*Kind:* function

*Symbol:* ara::core::Span::last(index\_type count)

*Return value:* Span< element\_type, dynamic\_extent >

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T, Extent >::last (index\_type count) const ; *Parameters (in):* count the number of elements to take over

*Description:* Return a subspan containing only the last elements of this Span.

*Syntax:* template <std::ptrdiff\_t Offset, std::ptrdiff\_t Count>

*Template param:* Offset offset into this Span from which to start

*Symbol:* ara::core::Span::subspan(index\_type offset, index\_type count=dynamic\_extent)

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T,

*Parameters (in):* offset offset into this Span from which to start

The second template argument of the returned Span type is:

element\_type, SEE\_BELOW >;

*Return value:* auto the subspan

dynamic\_extent)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-91-0"></span>**[SWS\_CORE\_01968]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01969]**{DRAFT} d

*Symbol:* ara::core::Span::empty() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Description:* Return whether this Span is empty.

*Symbol:* ara::core::Span::operator[](index\_type idx)

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01970]**{DRAFT} d

*Scope:* class ara::core::Span

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-91-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-91-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

92 of 108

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

4

*Syntax:* constexpr reference ara::core::Span< T, Extent >::operator[]

*Syntax:* constexpr pointer ara::core::Span< T, Extent >::data () const

*Syntax:* constexpr iterator ara::core::Span< T, Extent >::begin () const

*Syntax:* constexpr iterator ara::core::Span< T, Extent >::end () const

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Return a pointer to the start of the memory block covered by this Span.

(index\_type idx) const ; *Parameters (in):* idx the index into this Span

*Return value:* reference the reference

*Description:* Return a reference to the n-th element of this Span.

*Header file:* #include "ara/core/span.h"

**[SWS\_CORE\_01971]**{DRAFT} d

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

<span id="page-92-1"></span>**[SWS\_CORE\_01972]**{DRAFT} d

*Symbol:* ara::core::Span::begin() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01973]**{DRAFT} d

*Symbol:* ara::core::Span::end() *Scope:* class ara::core::Span

*Kind:* function

<span id="page-92-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-92-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

93 of 108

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

<span id="page-93-0"></span>**[SWS\_CORE\_01974]**{DRAFT} d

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

<span id="page-93-1"></span>**[SWS\_CORE\_01975]**{DRAFT} d

*Symbol:* ara::core::Span::cend() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-93-2"></span>**[SWS\_CORE\_01976]**{DRAFT} d

*Symbol:* ara::core::Span::rbegin() *Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

94 of 108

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

<span id="page-94-0"></span>**[SWS\_CORE\_01977]**{DRAFT} d

*Symbol:* ara::core::Span::rend() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_01978]**{DRAFT} d

*Symbol:* ara::core::Span::crbegin() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-94-2"></span>**[SWS\_CORE\_01979]**{DRAFT} d

*Symbol:* ara::core::Span::crend() *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-94-3"></span>**[SWS\_CORE\_01990]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-94-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

95 of 108

constexpr Span<T> MakeSpan (T \*ptr, typename Span< T >::index\_type

count the number of elements to take from ptr

constexpr Span<T> MakeSpan (T \*firstElem, T \*lastElem);

lastElem pointer to past the last element

constexpr Span<T, N> MakeSpan (T(&arr)[N]) noexcept;

N the size of the raw array

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

<span id="page-95-0"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-95-1"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

**[SWS\_CORE\_01991]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::MakeSpan(T(&arr) *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

*Syntax:* template <typename T, std::size\_t N>

*Description:* Create a new Span from the given raw array.

*Template param:* T the type of elements

*Parameters (in):* arr the raw array *Return value:* Span< T, N > the new Span

**[SWS\_CORE\_01992]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-95-2"></span>**[SWS\_CORE\_01993]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

96 of 108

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

constexpr Span<typename Container::value\_type> MakeSpan (Container

constexpr Span<typename Container::value\_type const> MakeSpan

This section describes the ara::core::InstanceSpecifier type. ara::core::InstanceSpecifiers are used to identify service port prototype instances within the AUTOSAR meta-model and are therefore used in the ara::com API. A detailed description and background can be found in [\[9\]](#page-4-12) chapter

ara::core::InstanceSpecifier is basically a wrapper for a valid meta-model related string in the form: <shortname context1>/<shortname context2>/.../<shortname contextN>/<shortname of PortPrototype>. "Valid" is meant here according to the syntax: The string has to be a valid shortname path in terms of AUTOSAR meta model definitions, i.e. a row of valid AUTOSAR shortnames separated by "/" as path delim-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

the new Span

the new Span

*Kind:* function

*Scope:* namespace ara::core

*Return value:* Span< typename

<span id="page-96-1"></span>**[SWS\_CORE\_01994]**{DRAFT} d

*Scope:* namespace ara::core

*Return value:* Span< typename

*Header file:* #include "ara/core/span.h"

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

8.4.4.

iter.

97 of 108

*Header file:* #include "ara/core/span.h"

*Symbol:* ara::core::MakeSpan(Container &cont)

*Syntax:* template <typename Container>

&cont);

*Template param:* Container the type of container *Parameters (in):* cont the container

Container::value\_type >

*Description:* Create a new Span from the given container.

*Symbol:* ara::core::MakeSpan(Container const &cont)

(Container const &cont); *Template param:* Container the type of container *Parameters (in):* cont the container

Container::value\_type const >

*Description:* Create a new Span from the given const container.

*Syntax:* template <typename Container>

<span id="page-96-0"></span>**8.15 InstanceSpecifier data type**

ara::core::InstanceSpecifier is designed to be either constructed from a string representation via a factory method makeInstanceSpecifier, which provides an exception-free solution by using a construction token pattern, or directly by using the ctor overload with a string parameter, which might throw an exception, if

*Description:* class representing an AUTOSAR Instance Specifier, which is basically an AUTOSAR

*Symbol:* ara::core::InstanceSpecifier::InstanceSpecifier(StringView metaModelIdentifier)

*Syntax:* explicit InstanceSpecifier (StringView metaModelIdentifier);

*Symbol:* ara::core::InstanceSpecifier::InstanceSpecifier(ConstructionToken &&token)

*Syntax:* explicit InstanceSpecifier (ConstructionToken &&token) noexcept; *Parameters (in):* token construction token obtained via Preconstruct.

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

*Exceptions:* InstanceSpecifierException in case the given metamodel\_identifier isn't a valid

<span id="page-97-0"></span>the string representation is invalid.

**[SWS\_CORE\_08001]**{DRAFT} d

<span id="page-97-1"></span>**[SWS\_CORE\_08021]**{DRAFT} d

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* throwing ctor from meta-model string

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* non-throwing ctor for construction token pattern

*Kind:* function

*Symbol:* ara::core::InstanceSpecifier *Scope:* namespace ara::core

*Syntax:* class InstanceSpecifier {...}; *Header file:* #include "ara/core/instance\_specifier.h"

shortname-path wrapper.

*Kind:* class

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

<span id="page-97-2"></span>c*[\(RS\\_Main\\_00320\)](#page-11-0)*

<span id="page-97-3"></span>c*[\(RS\\_Main\\_00320\)](#page-11-0)*

98 of 108

**[SWS\_CORE\_08022]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_08029]**{DRAFT} d

AUTOSAR AP Release 19-03

where path separator is '/'. Lifetime of underlying string has to exceed the lifetime of the constructed

Document ID 903: AUTOSAR\_SWS\_CoreTypes

meta-model identifier/short name path.

InstanceSpecifier.

*Kind:* function

*Description:* Destructor.

<span id="page-98-0"></span>**[SWS\_CORE\_08031]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-98-1"></span>**[SWS\_CORE\_08042]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-98-2"></span>**[SWS\_CORE\_08043]**{DRAFT} d

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

99 of 108

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Symbol:* ara::core::InstanceSpecifier::~InstanceSpecifier()

*Symbol:* ara::core::InstanceSpecifier::Preconstruct(StringView metaModelIdentifier)

*Symbol:* ara::core::InstanceSpecifier::operator==(InstanceSpecifier const &other)

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Syntax:* bool operator== (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case both InstanceSpecifiers are denoting

— AUTOSAR CONFIDENTIAL —

Identifier) noexcept;

*Syntax:* static Result<ConstructionToken> Preconstruct (StringView metaModel

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

*Return value:* Result< ConstructionToken > a construction token from which an instance

*Scope:* class ara::core::InstanceSpecifier *Syntax:* ~InstanceSpecifier ();

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* preconstruct method for InstanceSpecifier.

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Header file:* #include "ara/core/instance\_specifier.h"

AUTOSAR AP Release 19-03

where path separator is '/'. Lifetime of underlying string has to exceed the lifetime of the constructed

specifier can be constructed or an error

exactly the same model element, false else.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

InstanceSpecifier.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-99-0"></span>**[SWS\_CORE\_08044]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-99-1"></span>**[SWS\_CORE\_08045]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_CORE\_08046]**{DRAFT} d

<span id="page-99-2"></span>c*[\(RS\\_Main\\_00320\)](#page-11-0)*

100 of 108

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Symbol:* ara::core::InstanceSpecifier::operator==(StringView other)

*Syntax:* bool operator== (StringView other) const noexcept;

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Symbol:* ara::core::InstanceSpecifier::operator!=(InstanceSpecifier const &other)

*Description:* uneq operator to compare with other InstanceSpecifier instance.

*Symbol:* ara::core::InstanceSpecifier::operator!=(StringView other)

*Syntax:* bool operator!= (StringView other) const noexcept;

*Description:* uneq operator to compare with other InstanceSpecifier string representation.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool false in case this InstanceSpecifiers is denoting

— AUTOSAR CONFIDENTIAL —

*Syntax:* bool operator!= (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool false in case both InstanceSpecifiers are denoting

*Parameters (in):* other string representation to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is denoting

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

AUTOSAR AP Release 19-03

exactly the same model element as other, false else.

exactly the same model element, true else.

exactly the same model element as other, true else.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

than other, false else.

the constructor.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-100-0"></span>**[SWS\_CORE\_08041]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-100-1"></span>**[SWS\_CORE\_08090]**{DRAFT} d

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

101 of 108

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Symbol:* ara::core::InstanceSpecifier::ToString() *Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

*Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* StringView ToString () const noexcept;

*Description:* method to return the stringified form of InstanceSpecifier

*Symbol:* ara::core::MakeInstanceSpecifier(StringView metaModelIdentifier)

Identifier) noexcept;

collecting identifiers in maps).

*Symbol:* ara::core::InstanceSpecifier::operator<(InstanceSpecifier const &other)

*Syntax:* bool operator< (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is lexically lower

*Description:* lower than operator to compare with other InstanceSpecifier for ordering purposes (f.i. when

*Return value:* StringView stringified form of InstanceSpecifier. Lifetime of the

*Syntax:* Result<InstanceSpecifier> MakeInstanceSpecifier (StringView metaModel

*Parameters (in):* metaModelIdentifier stringified form of InstanceSpecifier. Lifetime of

*Return value:* Result< InstanceSpecifier > a Result containing valid InstanceSpecifier or an

*Description:* A non-throwing helper method to create InstanceSpecifier from a string representation.

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 19-03

underlying string is only guaranteed for the lifetime of the underlying string of the StringView passed to

underlying string has to exceed the lifetime of the

Document ID 903: AUTOSAR\_SWS\_CoreTypes

constructed InstanceSpecifier.

ErrorCode

The data types ara::core::in\_place\_t, ara::core::in\_place\_type\_t, and ara::core::in\_place\_index\_t are disambiguation tags that can be passed to certain constructors of ara::core::Optional and ara::core::Variant to indicate that the contained type shall be constructed in-place, i.e. without any copy

They are equivalent to std::in\_place\_t, std::in\_place\_type\_t, and

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

An instance of this type can be passed to certain constructors of ara::core::Optional to denote the intention that construction of the contained type shall be done in-place, i.e. without any

<span id="page-101-0"></span>**8.16 Generic helpers**

operation taking place.

<span id="page-101-2"></span>**8.16.1.1 in\_place\_t tag**

*Kind:* struct

<span id="page-101-4"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-101-5"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

102 of 108

<span id="page-101-3"></span>**[SWS\_CORE\_04011]**{DRAFT} d

*Symbol:* ara::core::in\_place\_t *Scope:* namespace ara::core

**[SWS\_CORE\_04012]**{DRAFT} d

**[SWS\_CORE\_04013]**{DRAFT} d

*Kind:* function

*Syntax:* struct in\_place\_t {...}; *Header file:* #include "ara/core/utility.h"

*Symbol:* ara::core::in\_place\_t::in\_place\_t() *Scope:* struct ara::core::in\_place\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Syntax:* explicit in\_place\_t ()=default;

*Description:* Denote an operation to be performed in-place.

copying taking place.

<span id="page-101-1"></span>**8.16.1 In-place disambiguation tags**

std::in\_place\_index\_t from [\[6\]](#page-4-9).

*Kind:* variable

*Type:* in\_place\_t

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

103 of 108

*Symbol:* ara::core::in\_place *Scope:* namespace ara::core

<span id="page-102-0"></span>**8.16.1.2 in\_place\_type\_t tag**

<span id="page-102-2"></span>**[SWS\_CORE\_04021]**{DRAFT} d

*Symbol:* ara::core::in\_place\_type\_t *Scope:* namespace ara::core

*Syntax:* template <typename T >

*Header file:* #include "ara/core/utility.h"

<span id="page-102-3"></span>**[SWS\_CORE\_04022]**{DRAFT} d

*Kind:* function

*Kind:* struct

*Header file:* #include "ara/core/utility.h"

*Description:* The singleton instance of in\_place\_t.

*Syntax:* constexpr in\_place\_t ara::core::in\_place;

struct in\_place\_type\_t {...};

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Syntax:* explicit ara::core::in\_place\_type\_t< T >::in\_place\_type\_t ()=default;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Denote a type-distinguishing operation to be performed in-place.

copying taking place.

*Symbol:* ara::core::in\_place\_type\_t::in\_place\_type\_t()

*Scope:* struct ara::core::in\_place\_type\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

<span id="page-102-1"></span>**8.16.1.3 in\_place\_index\_t tag**

<span id="page-102-4"></span>**[SWS\_CORE\_04031]**{DRAFT} d

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Kind:* struct

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

ous containers.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

104 of 108

*Symbol:* ara::core::in\_place\_index\_t *Scope:* namespace ara::core *Syntax:* template <size\_t I>

*Header file:* #include "ara/core/utility.h"

<span id="page-103-1"></span>**[SWS\_CORE\_04032]**{DRAFT} d

*Kind:* function

struct in\_place\_index\_t {...};

*Syntax:* explicit ara::core::in\_place\_index\_t< I >::in\_place\_index\_t

These global functions allow uniform access to the data and size properties of contigu-

constexpr auto data (Container &c) -> decltype(c.data());

<span id="page-103-2"></span>They are equivalent to std::data, std::size, and std::empty from [\[6\]](#page-4-9).

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Return value:* auto a pointer to the first element of the container

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Return a pointer to the block of memory that contains the elements of a container.

*Description:* Denote an index-distinguishing operation to be performed in-place.

copying taking place.

*Symbol:* ara::core::in\_place\_index\_t::in\_place\_index\_t()

()=default;

*Scope:* struct ara::core::in\_place\_index\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

<span id="page-103-0"></span>**8.16.2 Non-member container access**

*Symbol:* ara::core::data(Container &c) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

<span id="page-103-3"></span>**[SWS\_CORE\_04111]**{DRAFT} d

*Syntax:* template <typename Container>

**[SWS\_CORE\_04110]**{DRAFT} d

*Kind:* function

constexpr auto data (Container const &c) -> decltype(c.data());

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Symbol:* ara::core::data(Container const &c)

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Return value:* auto a pointer to the first element of the container

*Description:* Return a const\_pointer to the block of memory that contains the elements of a container.

constexpr T\* data (T(&array)[N]) noexcept;

*Return value:* T \* a pointer to the first element of the array

*Description:* Return a pointer to the block of memory that contains the elements of a raw array.

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* E const \* a pointer to the first element of the std::initializer\_list

— AUTOSAR CONFIDENTIAL —

*Description:* Return a pointer to the block of memory that contains the elements of a std::initializer\_list.

*Parameters (in):* il the std::initializer\_list

N the number of elements in the array

constexpr E const\* data (std::initializer\_list< E > il) noexcept;

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

<span id="page-104-0"></span>**[SWS\_CORE\_04112]**{DRAFT} d

*Symbol:* ara::core::data(T(&array) *Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Symbol:* ara::core::data(std::initializer\_list< E > il)

*Syntax:* template <typename T, std::size\_t N>

*Kind:* function

*Exception Safety:* noexcept

<span id="page-104-1"></span>**[SWS\_CORE\_04113]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-104-2"></span>**[SWS\_CORE\_04120]**{DRAFT} d

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

105 of 108

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

constexpr auto size (Container const &c) -> decltype(c.size());

constexpr std::size\_t size (T const (&array)[N]) noexcept;

N the number of elements in the array

constexpr auto empty (Container const &c) -> decltype(c.empty());

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Symbol:* ara::core::size(Container const &c)

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container *Return value:* auto the size of the container

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a container.

*Symbol:* ara::core::size(T const (&array)

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array *Return value:* std::size\_t the size of the array, i.e. N

*Template param:* Container a type with a empty() method *Parameters (in):* c an instance of Container

*Return value:* auto true if the container is empty, false otherwise

— AUTOSAR CONFIDENTIAL —

<span id="page-105-0"></span>**[SWS\_CORE\_04121]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a raw array.

*Symbol:* ara::core::empty(Container const &c)

*Syntax:* template <typename Container>

*Description:* Return whether the given container is empty.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-105-1"></span>**[SWS\_CORE\_04130]**{DRAFT} d

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

**[SWS\_CORE\_04131]**{DRAFT} d

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-105-2"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

106 of 108

*Kind:* function

*Exception Safety:* noexcept

<span id="page-106-1"></span>**[SWS\_CORE\_04132]**{DRAFT} d

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

<span id="page-106-0"></span>**8.17 Initialization and Shutdown**

<span id="page-106-2"></span>**[SWS\_CORE\_10001]**{DRAFT} d

*Symbol:* ara::core::Initialize() *Scope:* namespace ara::core

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

Applications.

107 of 108

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Symbol:* ara::core::empty(T const (&array)

*Syntax:* template <typename T, std::size\_t N>

*Return value:* bool false

*Description:* Return whether the given raw array is empty.

*Symbol:* ara::core::empty(std::initializer\_list< E > il)

*Parameters (in):* array the raw array

*Template param:* T the type of array elements

constexpr bool empty (T const (&array)[N]) noexcept;

N the number of elements in the array

As raw arrays cannot have zero elements in C++, this function always returns false.

constexpr bool empty (std::initializer\_list< E > il) noexcept;

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* bool true if the std::initializer\_list is empty, false otherwise

This section describes the global initialization and shutdown functions that initialize resp. deinitialize data structures and threads of the AUTOSAR Runtime for Adaptive

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* il the std::initializer\_list

*Description:* Return whether the given std::initializer\_list is empty.

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

during initialization without ara::log.

4

*Return value:* ara::core::Result< void > A Result object that indicates whether the

*Description:* Initializes data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

*Return value:* ara::core::Result< void > A Result object that indicates whether the ARA was

*Description:* Destroy all data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

destruction of statically initialized data will lead to undefined behavior.

— AUTOSAR CONFIDENTIAL —

ara::log.

After this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that the static initialization has completed and destruciton of statically initialized data has not yet started. Calls made to ARA APIs after a call to

ara::core::Deinitialize() but before destruction of statically initialized data will be rejected with an error or, if no error is defined, lead to undefined behavior. Calls made to ARA APIs after the

Prior to this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that static memory initialization has completed. Depending on the individual functional cluster specification, the calling application may have to provide additional configuration data (e.g., set an Application ID for Logging) or make additional initailization calls (e.g., start a FindService in ara::com) before other API calls to the respective functional cluster can be made. Such calls must be made after the call to Initialize(). Calls to ARA APIs made before static initialization has completed lead to undefinded behavior. Calls made after static initialization has completed but before Initialize() was called will be rejected by the functional cluster implementation with an error or, if no error to be reported is defined, lead

*Syntax:* Result<void> Initialize ();

*Header file:* #include "ara/core/initialization.h"

<span id="page-107-0"></span>c*[\(RS\\_Main\\_00011\)](#page-11-1)*

c*[\(RS\\_Main\\_00011\)](#page-11-1)*

108 of 108

**[SWS\_CORE\_10002]**{DRAFT} d

*Symbol:* ara::core::Deinitialize() *Scope:* namespace ara::core

*Syntax:* Result<void> Deinitialize ();

*Header file:* #include "ara/core/initialization.h"

*Kind:* function

to undefined behavior.

AUTOSAR AP Release 19-03

AUTOSAR Adaptive Runtime for Applications was successfully initialized. Note that this is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log failed to correctly initialize. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors

successfully destroyed. Typical error cases to be reported here are that the user is still holding some resource inside the ARA. Note that this Result is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during deinitialization without

Document ID 903: AUTOSAR\_SWS\_CoreTypes