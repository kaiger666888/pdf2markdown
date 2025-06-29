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

**Document Title** Specification of Core Types for

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 903

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

1 of 103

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

2 of 103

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

8.1 [ErrorDomain](#page-22-1) data type . . . . . . . . . . . . . . . . . . . . . . . . . . 23 8.2 [ErrorCode](#page-27-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 8.3 [Exception](#page-31-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 8.4 Result [data type](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.5 Posix Error Domain](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.5.1 POSIX error codes](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 8.5.2 [PosixException](#page-46-0) type . . . . . . . . . . . . . . . . . . . . . 47 8.5.3 [PosixErrorDomain](#page-47-0) type . . . . . . . . . . . . . . . . . . . 48 8.5.4 [GetPosixDomain](#page-49-0) accessor function . . . . . . . . . . . . . 50

[8 API specification](#page-22-0) 23

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

[3.1 Input documents & related standards and norms](#page-4-3) . . . . . . . . . . . . 5

[4.1 Limitations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Applicability to car domains](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 103

8.5.5 MakeErrorCode overload for [PosixErrorDomain](#page-50-0) . . . . 51 8.6 Future and Promise [data types](#page-50-1) . . . . . . . . . . . . . . . . . . . . . 51 8.6.1 [future\\_errc](#page-51-0) enumeration . . . . . . . . . . . . . . . . . . 52 8.6.2 [FutureException](#page-51-1) type . . . . . . . . . . . . . . . . . . . . 52 8.6.3 [FutureErrorDomain](#page-52-0) type . . . . . . . . . . . . . . . . . . 53 8.6.4 [GetFutureDomain](#page-54-0) accessor function . . . . . . . . . . . . 55 8.6.5 MakeErrorCode overload for [FutureErrorDomain](#page-54-1) . . . . 55 8.6.6 [future\\_status](#page-55-0) enumeration . . . . . . . . . . . . . . . . . 56 8.6.7 Future [data type](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . 56 8.6.8 [Promise](#page-60-0) data type . . . . . . . . . . . . . . . . . . . . . . . 61 8.7 Array [data type](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 8.8 Vector [data type](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 8.9 Map [data type](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 8.10 [Optional](#page-67-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 8.11 Variant [data type](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 8.12 [StringView](#page-69-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . 70 8.13 String [data type](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 8.14 Span [data type](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 8.15 [InstanceSpecifier](#page-90-0) data type . . . . . . . . . . . . . . . . . . . . . 91 [8.16 Generic helpers](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.16.1 In-place disambiguation tags](#page-95-1) . . . . . . . . . . . . . . . . . . 96 8.16.1.1 [in\\_place\\_t](#page-95-2) tag . . . . . . . . . . . . . . . . . . . . 96 8.16.1.2 [in\\_place\\_type\\_t](#page-96-0) tag . . . . . . . . . . . . . . . . 97 8.16.1.3 [in\\_place\\_index\\_t](#page-97-0) tag . . . . . . . . . . . . . . . 98

[8.16.2 Non-member container access](#page-97-1) . . . . . . . . . . . . . . . . . 98 [8.17 Initialization and Shutdown](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . 102

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

4 of 103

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

5 of 103

<span id="page-4-12"></span>[9] Explanation of ara::com API

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter [7](#page-12-0) (["Functional Specification"](#page-12-0)) describes some behavior informally that

This Functional Cluster only depends on [\[2\]](#page-4-5), in particular the C++11 standard library.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-5-0"></span>**4 Constraints and assumptions**

should rather be given as specification items.

<span id="page-5-3"></span>**5 Dependencies to other modules**

<span id="page-5-1"></span>**4.1 Limitations**

this term.

"implementation-defined".

<span id="page-5-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

6 of 103

[\[SWS\\_CORE\\_00002\]](#page-14-3)

[\[SWS\\_CORE\\_00010\]](#page-20-4) [\[SWS\\_CORE\\_00012\]](#page-20-5) [\[SWS\\_CORE\\_00013\]](#page-20-6) [\[SWS\\_CORE\\_00040\]](#page-20-7) [\[SWS\\_CORE\\_00110\]](#page-22-2) [\[SWS\\_CORE\\_00121\]](#page-22-3) [\[SWS\\_CORE\\_00122\]](#page-22-4) [\[SWS\\_CORE\\_00123\]](#page-23-0) [\[SWS\\_CORE\\_00131\]](#page-23-1) [\[SWS\\_CORE\\_00132\]](#page-23-2) [\[SWS\\_CORE\\_00133\]](#page-24-0) [\[SWS\\_CORE\\_00134\]](#page-24-1) [\[SWS\\_CORE\\_00135\]](#page-23-3) [\[SWS\\_CORE\\_00136\]](#page-24-2) [\[SWS\\_CORE\\_00137\]](#page-25-0) [\[SWS\\_CORE\\_00138\]](#page-25-1) [\[SWS\\_CORE\\_00151\]](#page-25-2) [\[SWS\\_CORE\\_00152\]](#page-26-0) [\[SWS\\_CORE\\_00153\]](#page-26-1) [\[SWS\\_CORE\\_00154\]](#page-26-2) [\[SWS\\_CORE\\_00200\]](#page-44-2) [\[SWS\\_CORE\\_00211\]](#page-46-1) [\[SWS\\_CORE\\_00212\]](#page-47-1) [\[SWS\\_CORE\\_00221\]](#page-47-2)

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-6-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

environment.

<span id="page-6-2"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

7 of 103

**Requirement Description Satisfied by**

shall represent a rich and modern programming

<span id="page-6-1"></span>**[RS\_AP\_00128]** Use of exceptions in API. [\[SWS\\_CORE\\_00001\]](#page-14-2)

[\[SWS\\_CORE\\_00231\]](#page-47-3) [\[SWS\\_CORE\\_00232\]](#page-48-0) [\[SWS\\_CORE\\_00241\]](#page-48-1) [\[SWS\\_CORE\\_00242\]](#page-48-2) [\[SWS\\_CORE\\_00243\]](#page-48-3) [\[SWS\\_CORE\\_00244\]](#page-49-1) [\[SWS\\_CORE\\_00280\]](#page-49-2) [\[SWS\\_CORE\\_00290\]](#page-50-2) [\[SWS\\_CORE\\_00321\]](#page-55-2) [\[SWS\\_CORE\\_00322\]](#page-55-3) [\[SWS\\_CORE\\_00323\]](#page-56-0) [\[SWS\\_CORE\\_00325\]](#page-57-0) [\[SWS\\_CORE\\_00326\]](#page-57-1) [\[SWS\\_CORE\\_00327\]](#page-58-0) [\[SWS\\_CORE\\_00328\]](#page-58-1) [\[SWS\\_CORE\\_00329\]](#page-58-2) [\[SWS\\_CORE\\_00330\]](#page-59-0) [\[SWS\\_CORE\\_00331\]](#page-59-1) [\[SWS\\_CORE\\_00332\]](#page-60-1) [\[SWS\\_CORE\\_00333\]](#page-56-1) [\[SWS\\_CORE\\_00334\]](#page-55-4) [\[SWS\\_CORE\\_00335\]](#page-56-2) [\[SWS\\_CORE\\_00336\]](#page-57-2) [\[SWS\\_CORE\\_00340\]](#page-60-2) [\[SWS\\_CORE\\_00341\]](#page-60-3) [\[SWS\\_CORE\\_00342\]](#page-61-0) [\[SWS\\_CORE\\_00343\]](#page-62-0) [\[SWS\\_CORE\\_00344\]](#page-63-0) [\[SWS\\_CORE\\_00345\]](#page-63-1) [\[SWS\\_CORE\\_00346\]](#page-63-2) [\[SWS\\_CORE\\_00349\]](#page-61-1) [\[SWS\\_CORE\\_00350\]](#page-61-2) [\[SWS\\_CORE\\_00351\]](#page-62-1) [\[SWS\\_CORE\\_00352\]](#page-62-2) [\[SWS\\_CORE\\_00353\]](#page-64-1) [\[SWS\\_CORE\\_00354\]](#page-64-2) [\[SWS\\_CORE\\_00361\]](#page-55-5) [\[SWS\\_CORE\\_00400\]](#page-51-2) [\[SWS\\_CORE\\_00411\]](#page-51-3) [\[SWS\\_CORE\\_00412\]](#page-51-4) [\[SWS\\_CORE\\_00421\]](#page-52-1) [\[SWS\\_CORE\\_00431\]](#page-52-2) [\[SWS\\_CORE\\_00432\]](#page-52-3) [\[SWS\\_CORE\\_00441\]](#page-52-4) [\[SWS\\_CORE\\_00442\]](#page-53-0) [\[SWS\\_CORE\\_00443\]](#page-53-1) [\[SWS\\_CORE\\_00444\]](#page-53-2) [\[SWS\\_CORE\\_00480\]](#page-54-2)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

8 of 103

[\[SWS\\_CORE\\_00490\]](#page-54-3) [\[SWS\\_CORE\\_00501\]](#page-27-1) [\[SWS\\_CORE\\_00511\]](#page-27-2) [\[SWS\\_CORE\\_00512\]](#page-28-0) [\[SWS\\_CORE\\_00513\]](#page-28-1) [\[SWS\\_CORE\\_00514\]](#page-29-0) [\[SWS\\_CORE\\_00515\]](#page-29-1) [\[SWS\\_CORE\\_00516\]](#page-29-2) [\[SWS\\_CORE\\_00517\]](#page-30-0) [\[SWS\\_CORE\\_00518\]](#page-30-1) [\[SWS\\_CORE\\_00601\]](#page-31-1) [\[SWS\\_CORE\\_00611\]](#page-31-2) [\[SWS\\_CORE\\_00612\]](#page-31-3) [\[SWS\\_CORE\\_00613\]](#page-31-4) [\[SWS\\_CORE\\_00701\]](#page-32-1) [\[SWS\\_CORE\\_00711\]](#page-32-2) [\[SWS\\_CORE\\_00712\]](#page-32-3) [\[SWS\\_CORE\\_00721\]](#page-33-0) [\[SWS\\_CORE\\_00722\]](#page-33-1) [\[SWS\\_CORE\\_00723\]](#page-33-2) [\[SWS\\_CORE\\_00724\]](#page-33-3) [\[SWS\\_CORE\\_00725\]](#page-34-0) [\[SWS\\_CORE\\_00726\]](#page-34-1) [\[SWS\\_CORE\\_00731\]](#page-34-2) [\[SWS\\_CORE\\_00732\]](#page-35-0) [\[SWS\\_CORE\\_00733\]](#page-35-1) [\[SWS\\_CORE\\_00734\]](#page-35-2) [\[SWS\\_CORE\\_00735\]](#page-36-0) [\[SWS\\_CORE\\_00736\]](#page-36-1) [\[SWS\\_CORE\\_00742\]](#page-37-0) [\[SWS\\_CORE\\_00743\]](#page-37-1) [\[SWS\\_CORE\\_00744\]](#page-37-2) [\[SWS\\_CORE\\_00745\]](#page-38-0) [\[SWS\\_CORE\\_00751\]](#page-38-1) [\[SWS\\_CORE\\_00752\]](#page-38-2) [\[SWS\\_CORE\\_00753\]](#page-39-0) [\[SWS\\_CORE\\_00754\]](#page-39-1) [\[SWS\\_CORE\\_00755\]](#page-39-2) [\[SWS\\_CORE\\_00756\]](#page-40-0) [\[SWS\\_CORE\\_00757\]](#page-40-1) [\[SWS\\_CORE\\_00758\]](#page-40-2) [\[SWS\\_CORE\\_00761\]](#page-41-0) [\[SWS\\_CORE\\_00762\]](#page-41-1) [\[SWS\\_CORE\\_00763\]](#page-41-2) [\[SWS\\_CORE\\_00765\]](#page-42-0) [\[SWS\\_CORE\\_00766\]](#page-42-1) [\[SWS\\_CORE\\_00767\]](#page-43-0) [\[SWS\\_CORE\\_00768\]](#page-43-1)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

9 of 103

[\[SWS\\_CORE\\_00796\]](#page-44-3) [\[SWS\\_CORE\\_01030\]](#page-68-1) [\[SWS\\_CORE\\_01031\]](#page-68-2) [\[SWS\\_CORE\\_01033\]](#page-67-1) [\[SWS\\_CORE\\_01096\]](#page-68-3) [\[SWS\\_CORE\\_01201\]](#page-64-3) [\[SWS\\_CORE\\_01296\]](#page-65-1) [\[SWS\\_CORE\\_01301\]](#page-65-2) [\[SWS\\_CORE\\_01390\]](#page-65-3) [\[SWS\\_CORE\\_01391\]](#page-65-4) [\[SWS\\_CORE\\_01392\]](#page-65-5) [\[SWS\\_CORE\\_01393\]](#page-66-1) [\[SWS\\_CORE\\_01394\]](#page-66-2) [\[SWS\\_CORE\\_01395\]](#page-66-3) [\[SWS\\_CORE\\_01396\]](#page-66-4) [\[SWS\\_CORE\\_01400\]](#page-66-5) [\[SWS\\_CORE\\_01496\]](#page-67-2) [\[SWS\\_CORE\\_01601\]](#page-68-4) [\[SWS\\_CORE\\_01696\]](#page-68-5) [\[SWS\\_CORE\\_01900\]](#page-73-1) [\[SWS\\_CORE\\_01901\]](#page-73-2) [\[SWS\\_CORE\\_01911\]](#page-74-0) [\[SWS\\_CORE\\_01912\]](#page-74-1) [\[SWS\\_CORE\\_01913\]](#page-74-2) [\[SWS\\_CORE\\_01914\]](#page-75-0) [\[SWS\\_CORE\\_01915\]](#page-75-1) [\[SWS\\_CORE\\_01916\]](#page-75-2) [\[SWS\\_CORE\\_01917\]](#page-76-0) [\[SWS\\_CORE\\_01918\]](#page-76-1) [\[SWS\\_CORE\\_01919\]](#page-76-2) [\[SWS\\_CORE\\_01920\]](#page-77-0) [\[SWS\\_CORE\\_01921\]](#page-75-3) [\[SWS\\_CORE\\_01931\]](#page-77-1) [\[SWS\\_CORE\\_01941\]](#page-77-2) [\[SWS\\_CORE\\_01942\]](#page-77-3) [\[SWS\\_CORE\\_01943\]](#page-78-0) [\[SWS\\_CORE\\_01944\]](#page-78-1) [\[SWS\\_CORE\\_01945\]](#page-79-0) [\[SWS\\_CORE\\_01946\]](#page-79-1) [\[SWS\\_CORE\\_01947\]](#page-79-2) [\[SWS\\_CORE\\_01948\]](#page-80-0) [\[SWS\\_CORE\\_01949\]](#page-80-1) [\[SWS\\_CORE\\_01950\]](#page-81-0) [\[SWS\\_CORE\\_01951\]](#page-81-1) [\[SWS\\_CORE\\_01952\]](#page-81-2) [\[SWS\\_CORE\\_01961\]](#page-82-0) [\[SWS\\_CORE\\_01962\]](#page-82-1) [\[SWS\\_CORE\\_01963\]](#page-82-2)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

10 of 103

[\[SWS\\_CORE\\_01964\]](#page-83-0) [\[SWS\\_CORE\\_01965\]](#page-83-1) [\[SWS\\_CORE\\_01966\]](#page-83-2) [\[SWS\\_CORE\\_01967\]](#page-84-0) [\[SWS\\_CORE\\_01968\]](#page-84-1) [\[SWS\\_CORE\\_01969\]](#page-84-2) [\[SWS\\_CORE\\_01970\]](#page-85-0) [\[SWS\\_CORE\\_01971\]](#page-85-1) [\[SWS\\_CORE\\_01972\]](#page-85-2) [\[SWS\\_CORE\\_01973\]](#page-86-0) [\[SWS\\_CORE\\_01974\]](#page-86-1) [\[SWS\\_CORE\\_01975\]](#page-86-2) [\[SWS\\_CORE\\_01976\]](#page-87-0) [\[SWS\\_CORE\\_01977\]](#page-87-1) [\[SWS\\_CORE\\_01978\]](#page-87-2) [\[SWS\\_CORE\\_01979\]](#page-88-0) [\[SWS\\_CORE\\_01990\]](#page-88-1) [\[SWS\\_CORE\\_01991\]](#page-88-2) [\[SWS\\_CORE\\_01992\]](#page-89-0) [\[SWS\\_CORE\\_01993\]](#page-89-1) [\[SWS\\_CORE\\_01994\]](#page-89-2) [\[SWS\\_CORE\\_02001\]](#page-69-2) [\[SWS\\_CORE\\_03001\]](#page-69-3) [\[SWS\\_CORE\\_03296\]](#page-73-3) [\[SWS\\_CORE\\_03301\]](#page-69-4) [\[SWS\\_CORE\\_03302\]](#page-69-5) [\[SWS\\_CORE\\_03303\]](#page-70-0) [\[SWS\\_CORE\\_03304\]](#page-70-1) [\[SWS\\_CORE\\_03305\]](#page-70-2) [\[SWS\\_CORE\\_03306\]](#page-70-3) [\[SWS\\_CORE\\_03307\]](#page-70-4) [\[SWS\\_CORE\\_03308\]](#page-70-5) [\[SWS\\_CORE\\_03309\]](#page-70-6) [\[SWS\\_CORE\\_03310\]](#page-70-7) [\[SWS\\_CORE\\_03311\]](#page-71-0) [\[SWS\\_CORE\\_03312\]](#page-71-1) [\[SWS\\_CORE\\_03313\]](#page-71-2) [\[SWS\\_CORE\\_03314\]](#page-71-3) [\[SWS\\_CORE\\_03315\]](#page-71-4) [\[SWS\\_CORE\\_03316\]](#page-71-5) [\[SWS\\_CORE\\_03317\]](#page-71-6) [\[SWS\\_CORE\\_03318\]](#page-72-0) [\[SWS\\_CORE\\_03319\]](#page-72-1) [\[SWS\\_CORE\\_03320\]](#page-72-2) [\[SWS\\_CORE\\_03321\]](#page-72-3) [\[SWS\\_CORE\\_03322\]](#page-72-4) [\[SWS\\_CORE\\_03323\]](#page-72-5) [\[SWS\\_CORE\\_04011\]](#page-95-3)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

11 of 103

[\[SWS\\_CORE\\_04012\]](#page-95-4) [\[SWS\\_CORE\\_04013\]](#page-96-1) [\[SWS\\_CORE\\_04021\]](#page-96-2) [\[SWS\\_CORE\\_04022\]](#page-96-3) [\[SWS\\_CORE\\_04031\]](#page-97-2) [\[SWS\\_CORE\\_04032\]](#page-97-3) [\[SWS\\_CORE\\_04110\]](#page-97-4) [\[SWS\\_CORE\\_04111\]](#page-98-0) [\[SWS\\_CORE\\_04112\]](#page-98-1) [\[SWS\\_CORE\\_04113\]](#page-98-2) [\[SWS\\_CORE\\_04120\]](#page-99-0) [\[SWS\\_CORE\\_04121\]](#page-99-1) [\[SWS\\_CORE\\_04130\]](#page-100-0) [\[SWS\\_CORE\\_04131\]](#page-100-1) [\[SWS\\_CORE\\_04132\]](#page-100-2)

[\[SWS\\_CORE\\_10001\]](#page-101-1) [\[SWS\\_CORE\\_10002\]](#page-102-0)

[\[SWS\\_CORE\\_08001\]](#page-90-1) [\[SWS\\_CORE\\_08021\]](#page-91-0) [\[SWS\\_CORE\\_08022\]](#page-91-1) [\[SWS\\_CORE\\_08029\]](#page-91-2) [\[SWS\\_CORE\\_08031\]](#page-92-0) [\[SWS\\_CORE\\_08041\]](#page-94-0) [\[SWS\\_CORE\\_08042\]](#page-92-1) [\[SWS\\_CORE\\_08043\]](#page-92-2) [\[SWS\\_CORE\\_08044\]](#page-93-0) [\[SWS\\_CORE\\_08045\]](#page-93-1) [\[SWS\\_CORE\\_08046\]](#page-93-2) [\[SWS\\_CORE\\_08090\]](#page-94-1)

**Requirement Description Satisfied by**

development of reliable systems

to specify system development

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-11-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

12 of 103

<span id="page-11-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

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

13 of 103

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

14 of 103

opment of certain safety-critical software in the automotive industry.

facility without any type safety.

In contrast, Checked Exceptions only occur in specific API calls, and their occurrence is formally specified in the API. A Checked Exception represents an error that is expected and from which the application can reasonably be expected to recover. It

In contrast to released versions of this document prior to R18-10 of the Adaptive Platform, Checked Exception errors are not directly reported via C++ exceptions.

A Checked Error can be viewed as a generalization of Checked Exception; it is an abstract "error" that "contains" both an error code and an exception, and it can be "realized" as either of them. The same holds for Unchecked Error and Unchecked

Within the Adaptive Platform, synchronous Checked Errors are reported via ara::core::Result objects containing an ara::core::ErrorCode. Asynchronous Checked Errors are reported via ara::core::Future objects that ef-

In case a Fatal Error is detected during execution of Adaptive Platform APIs, the fol-

<span id="page-14-2"></span>**[SWS\_CORE\_00001] Handling of Fatal Errors** d The incident shall be logged (if logging is enabled for the respective Functional Cluster of the Adaptive Platform imple-

• raising an Unchecked Exception (which in turn shall lead to the respective process to be terminated by a call to std::terminate(), possibly after execu-

• explicitly terminating the process abnormally (e.g., by calling std::terminate

In case a Non-Fatal Error is detected durign execution of Adaptive Platform APIs, the

<span id="page-14-3"></span>**[SWS\_CORE\_00002] Handling of Non-Fatal Errors** d The error shall be returned

As its name implies, ara::core::ErrorCode is a form of error code; however, it is a class type, loosely modeled on std::error\_code, and thus allows much more sophisticated handling of errors than the simple error codes as used in typical C APIs.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

from the function as an instance of ara::core::Result. c*[\(RS\\_AP\\_00128\)](#page-6-1)*

is an instance of Non-Fatal Error, as defined in section [7.1.1.](#page-12-2)

Therefore, they will henceforth be referenced as Checked Errors.

<span id="page-14-0"></span>**7.1.4 Error handling in the Adaptive Platform**

fectively contain ara::core::Result objects.

mentation), and the operation shall be terminated by either:

lowing error handling shall be performed:

tion of cleanup code), or by

following error handling shall be performed:

or std::abort)

c*[\(RS\\_AP\\_00128\)](#page-6-1)*

<span id="page-14-1"></span>**7.1.4.1 ErrorCode**

15 of 103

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

16 of 103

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

17 of 103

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

18 of 103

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

19 of 103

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

20 of 103

;

message);

<sup>7</sup> // ...

<sup>12</sup> public:

<sup>18</sup> public:

<span id="page-20-4"></span>**[SWS\_CORE\_00010] AUTOSAR error domain range** d All error domains shall have a system-wide unique identifier that is represented as a 64-bit unsigned integer value. Identifiers that have their top bit (i.e. bit #63) set are reserved for AUTOSAR-defined error domains; all user-defined error domains shall have the top bit of their identifier

<span id="page-20-5"></span>**[SWS\_CORE\_00012] The POSIX error domain** d There shall be an error domain ara::core::PosixErrorDomain for errors defined by POSIX.1 in terms of errno values. It shall have the shortname Posix and the identifier 0x8000'0000'0000'0012.

<span id="page-20-6"></span>**[SWS\_CORE\_00013] The Future error domain** d There shall be an error domain ara::core::FutureErrorDomain for all errors originating from the interaction of the classes ara::core::Future and ara::core::Promise. It shall have the

In addition to AUTOSAR-devised data types, which are mentioned in the previous sections, the Adaptive Platform also contains a number of generic data types and helper

**[SWS\_CORE\_00040] Errors originating from C++ standard classes** d For the classes Array, Vector, Map, Variant, String, and StringView specified below in terms of the corresponding classes of the C++ standard, all functions that are specified by [\[4,](#page-4-7) the C++11 standard], [\[6,](#page-4-9) the C++17 standard], or [\[7,](#page-4-10) the draft C++20 standard] to throw any exceptions, are instead specified to generate an Unchecked Error, which shall be handled as described in [\[SWS\\_CORE\\_00001\]](#page-14-2). The exact type of a thrown

These types are already contained in the [\[4,](#page-4-7) C++11 standard]; however, types with almost identical behavior are re-defined within the ara::core namespace. The reason for this is that the memory allocation behavior of the std:: types is often unsuitable for automotive purposes. Thus, the ara::core ones define their own memory allocation

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

shortname Future and the identifier 0x8000'0000'0000'0013. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-20-0"></span>**7.1.8 AUTOSAR error domains**

<span id="page-20-1"></span>**7.2 Advanced data types**

<span id="page-20-2"></span>**7.2.1 Types derived from the C++ standard**

exception is unspecified in these cases. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

Examples for such data types are: Vector, Map, and String.

<span id="page-20-3"></span>**7.2.1.1 Types taken from the C++11 standard**

set to 0. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-20-7"></span>functions.

behavior.

21 of 103

<span id="page-21-0"></span>**7.2.1.2 Types taken from newer C++ standards**

<span id="page-21-1"></span>**7.3 Text encoding**

22 of 103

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

**[SWS\_CORE\_00110]** d The class ara::core::ErrorDomain is defined in Table [8.1.](#page-22-5) c

mapping of such error code values to textual representations.

**Table 8.1: class ara::core::ErrorDomain**

<span id="page-22-3"></span>**[SWS\_CORE\_00121]** d The type alias ara::core::ErrorDomain::IdType is defined in Ta-

**Table 8.2: type alias ara::core::ErrorDomain::IdType**

<span id="page-22-4"></span>**[SWS\_CORE\_00122]** d The type alias ara::core::ErrorDomain::CodeType is defined in

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

An error domain is the controlling entity for ErrorCode's error code values, and defines the

This class is a literal type, and subclasses are strongly advised to be literal types as well.

<span id="page-22-0"></span>**8 API specification**

<span id="page-22-1"></span>**8.1 ErrorDomain data type**

<span id="page-22-2"></span>class for error domain implementations.

*Syntax:* class ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Encapsulation of an error domain.

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-22-5"></span>*Kind:* class *Base class:* None

ble [8.2.](#page-22-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-22-6"></span>*Kind:* type alias

*Derived from:* std::uint64\_t

Table [8.3.](#page-22-7) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-22-7"></span>*Kind:* type alias

*Derived from:* std::int32\_t

23 of 103

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Header file:* #include "ara/core/error\_domain.h"

*Syntax:* using ara::core::ErrorDomain::IdType = std::uint64\_t;

*Description:* Alias type for a unique ErrorDomain identifier type .

*Syntax:* using ara::core::ErrorDomain::CodeType = std::int32\_t;

symbols have public visibility unless otherwise noted.

4

**Table 8.3: type alias ara::core::ErrorDomain::CodeType**

<span id="page-23-0"></span>**[SWS\_CORE\_00123]** d The type alias ara::core::ErrorDomain::SupportDataType is

**Table 8.4: type alias ara::core::ErrorDomain::SupportDataType**

<span id="page-23-1"></span>**[SWS\_CORE\_00131]** d The function ara::core::ErrorDomain::ErrorDomain is defined

**Table 8.5: function ara::core::ErrorDomain::ErrorDomain**

<span id="page-23-2"></span>**[SWS\_CORE\_00132]** d The function ara::core::ErrorDomain::ErrorDomain is defined

**Table 8.6: function ara::core::ErrorDomain::ErrorDomain**

<span id="page-23-3"></span>**[SWS\_CORE\_00135]** d The function ara::core::ErrorDomain::ErrorDomain is defined

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Alias type for a domain-specific error code value .

*Syntax:* using ara::core::ErrorDomain::SupportDataType = std::int32\_t;

<span id="page-23-5"></span>*Symbol:* ara::core::ErrorDomain::ErrorDomain(ErrorDomain const &)

*Syntax:* ErrorDomain (ErrorDomain const &)=delete;

<span id="page-23-6"></span>*Symbol:* ara::core::ErrorDomain::ErrorDomain(ErrorDomain &&)

*Syntax:* ErrorDomain (ErrorDomain &&)=delete;

*Description:* Alias type for vendor-specific supplementary data .

defined in Table [8.4.](#page-23-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move construction shall be disabled. .

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy construction shall be disabled. .

*Header file:* #include "ara/core/error\_domain.h"

<span id="page-23-4"></span>*Kind:* type alias

*Derived from:* std::int32\_t

in Table [8.5.](#page-23-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

in Table [8.6.](#page-23-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

in Table [8.7.](#page-24-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

24 of 103

<span id="page-24-3"></span>*Symbol:* ara::core::ErrorDomain::ErrorDomain(IdType id)

*Description:* Construct a new instance with the given identifier.

*Syntax:* explicit constexpr ErrorDomain (IdType id) noexcept;

Identifiers are expected to be system-wide unique.

**Table 8.7: function ara::core::ErrorDomain::ErrorDomain**

<span id="page-24-2"></span>**[SWS\_CORE\_00136]** d The function ara::core::ErrorDomain::~ErrorDomain is defined

virtual functions, no polymorphic destruction is needed.

**Table 8.8: function ara::core::ErrorDomain::~ErrorDomain**

<span id="page-24-0"></span>**[SWS\_CORE\_00133]** d The function ara::core::ErrorDomain::operator= is defined in

**Table 8.9: function ara::core::ErrorDomain::operator=**

<span id="page-24-1"></span>**[SWS\_CORE\_00134]** d The function ara::core::ErrorDomain::operator= is defined in

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This dtor is non-virtual (and trivial) so that this class can be a literal type. While this class has

*Parameters (in):* id the unique identifier

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

<span id="page-24-4"></span>*Symbol:* ara::core::ErrorDomain::~ErrorDomain()

<span id="page-24-5"></span>*Symbol:* ara::core::ErrorDomain::operator=(ErrorDomain const &)

*Syntax:* ErrorDomain& operator= (ErrorDomain const &)=delete;

*Scope:* class ara::core::ErrorDomain

*Syntax:* ~ErrorDomain ()=default; *Header file:* #include "ara/core/error\_domain.h"

*Kind:* function

*Visibility:* protected

*Exception Safety:* noexcept

in Table [8.8.](#page-24-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Visibility:* protected

*Description:* Destructor.

Table [8.9.](#page-24-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

Table [8.10.](#page-25-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

25 of 103

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Copy assignment shall be disabled. .

<span id="page-25-3"></span>*Symbol:* ara::core::ErrorDomain::operator=(ErrorDomain &&)

*Syntax:* ErrorDomain& operator= (ErrorDomain &&)=delete;

<span id="page-25-4"></span>*Symbol:* ara::core::ErrorDomain::operator==(ErrorDomain const &other)

*Parameters (in):* other the other instance

*Description:* Compare for equality with another ErrorDomain instance.

<span id="page-25-5"></span>*Symbol:* ara::core::ErrorDomain::operator!=(ErrorDomain const &other)

*Parameters (in):* other the other instance

*Description:* Compare for non-equality with another ErrorDomain instance.

**Table 8.10: function ara::core::ErrorDomain::operator=**

<span id="page-25-0"></span>**[SWS\_CORE\_00137]** d The function ara::core::ErrorDomain::operator== is defined in

*Syntax:* constexpr bool operator== (ErrorDomain const &other) const noexcept;

**Table 8.11: function ara::core::ErrorDomain::operator==**

<span id="page-25-1"></span>**[SWS\_CORE\_00138]** d The function ara::core::ErrorDomain::operator!= is defined in

*Syntax:* constexpr bool operator!= (ErrorDomain const &other) const noexcept;

*Return value:* bool true if other is not equal to \*this, false otherwise

**Table 8.12: function ara::core::ErrorDomain::operator!=**

<span id="page-25-2"></span>**[SWS\_CORE\_00151]** d The function ara::core::ErrorDomain::Id is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Two ErrorDomain instances compare equal when their identifiers (returned by Id()) are equal.

*Return value:* bool true if other is equal to \*this, false otherwise

*Kind:* function

Table [8.11.](#page-25-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

Table [8.12.](#page-25-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.13.](#page-26-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

26 of 103

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Scope:* class ara::core::ErrorDomain

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

*Header file:* #include "ara/core/error\_domain.h" *Description:* Move assignment shall be disabled. .

<span id="page-26-3"></span>*Symbol:* ara::core::ErrorDomain::Id()

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the unique domain identifier. the identifier

<span id="page-26-4"></span>*Symbol:* ara::core::ErrorDomain::Name()

*Header file:* #include "ara/core/error\_domain.h" *Description:* Return the name of this error domain.

*Scope:* class ara::core::ErrorDomain

*Syntax:* constexpr IdType Id () const noexcept; *Return value:* IdType the identifier

*Syntax:* virtual char const\* Name () const noexcept=0;

<span id="page-26-5"></span>*Symbol:* ara::core::ErrorDomain::Message(CodeType errorCode)

*Description:* Return a textual representation of the given error code.

**Table 8.13: function ara::core::ErrorDomain::Id**

<span id="page-26-0"></span>**[SWS\_CORE\_00152]** d The function ara::core::ErrorDomain::Name is defined in Table

*Return value:* char const \* the name as a null-terminated string, never nullptr

**Table 8.14: function ara::core::ErrorDomain::Name**

<span id="page-26-1"></span>**[SWS\_CORE\_00153]** d The function ara::core::ErrorDomain::Message is defined in

*Syntax:* virtual char const\* Message (CodeType errorCode) const noexcept=0;

*Return value:* char const \* the text as a null-terminated string, never nullptr

**Table 8.15: function ara::core::ErrorDomain::Message**

<span id="page-26-2"></span>**[SWS\_CORE\_00154]** d The function ara::core::ErrorDomain::ThrowAsException is de-

— AUTOSAR CONFIDENTIAL —

The return value is undefined if the errorCode did not originate from this error domain. The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):* errorCode the domain-specific error code

the name as a null-terminated string, never nullptr

The returned pointer remains owned by class ErrorDomain and shall not be freed by clients.

*Kind:* function

*Exception Safety:* noexcept

[8.14.](#page-26-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

Table [8.15.](#page-26-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h"

fined in Table [8.16.](#page-27-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

27 of 103

This function will determine the appropriate exception type for the given ErrorCode and throw it.

An ErrorCode contains a raw error code value and an error domain. The raw error code value is

constexpr ErrorCode (EnumT e, ErrorDomain::SupportDataType data=0,

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-27-3"></span>*Symbol:* ara::core::ErrorDomain::ThrowAsException(ErrorCode const &errorCode)

noexcept(false)=0; *Parameters (in):* errorCode the ErrorCode

*Syntax:* virtual void ThrowAsException (ErrorCode const &errorCode) const

The thrown exception will contain the given ErrorCode.

**Table 8.16: function ara::core::ErrorDomain::ThrowAsException**

This section describes the ara::core::ErrorCode type that describes a domain-

**[SWS\_CORE\_00501]** d The class ara::core::ErrorCode is defined in Table [8.17.](#page-27-4) c

**Table 8.17: class ara::core::ErrorCode**

<span id="page-27-2"></span>**[SWS\_CORE\_00511]** d The function ara::core::ErrorCode::ErrorCode is defined in Ta-

<span id="page-27-5"></span>*Symbol:* ara::core::ErrorCode::ErrorCode(EnumT e, ErrorDomain::SupportDataType data=0, char const

char const \*userMessage=nullptr) noexcept; *Template param:* EnumT an enum type that contains error code values

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* e a domain-specific error code value

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-27-0"></span>**8.2 ErrorCode data type**

*Syntax:* class ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Encapsulation of an error code.

specific to this error domain.

\*userMessage=nullptr)

<span id="page-27-1"></span>specific error.

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-27-4"></span>*Kind:* class *Base class:* None

ble [8.18.](#page-27-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

28 of 103

*Scope:* class ara::core::ErrorCode *Syntax:* template <typename EnumT>

*Scope:* class ara::core::ErrorDomain

*Header file:* #include "ara/core/error\_domain.h" *Description:* Throw the given error as exception.

4

**Table 8.18: function ara::core::ErrorCode::ErrorCode**

<span id="page-28-0"></span>**[SWS\_CORE\_00512]** d The function ara::core::ErrorCode::ErrorCode is defined in Ta-

<span id="page-28-2"></span>*Symbol:* ara::core::ErrorCode::ErrorCode(EnumT e, char const \*userMessage, ErrorDomain::Support

Domain::SupportDataType data=0) noexcept; *Template param:* EnumT an enum type that contains error code values

constexpr ErrorCode (EnumT e, char const \*userMessage, Error

userMessage a user-defined custom static message text

The lifetime of the text pointed to by userMessage must exceed that of all uses of Error

**Table 8.19: function ara::core::ErrorCode::ErrorCode**

<span id="page-28-1"></span>**[SWS\_CORE\_00513]** d The function ara::core::ErrorCode::ErrorCode is defined in Ta-

<span id="page-28-3"></span>*Symbol:* ara::core::ErrorCode::ErrorCode(ErrorDomain::CodeType value, ErrorDomain const &domain,

*Syntax:* constexpr ErrorCode (ErrorDomain::CodeType value, ErrorDomain const

5

— AUTOSAR CONFIDENTIAL —

ErrorDomain::SupportDataType data=0, char const \*userMessage=nullptr)

&domain, ErrorDomain::SupportDataType data=0, char const \*user

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This constructor does not participate in overload resolution unless EnumT is an enum type.

(null-terminated)

data optional vendor-specific supplementary error context data

e a domain-specific error code value

*Exception Safety:* noexcept

ble [8.19.](#page-28-2) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

ble [8.20.](#page-28-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

29 of 103

*Scope:* class ara::core::ErrorCode

*Parameters (in):*

*Scope:* class ara::core::ErrorCode *Syntax:* template <typename EnumT>

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

Code::UserMessage() on this instance.

Message=nullptr) noexcept;

*Header file:* #include "ara/core/error\_code.h"

*Description:* Construct a new ErrorCode instance with parameters.

DataType data=0)

Code::UserMessage() on this instance.

data optional vendor-specific supplementary error context data userMessage an optional user-defined custom static message text (null-terminated)

This constructor does not participate in overload resolution unless EnumT is an enum type. The lifetime of the text pointed to by userMessage must exceed that of all uses of Error

4

**Table 8.20: function ara::core::ErrorCode::ErrorCode**

<span id="page-29-0"></span>**[SWS\_CORE\_00514]** d The function ara::core::ErrorCode::Value is defined in Table

**Table 8.21: function ara::core::ErrorCode::Value**

<span id="page-29-1"></span>**[SWS\_CORE\_00515]** d The function ara::core::ErrorCode::Domain is defined in Table

**Table 8.22: function ara::core::ErrorCode::Domain**

<span id="page-29-2"></span>**[SWS\_CORE\_00516]** d The function ara::core::ErrorCode::SupportData is defined in

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Parameters (in):*

*Exception Safety:* noexcept

[8.21.](#page-29-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.22.](#page-29-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

Table [8.23.](#page-30-2) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

30 of 103

*Header file:* #include "ara/core/error\_code.h"

<span id="page-29-3"></span>*Symbol:* ara::core::ErrorCode::Value()

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the raw error code value.

<span id="page-29-4"></span>*Symbol:* ara::core::ErrorCode::Domain()

*Header file:* #include "ara/core/error\_code.h"

*Scope:* class ara::core::ErrorCode

*Description:* Construct a new ErrorCode instance with parameters.

Code::UserMessage() on this instance.

*Syntax:* constexpr ErrorDomain::CodeType Value () const noexcept;

*Syntax:* constexpr ErrorDomain const& Domain () const noexcept;

*Return value:* ErrorDomain const & the ErrorDomain

*Description:* Return the domain with which this ErrorCode is associated.

the ErrorDomain

*Return value:* ErrorDomain::CodeType the raw error code value

the raw error code value

value a domain-specific error code value domain the ErrorDomain associated with value

data optional vendor-specific supplementary error context data

(null-terminated)

userMessage a user-defined custom static message text

The lifetime of the text pointed to by userMessage must exceed that of all uses of Error

<span id="page-30-2"></span>*Symbol:* ara::core::ErrorCode::SupportData()

*Syntax:* constexpr ErrorDomain::SupportDataType SupportData () const noexcept;

The meaning of the returned value is implementation-defined.

**Table 8.23: function ara::core::ErrorCode::SupportData**

<span id="page-30-0"></span>**[SWS\_CORE\_00517]** d The function ara::core::ErrorCode::UserMessage is defined in

*Return value:* StringView the user-specified message text, or an empty string

the user-specified message text, or an empty string if none was given **Table 8.24: function ara::core::ErrorCode::UserMessage**

<span id="page-30-1"></span>**[SWS\_CORE\_00518]** d The function ara::core::ErrorCode::Message is defined in Ta-

**Table 8.25: function ara::core::ErrorCode::Message**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

if none was given

*Return value:* ErrorDomain::SupportDataType the supplementary error context data

the supplementary error context data

*Syntax:* constexpr StringView UserMessage () const noexcept;

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h"

<span id="page-30-3"></span>*Symbol:* ara::core::ErrorCode::UserMessage()

*Scope:* class ara::core::ErrorCode

*Header file:* #include "ara/core/error\_code.h" *Description:* Return the user-specified message text.

<span id="page-30-4"></span>*Symbol:* ara::core::ErrorCode::Message()

*Header file:* #include "ara/core/error\_code.h"

*Syntax:* StringView Message () const noexcept;

*Description:* Return a textual representation of this ErrorCode. the error message text

*Return value:* StringView the error message text

*Scope:* class ara::core::ErrorCode

*Description:* Return the supplementary error context data.

*Kind:* function

*Exception Safety:* noexcept

Table [8.24.](#page-30-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

ble [8.25.](#page-30-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

31 of 103

This section describes the ara::core::Exception type that constitutes the base

**[SWS\_CORE\_00601]** d The class ara::core::Exception is defined in Table [8.26.](#page-31-5) c

**Table 8.26: class ara::core::Exception**

<span id="page-31-2"></span>**[SWS\_CORE\_00611]** d The function ara::core::Exception::Exception is defined in Ta-

**Table 8.27: function ara::core::Exception::Exception**

<span id="page-31-3"></span>**[SWS\_CORE\_00612]** d The function ara::core::Exception::what is defined in Table

**Table 8.28: function ara::core::Exception::what**

<span id="page-31-4"></span>**[SWS\_CORE\_00613]** d The function ara::core::Exception::Error is defined in Table

— AUTOSAR CONFIDENTIAL —

This function overrides the virtual function std::exception::what. All guarantees about the lifetime of the returned pointer that are given for std::exception::what are preserved.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-31-1"></span>type for all exception types defined by the Adaptive Platform.

*Syntax:* class Exception : public exception

*Description:* Base type for all AUTOSAR exception types.

<span id="page-31-6"></span>*Symbol:* ara::core::Exception::Exception(ErrorCode err)

*Syntax:* explicit Exception (ErrorCode err) noexcept; *Parameters (in):* err the ErrorCode

*Description:* Construct a new Exception object with a specific ErrorCode.

*Syntax:* char const\* what () const noexcept override; *Return value:* char const \* a null-terminated string

a null-terminated string

*Header file:* #include "ara/core/exception.h"

<span id="page-31-0"></span>**8.3 Exception data type**

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-31-5"></span>*Kind:* class *Base class:* exception

ble [8.27.](#page-31-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.28.](#page-31-7) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.29.](#page-32-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

32 of 103

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

<span id="page-31-7"></span>*Symbol:* ara::core::Exception::what()

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h" *Description:* Return the explanatory string.

<span id="page-32-4"></span>*Symbol:* ara::core::Exception::Error()

*Scope:* class ara::core::Exception

*Header file:* #include "ara/core/exception.h"

*Syntax:* ErrorCode const& Error () const noexcept;

*Description:* Return the embedded ErrorCode that was given to the constructor. reference to the embedded ErrorCode

*Syntax:* template <typename T, typename E = ErrorCode>

*Description:* This class is a type that contains either a value or an error.

class Result *Template param:* T typename

*Syntax:* using ara::core::Result< T, E >::value\_type = T;

*Header file:* #include "ara/core/result.h"

*Return value:* ErrorCode const & reference to the embedded ErrorCode

**Table 8.29: function ara::core::Exception::Error**

This section describes the ara::core::Result<T, E> type that contains a value

**[SWS\_CORE\_00701]** d The class ara::core::Result is defined in Table [8.30.](#page-32-5) c

**Table 8.30: class ara::core::Result**

<span id="page-32-2"></span>**[SWS\_CORE\_00711]** d The type alias ara::core::Result::value\_type is defined in Table

**Table 8.31: type alias ara::core::Result::value\_type**

<span id="page-32-3"></span>**[SWS\_CORE\_00712]** d The type alias ara::core::Result::error\_type is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

E = ErrorCode typename

*Kind:* function

*Exception Safety:* noexcept

<span id="page-32-0"></span>**8.4 Result data type**

<span id="page-32-1"></span>of type T or an error of type E.

<span id="page-32-5"></span>*Kind:* class *Base class:* None

[8.31.](#page-32-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Derived from:* T

[8.32.](#page-33-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

33 of 103

<span id="page-32-6"></span>*Kind:* type alias

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type T of values .

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-33-4"></span>*Kind:* type alias

*Derived from:* E

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

34 of 103

*Kind:* function

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Kind:* function

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-33-6"></span>*Symbol:* ara::core::Result::Result(T &&t)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-33-7"></span>*Symbol:* ara::core::Result::Result(E const &e)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Type alias for the type E of errors .

<span id="page-33-5"></span>*Symbol:* ara::core::Result::Result(T const &t)

*Syntax:* ara::core::Result< T, E >::Result (T const &t);

*Description:* Construct a new Result from the specified value (given as lvalue).

*Syntax:* ara::core::Result< T, E >::Result (T &&t);

*Parameters (in):* t the value to put into the Result

*Syntax:* explicit ara::core::Result< T, E >::Result (E const &e); *Parameters (in):* e the error to put into the Result

<span id="page-33-3"></span>*Description:* Construct a new Result from the specified error (given as lvalue).

*Description:* Construct a new Result from the specified value (given as rvalue).

*Parameters (in):* t the value to put into the Result

*Syntax:* using ara::core::Result< T, E >::error\_type = E;

**Table 8.32: type alias ara::core::Result::error\_type**

<span id="page-33-0"></span>**[SWS\_CORE\_00721]** d The function ara::core::Result::Result is defined in Table [8.33.](#page-33-5)

**Table 8.33: function ara::core::Result::Result**

<span id="page-33-1"></span>**[SWS\_CORE\_00722]** d The function ara::core::Result::Result is defined in Table [8.34.](#page-33-6)

**Table 8.34: function ara::core::Result::Result**

<span id="page-33-2"></span>**[SWS\_CORE\_00723]** d The function ara::core::Result::Result is defined in Table [8.35.](#page-33-7)

**Table 8.35: function ara::core::Result::Result**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**[SWS\_CORE\_00724]** d The function ara::core::Result::Result is defined in Table [8.36.](#page-34-3)

**Table 8.36: function ara::core::Result::Result**

<span id="page-34-0"></span>**[SWS\_CORE\_00725]** d The function ara::core::Result::Result is defined in Table [8.37.](#page-34-4)

**Table 8.37: function ara::core::Result::Result**

<span id="page-34-1"></span>**[SWS\_CORE\_00726]** d The function ara::core::Result::Result is defined in Table [8.38.](#page-34-5)

**Table 8.38: function ara::core::Result::Result**

<span id="page-34-2"></span>**[SWS\_CORE\_00731]** d The function ara::core::Result::FromValue is defined in Table

*Syntax:* static Result ara::core::Result< T, E >::FromValue (T const &t); 5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* explicit ara::core::Result< T, E >::Result (E &&e); *Parameters (in):* e the error to put into the Result

*Description:* Construct a new Result from the specified error (given as rvalue).

*Syntax:* ara::core::Result< T, E >::Result (Result const &other);

*Parameters (in):* other the other instance

*Syntax:* ara::core::Result< T, E >::Result (Result &&other);

*Parameters (in):* other the other instance

*Description:* Move-construct a new Result from another instance.

*Description:* Copy-construct a new Result from another instance.

<span id="page-34-5"></span>*Symbol:* ara::core::Result::Result(Result &&other)

<span id="page-34-6"></span>*Symbol:* ara::core::Result::FromValue(T const &t)

<span id="page-34-4"></span>*Symbol:* ara::core::Result::Result(Result const &other)

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

[8.39.](#page-34-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

35 of 103

*Kind:* function

*Scope:* class ara::core::Result

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

<span id="page-34-3"></span>*Symbol:* ara::core::Result::Result(E &&e)

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

4

**Table 8.39: function ara::core::Result::FromValue**

<span id="page-35-0"></span>**[SWS\_CORE\_00732]** d The function ara::core::Result::FromValue is defined in Table

**Table 8.40: function ara::core::Result::FromValue**

<span id="page-35-1"></span>**[SWS\_CORE\_00733]** d The function ara::core::Result::FromValue is defined in Table

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Build a new Result from a value that is constructed in-place from the given arguments.

type of the expanded parameter pack is not a specialization of Result **Table 8.41: function ara::core::Result::FromValue**

<span id="page-35-2"></span>**[SWS\_CORE\_00734]** d The function ara::core::Result::FromError is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* Result a Result that contains a value

static Result ara::core::Result< T, E >::FromValue (Args &&...args);

This function shall not participate in overload resolution unless: std::is\_constructible<T, Args&&...>::value is true, and the first type of the expanded parameter pack is not T, andthe first

*Syntax:* static Result ara::core::Result< T, E >::FromValue (T &&t); *Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Parameters (in):* t the value to put into the Result *Return value:* Result a Result that contains the value t

*Description:* Build a new Result from the specified value (given as lvalue).

*Description:* Build a new Result from the specified value (given as rvalue).

<span id="page-35-4"></span>*Symbol:* ara::core::Result::FromValue(Args &&...args)

*Syntax:* template <typename... Args>

*Header file:* #include "ara/core/result.h"

<span id="page-35-3"></span>*Symbol:* ara::core::Result::FromValue(T &&t)

[8.40.](#page-35-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.41.](#page-35-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.42.](#page-36-2) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

36 of 103

*Kind:* function

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-36-2"></span>*Symbol:* ara::core::Result::FromError(E const &e)

*Syntax:* static Result ara::core::Result< T, E >::FromError (E const &e);

**Table 8.42: function ara::core::Result::FromError**

<span id="page-36-0"></span>**[SWS\_CORE\_00735]** d The function ara::core::Result::FromError is defined in Table

**Table 8.43: function ara::core::Result::FromError**

<span id="page-36-1"></span>**[SWS\_CORE\_00736]** d The function ara::core::Result::FromError is defined in Table

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Build a new Result from an error that is constructed in-place from the given arguments.

*Return value:* Result a Result that contains an error

static Result ara::core::Result< T, E >::FromError (Args &&...args);

This function shall not participate in overload resolution unless: std::is\_constructible<E, Args&&...>::value is true, and the first type of the expanded parameter pack is not E, andthe

Document ID 903: AUTOSAR\_SWS\_CoreTypes

first type of the expanded parameter pack is not a specialization of Result

**Table 8.44: function ara::core::Result::FromError**

**[SWS\_CORE\_00741]** d The function ara::core::Result::operator= is defined in Table

— AUTOSAR CONFIDENTIAL —

*Syntax:* static Result ara::core::Result< T, E >::FromError (E &&e); *Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Parameters (in):* e the error to put into the Result *Return value:* Result a Result that contains the error e

*Description:* Build a new Result from the specified error (given as lvalue).

*Description:* Build a new Result from the specified error (given as rvalue).

<span id="page-36-4"></span>*Symbol:* ara::core::Result::FromError(Args &&...args)

*Syntax:* template <typename... Args>

*Kind:* function

[8.43.](#page-36-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.44.](#page-36-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.45.](#page-37-3) c*()*

37 of 103

*Kind:* function

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-36-3"></span>*Symbol:* ara::core::Result::FromError(E &&e)

<span id="page-37-3"></span>*Symbol:* ara::core::Result::operator=(Result const &other)

*Description:* Copy-assign another Result to this instance.

<span id="page-37-4"></span>*Symbol:* ara::core::Result::operator=(Result &&other)

*Description:* Move-assign another Result to this instance.

<span id="page-37-5"></span>*Symbol:* ara::core::Result::EmplaceValue(Args &&...args)

*Syntax:* template <typename... Args>

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

*Syntax:* Result& ara::core::Result< T, E >::operator= (Result const &other);

**Table 8.45: function ara::core::Result::operator=**

<span id="page-37-0"></span>**[SWS\_CORE\_00742]** d The function ara::core::Result::operator= is defined in Table

**Table 8.46: function ara::core::Result::operator=**

<span id="page-37-1"></span>**[SWS\_CORE\_00743]** d The function ara::core::Result::EmplaceValue is defined in Ta-

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the value

*Description:* Put a new value into this instance, constructed in-place from the given arguments.

**Table 8.47: function ara::core::Result::EmplaceValue**

<span id="page-37-2"></span>**[SWS\_CORE\_00744]** d The function ara::core::Result::EmplaceError is defined in Ta-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

void ara::core::Result< T, E >::EmplaceValue (Args &&...args);

*Syntax:* Result& ara::core::Result< T, E >::operator= (Result &&other);

*Return value:* Result & \*this, containing the contents of other

*Return value:* Result & \*this, containing the contents of other

*Kind:* function

[8.46.](#page-37-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

ble [8.47.](#page-37-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Return value:* None

ble [8.48.](#page-38-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

38 of 103

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

void ara::core::Result< T, E >::EmplaceError (Args &&...args);

*Template param:* Args... the types of arguments given to this function *Parameters (in):* args the arguments used for constructing the error

*Description:* Put a new error into this instance, constructed in-place from the given arguments.

*Syntax:* void ara::core::Result< T, E >::Swap (Result &other) noexcept( std::is\_nothrow\_move\_constructible< T >::value &&std::is\_nothrow\_move\_assignable< T >::value);

*Parameters (inout):* other the other instance

*Description:* Exchange the contents of this instance with those of other.

**Table 8.48: function ara::core::Result::EmplaceError**

<span id="page-38-0"></span>**[SWS\_CORE\_00745]** d The function ara::core::Result::Swap is defined in Table [8.49.](#page-38-4)

**Table 8.49: function ara::core::Result::Swap**

<span id="page-38-1"></span>**[SWS\_CORE\_00751]** d The function ara::core::Result::HasValue is defined in Table

**Table 8.50: function ara::core::Result::HasValue**

<span id="page-38-2"></span>**[SWS\_CORE\_00752]** d The function ara::core::Result::operator bool is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* bool ara::core::Result< T, E >::HasValue () const noexcept; *Return value:* bool true if \*this contains a value, false otherwise

true if \*this contains a value, false otherwise

<span id="page-38-3"></span>*Symbol:* ara::core::Result::EmplaceError(Args &&...args)

*Syntax:* template <typename... Args>

<span id="page-38-4"></span>*Symbol:* ara::core::Result::Swap(Result &other)

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

[8.50.](#page-38-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.51.](#page-39-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

39 of 103

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-38-5"></span>*Symbol:* ara::core::Result::HasValue()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Description:* Check whether \*this contains a value.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-39-3"></span>*Symbol:* ara::core::Result::operator bool()

*Syntax:* explicit ara::core::Result< T, E >::operator bool () const noexcept;

**Table 8.51: function ara::core::Result::operator bool**

<span id="page-39-0"></span>**[SWS\_CORE\_00753]** d The function ara::core::Result::operator\* is defined in Table

This function's behavior is undefined if \*this does not contain a value.

**Table 8.52: function ara::core::Result::operator\***

<span id="page-39-1"></span>**[SWS\_CORE\_00754]** d The function ara::core::Result::operator-> is defined in Table

This function's behavior is undefined if \*this does not contain a value.

**Table 8.53: function ara::core::Result::operator->**

<span id="page-39-2"></span>**[SWS\_CORE\_00755]** d The function ara::core::Result::Value is defined in Table [8.54.](#page-40-3)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

true if \*this contains a value, false otherwise

*Syntax:* T const& ara::core::Result< T, E >::operator\* () const ; *Return value:* T const & a reference to the contained value

*Syntax:* T const\* ara::core::Result< T, E >::operator-> () const ; *Return value:* T const \* a pointer to the contained value

a pointer to the contained value

a reference to the contained value

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

<span id="page-39-4"></span>*Symbol:* ara::core::Result::operator\*()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-39-5"></span>*Symbol:* ara::core::Result::operator->()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

*Description:* Check whether \*this contains a value.

*Kind:* function

*Exception Safety:* noexcept

[8.52.](#page-39-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.53.](#page-39-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

40 of 103

*Kind:* function

*Kind:* function

<span id="page-40-3"></span>*Symbol:* ara::core::Result::Value()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-40-4"></span>*Symbol:* ara::core::Result::Value()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained value.

<span id="page-40-5"></span>*Symbol:* ara::core::Result::Error()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Kind:* function

*Kind:* function

*Syntax:* T const& ara::core::Result< T, E >::Value () const &;

a const reference to the contained value

*Syntax:* T&& ara::core::Result< T, E >::Value ()&&;

*Return value:* T const & a const reference to the contained value

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain a value.

The behavior of this function is undefined if \*this does not contain an error.

**Table 8.56: function ara::core::Result::Error**

<span id="page-40-2"></span>**[SWS\_CORE\_00758]** d The function ara::core::Result::Error is defined in Table [8.57.](#page-41-3) c

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Table 8.55: function ara::core::Result::Value**

<span id="page-40-1"></span>**[SWS\_CORE\_00757]** d The function ara::core::Result::Error is defined in Table [8.56.](#page-40-5) c

**Table 8.54: function ara::core::Result::Value**

<span id="page-40-0"></span>**[SWS\_CORE\_00756]** d The function ara::core::Result::Value is defined in Table [8.55.](#page-40-4)

*Return value:* T && an rvalue reference to the contained value

an rvalue reference to the contained value

*Syntax:* E const& ara::core::Result< T, E >::Error () const &;

a const reference to the contained error

*Return value:* E const & a const reference to the contained error

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

41 of 103

<span id="page-41-3"></span>*Symbol:* ara::core::Result::Error()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h" *Description:* Access the contained error.

*Syntax:* E&& ara::core::Result< T, E >::Error ()&&;

<span id="page-41-4"></span>*Symbol:* ara::core::Result::ValueOr(U &&defaultValue)

*Return value:* T the value

*Description:* Return the contained value or the given default value.

static\_cast'd to T.

<span id="page-41-5"></span>*Symbol:* ara::core::Result::ValueOr(U &&defaultValue)

*Return value:* T the value

*Description:* Return the contained value or the given default value.

static\_cast'd to T.

*Return value:* E && an rvalue reference to the contained error

an rvalue reference to the contained error

*Template param:* U the type of defaultValue

*Template param:* U the type of defaultValue

The behavior of this function is undefined if \*this does not contain an error.

T ara::core::Result< T, E >::ValueOr (U &&defaultValue) const &;

If \*this contains a value, it is returned. Otherwise, the specified default value is returned,

**Table 8.57: function ara::core::Result::Error**

<span id="page-41-0"></span>**[SWS\_CORE\_00761]** d The function ara::core::Result::ValueOr is defined in Table

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

**Table 8.58: function ara::core::Result::ValueOr**

<span id="page-41-1"></span>**[SWS\_CORE\_00762]** d The function ara::core::Result::ValueOr is defined in Table

*Parameters (in):* defaultValue the value to use if \*this does not contain a value

**Table 8.59: function ara::core::Result::ValueOr**

<span id="page-41-2"></span>**[SWS\_CORE\_00763]** d The function ara::core::Result::ErrorOr is defined in Table [8.60.](#page-42-2)

— AUTOSAR CONFIDENTIAL —

T ara::core::Result< T, E >::ValueOr (U &&defaultValue)&&;

If \*this contains a value, it is returned. Otherwise, the specified default value is returned,

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

[8.58.](#page-41-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.59.](#page-41-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

42 of 103

*Kind:* function

*Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

*Kind:* function

*Scope:* class ara::core::Result *Syntax:* template <typename U>

*Header file:* #include "ara/core/result.h"

E ara::core::Result< T, E >::ErrorOr (G &&defaultError) const ;

If \*this contains an error, it is returned. Otherwise, the specified default error is returned,

bool ara::core::Result< T, E >::CheckError (G &&error) const ;

This call compares the argument error, static\_cast'd to E, with the return value from Error().

error

Document ID 903: AUTOSAR\_SWS\_CoreTypes

given error, false otherwise

<span id="page-42-2"></span>*Symbol:* ara::core::Result::ErrorOr(G &&defaultError)

*Return value:* E the error

*Description:* Return the contained error or the given default error.

static\_cast'd to E.

<span id="page-42-3"></span>*Symbol:* ara::core::Result::CheckError(G &&error)

*Template param:* G the type of defaultError

*Parameters (in):* defaultError the error to use if \*this does not contain an error

**Table 8.60: function ara::core::Result::ErrorOr**

<span id="page-42-0"></span>**[SWS\_CORE\_00765]** d The function ara::core::Result::CheckError is defined in Table

*Return value:* bool true if \*this contains an error that is equivalent to the

**Table 8.61: function ara::core::Result::CheckError**

<span id="page-42-1"></span>**[SWS\_CORE\_00766]** d The function ara::core::Result::ValueOrThrow is defined in Ta-

*Exceptions:* <TYPE> the exception type associated with the contained

5

— AUTOSAR CONFIDENTIAL —

*Template param:* G the type of the error argument error

*Syntax:* T const& ara::core::Result< T, E >::ValueOrThrow () const

*Parameters (in):* error the error to check

*Description:* Return whether this instance contains the given error.

noexcept(false); *Return value:* T const & the value

*Kind:* function

[8.61.](#page-42-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

ble [8.62.](#page-42-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

43 of 103

*Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

<span id="page-42-4"></span>*Symbol:* ara::core::Result::ValueOrThrow()

*Scope:* class ara::core::Result

*Header file:* #include "ara/core/result.h"

*Scope:* class ara::core::Result *Syntax:* template <typename G>

*Header file:* #include "ara/core/result.h"

4

**Table 8.62: function ara::core::Result::ValueOrThrow**

<span id="page-43-0"></span>**[SWS\_CORE\_00767]** d The function ara::core::Result::Resolve is defined in Table

T ara::core::Result< T, E >::Resolve (F &&f) const ;

value which is to be compatible to type T is returned from this function. The Callable is expected to be compatible to this interface: T f(E const&);

**Table 8.63: function ara::core::Result::Resolve**

<span id="page-43-1"></span>**[SWS\_CORE\_00768]** d The function ara::core::Result::Bind is defined in Table [8.64.](#page-43-3) c

*Return value:* auto a new Result instance of the possibly transformed

*Description:* Apply the given Callable to the value of this instance, and return a new Result with the result of

5

— AUTOSAR CONFIDENTIAL —

directly, where XXX can be any type that is suitable for use by class Result.

This function does not participate in overload resolution when the compiler toolchain does not

If \*this contains a value, it is returned. Otherwise, the specified callable is invoked and its return

auto ara::core::Result< T, E >::Bind (F &&f) const -> SEE\_BELOW;

type

The Callable is expected to be compatible to one of these two interfaces: Result<XXX, E> f(T const&);XXX f(T const&); meaning that the Callable either returns a Result<XXX> or a XXX

5

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Return the contained value or throw an exception.

<span id="page-43-2"></span>*Symbol:* ara::core::Result::Resolve(F &&f)

*Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

<span id="page-43-3"></span>*Symbol:* ara::core::Result::Bind(F &&f)

*Scope:* class ara::core::Result *Syntax:* template <typename F>

*Header file:* #include "ara/core/result.h"

the call.

[8.63.](#page-43-2) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

44 of 103

*Kind:* function

*Kind:* function

support C++ exceptions.

*Template param:* F the type of the Callable f

*Description:* Return the contained value or return the result of a function call.

*Template param:* F the type of the Callable f

*Parameters (in):* f the Callable

*Parameters (in):* f the Callable *Return value:* T the value

4

**Table 8.64: function ara::core::Result::Bind**

<span id="page-44-3"></span>**[SWS\_CORE\_00796]** d The function ara::core::swap is defined in Table [8.65.](#page-44-4) c

void swap (Result< T, E > &lhs, Result< T, E > &rhs)

rhs another instance

**Table 8.65: function ara::core::swap**

This section describes the ara::core::PosixErrorDomain type that derives from ara::core::ErrorDomain and contains the errno-based errors that can occur in

<span id="page-44-2"></span>**[SWS\_CORE\_00200]** d The enum ara::core::PosixErrc is defined in Table [8.66.](#page-44-5) c

5

— AUTOSAR CONFIDENTIAL —

address\_in\_use= 98 address in use (EADDRINUSE)

address\_family\_not\_supported= 97 address family not supported (EAFNOSUPPORT)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

address\_not\_available= 99 address not available (EADDRNOTAVAIL)

noexcept(noexcept(lhs.Swap(rhs)));

return a Result type.

<span id="page-44-4"></span>*Symbol:* ara::core::swap(Result< T, E > &lhs, Result< T, E > &rhs)

*Parameters (in):* lhs one instance

a POSIX system. It is a reformulation of std::generic\_category.

*Syntax:* template <typename T, typename E>

*Description:* Swap the contents of the two given arguments.

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-44-0"></span>**8.5 Posix Error Domain**

<span id="page-44-1"></span>**8.5.1 POSIX error codes**

<span id="page-44-5"></span>*Kind:* enum

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Values:*

45 of 103

*Scope:* namespace ara::core

*Header file:* #include "ara/core/result.h"

4 The return type of this function is decltype(f(Value())) for a template argument F that returns a Result type, and it is Result<decltype(f(Value())), E> for a template argument F that does not

If this instance does not contain a value, a new Result<XXX, E> is still created and returned,

with the original error contents of this instance being copied into the new instance.

inappropriate io control operation (ENOTTY)

Document ID 903: AUTOSAR\_SWS\_CoreTypes

4

bad\_address= 14 bad address (EFAULT) bad\_file\_descriptor= 9 bad file descriptor (EBADF) bad\_message= 74 bad message (EBADMSG) broken\_pipe= 32 broken pipe (EPIPE)

cross\_device\_link= 18 cross-device link (EXDEV)

file\_exists= 17 file exists (EEXIST) file\_too\_large= 27 file too large (EFBIG)

identifier\_removed= 43 identifier removed (EIDRM) illegal\_byte\_sequence= 84 illegal byte sequence (EILSEQ)

interrupted= 4 interrupted (EINTR) invalid\_argument= 22 invalid argument (EINVAL) invalid\_seek= 29 invalid seek (ESPIPE) io\_error= 5 I/O error (EIO)

is\_a\_directory= 21 is a directory (EISDIR) message\_size= 90 message size (EMSGSIZE) network\_down= 100 network down (ENETDOWN) network\_reset= 102 network reset (ENETRESET)

network\_unreachable= 101 network unreachable (ENETUNREACH)

no\_protocol\_option= 92 no protocol option (ENOPROTOOPT)

no\_buffer\_space= 105 no buffer space (ENOBUFS) no\_child\_process= 10 no child process (ECHILD)

no\_lock\_available= 37 no lock available (ENOLCK) no\_message\_available= 61 no message available (ENODATA)

no\_message= 42 no message (ENOMSG)

5

— AUTOSAR CONFIDENTIAL —

no\_link= 67 no link (ENOLINK)

inappropriate\_io\_control\_operation=

25

46 of 103

device\_or\_resource\_busy= 16 device or resource busy (EBUSY) directory\_not\_empty= 39 directory not empty (ENOTEMPTY) executable\_format\_error= 8 executable format error (ENOEXEC)

filename\_too\_long= 36 filename too long (ENAMETOOLONG) function\_not\_supported= 38 function not supported (ENOSYS) host\_unreachable= 113 host unreachable (EHOSTUNREACH)

already\_connected= 106 already conntected (EISCONN) argument\_list\_too\_long= 7 argument list too long (E2BIG) argument\_out\_of\_domain= 33 argument out of domain (EDOM)

connection\_aborted= 103 connection aborted (ECONNABORTED) connection\_already\_in\_progress= 114 connection already in progress (EALREADY) connection\_refused= 111 connection refused (ECONNREFUSED) connection\_reset= 104 connection reset (ECONNRESET)

destination\_address\_required= 89 destination address required (EDESTADDRREQ)

4

no\_space\_on\_device= 28 no space on device (ENOSPC) no\_stream\_resources= 63 no stream resources (ENOSR) no\_such\_device\_or\_address= 6 no such device or address (ENXIO)

no\_such\_device= 19 no such device (ENODEV)

no\_such\_process= 3 no such process (ESRCH) not\_a\_directory= 20 not a directory (ENOTDIR) not\_a\_socket= 88 not a socket (ENOTSOCK) not\_a\_stream= 60 not a stream (ENOSTR) not\_connected= 107 not connected (ENOTCONN) not\_enough\_memory= 12 not enough memory (ENOMEM) not\_supported= 202 not supported (ENOTSUP)

no\_such\_file\_or\_directory= 2 no such file or directory (ENOENT)

operation\_canceled= 125 operation canceled (ECANCELED) operation\_in\_progress= 115 operation in progress (EINPROGRESS) operation\_not\_permitted= 1 operation not permitted (EPERM)

owner\_dead= 130 owner dead (EOWNERDEAD) permission\_denied= 13 permission denied (EACCES) protocol\_error= 71 protocol error (EPROTO)

read\_only\_file\_system= 30 read-only file system (EROFS)

result\_out\_of\_range= 34 result out of range (ERANGE)

too\_many\_files\_open= 24 too many files open (EMFILE) too\_many\_links= 31 too many links (EMLINK)

**Table 8.66: enum ara::core::PosixErrc**

<span id="page-46-1"></span>**[SWS\_CORE\_00211]** d The class ara::core::PosixException is defined in Table [8.67.](#page-47-4) c

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Header file:* #include "ara/core/posix\_error\_domain.h"

<span id="page-46-0"></span>**8.5.2 PosixException type**

*[\(RS\\_AP\\_00130\)](#page-6-2)*

47 of 103

*Description:* An enumeration that defines all errors from POSIX.1.

stream\_timeout= 62 stream timeout (ETIME) text\_file\_busy= 26 text file busy (ETXTBSY) timed\_out= 110 timed out (ETIMEDOUT)

operation\_not\_supported= 95 operation not supported (EOPNOTSUPP) operation\_would\_block= 201 operation would block (EWOULDBLOCK)

protocol\_not\_supported= 93 protocol not supported (EPROTONOSUPPORT)

resource\_deadlock\_would\_occur= 35 resource deadlock would occur (EDEADLK) resource\_unavailable\_try\_again= 11 resource unavailable, try again (EAGAIN)

state\_not\_recoverable= 131 state not recoverable (ENOTRECOVERABLE)

too\_many\_files\_open\_in\_system= 23 too many files open in system (ENFILE)

too\_many\_symbolic\_link\_levels= 40 too many symbolic link levels (ELOOP) value\_too\_large= 75 value too large (EOVERFLOW) wrong\_protocol\_type= 91 wrong protocol type (EPROTOTYPE)

<span id="page-47-4"></span>*Kind:* class

*Base class:* ara::core::Exception

fined in Table [8.68.](#page-47-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::PosixException

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-47-0"></span>**8.5.3 PosixErrorDomain type**

*Base class:* ara::core::ErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h" *Description:* An error domain for POSIX.1 errors.

*Scope:* class ara::core::PosixErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Syntax:* using ara::core::PosixErrorDomain::Errc = PosixErrc;

[8.69.](#page-47-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-47-6"></span>*Kind:* class

Table [8.70.](#page-47-7) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-47-7"></span>*Kind:* type alias

*Derived from:* PosixErrc

48 of 103

*Syntax:* class PosixException : public Exception

<span id="page-47-5"></span>*Symbol:* ara::core::PosixException::PosixException(ErrorCode err)

*Parameters (in):* err the ErrorCode

*Description:* Construct a new PosixException from an ErrorCode.

*Syntax:* explicit PosixException (ErrorCode err) noexcept;

*Syntax:* class PosixErrorDomain final : public ErrorDomain

**Table 8.67: class ara::core::PosixException**

<span id="page-47-1"></span>**[SWS\_CORE\_00212]** d The function ara::core::PosixException::PosixException is de-

**Table 8.68: function ara::core::PosixException::PosixException**

<span id="page-47-2"></span>**[SWS\_CORE\_00221]** d The class ara::core::PosixErrorDomain is defined in Table

**Table 8.69: class ara::core::PosixErrorDomain**

<span id="page-47-3"></span>**[SWS\_CORE\_00231]** d The type alias ara::core::PosixErrorDomain::Errc is defined in

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Header file:* #include "ara/core/posix\_error\_domain.h" *Description:* Exception type thrown for POSIX errors.

4

**Table 8.70: type alias ara::core::PosixErrorDomain::Errc**

<span id="page-48-0"></span>**[SWS\_CORE\_00232]** d The type alias ara::core::PosixErrorDomain::Exception is de-

**Table 8.71: type alias ara::core::PosixErrorDomain::Exception**

<span id="page-48-1"></span>**[SWS\_CORE\_00241]** d The function ara::core::PosixErrorDomain::PosixErrorDomain

**Table 8.72: function ara::core::PosixErrorDomain::PosixErrorDomain**

<span id="page-48-2"></span>**[SWS\_CORE\_00242]** d The function ara::core::PosixErrorDomain::Name is defined in

**Table 8.73: function ara::core::PosixErrorDomain::Name**

<span id="page-48-3"></span>**[SWS\_CORE\_00243]** d The function ara::core::PosixErrorDomain::Message is defined

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Alias for the error code value enumeration.

fined in Table [8.71.](#page-48-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::PosixErrorDomain

is defined in Table [8.72.](#page-48-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::PosixErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h"

<span id="page-48-6"></span>*Symbol:* ara::core::PosixErrorDomain::Name()

*Scope:* class ara::core::PosixErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h" *Description:* Alias for the exception base class.

<span id="page-48-5"></span>*Symbol:* ara::core::PosixErrorDomain::PosixErrorDomain()

*Syntax:* constexpr PosixErrorDomain () noexcept;

*Syntax:* char const\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

*Return value:* char const \* "Posix"

*Header file:* #include "ara/core/posix\_error\_domain.h"

"Posix"

*Syntax:* using ara::core::PosixErrorDomain::Exception = PosixException;

<span id="page-48-4"></span>*Kind:* type alias

*Kind:* function

*Exception Safety:* noexcept

Table [8.73.](#page-48-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

in Table [8.74.](#page-49-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

49 of 103

*Description:* Default constructor.

*Derived from:* PosixException

<span id="page-49-3"></span>*Symbol:* ara::core::PosixErrorDomain::Message(ErrorDomain::CodeType errorCode)

*Return value:* char const \* the text message, never nullptr

<span id="page-49-4"></span>*Symbol:* ara::core::PosixErrorDomain::ThrowAsException(ErrorCode const &errorCode)

*Syntax:* void ThrowAsException (ErrorCode const &errorCode) const

noexcept(false) override; *Parameters (in):* errorCode the ErrorCode instance

*Description:* Throw the exception type corresponding to the given ErrorCode.

*Parameters (in):* errorCode the error code value

*Syntax:* char const\* Message (ErrorDomain::CodeType errorCode) const noexcept

**Table 8.74: function ara::core::PosixErrorDomain::Message**

<span id="page-49-1"></span>**[SWS\_CORE\_00244]** d The function ara::core::PosixErrorDomain::ThrowAsException

**Table 8.75: function ara::core::PosixErrorDomain::ThrowAsException**

<span id="page-49-2"></span>**[SWS\_CORE\_00280]** d The function ara::core::GetPosixDomain is defined in Table

**Table 8.76: function ara::core::GetPosixDomain**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* constexpr ErrorDomain const& GetPosixDomain () noexcept;

*Return value:* ErrorDomain const & the PosixErrorDomain

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

[8.76.](#page-49-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

50 of 103

*Scope:* class ara::core::PosixErrorDomain

override;

*Header file:* #include "ara/core/posix\_error\_domain.h"

is defined in Table [8.75.](#page-49-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::PosixErrorDomain

*Header file:* #include "ara/core/posix\_error\_domain.h"

<span id="page-49-0"></span>**8.5.4 GetPosixDomain accessor function**

<span id="page-49-5"></span>*Symbol:* ara::core::GetPosixDomain()

*Header file:* #include "ara/core/posix\_error\_domain.h"

*Description:* Return a reference to the global PosixErrorDomain. the PosixErrorDomain

*Scope:* namespace ara::core

*Description:* Translate an error code value into a text message.

<span id="page-50-0"></span>**8.5.5 MakeErrorCode overload for PosixErrorDomain**

\*message)

*Header file:* #include "ara/core/posix\_error\_domain.h"

users.

<span id="page-50-1"></span>**8.6 Future and Promise data types**

ara::core::Promise, with the following changes:

from paragraph 2.

moved.

51 of 103

*Description:* Create a new ErrorCode within PosixErrorDomain.

Message() on the new instance.

to provide and retrieve the results of asynchronous method calls.

[8.77.](#page-50-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::core

<span id="page-50-2"></span>**[SWS\_CORE\_00290]** d The function ara::core::MakeErrorCode is defined in Table

<span id="page-50-3"></span>*Symbol:* ara::core::MakeErrorCode(PosixErrc code, ErrorDomain::SupportDataType data, char const

Domain::SupportDataType data, char const \*message) noexcept;

message optional user-provided message string

data optional vendor-specific error data

**Table 8.77: function ara::core::MakeErrorCode**

This section describes the Future and Promise class templates used in ara::core

Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[4\]](#page-4-7). Whenever there is a mention of an experimental C++ item such as std::experimental::future::is\_ready, the implied source material is [\[8\]](#page-4-11).

Futures are technically referred to as "asynchronous return objects", and Promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[4\]](#page-4-7), section 30.6.4. The description also applies to the shared state behind ara::core::Future and

• The text *", as used by async when policy is* launch::deferred*"* is removed

• Paragraph 10, referring to *"*promise::set\_value\_at\_thread\_exit*"*, is re-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

code the PosixErrorDomain-specific error code value

This function is used internally by constructors of ErrorCode. It is usually not used directly by

The lifetime of the text pointed to by message must exceed that of all uses of ErrorCode::User

*Syntax:* constexpr ErrorCode MakeErrorCode (PosixErrc code, Error

*Return value:* ErrorCode a new ErrorCode instance

<span id="page-51-2"></span>**[SWS\_CORE\_00400]** d The enum ara::core::future\_errc is defined in Table [8.78.](#page-51-5) c

*Description:* Specifies the types of internal errors that can occur upon calling Future::get or Future::Get

These definitions are equivalent to the ones from std::future\_errc. **Table 8.78: enum ara::core::future\_errc**

<span id="page-51-3"></span>**[SWS\_CORE\_00411]** d The class ara::core::FutureException is defined in Table [8.79.](#page-51-6)

**Table 8.79: class ara::core::FutureException**

<span id="page-51-4"></span>**[SWS\_CORE\_00412]** d The function ara::core::FutureException::FutureException is

**Table 8.80: function ara::core::FutureException::FutureException**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

broken\_promise= 101 the asynchronous task abandoned its shared state future\_already\_retrieved= 102 the contents of the shared state were already accessed promise\_already\_satisfied= 103 attempt to store a value into the shared state twice

no\_state= 104 attempt to access Promise or Future without an

associated state

<span id="page-51-0"></span>**8.6.1 future\_errc enumeration**

*Header file:* #include "ara/core/future\_error\_domain.h"

Result.

<span id="page-51-1"></span>**8.6.2 FutureException type**

*Base class:* ara::core::Exception

defined in Table [8.80.](#page-51-7) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::FutureException

*Header file:* #include "ara/core/future\_error\_domain.h"

*Syntax:* class FutureException : public Exception

*Description:* Exception type thrown by Future and Promise classes.

<span id="page-51-7"></span>*Symbol:* ara::core::FutureException::FutureException(ErrorCode err)

*Parameters (in):* err the ErrorCode

*Description:* Construct a new FutureException from an ErrorCode.

*Syntax:* explicit FutureException (ErrorCode err) noexcept;

*Header file:* #include "ara/core/future\_error\_domain.h"

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-51-6"></span>*Kind:* class

*Kind:* function

*Exception Safety:* noexcept

52 of 103

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Values:*

<span id="page-51-5"></span>*Kind:* enum

<span id="page-52-1"></span>**[SWS\_CORE\_00421]** d The class ara::core::FutureErrorDomain is defined in Table

**Table 8.81: class ara::core::FutureErrorDomain**

<span id="page-52-2"></span>**[SWS\_CORE\_00431]** d The type alias ara::core::FutureErrorDomain::Errc is defined

**Table 8.82: type alias ara::core::FutureErrorDomain::Errc**

<span id="page-52-3"></span>**[SWS\_CORE\_00432]** d The type alias ara::core::FutureErrorDomain::Exception is de-

**Table 8.83: type alias ara::core::FutureErrorDomain::Exception**

<span id="page-52-4"></span>**[SWS\_CORE\_00441]** d The function ara::core::FutureErrorDomain::FutureErrorDo-

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* class FutureErrorDomain final : public ErrorDomain

*Description:* Error domain for errors originating from classes Future and Promise.

<span id="page-52-0"></span>**8.6.3 FutureErrorDomain type**

*Base class:* ara::core::ErrorDomain

in Table [8.82.](#page-52-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-52-6"></span>*Kind:* type alias

*Derived from:* future\_errc

fined in Table [8.83.](#page-52-7) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the exception base class.

main is defined in Table [8.84.](#page-52-8) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-52-8"></span>*Symbol:* ara::core::FutureErrorDomain::FutureErrorDomain()

*Syntax:* constexpr FutureErrorDomain () noexcept;

<span id="page-52-7"></span>*Kind:* type alias

*Kind:* function

*Exception Safety:* noexcept

53 of 103

*Derived from:* FutureException

*Header file:* #include "ara/core/future\_error\_domain.h"

*Scope:* class ara::core::FutureErrorDomain

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Syntax:* using ara::core::FutureErrorDomain::Errc = future\_errc;

*Syntax:* using ara::core::FutureErrorDomain::Exception = FutureException;

<span id="page-52-5"></span>[8.81.](#page-52-5) c*[\(RS\\_AP\\_00130\)](#page-6-2) Kind:* class

4

**Table 8.84: function ara::core::FutureErrorDomain::FutureErrorDomain**

<span id="page-53-0"></span>**[SWS\_CORE\_00442]** d The function ara::core::FutureErrorDomain::Name is defined

**Table 8.85: function ara::core::FutureErrorDomain::Name**

<span id="page-53-1"></span>**[SWS\_CORE\_00443]** d The function ara::core::FutureErrorDomain::Message is de-

*Syntax:* char const\* Message (ErrorDomain::CodeType errorCode) const noexcept

**Table 8.86: function ara::core::FutureErrorDomain::Message**

<span id="page-53-2"></span>**[SWS\_CORE\_00444]** d The function ara::core::FutureErrorDomain::ThrowAsExcep-

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-53-5"></span>*Symbol:* ara::core::FutureErrorDomain::ThrowAsException(ErrorCode const &errorCode)

*Syntax:* void ThrowAsException (ErrorCode const &errorCode) const

noexcept(false) override; *Parameters (in):* errorCode the ErrorCode instance

*Description:* Default constructor.

in Table [8.85.](#page-53-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Return value:* None

54 of 103

<span id="page-53-3"></span>*Symbol:* ara::core::FutureErrorDomain::Name()

*Syntax:* char const\* Name () const noexcept override;

*Description:* Return the "shortname" ApApplicationErrorDomain.SN of this error domain.

<span id="page-53-4"></span>*Symbol:* ara::core::FutureErrorDomain::Message(ErrorDomain::CodeType errorCode)

*Return value:* char const \* the text message, never nullptr

*Parameters (in):* errorCode the error code value

*Return value:* char const \* "Future"

*Header file:* #include "ara/core/future\_error\_domain.h"

"Future"

*Scope:* class ara::core::FutureErrorDomain

override;

*Header file:* #include "ara/core/future\_error\_domain.h" *Description:* Translate an error code value into a text message.

tion is defined in Table [8.87.](#page-53-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::FutureErrorDomain

fined in Table [8.86.](#page-53-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::FutureErrorDomain

4

**Table 8.87: function ara::core::FutureErrorDomain::ThrowAsException**

<span id="page-54-2"></span>**[SWS\_CORE\_00480]** d The function ara::core::GetFutureDomain is defined in Table

*Syntax:* constexpr ErrorDomain const& GetFutureDomain () noexcept;

*Description:* Obtain the reference to the single global FutureErrorDomain instance. reference to the FutureErrorDomain instance

<span id="page-54-1"></span>**8.6.5 MakeErrorCode overload for FutureErrorDomain**

*Return value:* ErrorDomain const & reference to the FutureErrorDomain instance

**Table 8.88: function ara::core::GetFutureDomain**

<span id="page-54-3"></span>**[SWS\_CORE\_00490]** d The function ara::core::MakeErrorCode is defined in Table

<span id="page-54-5"></span>*Symbol:* ara::core::MakeErrorCode(future\_errc code, ErrorDomain::SupportDataType data, char const

*Description:* Create a new ErrorCode for FutureErrorDomain with the given support data type and message.

**Table 8.89: function ara::core::MakeErrorCode**

— AUTOSAR CONFIDENTIAL —

Domain::SupportDataType data, char const \*message) noexcept; code an enumeration value from future\_errc data a vendor-defined supplementary value

message a user-defined context message (can be nullptr)

The lifetime of the text pointed to by message must exceed that of all uses of ErrorCode::User

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* constexpr ErrorCode MakeErrorCode (future\_errc code, Error

*Return value:* ErrorCode the new ErrorCode instance

Message() on the new instance.

*Exception Safety:* noexcept

[8.88.](#page-54-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.89.](#page-54-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Parameters (in):*

55 of 103

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::core

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-54-0"></span>**8.6.4 GetFutureDomain accessor function**

*Header file:* #include "ara/core/future\_error\_domain.h"

\*message)

*Header file:* #include "ara/core/future\_error\_domain.h"

<span id="page-54-4"></span>*Symbol:* ara::core::GetFutureDomain()

*Scope:* namespace ara::core

*Description:* Throw the exception type corresponding to the given ErrorCode.

specified timeout has passed

<span id="page-55-5"></span>**[SWS\_CORE\_00361]** d The enum ara::core::future\_status is defined in Table [8.90.](#page-55-6) c

timeout the shared state did not become ready before the

These definitions are equivalent to the ones from std::future\_status. However, no item

*Values:* ready the shared state is ready

*Description:* Specifies the state of a Future as returned by wait\_for() and wait\_until().

*Syntax:* template <typename T, typename E = ErrorCode>

class Future *Template param:* T typename

*Header file:* #include "ara/core/future.h"

<span id="page-55-8"></span>*Symbol:* ara::core::Future::Future()

*Header file:* #include "ara/core/future.h" *Description:* Default constructor.

*Scope:* class ara::core::Future

equivalent to std::future\_status::deferred is available here.

The numerical values of the enum items are implementation-defined. **Table 8.90: enum ara::core::future\_status**

<span id="page-55-2"></span>**[SWS\_CORE\_00321]** d The class ara::core::Future is defined in Table [8.91.](#page-55-7) c

E = ErrorCode typename

*Syntax:* ara::core::Future< T, E >::Future () noexcept=default;

*Description:* Provides ara::core specific Future operations to collect the results of an asynchronous call. **Table 8.91: class ara::core::Future**

<span id="page-55-3"></span>**[SWS\_CORE\_00322]** d The function ara::core::Future::Future is defined in Table [8.92.](#page-55-8)

This function shall behave the same as the corresponding std::future function.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Table 8.92: function ara::core::Future::Future**

<span id="page-55-4"></span>**[SWS\_CORE\_00334]** d The function ara::core::Future::Future is defined in Table [8.93.](#page-56-3)

— AUTOSAR CONFIDENTIAL —

<span id="page-55-0"></span>**8.6.6 future\_status enumeration**

*Header file:* #include "ara/core/future.h"

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-55-6"></span>*Kind:* enum

<span id="page-55-1"></span>**8.6.7 Future data type**

<span id="page-55-7"></span>*Kind:* class *Base class:* None

*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

56 of 103

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-3"></span>*Symbol:* ara::core::Future::Future(Future const &)

<span id="page-56-4"></span>*Symbol:* ara::core::Future::Future(Future &&other)

*Syntax:* ara::core::Future< T, E >::Future (Future const &)=delete;

*Syntax:* ara::core::Future< T, E >::Future (Future &&other) noexcept;

*Parameters (in):* other the other instance

**Table 8.93: function ara::core::Future::Future**

<span id="page-56-0"></span>**[SWS\_CORE\_00323]** d The function ara::core::Future::Future is defined in Table [8.94.](#page-56-4)

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

**Table 8.95: function ara::core::Future::~Future**

<span id="page-56-2"></span>**[SWS\_CORE\_00335]** d The function ara::core::Future::operator= is defined in Table

*Syntax:* Future& ara::core::Future< T, E >::operator= (Future const &)=delete;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Table 8.94: function ara::core::Future::Future**

<span id="page-56-1"></span>**[SWS\_CORE\_00333]** d The function ara::core::Future::~Future is defined in Table

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

[8.95.](#page-56-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.96.](#page-56-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

57 of 103

*Kind:* function

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Kind:* function

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-56-5"></span>*Symbol:* ara::core::Future::~Future()

*Header file:* #include "ara/core/future.h" *Description:* Destructor for Future objects.

*Syntax:* ara::core::Future< T, E >::~Future ();

<span id="page-56-6"></span>*Symbol:* ara::core::Future::operator=(Future const &)

*Scope:* class ara::core::Future

*Description:* Move construct from another instance.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Copy constructor shall be disabled.

4

**Table 8.96: function ara::core::Future::operator=**

<span id="page-57-0"></span>**[SWS\_CORE\_00325]** d The function ara::core::Future::operator= is defined in Table

This function shall behave the same as the corresponding std::future function.

**Table 8.97: function ara::core::Future::operator=**

<span id="page-57-1"></span>**[SWS\_CORE\_00326]** d The function ara::core::Future::get is defined in Table [8.98.](#page-57-4) c

*Return value:* T value of type T Domain:error the error that has been

**Table 8.98: function ara::core::Future::get**

<span id="page-57-2"></span>**[SWS\_CORE\_00336]** d The function ara::core::Future::GetResult is defined in Table

— AUTOSAR CONFIDENTIAL —

Error

This function does not participate in overload resolution when the compiler toolchain does not

value of type T Domain:error the error that has been put into the corresponding Promise via

This function shall behave the same as the corresponding std::future function.

*Syntax:* Future& ara::core::Future< T, E >::operator= (Future &&other)

*Description:* Copy assignment operator shall be disabled.

<span id="page-57-3"></span>*Symbol:* ara::core::Future::operator=(Future &&other)

noexcept;

*Return value:* Future & \*this

*Syntax:* T ara::core::Future< T, E >::get ();

support C++ exceptions.

Promise::SetError

*Parameters (in):* other the other instance

[8.97.](#page-57-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h" *Description:* Move assign from another instance.

<span id="page-57-4"></span>*Symbol:* ara::core::Future::get()

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Description:* Get the value.

[8.99.](#page-58-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

58 of 103

*Kind:* function

AUTOSAR AP Release 18-10

put into the corresponding Promise via Promise::Set

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Promise via Promise::SetError

Similar to get(), this call blocks until the value or an error is available. However, this call will

a Result with either a value or an error Domain:error the error that has been put into the

<span id="page-58-3"></span>*Symbol:* ara::core::Future::GetResult()

*Syntax:* Result<T, E> ara::core::Future< T, E >::GetResult () noexcept;

*Return value:* Result< T, E > a Result with either a value or an error Domain:error

**Table 8.99: function ara::core::Future::GetResult**

<span id="page-58-0"></span>**[SWS\_CORE\_00327]** d The function ara::core::Future::valid is defined in Table [8.100.](#page-58-4)

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-58-4"></span>*Symbol:* ara::core::Future::valid()

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-58-5"></span>*Symbol:* ara::core::Future::wait()

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Description:* Wait for a value or an error to be available.

*Kind:* function

*Return value:* None

[8.102.](#page-59-2) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

59 of 103

*Kind:* function

*Exception Safety:* noexcept

never throw an exception.

*Description:* Checks if the Future is valid, i.e. if it has a shared state.

corresponding Promise via Promise::SetError

*Syntax:* bool ara::core::Future< T, E >::valid () const noexcept;

true if the Future is usable, false otherwise

*Syntax:* void ara::core::Future< T, E >::wait () const ;

*Return value:* bool true if the Future is usable, false otherwise

This function shall behave the same as the corresponding std::future function.

This function shall behave the same as the corresponding std::future function.

**Table 8.101: function ara::core::Future::wait**

<span id="page-58-2"></span>**[SWS\_CORE\_00329]** d The function ara::core::Future::wait\_for is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

**Table 8.100: function ara::core::Future::valid**

<span id="page-58-1"></span>**[SWS\_CORE\_00328]** d The function ara::core::Future::wait is defined in Table [8.101.](#page-58-5)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Description:* Get the result.

AUTOSAR AP Release 18-10

the error that has been put into the corresponding

<span id="page-59-2"></span>*Symbol:* ara::core::Future::wait\_for(std::chrono::duration< Rep, Period > const &timeoutDuration)

future\_status ara::core::Future< T, E >::wait\_for

*Return value:* future\_status status that indicates whether the timeout hit or if a

**Table 8.102: function ara::core::Future::wait\_for**

<span id="page-59-0"></span>**[SWS\_CORE\_00330]** d The function ara::core::Future::wait\_until is defined in Table

future\_status ara::core::Future< T, E >::wait\_until

This function shall behave the same as the corresponding std::future function.

*Return value:* future\_status status that indicates whether the time was reached

**Table 8.103: function ara::core::Future::wait\_until**

<span id="page-59-1"></span>**[SWS\_CORE\_00331]** d The function ara::core::Future::then is defined in Table [8.104.](#page-59-4)

(std::chrono::time\_point< Clock, Duration > const &deadline) const ;

auto ara::core::Future< T, E >::then (F &&func) -> Future< SEE\_BELOW

continuation

Document ID 903: AUTOSAR\_SWS\_CoreTypes

or if a value is available

<span id="page-59-3"></span>*Symbol:* ara::core::Future::wait\_until(std::chrono::time\_point< Clock, Duration > const &deadline)

This function shall behave the same as the corresponding std::future function.

(std::chrono::duration< Rep, Period > const &timeoutDuration) const ;

value is available

*Kind:* function

[8.103.](#page-59-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

60 of 103

*Kind:* function

*Kind:* function

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

<span id="page-59-4"></span>*Symbol:* ara::core::Future::then(F &&func)

>;

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future *Syntax:* template <typename F>

*Scope:* class ara::core::Future

*Header file:* #include "ara/core/future.h"

*Syntax:* template <typename Rep, typename Period>

*Parameters (in):* timeoutDuration maximal duration to wait for

*Description:* Wait for the given period, or until a value or an error is available.

*Syntax:* template <typename Clock, typename Duration>

*Parameters (in):* deadline latest point in time to wait

*Description:* Wait until the given time, or until a value or an error is available.

*Parameters (in):* func a callable to register

*Return value:* auto a new Future instance for the result of the

5

— AUTOSAR CONFIDENTIAL —

4

When func is called, it is guaranteed that get() and GetResult() will not block.

The return type of then depends on the return type of func (aka continuation).

Let U be the return type of the continuation (i.e. a type equivalent to

**Table 8.104: function ara::core::Future::then**

<span id="page-60-1"></span>**[SWS\_CORE\_00332]** d The function ara::core::Future::is\_ready is defined in Table

*Return value:* bool true if the Future contains a value or an error, false

true if the Future contains a value or an error, false otherwise **Table 8.105: function ara::core::Future::is\_ready**

<span id="page-60-2"></span>**[SWS\_CORE\_00340]** d The class ara::core::Promise is defined in Table [8.106.](#page-60-5) c

= ErrorCode typename E

**Table 8.106: class ara::core::Promise**

<span id="page-60-3"></span>**[SWS\_CORE\_00341]** d The function ara::core::Promise::Promise is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

func may be called in the context of this call or in the context of Promise::set\_value() or

std::result\_of<std::decay<F>::type(Future<T,E>)>::type). If U is Future<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Future unwrapping.If U is Result<T2,E2> for some types T2, E2, then the return type of then() is Future<T2,E2>. This is known as implicit Result unwrapping.Otherwise it is Future<U,E>.

otherwise

If this function returns true, get(), GetResult() and the wait calls are guaranteed not to block.

*Description:* Register a callable that gets called when the Future becomes ready.

Promise::SetError() or somewhere else.

*Syntax:* bool ara::core::Future< T, E >::is\_ready () const ;

*Description:* Return whether the asynchronous operation has finished.

*Syntax:* template <typename T , typename E = ErrorCode>

class Promise *Template param:* typename T

*Description:* ara::core specific variant of std::promise class

*Header file:* #include "ara/core/future.h"

[8.105.](#page-60-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

<span id="page-60-0"></span>**8.6.8 Promise data type**

<span id="page-60-5"></span>*Kind:* class *Base class:* None

[8.107.](#page-61-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

61 of 103

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-60-4"></span>*Symbol:* ara::core::Future::is\_ready()

*Header file:* #include "ara/core/future.h"

*Scope:* class ara::core::Future

This function shall behave the same as the corresponding std::promise function.

**Table 8.107: function ara::core::Promise::Promise**

<span id="page-61-2"></span>**[SWS\_CORE\_00350]** d The function ara::core::Promise::Promise is defined in Table

**Table 8.108: function ara::core::Promise::Promise**

<span id="page-61-0"></span>**[SWS\_CORE\_00342]** d The function ara::core::Promise::Promise is defined in Table

This function shall behave the same as the corresponding std::promise function.

**Table 8.109: function ara::core::Promise::Promise**

<span id="page-61-1"></span>**[SWS\_CORE\_00349]** d The function ara::core::Promise::~Promise is defined in Table

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* ara::core::Promise< T, E >::Promise (Promise &&other) noexcept;

*Syntax:* ara::core::Promise< T, E >::Promise (Promise const &)=delete;

<span id="page-61-3"></span>*Symbol:* ara::core::Promise::Promise()

*Header file:* #include "ara/core/promise.h"

*Syntax:* ara::core::Promise< T, E >::Promise ();

<span id="page-61-4"></span>*Symbol:* ara::core::Promise::Promise(Promise const &)

<span id="page-61-5"></span>*Symbol:* ara::core::Promise::Promise(Promise &&other)

*Parameters (in):* other the other instance

*Scope:* class ara::core::Promise

*Description:* Default constructor.

*Kind:* function

[8.108.](#page-61-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.109.](#page-61-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.110.](#page-61-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

62 of 103

*Kind:* function

*Description:* Move constructor.

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

<span id="page-61-6"></span>*Symbol:* ara::core::Promise::~Promise()

*Header file:* #include "ara/core/promise.h"

*Syntax:* ara::core::Promise< T, E >::~Promise ();

*Scope:* class ara::core::Promise

*Kind:* function

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy constructor shall be disabled.

4

**Table 8.110: function ara::core::Promise::~Promise**

<span id="page-62-1"></span>**[SWS\_CORE\_00351]** d The function ara::core::Promise::operator= is defined in Table

**Table 8.111: function ara::core::Promise::operator=**

<span id="page-62-0"></span>**[SWS\_CORE\_00343]** d The function ara::core::Promise::operator= is defined in Table

*Syntax:* Promise& ara::core::Promise< T, E >::operator= (Promise &&other)

This function shall behave the same as the corresponding std::promise function.

**Table 8.112: function ara::core::Promise::operator=**

<span id="page-62-2"></span>**[SWS\_CORE\_00352]** d The function ara::core::Promise::swap is defined in Table

*Syntax:* void ara::core::Promise< T, E >::swap (Promise &other) noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* Promise& ara::core::Promise< T, E >::operator= (Promise const

This function shall behave the same as the corresponding std::promise function.

*Description:* Destructor for Promise objects.

<span id="page-62-3"></span>*Symbol:* ara::core::Promise::operator=(Promise const &)

&)=delete;

*Description:* Copy assignment operator shall be disabled.

<span id="page-62-4"></span>*Symbol:* ara::core::Promise::operator=(Promise &&other)

*Parameters (in):* other the other instance

*Parameters (in):* other the other instance

noexcept;

<span id="page-62-5"></span>*Symbol:* ara::core::Promise::swap(Promise &other)

*Return value:* Promise & \*this

[8.111.](#page-62-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.112.](#page-62-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

[8.113.](#page-62-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

63 of 103

*Scope:* class ara::core::Promise

*Description:* Move assignment.

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

*Kind:* function

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h"

4

**Table 8.113: function ara::core::Promise::swap**

<span id="page-63-0"></span>**[SWS\_CORE\_00344]** d The function ara::core::Promise::get\_future is defined in Table

*Syntax:* Future<T, E> ara::core::Promise< T, E >::get\_future (); *Return value:* Future< T, E > a Future for types T and E

This function shall behave the same as the corresponding std::promise function.

The returned Future is set as soon as this Promise receives the result or an error. This method

must only be called once as it is not allowed to have multiple Futures per Promise.

This function shall behave the same as the corresponding std::promise function.

**Table 8.115: function ara::core::Promise::set\_value**

<span id="page-63-2"></span>**[SWS\_CORE\_00346]** d The function ara::core::Promise::set\_value is defined in Table

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* void ara::core::Promise< T, E >::set\_value (T &&value);

**Table 8.114: function ara::core::Promise::get\_future**

<span id="page-63-1"></span>**[SWS\_CORE\_00345]** d The function ara::core::Promise::set\_value is defined in Table

*Syntax:* void ara::core::Promise< T, E >::set\_value (T const &value);

*Header file:* #include "ara/core/promise.h"

<span id="page-63-3"></span>*Symbol:* ara::core::Promise::get\_future()

*Header file:* #include "ara/core/promise.h"

*Description:* Return the associated Future for type T and E.

<span id="page-63-4"></span>*Symbol:* ara::core::Promise::set\_value(T const &value)

*Parameters (in):* value the value to store

a Future for types T and E

*Scope:* class ara::core::Promise

[8.114.](#page-63-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.115.](#page-63-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Return value:* None

[8.116.](#page-63-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

64 of 103

*Kind:* function

*Scope:* class ara::core::Promise

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy result into the Future.

<span id="page-63-5"></span>*Symbol:* ara::core::Promise::set\_value(T &&value)

*Kind:* function

*Description:* Swap the contents of this instance with another one's.

4

**Table 8.116: function ara::core::Promise::set\_value**

<span id="page-64-1"></span>**[SWS\_CORE\_00353]** d The function ara::core::Promise::SetError is defined in Table

**Table 8.117: function ara::core::Promise::SetError**

<span id="page-64-2"></span>**[SWS\_CORE\_00354]** d The function ara::core::Promise::SetError is defined in Table

**Table 8.118: function ara::core::Promise::SetError**

This section describes the ara::core::Array type that represents a container

**[SWS\_CORE\_01201] Array class template** d The namespace ara::core shall pro-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* void ara::core::Promise< T, E >::SetError (E const &error);

*Syntax:* void ara::core::Promise< T, E >::SetError (E &&error);

*Parameters (in):* error the error to store

*Parameters (in):* error the error to store

This function shall behave the same as the corresponding std::promise function.

*Parameters (in):* value the value to store

*Return value:* None

[8.117.](#page-64-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Return value:* None

[8.118.](#page-64-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Return value:* None

<span id="page-64-0"></span>**8.7 Array data type**

vide a class template Array:

class Array { ... };

65 of 103

<span id="page-64-3"></span>which encapsulates fixed size arrays.

template <typename T, std::size\_t N>

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Copy an error into the Future.

*Scope:* class ara::core::Promise

*Header file:* #include "ara/core/promise.h" *Description:* Move an error into the Future.

*Header file:* #include "ara/core/promise.h" *Description:* Move the result into the Future.

<span id="page-64-4"></span>*Symbol:* ara::core::Promise::SetError(E &&error)

<span id="page-64-5"></span>*Symbol:* ara::core::Promise::SetError(E const &error)

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <array> from [\[4\]](#page-4-7) section 23.3. All

<span id="page-65-1"></span>**[SWS\_CORE\_01296] swap overload for Array** d There shall be an overload of the swap function within the namespace ara::core for arguments of type Array. Its

This section describes the ara::core::Vector type that represents a container

**[SWS\_CORE\_01301] Vector class template** d The namespace ara::core shall

All members of this class shall behave identical to those of std::vector from [\[4\]](#page-4-7) section 23.3.6, except that the default value for the Allocator template argument is

<span id="page-65-3"></span>**[SWS\_CORE\_01390] Global operator== for Vector** d The namespace

<span id="page-65-4"></span>**[SWS\_CORE\_01391] Global operator!= for Vector** d The namespace

<span id="page-65-5"></span>**[SWS\_CORE\_01392] Global operator< for Vector** d The namespace ara::core

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Vector<T, Allocator> const& rhs);

Vector<T, Allocator> const& rhs);

ara::core shall provide a function template operator== for Vector:

ara::core shall provide a function template operator!= for Vector:

template <typename T, typename Allocator>

template <typename T, typename Allocator>

bool operator==(Vector<T, Allocator> const& lhs,

bool operator!=(Vector<T, Allocator> const& lhs,

shall provide a function template operator< for Vector:

template <typename T, typename Allocator = /\* implementation-defined \*/>

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

supporting symbols shall be contained within namespace ara::core.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

interface shall be equivalent to:

<span id="page-65-0"></span>**8.8 Vector data type**

<span id="page-65-2"></span>which can change in size.

class Vector { ... };

implementation-defined.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

66 of 103

provide a class template Vector:

template <typename T, std::size\_t N>

void swap(Array<T, N>& lhs, Array<T, N>& rhs);

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

template <typename T, typename Allocator>

<span id="page-66-5"></span>contains key-value pairs with unique keys.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

interface shall be equivalent to:

<span id="page-66-0"></span>**8.9 Map data type**

vide a class template Map:

typename K,

template <

67 of 103

bool operator<(Vector<T, Allocator> const& lhs,

bool operator<=(Vector<T, Allocator> const& lhs,

shall provide a function template operator> for Vector:

bool operator>(Vector<T, Allocator> const& lhs,

bool operator>=(Vector<T, Allocator> const& lhs,

Vector<T, Allocator> const& rhs);

ara::core shall provide a function template operator<= for Vector:

<span id="page-66-1"></span>**[SWS\_CORE\_01393] Global operator<= for Vector** d The namespace

<span id="page-66-2"></span>**[SWS\_CORE\_01394] Global operator> for Vector** d The namespace ara::core

<span id="page-66-3"></span>**[SWS\_CORE\_01395] Global operator>= for Vector** d The namespace

<span id="page-66-4"></span>**[SWS\_CORE\_01396] swap overload for Vector** d There shall be an overload of the swap function within the namespace ara::core for arguments of type Vector. Its

This section describes the ara::core::Map type that represents a container which

**[SWS\_CORE\_01400] Map class template** d The namespace ara::core shall pro-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Vector<T, Allocator> const& rhs);

void swap(Vector<T, Allocator>& lhs, Vector<T, Allocator>& rhs);

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

Vector<T, Allocator> const& rhs);

Vector<T, Allocator> const& rhs);

ara::core shall provide a function template operator>= for Vector:

typename V,

class Map { ... };

shall be equivalent to:

typename K, typename V, typename C,

typename Allocator

<span id="page-67-0"></span>**8.10 Optional data type**

provide a class template Optional:

plied source material is [\[6\]](#page-4-9).

template <typename T> class Optional { ... };

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

68 of 103

and runtime.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-67-2"></span>ara::core.

template <

>

>

typename C = std::less<K>,

typename Allocator = /\* implementation-defined \*/

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::map in header <map> from [\[4\]](#page-4-7) section 23.4.2, except that the default value for the Allocator template argument is implementation-defined. All supporting symbols shall be contained within namespace

**[SWS\_CORE\_01496] swap overload for Map** d There shall be an overload of the swap function within the namespace ara::core for arguments of type Map. Its interface

void swap(Map<K, V, C, Allocator>& lhs, Map<K, V, C, Allocator>& rhs);

This section describes the class template ara::core::Optional that provides access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 item std::optional, the im-

The class template ara::core::Optional manages optional values, i.e. values that may or may not be present. The existence can be evaluated during both compile-time

**Note:** Mandatory record elements are declared directly with the corresponding Im-

<span id="page-67-1"></span>**[SWS\_CORE\_01033] Optional class template** d The namespace ara::core shall

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

plementationDataType without using ara::core::Optional.

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <optional> from [\[6\]](#page-4-9) section 23.6, with the exceptions as given below. All supporting symbols shall be contained within

<span id="page-68-1"></span>**[SWS\_CORE\_01030] value member function overloads** d Contrary to the description in [\[6\]](#page-4-9), no member functions with this name exist in ara::core::Optional. c

**[SWS\_CORE\_01031] class bad\_optional\_access** d No class named bad\_optional\_access is defined in the ara::core namespace. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-68-3"></span>**[SWS\_CORE\_01096] swap overload for Optional** d There shall be an overload of the swap function within the namespace ara::core for arguments of type Optional.

This section describes the ara::core::Variant type that represents a type-safe

**[SWS\_CORE\_01601] Variant class template** d The namespace ara::core shall

All members and supporting constructs (such as global relational operators) of this class shall behave identical to those of header <variant> from [\[6\]](#page-4-9) section 23.7. All

<span id="page-68-5"></span>**[SWS\_CORE\_01696] swap overload for Variant** d There shall be an overload of the swap function within the namespace ara::core for arguments of type Variant.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

supporting symbols shall be contained within namespace ara::core.

void swap(Variant<Ts...>& lhs, Variant<Ts...>& rhs);

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

namespace ara::core.

Its interface shall be equivalent to:

<span id="page-68-0"></span>**8.11 Variant data type**

provide a class template Variant:

Its interface shall be equivalent to:

template <typename... Ts>

template <typename... Ts> class Variant { ... };

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

void swap(Optional<T>& lhs, Optional<T>& rhs);

template <typename T>

<span id="page-68-2"></span>*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-68-4"></span>union.

69 of 103

This section describes the ara::core::StringView type that constitutes a readonly view over a contiguous sequence of characters, the storage of which is owned by

**[SWS\_CORE\_02001] StringView class** d The namespace ara::core shall pro-

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of header <string\_view> from [\[6\]](#page-4-9) section 24.4, except that non-const member functions are never declared with constexpr. (Note: This makes them compatible to C++11's semantics of constexpr member functions,

This section describes the ara::core::String type that represents sequences of

This class is closely modeled on std::string with a number of additions which come

**[SWS\_CORE\_03001] String class** d The namespace ara::core shall provide a

All members of this class and supporting constructs (such as global relational operators) shall behave identical to those of std::string in header <string> from [\[4\]](#page-4-7) section 21.3, except that this class's Allocator is implementation-defined. All supporting

<span id="page-69-4"></span>**[SWS\_CORE\_03301] Implicit conversion to StringView** d An operator shall be

<span id="page-69-5"></span>**[SWS\_CORE\_03302] Constructor from StringView** d A constructor shall be de-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

symbols shall be contained within namespace ara::core.

defined that provides implicit conversion to StringView:

fined that accepts a StringView argument by value:

operator StringView() const noexcept;

explicit String(StringView sv);

All supporting symbols shall be contained within namespace ara::core.

<span id="page-69-0"></span>**8.12 StringView data type**

<span id="page-69-2"></span>another object.

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

characters.

class String:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

70 of 103

class String { ... };

<span id="page-69-3"></span>from [\[6\]](#page-4-9).

vide a class StringView:

class StringView { ... };

which are always implicitly const.)

<span id="page-69-1"></span>**8.13 String data type**

<span id="page-70-0"></span>**[SWS\_CORE\_03303] Constructor from implicit StringView** d A constructor shall

<span id="page-70-1"></span>**[SWS\_CORE\_03304] operator= from StringView** d An operator= member function

<span id="page-70-2"></span>**[SWS\_CORE\_03305] Assignment from StringView** d A member function shall be

<span id="page-70-3"></span>**[SWS\_CORE\_03306] Assignment from implicit StringView** d A member function shall be defined that allows assignment from any type that is implicitly convertible to

<span id="page-70-4"></span>**[SWS\_CORE\_03307] operator+ from StringView** d An operator+= member func-

<span id="page-70-5"></span>**[SWS\_CORE\_03308] Concatenation of StringView** d A member function shall be

<span id="page-70-6"></span>**[SWS\_CORE\_03309] Concatenation of implicit StringView** d A member function shall be defined that allows concatenation of any type that is implicitly convertible to

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

String& append(T const& t, size\_type pos, size\_type n = npos);

String& assign(T const& t, size\_type pos, size\_type n = npos);

tion shall be defined that accepts a StringView argument by value:

be defined that accepts any type that is implicitly convertible to StringView:

String(T const& t, size\_type pos, size\_type n);

shall be defined that accepts a StringView argument by value:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

StringView:

<span id="page-70-7"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

71 of 103

template <typename T>

template <typename T>

template <typename T>

String& operator=(StringView sv);

String& assign(StringView sv);

String& operator+=(StringView sv);

String& append(StringView sv);

defined that allows concatenation of a StringView:

defined that allows assignment from StringView:

**[SWS\_CORE\_03310] Insertion of StringView** d A member function shall be defined

<span id="page-71-0"></span>**[SWS\_CORE\_03311] Insertion of implicit StringView** d A member function shall be defined that allows insertion of any type that is implicitly convertible to StringView:

size\_type pos2, size\_type n = npos);

String& replace(size\_type pos1, size\_type n1, StringView sv);

String& replace(size\_type pos1, size\_type n1, T const& t,

fined that allows forward-searching for the contents of a StringView:

fined that allows reverse-searching for the contents of a StringView:

<span id="page-71-1"></span>**[SWS\_CORE\_03312] Replacement with StringView** d A member function shall be defined that allows replacement of a subsequence of \*this with the contents of a

<span id="page-71-2"></span>**[SWS\_CORE\_03313] Replacement with implicit StringView** d A member function shall be defined that allows replacement of a subsequence of \*this with the contents of

size\_type pos2, size\_type n2 = npos);

<span id="page-71-3"></span>**[SWS\_CORE\_03314] Replacement of iterator range with StringView** d A member function shall be defined that allows replacement of an iterator-bounded subsequence

String& replace(const\_iterator i1, const\_iterator i2, StringView sv);

<span id="page-71-4"></span>**[SWS\_CORE\_03315] Forward-find a StringView** d A member function shall be de-

<span id="page-71-5"></span>**[SWS\_CORE\_03316] Reverse-find a StringView** d A member function shall be de-

size\_type rfind(StringView sv, size\_type pos = npos) const noexcept;

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

size\_type find(StringView sv, size\_type pos = 0) const noexcept;

that allows insertion of a StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-71-6"></span>c*[\(RS\\_AP\\_00130\)](#page-6-2)*

72 of 103

template <typename T>

template <typename T>

String& insert(size\_type pos, StringView sv);

String& insert(size\_type pos1, T const& t,

any type that is implicitly convertible to StringView:

of \*this with the contents of a StringView:

**[SWS\_CORE\_03317] Forward-find of character set within a StringView** d A member function shall be defined that allows forward-searching for any of the characters

<span id="page-72-0"></span>**[SWS\_CORE\_03318] Reverse-find of character set within a StringView** d A member function shall be defined that allows reverse-searching for any of the characters

<span id="page-72-1"></span>**[SWS\_CORE\_03319] Forward-find of character set not within a StringView** d A member function shall be defined that allows forward-searching for any of the charac-

<span id="page-72-2"></span>**[SWS\_CORE\_03320] Reverse-find of character set not within a StringView** d A member function shall be defined that allows reverse-searching for any of the charac-

<span id="page-72-3"></span>**[SWS\_CORE\_03321] Comparison with a StringView** d A member function shall be

<span id="page-72-4"></span>**[SWS\_CORE\_03322] Comparison of subsequence with a StringView** d A member function shall be defined that allows comparison of a subsequence of \*this with the

<span id="page-72-5"></span>**[SWS\_CORE\_03323] Comparison of subsequence with a subsequence of a StringView** d A member function shall be defined that allows comparison of a subsequence of \*this with the contents of a subsequence of any type that is implicitly

— AUTOSAR CONFIDENTIAL —

int compare(size\_type pos1, size\_type n1, StringView sv) const;

defined that allows comparison with the contents of a StringView:

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

size\_type pos = 0) const noexcept;

size\_type pos = npos) const noexcept;

Document ID 903: AUTOSAR\_SWS\_CoreTypes

within a StringView:

within a StringView:

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

73 of 103

contents of a StringView:

convertible to StringView:

size\_type find\_first\_of(StringView sv,

size\_type find\_last\_of(StringView sv,

size\_type find\_first\_not\_of(StringView sv,

size\_type find\_last\_not\_of(StringView sv,

int compare(StringView sv) const noexcept;

ters not contained in a StringView:

ters not contained in a StringView:

template <typename T>

interface shall be equivalent to:

<span id="page-73-0"></span>**8.14 Span data type**

[8.119.](#page-73-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-73-1"></span>74 of 103

<span id="page-73-4"></span>*Kind:* variable

*Type:* constexpr std::ptrdiff\_t *Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

but has been adapted in several ways:

• Span::operator() has been removed.

with only a slight performance degradation.

make the operator implicitly const in C++11.

*Syntax:* constexpr std::ptrdiff\_t ara::core::dynamic\_extent;

*Description:* A constant for creating Spans with dynamic sizes.

• An additional type alias Span::size\_type has been added.

The constant is always set to std::ptrdiff\_t(-1).

• A number of global MakeSpan function overloads have been added.

void swap(String& lhs, String& rhs);

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

int compare(size\_type pos1, size\_type n1, T const& t,

size\_type pos2, size\_type n2 = npos) const;

<span id="page-73-3"></span>**[SWS\_CORE\_03296] swap overload for String** d There shall be an overload of the swap function within the namespace ara::core for arguments of type String. Its

This section describes the ara::core::Span type that constitutes a view over a contiguous sequence of objects, the storage of which is owned by another object.

This specification is based on the draft standard of std::span from [\[7\]](#page-4-10) section 21.7,

• All symbols from section 21.7.3.7 (span.comparison) have been removed.

• All symbols from section 21.7.3.8 (span.objectrep) have been removed.

• All references to std::array have been replaced with ara::core::Array; support for std::array still exists with the generic Container-based functions,

• constexpr has been removed from the assignment operator, because it would

<span id="page-73-2"></span>**[SWS\_CORE\_01901]** d The variable ara::core::dynamic\_extent is defined in Table

**Table 8.119: variable ara::core::dynamic\_extent**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

This function shall exchange the state of lhs with that of rhs. c*[\(RS\\_AP\\_00130\)](#page-6-2)*

**[SWS\_CORE\_01900]** d The class ara::core::Span is defined in Table [8.120.](#page-74-3) c

*Syntax:* template <typename T, std::ptrdiff\_t Extent = dynamic\_extent>

Extent = dynamic\_extent std::ptrdiff\_t

*Public fields:* constexpr index\_type extent A constant reflecting the configured Extent of this

**Table 8.120: class ara::core::Span**

<span id="page-74-0"></span>**[SWS\_CORE\_01911]** d The type alias ara::core::Span::element\_type is defined in Ta-

**Table 8.121: type alias ara::core::Span::element\_type**

<span id="page-74-1"></span>**[SWS\_CORE\_01912]** d The type alias ara::core::Span::value\_type is defined in Table

**Table 8.122: type alias ara::core::Span::value\_type**

<span id="page-74-2"></span>**[SWS\_CORE\_01913]** d The type alias ara::core::Span::index\_type is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Span.

class Span

*Header file:* #include "ara/core/span.h"

*Template param:* T typename

*Syntax:* using ara::core::Span< T, Extent >::element\_type = T;

*Description:* Alias for the type of elements in this Span.

*Derived from:* typename std::remove\_cv<element\_type>::type

*Description:* Alias for the type of values in this Span.

*Syntax:* using ara::core::Span< T, Extent >::value\_type = typename std::remove\_cv<element\_type>::type;

*Description:* A view over a contiguous sequence of objects.

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-74-3"></span>*Kind:* class *Base class:* None

ble [8.121.](#page-74-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-74-4"></span>*Kind:* type alias

*Derived from:* T

[8.122.](#page-74-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.123.](#page-75-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

75 of 103

<span id="page-74-5"></span>*Kind:* type alias

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-75-4"></span>*Kind:* type alias

*Derived from:* std::ptrdiff\_t

Table [8.124.](#page-75-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-75-5"></span>*Kind:* type alias

*Derived from:* std::ptrdiff\_t

[8.125.](#page-75-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.126.](#page-75-7) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.127.](#page-76-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

76 of 103

<span id="page-75-7"></span>*Kind:* type alias

*Scope:* class ara::core::Span *Derived from:* element\_type\*

*Header file:* #include "ara/core/span.h"

*Description:* Alias type for a pointer to an element.

<span id="page-75-6"></span>*Kind:* type alias

*Derived from:* index\_type

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* using ara::core::Span< T, Extent >::index\_type = std::ptrdiff\_t;

*Description:* Alias for the type of parameters that indicate an index into the Span.

*Syntax:* using ara::core::Span< T, Extent >::difference\_type = std::ptrdiff\_t;

*Syntax:* using ara::core::Span< T, Extent >::size\_type = index\_type;

*Syntax:* using ara::core::Span< T, Extent >::pointer = element\_type\*;

*Description:* Alias for the type of parameters that indicate a size or a number of values.

*Description:* Alias for the type of parameters that indicate a difference of indexes into the Span.

**Table 8.123: type alias ara::core::Span::index\_type**

<span id="page-75-0"></span>**[SWS\_CORE\_01914]** d The type alias ara::core::Span::difference\_type is defined in

**Table 8.124: type alias ara::core::Span::difference\_type**

<span id="page-75-3"></span>**[SWS\_CORE\_01921]** d The type alias ara::core::Span::size\_type is defined in Table

**Table 8.125: type alias ara::core::Span::size\_type**

<span id="page-75-1"></span>**[SWS\_CORE\_01915]** d The type alias ara::core::Span::pointer is defined in Table

**Table 8.126: type alias ara::core::Span::pointer**

<span id="page-75-2"></span>**[SWS\_CORE\_01916]** d The type alias ara::core::Span::reference is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-76-3"></span>*Kind:* type alias

[8.128.](#page-76-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-76-4"></span>*Kind:* type alias

ble [8.129.](#page-76-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-76-5"></span>*Kind:* type alias

Table [8.130.](#page-76-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-76-6"></span>*Kind:* type alias

77 of 103

*Scope:* class ara::core::Span

*Derived from:* std::reverse\_iterator<iterator>

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span *Derived from:* implementation\_defined

*Header file:* #include "ara/core/span.h"

*Description:* The type of a const\_iterator to elements.

ConstexprIterator.

*Scope:* class ara::core::Span *Derived from:* implementation\_defined

*Header file:* #include "ara/core/span.h"

*Description:* The type of an iterator to elements.

ConstexprIterator.

*Scope:* class ara::core::Span *Derived from:* element\_type&

*Header file:* #include "ara/core/span.h"

*Description:* Alias type for a reference to an element.

*Syntax:* using ara::core::Span< T, Extent >::reference = element\_type&;

*Syntax:* using ara::core::Span< T, Extent >::iterator = implementation\_defined;

*Syntax:* using ara::core::Span< T, Extent >::const\_iterator = implementation\_defined;

**Table 8.127: type alias ara::core::Span::reference**

<span id="page-76-0"></span>**[SWS\_CORE\_01917]** d The type alias ara::core::Span::iterator is defined in Table

**Table 8.128: type alias ara::core::Span::iterator**

<span id="page-76-1"></span>**[SWS\_CORE\_01918]** d The type alias ara::core::Span::const\_iterator is defined in Ta-

**Table 8.129: type alias ara::core::Span::const\_iterator**

<span id="page-76-2"></span>**[SWS\_CORE\_01919]** d The type alias ara::core::Span::reverse\_iterator is defined in

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* using ara::core::Span< T, Extent >::reverse\_iterator = std::reverse\_iterator<iterator>;

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

This iterator shall implement the concepts RandomAccessIterator, ContiguousIterator, and

4

**Table 8.130: type alias ara::core::Span::reverse\_iterator**

<span id="page-77-0"></span>**[SWS\_CORE\_01920]** d The type alias ara::core::Span::const\_reverse\_iterator is de-

**Table 8.131: type alias ara::core::Span::const\_reverse\_iterator**

<span id="page-77-1"></span>**[SWS\_CORE\_01931]** d The variable ara::core::Span::extent is defined in Table [8.132.](#page-77-5)

**Table 8.132: variable ara::core::Span::extent**

<span id="page-77-2"></span>**[SWS\_CORE\_01941]** d The function ara::core::Span::Span is defined in Table [8.133.](#page-77-6)

**Table 8.133: function ara::core::Span::Span**

<span id="page-77-3"></span>**[SWS\_CORE\_01942]** d The function ara::core::Span::Span is defined in Table [8.134.](#page-78-2)

— AUTOSAR CONFIDENTIAL —

This constructor shall not participate in overload resolution unless Extent <= 0 is true.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* constexpr ara::core::Span< T, Extent >::Span () noexcept;

*Description:* The type of a reverse\_iterator to elements.

fined in Table [8.131.](#page-77-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Derived from:* std::reverse\_iterator<const\_iterator>

*Syntax:* using ara::core::Span< T, Extent >::const\_reverse\_iterator = std::reverse\_iterator<const\_iterator>;

*Syntax:* constexpr index\_type ara::core::Span< T, Extent >::extent;

*Description:* A constant reflecting the configured Extent of this Span.

*Description:* The type of a const\_reverse\_iterator to elements.

<span id="page-77-4"></span>*Kind:* type alias

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

78 of 103

<span id="page-77-5"></span>*Kind:* variable

*Type:* constexpr index\_type *Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-77-6"></span>*Symbol:* ara::core::Span::Span()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Default constructor.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-78-2"></span>*Symbol:* ara::core::Span::Span(pointer ptr, index\_type count)

*Parameters (in):* ptr the pointer

*Description:* Construct a new Span from the given pointer and size.

shall be equal to Extent.

<span id="page-78-3"></span>*Symbol:* ara::core::Span::Span(pointer firstElem, pointer lastElem)

pointer lastElem);

shall be equal to Extent.

<span id="page-78-4"></span>*Symbol:* ara::core::Span::Span(element\_type(&arr)

noexcept;

*Template param:* N the size of the raw array

*Parameters (in):* arr the raw array

*Parameters (in):* firstElem pointer to the first element

*Description:* Construct a new Span from the open range between [firstElem, lastElem).

count);

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (pointer ptr, index\_type

**Table 8.134: function ara::core::Span::Span**

<span id="page-78-0"></span>**[SWS\_CORE\_01943]** d The function ara::core::Span::Span is defined in Table [8.135.](#page-78-3)

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (pointer firstElem,

lastElem pointer to past the last element

**Table 8.135: function ara::core::Span::Span**

<span id="page-78-1"></span>**[SWS\_CORE\_01944]** d The function ara::core::Span::Span is defined in Table [8.136.](#page-78-4)

5

— AUTOSAR CONFIDENTIAL —

[first, last) shall be a valid range. If @ extent is not equal to dynamic\_extent, then (last - first)

constexpr ara::core::Span< T, Extent >::Span (element\_type(&arr)[N])

Document ID 903: AUTOSAR\_SWS\_CoreTypes

count the number of elements to take from ptr

[ptr, ptr + count) shall be a valid range. If Extent is not equal to dynamic\_extent, then count

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

79 of 103

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::core::Span

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

4

**Table 8.136: function ara::core::Span::Span**

<span id="page-79-0"></span>**[SWS\_CORE\_01945]** d The function ara::core::Span::Span is defined in Table [8.137.](#page-79-3)

**Table 8.137: function ara::core::Span::Span**

<span id="page-79-1"></span>**[SWS\_CORE\_01946]** d The function ara::core::Span::Span is defined in Table [8.138.](#page-79-4)

**Table 8.138: function ara::core::Span::Span**

<span id="page-79-2"></span>**[SWS\_CORE\_01947]** d The function ara::core::Span::Span is defined in Table [8.139.](#page-80-2)

— AUTOSAR CONFIDENTIAL —

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, andstd::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

constexpr ara::core::Span< T, Extent >::Span (Array< value\_type, N >

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, andstd::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

constexpr ara::core::Span< T, Extent >::Span (Array< value\_type, N >

This constructor shall not participate in overload resolution unless: Extent == dynamic\_extent || N == Extent is true, andstd::remove\_pointer<decltype(ara::core::data(arr))>::type(\*)[] is

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Construct a new Span from the given raw array.

convertible to T(\*)[].

<span id="page-79-3"></span>*Symbol:* ara::core::Span::Span(Array< value\_type, N > &arr)

&arr) noexcept;

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given Array.

convertible to T(\*)[].

<span id="page-79-4"></span>*Symbol:* ara::core::Span::Span(Array< value\_type, N > const &arr)

const &arr) noexcept; *Template param:* N the size of the Array

*Parameters (in):* arr the array

*Description:* Construct a new Span from the given const Array.

convertible to T(\*)[].

*Template param:* N the size of the Array

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

80 of 103

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::core::Span

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::core::Span

*Syntax:* template <std::size\_t N>

*Header file:* #include "ara/core/span.h"

constexpr ara::core::Span< T, Extent >::Span (Container &cont);

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a specialization of Span,Container is not a specialization of Array,std::is\_array<Container>::value

andstd::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible to T(\*)[].

constexpr ara::core::Span< T, Extent >::Span (Container const &cont);

[ara::core::data(cont), ara::core::data(cont) + ara::core::size(cont)) shall be a valid range. If Extent is not equal to dynamic\_extent, then ara::core::size(cont) shall be equal to Extent. These constructors shall not participate in overload resolution unless: Container is not a specialization of Span,Container is not a specialization of Array,std::is\_array<Container>::value

andstd::remove\_pointer<decltype(ara::core::data(cont))>::type(\*)[] is convertible to T(\*)[].

is false,ara::core::data(cont) and ara::core::size(cont) are both well-formed,

**Table 8.140: function ara::core::Span::Span**

<span id="page-80-1"></span>**[SWS\_CORE\_01949]** d The function ara::core::Span::Span is defined in Table [8.141.](#page-80-4)

*Syntax:* constexpr ara::core::Span< T, Extent >::Span (Span const &other)

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

is false,ara::core::data(cont) and ara::core::size(cont) are both well-formed,

**Table 8.139: function ara::core::Span::Span**

<span id="page-80-0"></span>**[SWS\_CORE\_01948]** d The function ara::core::Span::Span is defined in Table [8.140.](#page-80-3)

<span id="page-80-2"></span>*Symbol:* ara::core::Span::Span(Container &cont)

*Syntax:* template <typename Container>

*Description:* Construct a new Span from the given container.

<span id="page-80-3"></span>*Symbol:* ara::core::Span::Span(Container const &cont)

*Template param:* Container the type of container *Parameters (in):* cont the container

*Description:* Construct a new Span from the given const container.

*Syntax:* template <typename Container>

<span id="page-80-4"></span>*Symbol:* ara::core::Span::Span(Span const &other)

noexcept=default; *Parameters (in):* other the other instance

*Template param:* Container the type of container *Parameters (in):* cont the container

*Kind:* function

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

81 of 103

*Kind:* function

*Scope:* class ara::core::Span

*Kind:* function

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

4

**Table 8.141: function ara::core::Span::Span**

<span id="page-81-0"></span>**[SWS\_CORE\_01950]** d The function ara::core::Span::Span is defined in Table [8.142.](#page-81-3)

*Template param:* U the type of elements within the other Span

dynamic\_extent-Span<> from a static extent-one.

*Syntax:* ara::core::Span< T, Extent >::~Span () noexcept=default;

N the Extent of the other Span

**Table 8.142: function ara::core::Span::Span**

<span id="page-81-1"></span>**[SWS\_CORE\_01951]** d The function ara::core::Span::~Span is defined in Table [8.143.](#page-81-4)

**Table 8.143: function ara::core::Span::~Span**

<span id="page-81-2"></span>**[SWS\_CORE\_01952]** d The function ara::core::Span::operator= is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

constexpr ara::core::Span< T, Extent >::Span (Span< U, N > const &s)

This ctor allows construction of a cv-qualified Span from a normal Span, and also of a

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Converting constructor.

<span id="page-81-4"></span>*Symbol:* ara::core::Span::~Span()

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

[8.144.](#page-82-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

82 of 103

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Header file:* #include "ara/core/span.h"

*Description:* Copy construct a new Span from another instance.

<span id="page-81-3"></span>*Symbol:* ara::core::Span::Span(Span< U, N > const &s)

noexcept;

*Syntax:* template <typename U, std::ptrdiff\_t N>

*Parameters (in):* s the other Span instance

<span id="page-82-3"></span>*Symbol:* ara::core::Span::operator=(Span const &other)

noexcept=default; *Parameters (in):* other the other instance

*Return value:* Span & \*this

*Syntax:* Span& ara::core::Span< T, Extent >::operator= (Span const &other)

**Table 8.144: function ara::core::Span::operator=**

<span id="page-82-0"></span>**[SWS\_CORE\_01961]** d The function ara::core::Span::first is defined in Table [8.145.](#page-82-4) c

**Table 8.145: function ara::core::Span::first**

<span id="page-82-1"></span>**[SWS\_CORE\_01962]** d The function ara::core::Span::first is defined in Table [8.146.](#page-82-5) c

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T, Extent >::first (index\_type count) const ; *Parameters (in):* count the number of elements to take over

**Table 8.146: function ara::core::Span::first**

<span id="page-82-2"></span>**[SWS\_CORE\_01963]** d The function ara::core::Span::last is defined in Table [8.147.](#page-83-3) c

— AUTOSAR CONFIDENTIAL —

constexpr Span<element\_type, Count> ara::core::Span< T, Extent

the subspan

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Kind:* function

*Exception Safety:* noexcept

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

83 of 103

*Kind:* function

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Copy assignment operator.

<span id="page-82-4"></span>*Symbol:* ara::core::Span::first()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* template <std::ptrdiff\_t Count>

<span id="page-82-5"></span>*Symbol:* ara::core::Span::first(index\_type count)

*Return value:* Span< element\_type, dynamic\_extent >

>::first () const ;

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the first elements of this Span.

*Description:* Return a subspan containing only the first elements of this Span.

*Template param:* Count the number of elements to take over

*Kind:* function

constexpr Span<element\_type, Count> ara::core::Span< T, Extent >::last

the subspan

constexpr auto ara::core::Span< T, Extent >::subspan () const -> Span<

Document ID 903: AUTOSAR\_SWS\_CoreTypes

Count the number of elements to take over

Count != dynamic\_extent ? Count : (Extent != dynamic\_extent ? Extent - Offset :

<span id="page-83-3"></span>*Symbol:* ara::core::Span::last()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Syntax:* template <std::ptrdiff\_t Count>

() const ;

<span id="page-83-4"></span>*Symbol:* ara::core::Span::last(index\_type count)

*Return value:* Span< element\_type, dynamic\_extent >

*Return value:* Span< element\_type, Count > the subspan

*Description:* Return a subspan containing only the last elements of this Span.

*Description:* Return a subspan containing only the last elements of this Span.

*Syntax:* template <std::ptrdiff\_t Offset, std::ptrdiff\_t Count>

*Template param:* Offset offset into this Span from which to start

The second template argument of the returned Span type is:

**Table 8.149: function ara::core::Span::subspan**

<span id="page-83-2"></span>**[SWS\_CORE\_01966]** d The function ara::core::Span::subspan is defined in Table

— AUTOSAR CONFIDENTIAL —

element\_type, SEE\_BELOW >;

*Return value:* auto the subspan

dynamic\_extent)

*Template param:* Count the number of elements to take over

**Table 8.147: function ara::core::Span::last**

<span id="page-83-0"></span>**[SWS\_CORE\_01964]** d The function ara::core::Span::last is defined in Table [8.148.](#page-83-4) c

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T, Extent >::last (index\_type count) const ; *Parameters (in):* count the number of elements to take over

**Table 8.148: function ara::core::Span::last**

<span id="page-83-1"></span>**[SWS\_CORE\_01965]** d The function ara::core::Span::subspan is defined in Table

*Kind:* function

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

[8.149.](#page-83-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

[8.150.](#page-84-3) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

84 of 103

*Kind:* function

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-83-5"></span>*Symbol:* ara::core::Span::subspan()

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

*Scope:* class ara::core::Span

Extent >::subspan (index\_type offset, index\_type count=dynamic\_extent)

the subspan

count the number of elements to take over

**Table 8.150: function ara::core::Span::subspan**

<span id="page-84-0"></span>**[SWS\_CORE\_01967]** d The function ara::core::Span::size is defined in Table [8.151.](#page-84-4) c

*Syntax:* constexpr index\_type ara::core::Span< T, Extent >::size () const

the number of elements contained in this Span

*Return value:* index\_type the number of elements contained in this Span

**Table 8.151: function ara::core::Span::size**

<span id="page-84-1"></span>**[SWS\_CORE\_01968]** d The function ara::core::Span::size\_bytes is defined in Table

*Syntax:* constexpr index\_type ara::core::Span< T, Extent >::size\_bytes () const

**Table 8.152: function ara::core::Span::size\_bytes**

<span id="page-84-2"></span>**[SWS\_CORE\_01969]** d The function ara::core::Span::empty is defined in Table [8.153.](#page-85-3)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Return value:* index\_type the number of bytes covered by this Span

the number of bytes covered by this Span

<span id="page-84-3"></span>*Symbol:* ara::core::Span::subspan(index\_type offset, index\_type count=dynamic\_extent)

*Syntax:* constexpr Span<element\_type, dynamic\_extent> ara::core::Span< T,

*Parameters (in):* offset offset into this Span from which to start

*Kind:* function

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* class ara::core::Span

const ;

*Return value:* Span< element\_type, dynamic\_extent >

*Header file:* #include "ara/core/span.h" *Description:* Return a subspan of this Span.

<span id="page-84-4"></span>*Symbol:* ara::core::Span::size()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h" *Description:* Return the size of this Span.

<span id="page-84-5"></span>*Symbol:* ara::core::Span::size\_bytes()

noexcept;

*Description:* Return the size of this Span in bytes.

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

*Kind:* function

*Exception Safety:* noexcept

[8.152.](#page-84-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

85 of 103

*Syntax:* constexpr bool ara::core::Span< T, Extent >::empty () const noexcept; *Return value:* bool true if this Span contains 0 elements, false otherwise

**Table 8.153: function ara::core::Span::empty**

<span id="page-85-0"></span>**[SWS\_CORE\_01970]** d The function ara::core::Span::operator[] is defined in Table

**Table 8.154: function ara::core::Span::operator[]**

<span id="page-85-1"></span>**[SWS\_CORE\_01971]** d The function ara::core::Span::data is defined in Table [8.155.](#page-85-5) c

**Table 8.155: function ara::core::Span::data**

<span id="page-85-2"></span>**[SWS\_CORE\_01972]** d The function ara::core::Span::begin is defined in Table [8.156.](#page-86-3)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* constexpr pointer ara::core::Span< T, Extent >::data () const

*Description:* Return a pointer to the start of the memory block covered by this Span.

true if this Span contains 0 elements, false otherwise

*Syntax:* constexpr reference ara::core::Span< T, Extent >::operator[]

(index\_type idx) const ; *Parameters (in):* idx the index into this Span

*Return value:* reference the reference

*Description:* Return a reference to the n-th element of this Span.

<span id="page-85-3"></span>*Symbol:* ara::core::Span::empty()

*Header file:* #include "ara/core/span.h"

*Description:* Return whether this Span is empty.

<span id="page-85-4"></span>*Symbol:* ara::core::Span::operator[](index\_type idx)

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

[8.154.](#page-85-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

86 of 103

*Kind:* function

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-85-5"></span>*Symbol:* ara::core::Span::data()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

the pointer

*Return value:* pointer the pointer

*Kind:* function

*Exception Safety:* noexcept

<span id="page-86-3"></span>*Symbol:* ara::core::Span::begin()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-86-4"></span>*Symbol:* ara::core::Span::end()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-86-5"></span>*Symbol:* ara::core::Span::cbegin()

*Header file:* #include "ara/core/span.h"

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

noexcept;

the iterator

noexcept;

the iterator

noexcept;

the const\_iterator

*Return value:* iterator the iterator

*Description:* Return an iterator pointing past the last element of this Span.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing to the first element of this Span.

*Return value:* iterator the iterator

*Description:* Return an iterator pointing to the first element of this Span.

*Syntax:* constexpr iterator ara::core::Span< T, Extent >::begin () const

**Table 8.156: function ara::core::Span::begin**

<span id="page-86-0"></span>**[SWS\_CORE\_01973]** d The function ara::core::Span::end is defined in Table [8.157.](#page-86-4) c

**Table 8.157: function ara::core::Span::end**

<span id="page-86-1"></span>**[SWS\_CORE\_01974]** d The function ara::core::Span::cbegin is defined in Table [8.158.](#page-86-5)

*Syntax:* constexpr const\_iterator ara::core::Span< T, Extent >::cbegin () const

**Table 8.158: function ara::core::Span::cbegin**

<span id="page-86-2"></span>**[SWS\_CORE\_01975]** d The function ara::core::Span::cend is defined in Table [8.159.](#page-87-3) c

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Syntax:* constexpr iterator ara::core::Span< T, Extent >::end () const

*Kind:* function

*Exception Safety:* noexcept

*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

87 of 103

*Syntax:* constexpr const\_iterator ara::core::Span< T, Extent >::cend () const

**Table 8.159: function ara::core::Span::cend**

<span id="page-87-0"></span>**[SWS\_CORE\_01976]** d The function ara::core::Span::rbegin is defined in Table [8.160.](#page-87-4)

*Syntax:* constexpr reverse\_iterator ara::core::Span< T, Extent >::rbegin ()

**Table 8.160: function ara::core::Span::rbegin**

<span id="page-87-1"></span>**[SWS\_CORE\_01977]** d The function ara::core::Span::rend is defined in Table [8.161.](#page-87-5) c

*Syntax:* constexpr reverse\_iterator ara::core::Span< T, Extent >::rend () const

**Table 8.161: function ara::core::Span::rend**

<span id="page-87-2"></span>**[SWS\_CORE\_01978]** d The function ara::core::Span::crbegin is defined in Table [8.162.](#page-88-3)

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-87-3"></span>*Symbol:* ara::core::Span::cend()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

<span id="page-87-4"></span>*Symbol:* ara::core::Span::rbegin()

*Header file:* #include "ara/core/span.h"

<span id="page-87-5"></span>*Symbol:* ara::core::Span::rend()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

noexcept;

the reverse\_iterator

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing past the first element of this Span.

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

noexcept;

the const\_iterator

const noexcept;

the reverse\_iterator

*Return value:* reverse\_iterator the reverse\_iterator

*Description:* Return a reverse\_iterator pointing to the last element of this Span.

*Return value:* const\_iterator the const\_iterator

*Description:* Return a const\_iterator pointing past the last element of this Span.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

88 of 103

*Syntax:* constexpr const\_reverse\_iterator ara::core::Span< T, Extent >::crbegin

**Table 8.162: function ara::core::Span::crbegin**

<span id="page-88-0"></span>**[SWS\_CORE\_01979]** d The function ara::core::Span::crend is defined in Table [8.163.](#page-88-4)

*Syntax:* constexpr const\_reverse\_iterator ara::core::Span< T, Extent >::crend

**Table 8.163: function ara::core::Span::crend**

<span id="page-88-1"></span>**[SWS\_CORE\_01990]** d The function ara::core::MakeSpan is defined in Table [8.164.](#page-88-5) c

**Table 8.164: function ara::core::MakeSpan**

<span id="page-88-2"></span>**[SWS\_CORE\_01991]** d The function ara::core::MakeSpan is defined in Table [8.165.](#page-89-3) c

— AUTOSAR CONFIDENTIAL —

constexpr Span<T> MakeSpan (T \*ptr, typename Span< T >::index\_type

Document ID 903: AUTOSAR\_SWS\_CoreTypes

count the number of elements to take from ptr

*Description:* Return a const\_reverse\_iterator pointing past the first element of this Span.

<span id="page-88-5"></span>*Symbol:* ara::core::MakeSpan(T \*ptr, typename Span< T >::index\_type count)

*Template param:* T the type of elements

*Parameters (in):* ptr the pointer

*Return value:* Span< T > the new Span

*Description:* Create a new Span from the given pointer and size.

<span id="page-88-3"></span>*Symbol:* ara::core::Span::crbegin()

*Header file:* #include "ara/core/span.h"

<span id="page-88-4"></span>*Symbol:* ara::core::Span::crend()

*Scope:* class ara::core::Span

*Header file:* #include "ara/core/span.h"

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

count);

() const noexcept;

the const\_reverse\_iterator

() const noexcept; *Return value:* const\_reverse\_iterator the reverse\_iterator

the reverse\_iterator

*Return value:* const\_reverse\_iterator the const\_reverse\_iterator

*Description:* Return a const\_reverse\_iterator pointing to the last element of this Span.

*Scope:* class ara::core::Span

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

89 of 103

constexpr Span<T> MakeSpan (T \*firstElem, T \*lastElem);

lastElem pointer to past the last element

**Table 8.165: function ara::core::MakeSpan**

<span id="page-89-0"></span>**[SWS\_CORE\_01992]** d The function ara::core::MakeSpan is defined in Table [8.166.](#page-89-4) c

constexpr Span<T, N> MakeSpan (T(&arr)[N]) noexcept;

N the size of the raw array

**Table 8.166: function ara::core::MakeSpan**

<span id="page-89-1"></span>**[SWS\_CORE\_01993]** d The function ara::core::MakeSpan is defined in Table [8.167.](#page-89-5) c

**Table 8.167: function ara::core::MakeSpan**

— AUTOSAR CONFIDENTIAL —

constexpr Span<typename Container::value\_type> MakeSpan (Container

the new Span

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-89-3"></span>*Symbol:* ara::core::MakeSpan(T \*firstElem, T \*lastElem)

*Template param:* T the type of elements *Parameters (in):* firstElem pointer to the first element

*Description:* Create a new Span from the open range between [firstElem, lastElem).

*Return value:* Span< T > the new Span

*Kind:* function

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

90 of 103

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Scope:* namespace ara::core

*Return value:* Span< typename

*Header file:* #include "ara/core/span.h"

*Scope:* namespace ara::core *Syntax:* template <typename T>

*Header file:* #include "ara/core/span.h"

<span id="page-89-4"></span>*Symbol:* ara::core::MakeSpan(T(&arr)

*Syntax:* template <typename T, std::size\_t N>

*Description:* Create a new Span from the given raw array.

<span id="page-89-5"></span>*Symbol:* ara::core::MakeSpan(Container &cont)

*Syntax:* template <typename Container>

&cont);

*Template param:* Container the type of container *Parameters (in):* cont the container

Container::value\_type >

<span id="page-89-2"></span>*Description:* Create a new Span from the given container.

*Template param:* T the type of elements

*Parameters (in):* arr the raw array *Return value:* Span< T, N > the new Span

*Scope:* namespace ara::core

*Header file:* #include "ara/core/span.h"

**[SWS\_CORE\_01994]** d The function ara::core::MakeSpan is defined in Table [8.168.](#page-90-2) c

**Table 8.168: function ara::core::MakeSpan**

This section describes the ara::core::InstanceSpecifier type. ara::core::InstanceSpecifiers are used to identify service port prototype instances within the AUTOSAR meta-model and are therefore used in the ara::com API. A detailed description and background can be found in [\[9\]](#page-4-12) chapter

ara::core::InstanceSpecifier is basically a wrapper for a valid meta-model related string in the form: <shortname context1>/<shortname context2>/.../<shortname contextN>/<shortname of PortPrototype>. "Valid" is meant here according to the syntax: The string has to be a valid shortname path in terms of AUTOSAR meta model definitions, i.e. a row of valid AUTOSAR shortnames separated by "/" as path delim-

ara::core::InstanceSpecifier is designed to be either constructed from a string representation via a factory method makeInstanceSpecifier, which provides an exception-free solution by using a construction token pattern, or directly by using the ctor overload with a string parameter, which might throw an exception, if

**[SWS\_CORE\_08001]** d The class ara::core::InstanceSpecifier is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

constexpr Span<typename Container::value\_type const> MakeSpan

the new Span

<span id="page-90-2"></span>*Symbol:* ara::core::MakeSpan(Container const &cont)

(Container const &cont); *Template param:* Container the type of container *Parameters (in):* cont the container

Container::value\_type const >

*Description:* Create a new Span from the given const container.

*Syntax:* template <typename Container>

<span id="page-90-0"></span>**8.15 InstanceSpecifier data type**

*[\(RS\\_AP\\_00130\)](#page-6-2)*

8.4.4.

iter.

91 of 103

*Kind:* function

*Scope:* namespace ara::core

*Return value:* Span< typename

<span id="page-90-1"></span>the string representation is invalid.

[8.169.](#page-91-3) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Header file:* #include "ara/core/span.h"

<span id="page-91-3"></span>*Kind:* class *Base class:* None

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

92 of 103

*Syntax:* class InstanceSpecifier

defined in Table [8.170.](#page-91-4) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* throwing ctor from meta-model string

defined in Table [8.171.](#page-91-5) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* non-throwing ctor for construction token pattern

is defined in Table [8.172.](#page-92-3) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Header file:* #include "ara/core/instance\_specifier.h"

shortname-path wrapper.

*Description:* class representing an AUTOSAR Instance Specifier, which is basically an AUTOSAR

<span id="page-91-4"></span>*Symbol:* ara::core::InstanceSpecifier::InstanceSpecifier(StringView metaModelIdentifier)

*Syntax:* explicit InstanceSpecifier (StringView metaModelIdentifier);

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

*Exceptions:* InstanceSpecifierException in case the given metamodel\_identifier isn't a valid

**Table 8.170: function ara::core::InstanceSpecifier::InstanceSpecifier**

<span id="page-91-1"></span>**[SWS\_CORE\_08022]** d The function ara::core::InstanceSpecifier::InstanceSpecifier is

<span id="page-91-5"></span>*Symbol:* ara::core::InstanceSpecifier::InstanceSpecifier(ConstructionToken &&token)

*Syntax:* explicit InstanceSpecifier (ConstructionToken &&token) noexcept; *Parameters (in):* token construction token obtained via Preconstruct.

**Table 8.171: function ara::core::InstanceSpecifier::InstanceSpecifier**

<span id="page-91-2"></span>**[SWS\_CORE\_08029]** d The function ara::core::InstanceSpecifier::~InstanceSpecifier

— AUTOSAR CONFIDENTIAL —

**Table 8.169: class ara::core::InstanceSpecifier**

<span id="page-91-0"></span>**[SWS\_CORE\_08021]** d The function ara::core::InstanceSpecifier::InstanceSpecifier is

AUTOSAR AP Release 18-10

where path separator is '/'. Lifetime of underlying string has to exceed the lifetime of the constructed

Document ID 903: AUTOSAR\_SWS\_CoreTypes

meta-model identifier/short name path.

InstanceSpecifier.

<span id="page-92-3"></span>*Symbol:* ara::core::InstanceSpecifier::~InstanceSpecifier()

**Table 8.172: function ara::core::InstanceSpecifier::~InstanceSpecifier**

<span id="page-92-0"></span>**[SWS\_CORE\_08031]** d The function ara::core::InstanceSpecifier::Preconstruct is de-

*Syntax:* static Result<ConstructionToken> Preconstruct (StringView metaModel

*Parameters (in):* metaModelIdentifier stringified meta model identifier (short name path)

**Table 8.173: function ara::core::InstanceSpecifier::Preconstruct**

<span id="page-92-1"></span>**[SWS\_CORE\_08042]** d The function ara::core::InstanceSpecifier::operator== is de-

*Syntax:* bool operator== (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case both InstanceSpecifiers are denoting

**Table 8.174: function ara::core::InstanceSpecifier::operator==**

<span id="page-92-2"></span>**[SWS\_CORE\_08043]** d The function ara::core::InstanceSpecifier::operator== is de-

— AUTOSAR CONFIDENTIAL —

<span id="page-92-5"></span>*Symbol:* ara::core::InstanceSpecifier::operator==(InstanceSpecifier const &other)

*Return value:* Result< ConstructionToken > a construction token from which an instance

<span id="page-92-4"></span>*Symbol:* ara::core::InstanceSpecifier::Preconstruct(StringView metaModelIdentifier)

Identifier) noexcept;

*Scope:* class ara::core::InstanceSpecifier *Syntax:* ~InstanceSpecifier ();

fined in Table [8.173.](#page-92-4) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h" *Description:* preconstruct method for InstanceSpecifier.

fined in Table [8.174.](#page-92-5) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

fined in Table [8.175.](#page-93-3) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Description:* eq operator to compare with other InstanceSpecifier instance.

*Header file:* #include "ara/core/instance\_specifier.h"

*Kind:* function

*Description:* Destructor.

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

93 of 103

AUTOSAR AP Release 18-10

where path separator is '/'. Lifetime of underlying string has to exceed the lifetime of the constructed

specifier can be constructed or an error

exactly the same model element, false else.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

InstanceSpecifier.

<span id="page-93-3"></span>*Symbol:* ara::core::InstanceSpecifier::operator==(StringView other)

*Syntax:* bool operator== (StringView other) const noexcept;

*Description:* eq operator to compare with other InstanceSpecifier instance.

<span id="page-93-4"></span>*Symbol:* ara::core::InstanceSpecifier::operator!=(InstanceSpecifier const &other)

*Description:* uneq operator to compare with other InstanceSpecifier instance.

<span id="page-93-5"></span>*Symbol:* ara::core::InstanceSpecifier::operator!=(StringView other)

*Syntax:* bool operator!= (StringView other) const noexcept;

*Description:* uneq operator to compare with other InstanceSpecifier string representation.

*Parameters (in):* other string representation to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is denoting

**Table 8.175: function ara::core::InstanceSpecifier::operator==**

<span id="page-93-0"></span>**[SWS\_CORE\_08044]** d The function ara::core::InstanceSpecifier::operator!= is de-

*Syntax:* bool operator!= (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool false in case both InstanceSpecifiers are denoting

**Table 8.176: function ara::core::InstanceSpecifier::operator!=**

<span id="page-93-1"></span>**[SWS\_CORE\_08045]** d The function ara::core::InstanceSpecifier::operator!= is de-

*Parameters (in):* other string representation to compare this one with. *Return value:* bool false in case this InstanceSpecifiers is denoting

**Table 8.177: function ara::core::InstanceSpecifier::operator!=**

<span id="page-93-2"></span>**[SWS\_CORE\_08046]** d The function ara::core::InstanceSpecifier::operator< is defined

— AUTOSAR CONFIDENTIAL —

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

in Table [8.178.](#page-94-2) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

94 of 103

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

fined in Table [8.176.](#page-93-4) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

fined in Table [8.177.](#page-93-5) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

AUTOSAR AP Release 18-10

exactly the same model element as other, false else.

exactly the same model element, true else.

exactly the same model element as other, true else.

Document ID 903: AUTOSAR\_SWS\_CoreTypes

than other, false else.

the constructor.

stringified form of InstanceSpecifier. Lifetime of the underlying string is only guaranteed for the

lifetime of the underlying string of the StringView passed to the constructor.

**Table 8.179: function ara::core::InstanceSpecifier::ToString**

<span id="page-94-1"></span>**[SWS\_CORE\_08090]** d The function ara::core::MakeInstanceSpecifier is defined in Ta-

*Syntax:* Result<InstanceSpecifier> MakeInstanceSpecifier (StringView metaModel

*Parameters (in):* metaModelIdentifier stringified form of InstanceSpecifier. Lifetime of

*Return value:* Result< InstanceSpecifier > a Result containing valid InstanceSpecifier or an

5

— AUTOSAR CONFIDENTIAL —

<span id="page-94-2"></span>*Symbol:* ara::core::InstanceSpecifier::operator<(InstanceSpecifier const &other)

*Syntax:* bool operator< (InstanceSpecifier const &other) const noexcept;

*Parameters (in):* other InstanceSpecifier instance to compare this one with. *Return value:* bool true in case this InstanceSpecifiers is lexically lower

*Description:* lower than operator to compare with other InstanceSpecifier for ordering purposes (f.i. when

**Table 8.178: function ara::core::InstanceSpecifier::operator<**

<span id="page-94-0"></span>**[SWS\_CORE\_08041]** d The function ara::core::InstanceSpecifier::ToString is defined

*Return value:* StringView stringified form of InstanceSpecifier. Lifetime of the

*Kind:* function

*Exception Safety:* noexcept

in Table [8.179.](#page-94-3) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Kind:* function

*Exception Safety:* noexcept

ble [8.180.](#page-94-4) c*[\(RS\\_Main\\_00320\)](#page-11-0)*

*Kind:* function

*Exception Safety:* noexcept

95 of 103

*Scope:* namespace ara::core

*Scope:* class ara::core::InstanceSpecifier

*Header file:* #include "ara/core/instance\_specifier.h"

<span id="page-94-3"></span>*Symbol:* ara::core::InstanceSpecifier::ToString()

*Header file:* #include "ara/core/instance\_specifier.h"

*Syntax:* StringView ToString () const noexcept;

*Description:* method to return the stringified form of InstanceSpecifier

<span id="page-94-4"></span>*Symbol:* ara::core::MakeInstanceSpecifier(StringView metaModelIdentifier)

Identifier) noexcept;

*Header file:* #include "ara/core/instance\_specifier.h"

*Scope:* class ara::core::InstanceSpecifier

collecting identifiers in maps).

AUTOSAR AP Release 18-10

underlying string is only guaranteed for the lifetime of the underlying string of the StringView passed to

underlying string has to exceed the lifetime of the

Document ID 903: AUTOSAR\_SWS\_CoreTypes

constructed InstanceSpecifier.

ErrorCode

4

**Table 8.180: function ara::core::MakeInstanceSpecifier**

The data types ara::core::in\_place\_t, ara::core::in\_place\_type\_t, and ara::core::in\_place\_index\_t are disambiguation tags that can be passed to certain constructors of ara::core::Optional and ara::core::Variant to indicate that the contained type shall be constructed in-place, i.e. without any copy

They are equivalent to std::in\_place\_t, std::in\_place\_type\_t, and

<span id="page-95-3"></span>**[SWS\_CORE\_04011]** d The struct ara::core::in\_place\_t is defined in Table [8.181.](#page-95-5) c

**Table 8.181: struct ara::core::in\_place\_t**

<span id="page-95-4"></span>**[SWS\_CORE\_04012]** d The function ara::core::in\_place\_t::in\_place\_t is defined in Ta-

— AUTOSAR CONFIDENTIAL —

An instance of this type can be passed to certain constructors of ara::core::Optional to denote the intention that construction of the contained type shall be done in-place, i.e. without any

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* A non-throwing helper method to create InstanceSpecifier from a string representation.

<span id="page-95-0"></span>**8.16 Generic helpers**

operation taking place.

<span id="page-95-2"></span>**8.16.1.1 in\_place\_t tag**

<span id="page-95-5"></span>*Kind:* struct *Protection:* Public *Public fields:* None *Protected fields:* None *Private fields:* None

*Location:* ara/core/utility.h

ble [8.182.](#page-96-4) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

96 of 103

*Description:* Denote an operation to be performed in-place.

copying taking place.

*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-95-1"></span>**8.16.1 In-place disambiguation tags**

std::in\_place\_index\_t from [\[6\]](#page-4-9).

<span id="page-96-4"></span>*Symbol:* ara::core::in\_place\_t::in\_place\_t()

*Syntax:* explicit in\_place\_t ()=default;

*Syntax:* constexpr in\_place\_t ara::core::in\_place;

*Description:* The singleton instance of in\_place\_t.

**Table 8.182: function ara::core::in\_place\_t::in\_place\_t**

<span id="page-96-1"></span>**[SWS\_CORE\_04013]** d The variable ara::core::in\_place is defined in Table [8.183.](#page-96-5) c

**Table 8.183: variable ara::core::in\_place**

<span id="page-96-2"></span>**[SWS\_CORE\_04021]** d The struct ara::core::in\_place\_type\_t is defined in Table [8.184.](#page-96-6)

**Table 8.184: struct ara::core::in\_place\_type\_t**

<span id="page-96-3"></span>**[SWS\_CORE\_04022]** d The function ara::core::in\_place\_type\_t::in\_place\_type\_t is de-

— AUTOSAR CONFIDENTIAL —

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Denote a type-distinguishing operation to be performed in-place.

copying taking place.

*Scope:* struct ara::core::in\_place\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

*Kind:* function

<span id="page-96-5"></span>*Kind:* variable

*Type:* constexpr in\_place\_t *Scope:* namespace ara::core

<span id="page-96-0"></span>**8.16.1.2 in\_place\_type\_t tag**

*Header file:* #include "ara/core/utility.h"

*[\(RS\\_AP\\_00130\)](#page-6-2)*

c*[\(RS\\_AP\\_00130\)](#page-6-2)*

97 of 103

<span id="page-96-6"></span>*Kind:* struct *Protection:* Public *Public fields:* None *Protected fields:* None *Private fields:* None

*Location:* ara/core/utility.h

fined in Table [8.185.](#page-97-5) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-97-5"></span>*Symbol:* ara::core::in\_place\_type\_t::in\_place\_type\_t()

*Syntax:* explicit ara::core::in\_place\_type\_t< T >::in\_place\_type\_t ()=default;

**Table 8.185: function ara::core::in\_place\_type\_t::in\_place\_type\_t**

<span id="page-97-2"></span>**[SWS\_CORE\_04031]** d The struct ara::core::in\_place\_index\_t is defined in Table

**Table 8.186: struct ara::core::in\_place\_index\_t**

<span id="page-97-3"></span>**[SWS\_CORE\_04032]** d The function ara::core::in\_place\_index\_t::in\_place\_index\_t is

**Table 8.187: function ara::core::in\_place\_index\_t::in\_place\_index\_t**

These global functions allow uniform access to the data and size properties of contigu-

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

<span id="page-97-4"></span>They are equivalent to std::data, std::size, and std::empty from [\[6\]](#page-4-9).

*Syntax:* explicit ara::core::in\_place\_index\_t< I >::in\_place\_index\_t

An instance of this type can be passed to certain constructors of ara::core::Variant to denote the intention that construction of the contained type shall be done in-place, i.e. without any

*Description:* Denote an index-distinguishing operation to be performed in-place.

copying taking place.

<span id="page-97-7"></span>*Symbol:* ara::core::in\_place\_index\_t::in\_place\_index\_t()

()=default;

*Scope:* struct ara::core::in\_place\_type\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

<span id="page-97-0"></span>**8.16.1.3 in\_place\_index\_t tag**

[8.186.](#page-97-6) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

<span id="page-97-6"></span>*Kind:* struct *Protection:* Public *Public fields:* None *Protected fields:* None *Private fields:* None

*Location:* ara/core/utility.h

defined in Table [8.187.](#page-97-7) c*[\(RS\\_AP\\_00130\)](#page-6-2)*

*Scope:* struct ara::core::in\_place\_index\_t

*Header file:* #include "ara/core/utility.h" *Description:* Default constructor.

<span id="page-97-1"></span>**8.16.2 Non-member container access**

*Kind:* function

ous containers.

98 of 103

*Kind:* function

**[SWS\_CORE\_04110]** d The function ara::core::data is defined in Table [8.188.](#page-98-3) c

constexpr auto data (Container &c) -> decltype(c.data());

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

99 of 103

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

<span id="page-98-5"></span>*Symbol:* ara::core::data(T(&array)

*Header file:* #include "ara/core/utility.h"

*Syntax:* template <typename T, std::size\_t N>

*Scope:* namespace ara::core

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

<span id="page-98-3"></span>*Symbol:* ara::core::data(Container &c)

*Syntax:* template <typename Container>

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container

*Return value:* auto a pointer to the first element of the container

*Description:* Return a const\_pointer to the block of memory that contains the elements of a container.

constexpr T\* data (T(&array)[N]) noexcept;

*Return value:* T \* a pointer to the first element of the array

<span id="page-98-2"></span>*Description:* Return a pointer to the block of memory that contains the elements of a raw array.

**Table 8.190: function ara::core::data**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

N the number of elements in the array

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array

**Table 8.189: function ara::core::data**

<span id="page-98-1"></span>**[SWS\_CORE\_04112]** d The function ara::core::data is defined in Table [8.190.](#page-98-5) c

*Return value:* auto a pointer to the first element of the container

**Table 8.188: function ara::core::data**

<span id="page-98-0"></span>**[SWS\_CORE\_04111]** d The function ara::core::data is defined in Table [8.189.](#page-98-4) c

constexpr auto data (Container const &c) -> decltype(c.data());

*Description:* Return a pointer to the block of memory that contains the elements of a container.

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

<span id="page-98-4"></span>*Symbol:* ara::core::data(Container const &c)

*Syntax:* template <typename Container>

**[SWS\_CORE\_04113]** d The function ara::core::data is defined in Table [8.191.](#page-99-2) c

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* E const \* a pointer to the first element of the std::initializer\_list

<span id="page-99-0"></span>**[SWS\_CORE\_04120]** d The function ara::core::size is defined in Table [8.192.](#page-99-3) c

**Table 8.192: function ara::core::size**

<span id="page-99-1"></span>**[SWS\_CORE\_04121]** d The function ara::core::size is defined in Table [8.193.](#page-99-4) c

constexpr std::size\_t size (T const (&array)[N]) noexcept;

N the number of elements in the array

5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

*Description:* Return a pointer to the block of memory that contains the elements of a std::initializer\_list. **Table 8.191: function ara::core::data**

*Parameters (in):* il the std::initializer\_list

*Template param:* Container a type with a data() method *Parameters (in):* c an instance of Container *Return value:* auto the size of the container

constexpr E const\* data (std::initializer\_list< E > il) noexcept;

constexpr auto size (Container const &c) -> decltype(c.size());

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

100 of 103

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h" *Description:* Return the size of a container.

<span id="page-99-4"></span>*Symbol:* ara::core::size(T const (&array)

*Syntax:* template <typename T, std::size\_t N>

*Template param:* T the type of array elements

*Parameters (in):* array reference to a raw array *Return value:* std::size\_t the size of the array, i.e. N

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

<span id="page-99-3"></span>*Symbol:* ara::core::size(Container const &c)

*Syntax:* template <typename Container>

<span id="page-99-2"></span>*Symbol:* ara::core::data(std::initializer\_list< E > il)

4

**Table 8.193: function ara::core::size**

<span id="page-100-0"></span>**[SWS\_CORE\_04130]** d The function ara::core::empty is defined in Table [8.194.](#page-100-3) c

*Template param:* Container a type with a empty() method *Parameters (in):* c an instance of Container

*Return value:* auto true if the container is empty, false otherwise

**Table 8.194: function ara::core::empty**

<span id="page-100-1"></span>**[SWS\_CORE\_04131]** d The function ara::core::empty is defined in Table [8.195.](#page-100-4) c

constexpr bool empty (T const (&array)[N]) noexcept;

N the number of elements in the array

As raw arrays cannot have zero elements in C++, this function always returns false.

**Table 8.195: function ara::core::empty**

<span id="page-100-2"></span>**[SWS\_CORE\_04132]** d The function ara::core::empty is defined in Table [8.196.](#page-101-2) c

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_CoreTypes

constexpr auto empty (Container const &c) -> decltype(c.empty());

*Description:* Return the size of a raw array.

<span id="page-100-3"></span>*Symbol:* ara::core::empty(Container const &c)

*Syntax:* template <typename Container>

*Description:* Return whether the given container is empty.

*Syntax:* template <typename T, std::size\_t N>

*Return value:* bool false

*Description:* Return whether the given raw array is empty.

*Parameters (in):* array the raw array

*Template param:* T the type of array elements

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

*[\(RS\\_AP\\_00130\)](#page-6-2)*

101 of 103

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

*Kind:* function

*Scope:* namespace ara::core

*Header file:* #include "ara/core/utility.h"

<span id="page-100-4"></span>*Symbol:* ara::core::empty(T const (&array)

constexpr bool empty (std::initializer\_list< E > il) noexcept;

*Template param:* E the type of elements in the std::initializer\_list

*Return value:* bool true if the std::initializer\_list is empty, false otherwise

**Table 8.196: function ara::core::empty**

This section describes the global initialization and shutdown functions that initialize resp. deinitialize data structures and threads of the AUTOSAR Runtime for Adaptive

**[SWS\_CORE\_10001]** d The function ara::core::Initialize is defined in Table [8.197.](#page-101-3) c

*Return value:* ara::core::Result< void > A Result object that indicates whether the

*Description:* Initializes data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

5

— AUTOSAR CONFIDENTIAL —

Prior to this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that static memory initialization has completed. Depending on the individual functional cluster specification, the calling application may have to provide additional configuration data (e.g., set an Application ID for Logging) or make additional initailization calls (e.g., start a FindService in ara::com) before other API calls to the respective functional cluster can be made. Such calls must be made after the call to Initialize(). Calls to ARA APIs made before static initialization has completed lead to undefinded behavior. Calls made after static initialization has completed but before Initialize() was called will be rejected by the functional cluster implementation with an error or, if no error to be reported is defined, lead

5

*Parameters (in):* il the std::initializer\_list

*Description:* Return whether the given std::initializer\_list is empty.

<span id="page-101-2"></span>*Symbol:* ara::core::empty(std::initializer\_list< E > il)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-101-1"></span>Applications.

102 of 103

*[\(RS\\_Main\\_00011\)](#page-11-1)*

*Scope:* namespace ara::core *Syntax:* template <typename E>

*Header file:* #include "ara/core/utility.h"

<span id="page-101-0"></span>**8.17 Initialization and Shutdown**

<span id="page-101-3"></span>*Symbol:* ara::core::Initialize()

*Scope:* namespace ara::core

*Syntax:* Result<void> Initialize ();

*Header file:* #include "ara/core/initialization.h"

to undefined behavior.

*Kind:* function

AUTOSAR AP Release 18-10

AUTOSAR Adaptive Runtime for Applications was successfully initialized. Note that this is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log failed to correctly initialize. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors

Document ID 903: AUTOSAR\_SWS\_CoreTypes

during initialization without ara::log.

successfully destroyed. Typical error cases to be reported here are that the user is still holding some resource inside the ARA. Note that this Result is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during deinitialization without

Document ID 903: AUTOSAR\_SWS\_CoreTypes

4

**Table 8.197: function ara::core::Initialize**

<span id="page-102-0"></span>**[SWS\_CORE\_10002]** d The function ara::core::Deinitialize is defined in Table [8.198.](#page-102-1) c

*Return value:* ara::core::Result< void > A Result object that indicates whether the ARA was

*Description:* Destroy all data structures and threads of the AUTOSAR Adaptive Runtime for Applications.

during deinitialization without ara::log.

destruction of statically initialized data will lead to undefined behavior.

**Table 8.198: function ara::core::Deinitialize**

— AUTOSAR CONFIDENTIAL —

*[\(RS\\_Main\\_00011\)](#page-11-1)*

103 of 103

<span id="page-102-1"></span>*Symbol:* ara::core::Deinitialize()

*Scope:* namespace ara::core

*Syntax:* Result<void> Deinitialize ();

*Header file:* #include "ara/core/initialization.h"

*Kind:* function

4 A Result object that indicates whether the AUTOSAR Adaptive Runtime for Applications was successfully initialized. Note that this is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log failed to correctly initialize. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors during initialization without ara::log.

ara::log.

After this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that the static initialization has completed and destruciton of statically initialized data has not yet started. Calls made to ARA APIs after a call to

ara::core::Deinitialize() but before destruction of statically initialized data will be rejected with an error or, if no error is defined, lead to undefined behavior. Calls made to ARA APIs after the

A Result object that indicates whether the ARA was successfully destroyed. Typical error cases to be reported here are that the user is still holding some resource inside the ARA. Note that this Result is the only way for the ARA to report an error that is guaranteed to be available, e.g., in case ara::log has already been deinitialized. The user is not expected to be able to recover from such an error. However, the user may have a project-specific way of recording errors