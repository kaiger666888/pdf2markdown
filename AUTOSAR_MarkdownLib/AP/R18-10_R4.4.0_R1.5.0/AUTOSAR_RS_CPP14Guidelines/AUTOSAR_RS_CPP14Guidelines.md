• Added traceability for ISO 26262

• New rules resulting from continued analysis of the C++ Core Guideline • Finished addressing MISRA review comments of the 2017-03 release • Improvements of already existing

rules, more details in the Changelog

• Marked the specification as obsolete

• New rules resulting from the analysis

rules, more details in the Changelog

of JSF, HIC, CERT, C++ Core

• Improvements of already existing

• Covered smart pointers usage • Reworked checked/unchecked exception definitions and rules

C++ Core Guideline

the 2017-03 release

• Updated traceability for HIC, CERT,

• Partially included MISRA review of

• Changes and fixes for existing rules, more details in the Changelog [\(D.1\)](#page-508-1)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Guidelines for the use of the C++14 language in critical and

safety-related systems

**Document Change History**

[\(B.6\)](#page-494-0)

[\(D.3\)](#page-509-0)

Guideline

[\(D.2\)](#page-508-0)

— AUTOSAR CONFIDENTIAL —

<span id="page-0-0"></span>**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 839

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 510

• Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2017-03-31 17-03

2 of 510

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 510

writing from the publisher.

[1 Background](#page-8-0) 9

[2 The vision](#page-9-0) 10

[3 Scope](#page-11-0) 12

[4 Using AUTOSAR C++14](#page-15-0) 16

[5 Introduction to the rules](#page-16-0) 17

[6 AUTOSAR C++14 coding rules](#page-19-0) 20

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[6.0 Language independent issues](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [6.0.1 Unnecessary constructs](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20 [6.0.2 Storage](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.0.3 Runtime failures](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.0.4 Arithmetic](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.1 General](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.1.1 Scope](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.1.2 Normative references](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [6.1.4 Implementation compliance](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [6.2 Lexical conventions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [6.2.3 Character sets](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [6.2.5 Alternative tokens](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [6.2.7 Comments](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.2.8 Header names](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [6.2.10 Identifiers](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [6.2.11 Keywords](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [6.2.13 Literals](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [6.3 Basic concepts](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[5.1 Rule classification](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.1 Rule classification according to compatibility with MISRA](#page-16-2) . . 17 [5.1.2 Rule classification according to obligation level](#page-16-3) . . . . . . . . 17 [5.1.3 Rule classification according to enforcement by static analysis](#page-16-4) 17 [5.1.4 Rule classification according to allocated target](#page-17-0) . . . . . . . . 18 [5.2 Organization of rules](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.3 Exceptions to the rules](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.4 Redundancy in the rules](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.5 Presentation of rules](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.6 Understanding the issue references](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [5.7 Scope of rules](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[2.1 Rationale for the production of AUTOSAR C++14](#page-9-1) . . . . . . . . . . . . 10 [2.2 Objectives of AUTOSAR C++14](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Allowed features of C++ language](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12 [3.2 Limitations](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

4 of 510

[6.3.1 Declarations and definitions](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [6.3.2 One Definition Rule](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [6.3.3 Scope](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [6.3.4 Name lookup](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [6.3.8 Object lifetime](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [6.3.9 Types](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [6.4 Standard conversions](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [6.4.5 Integral promotions](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . 68 [6.4.7 Integral conversion](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [6.4.10 Pointer conversions](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [6.5 Expressions](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [6.5.0 General](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [6.5.1 Primary expression](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . 87 [6.5.2 Postfix expressions](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . 95 [6.5.3 Unary expressions](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . 104 [6.5.5 Pointer-to-member](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.5.6 Multiplicative operators](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110 [6.5.8 Shift operators](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [6.5.10 Equality operators](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . 111 [6.5.14 Logical AND operator](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . 112 [6.5.16 Conditional operator](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . 112 [6.5.18 Assignment and compound assignment operation](#page-112-0) . . . . . . 113 [6.5.19 Comma operator](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . 113 [6.5.20 Constant expression](#page-112-2) . . . . . . . . . . . . . . . . . . . . . . . 113 [6.6 Statements](#page-112-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [6.6.2 Expression statement](#page-112-4) . . . . . . . . . . . . . . . . . . . . . . 113 [6.6.3 Compound statement or block](#page-116-0) . . . . . . . . . . . . . . . . . 117 [6.6.4 Selection statements](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . 118 [6.6.5 Iteration statements](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . 120 [6.6.6 Jump statements](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.7 Declaration](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [6.7.1 Specifiers](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [6.7.2 Enumeration declaration](#page-136-0) . . . . . . . . . . . . . . . . . . . . 137 [6.7.3 Namespaces](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [6.7.4 The asm declaration](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . 145 [6.7.5 Linkage specification](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . 147 [6.7.6 Attributes](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [6.8 Declarators](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [6.8.0 General](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [6.8.2 Ambiguity resolution](#page-151-2) . . . . . . . . . . . . . . . . . . . . . . . 152 [6.8.3 Meaning of declarators](#page-152-0) . . . . . . . . . . . . . . . . . . . . . 153 [6.8.4 Function definitions](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . 153 [6.8.5 Initializers](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [6.9 Classes](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [6.9.3 Member function](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . . 179 [6.9.5 Unions](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 182

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 of 510

[6.9.6 Bit-fields](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [6.10 Derived Classes](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [6.10.0 General](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [6.10.1 Multiple base Classes](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . 187 [6.10.2 Member name lookup](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . 189 [6.10.3 Virtual functions](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . 190 [6.10.4 Abstract Classes](#page-195-0) . . . . . . . . . . . . . . . . . . . . . . . . . 196 [6.11 Member access control](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 197 [6.11.0 General](#page-196-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 197 [6.11.3 Friends](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 200 [6.12 Special member functions](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . 201 [6.12.0 General](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [6.12.1 Constructors](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [6.12.4 Destructors](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [6.12.6 Initialization](#page-215-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 216 [6.12.7 Construction and destructions](#page-216-0) . . . . . . . . . . . . . . . . . 217 [6.12.8 Copying and moving class objects](#page-219-0) . . . . . . . . . . . . . . . 220 [6.13 Overloading](#page-231-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 232 [6.13.1 Overloadable declarations](#page-231-1) . . . . . . . . . . . . . . . . . . . 232 [6.13.2 Declaration matching](#page-234-0) . . . . . . . . . . . . . . . . . . . . . . 235 [6.13.3 Overload resolution](#page-237-0) . . . . . . . . . . . . . . . . . . . . . . . 238 [6.13.5 Overloaded operators](#page-238-0) . . . . . . . . . . . . . . . . . . . . . . 239 [6.13.6 Build-in operators](#page-244-0) . . . . . . . . . . . . . . . . . . . . . . . . 245 [6.14 Templates](#page-245-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 246 [6.14.0 General](#page-245-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 246 [6.14.1 Template parameters](#page-245-2) . . . . . . . . . . . . . . . . . . . . . . 246 [6.14.5 Template declarations](#page-247-0) . . . . . . . . . . . . . . . . . . . . . . 248 [6.14.6 Name resolution](#page-251-0) . . . . . . . . . . . . . . . . . . . . . . . . . 252 [6.14.7 Template instantiation and specialization](#page-252-0) . . . . . . . . . . . 253 [6.14.8 Function template specializations](#page-255-0) . . . . . . . . . . . . . . . 256 [6.15 Exception handling](#page-257-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 258 [6.15.0 General](#page-259-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 260 [6.15.1 Throwing an exception](#page-275-0) . . . . . . . . . . . . . . . . . . . . . 276 [6.15.2 Constructors and destructors](#page-286-0) . . . . . . . . . . . . . . . . . . 287 [6.15.3 Handling an exception](#page-290-0) . . . . . . . . . . . . . . . . . . . . . . 291 [6.15.4 Exception specifications](#page-300-0) . . . . . . . . . . . . . . . . . . . . . 301 [6.15.5 Special functions](#page-308-0) . . . . . . . . . . . . . . . . . . . . . . . . . 309 [6.16 Preprocessing directives](#page-317-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 318 [6.16.0 General](#page-317-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 318 [6.16.1 Conditional inclusion](#page-320-0) . . . . . . . . . . . . . . . . . . . . . . . 321 [6.16.2 Source file inclusion](#page-320-1) . . . . . . . . . . . . . . . . . . . . . . . 321 [6.16.3 Macro replacement](#page-323-0) . . . . . . . . . . . . . . . . . . . . . . . 324 [6.16.6 Error directive](#page-324-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 325 [6.16.7 Pragma directive](#page-325-0) . . . . . . . . . . . . . . . . . . . . . . . . . 326 [6.17 Library introduction - partial](#page-325-1) . . . . . . . . . . . . . . . . . . . . . . . . 326 [6.17.1 General](#page-325-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 326

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

6 of 510

[6.17.2 The C standard library](#page-327-0) . . . . . . . . . . . . . . . . . . . . . . 328 [6.17.3 Definitions](#page-329-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 330 [6.17.6 Library-wide requirements](#page-329-1) . . . . . . . . . . . . . . . . . . . 330 [6.18 Language support library - partial](#page-331-0) . . . . . . . . . . . . . . . . . . . . . 332 [6.18.0 General](#page-331-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 332 [6.18.1 Types](#page-334-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 335 [6.18.2 Implementation properties](#page-340-0) . . . . . . . . . . . . . . . . . . . 341 [6.18.5 Dynamic memory management](#page-340-1) . . . . . . . . . . . . . . . . 341 [6.18.9 Other runtime support](#page-355-0) . . . . . . . . . . . . . . . . . . . . . . 356 [6.19 Diagnostics library - partial](#page-359-0) . . . . . . . . . . . . . . . . . . . . . . . . . 360 [6.19.4 Error numbers](#page-359-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 360 [6.20 General utilities library - partial](#page-359-2) . . . . . . . . . . . . . . . . . . . . . . 360 [6.20.8 Smart pointers](#page-359-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 360 [6.21 Strings library](#page-368-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 369 [6.21.8 Null-terminated sequence utilities](#page-368-1) . . . . . . . . . . . . . . . 369 [6.23 Containers library - partial](#page-369-0) . . . . . . . . . . . . . . . . . . . . . . . . . 370 [6.23.1 General](#page-369-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 370 [6.25 Algorithms library](#page-371-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 372 [6.25.1 General](#page-371-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 372 [6.25.4 Sorting and related operations](#page-374-0) . . . . . . . . . . . . . . . . . 375 [6.26.5 Random number generation](#page-375-0) . . . . . . . . . . . . . . . . . . 376 [6.27 Input/output library - partial](#page-377-0) . . . . . . . . . . . . . . . . . . . . . . . . 378 [6.27.1 General](#page-377-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 378

[7 References](#page-382-0) 383

[A Allocation of rules to work products](#page-384-0) 385

[B Traceability to existing standards](#page-399-0) 400

[C Glossary](#page-502-0) 503

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

7 of 510

[B.1 Traceability to MISRA C++:2008](#page-400-0) . . . . . . . . . . . . . . . . . . . . . . 401 [B.2 Traceability to HIC++ v4.0](#page-419-0) . . . . . . . . . . . . . . . . . . . . . . . . . 420 [B.3 Traceability to JSF](#page-431-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 432 [B.4 Traceability to SEI CERT C++](#page-449-0) . . . . . . . . . . . . . . . . . . . . . . . 450 [B.5 Traceability to C++ Core Guidelines](#page-461-0) . . . . . . . . . . . . . . . . . . . . 462 [B.6 Traceability to ISO 26262](#page-494-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 495

[A.1 Rules allocated to architecture](#page-384-1) . . . . . . . . . . . . . . . . . . . . . . . 385 [A.2 Rules allocated to design](#page-385-0) . . . . . . . . . . . . . . . . . . . . . . . . . 386 [A.3 Rules allocated to toolchain](#page-386-0) . . . . . . . . . . . . . . . . . . . . . . . . 387 [A.4 Rules allocated to infrastructure](#page-387-0) . . . . . . . . . . . . . . . . . . . . . . 388 [A.5 Rules allocated to analysis](#page-387-1) . . . . . . . . . . . . . . . . . . . . . . . . . 388 [A.6 Rules allocated to hardware](#page-387-2) . . . . . . . . . . . . . . . . . . . . . . . . 388 [A.7 Rules allocated to management](#page-387-3) . . . . . . . . . . . . . . . . . . . . . . 388 [A.8 Rules allocated to verification](#page-387-4) . . . . . . . . . . . . . . . . . . . . . . . 388 [A.9 Rules allocated to implementation](#page-387-5) . . . . . . . . . . . . . . . . . . . . . 388

[D Changelog](#page-508-2) 509

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

8 of 510

[D.1 Release 17-10](#page-508-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 509 [D.2 Release 18-03](#page-508-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 509 [D.3 Release 18-10](#page-509-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 510

See chapter 1. Background" in MISRA C++:2008, which is applicable for this document

This document specifies coding guidelines for the usage of the C++14 language as defined by ISO/IEC 14882:2014 [\[3\]](#page-382-1), in the safety-related and critical systems. The main application sector is automotive, but it can be used in other embedded application

This document is defined as an update of MISRA C++:2008 [\[7\]](#page-382-2). The rules that are adopted from MISRA C++ without modifications, are only referred in this document by ID and rule text, without repeating their complete contents. Therefore, MISRA C++:2008 is required prerequisite for the readers of this document. MISRA C++:2008 can be purchased over MISRA web store. The reference to the adopted MISRA C++:2008 rules is not considered as a reproduction of a part of MISRA C++:2008.

Most of the rules are automatically enforceable by static analysis. Some are partially enforceable or even non-enforceable and they need to be enforced by a manual code

Most of the rules are typical coding guidelines i.e. how to write code. However, for the sake of completeness and due to the fact that some rules are relaxed with respect to MISRA C+++:2008 (e.g. exceptions and dynamic memory is allowed), there are also some rules related to compiler toolchain and process-related rules concerning

This document is not about the style of code in a sense of naming conventions, layout or indentation. But as there are several C++ code examples, they need some form of style guide convention. Therefore, the code examples are written in a similar way like

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-8-0"></span>**1 Background**

as well.

sectors.

review.

9 of 510

e.g. analysis or testing.

the MISRA C++:2008 code examples.

<span id="page-9-0"></span>**2 The vision**

environments

Core Guidelines

improvements)

10 of 510

3. several additional rules.

are not fully covered, security is not covered.

<span id="page-9-2"></span>**2.2 Objectives of AUTOSAR C++14**

add-on on MISRA and it specifies:

3. availability of better compilers

allow to detect/handle errors earlier

<span id="page-9-1"></span>**2.1 Rationale for the production of AUTOSAR C++14**

writing this document. In the meantime, the market evolved, by:

1. substantial evolution/improvement of C++ language

Currently, no appropriate coding standards for C++14 or C++11 exist for the use in critical and safety-related software. Existing standards are incomplete, covering old C++ versions or not applicable for critical/safety-related. In particular, MISRA C++:2008 does not cover C++11/14. Therefore this document is to cover this gap.

MISRA C++:2008 is covering the C++03 language, which is 13 years old at the time of

2. more widespread use of object-oriented languages in safety-related and critical

4. availability of better testing, verification and analysis tools appropriate for C++

6. higher acceptance of object-oriented languages by safety engineers and

7. strong needs of development teams for a powerful C++ language features

5. availability of better development methodologies (e.g. continuous integration) that

8. creation of ISO 26262 safety standard, which HIC++, JSF++, CERT C++, C++

As a result, MISRA C++:2008 requires an update. This document is therefore an

2. a number of updated MISRA rules (for rules that only needed some

Moreover, at the time of writing, MISRA C++:2008 was already not complete / fully appropriate. For example, it completely disallows dynamic memory, standard libraries

This document specifies coding guidelines for the usage of the C++14 language, in the safety-related and critical environments, as an update of MISRA C++:2008, based on other leading coding standards and the research/analysis done by AUTOSAR. The

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1. which MISRA rules are obsolete and do not need to be followed

main application sector is automotive, but it can be used in other embedded application

The AUTOSAR C++14 Coding Guidelines addresses high-end embedded microcontrollers that provide efficient and full C++14 language support, on 32 and 64 bit

For the ISO 26262 clauses allocated to software architecture, unit design and implementation, the document provides an interpretation of how these clauses apply

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

micro-controllers, using POSIX or similar operating systems.

sectors.

11 of 510

specifically to C++.

See also chapter "3. Scope" in MISRA C++:2008, which is applicable for this document

This document specifies coding guidelines for the usage of the C++14 language as defined by ISO/IEC 14882:2014 [\[3\]](#page-382-1), in the safety-related and critical environments, as an update of MISRA C++:2008. The main application sector is automotive, but it can

The document is built using the MISRA C++:2008 document structure, document logic and convention and formatting. Each rule is specified using the MISRA C++:2008

Several rules from MISRA C++:2008 were adopted without modifications. See [B.1](#page-400-0) for the comparison. The adopted MISRA rules are only referenced by ID and title, without providing the full contents. The inclusion of ID and of the rule title for the adopted rules

Several other coding standards and resources are referenced in this document or used

This document allows most of C++ language features, but with detailed restrictions, as expressed by the rules. This has an important impact on the compiler toolchains, as well as other software development tools, as these tools need to provide a full support of the C++ features (as long as these features are used in accordance to the coding

The document allows in particular the usage of dynamic memory, exceptions, templates, inheritance and virtual functions. On the other side, the compiler toolchain

The explanatory summary table [3.1](#page-11-2) lists features introduced in C++11 and C++14 and it also summarizes pre-C++11 features, together with their support by the coding

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

needs to provide them correctly. In most cases, this requires a tool qualification.

1. Joint Strike Fighter Air Vehicle C++ Coding Standards [\[8\]](#page-382-3)

2. High Integrity C++ Coding Standard Version 4.0 [\[9\]](#page-382-4)

<span id="page-11-0"></span>**3 Scope**

pattern and style.

guidelines).

<span id="page-11-2"></span>standard.

12 of 510

be used in other embedded application sectors.

is considered not be a "reproduction".

as a basis of the rules in this document:

3. CERT C++ Coding Standard [\[10\]](#page-382-5)

<span id="page-11-1"></span>**3.1 Allowed features of C++ language**

4. C++ Core Guidelines [\[11\]](#page-382-6)

5. Google C++ Style Guide [\[12\]](#page-382-7)

as well.

**Category: Feature: Since: May be**

Dynamic memory management - X Floating-point arithmetic - X

Operators new and delete - X

Sized deallocation C++11 X

Namespaces - X

Fixed width integer types C++11 X

Nullptr pointer literal C++11 X

static\_cast conversion - X Lambda expressions C++11 X Binary literals C++14 X

Range-based for loops C++11 X

constexpr specifier C++11 X auto specifier C++11 X decltype specifier C++11 X Generic lambda expressions C++14 X Trailing return type syntax C++11 X

using specifier C++11 X Scoped enumerations C++11 X std::initializer\_list C++11 X

Default arguments - X

— AUTOSAR CONFIDENTIAL —

malloc and free functions - X

C-style casts - X

const\_cast conversion - X

dynamic\_cast conversion - X

reinterpret\_cast conversion - X

goto statement - X

Return type deduction C++14 X

typedef specifier - X

asm declaration - X

Variadic arguments - X

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[6.0](#page-19-1) Language independent

issues

[6.1](#page-32-0) General

[6.2](#page-36-0) Lexical conventions

[6.4](#page-67-0) Standard Conversions

[6.3](#page-53-0) Basic Concepts

[6.5](#page-73-0) Expressions

[6.6](#page-112-3) Statements

[6.7](#page-126-0) Declaration

[6.8](#page-151-0) Declarators

13 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

**used:**

**Shall not be used:**

List initialization C++11 X

Bit-fields - X

Inheritance - X

Virtual functions - X override specifier C++11 X final specifier C++11 X

Defaulted and deleted functions C++11 X Delegating constructors C++11 X Member initializer lists - X

explicit specifier - X Move semantics C++11 X

User-defined literals C++11 X Digit sequences separators ' C++14 X

Variadic templates C++11 X Variable templates C++14 X

Exceptions - X

noexcept specifier C++11 X

Static assertion C++11 X

Implementation defined behavior control (#pragma

**Table 3.1: C++14 features**

— AUTOSAR CONFIDENTIAL —

Function-try-blocks - X

Dynamic exception specification - X

Non-static data member

initializer

directive)

In the current release, the following are known limitations:

1. The rule set for parallel computing is not provided

Unions - X

Multiple inheritance - X

friend declaration - X

C++11 X

- X

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[6.9](#page-178-0) Classes

[6.10](#page-185-0) Derived Classes

[6.11](#page-196-0) Member Access Control

[6.12](#page-200-0) Special Member Functions

[6.13](#page-231-0) Overloading

[6.14](#page-245-0) Templates

[6.15](#page-257-0) Exception Handling

[6.16](#page-317-0) Preprocessing Directives

<span id="page-13-0"></span>**3.2 Limitations**

14 of 510

2. The rule set for security (as long as it is not common to critical software or safety-

4. All remaining non-analyzed rules from CERT and HIC++ are concurrency/security

5. The traceability to C++ Core Guidelines contains some non-analyzed rules

If the user of this document uses parallel computing, C++ standard libraries or develops security-related software, then they are responsible to apply their own guidelines for

Further analysis of the following rules will be made for a future release: [A2-10-1,](#page-43-0) [A5-](#page-92-0) [1-8,](#page-92-0) [A7-1-3,](#page-128-0) [A7-1-5,](#page-130-0) [A12-1-1,](#page-205-0) [A12-1-2,](#page-206-0) [A12-1-3,](#page-208-0) [A12-4-1,](#page-212-0) [A12-4-2,](#page-213-0) [A13-5-3,](#page-240-0) [A14-7-1,](#page-252-0)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3. The rule set for C++ standard libraries is partial (incomplete)

The limitations will be addressed in future versions of this document.

[A16-0-1,](#page-317-1) [A16-2-2,](#page-321-0) [A16-7-1,](#page-325-0) [A17-1-1,](#page-327-0) [A18-9-2,](#page-356-0) [A27-0-2,](#page-379-0) [A27-0-4.](#page-0-0)

related software) is not provided

related

these topics.

15 of 510

See chapter "4. Using MISRA C++" in MISRA C++:2008, which is applicable for this

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-15-0"></span>**4 Using AUTOSAR C++14**

document as well.

16 of 510

<span id="page-16-0"></span>**5 Introduction to the rules**

the rules are of two types from this perspective:

<span id="page-16-3"></span>**5.1.2 Rule classification according to obligation level**

The rules are classified according to obligation level:

is considered appropriate.

a manual code review.

manual code review or other tools.

by means of manual activities like review, analyses.

analysis.

17 of 510

<span id="page-16-2"></span>**5.1.1 Rule classification according to compatibility with MISRA**

The rules in this document are defined as a "delta" to MISRA C++:2008. Therefore,

• required: These are mandatory requirements placed on the code. C++ code that is claimed to conform to AUTOSAR C++14 shall comply with every "Required"

• advisory: These are requirements placed on the code that should normally be followed. However they do not have the mandatory status of "Required" rules. Note that the status of "Advisory" does not mean that these items can be ignored, but that they should be followed as far as is reasonably practical. Formal deviations are not necessary for "Advisory" rules, but may be raised if it

rule. Formal deviations must be raised where this is not the case.

<span id="page-16-4"></span>**5.1.3 Rule classification according to enforcement by static analysis**

The rules are classified according to enforcement by static code analysis tools:

• automated: These are rules that are automatically enforceable by means of static

• partially automated: These are the rules that can be supported by static code analysis, e.g. by heuristic or by covering some error scenarios, as a support for

• non-automated: These are the rules where the static analysis cannot provide any reasonable support by a static code analysis and they require other means, e.g.

Most of the rules are automatically enforceable by a static analysis. A static code analysis tool that claims a full compliance to this standard shall fully check all "enforceable static analysis" rules and it shall check the rules that are "partially

The compliance to all rules that are not "enforceable by static analysis" shall be ensured

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

enforceable by static analysis" to the extent that is possible/reasonable.

<span id="page-16-1"></span>**5.1 Rule classification**

<span id="page-17-0"></span>**5.1.4 Rule classification according to allocated target**

project (code and to software design and architecture).

• implementation: These are the rules that apply to the implementation of the

• verification: These are the rules that apply to the verification activities (e.g. code

• toolchain: These are the rules that apply to the toolchain (preprocessor, compiler,

• infrastructure: These are the rules that apply to the operating system and the

The rules are organized in chapter [6,](#page-19-0) similar to the structure of ISO/IEC 14882:2014 document. In addition, rules that do not fit to this structure are defined in chapter [6.0.](#page-19-1)

Some rules contain an Exception section that lists one or more exceptional conditions under which the rule need not be followed. These exceptions effectively modify the

There are a few cases within this document where rules are partially overlapping

Firstly, this approach brings often more clarity and completeness. Secondly, it is because several redundant rules are reused from MISRA C++:2008. Third, it may be that the developer chooses to raise a deviation against one of the partially overlapping

For example, goto statement is prohibited by rule [A6-6-1](#page-124-0) and the usage of goto is restricted by rules [M6-6-1](#page-126-2) and [M6-6-2](#page-126-2) that are overlapping to [A6-6-1.](#page-124-0) So if the developer decides to deviate from [A6-6-1,](#page-124-0) they can still comply to [M6-6-1](#page-126-2) and [M6-6-2.](#page-126-2)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Finally, the rules are classified according to the target:

review, analysis, testing).

linker, compiler libraries).

<span id="page-17-1"></span>**5.2 Organization of rules**

<span id="page-17-2"></span>**5.3 Exceptions to the rules**

<span id="page-17-3"></span>**5.4 Redundancy in the rules**

(redundant). This is intentional.

rules, but not against others.

hardware.

headline rule.

18 of 510

The individual rules are presented in the format similar to the format of MISRA

In this document release, references to C++ Language Standard are not provided.

While the majority of rules can be applied within a single translation unit, all rules shall

In general, the intent is that all the rules shall be applied to templates. However, some

Unless otherwise specified, all rules shall apply to implicitly-declared or implicitlydefined special member functions (e.g. default constructor, copy constructor, copy

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-18-0"></span>**5.5 Presentation of rules**

<span id="page-18-2"></span>**5.7 Scope of rules**

<span id="page-18-1"></span>**5.6 Understanding the issue references**

be applied with the widest possible interpretation.

rules are only meaningful for instantiated templates.

assignment operator and destructor).

C++:2008.

19 of 510

<span id="page-19-0"></span>**6 AUTOSAR C++14 coding rules**

**Rule M0-1-1 (required, implementation, automated)**

**Rule M0-1-2 (required, implementation, automated)**

**Rule M0-1-3 (required, implementation, automated)**

**Rule M0-1-4 (required, implementation, automated)**

**Rule A0-1-1 (required, implementation, automated)**

**values that are not subsequently used.**

**A project shall not contain unused variables.**

Note: A path can also be infeasible because of a call to constexpr function which returned value, known statically, will never fulfill the condition of a condition statement.

**A project shall not contain non-volatile POD variables having only one use.**

**A project shall not contain instances of non-volatile variables being given**

Known as a DU dataflow anomaly, this is a process whereby there is a data flow in which a variable is given a value that is not subsequently used. At best this is inefficient,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**A project shall not contain infeasible paths.**

**A project shall not contain unreachable code.**

<span id="page-19-1"></span>**6.0 Language independent issues**

<span id="page-19-2"></span>**6.0.1 Unnecessary constructs**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rationale**

20 of 510

This chapter contains the specification of AUTOSAR C++14 coding rules.

but may indicate a genuine problem. Often the presence of these constructs is due to

the wrong choice of statement aggregates such as loops.

std::uint8\_t Fn1(std::uint8\_t param) noexcept

Loop control variables (see Section 6.6.5) are exempt from this rule.

//% \$Id: A0-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

0}; // Non-compliant - DU data flow anomaly; Variable defined,

 std::int8\_t x{10U}; // Compliant - variable defined and will be used std::int8\_t y{20U}; // Compliant - variable defined and will be used

x = 0; // Non-compliant - DU data flow anomaly; Variable defined, but x is

y = 0; // Non-compliant - DU data flow anomaly; Variable defined, but y is

1}; // Compliant - variable defined, and will be used in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// However, scope of x variable could be reduced

std::int16\_t result = x + y; // x and y variables used

// not subsequently used and goes out of scope

// not subsequently used and goes out of scope

std::int32\_t Fn3(std::int32\_t param) noexcept

// one of the branches

std::int32\_t Fn4(std::int32\_t param) noexcept

See: [DU-Anomaly](#page-505-0).

**Exception**

**Example**

{

{

 } else {

 } }

{

}

{

{

}

}

 #include <array> #include <cstdint>

std::int32\_t x{

if (param > 0)

return 1;

return 0;

return result;

if (param > 20)

return x;

return 0;

21 of 510

std::int32\_t x{param +

// but not used

std::int32\_t Fn2() noexcept

{

{

}

{

 } else {

 } }

{

<span id="page-21-0"></span> } }

**See also**

**Rationale**

operators.

22 of 510

{

std::int32\_t x{param +

if (param > 20)

return x;

return 0;

void Fn5() noexcept

std::int8\_t x{0};

arr[i] = arr[x];

// not be used

arr.fill(1);

return x + 1;

else if (param > 10)

// some of the branches

std::array<std::int32\_t, 100> arr{};

constexpr std::uint8\_t limit{100U};

// defined and not used

// final loop, value of i defined will

**overloaded operator shall be used.**

1}; // Compliant - variable defined, and will be used in

for (std::uint8\_t i{0U}; i < limit; ++i) // Compliant by exception - on the

++x; // Non-compliant - DU data flow anomaly on the final loop, value

variables being given values that are never subsequently used.

**Rule A0-1-2 (required, implementation, automated)**

warning that incorrect assumptions about the process were made.

• MISRAC++2008: 0-1-6 A project shall not contain instances of non-volatile

**The value returned by a function having a non-void return type that is not an**

A called function may provide essential information about its process status and result through return statement. Calling a function without using the return value should be a

Overloaded operators are excluded, as they should behave in the same way as built-in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

The return value of a function call may be discarded by use of a static\_cast<void> cast,

<sup>1</sup> // \$Id: A0-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

so intentions of a programmer are explicitly stated.

<sup>11</sup> std::uint8\_t x = Fn1(); // Compliant <sup>12</sup> Fn1(); // Non-compliant

<sup>13</sup> static\_cast<void>(Fn1()); // Compliant by exception

**Rule M0-1-8 (required, implementation, automated)**

**Rule M0-1-9 (required, implementation, automated)**

<sup>17</sup> std::vector<std::int8\_t> v{0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5}; <sup>18</sup> std::unique(v.begin(), v.end()); // Non-compliant <sup>19</sup> v.erase(std::unique(v.begin(), v.end()), v.end()); // Compliant

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 0-1-7 The value returned by a function having a non-

• HIC++ v4.0 [\[9\]](#page-382-4): [17.5.1 Do not ignore the result of std::remove, std::remove\\_if or](http://www.codingstandard.com/section/17-5-algorithms-library/)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 181: Redundant explicit casts will not be used.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

void return type that is not an overloaded operator shall always be used.

**All functions with void return type shall have external side effect(s).**

**Exception**

**Example**

<sup>7</sup> return 0U;

<sup>9</sup> void Fn2() noexcept

<sup>6</sup> {

<sup>8</sup> }

<sup>10</sup> {

<sup>14</sup> }

<sup>16</sup> {

<span id="page-22-0"></span><sup>20</sup> }

<sup>15</sup> void Fn3()

**See also**

[std::unique.](http://www.codingstandard.com/section/17-5-algorithms-library/)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**See also**

23 of 510

**There shall be no dead code.**

<sup>2</sup> #include <algorithm> <sup>3</sup> #include <cstdint> <sup>4</sup> #include <vector>

<sup>5</sup> std::uint8\_t Fn1() noexcept

**Rule M0-1-10 (advisory, implementation, automated) Every defined function should be called at least once.**

[M0-1-1](#page-19-2) detects all unreachable code occurrences.

[M0-1-1](#page-19-2) detects all unreachable code occurrences.

<sup>1</sup> //% \$Id: A0-1-3.cpp 291350 2017-10-17 14:31:34Z jan.babst \$

<sup>9</sup> void F2() // Non-compliant, defined function never used

<sup>18</sup> void M1(std::int32\_t i) // Compliant, member function is used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A0-1-3 (required, implementation, automated)**

**internal linkage, or private member function shall be used.**

Note: This rule enforces developers to statically and explicitly use every function in the source code. A function does not necessarily need to be called at run-time. Rule

**Every function defined in an anonymous namespace, or static function with**

Functions which are not callable from outside the compilation unit in which they are defined, or from outside the class implementation to which they pertain, and which are not used may be symptomatic of serious problems, such as poor software design or

This rule enforces developers to statically and explicitly use every such function in the source code. A function does not necessarily need to be called at run-time. Rule

Note that this rule applies equally to static and non-static private member functions.

See MISRA C++ 2008 [\[7\]](#page-382-2)

missing paths in flow control.

<sup>3</sup> static void F1() // Compliant

**Rationale**

**Example**

<sup>7</sup> namespace

<sup>4</sup> { <sup>5</sup> } 6

<sup>8</sup> {

<sup>10</sup> { <sup>11</sup> } <sup>12</sup> } 13

<sup>15</sup> {

<sup>14</sup> class C

<sup>19</sup> {

<sup>21</sup> }

<sup>16</sup> public:

<sup>17</sup> C() : x(0) {}

<sup>20</sup> x = i;

24 of 510

<sup>2</sup> #include <cstdint>

void M2(std::int32\_t i,

x = (i > j) ? i : j;

{

}

{

}

{

 } };

 F1(); C c; c.M1(1); return 0;

**See also**

**Rationale**

**Example**

25 of 510

mismatched parameter lists.

SFINAE and concept compliance.

once.

{

<span id="page-24-0"></span>}

protected:

x = j;

x = j;

 std::int32\_t x; void M1PrivateImpl(

int main(int, char\*\*)

private:

// as public

std::int32\_t j) // Compliant, never used but declared

// as protected

**Rule A0-1-4 (required, implementation, automated)**

void M1ProtectedImpl(std::int32\_t j) // Compliant, never used but declared

std::int32\_t j) // Non-compliant, private member function never used

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 0-1-10 Every defined function shall be called at least

• HIC++ v4.0 [\[9\]](#page-382-4): 1.2.2 Ensure that no expression or sub-expression is redundant.

Unused named parameters are often a result of a design changes and can lead to

Note: This rule does not apply to unnamed parameters, as they are widely used in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**There shall be no unused named parameters in non-virtual functions.**

//% \$Id: A0-1-4.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

constexpr static console\_t console = console\_t();

void init(file\_t, const std::string& prefix);

void Logger::init(file\_t, const std::string& prefix)

//initialization for a file logger for a given prefix path

struct WriteMessagePolicy final : public MessagePolicy { };

template <typename T, typename Policy = MessagePolicy>

parameter is not derived from MessagePolicy");

template <typename T> struct is\_mutable : std::false\_type {};

template <> struct is\_mutable<WriteMessagePolicy> : std::true\_type {};

static\_assert(std::is\_base\_of<MessagePolicy, Policy>::value == true, "Given

void set(T&& u, typename std::enable\_if<is\_mutable<Policy>::value, U>::type\*

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constexpr static file\_t file = file\_t();

 }; 

{

}

{

 } 

{

public:

{

}

//Logger.cpp

//Message.h

class Message

= 0)

v = u;

26 of 510

{

public:

 #include <type\_traits> #include <string>

 struct console\_t {}; struct file\_t {};

void init(console\_t);

void Logger::init(console\_t)

struct MessagePolicy {};

using value\_type = T;

template<typename U = void>

//initialization for a console logger

 //Logger.hpp class Logger

private:

 }; 

{

<span id="page-26-0"></span>}

value\_type v;

Logger log;

return 0;

**See also**

**Rationale**

**Example**

 #include <cstdint> #include <vector>

 //Compressor.h class Compressor

{

public:

private:

27 of 510

int main(int, char\*\*)

log.init(Logger::console);

Message<uint8\_t> read;

write.set(uint8\_t(12));

mismatched parameter lists.

log.init(Logger::file, std::string("/tmp/"));

Message<uint8\_t, WriteMessagePolicy> write;

//read.set(uint8\_t(12)); Compilation error

**Rule A0-1-5 (required, implementation, automated)**

**virtual function and all the functions that override it.**

some subclasses may need additional parameters.

using raw\_memory\_type = std::vector<uint8\_t>;

• C++ Core Guidelines [\[11\]](#page-382-6): F.9: [Unused parameters should be unnamed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unused)

**There shall be no unused named parameters in the set of parameters for a**

Unused named parameters are often a result of a design changes and can lead to

Note: This rule does not apply to unnamed parameters, as overridden methods for

//% \$Id: A0-1-5.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

raw\_memory\_type Compress(const raw\_memory\_type& in, uint8\_t ratio);

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

virtual raw\_memory\_type \_\_Compress(const raw\_memory\_type& in, uint8\_t ratio)

raw\_memory\_type \_\_Compress(const raw\_memory\_type& in, uint8\_t ratio) override

JPEGCompressor::raw\_memory\_type JPEGCompressor::\_\_Compress(const raw\_memory\_type&

raw\_memory\_type \_\_Compress(const raw\_memory\_type& in, uint8\_t) override;

HuffmanCompressor::raw\_memory\_type HuffmanCompressor::\_\_Compress(const

//Huffman compression, no ratio parameter available in the algorithm

• C++ Core Guidelines [\[11\]](#page-382-6): F.9: [Unused parameters should be unnamed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unused)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Compressor::raw\_memory\_type Compressor::Compress(const raw\_memory\_type& in,

= 0;

//Compressor.cpp

//JPEGCompressor.h

//JPEGCompressor.cpp

return ret;

raw\_memory\_type ret;

//HuffmanCompressor.h

//JPEGCompressor.cpp

return ret;

**See also**

28 of 510

raw\_memory\_type ret;

in, uint8\_t ratio)

//jpeg compression, ratio used

class HuffmanCompressor : public Compressor

raw\_memory\_type& in, uint8\_t)

uint8\_t ratio)

return \_\_Compress(in, ratio);

class JPEGCompressor : public Compressor

 }; 

{

 } 

{

 }; 

{

 } 

{

 }; 

{

}

private:

private:

;

**Rule A0-1-6 (advisory, implementation, automated) There should be no unused type declarations.**

Unused type declarations make code unnecessary more complex and complicate

review process. Unused types can be redundant or be unused by mistake.

Note: Libraries development require introduction new types not used internally.

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 0-1-5 reclassified from required to advisory.

**Rule M0-3-1 (required, implementation / verification, non-automated)**

**of: (a) static analysis tools/techniques; (b) dynamic analysis**

**Minimization of run-time failures shall be ensured by the use of at least one**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**tools/techniques; (c) explicit coding of checks to handle run-time faults.**

**Rule M0-2-1 (required, implementation, automated)**

**An object shall not be assigned to an overlapping object.**

**Rationale**

**Example**

<sup>7</sup> return 0U;

**See also**

<span id="page-28-0"></span>**6.0.2 Storage**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-28-1"></span>**6.0.3 Runtime failures**

See MISRA C++ 2008 [\[7\]](#page-382-2)

29 of 510

3

<sup>5</sup> {

<sup>8</sup> }

<sup>1</sup> // \$Id: A0-1-6.cpp\$ <sup>2</sup> #include <cstdint>

<sup>4</sup> std::uint32\_t Fn() noexcept

<sup>6</sup> using LocalUIntPtr = std::uint32\_t\*;

**Rule M0-3-2 (required, implementation, non-automated)**

**Rule M0-4-1 (required, implementation, non-automated)**

**Rule M0-4-2 (required, implementation, non-automated) Use of floating-point arithmetic shall be documented.**

<sup>1</sup> //% \$Id: A0-4-1.cpp 271389 2017-03-21 14:41:05Z piotr.tanski \$

<sup>5</sup> "Type float does not comply with IEEE 754 single precision format");

**Rule A0-4-1 (required, infrastructure / toolchain, non-automated) Floating-point implementation shall comply with IEEE 754 standard.**

Floating-point arithmetic has a range of problems associated with it. Some of these can be overcome by using an implementation that conforms to IEEE 754 (IEEE Standard

Note that the rule implies that toolchain, hardware, C++ Standard Library and C++ built-in types (i.e. float, double) will provide full compliance to IEEE 754 standard in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Use of scaled-integer or fixed-point arithmetic shall be documented.**

**tested.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

for Floating-Point Arithmetic).

Also, see: [A0-4-2.](#page-30-0)

<sup>2</sup> #include <limits> <sup>3</sup> static\_assert(

<sup>6</sup> static\_assert(

30 of 510

**Example**

order to use floating-points in the project.

<sup>4</sup> std::numeric\_limits<float>::is\_iec559,

**Rationale**

<span id="page-29-0"></span>**6.0.4 Arithmetic**

is described in chapter [6.15.](#page-257-0)

**If a function generates error information, then that error information shall be**

Note: This rule does not cover exceptions due to different behavior. Exception handling

<sup>7</sup> std::numeric\_limits<float>::digits == 24,

<sup>11</sup> std::numeric\_limits<double>::is\_iec559,

<span id="page-30-0"></span><sup>14</sup> std::numeric\_limits<double>::digits == 53,

with a defined floating-point standard.

**Type long double shall not be used.**

The width of long double type can be either:

as much precision as type double does, or

[Extended-Precision-Format](#page-505-1)), or

<sup>4</sup> float f1{0.1F}; // Compliant <sup>5</sup> double f2{0.1}; // Compliant <sup>6</sup> long double f3{0.1L}; // Non-compliant

comply with a defined floating point standard.

**Rule A0-4-2 (required, implementation, automated)**

9

<sup>10</sup> static\_assert(

<sup>13</sup> static\_assert(

**See also**

**Rationale**

defined.

**Example**

**See also**

31 of 510

• none

<sup>3</sup> {

<span id="page-30-1"></span><sup>7</sup> }

<sup>2</sup> void Fn() noexcept

<sup>8</sup> "Type float does not comply with IEEE 754 single precision format");

<sup>12</sup> "type double does not comply with IEEE 754 double precision format");

<sup>15</sup> "Type double does not comply with IEEE 754 double precision format");

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 0-4-3 Floating-point implementations shall comply

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 146 Floating point implementations shall

The width of long double type, and therefore width of the significand, is implementation-

• 64 bits, as the C++14 Language Standard allows long double to provide at least

• 80 bits, as the IEEE 754 standard allows extended precision formats (see:

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• 128 bits, as the IEEE 754 standard defines quadruple precision format

<sup>1</sup> //% \$Id: A0-4-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A0-4-3 (required, toolchain, automated)**

operator as it is defined in terms of integer division.

14882:2014 C++ Language Standard.

the C++17 behavior even when operated in C++14 mode.

chosen compiler shall be determined and documented.

**Rule A0-4-4 (required, implementation, partially automated)**

• C++ Core Guidelines [\[11\]](#page-382-6): F.46: [int is the return type for main\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-main)

**Range, domain and pole errors shall be checked when using math**

strictly follow the ISO/IEC 14882:2014 C++ Language Standard.

**C++14 Language Standard.**

**Rationale**

**Example**

syntax.

**See also**

**functions.**

**Rationale**

specifically:

32 of 510

definition

**The implementations in the chosen compiler shall strictly comply with the**

It is important to determine whether implementations provided by the chosen compiler

Since the ISO/IEC 14882:2014 C++ Language Standard, the integer division and modulo operator results are no longer implementation-defined. The sentence "if both operands are nonnegative then the remainder is nonnegative; if not, the sign of the remainder is implementation-defined" from ISO/IEC 14882:2003 is no longer present in the standard since ISO/IEC 14882:2011. Note that this rule also covers the modulo

Deducing the type of an auto variable initialized using auto x{<value>} is implemented differently depending on the language standard. In C++11 and C++14, x will be a std::initializer\_list, whereas in C++17, x will be a type deduced from the specified <value>. Furthermore, some compilers may already implement

Note: Rule [A8-5-3](#page-175-0) forbids initializing an auto variable with the curly braces ({})

Other features provided by the chosen compiler also should follow the ISO/IEC

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 1-0-3 The implementation of integer division in the

The C Standard defines the following types of error related to math functions

• pole error – for finite input arguments a function gives an exact infinite result

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• domain error – input arguments are outside a domain of a mathematical function

• range error – a result of a mathematical function cannot be represented by the

Domain and pole errors require that bounds are checked for input parameters before calling a mathematical function. Range errors in most cases cannot be prevented, as their occurrence mostly depend on the implementation of floating-point numbers (see

Checking for range errors for multi-threaded applications require that floating-point

<sup>1</sup> //% \$Id: A0-4-4.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

return type limitations

exception state is in a per-thread basis.

<sup>8</sup> //non-compliant, domain error for negative values

[A0-4-1\)](#page-29-0).

**Example**

<sup>3</sup> #include <cmath> <sup>4</sup> #include <cfenv>

<sup>6</sup> float Foo(float val)

<sup>12</sup> float Bar(float val)

<sup>14</sup> //non-compliant

<sup>21</sup> bool DetectRangeErr()

<sup>9</sup> return std::sqrt(val);

<sup>15</sup> //domain error for val < 0 <sup>16</sup> //pole error for val==0 <sup>17</sup> return std::log(val);

<sup>20</sup> // \return true, if a range error occurred

[range errors in math functions](https://wiki.sei.cmu.edu/confluence/display/c/FLP32-C.+Prevent+or+detect+domain+and+range+errors+in+math+functions)

<sup>23</sup> return ((math\_errhandling & MATH\_ERREXCEPT) &&

<sup>24</sup> (fetestexcept(FE\_INEXACT | FE\_OVERFLOW | FE\_UNDERFLOW) != 0));

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): FLP32-C: [Prevent or detect domain and](https://wiki.sei.cmu.edu/confluence/display/c/FLP32-C.+Prevent+or+detect+domain+and+range+errors+in+math+functions)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2

5

<sup>7</sup> {

<sup>10</sup> } 11

<sup>13</sup> {

<sup>18</sup> } 19

<sup>22</sup> {

<sup>25</sup> }

**See also**

<span id="page-32-0"></span>**6.1 General**

<span id="page-32-1"></span>**6.1.1 Scope**

33 of 510

**Rule A1-1-1 (required, implementation, automated)**

development that is required by ISO 26262 standard [\[6\]](#page-382-8).

**and shall not use deprecated features.**

**Rationale**

14822:2014 standard.

"Compatibility features".

<sup>6</sup> std::int32\_t\* a = nullptr;

<sup>11</sup> a = new std::int32\_t[i];

C++".

**Example**

<sup>5</sup> {

<sup>10</sup> {

<sup>13</sup> }

<sup>20</sup> {

<span id="page-33-0"></span><sup>23</sup> } <sup>24</sup> }

**See also**

34 of 510

<sup>12</sup> // ...

<sup>16</sup> // extension <sup>17</sup> catch (

<sup>21</sup> delete[] a; <sup>22</sup> a = nullptr;

7

14

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept> <sup>4</sup> void F(std::int32\_t i)

**All code shall conform to ISO/IEC 14882:2014 - Programming Language C++**

The current version of the C++ language is as defined by the ISO International Standard ISO/IEC 14822:2014(E) "Information technology - Programming languages -

The C++14 is the improved version of the C++11. It is also "the state of the art" of C++

Any reference in this document to "C++ Language Standard" refers to the ISO/IEC

Note that all of the deprecated features of C++ Language Standard are defined in ISO/IEC 14882:2014 - Programming Language C++ Annexes C "Compatibility" and D

<sup>1</sup> //% \$Id: A1-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> // \_\_try // Non-compliant - \_\_try is a part of Visual Studio extension <sup>9</sup> try // Compliant - try keyword is a part of C++ Language Standard

<sup>15</sup> // \_\_finally // Non-compliant - \_\_finally is a part of Visual Studio

<sup>19</sup> // finally block, only try and catch blocks

C++ Standard Incorporating Technical Corrigendum 1"

<sup>18</sup> std::exception&) // Compliant - C++ Language Standard does not define

• MISRA C++ 2008 [\[7\]](#page-382-2): 1-0-1 All code shall conform to ISO/IEC 14882:2003 "The

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

• JSF December 2005 [\[8\]](#page-382-3): 4.4.1 All code shall conform to ISO/IEC 14882:2002(E)

• HIC++ v4.0 [\[9\]](#page-382-4): [1.1.1 Ensure that code complies with the 2011 ISO C++](http://www.codingstandard.com/section/1-1-implementation-compliance/)

• HIC++ v4.0 [\[9\]](#page-382-4): [1.3.4 Do not use deprecated STL library features.](http://www.codingstandard.com/rule/1-3-4-do-not-use-deprecated-stl-library-features/)

**Multiple compilers shall only be used if they have a common, defined**

**Rule A1-1-2 (required, implementation / toolchain, non-automated)**

**A warning level of the compilation process shall be set in compliance with**

If compiler enables the high warning level, then it is able to generate useful warning messages that point out potential run-time problems during compilation time. The

Also, note that enabling the highest compiler warning level may produce numerous useless messages during compile time. It is important that the valid warning level for

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 218 Compiler warning levels will be set in

**An optimization option that disregards strict standard compliance shall not**

Enabling optimizations that disregard compliance with the C++ Language Standard may create an output program that should strictly comply to the standard no longer

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

information can be used to resolve certain errors before they occur at run-time.

**Rule M1-0-2 (required, toolchain, non-automated)**

Note that it is common practice to turn warnings into errors.

**Rule A1-1-3 (required, toolchain, non-automated)**

the specific compiler is established in the project.

compliance with project policies.

**be turned on in the chosen compiler.**

standard C++.

See MISRA C++ 2008 [\[7\]](#page-382-2)

**project policies.**

**Rationale**

**See also**

**Rationale**

valid.

**See also**

35 of 510

• none

**interface.**

[Language Standard.](http://www.codingstandard.com/section/1-1-implementation-compliance/)

<span id="page-35-0"></span>**6.1.2 Normative references**

**Rationale**

**Example**

**See also**

36 of 510

**Rule A1-2-1 (required, toolchain, non-automated)**

thus allowing to reduce the Tool Confidence Level:

4. Diversity at the level of operating system

1. Evaluation of the tool development process

derived from the C++ language specification

**comply with defined boundaries of code metrics.**

3. Usage of diverse compilers or compilation options

at several levels (e.g. unit testing, integration testing)

• ISO 26262-8 [\[6\]](#page-382-8): 11 Confidence in the use of software tools.

**Rule A1-4-1 (required, implementation / verification, non-automated) Code metrics and their valid boundaries shall be defined and code shall**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

(e.g. two micro-controllers)

a project), see table 4 in ISO 26262-8:

<span id="page-35-1"></span>**6.1.4 Implementation compliance**

**When using a compiler toolchain (including preprocessor, compiler itself, linker, C++ standard libraries) in safety-related software, the tool confidence level (TCL) shall be determined. In case of TCL2 or TCL3, the compiler shall undergo a "Qualification of a software tool", as per ISO 26262-8.11.4.6 [\[6\]](#page-382-8).**

Vulnerabilities and errors in the compiler toolchain impact the binary that is built.

The following mechanisms could help to increase the Tool error Detection (TD) and

1. Achievement of MC/DC code coverage on generated project assembly code

2. Diverse implementation of safety requirements at software or even at system level

5. Extensive testing (e.g. equivalence class testing, boundary value testing), testing

Note that in most automotive applications, the compiler is evaluated TCL3 or TCL2. In case of TCL2 or TCL3, the following are typically performed (by compiler vendor or by

2. Validation of the software tool, by performing automatic compiler tests that are

Code metrics that concern i.e. project's structure, function's complexity and size of a source code shall be defined at the project level. It is also important to determine valid

Source code metrics needs to be measured for the project and comply with defined boundaries. This gives valuable information whether the source code is complex,

• HIC++ v4.0 [\[9\]](#page-382-4): [8.3.1 Do not write functions with an excessive McCabe](http://www.codingstandard.com/rule/8-3-1-do-not-write-functions-with-an-excessive-mccabe-cyclomatic-complexity/)

• HIC++ v4.0 [\[9\]](#page-382-4): [8.3.2 Do not write functions with a high static program path count.](http://www.codingstandard.com/rule/8-3-2-do-not-write-functions-with-a-high-static-program-path-count/)

• HIC++ v4.0 [\[9\]](#page-382-4): [8.2.2 Do not declare functions with an excessive number of](http://www.codingstandard.com/rule/8-2-2-do-not-declare-functions-with-an-excessive-number-of-parameters/)

Compiler warnings provide the earliest tool-supported indication of potential problems

Note: Compiler warnings should be turned on to a level matching (as far as possible) the rules in this document, in particular [A1-1-1.](#page-32-1) A possible enforcement of this rule is

**Rule A2-3-1 (required, architecture / design / implementation, automated) Only those characters specified in the C++ Language Standard basic source**

"The basic source character set consists of 96 characters: the space character, the control characters representing horizontal tab, vertical tab, form feed, and new-line,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

boundaries for each metric to define objectives of the measurement.

**Rule A1-4-3 (advisory, implementation, automated) All code should compile free of compiler warnings.**

in source code. Developers should not ignore compiler warnings.

**character set shall be used in the source code.**

**Rationale**

**See also**

**Rationale**

**See also**

**Rationale**

37 of 510

maintainable and efficient.

[parameters.](http://www.codingstandard.com/rule/8-2-2-do-not-declare-functions-with-an-excessive-number-of-parameters/)

[Cyclomatic Complexity.](http://www.codingstandard.com/rule/8-3-1-do-not-write-functions-with-an-excessive-mccabe-cyclomatic-complexity/)

to turn compiler warnings into errors.

• [A1-1-1](#page-32-1) in section [6.1.1](#page-32-1)

<span id="page-36-0"></span>**6.2 Lexical conventions**

<span id="page-36-1"></span>**6.2.3 Character sets**

plus the following 91 graphical characters: a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z 0 1 2 3 4 5 6 7 8 9 \_ { } [ ] # (

It is permitted to use other characters inside the text of a wide string and a UTF-8

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 9: Only those characters specified in the C++

Trigraphs are denoted to be a sequence of 2 question marks followed by a specified third character (e.g. ??' represents a ~character. They can cause accidental confusion

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

It is also permitted to use a character @ inside comments. See rule [A2-7-3.](#page-40-0)

<sup>1</sup> // \$Id: A2-3-1.cpp 307578 2018-02-14 14:46:20Z michal.szczepankiewicz \$

) < > % : ; . ? \* + - / ^ & | ~ ! =, \ " '

<sup>6</sup> std::int32\_t sum = 0; // Compliant

<sup>8</sup> // sum += £\_value; // Non-compliant

<sup>7</sup> // std::int32\_t £\_value = 10; // Non-compliant

basic source character set will be used.

**Rule A2-5-1 (required, implementation, automated)**

The Trigraphs are: ??=, ??/, ??', ??(, ??), ??!, ??<, ??>, ??-.

<sup>1</sup> //% \$Id: A2-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> // Variable sum stores £ pounds // Non-compliant

" [C++ Language Standard [\[3\]](#page-382-1)]

**Exception**

**Example**

**See also**

**Rationale**

**Example**

<sup>3</sup> void Fn1()

38 of 510

<sup>4</sup> {

<sup>2</sup> #include <iostream>

<span id="page-37-0"></span>**6.2.5 Alternative tokens**

**Trigraphs shall not be used.**

with other uses of two question marks.

3

<sup>5</sup> {

<sup>10</sup> }

<sup>2</sup> #include <cstdint>

<sup>4</sup> void Fn() noexcept

encoded string literal.

<sup>5</sup> std::cout << "Enter date ??/??/??"; // Non-compliant, ??/??/?? becomes \\??

• MISRA C++2008: Rule 2-3-1 (Required) Trigraphs shall not be used.

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 11 Trigraphs will not be used.

<sup>1</sup> //% \$Id: A2-5-2.cpp 305382 2018-01-26 06:32:15Z michal.szczepankiewicz \$

• MISRA C++ 2008 [\[7\]](#page-382-2): advisory 2-5-1 Digraphs should not be used.

• HIC++ v4.0 [\[9\]](#page-382-4): 2.2.1 Do not use digraphs or trigraphs.

• JSF December 2005 [\[8\]](#page-382-3): 4.4.1 AV Rule 12 The following digraphs will not be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[9\]](#page-382-4): 2.2.1 Do not use digraphs or trigraphs.

**Rule A2-5-2 (required, implementation, automated)**

The use of digraphs may not meet developer expectations.

<sup>11</sup> void Fn2(A\* a[10]) // Compliant, equivalent to the above

**Digraphs shall not be used.**

The digraphs are: <%, %>, <:, :>, %:, %:%:.

<sup>7</sup> // void fn1(A\* a<:10:>) // Non-compliant

<sup>6</sup> // after trigraph translation

<sup>10</sup> std::cout << "Enter date dd/mm/yy"; // Compliant

<sup>7</sup> }

<sup>9</sup> {

<span id="page-38-0"></span><sup>11</sup> }

<sup>8</sup> void Fn2()

**See also**

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>5</sup> void F2() {}

<sup>9</sup> // a<:0:>->f2();

<sup>13</sup> a[0]->F2();

used.

**See also**

39 of 510

<sup>3</sup> {

<sup>6</sup> };

<sup>8</sup> // <%

<sup>10</sup> // %>

<sup>12</sup> {

<sup>14</sup> }

<span id="page-39-0"></span>**6.2.7 Comments**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rationale**

**Example**

<sup>2</sup> #include <cstdint> <sup>3</sup> void Fn() noexcept

<sup>5</sup> std::int8\_t idx = 0;

<sup>9</sup> constexpr std::int8\_t limit = 10;

<sup>10</sup> for (; idx <= limit; ++idx)

out.

<sup>4</sup> {

8

<sup>11</sup> {

<span id="page-39-1"></span><sup>13</sup> } <sup>14</sup> }

<sup>12</sup> // ...

**See also**

**Rationale**

40 of 510

• none

**Rule M2-7-1 (required, implementation, automated)**

**Rule A2-7-1 (required, implementation, automated)**

**The character sequence /\* shall not be used within a C-style comment.**

**The character \ shall not occur as a last character of a C++ comment.**

<sup>1</sup> // \$Id: A2-7-1.cpp 305382 2018-01-26 06:32:15Z michal.szczepankiewicz \$

<sup>6</sup> // Incrementing idx before the loop starts // Requirement X.X.X \\

character occurrence in the end of C++ comment

**Rule A2-7-2 (required, implementation, non-automated)**

**Sections of code shall not be "commented out".**

which may lead to confusion while maintaining the code.

<sup>7</sup> ++idx; // Non-compliant - ++idx was unexpectedly commented-out because of \

Comments, using both C-style and C++ comments, should only be used to explain aspect of the source code. Code that is commented-out may become out of date,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

If the last character in a single-line C++ comment is \, then the comment will continue in the next line. This may lead to sections of code that are unexpectedly commented

Additionally, C-style comment markers do not support nesting, and for this purpose

Note that the code that is a part of a comment (e.g. for clarification of the usage of the function, for specifying function behavior) does not violate this rule. As it is not possible to determine if a commented block is a textual comment, a code example or a commented-out piece of code, this rule is not enforceable by static analysis tools.

// \$Id: A2-7-2.cpp 305382 2018-01-26 06:32:15Z michal.szczepankiewicz \$

// \*/ // Non-compliant - C-style comments nesting is not supported,

// ++i; // Incrementing the variable i // Non-compliant - code should not

++i; // Incrementing the variable i using ++i syntax // Compliant - code

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 2-7-2 Sections of code shall not be "commented out"

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

commenting out code is dangerous, see: [M2-7-1.](#page-39-0)

// \* ++i; /\* incrementing the variable i \*/

// is not commented-out, but ++i occurs in a

**Example**

// /\*

// ...

// ...

void Fn3() noexcept

std::int32\_t i = 0;

 // comment too for (; i < 10; ++i)

using C-style comments.

void Fn2() noexcept

std::int32\_t i = 0;

 // be commented-out for (; i < 10; ++i)

{

{

 } }

{

 } }

{

<span id="page-40-0"></span> } }

// ...

**See also**

41 of 510

{

{

 #include <cstdint> void Fn1() noexcept

std::int32\_t i = 0;

for (; i < 10; ++i)

// compilation error

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 2-7-3 Sections of code should not be "commented

out" using C++ comments.

**Rationale**

be thrown.

**Example**

///

///

{

public:

///

///

42 of 510

std::int32\_t F3(

std::int16\_t input1,

#include <cstdint>

std::int32\_t F2(std::int16\_t input1,

/// @return return value description

/// @brief Constructor description

/// @brief Method description

 /// @param input1 input1 parameter description /// @param input2 input2 parameter description

 /// @brief Class responsibility class C // Compliant documentation

 /// @param input1 input1 parameter description /// @param input2 input2 parameter description

/// @brief Function description

**Rule A2-7-3 (required, implementation, automated)**

Every declaration needs to provide a proper documentation.

**All declarations of "user-defined" types, static and non-static data**

//% \$Id: A2-7-3.hpp 305382 2018-01-26 06:32:15Z michal.szczepankiewicz \$

std::int32\_t input2); // Non-compliant documentation

void F1(std::int32\_t) noexcept; // Non-compliant documentation

/// @throw std::runtime\_error conditions to runtime\_error occur

std::int16\_t input2) noexcept(false); // Compliant documentation

C(std::int32\_t input1, float input2) : x{input1}, y{input2} {}

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**members, functions and methods shall be preceded by documentation.**

This is compatible with the C++ standard library documentation. This forces a programmer to provide a clarification for defined types and its data members responsibilities, methods and functions usage, their inputs and outputs specification (e.g. memory management, ownership, valid boundaries), and exceptions that could

<sup>32</sup> /// @return return value descrption

<sup>36</sup> /// @brief Data member descpription

<sup>38</sup> /// @brief Data member descpription

34

<sup>40</sup> };

<sup>35</sup> private:

<span id="page-42-1"></span><sup>39</sup> float y;

**See also**

• none

**Rationale**

the file.

**See also**

of the file reworked.

<span id="page-42-0"></span>**6.2.8 Header names**

**non-automated)**

more clear and readable.

**declarations.**

**Rationale**

43 of 510

<sup>37</sup> std::int32\_t x;

<sup>33</sup> std::int32\_t const\* GetX() const noexcept { return &x; }

**Rule A2-7-5 (required, implementation, non-automated)**

**paragraphs, etc.) that are outside of the file.**

documented will not be allowed.

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 129: Comments in header files should describe the externally visible behavior of the functions or classes being documented.

**Comments shall not document any actions or sources (e.g. tables, figures,**

Commenting only actions and sources that are inside a particular file reduce dependencies among files. Comments in a file will require changes only when content

Note: This rule does not affect valid assumptions or preconditions for entities within

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 128: Comments that document actions or sources (e.g. tables, figures, paragraphs, etc.) outside of the file being

**Rule A2-8-1 (required, architecture / design / implementation,**

**A header file name should reflect the logical entity for which it provides**

Naming a header file with a name of a declared type or accordingly to a collection of free functions or forwarded headers makes include-directives and a project structure

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 55: The name of a header file should reflect

**An implementation file name should reflect the logical entity for which it**

Naming an implementation file with a name of a declared type or accordingly to a

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 56: The name of an implementation file should reflect the logical entity for which it provides definitions and have a ".cpp" extension (this name will normally be identical to the header file that provides the

**Rule M2-10-1 (required, architecture / design / implementation, automated)**

**Rule A2-10-1 (required, architecture / design / implementation, automated) An identifier declared in an inner scope shall not hide an identifier declared**

If an identifier is declared in an inner scope and it uses the same name as an identifier that already exists in an outer scope, then the innermost declaration will "hide" the outer one. This may lead to developer confusion. The terms outer and inner scope are

• Identifiers that have file scope can be considered as having the outermost scope.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Different identifiers shall be typographically unambiguous.**

• Identifiers that have block scope have a more inner scope.

• Successive, nested blocks, introduce more inner scopes.

collection of free functions makes a project structure more clear and readable.

the logical entity for which it provides declarations.

**Rule A2-8-2 (advisory, architecture / design / implementation,**

**See also**

**Rationale**

**See also**

<span id="page-43-0"></span>**6.2.10 Identifiers**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**in an outer scope.**

defined as follows:

**Rationale**

44 of 510

**non-automated)**

**provides definitions.**

corresponding declarations.).

Note that declaring identifiers in different named namespaces, classes, structs or enum classes will not hide other identifiers from outer scope, because they can be accessed

An identifier declared within a namespace using the same name as an identifier of the

An identifier declared locally inside a lambda expression and not referring to a name

//% \$Id: A2-10-1.cpp 313834 2018-03-27 11:35:19Z michal.szczepankiewicz \$

std::int32\_t sum; // Non-compliant, hides sum in outer scope

std::int32\_t sum; // Compliant, does not hide sum in outer scope

std::int32\_t sum; // Compliant, does not hide sum in outer scope

std::int32\_t sum; // Compliant, does not hide sum in outer scope

using fully-qualified id.

containing namespace does not violate the rule.

of a captured variable does not violate the rule.

**Exception**

**Example**

namespace

class C1

namespace n1

namespace n2

std::int32\_t idx;

void F1(std::int32\_t idx)

std::int32\_t max = 5;

//Non-compliant, hides idx in outer scope

for (std::int32\_t idx = 0; idx < max;

for (std::int32\_t idx = 0; idx < max;

++idx) // Non-compliant, hides idx in outer scope

++idx) // Non-compliant, hides idx in outer scope

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

{

}

{

};

{

{

 } } 

{

 } 

{

{

 { } }

45 of 510

void F2()

 #include <cstdint> std::int32\_t sum = 0;

<sup>39</sup> }

<sup>41</sup> {

<sup>40</sup> void F3()

<span id="page-45-0"></span><sup>49</sup> }; <sup>50</sup> }

**See also**

**Rationale**

**Example**

3

<sup>7</sup> } 8

<sup>13</sup> }

<sup>2</sup> #include <cstdint>

<sup>4</sup> namespace NS1 { <sup>5</sup> class G {};

<sup>9</sup> namespace NS2 {

46 of 510

<sup>10</sup> enum class H { VALUE=0, };

 std::int32\_t i = 0; std::int32\_t j = 0; auto lambda = [i]() { std::int32\_t j =

<sup>48</sup> return i + j;

identifier.

<sup>47</sup> // j in outer scope

<sup>46</sup> 10; // Compliant - j was not captured, so it does not hide

not hide an identifier declared in an outer scope.

• HIC++ v4.0 [\[9\]](#page-382-4): 3.1.1 Do not hide declarations.

**enumerator declaration in the same scope.**

<sup>6</sup> void G() {} //non-compliant, hides class G

<sup>11</sup> std::uint8\_t H = 17; //non-compliant, hides

<sup>12</sup> //scoped enum H

**Rule A2-10-6 (required, implementation, automated)**

can be misleading for a developer and can lead to compilation errors.

<sup>1</sup> //% \$Id: A2-10-6.cpp 313821 2018-03-27 11:16:14Z michal.szczepankiewicz \$

• MISRA C++ 2008 [\[7\]](#page-382-2): required 2-10-2 Identifiers declared in an inner scope shall

• JSF December 2005 [\[8\]](#page-382-3): 4.15 AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and therefore hide that

**A class or enumeration name shall not be hidden by a variable, function or**

C++ Language Standard [\[3\]](#page-382-1) defines that a class or enumeration name can be hidden by an explicit declaration (of the same name) of a variable, data member, function, or enumerator in the same scope, regardless of the declaration order. Such declarations

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

14

<sup>18</sup> {

<sup>20</sup> }; <sup>21</sup> } 22

<sup>24</sup> {

29

32

<sup>35</sup> }

<sup>15</sup> namespace NS3 { <sup>16</sup> class J {};

<sup>23</sup> int main(void)

<sup>25</sup> NS1::G();

<sup>31</sup> NS2::H = 7;

**See also**

**Rationale**

one.

**Example**

<sup>3</sup> // f1.cpp <sup>4</sup> namespace ns1

47 of 510

<sup>5</sup> {

<sup>2</sup> #include <cstdint>

across any source files in the project.

<sup>34</sup> std::uint8\_t z = NS3::J;

<sup>17</sup> enum H //does not hide NS2::H, but non-compliant to A7-2-3

<sup>26</sup> //NS1::G a; //compilation error, NS1::G is a function

<sup>28</sup> class NS1::G a{}; //accessing hidden class type name

<sup>33</sup> class NS3::J c{}; //accessing hidden class type name

to an object or a function in the same scope.

• HIC++ v4.0 [\[9\]](#page-382-4): 3.1.1: [Do not hide declarations.](http://www.codingstandard.com/rule/3-1-1-do-not-hide-declarations/)

**Rule A2-10-4 (required, implementation, automated)**

**static function shall not be reused within a namespace.**

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 3.3.10.2: [basic.scope.hiding]

• MISRA C++ 2008 [\[7\]](#page-382-2): 2-10-6: If an identifier refers to a type, it shall not also refer

**The identifier name of a non-member object with static storage duration or**

No identifier with static storage duration should be re-used in the same namespace

This may lead to the developer or development tool confusing the identifier with another

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A2-10-4.cpp 305382 2018-01-26 06:32:15Z michal.szczepankiewicz \$

<sup>27</sup> //after a name lookup procedure

<sup>30</sup> enum NS2::H b ; //accessing scoped enum NS2::H

<sup>19</sup> J=0, //non-compliant, hides class J

<sup>6</sup> static std::int32\_t globalvariable = 0;

<sup>13</sup> // in ns1 namespace in f1.cpp

<sup>17</sup> static std::int32\_t globalvariable =

<sup>22</sup> static std::int32\_t globalvariable =

<sup>12</sup> // static std::int32\_t globalvariable = 0; // Non-compliant - identifier reused

• MISRA C++ 2008 [\[7\]](#page-382-2): advisory 2-10-5 The identifier name of a non-member

object or function with static storage duration should not be reused.

**non-member object with external or internal linkage should not be reused.**

Regardless of scope, no identifier with static storage duration should be re-used across any source files in the project. This includes objects or functions with external linkage and any objects or functions with static storage class specifier. While the compiler can understand this, the possibility exists for the developer or development tool to

Note: This rule does not apply to objects without linkage, e.g. function local static

<sup>1</sup> //% \$Id: A2-10-5.cpp 305382 2018-01-26 06:32:15Z michal.szczepankiewicz \$

<sup>8</sup> static std::int32\_t filevariable = 5; // Compliant - identifier not reused

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>18</sup> 0; // Compliant - identifier reused, but in another namespace

<span id="page-47-0"></span><sup>23</sup> 0; // Compliant - identifier reused, but in another namespace

**Rule A2-10-5 (advisory, design / implementation, automated) An identifier name of a function with static storage duration or a**

incorrectly associate unrelated variables with the same name.

<sup>7</sup> } 8

<sup>11</sup> {

<sup>14</sup> }

<sup>16</sup> {

<sup>19</sup> } 20

<sup>9</sup> // f2.cpp <sup>10</sup> namespace ns1

<sup>15</sup> namespace ns2

<sup>21</sup> // f3.cpp

**See also**

**Rationale**

objects.

**Example**

<sup>3</sup> // f1.cpp <sup>4</sup> namespace n\_s1

48 of 510

<sup>5</sup> {

<sup>7</sup> }

<sup>2</sup> #include <cstdint>

<sup>6</sup> static std::int32\_t globalvariable = 0;

<sup>9</sup> static void Globalfunction();

<sup>14</sup> // static std::int32\_t globalvariable = 0; // Non-compliant - identifier reused <sup>15</sup> static std::int16\_t modulevariable = 10; // Compliant - identifier not reused

<sup>21</sup> static void Globalfunction(); // Non-compliant - identifier reused <sup>22</sup> static std::int16\_t modulevariable2 = 15; // Non-compliant - identifier reused

object or function with static storage duration should not be reused.

**Rule A2-11-1 (required, design / implementation, automated)**

• MISRA C++ 2008 [\[7\]](#page-382-2): advisory 2-10-5 The identifier name of a non-member

The volatile keyword disables compiler optimizations for a particular variable or object's value in case those values may change in ways not specified by the language (e.g. object representing a hardware register). It is error prone and often misused by developers, as they expect this is equal to variable or object's value being atomic.

Note: The main intention of this rule is to eliminate incorrect usages of volatile keyword

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 205: The volatile keyword shall not be used

• C++ Core Guidelines [\[11\]](#page-382-6): CP.8: [Don't try to use volatile for synchronization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#cp8-dont-try-to-use-volatile-for-synchronization)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): CP.200: [Use volatile only to talk to non-C++ memory.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#cp200-use-volatile-only-to-talk-to-non-c-memory)

and force developers to precisely document each usage of volatile keyword.

• HIC++ v4.0 [\[9\]](#page-382-4): 18.2.3: [Do not share volatile data between threads.](http://www.codingstandard.com/rule/18-2-3-do-not-share-volatile-data-between-threads/)

10

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> {

<sup>20</sup> }

<sup>11</sup> // f2.cpp <sup>12</sup> namespace n\_s1

<sup>17</sup> namespace n\_s2

**See also**

**Rationale**

**See also**

<span id="page-48-1"></span>**6.2.13 Literals**

49 of 510

<span id="page-48-0"></span>**6.2.11 Keywords**

<sup>19</sup> static std::int16\_t modulevariable2 = 20;

**Volatile keyword shall not be used.**

unless directly interfacing with hardware.

**Rule A2-13-1 (required, architecture / design / implementation, automated) Only those escape sequences that are defined in ISO/IEC 14882:2014 shall**

The use of an undefined escape sequence leads to undefined behavior. The defined escape sequences (ISO/IEC 14882:2014) are: \', \", \?, \\, \a, \b, \f, \n, \r, \t, \v, \<Octal

Note: Universal-character-names (\u hex-quad and \U hex-quad hex-quad) are also allowed in character and string literals (although they look similar to escape sequences,

• MISRA C++ 2008 [\[7\]](#page-382-2): required 2-13-1 Only those escape sequences that are

**Rule A2-13-6 (required, architecture / design / implementation, automated) Universal character names shall be used only inside character or string**

Using universal-character-names to define a language identifier can be confusing for a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

developer and may be troublesome to use this identifier in the source code.

<sup>1</sup> //% \$Id: A2-13-6.cpp 307578 2018-02-14 14:46:20Z michal.szczepankiewicz \$

they are handled in a different way by the C++ language, see [A2-13-6\)](#page-49-0).

<sup>1</sup> //% \$Id: A2-13-1.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

<sup>5</sup> const std::string a = "\k"; // Non-compliant <sup>6</sup> const std::string b = "\n"; // Compliant <sup>7</sup> const std::string c = "\U0001f34c"; // Compliant

defined in ISO/IEC14882:2003 shall be used.

<sup>5</sup> const std::string c = "\U0001f34c"; // Compliant

**be used.**

Number>, \x<Hexadecimal Number>.

**Rationale**

**Example**

<sup>3</sup> void F()

**See also**

**literals.**

**Rationale**

**Example**

<sup>3</sup> void F()

<sup>4</sup> {

<sup>6</sup> } 7

<sup>2</sup> #include <string>

<sup>8</sup> //non-compliant <sup>9</sup> void \U0001f615()

50 of 510

<sup>4</sup> {

<span id="page-49-0"></span><sup>8</sup> }

<sup>2</sup> #include <string>

<sup>10</sup> { <sup>11</sup> // <sup>12</sup> }

**Rationale**

**Example**

<sup>3</sup> #include <cstdint>

<sup>5</sup> int main(void)

<sup>11</sup> return 0;

**See also**

2

4

10

<span id="page-50-0"></span><sup>12</sup> }

<sup>6</sup> {

**Rule A2-13-5 (advisory, implementation, automated)**

in this matter and removes a potential developer confusion.

<sup>7</sup> std::int16\_t a = 0x0f0f; //non-compliant <sup>8</sup> std::int16\_t b = 0x0f0F; //non-compliant <sup>9</sup> std::int16\_t c = 0x0F0F; //compliant

represented using all uppercase letters.

**"\0" ) shall not be used.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**unsigned type.**

51 of 510

<sup>1</sup> //% \$Id: A2-13-5.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

Using upper case literals for hexadecimal constants makes the source code consistent

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 150: Hexadecimal constants will be

**Rule M2-13-2 (required, architecture / design / implementation, automated) Octal constants (other than zero) and octal escape sequences (other than**

**Rule M2-13-3 (required, architecture / design / implementation, automated) A "U" suffix shall be applied to all octal or hexadecimal integer literals of**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Hexadecimal constants should be upper case.**

**Rule M2-13-4 (required, architecture / design / implementation, automated)**

**String literals with different encoding prefixes shall not be concatenated.**

"In translation phase 6 (2.2), adjacent string-literals are concatenated. If both stringliterals have the same encoding-prefix, the resulting concatenated string literal has that encoding-prefix. If one string-literal has no encoding-prefix, it is treated as a string-literal of the same encoding-prefix as the other operand. If a UTF-8 string literal token is adjacent to a wide string literal token, the program is ill-formed. Any other concatenations are conditionally-supported with implementation-defined behavior. [ Note: This concatenation is an interpretation, not a conversion. Because the interpretation happens in translation phase 6 (after each character from a literal has been translated into a value from the appropriate character set), a string-literal's initial rawness has no effect on the interpretation or well-formedness of the concatenation.

Concatenation of wide and narrow string literals leads to undefined behavior.

**Literal suffixes shall be upper case.**

-end note ]" [C++14 Language Standard] [\[3\]](#page-382-1)

<sup>1</sup> //% \$Id: A2-13-2.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

<sup>5</sup> u"World"; // Compliant, "u" stands for char16\_t type

<sup>9</sup> U"World"; // Compliant, "U" stands for char32\_t type

<sup>13</sup> L"World"; // Compliant, "L" stands for wchar\_t type - violates A2-13-3

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A2-13-2 (required, implementation, automated)**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rationale**

**Example**

<sup>4</sup> u"Hello"

<sup>8</sup> U"Hello"

<sup>12</sup> L"Hello"

<sup>17</sup> "Hello"

<sup>21</sup> "Hello"

52 of 510

<sup>3</sup> char16\_t nArray[] =

<sup>7</sup> char32\_t nArray2[] =

<sup>11</sup> wchar\_t wArray[] =

<sup>16</sup> wchar\_t mixed1[] =

<sup>20</sup> char32\_t mixed2[] =

<sup>14</sup> // rule.

<sup>18</sup> L"World"; // Compliant

<sup>22</sup> U"World"; // Compliant

2

6

10

15

19

<sup>28</sup> // wchar\_t mixed1[] = u"Hello" L"World"; // Non-compliant - compilation error

<sup>30</sup> // char32\_t mixed2[] = u"Hello" U"World"; // Non-compliant - compilation error

• MISRA C++ 2008 [\[7\]](#page-382-2): required 2-13-5 Narrow and wide string literals shall not be

• HIC++ v4.0 [\[9\]](#page-382-4): 2.5.1 Do not concatenate strings with different encoding prefixes

**Rule A2-13-3 (required, architecture / design / implementation, automated)**

**Rule A2-13-4 (required, architecture / design / implementation, automated)**

Since C++0x, there was a change in subclause 2.13.5 for string literals. To prevent from calling an inappropriate function that might modify its argument, the type of a

Such a usage is deprecated by the Standard and reported by a compiler as a warning. This rule is deliberately redundant, in case rules [A1-1-1](#page-32-1) and [A1-4-3](#page-35-1) are disabled in a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**String literals shall not be assigned to non-constant pointers.**

string literal was changed from "array of char" to "array of const char".

23

27

<span id="page-52-0"></span>29

<sup>24</sup> char16\_t mixed3[] =

<sup>26</sup> u"World"; // Compliant

concatenated.

**Type wchar\_t shall not be used.**

Width of wchar\_t type is implementation-defined.

<span id="page-52-1"></span><sup>2</sup> char16\_t string1[] = u"ABC"; // Compliant <sup>3</sup> char32\_t string2[] = U"DEF"; // Compliant <sup>4</sup> wchar\_t string3[] = L"GHI"; // Non-compliant

Types char16\_t and char32\_t should be used instead.

<sup>1</sup> //% \$Id: A2-13-3.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

<sup>25</sup> "Hello"

**See also**

**Rationale**

**Example**

**See also**

**Rationale**

project.

**Example**

53 of 510

• none

<sup>1</sup> //% \$Id: A2-13-4.cpp 307578 2018-02-14 14:46:20Z michal.szczepankiewicz \$

<sup>6</sup> char nc2[] = "AUTOSAR"; //compliant with A2-13-4, non-compliant with A18

<sup>7</sup> char nc3[8] = "AUTOSAR"; //compliant with A2-13-4, non-compliant with A18

<sup>10</sup> const char c2[] = "AUTOSAR"; //compliant with A2-13-4, non-compliant

<sup>11</sup> const char c3[8] = "AUTOSAR"; //compliant with A2-13-4, non-compliant

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 151.1: A string literal shall not be modified.

**Rule A3-1-1 (required, architecture / design / implementation, automated) It shall be possible to include any header file in multiple translation units**

A header file is a file that holds declarations used in more than one translation unit and acts as an interface between separately compiled parts of a program. A header file often contains classes, object declarations, enums, functions, inline functions,

In particular, a header file is not supposed to contain or produce definitions of global objects or functions that occupy storage, especially objects that are not declared

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>5</sup> char\* nc1 = "AUTOSAR"; //non-compliant

<sup>9</sup> const char\* c1 = "AUTOSAR"; //compliant

<sup>8</sup> nc1[3] = 'a'; // undefined behaviour

<sup>12</sup> //c1[3] = 'a'; //compilation error

<span id="page-53-1"></span>**6.3.1 Declarations and definitions**

**without violating the One Definition Rule.**

templates, typedefs, type aliases and macros.

"extern" or definitions of functions that are not declared "inline".

<sup>1</sup> //% \$Id: A3-1-1.hpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

2

13

<sup>15</sup> }

<sup>4</sup> {

<sup>3</sup> int main(void)

-1-1

-1-1

<sup>14</sup> return 0;

**See also**

**Rationale**

**Example**

54 of 510

<sup>2</sup> #include <cstdint>

<sup>3</sup> void F1(); // Compliant

with A18-1-1

with A18-1-1

<span id="page-53-0"></span>**6.3 Basic concepts**

extern void F2(); // Compliant

 std::int32\_t a; // Non-compliant extern std::int32\_t b; // Compliant constexpr static std::int32\_t c = 10; // Compliant

 constexpr static std::int32\_t d = 100; // Compliant const static std::int32\_t e = 50; // Compliant static std::int32\_t f; // Non-compliant static void F6() noexcept; // Non-compliant

**extension of one of: ".h", ".hpp" or ".hxx".**

//% \$Id: A3-1-2.cpp 266557 2017-02-07 13:08:19Z piotr.tanski \$

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 3-1-1 It shall be possible to include any header file in

multiple translation units without violating the One Definition Rule.

**Rule A3-1-2 (required, architecture / design / implementation, automated) Header files, that are defined locally in the project, shall have a file name**

This is consistent with developer expectations to provide header files with one of the

• JSF December 2005 [\[8\]](#page-382-3): 4.9.2 AV Rule 53 Header files will always have a file

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

void F3()

 } // Non-compliant static inline void F4()

template <typename T>

} // Compliant

} // Compliant

namespace ns

**See also**

**Rationale**

**Example**

<span id="page-54-1"></span>**See also**

55 of 510

standard file name extensions.

 //#include <h3.h> // Compliant //#include <h1.hpp> // Compliant //#include <h2.hxx> // Compliant //#include <h4.cpp> // Non-compliant //#include <h5.c> // Non-compliant //#include <h6.hdr> // Non-compliant //#include <h7.inc> // Non-compliant

name extension of ".h".

void F5(T)

{

{

{

{

<span id="page-54-0"></span>}

**Rule A3-1-3 (advisory, architecture / design / implementation, automated) Implementation files, that are defined locally in the project, should have a**

This is consistent with developer expectations to provide C++ implementation files with

Note that compilers support various file name extensions for C++ implementation files.

• JSF December 2005 [\[8\]](#page-382-3): 4.9.2 AV Rule 54 Implementation files will always have

**file name extension of ".cpp".**

the standard file name extension.

See MISRA C++ 2008 [\[7\]](#page-382-2)

**explicitly.**

**Rationale**

**Example**

**See also**

56 of 510

<sup>2</sup> #include <cstdint>

a file name extension of ".cpp".

**Rule M3-1-2 (required, implementation, automated) Functions shall not be declared at block scope.**

**Rule A3-1-4 (required, design / implementation, automated)**

it is safer to do so when the size of the array can be explicitly determined.

<sup>1</sup> //% \$Id: A3-1-4.hpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

be stated explicitly or defined implicitly by initialization.

**Rule A3-1-5 (required, design, partially-automated)**

<span id="page-55-0"></span><sup>3</sup> extern std::int32\_t array1[]; // Non-compliant <sup>4</sup> extern std::int32\_t array2[42]; // Compliant

**is a member function of a class template.**

**When an array with external linkage is declared, its size shall be stated**

Although it is possible to declare an array of incomplete type and access its elements,

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 3-1-3 When an array is declared, its size shall either

**A function definition shall only be placed in a class definition if (1) the function is intended to be inlined (2) it is a member function template (3) it**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**See also**

Merging the implementation into the declaration instructs a compiler to inline the method which may save both time and space for short functions. For templates, it allows to reduce repetitions of template syntax elements (e.g. parameter list), which

std::cout << \_\_PRETTY\_FUNCTION\_\_ << " defined inside with param: " << t

std::cout << \_\_PRETTY\_FUNCTION\_\_ << " defined outside with param: " << t <<

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**Example**

class A

public:

{

}

{

}

private:

{

 } 

{

57 of 510

{

 #include <cstdint> #include <iostream>

 //compliant with (2) template <typename T>

<< std::endl;

//compliant with (1)

return val;

 //non-compliant with (2) template <typename T> void Bar(T&& t);

//non-compliant with (1)

std::uint32\_t val = 5;

 template <typename T> void A::Bar(T&& t)

std::endl;

std::uint32\_t GetVal() const noexcept

std::uint32\_t GetVal2() const noexcept;

std::uint32\_t A::GetVal2() const noexcept

void Foo(T&& t)

makes code less difficult to read and maintain.

//% \$Id: A3-1-5.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

return val;

template <typename T>

B(const T& x) : t(x) {}

//non-compliant with (3)

template <typename T>

int main(void)

 a.Foo(3.14f); a.Bar(5);

b.display();

return 0;

**See also**

58 of 510

A a;

void display() const noexcept

std::cout << t << std::endl;

void display2() const noexcept;

void B<T>::display2() const noexcept

std::cout << a.GetVal() << std::endl;

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 109: A function definition should not be placed

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

in a class specification unless the function is intended to be inlined.

std::cout << t << std::endl;

std::uint32\_t tmp = 5;

B<std::int32\_t> b(7);

//compliant with (3)

 } 

{

 }; 

{

 } 

{

<span id="page-57-0"></span>}

class B

public:

{

}

 private: T t;

**Rule A3-1-6 (advisory, design, automated)**

syntax elements that has to be repeated.

<sup>7</sup> A(std::int32\_t l) noexcept : limit{l} {}

<sup>11</sup> void SetLimit(std::int32\_t l) { limit = l; }

<sup>14</sup> //std::int32\_t Limit() const noexcept

<sup>16</sup> //open file, read data, close file

<sup>22</sup> //open file, write data, close file

<sup>20</sup> //void SetLimit(std::int32\_t l)

**Rationale**

**Example**

<sup>4</sup> class A

<sup>6</sup> public:

<sup>15</sup> //{

<sup>18</sup> //}

<sup>21</sup> //{

<sup>23</sup> //}

<sup>25</sup> private:

**See also**

59 of 510

24

<sup>27</sup> };

3

12

<sup>5</sup> {

<sup>2</sup> #include <cstdint>

<sup>8</sup> //compliant

<sup>10</sup> //compliant

<sup>13</sup> //non-compliant

<sup>17</sup> //return value

<sup>26</sup> std::int32\_t limit;

should be inlined.

<span id="page-58-0"></span>**6.3.2 One Definition Rule**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<sup>19</sup> //non-compliant

**Trivial accessor and mutator functions should be inlined.**

<sup>1</sup> //% \$Id: A3-1-6.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

<sup>9</sup> std::int32\_t Limit() const noexcept { return limit; }

**Rule M3-2-1 (required, implementation, automated)**

Inlining trivial accessors and mutators saves time and space, as it reduces multiple

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 122: Trivial accessor and mutator functions

**All declarations of an object or function shall have compatible types.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M3-2-2 (required, implementation, automated)**

**Rule M3-2-3 (required, implementation, automated)**

**Rule M3-2-4 (required, implementation, automated)**

**Rule A3-3-1 (required, implementation, automated)**

**namespaces) shall be declared in a header file.**

**A type, object or function that is used in multiple translation units shall be**

**An identifier with external linkage shall have exactly one definition.**

**Objects or functions with external linkage (including members of named**

Placing the declarations of objects and functions with external linkage in a header file

If external linkage is not needed, then the object or function is supposed to be either declared in an unnamed namespace or declared static in the implementation file. This reduces the visibility of objects and functions, which allows to reach a higher

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Note that members of named namespace are by default external linkage objects.

This rule does not apply to main, or to members of unnamed namespaces.

<sup>1</sup> //% \$Id: A3-3-1.hpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

means that they are intended to be accessible from other translation units.

**The One Definition Rule shall not be violated.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

encapsulation and isolation.

<span id="page-59-0"></span>**6.3.3 Scope**

**Rationale**

**Exception**

**Example**

60 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> extern std::int32\_t a1;

<sup>4</sup> extern void F4();

**declared in one and only one file.**

namespace n

void F2();

namespace

namespace n

#include "A3-3-1.hpp"

std::int32\_t a5; // Compliant, external linkage

 std::int32\_t a4 = 0; // Compliant by exception void F1() // Compliant by exception

void F2() // Compliant, external linkage

void F4() // Compliant, external linkage

//% \$Id: A3-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

std::int32\_t a2 = 0; // Non-compliant, static keyword not used

extern std::int32\_t a7; // Non-compliant, extern object declared in .cpp file

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int32\_t a1 = 0; // Compliant, external linkage

static std::int32\_t a3 = 0; // Compliant, internal linkage

std::int32\_t a6 = 0; // Non-compliant, external linkage

static void F3() // Compliant, static keyword used

void F5() // Non-compliant, static keyword not used

int main(int, char\*\*) // Compliant by exception

{

}

{

 { } }

{

 { }

}

 { }

{

}

{

}

{

F1();

61 of 510

 a1 = 1; a2 = 1; a3 = 1; a4 = 1; n::a5 = 1; n::a6 = 1; a7 = 1;

 a1 = 2; a2 = 2; a3 = 2; a4 = 2; n::a5 = 2; n::a6 = 2; a7 = 2;

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 3-3-1 Objects or functions with external linkage shall

In general, using non-const global and static variables obscures the true dependencies of an API, since they can be accessed from any place of the source code. It therefore makes the code more difficult to maintain, less readable, and significantly less testable.

A particular problem is that the order in which constructors and initializers for static variables are called is only partially specified by the C++ Language Standard and can even change from build to build. This can cause issues that are difficult to find or debug.

• the object is initialized by a constexpr constructor with only constant expression

• the object is not initialized by a constructor call, but is value-initialized

• the object is not initialized by a constructor call, but is initialized by an initializer

Constant initialization is guaranteed to occur before any other initialization of static or thread-local objects and may happen at compile time. Thus it is guaranteed that problematic dependencies between the initializers of constant-initialized static or

Note that declaring a static variable as constexpr (static is implied in this case, but may be added to the declaration), enforces constant initialization by the compiler.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>47</sup> n::F2(); <sup>48</sup> F3(); <sup>49</sup> F4(); <sup>50</sup> F5();

**See also**

**Rationale**

be declared in a header file.

The compiler performs constant-initialization, if

consisting only of constant expressions.

as arguments; or

(T object{};); or

thread-local objects cannot occur.

• global variables (i.e. extern)

• static class member variables

• static function-scope variables

Note that the rule applies to:

• static variables

62 of 510

**Rule A3-3-2 (required, implementation, automated)**

**Static and thread-local objects shall be constant-initialized.**

<span id="page-61-0"></span><sup>51</sup> }

**Example**

class A

public:

A() {}

{

{

 }; 

{

{

 } 

{

class D

public:

63 of 510

class C

public:

namespace

} // namespace

void Fn() noexcept

D() = default;

~D() = default;

 D(D const&) = default; D(D&&) = default;

 D& operator=(D const&) = default; D& operator=(D&&) = default;

};

 #include <cstdint> #include <limits> #include <string>

static std::uint8\_t instanceId;

static std::string const separator;

static float const pi;

// Implementation...

std::string const A::separator =

constexpr C() = default;

constexpr std::int32\_t maxInt32 =

// \$Id: A3-3-2.cpp 305690 2018-01-29 14:35:00Z jan.babst \$

 std::uint8\_t A::instanceId = 0; // Compliant - constant initialization float const A::pi = 3.14159265359; // Compliant - constant initialization

std::numeric\_limits<std::int32\_t>::max(); // Compliant - constexpr variable

static std::string border(5, '\*'); // Non-compliant - not a constexpr c'tor

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

"=========="; // Non-compliant - string c'tor is not constexpr

A instance{}; // Compliant - constant (value) initialization

static A a{}; // Non-compliant - A's default c'tor is not constexpr

constexpr C c{}; // Compliant - constexpr c'tor call

static std::int32\_t counter{0}; // Compliant

<span id="page-63-2"></span><sup>55</sup> D\* D::instance = nullptr; // Compliant - initialization by constant expression

• HIC++ v4.0 [\[9\]](#page-382-4): 3.3.1: [Do not use variables with static storage duration.](http://www.codingstandard.com/section/3-3-storage-duration/)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 214: Assuming that non-local static objects, in separate translation units, are initialized in a special order shall not be done.

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): DCL56-CPP: [Avoid cycles during](https://wiki.sei.cmu.edu/confluence/display/cplusplus/DCL56-CPP.+Avoid+cycles+during+initialization+of+static+objects)

• C++ Core Guidelines [\[11\]](#page-382-6): I.22: [Avoid complex initialization of global objects.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#Ri-global-init)

**If a function has internal linkage then all re-declarations shall include the**

Note: Static storage duration class specifier is redundant and does not need to be

**An identifier declared to be an object or type shall be defined in a block that**

• C++ Core Guidelines [\[11\]](#page-382-6): ES.21: [Don't introduce a variable \(or constant\) before](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es21-dont-introduce-a-variable-or-constant-before-you-need-to-use-it)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Google C++ Style Guide [\[12\]](#page-382-7): [Static and Global Variables.](https://google.github.io/styleguide/cppguide.html#Static_and_Global_Variables)

**Rule M3-3-2 (required, implementation, automated)**

specified if a function is placed in an unnamed namespace.

**Rule M3-4-1 (required, implementation, automated)**

• cppreference.com [\[16\]](#page-382-9): [Constant initialization.](http://en.cppreference.com/w/cpp/language/constant_initialization)

[initialization of static objects.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/DCL56-CPP.+Avoid+cycles+during+initialization+of+static+objects)

**static storage class specifier.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-63-0"></span>**6.3.4 Name lookup**

**minimizes its visibility.**

[you need to use it.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es21-dont-introduce-a-variable-or-constant-before-you-need-to-use-it)

<span id="page-63-1"></span>**6.3.8 Object lifetime**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**See also**

64 of 510

51

<sup>54</sup> };

<sup>52</sup> private:

**See also**

<sup>53</sup> static D\* instance;

**Rule A3-8-1 (required, implementation, not automated) An object shall not be accessed outside of its lifetime.**

Accessing an object outside of its lifetime, i.e. before its initialization or constructor has completed, or after its non-trivial destructor has finished, is well defined only for a very restricted number of cases, as laid out by the language standard. Outside of these

Note: The AUTOSAR C++14 guidelines contain several other rules which are special cases of this rule (see references below). This rule was added to provide generic coverage for all cases not contained in these specialized rules. This also makes it

Note: The examples given below are not intended to represent a complete list of

easier to provide tracing from other standards with a similar generic rule.

//% \$Id: A3-8-1.cpp 305786 2018-01-30 08:58:33Z michal.szczepankiewicz \$

// 1. Pointer to virtual base is passed as function argument after lifetime of

**Rationale**

**Example**

// object has ended.

 //

 // 

 { }; 

 { }; 

 { }; 

 { }; 

{

class B

cases it leads to undefined behavior.

situations where violations of this rule can occur.

class C1 : public virtual B // violates M10-1-1

class C2 : public virtual B // violates M10-1-1

D\* d = new D(); // lifetime of d starts (violates A18-5-2)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

delete d; // lifetime of d ends (violates A18-5-2)

class D : public C1, public C2

void f(B const\* b){};

void example1()

// Use d

65 of 510

f(d); // Non-compliant - Undefined behavior, even if argument is not used

// 2. Accessing an initializer\_list after lifetime of initializing array has

 // Conceptually, this works as if a temporary array {1, 2, 3} was created // and a reference to this array was passed to the initializer\_list. The // lifetime of the temporary array ends when the constructor finishes.

// start some task (separate thread) which depends on some static object.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// by f().

std::initializer\_list<int> lst;

int first() const { return \*lst.begin(); }

std::out << e.first() << "\n"; // Non-compliant

// 3. Exiting main while running tasks depend on static objects

E() : lst{1, 2, 3} {}

 } //

 // class E

{

 }; 

{

 } //

//

{

 } 

{

 //

//

{

// ...

int main()

E e;

// ended.

public:

void example2()

void initialize\_task()

initialize\_task();

// Non-compliant

void example4()

66 of 510

// static constructors are called

} // main ends, static destructors are called

// Task begins to run and accesses destroyed static object.

// 4. Storage reuse without explicit destructor call

<sup>84</sup> new (&a) std::vector<int>{}; // Non-compliant: storage of str reused without

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 70.1: An object shall not be improperly used

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): EXP54-CPP: [Do not access an object](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP54-CPP.+Do+not+access+an+object+outside+of+its+lifetime)

**The types used for an object, a function return type, or a function parameter shall be token-for-token identical in all declarations and re-declarations.**

The basic numerical types of char, int, short, long are not supposed to be used,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>86</sup> } // Non-compliant: Destructor of str is implicitly called at scope exit, but

<sup>85</sup> // calling its non-trivial destructor.

<sup>87</sup> // storage contains object of different type.

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 3.8: [basic.life]

[outside of its lifetime.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP54-CPP.+Do+not+access+an+object+outside+of+its+lifetime)

• [A5-1-4](#page-89-0) in section [6.5.1](#page-89-0)

• [M7-5-1](#page-146-0) in section [6.7.5](#page-146-0)

• [M7-5-2](#page-146-0) in section [6.7.5](#page-146-0)

• [A7-5-1](#page-146-0) in section [6.7.5](#page-146-0)

See MISRA C++ 2008 [\[7\]](#page-382-2)

Fixed width integer types are:

• std::int8\_t

• std::int16\_t

<span id="page-66-0"></span>**6.3.9 Types**

**Rationale**

67 of 510

• [M12-1-1](#page-206-0) in section [6.12.1](#page-206-0)

before its lifetime begins or after its lifetime ends.

**Rule M3-9-1 (required, implementation, automated)**

**Rule A3-9-1 (required, implementation, automated)**

**Fixed width integer types from <cstdint>, indicating the size and signedness, shall be used in place of the basic numerical types.**

specific-length types from <cstdint> header need be used instead.

<sup>83</sup> std::string str;

**See also**

The wchar\_t does not need a typedef as it always maps to a type that supports wide

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 3-9-2 typedefs that indicate size and signedness

**The underlying bit representations of floating-point values shall not be**

**Expressions with type bool shall not be used as operands to built-in operators other than the assignment operator =, the logical operators**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A3-9-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

should be used in place of the basic numerical types.

**Rule M3-9-3 (required, implementation, automated)**

**Rule M4-5-1 (required, implementation, automated)**

• std::int32\_t

• std::int64\_t

• std::uint8\_t

• std::uint16\_t

• std::uint32\_t

• std::uint64\_t

**Exception**

characters.

**Example**

<sup>3</sup> void F()

**See also**

**used.**

68 of 510

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-67-0"></span>**6.4 Standard conversions**

<span id="page-67-1"></span>**6.4.5 Integral promotions**

<sup>4</sup> {

<span id="page-67-2"></span><sup>11</sup> }

<sup>2</sup> #include <cstdint>

 std::int32\_t i1 = 5; // Compliant int i2 = 10; // Non-compliant std::int64\_t i3 = 250; // Compliant long int i4 = 50; // Non-compliant std::int8\_t i5 = 16; // Compliant char i6 = 23; // Non-compliant

**&&, ||, !, the equality operators** == **and** ! =**, the unary & operator, and the**

**Expressions with type enum or enum class shall not be used as operands to built-in and overloaded operators other than the subscript operator [ ], the assignment operator** =**, the equality operators** == **and** ! =**, the unary &**

Enumerations, i.e. enums or enum classes, have implementation-defined

Note that only enums can be implicitly used as operands to other built-in operators, like operators +, −, ∗, etc. Enum class needs to provide definitions of mentioned operators

It is allowed to use the enumeration as operand to all built-in and overloaded operators

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

representations and they are not supposed to be used in arithmetic contexts.

<sup>1</sup> // \$Id: A4-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A4-5-1 (required, implementation, automated)**

**operator, and the relational operators** <**,** <=**,** >**,** >=**.**

if the enumeration satisfies the ["BitmaskType" concept](http://en.cppreference.com/w/cpp/concept/BitmaskType) [\[16\]](#page-382-9).

**conditional operator.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

in order to be used as operand.

**Rationale**

**Exception**

**Example**

<sup>4</sup> {

<sup>9</sup> };

<sup>11</sup> {

16

20

<sup>14</sup> { <sup>15</sup> }

<sup>18</sup> { <sup>19</sup> }

<sup>22</sup> { <sup>23</sup> }

69 of 510

<sup>5</sup> Red, <sup>6</sup> Green, <sup>7</sup> Blue,

<sup>2</sup> #include <cstdint>

<sup>8</sup> ColoursCount

<sup>3</sup> enum Colour : std::uint8\_t

<sup>10</sup> void F1() noexcept(false)

<sup>12</sup> Colour colour = Red;

<sup>13</sup> if (colour == Green) // Compliant

<sup>17</sup> if (colour == (Red + Blue)) // Non-compliant

<sup>21</sup> if (colour < ColoursCount) // Compliant

}

{

};

{

 { }

 { }

 //{ //}

 { } }

{

}

{

 { } }

{

};

70 of 510

 Model1, Model2, Model3, ModelsCount

enum class Car : std::uint8\_t

void F2() noexcept(false)

Car car = Car::Model1;

if (car != Car::Model2) // Compliant

if (car == Car::Model3) // Compliant

if (car < Car::ModelsCount) // Compliant

Car operator+(Car lhs, Car rhs)

return Car::Model3;

void F3() noexcept(false)

Car car = Car::Model3;

enum Team : std::uint8\_t

TeamMembersCount = 4

 TeamMembersStart = TeamMember1, TeamMembersEnd = TeamMember2,

void F4(const char\* teamMember)

 TeamMember1 = 0, TeamMember2 = 1, TeamMember3 = 2, TeamMember4 = 3,

 // if (car == (Car::Model1 + Car::Model2)) // Non-compliant - // operator+ not provided for Car enum class, compilation error

 if (car == (Car::Model1 + Car::Model2)) // Non-compliant - overloaded // operator+ provided, no // compilation error

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>75</sup> {

<sup>77</sup> }

<sup>79</sup> {

<sup>83</sup> }

<sup>78</sup> void F5()

<sup>81</sup> // ...

**See also**

<sup>76</sup> // Implementation

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-70-0"></span>**6.4.7 Integral conversion**

counteract such a data loss.

overflows, underflows or wrap-around.

**Rationale**

**Example**

71 of 510

<sup>5</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>80</sup> const char\* team[TeamMembersCount]; // Compliant

and the relational operators <, <=, >, >=.

**Rule M4-5-3 (required, implementation, automated)**

**Rule A4-7-1 (required, implementation, automated) An integer expression shall not lead to data loss.**

**equality operators** == **and** ! =**, and the unary & operator.**

**Expressions with type (plain) char and wchar\_t shall not be used as operands to built-in operators other than the assignment operator =, the**

Implicit conversions, casts and arithmetic expressions may lead to data loss, e.g.

Integral expressions need to be performed on proper integral types that ensure that the data loss will not occur or appropriate guards should be used to statically detect or

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A4-7-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>4</sup> std::int8\_t Fn1(std::int8\_t x, std::int8\_t y) noexcept

<sup>6</sup> return (x + y); // Non-compliant - may lead to overflow

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 4-5-2 Expressions with type enum shall not be used as operands to built-in operators other than the subscript operator [ ], the assignment operator =, the equality operators == and !=, the unary & operator,

<span id="page-70-1"></span><sup>82</sup> F4(team[TeamMember2]); // Compliant

}

{

{

}

}

{

}

{

}

{

}

{

}

{

void F()

 try {

}

{

}

72 of 510

std::int8\_t x1 =

std::int8\_t x3 =

catch (std::logic\_error&)

// Handle an error

std::int8\_t Fn2(std::int8\_t x, std::int8\_t y)

throw std::logic\_error("Preconditions check error");

// operation

return (x \* y); // Non-compliant - may lead to wrap-around

return static\_cast<std::int8\_t>(x); // Non-compliant - data loss

return x; // Non-compliant - data loss by implicit conversion

Fn2(250, 250); // Compliant - No overflow, range checks

// inside fn2() function

// std::int8\_t

 Fn1(5, 10); // Compliant - overflow will not occur for these values std::int8\_t x2 = Fn1(250, 250); // Non-compliant - Overflow occurs

 std::int16\_t x4 = Fn3(250, 250); // Compliant - No overflow, arithmetic // operation underlying type is wider than

 std::uint8\_t x5 = Fn4(50, 10); // Non-compliant - Wrap-around occurs std::int8\_t x6 = Fn5(100); // Compliant - data loss will not occur std::int8\_t x7 = Fn5(300); // Non-compliant - Data loss occurs std::int8\_t x8 = Fn6(300); // Non-compliant - Data loss occurs

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::uint8\_t Fn4(std::uint8\_t x, std::uint8\_t y) noexcept

std::int16\_t Fn3(std::int8\_t x, std::int8\_t y) noexcept

return (x + y); // Compliant - ranges of x and y checked before the

 return (static\_cast<std::int16\_t>(x) + y); // Compliant - std::int16\_t type // is enough for this arithmetic

if (x > 100 || y > 100) // Range check

// arithmetic operation

std::int8\_t Fn5(std::int16\_t x)

std::int8\_t Fn6(std::int16\_t x)

<sup>59</sup> std::int16\_t x10 = static\_cast<std::int16\_t>(x9 + x9); // Non-compliant <sup>60</sup> x10 = x9 + x9; // Non-compliant <sup>61</sup> x10 = static\_cast<std::int16\_t>(x9) + x9; // Compliant

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 5-0-6 An implicit integral or floating-point conversion

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 5-0-8 An explicit integral or floating-point conversion

• HIC++ v4.0 [\[9\]](#page-382-4): [4.2.2 Ensure that data loss does not demonstrably occur in an](http://www.codingstandard.com/rule/4-2-2-ensure-that-data-loss-does-not-demonstrably-occur-in-an-integral-expression/)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 212: Underflow or overflow functioning shall

• C++ Core Guidelines [\[11\]](#page-382-6): [ES.46: Avoid lossy \(narrowing, truncating\) arithmetic](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-narrowingaes46-avoid-lossy-narrowing-truncating-arithmetic-conversions)

**Rule A4-10-1 (required, architecture / design / implementation, automated)**

In C++, the literal NULL is both the null-pointer-constant and an integer type. To meet developer expectations, only nullptr pointer literal shall be used as the null-pointer-

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Only nullptr literal shall be used as the null-pointer-constant.**

shall not increase the size of the underlying type of a cvalue expression.

<sup>58</sup> std::int8\_t x9 = 150;

<sup>65</sup> std::int8\_t x12 = 127; <sup>66</sup> ++x12; // Non-compliant

<sup>68</sup> std::uint8\_t x13 = 255; <sup>69</sup> ++x13; // Non-compliant

[integral expression.](http://www.codingstandard.com/rule/4-2-2-ensure-that-data-loss-does-not-demonstrably-occur-in-an-integral-expression/)

<span id="page-72-0"></span>**6.4.10 Pointer conversions**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rationale**

constant.

73 of 510

[conversions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-narrowingaes46-avoid-lossy-narrowing-truncating-arithmetic-conversions)

<sup>63</sup> std::int8\_t x11 = x9 << 5; // Non-compliant

shall not reduce the size of the underlying type.

not be depended on in any special way.

**Rule M4-10-1 (required, implementation, automated)**

**NULL shall not be used as an integer value.**

62

64

67

<sup>70</sup> }

**See also**

Note that, nullptr pointer literal allows parameters forwarding via a template function.

//% \$Id: A4-10-1.cpp 298086 2017-11-24 11:13:27Z michal.szczepankiewicz \$

F1(NULL); // Non-compliant - NULL used as an integer,

// f1(nullptr); // Non-compliant - nullptr used as an integer

 F2(0); // Non-compliant - 0 used as the null pointer constant F2(NULL); // Non-compliant - NULL used as the null pointer constant

// f5(f4, NULL); // Non-compliant - function f4(std::int32\_t) not declared

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[9\]](#page-382-4): [2.5.3 Use nullptr for the null pointer constant](http://www.codingstandard.com/rule/2-5-3-use-nullptr-for-the-null-pointer-constant/)

**Literal zero (0) shall not be used as the null-pointer-constant.**

**Rule M4-10-2 (required, implementation, automated)**

**Example**

void F3()

{

}

{

}

{

<span id="page-73-2"></span>}

 #include <cstddef> #include <cstdint>

// compilable

 void F1(std::int32\_t); void F2(std::int32\_t\*);

F1(0); // Compliant

// compilation error

 void F4(std::int32\_t\*); template <class F, class A>

void F5(F f, A a)

F4(a);

void F6()

**See also**

F2(nullptr); // Compliant

F5(F4, nullptr); // Compliant

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-73-0"></span>**6.5 Expressions**

<span id="page-73-1"></span>**6.5.0 General**

74 of 510

**Rule A5-0-1 (required, implementation, automated)**

**that the standard permits.**

this is not a precedence issue.

// 1) Increment or decrement operators

std::uint16\_t x = arr[idx] + idx++;

std::uint8\_t x = arr[idx] + idx;

std::uint8\_t x = Func(i++, i);

// parameters is evaluated first.

// 2) Function arguments

void F3() noexcept(false)

std::uint8\_t i = 0;

// As an example of what can go wrong, consider

in Section 1.9(7) of ISO/IEC 14882:2014 [\[3\]](#page-382-1).

**Rationale**

**Example**

{

}

{

 } 

{

}

75 of 510

idx++;

 #include <cstdint> #include <stack>

**The value of an expression shall be the same under any order of evaluation**

Apart from a few operators (notably &&, ||, ?: and ,) the order in which subexpressions are evaluated is unspecified and can vary. This means that no reliance can be placed on the order of evaluation of sub-expressions and, in particular, no reliance can be placed on the order in which side effects occur. Those points in the evaluation of an expression at which all previous side effects can be guaranteed to have taken place are called "sequencing". Sequencing and side effects are described

Note that the "order of evaluation" problem is not solved by the use of parentheses, as

// \$Id: A5-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 // The following notes give some guidance on how dependence on order of // evaluation may occur, and therefore may assist in adopting the rule.

 // This will give different results depending on whether arr[idx] is evaluated // before idx++ or vice versa. The problem could be avoided by putting the

void F1(std::uint8\_t (&arr)[10], std::uint8\_t idx) noexcept(false)

// increment operation in a separate statement. For example:

void F2(std::uint8\_t (&arr)[10], std::uint8\_t idx) noexcept(false)

// The order of evaluation of function arguments is unspecified.

// This will give different results depending on which of the functions two

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

extern std::uint8\_t Func(std::uint8\_t x, std::uint8\_t y);

// 3) Function pointers

void F4(S\* p) noexcept(false)

p->TaskStartFn(p++);

// 4) Function calls

// could be written as

x += Z(a);

// the stack:

 s.pop(); return ret;

76 of 510

std::uint16\_t x = G(a);

std::int32\_t ret = s.top();

s.push(Pop(s) - Pop(s));

void F7(std::stack<std::int32\_t>& s)

// 5) Nested assignment statements

// dependence

 // evaluated. struct S

{

};

{

 } 

{

}

{

}

{

}

{

}

// If a function is called via a function pointer there shall be no

void TaskStartFn(S\* obj) noexcept(false);

 // temporary variable for the value. For example: extern std::uint16\_t G(std::uint8\_t) noexcept(false); extern std::uint16\_t Z(std::uint8\_t) noexcept(false);

void F5(std::uint8\_t a) noexcept(false)

void F6(std::uint8\_t a) noexcept(false)

std::int32\_t Pop(std::stack<std::int32\_t>& s)

std::uint16\_t x = G(a) + Z(a);

// on the order in which function-designator and function arguments are

 // Functions may have additional effects when they are called (e.g. modifying // some global data). Dependence on order of evaluation could be avoided by // invoking the function prior to the expression that uses it, making use of a

 // As an example of what can go wrong, consider an expression to take two values // off a stack, subtract the second from the first, and push the result back on

// This will give different results depending on which of the pop() function

 // Assignments nested within expressions cause additional side effects. The best // way to avoid any possibility of this leading to a dependence on order of // evaluation is not to embed assignments within expressions. For example, the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// calls is evaluated first (because pop() has side effects).

// following is not recommended:

std::int32\_t y = 4;

// 6) Accessing a volatile

// such as the following:

volatile std::uint16\_t v;

{

}

{

 } 

// ...

// the

// and

77 of 510

 // f1 = F3 + ( F4 + F5 ); // f2 = ( F3 + F4 ) + F5;

{

}

 // ... x = v;

void F8(std::int32\_t& x) noexcept(false)

void F9(std::uint16\_t& x) noexcept(false)

#define MAX(a, b) (((a) > (b)) ? (a) : (b))

void F10(std::uint32\_t& i, std::uint32\_t j)

std::uint32\_t z = MAX(i++, j);

// depending on the values of i and j.

// F5 denote expressions with floating-point types.

x = y = y++; // It is undefined whether the final value of y is 4 or 5

// side effect (changing the value of the volatile). It will usually be

 // The volatile type qualifier is provided in C++ to denote objects whose value // can change independently of the execution of the program (for example an // input register). If an object of volatile qualified type is accessed this may // change its value. C++ compilers will not optimize out reads of a volatile. In // addition, as far as a C++ program is concerned, a read of a volatile has a

 // necessary to access volatile data as part of an expression, which then means // there may be dependence on order of evaluation. Where possible, though, it is // recommended that volatiles only be accessed in simple assignment statements,

 // The rule addresses the order of evaluation problem with side effects. Note // that there may also be an issue with the number of times a sub-expression is // evaluated, which is not covered by this rule. This can be a problem with // function invocations where the function is implemented as a macro. For // example, consider the following function-like macro and its invocation:

// The definition evaluates the first parameter twice if a > b but only once if

 // order in which side effects occur is undefined, the result of an operation is // otherwise well-defined and is controlled by the structure of the expression. // In the following example, f1 and f2 are floating-point variables; F3, F4

// The addition operations are, or at least appear to be, performed in the order

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// a = b. The macro invocation may thus increment i either once or twice,

 // It should be noted that magnitude-dependent effects, such as those due to // floating-point rounding, are also not addressed by this rule. Although

 // determined by the position of the parentheses, i.e. firstly F4 is added to F5 // then secondly F3 is added to give the value of f1. Provided that F3, F4 and // F5 contain no side effects, their values are independent of the order in // which they are evaluated. However, the values assigned to f1 and f2 are not // guaranteed to be the same because floating-point rounding following the

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 5-0-1 The value of an expression shall be the same

• HIC++ v4.0 [\[9\]](#page-382-4): 5.1.2: [Do not rely on the sequence of evaluation within an](http://www.codingstandard.com/rule/5-1-2-do-not-rely-on-the-sequence-of-evaluation-within-an-expression/)

• C++ Core Guidelines [\[11\]](#page-382-6): ES.43: [Avoid expressions with undefined order of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es43-avoid-expressions-with-undefined-order-of-evaluation)

• C++ Core Guidelines [\[11\]](#page-382-6): ES.44: [Don't depend on order of evaluation of function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es44-dont-depend-on-order-of-evaluation-of-function-arguments)

• C++ Core Guidelines [\[11\]](#page-382-6): R.13: [Perform at most one explicit resource allocation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r13-perform-at-most-one-explicit-resource-allocation-in-a-single-expression-statement)

**Limited dependence should be placed on C++ operator precedence rules in**

• C++ Core Guidelines [\[11\]](#page-382-6): ES.41: [If in doubt about operator precedence,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es41-if-in-doubt-about-operator-precedence-parenthesize)

<span id="page-77-0"></span><sup>140</sup> // addition operations are dependent on the values being added.

under any order of evaluation that the standard permits

• C++ Core Guidelines [\[11\]](#page-382-6): ES.40: [Avoid complicated expressions](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-complicated)

**Rule M5-0-2 (advisory, implementation, partially automated)**

**Rule M5-0-3 (required, implementation, automated)**

**Rule M5-0-4 (required, implementation, automated)**

**A cvalue expression shall not be implicitly converted to a different**

**An implicit integral conversion shall not change the signedness of the**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**See also**

[expression.](http://www.codingstandard.com/rule/5-1-2-do-not-rely-on-the-sequence-of-evaluation-within-an-expression/)

[evaluation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es43-avoid-expressions-with-undefined-order-of-evaluation)

[arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es44-dont-depend-on-order-of-evaluation-of-function-arguments)

**expressions.**

**See also**

See MISRA C++ 2008 [\[7\]](#page-382-2)

[parenthesize](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es41-if-in-doubt-about-operator-precedence-parenthesize)

**underlying type.**

**underlying type.**

78 of 510

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

[in a single expression statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r13-perform-at-most-one-explicit-resource-allocation-in-a-single-expression-statement)

**Rule M5-0-5 (required, implementation, automated) There shall be no implicit floating-integral conversions.**

**Rule M5-0-6 (required, implementation, automated)**

**Rule M5-0-7 (required, implementation, automated)**

**An implicit integral or floating-point conversion shall not reduce the size of**

Note: Standard library functions, i.e. std::floor and std::ceil, return a floating-point data

**There shall be no explicit floating-integral conversions of a cvalue**

<sup>7</sup> std::int8\_t x1 = static\_cast<std::int8\_t>(f); // Compliant, x1 = -4

<sup>9</sup> static\_cast<std::int8\_t>(std::floor(f)); // Compliant, x2 = -5

<sup>11</sup> static\_cast<std::int8\_t>(std::ceil(f)); // Compliant, x3 = -4

**An explicit integral or floating-point conversion shall not increase the size**

**An explicit integral conversion shall not change the signedness of the**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M5-0-8 (required, implementation, automated)**

**Rule M5-0-9 (required, implementation, automated)**

**of the underlying type of a cvalue expression.**

**underlying type of a cvalue expression.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**the underlying type.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**expression.**

<sup>1</sup> #include <cmath> <sup>2</sup> #include <cstdint>

<sup>4</sup> void Fn() noexcept

<sup>6</sup> float f = -4.5;

<sup>8</sup> std::int8\_t x2 =

<sup>10</sup> std::int8\_t x3 =

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

79 of 510

type:

3

<sup>5</sup> {

<span id="page-78-0"></span><sup>12</sup> }

**Rule M5-0-10 (required, implementation, automated)**

**Rule M5-0-11 (required, implementation, automated)**

**Rule M5-0-12 (required, implementation, automated)**

**Rule A5-0-2 (required, implementation, automated)**

used as a condition of an if-statement or iteration statement.

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**use of numeric values.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**shall have type bool.**

the intentions of the developer.

effect are cumbersome and error-prone.

**Rationale**

**Exception**

**Example**

80 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory>

**values.**

**immediately cast to the underlying type of the operand.**

**If the bitwise operators ~and** << **are applied to an operand with an underlying type of unsigned char or unsigned short, the result shall be**

**The plain char type shall only be used for the storage and use of character**

**Signed char and unsigned char type shall only be used for the storage and**

**The condition of an if-statement and the condition of an iteration statement**

If an expression with type other than bool is used in the condition of an if-statement or iteration-statement, then its result will be implicitly converted to bool. The condition expression shall contain an explicit test (yielding a result of type bool) in order to clarify

Note that if a type defines an explicit conversion to type bool, then it is said to be "contextually converted to bool" (Section 4.0(4) of ISO/IEC 14882:2014 [\[3\]](#page-382-1)) and can be

A condition of the form type-specifier-seq declarator is not required to have type bool. This exception is introduced because alternative mechanisms for achieving the same

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A5-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 extern std::int32\_t\* Fn(); extern std::int32\_t Fn2();

void F() noexcept(false)

std::int32\_t\* ptr = nullptr;

std::int32\_t\* ptr = Fn();

} while (true); // Compliant

// type bool.

std::unique\_ptr<std::int32\_t> uptr;

while (bool flag = Fn3()) // Compliant

 if (std::int32\_t\* ptr = Fn()) ; // Compliant by exception

 if (bool flag = Fn3()) ; // Compliant

 if (std::int32\_t length = Fn2()) ; // Compliant by exception

if (nullptr == ptr)

while ((ptr = Fn()) != nullptr) // Compliant

// The following is a cumbersome but compliant example

if (!uptr) // Compliant - std::unique\_ptr defines an explicit conversion to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

while (std::int32\_t length = Fn2()) // Compliant by exception

extern bool Fn3();

// Code

{

{

}

 do {

{

}

break;

// Code

// Code

// Code

// Code

81 of 510

{

}

{

}

{

}

• MISRA C++ 2008 [\[7\]](#page-382-2): 5-0-13 The condition of an if-statement and the condition

<sup>55</sup> std::uint8\_t u = 8;

<sup>58</sup> ; // Non-compliant

<sup>60</sup> bool boolean1 = false; <sup>61</sup> bool boolean2 = true;

<sup>64</sup> ; // Non-compliant

<span id="page-81-0"></span><sup>67</sup> ; // Non-compliant

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

82 of 510

**elements of the same array.**

<sup>63</sup> if (u && (boolean1 <= boolean2))

<sup>66</sup> for (std::int32\_t x = 10; x; --x)

of an iteration statement shall have type bool.

**Rule M5-0-14 (required, implementation, automated)**

**Rule M5-0-15 (required, implementation, automated)**

**Rule M5-0-16 (required, implementation, automated)**

**Rule M5-0-17 (required, implementation, automated)**

**Array indexing shall be the only form of pointer arithmetic.**

**that operand shall both address elements of the same array.**

**A pointer operand and any pointer resulting from pointer arithmetic using**

Note: The next element beyond the end of an array indicates the end of the array.

**Subtraction between pointers shall only be applied to pointers that address**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**The first operand of a conditional-operator shall have type bool.**

56

59

62

65

<sup>68</sup> }

**See also**

<sup>57</sup> if (u)

**Rule A5-0-4 (required, implementation, automated)**

**Rationale**

**Example**

class Base

public:

public:

private:

public:

private:

83 of 510

{

}

void Do() final

// ...

{

}

 }; 

{

void Do() final

// ...

{

 }; 

{

 #include <algorithm> #include <array> #include <cstdint> #include <cstdlib> #include <memory> #include <vector>

or a pointer to final class type.

virtual ~Base() noexcept = 0;

class Derived1 final : public Base

std::int32\_t m\_value { 0 };

class Derived2 final : public Base

virtual void Do() = 0;

pointer arithmetic as \*((E1)+(E2)).

**Pointer arithmetic shall not be used with pointers to non-final classes.**

Pointer arithmetic is only well defined if the pointed-to type of the pointer equals the element type of the array it points into, otherwise the behavior is undefined. This property can only be guaranteed if the pointer operand is a pointer to non-class type

Note: This also applies to the subscripting operator as E1[E2] is defined in terms of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A5-0-4.cpp 309849 2018-03-02 09:36:31Z christof.meerwald \$

std::string m\_value { };

void Foo(Base \*start, size\_t len)

std::for\_each(v.begin(), v.end(),

// Non-Compliant: pointer arithmetic on non-final pointer type

for (Base \*iter = start; iter != start + len; ++iter)

void Foo(const std::vector<std::unique\_ptr<Base>> &v)

[] (const std::unique\_ptr<Base> &ptr) {

// Compliant: uses std::unique\_ptr for polymorphic objects

 DoOpt(&arr1[1]); // Compliant: pointer arithmetic on final class DoOpt(&base1[1]); // Non-Compliant: pointer arithmetic on base class

 DoOpt(arr2.data() + 1); // Compliant: pointer arithmetic on final class DoOpt(base2 + 1); // Non-Compliant: pointer arithmetic on base class

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 }; 

{

{

 } } 

{

 } 

{

{

 

 

84 of 510

{

 } } 

void Bar()

iter->Do();

ptr->Do();

void DoOpt(Base \*obj)

obj->Do();

if (obj != nullptr)

 std::array<Derived1, 2> arr1; Base \*base1 { arr1.data() }; Foo(base1, arr1.size());

 std::array<Derived2, 2> arr2; Base \*base2 { arr2.data() }; Foo(base2, arr2.size());

 std::vector<std::unique\_ptr<Base>> v; v.push\_back(std::make\_unique<Derived1>()); v.push\_back(std::make\_unique<Derived2>());

});

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): CTR56-CPP: [Do not use pointer arithmetic](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR56-CPP.+Do+not+use+pointer+arithmetic+on+polymorphic+objects)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 96: Arrays shall not be treated polymorphically.

• C++ Core Guidelines [\[11\]](#page-382-6): T.82: [Do not mix hierarchies and arrays.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t81-do-not-mix-hierarchies-and-arrays)

>**,** >=**,** <**,** <= **shall not be applied to objects of pointer type, except where**

**The declaration of objects shall contain no more than two levels of pointer**

Use of more than two levels of indirection can seriously impair the ability to understand

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M5-0-18 (required, implementation, automated)**

**Rule A5-0-3 (required, implementation, automated)**

the behavior of the code, and therefore should be avoided.

<sup>1</sup> // \$Id: A5-0-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>88</sup> Foo(v);

**See also**

[on polymorphic objects.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR56-CPP.+Do+not+use+pointer+arithmetic+on+polymorphic+objects)

**they point to the same array.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**indirection.**

**Rationale**

**Example**

<sup>4</sup> struct S

<sup>5</sup> {

<sup>9</sup> };

13

18

85 of 510

<sup>2</sup> #include <cstdint>

<sup>10</sup> S\* ps1; // Compliant <sup>11</sup> S\*\* ps2; // Compliant <sup>12</sup> S\*\*\* ps3; // Non-compliant

<sup>3</sup> using IntPtr = std::int8\_t\*;

<sup>6</sup> std::int8\_t\* s1; // Compliant <sup>7</sup> std::int8\_t\*\* s2; // Compliant <sup>8</sup> std::int8\_t\*\*\* s3; // Non-compliant

 std::int8\_t\*\* (\*pfunc1)(); // Compliant std::int8\_t\*\* (\*\*pfunc2)(); // Compliant std::int8\_t\*\* (\*\*\*pfunc3)(); // Non-compliant std::int8\_t\*\*\* (\*\*pfunc4)(); // Non-compliant

<sup>19</sup> void Fn(std::int8\_t\* par1, // Compliant <sup>20</sup> std::int8\_t\*\* par2, // Compliant

<span id="page-84-0"></span><sup>89</sup> }

 std::int8\_t\*\*\* par3, // Non-compliant IntPtr\* par4, // Compliant IntPtr\* const\* const par5, // Non-compliant std::int8\_t\* par6[], // Compliant std::int8\_t\*\* par7[]) // Non-compliant

 std::int8\_t\* ptr1; // Compliant std::int8\_t\*\* ptr2; // Compliant std::int8\_t\*\*\* ptr3; // Non-compliant IntPtr\* ptr4; // Compliant IntPtr\* const\* const ptr5 = nullptr; // Non-compliant std::int8\_t\* ptr6[10]; // Compliant std::int8\_t\*\* ptr7[10]; // Compliant

// 1) par1 and ptr1 are of type pointer to std::int8\_t.

 // to a pointer to the initial element of the array. // 7) ptr6 is of type pointer to array of std::int8\_t. // 8) par7 is of type pointer to pointer to pointer to

than two levels of pointer indirection.

**Rule M5-0-20 (required, implementation, automated)**

// This is three levels and is non-compliant.

 // 2) par2 and ptr2 are of type pointer to pointer to std::int8\_t. // 3) par3 and ptr3 are of type pointer to a pointer to a pointer

// 4) par4 and ptr4 are expanded to a type of pointer to a pointer to

// 5) par5 and ptr5 are expanded to a type of const pointer to a const

// converted to a pointer to the initial element of the array. This is

<span id="page-85-0"></span>// 9) ptr7 is of type array of pointer to pointer to std::int8\_t. This

• MISRA C++ 2008 [\[7\]](#page-382-2): 5-0-19 The declaration of objects shall contain no more

**Non-constant operands to a binary bitwise operator shall have the same**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // to a pointer to std::int8\_t. This is three levels and is non-compliant. // 6) par6 is of type pointer to pointer to std::int8\_t because arrays

{

}

// Explanation of types

// to std::int8\_t.

// std::int8\_t.

// are converted

// is compliant.

**underlying type.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**See also**

86 of 510

// std::int8\_t because arrays are

// levels and is non-compliant.

// pointer

// three

**Rule M5-0-21 (required, implementation, automated)**

**Rule A5-1-1 (required, implementation, partially automated)**

initialization constructs, e.g. assignments and constructors.

**Literal values shall not be used apart from type initialization, otherwise**

Avoid use of "magic" numbers and strings in expressions in preference to constant variables with meaningful names. Literal values are supposed to be used only in type

The use of named constants improves both the readability and maintainability of the

It is allowed to use literal values in combination with logging mechanism.

<sup>1</sup> // \$Id: A5-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> const std::int32\_t maxIterations = 10; // Compliant - assignment <sup>9</sup> const char\* const loopIterStr = "iter "; // Compliant - assignment <sup>10</sup> const char separator = ':'; // Compliant - assignment

<sup>16</sup> std::cout << "iter " << i << ':' << '\n'; // Compliant by exception

<sup>21</sup> std::cout << loopIterStr << i << separator << '\n'; // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> for (std::int32\_t i = 0; i < 10; ++i) // Non-compliant

<sup>19</sup> for (std::int32\_t i = 0; i < maxIterations; ++i) // Compliant

**type.**

**Rationale**

code.

**Exception**

**Example**

<sup>6</sup> namespace

<sup>7</sup> {

<sup>11</sup> }

<sup>13</sup> {

18

<sup>15</sup> {

<sup>17</sup> }

<sup>20</sup> {

87 of 510

 #include <array> #include <cstdint> #include <iostream> #include <stdexcept>

<sup>12</sup> void F1() noexcept

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-86-0"></span>**6.5.1 Primary expression**

**symbolic names shall be used instead.**

**Bitwise operators shall only be applied to operands of unsigned underlying**

for (std::int32\_t i = 0; i < maxIterations; ++i) // Compliant

throw std::logic\_error("Logic Error"); // Compliant

C() : x(0), y(nullptr) // Compliant - initialization

C(std::int8\_t num, std::int32\_t\* ptr) : x(num), y(ptr) {}

static std::int32\_t\* globalPointer = nullptr; // Compliant - assignment

C c2(0, globalPointer); // Compliant - initialization of C object

std::array<std::int8\_t, 5> arr{{1, 2, 3, 4, 5}}; // Compliant

• HIC++ v4.0 [\[9\]](#page-382-4): [5.1.1 Use symbolic names instead of literal values in code.](http://www.codingstandard.com/rule/5-1-1-use-symbolic-names-instead-of-literal-values-in-code/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int32\_t F4(std::int32\_t x, std::int32\_t y) noexcept

std::int32\_t ret = F4(2, 5); // Non-compliant

// initialization of exception object

std::cout << "iter " << i << ':' << '\n'; // Compliant by exception

}

{

 } }

{

}

{

};

{

}

{

}

{

<span id="page-87-0"></span>}

void F2()

// ...

class C

 { }

public:

private:

 C c1; // ...

 std::int8\_t x; std::int32\_t\* y;

void F3() noexcept

return x + y;

void F5() noexcept

 std::int32\_t x = 2; std::int32\_t y = 5;

ret = F4(x, y); // Compliant

// ...

**See also**

88 of 510

**Rule A5-1-2 (required, implementation, automated)**

**Rationale**

definition.

**Exception**

**Example**

<sup>6</sup> {

11

<sup>16</sup> }

<sup>18</sup> {

<sup>2</sup> #include <algorithm> <sup>3</sup> #include <cstdint> <sup>4</sup> #include <vector>

<sup>9</sup> sum += lhs; <sup>10</sup> }); // Non-compliant

<sup>14</sup> sum += lhs; <sup>15</sup> }); // Compliant

<sup>12</sup> sum = 0;

<sup>17</sup> void Fn2()

<sup>21</sup> [n]() {

**See also**

89 of 510

<span id="page-88-0"></span><sup>24</sup> }; <sup>25</sup> }

<sup>7</sup> std::uint64\_t sum = 0;

<sup>19</sup> constexpr std::uint8\_t n = 10; <sup>20</sup> static std::int32\_t j = 0;

[\(no default capture\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f54-if-you-capture-this-capture-all-variables-explicitly-no-default-capture)

<sup>22</sup> std::int32\_t array[n]; // Compliant

<sup>23</sup> j += 1; // Compliant by exception

• HIC++ v4.0 [\[9\]](#page-382-4): [5.1.4 Do not capture variables implicitly in a lambda.](http://www.codingstandard.com/rule/5-1-4-do-not-capture-variables-implicitly-in-a-lambda)

• C++ Core Guidelines [\[11\]](#page-382-6): F.54: [If you capture this, capture all variables explicitly](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f54-if-you-capture-this-capture-all-variables-explicitly-no-default-capture)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>5</sup> void Fn1(const std::vector<std::int32\_t>& v)

**Variables shall not be implicitly captured in a lambda expression.**

Capturing variables explicitly helps document the intention of the author. It also allows for different variables to be explicitly captured by copy or by reference within the lambda

It is allowed to implicitly capture variables with non-automatic storage duration.

<sup>1</sup> // \$Id: A5-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> std::for\_each(v.begin(), v.end(), [&](std::int32\_t lhs) {

<sup>13</sup> std::for\_each(v.begin(), v.end(), [&sum](std::int32\_t lhs) {

**Rule A5-1-3 (required, implementation, automated)**

**expression.**

can be called without any parameters.

include (), even though it is not strictly required.

**Rationale**

**Example**

<sup>3</sup> void Fn()

<sup>9</sup> ++i; <sup>10</sup> ++j;

**See also**

**objects.**

**Rationale**

**Example**

90 of 510

<sup>2</sup> #include <cstdint>

<sup>4</sup> {

<span id="page-89-0"></span><sup>12</sup> }

<sup>2</sup> #include <cstdint>

<sup>5</sup> std::int32\_t i = 0; <sup>6</sup> std::int32\_t j = 0;

<sup>11</sup> }; // Compliant

[expression](http://www.codingstandard.com/rule/5-1-5-include-a-possibly-empty-parameter-list-in-every-lambda-expression)

to the lifetime of the lambda.

reference-captured object is accessed.

<sup>8</sup> auto lambda2 = [&i, &j]() {

**Parameter list (possibly empty) shall be included in every lambda**

<sup>1</sup> // \$Id: A5-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> auto lambda1 = [&i, &j] { ++i, ++j; }; // Non-compliant

**Rule A5-1-4 (required, implementation, automated)**

The lambda-declarator is optional in a lambda expression and results in a closure that

To avoid any visual ambiguity with other C++ constructs, it is recommended to explicitly

• HIC++ v4.0 [\[9\]](#page-382-4): [5.1.5 Include a \(possibly empty\) parameter list in every lambda](http://www.codingstandard.com/rule/5-1-5-include-a-possibly-empty-parameter-list-in-every-lambda-expression)

**A lambda expression object shall not outlive any of its reference-captured**

When an object is captured by reference in a lambda, lifetime of the object is not tied

If a lambda object leaves the scope of one of its reference-captured object, the execution of the lambda expression results in an undefined behavior once the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A5-1-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>3</sup> #include <functional>

<sup>8</sup> i = 100; <sup>9</sup> return i;

<sup>6</sup> std::int32\_t i = 12;

<sup>10</sup> }); // Non-compliant

<sup>14</sup> std::int32\_t i = 12;

<sup>19</sup> auto lambda1 = F();

<sup>21</sup> auto lambda2 = G();

[thread.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f53-avoid-capturing-by-reference-in-lambdas-that-will-be-used-nonlocally-including-returned-stored-on-the-heap-or-passed-to-another-thread)

**explicitly specified.**

problem should not be ignored.

<sup>5</sup> {

<sup>11</sup> }

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> {

<span id="page-90-0"></span><sup>23</sup> }

<sup>17</sup> void Fn()

**See also**

**Rationale**

**Example**

91 of 510

<sup>4</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> void Fn() noexcept

<sup>4</sup> std::function<std::int32\_t()> F()

<sup>12</sup> std::function<std::int32\_t()> G()

<sup>15</sup> return ([i]() mutable -> std::int32\_t { return ++i; }); // Compliant

• SEI CERT C++ [\[10\]](#page-382-5): [EXP61-CPP. A lambda object must not outlive any of its](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP61-CPP.+A+lambda+object+must+not+outlive+any+of+its+reference+captured+objects)

• C++ Core Guidelines [\[11\]](#page-382-6): F.53: [Avoid capturing by reference in lambdas that will](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f53-avoid-capturing-by-reference-in-lambdas-that-will-be-used-nonlocally-including-returned-stored-on-the-heap-or-passed-to-another-thread) [be used nonlocally, including returned, stored on the heap, or passed to another](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f53-avoid-capturing-by-reference-in-lambdas-that-will-be-used-nonlocally-including-returned-stored-on-the-heap-or-passed-to-another-thread)

If a non-void return type lambda expression does not specify its return type, then it may

Note that, while the return type is specified, implicit conversion between type of returned value and return type specified in the lambda expression may occur. This

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>20</sup> std::int32\_t i = lambda1(); // Undefined behavior

**Rule A5-1-6 (advisory, implementation, automated)**

**Return type of a non-void return type lambda expression should be**

be confusing which type it returns. It leads to developers confusion.

<sup>1</sup> // \$Id: A5-1-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>22</sup> i = lambda2(); // lambda2() returns 13

[reference captured objects.](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP61-CPP.+A+lambda+object+must+not+outlive+any+of+its+reference+captured+objects)

<sup>7</sup> return ([&i]() -> std::int32\_t {

auto lambda1 = []() -> std::uint8\_t {

 auto x = lambda1(); // Type of x is std::uint8\_t auto y = lambda2(); // What is the type of y?

**Rule A5-1-7 (required, implementation, automated)**

**A lambda shall not be an operand to decltype or typeid.**

}; // Non-compliant - returned type is not specified

"The type of the lambda-expression (which is also the type of the closure object) is a

Each lambda expression has a different unique underlying type, and therefore the type is not to be used as a decltype or typeid argument. It is allowed to use it as a template

unique, unnamed non-union class type [...]" [C++14 Language Standard] [\[3\]](#page-382-1)

// \$Id: A5-1-7.cpp 289815 2017-10-06 11:19:11Z michal.szczepankiewicz \$

if (typeid(lambda1) == typeid(lambda2)) // Non-compliant - types of lambda1

// v.push\_back([]() { return 1; }); // Compilation error, type of pushed

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// using mylambda\_t = decltype([](){ return 1; }); // Non-compliant -

// and lambda2 are different

 auto lambda1 = []() -> std::int8\_t { return 1; }; auto lambda2 = []() -> std::int8\_t { return 1; };

std::vector<decltype(lambda1)> v; // Non-compliant

// lambda is different than decltype(lambda1)

std::uint8\_t ret = 0U;

 // ... return ret; }; // Compliant auto lambda2 = []() {

 // ... return 0U;

**See also**

**Rationale**

**Example**

void Fn()

{

{

}

// ...

92 of 510

// compilation error

 #include <cstdint> #include <functional> #include <vector>

parameter and a function argument.

• none

<span id="page-91-0"></span>}

auto lambda3 = []() { return 2; };

// compile-time

{

<span id="page-92-0"></span>}

{

 } } 

// ...

void Foo(T t);

void Bar()

**See also**

• none

**expression.**

**Rationale**

the code.

**Example**

void Fn1()

f2();

f4();

93 of 510

{

#include <cstdint>

 std::int16\_t x = 0; auto f1 = [&x]() {

auto f2 = []() {}; // Non-compliant

auto f4 = []() {}; // Non-compliant

template <typename T>

Foo([]() {}); // Compliant

// declarations

 std::function<std::int32\_t()> f1 = []() { return 3; }; std::function<std::int32\_t()> f2 = []() { return 3; };

**Rule A5-1-8 (advisory, implementation, automated)**

**Lambda expressions should not be defined inside another lambda**

// \$Id: A5-1-8.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

Defining lambda expressions inside other lambda expressions reduces readability of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 using lambda3\_t = decltype(lambda3); // Non-compliant - lambda3\_t type can // not be used for lambda expression

// lambda3\_t lambda4 = []() { return 2; }; // Conversion error at

if (typeid(f1) == typeid(f2)) // Compliant - types are equal

}

{

}

f1();

void Fn2()

<span id="page-93-0"></span>f5();

**See also**

**Rationale**

one place.

**Example**

{

{

}

{

 } } 

// ...

// ...

94 of 510

 #include <algorithm> #include <cstdint> #include <vector>

void Fn1(const std::vector<int16\_t> &v)

 if (std::none\_of(v.begin(), v.end(), [] (int16\_t i) { return i < 0; }))

 else if (std::all\_of(v.begin(), v.end(), [] (int16\_t i) { return i < 0; }))

void Fn2(const std::vector<int16\_t> &v)

• none

**Rule A5-1-9 (advisory, implementation, automated)**

// \$Id: A5-1-9.cpp 307019 2018-02-09 15:16:47Z christof.meerwald \$

// Non-compliant: identical unnamed lambda expression

**function or a named lambda expression.**

**Identical unnamed lambda expressions shall be replaced with a named**

Code duplication reduces readability and maintainability as it might not be obvious that the lambda expressions are identical and any changes need to be applied in more than

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}; // Non-compliant

 auto f5 = []() { // Implementation }; // Compliant

<sup>22</sup> {

25

<sup>27</sup> {

<sup>29</sup> }

<sup>31</sup> {

<sup>33</sup> } <sup>34</sup> }

<sup>28</sup> // ...

<sup>32</sup> // ...

**See also**

**See also**

95 of 510

<sup>23</sup> // Compliant: re-using lambda expression

[function object in one place only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda)

**class by means of dynamic\_cast.**

<span id="page-94-0"></span>**6.5.2 Postfix expressions**

See MISRA C++ 2008 [\[7\]](#page-382-2)

cases).

**polymorphic types.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<sup>24</sup> auto is\_negative = [] (int16\_t i) { return i < 0; };

<sup>30</sup> else if (std::all\_of(v.begin(), v.end(), is\_negative))

**Rule M5-2-2 (required, implementation, automated)**

**Rule M5-2-3 (advisory, implementation, automated)**

• C++ Core Guidelines [\[11\]](#page-382-6): T.141: [Use an unnamed lambda if you need a simple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda)

**A pointer to a virtual base class shall only be cast to a pointer to a derived**

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 178: Down casting (casting from base to derived class) shall only be allowed through one of the following mechanism: Virtual functions that act like dynamic casts (most likely useful in relatively simple cases); Use of the visitor (or similar) pattern (most likely useful in complicated

**Casts from a base class to a derived class should not be performed on**

Note: Type is polymorphic if it declares or inherits at least one virtual function.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>26</sup> if (std::none\_of(v.begin(), v.end(), is\_negative))

**Rule A5-2-1 (advisory, implementation, automated)**

Implementations of dynamic\_cast mechanism are unsuitable for use with real-time

If dynamic casting is essential for your program, usage of its custom implementation should be considered. Also, usage of the dynamic\_cast can be replaced with

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 178: Down casting (casting from base to derived class) shall only be allowed through one of the following mechanism: Virtual functions that act like dynamic casts (most likely useful in relatively simple cases); Use of the visitor (or similar) pattern (most likely useful in complicated

• C++ Core Guidelines [\[11\]](#page-382-6): [C.146: Use dynamic\\_cast where class hierarchy](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

systems where low memory usage and determined performance are essential.

<sup>1</sup> // \$Id: A5-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**dynamic\_cast should not be used.**

polymorphism, i.e. virtual functions.

<sup>5</sup> virtual void F() noexcept;

<sup>10</sup> void F() noexcept override {}

<sup>19</sup> // Use B class interface

<sup>23</sup> // Use A class interface

[navigation is unavoidable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

<sup>15</sup> B\* bptr = dynamic\_cast<B\*>(aptr); // Non-compliant

<sup>12</sup> void Fn(A\* aptr) noexcept

<sup>17</sup> if (bptr != nullptr)

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>9</sup> public:

<sup>14</sup> // ...

<sup>7</sup> class B : public A

<sup>3</sup> {

<sup>6</sup> };

<sup>8</sup> {

<sup>11</sup> };

<sup>13</sup> {

16

<sup>18</sup> {

<sup>20</sup> } <sup>21</sup> else <sup>22</sup> {

<span id="page-95-0"></span><sup>24</sup> } <sup>25</sup> }

**See also**

96 of 510

cases).

• Journal of Computing Science and Engineering, Damian Dechev, Rabi Mahapatra, Bjarne Stroustrup: [Practical and Verifiable C++ Dynamic Cast for](http://www.stroustrup.com/fdc_jcse.pdf)

• Software-Practice and Experience, Michael Gibbs and Bjarne Stroustrup: [Fast](http://www.stroustrup.com/fast_dynamic_casting.pdf)

C-style casts are more dangerous than the C++ named conversion operators. The Cstyle casts are difficult to locate in large programs and the intent of the conversion is

• C-style casts enable most any type to be converted to most any other type without

• C-style cast syntax is difficult to identify for both reviewers and tools. Consequently, both the location of conversion expressions as well as the subsequent analysis of the conversion rationale proves difficult for C-style casts

Thus, C++ introduces casts (const\_cast, dynamic\_cast, reinterpret\_cast, and static\_cast) that address these problems. These casts are not only easy to identify,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

but they also explicitly communicate the developer's intent for applying a cast.

<sup>1</sup> // \$Id: A5-2-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

[Hard Real-Time Systems.](http://www.stroustrup.com/fdc_jcse.pdf)

**Rule A5-2-2 (required, implementation, automated)**

**Traditional C-style casts shall not be used.**

Traditional C-style casts raise several concerns:

any indication of the reason for the conversion

[dynamic casting.](http://www.stroustrup.com/fast_dynamic_casting.pdf)

**Rationale**

not explicit.

**Example**

<sup>3</sup> class C

<sup>5</sup> public:

<sup>11</sup> public:

<sup>19</sup> return 7;

97 of 510

<sup>4</sup> {

<sup>8</sup> };

<sup>10</sup> {

<sup>13</sup> }; <sup>14</sup> class E

<sup>15</sup> { <sup>16</sup> };

<sup>18</sup> {

<sup>20</sup> }

<sup>2</sup> #include <cstdint>

<sup>9</sup> class D : public C

<sup>6</sup> explicit C(std::int32\_t) {} <sup>7</sup> virtual void Fn() noexcept {}

<sup>12</sup> void Fn() noexcept override {}

<sup>17</sup> std::int32\_t G() noexcept

<sup>21</sup> void F() noexcept(false)

<sup>29</sup> std::int16\_t x1 = 20;

<sup>32</sup> std::int32\_t x4 = 10;

<sup>25</sup> const C a3(5);

<sup>23</sup> C a1 = C{10}; // Compliant <sup>24</sup> C\* a2 = (C\*)(&a1); // Non-compliant

<sup>26</sup> C\* a4 = const\_cast<C\*>(&a3); // Compliant - violates another rule <sup>27</sup> E\* d1 = reinterpret\_cast<E\*>(a4); // Compliant - violates another rule <sup>28</sup> D\* d2 = dynamic\_cast<D\*>(a2); // Compliant - violates another rule

• MISRA C++ 2008 [\[7\]](#page-382-2): 5-2-4 C-style casts (other than void casts) and functional

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 185 C++ style casts (const\_cast, reinterpret\_cast, and static\_cast) shall be used instead of the traditional C-style

**A cast shall not remove any const or volatile qualification from the type of a**

Removal of the const or volatile qualification may not meet developer expectations as

Note that either const\_cast and traditional C-style casts that remove const or volatile

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A5-2-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>6</sup> '\0'; // Non-compliant - const qualification removed

notation casts (other than explicit constructor calls) shall not be used.

<sup>30</sup> std::int32\_t x2 = static\_cast<std::int32\_t>(x1); // Compliant <sup>31</sup> std::int32\_t x3 = (std::int32\_t)x1; // Non-compliant

 float f1 = static\_cast<float>(x4); // Compliant float f2 = (float)x4; // Non-compliant std::int32\_t x5 = static\_cast<std::int32\_t>(f1); // Compliant std::int32\_t x6 = (std::int32\_t)f1; // Non-compliant (void)G(); // Non-compliant static\_cast<void>(G()); // Compliant

**Rule A5-2-3 (required, implementation, automated)**

<sup>22</sup> {

<span id="page-97-0"></span><sup>39</sup> }

**See also**

casts.

**Rationale**

**Example**

98 of 510

<sup>4</sup> {

<sup>7</sup> }

<sup>2</sup> #include <cstdint>

**pointer or reference.**

it may lead to undefined behavior.

<sup>3</sup> void F1(const char\* str) noexcept(false)

qualification shall not be used.

<sup>5</sup> \*(const\_cast<char\*>(str)) =

<sup>16</sup> C\* a2 = const\_cast<C\*>(&a1); // Non-compliant - const qualification removed <sup>17</sup> C\* a3 = (C\*)&a1; // Non-compliant - const qualification removed

<sup>28</sup> (std::int32\_t\*)ptr1; // Non-compliant - volatile qualification removed

**A cast shall not convert a pointer to a function to any other pointer type,**

Use of reinterpret\_cast may violate type safety and cause the program to access a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A5-2-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• MISRA C++ 2008 [\[7\]](#page-382-2): 5-2-5 A cast shall not remove any const or volatile

<sup>8</sup> class C

<sup>10</sup> public:

<sup>11</sup> explicit C(std::int32\_t) {}

<sup>19</sup> extern volatile std::int32\_t\* F3() noexcept;

<sup>24</sup> std::int32\_t\* ptr2 = const\_cast<std::int32\_t\*>(

<sup>25</sup> ptr1); // Non-compliant - volatile qualification removed

qualification from the type of a pointer or reference.

**Rule M5-2-6 (required, implementation, automated)**

**Rule A5-2-4 (required, implementation, automated)**

**including a pointer to function type.**

**reinterpret\_cast shall not be used.**

variable as if it were of another, unrelated type.

<sup>22</sup> volatile std::int32\_t\* ptr1 = F3();

<sup>13</sup> void F2() noexcept(false)

<sup>15</sup> C const a1 = C(10);

<sup>27</sup> std::int32\_t\* ptr3 =

See MISRA C++ 2008 [\[7\]](#page-382-2)

<sup>20</sup> void F4() noexcept

<sup>23</sup> // ...

<sup>26</sup> // ...

**See also**

**Rationale**

**Example**

99 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string> <sup>4</sup> void F1() noexcept

<sup>9</sup> {

<sup>12</sup> };

<sup>14</sup> {

<sup>18</sup> }

<sup>21</sup> {

<span id="page-98-0"></span><sup>29</sup> }

std::int32\_t\* ptr = reinterpret\_cast<std::int32\_t\*>(&str); // Non-compliant

{

}

{

 }; class B

{

};

 { };

 { };

{

}

struct A

public:

private:

 std::int32\_t x; std::int32\_t y;

virtual ~B() {}

std::int32\_t x;

class C : public B

class D : public B

A\* a2 = (A\*)

D d;

**See also**

100 of 510

void F2(A\* ptr) noexcept

std::int32\_t num = 0;

B\* b1 = reinterpret\_cast<B\*>(ptr); // Non-compliant

A\* a1 = reinterpret\_cast<A\*>(num); // Non-compliant

B\* b2 = reinterpret\_cast<B\*>(num); // Non-compliant

// A5-2-2. Cross-cast.

**contain binary operators.**

num; // Compliant with this rule, but non-compliant with Rule A5-2-2.

C\* c2 = (C\*)&d; // Compliant with this rule, but non-compliant with Rule

converted to an unrelated pointer type, either directly or indirectly.

**The operands of a logical && or \\ shall be parenthesized if the operands**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): [Type.1: Don't use reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-reinterpretcast)

**Rule A5-2-6 (required, implementation, automated)**

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 5-2-7 An object with pointer type shall not be

C\* c1 = reinterpret\_cast<C\*>(&d); // Non-compliant - cross cast

<span id="page-99-0"></span>B\* b3 = &d; // Compliant - class D is a subclass of class B

std::string str = "Hello";

Parentheses are required to add clarity in logical expressions making code easier to

• MISRA C++ 2008 [\[7\]](#page-382-2): M5-2-1: Each operand of a logical && or || shall be a postfix

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 158: The operands of a logical && or \\ shall

• C++ Core Guidelines [\[11\]](#page-382-6): ES.41: [If in doubt about operator precedence,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es41-if-in-doubt-about-operator-precedence-parenthesize)

**An object with integer type or pointer to void type shall not be converted to**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

be parenthesized if the operands contain binary operators.

**Rule M5-2-8 (required, implementation, automated)**

**Rule M5-2-9 (required, implementation, automated)**

**A cast shall not convert a pointer type to an integral type.**

review versus code based only C++ operator precedence rules.

**Rationale**

**Example**

2

4

<sup>6</sup> {

<sup>8</sup> {

<sup>10</sup> }

<sup>12</sup> {

<sup>14</sup> } <sup>15</sup> else <sup>16</sup> {

<sup>18</sup> }

<span id="page-100-0"></span><sup>20</sup> return;

**See also**

19

<sup>21</sup> }

<sup>1</sup> // \$Id: A5-2-6.cpp\$

<sup>3</sup> #include <cstdint>

<sup>9</sup> // do some work

<sup>13</sup> // do some work

<sup>17</sup> // do some work

expression.

[parenthesize](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es41-if-in-doubt-about-operator-precedence-parenthesize)

See MISRA C++ 2008 [\[7\]](#page-382-2)

101 of 510

**an object with pointer type.**

<sup>5</sup> void Fn(std::int32\_t value) noexcept

<sup>7</sup> if (value > 0 && value < 3) // Non-compliant

<sup>11</sup> else if ((value > 1) && (value < 2)) // Compliant

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**overloaded.**

**Rationale**

to hold the data.

**Example**

102 of 510

<sup>6</sup> {

 #include <array> #include <cstdint> #include <iostream> void Fn1() noexcept

term iterator includes pointers.

dereferencing such an iterator is not.

only.

Note: Obligation level changed.

Note: Obligation level changed.

**other operators in an expression.**

**Rule M5-2-10 (required, implementation, automated)**

**Rule M5-2-11 (required, implementation, automated)**

**Rule A5-2-5 (required, implementation, automated)**

**The comma operator, && operator and the || operator shall not be**

**An array or container shall not be accessed beyond its range.**

To avoid undefined behavior, range checks should be coded to ensure that container access via iterator arithmetic or subscript operator is within defined bounds. This could also be achieved by accessing an array via a subscript operator with constant indices

When copying data via standard library algorithms (such as std::copy or std::transform), the target destination must be guaranteed to be large enough

Note: This rule applies to C-style arrays and all other containers (including std::basic\_string) that access their elements via iterators or via an index. The

Note: Calculating an iterator one past the last element of the array is well defined, but

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A5-2-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**The increment (**++**) and decrement (**−−**) operators shall not be mixed with**

 constexpr std::int32\_t arraySize = 16; std::int32\_t array[arraySize]{0};

// is less than ArraySize

 // is less than ArraySize for (std::int32\_t idx = 0; idx < 20; ++idx)

array[0]; // Compliant - access with constant literal that

array[12]; // Compliant - access with constant literal that

array[idx]; // Non-compliant - access beyond ArraySize

\*(array + shift); // Non-compliant - access beyond ArraySize bounds

array[index]; // Non-compliant - index may exceed the ArraySize bounds

std::int32\_t elem6 = array[index]; // Compliant - range check coded

array[10]; // Compliant - access with constant literal that

 array.at(50); // Compliant - at() method provides a // range check, throwing an exception if

// input exceeds the bounds

array[index]; // Non-compliant - access beyond ArraySize bounds

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// bounds, which has 16 elements

std::int32\_t elem1 =

std::int32\_t elem2 =

std::int32\_t elem3 =

 std::int32\_t shift = 25; std::int32\_t elem4 =

 std::int32\_t index = 0; std::cin >> index; std::int32\_t elem5 =

if (index < arraySize)

 constexpr std::int32\_t arraySize = 32; std::array<std::int32\_t, arraySize> array;

// is less than ArraySize

void Fn2() noexcept

array.fill(0);

std::int32\_t elem1 =

 std::int32\_t index = 40; std::int32\_t elem2 =

std::int32\_t elem3 =

catch (std::out\_of\_range&)

// Handle an error

{

}

{

 } }

 try {

}

{

103 of 510

{

<sup>60</sup> for (auto&& e : array) // The std::array provides a possibility to iterate

• HIC++ v4.0 [\[9\]](#page-382-4): 5.2.1: [Ensure that pointer or array access is demonstrably within](http://www.codingstandard.com/rule/5-2-1-ensure-that-pointer-or-array-access-is-demonstrably-within-bounds-of-a-valid-object/)

**An identifier with array type passed as a function argument shall not decay**

• C++ Core Guidelines [\[11\]](#page-382-6): C.152: [Never assign a pointer to an array of derived](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c152-never-assign-a-pointer-to-an-array-of-derived-class-objects-to-a-pointer-to-its-base)

• C++ Core Guidelines [\[11\]](#page-382-6): R.2: [In interfaces, use raw pointers to denote](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r2-in-interfaces-use-raw-pointers-to-denote-individual-objects-only)

• C++ Core Guidelines [\[11\]](#page-382-6): I.13: [Do not pass an array as a single pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#i13-do-not-pass-an-array-as-a-single-pointer)

**Each operand of the ! operator, the logical && or the logical || operators**

**The unary minus operator shall not be applied to an expression whose**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>61</sup> // over its elements with range-based loop

**Rule M5-2-12 (required, implementation, automated)**

**Rule M5-3-1 (required, implementation, automated)**

**Rule M5-3-2 (required, implementation, automated)**

[class objects to a pointer to its base.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c152-never-assign-a-pointer-to-an-array-of-derived-class-objects-to-a-pointer-to-its-base)

[individual objects \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r2-in-interfaces-use-raw-pointers-to-denote-individual-objects-only)

<span id="page-103-0"></span>**6.5.3 Unary expressions**

**shall have type bool.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

104 of 510

**underlying type is unsigned.**

<sup>58</sup> }

<sup>62</sup> {

<span id="page-103-1"></span><sup>64</sup> } <sup>65</sup> }

**See also**

**to a pointer.**

**See also**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<sup>63</sup> // Iterate over all elements

[bounds of a valid object.](http://www.codingstandard.com/rule/5-2-1-ensure-that-pointer-or-array-access-is-demonstrably-within-bounds-of-a-valid-object/)

59

**Rule M5-3-3 (required, implementation, automated)**

**Rule M5-3-4 (required, implementation, automated)**

**Rule A5-3-1 (required, implementation, non-automated)**

circumstances, makes the code more difficult to maintain.

**Evaluation of the operand to the sizeof operator shall not contain side**

**Evaluation of the operand to the typeid operator shall not contain side**

The operand of typeid operator is evaluated only if it is a function call which returns a

Providing side effects to typeid operator, which takes place only under special

<sup>1</sup> // \$Id: A5-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>20</sup> typeid(SideEffects()); // Non-compliant - sideEffects() function not called <sup>21</sup> typeid(A::F1()); // Non-compliant - A::f1() functions called to determine

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**The unary & operator shall not be overloaded.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

reference to a polymorphic type.

**effects.**

**effects.**

**Rationale**

**Example**

<sup>4</sup> {

<sup>7</sup> }

<sup>9</sup> {

13

<sup>16</sup> }; <sup>17</sup> A A::a;

<sup>19</sup> {

<span id="page-104-0"></span><sup>23</sup> }

<sup>8</sup> class A

<sup>10</sup> public:

<sup>14</sup> private: <sup>15</sup> static A a;

105 of 510

<sup>2</sup> #include <typeinfo>

<sup>5</sup> // Implementation <sup>6</sup> return true;

<sup>12</sup> virtual ~A() {}

<sup>18</sup> void F2() noexcept(false)

<sup>3</sup> bool SideEffects() noexcept

<sup>11</sup> static A& F1() noexcept { return a; }

<sup>22</sup> // the polymorphic type

• HIC++ v4.0 [\[9\]](#page-382-4): [5.1.6 Do not code side effects into the right-hand operands of:](http://www.codingstandard.com/rule/5-1-6-do-not-code-side-effects-into-the-right-hand-operands-of-sizeof-typeid-or-a-function-passed-to-condition_variablewait/)

Note: It is required requires that a pointer is checked for non-NULL status before de-

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

&&[, ||, sizeof, typeid or a function passed to condition\\_variable::wait.](http://www.codingstandard.com/rule/5-1-6-do-not-code-side-effects-into-the-right-hand-operands-of-sizeof-typeid-or-a-function-passed-to-condition_variablewait/)

**Rule A5-3-2 (required, implementation, partially automated)**

Dereferencing a NULL pointer leads to undefined behavior.

// \$Id: A5-3-2.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

std::uint32\_t GetA() const noexcept { return a; }

//non-compliant, not checking if pointer is invalid

**Null pointers shall not be dereferenced.**

**See also**

**Rationale**

**Example**

 }; 

{

{

}

{

class A

public:

private:

referencing occurs.

 #include <iostream> #include <memory> #include <cstdint>

std::uint32\_t a;

int main(void)

return 0;

**See also**

106 of 510

decltype(l) r;

A(std::uint32\_t a) : a(a) {}

bool Sum(const A\* lhs, const A\* rhs)

return lhs->GetA() + rhs->GetA();

auto l = std::make\_shared<A>(3);

auto sum = Sum(l.get(), r.get());

std::cout << sum << std::endl;

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 174: The null pointer shall not be de-

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): EXP34-C: [Do not dereference null](https://wiki.sei.cmu.edu/confluence/display/c/EXP34-C.+Do+not+dereference+null+pointers)

Incomplete class types are forward declared class types, for which the compiler has not yet seen a definition. It is undefined behavior if a pointer to an incomplete class type is deleted, and the class has a non-trivial destructor or a deallocation function. This rule prohibits deletion of such a pointer even in the harmless case of a trivially destructible class type without a deallocation function, since a non-trivial destructor or

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): ES.65: [Don't dereference an invalid pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es65-dont-dereference-an-invalid-pointer)

**Rule A5-3-3 (required, implementation, automated) Pointers to incomplete class types shall not be deleted.**

a deallocation function may be added later as the code evolves.

<sup>1</sup> // \$Id: A5-3-3.cpp 309184 2018-02-26 20:38:28Z jan.babst \$

<sup>3</sup> // Non-compliant: At the point of deletion, pimpl points

<sup>12</sup> ~Bad() { delete pimpl; } // violates A18-5-2

<sup>15</sup> // Compliant: At the point of deletion, pimpl points to

referenced.

[pointers.](https://wiki.sei.cmu.edu/confluence/display/c/EXP34-C.+Do+not+dereference+null+pointers)

**Rationale**

**Example**

<sup>5</sup> class Bad

<sup>10</sup> public: <sup>11</sup> // ...

<sup>19</sup> class Good

<sup>24</sup> public: <sup>25</sup> // ... <sup>26</sup> ~Good();

107 of 510

<sup>21</sup> class Impl; <sup>22</sup> Impl\* pimpl;

<sup>7</sup> class Impl; <sup>8</sup> Impl\* pimpl;

<sup>4</sup> // to an incomplete class type.

<sup>16</sup> // a complete class type.

<sup>18</sup> // In a header file ...

2

<sup>6</sup> {

9

<sup>13</sup> }; 14

17

23

<sup>27</sup> }; 28

<sup>20</sup> {

// In an implementation file ...

// Good::Impl is a complete type now

delete pimpl; // violates A18-5-2

// definition is just the default one.

std::unique\_ptr<Impl> pimpl;

// In an implementation file ...

Better::~Better() = default;

// Better::Impl is a complete type now

[to incomplete classes.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP57-CPP.+Do+not+cast+or+delete+pointers+to+incomplete+classes)

<span id="page-107-0"></span>**6.5.5 Pointer-to-member**

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 5.3.5: [expr.delete]

// and conforming to A18-5-2.

// In a header file ...

 #include <memory> class Better

class Impl;

class Better::Impl

 public: // ... ~Better();

// ...

**See also**

108 of 510

// Compliant: Contemporary solution using std::unique\_ptr

 // Note that std::unique\_ptr<Impl> requires Impl to be a complete type // at the point where pimpl is deleted and thus automatically enforces

// implementation file when Better::Impl is a complete type, even if the

// A5-3-3. This is the reason why the destructor of Better must be defined in an

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): EXP57-CPP: [Do not cast or delete pointers](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP57-CPP.+Do+not+cast+or+delete+pointers+to+incomplete+classes)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

class Good::Impl

// ...

Good::~Good()

{

};

{

 } 

{

 }; 

{

};

**Rule A5-5-1 (required, implementation, automated)**

• The pointer to member is a null pointer.

pointer to member refers.

virtual ~A() = default;

 virtual ~AA() = default; virtual void foo() { }

static AA::ptr foo\_ptr2;

(a->\*foo\_ptr1)(); // non-compliant

AA::ptr B::foo\_ptr2;

A\* a = new A();

AA\* aa = new AA();

int main(void)

delete a;

delete aa;

return 0;

109 of 510

using ptr = void (AA::\*)();

class AA : public A

**Rationale**

cases:

**Example**

class A

public:

public:

class B

public:

{

 }; 

{

 }; 

{

 }; 

{

**A pointer to member shall not access non-existent class members.**

// \$Id: A5-5-1.cpp 302200 2017-12-20 17:17:08Z michal.szczepankiewicz \$

void (A::\*foo\_ptr1)() = static\_cast<void(A::\*)()>(&AA::foo);

(aa->\*B::foo\_ptr2)(); // non-compliant, not explicitly initialized

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Usage of a pointer-to-member expression leads to undefined behavior in the following

• The dynamic type of the object does not contain the member to which the called

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): OOP55-CPP: [Do not use pointer-to-](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP55-CPP.+Do+not+use+pointer-to-member+operators+to+access+nonexistent+members)

**The right hand operand of the integer division or remainder operators shall**

The result is undefined if the right hand operand of the integer division or the remainder

[member operators to access nonexistent members](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP55-CPP.+Do+not+use+pointer-to-member+operators+to+access+nonexistent+members)

**Rule A5-6-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A5-6-1.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

<sup>4</sup> std::int32\_t Division1(std::int32\_t a, std::int32\_t b) noexcept

<sup>6</sup> return (a / b); // Non-compliant - value of b could be zero

<sup>14</sup> return (a / b); // Compliant - value of b checked before division

<sup>18</sup> std::int32\_t x = 20 / 0; // Non-compliant - undefined behavior

<sup>21</sup> 0); // Preconditions check will throw a runtime\_error from

• HIC++ v4.0 [\[9\]](#page-382-4): [5.5.1 Ensure that the right hand operand of the division or](http://www.codingstandard.com/section/5-5-multiplicative-operators/)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<sup>23</sup> std::int32\_t remainder = 20 % 0; // Non-compliant - undefined behavior

<sup>8</sup> std::int32\_t Division2(std::int32\_t a, std::int32\_t b)

<sup>19</sup> x = Division1(20, 0); // Undefined behavior

[remainder operators is demonstrably non-zero.](http://www.codingstandard.com/section/5-5-multiplicative-operators/)

<sup>22</sup> // division2() function

<sup>12</sup> throw std::runtime\_error("Division by zero error");

<sup>38</sup> }

**See also**

**Rationale**

**Example**

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> {

<sup>13</sup> }

<sup>16</sup> double Fn()

**See also**

110 of 510

<sup>20</sup> x = Division2(20,

<sup>15</sup> }

<sup>17</sup> {

<sup>24</sup> }

operator is zero.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>10</sup> if (b == 0)

<span id="page-109-0"></span>**6.5.6 Multiplicative operators**

**not be equal to zero.**

• C++ Core Guidelines [\[11\]](#page-382-6): [ES.105: Don't divide by zero.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-zeroaes105-dont-divide-by-zero)

**Rule M5-8-1 (required, implementation, partially automated)**

**Rule A5-10-1 (required, implementation, automated)**

**The right hand operand of a shift operator shall lie between zero and one less than the width in bits of the underlying type of the left hand operand.**

**A pointer to member virtual function shall only be tested for equality with**

The result of equality comparison between pointer to member virtual function and anything other than null-pointer-constant (i.e. nullptr, see: [A4-10-1\)](#page-72-0) is unspecified.

• HIC++ v4.0 [\[9\]](#page-382-4): [5.7.2 Ensure that a pointer to member that is a virtual function is](http://www.codingstandard.com/rule/5-7-2-ensure-that-a-pointer-to-member-that-is-a-virtual-function-is-only-compared-with-nullptr/)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<sup>1</sup> // \$Id: A5-10-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<span id="page-110-0"></span>**6.5.8 Shift operators**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-110-1"></span>**6.5.10 Equality operators**

**null-pointer-constant.**

<sup>5</sup> virtual ~A() = default; <sup>6</sup> void F1() noexcept {} <sup>7</sup> void F2() noexcept {}

<sup>8</sup> virtual void F3() noexcept {}

 bool b1 = (&A::F1 == &A::F2); // Compliant bool b2 = (&A::F1 == nullptr); // Compliant bool b3 = (&A::F3 == nullptr); // Compliant bool b4 = (&A::F3 != nullptr); // Compliant bool b5 = (&A::F3 == &A::F1); // Non-compliant

[only compared \(==\) with nullptr.](http://www.codingstandard.com/rule/5-7-2-ensure-that-a-pointer-to-member-that-is-a-virtual-function-is-only-compared-with-nullptr/)

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>11</sup> void Fn()

**See also**

111 of 510

<sup>3</sup> {

<sup>9</sup> }; 10

<sup>12</sup> {

<sup>18</sup> }

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 97.1 Neither operand of an equality operator

**The right hand operand of a logical &&, || operators shall not contain side**

**The ternary conditional operator shall not be used as a sub-expression.**

operators makes the code less readable and more difficult to maintain.

<sup>1</sup> // \$Id: A5-16-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>12</sup> x + (i == 0 ? (x >= 0 ? x : -x) : i); // Non-compliant - nested <sup>13</sup> // conditional operator

<sup>19</sup> : (j > 0 ? j : 0)); // Non-compliant - nested conditional operator

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> // and used as a <sup>15</sup> // sub-expression

Using the result of the ternary conditional operator as an operand or nesting conditional

(== or !=) shall be a pointer to a virtual member function.

**Rule M5-14-1 (required, implementation, automated)**

**Rule A5-16-1 (required, implementation, automated)**

<span id="page-111-0"></span>**6.5.14 Logical AND operator**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-111-1"></span>**6.5.16 Conditional operator**

<sup>3</sup> constexpr bool Fn1(std::int32\_t x)

<sup>5</sup> return (x > 0); // Compliant

<sup>7</sup> std::int32\_t Fn2(std::int32\_t x)

<sup>18</sup> ? (j > 0 ? i + j : i)

<sup>9</sup> std::int32\_t i = (x >= 0 ? x : 0); // Compliant

**effects.**

**Rationale**

**Example**

<sup>4</sup> {

<sup>6</sup> }

<sup>8</sup> {

<sup>20</sup> }

10

<sup>2</sup> #include <cstdint>

<sup>11</sup> std::int32\_t j =

<sup>16</sup> return ( <sup>17</sup> i > 0

**See also**

112 of 510

• HIC++ v4.0 [\[9\]](#page-382-4): [5.8.1 Do not use the conditional operator \(?:\) as a sub-](http://www.codingstandard.com/rule/5-8-1-do-not-use-the-conditional-operator-as-a-sub-expression/)

**The semantic equivalence between a binary operator and its assignment**

<span id="page-112-0"></span>**6.5.18 Assignment and compound assignment operation**

**Rule M5-17-1 (required, implementation, non-automated)**

**Rule M5-18-1 (required, implementation, automated)**

**Rule M5-19-1 (required, implementation, automated)**

**Rule M6-2-1 (required, implementation, automated)**

**Assignment operators shall not be used in sub-expressions.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Evaluation of constant unsigned integer expressions shall not lead to**

**The comma operator shall not be used.**

[expression.](http://www.codingstandard.com/rule/5-8-1-do-not-use-the-conditional-operator-as-a-sub-expression/)

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-112-1"></span>**6.5.19 Comma operator**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**wrap-around.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-112-3"></span>**6.6 Statements**

Note: Obligation level changed

<span id="page-112-4"></span>**6.6.2 Expression statement**

See MISRA C++ 2008 [\[7\]](#page-382-2)

113 of 510

Note: This rule applies to bit-fields, too.

<span id="page-112-2"></span>**6.5.20 Constant expression**

**operator form shall be preserved.**

It is allowed that a condition of the form type-specifier-seq declarator uses an assignment operator. This exception is introduced because alternative mechanisms

**Move and copy assignment operators shall either move or respectively copy base classes and data members of a class, without any side effects.**

It is expected behavior that the move/copy assigned operator are only used to move/copy the object of the class type and possibly set moved-from object to a valid state. Those operators are not supposed to provide any performance overhead or side

Note: Class members that are not essential for a class invariant may not need to be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A6-2-1.cpp 305786 2018-01-30 08:58:33Z michal.szczepankiewicz \$

for achieving the same effect are cumbersome and error-prone.

**Rule A6-2-1 (required, implementation, automated)**

effects that could affect moving or copying the object.

moved/copied (e.g. caches, debug information).

<sup>8</sup> A& operator=(const A& oth) // Compliant

**Exception**

**Rationale**

**Example**

<sup>5</sup> class A

<sup>7</sup> public:

<sup>11</sup> {

<sup>13</sup> }

<sup>18</sup> private:

<sup>16</sup> }

17

<sup>20</sup> }; <sup>21</sup> class B

<sup>22</sup> {

25

<sup>23</sup> public:

<sup>28</sup> {

<sup>9</sup> {

<sup>3</sup> #include <cstdint> <sup>4</sup> #include <utility>

<sup>10</sup> if(&oth == this)

<sup>12</sup> return \*this;

<sup>14</sup> x = oth.x; <sup>15</sup> return \*this;

<sup>19</sup> std::int32\_t x;

<sup>26</sup> //compliant

114 of 510

<sup>24</sup> ~B() { delete ptr; }

<sup>27</sup> B& operator=(B&& oth)

2

<sup>6</sup> {

if(&oth == this)

return \*this;

ptr = std::move(oth.ptr);

 // Compliant - this is not a side-effect, in this // case it is essential to leave moved-from object // in a valid state, otherwise double deletion will

x = oth.x % 2; // Non-compliant - unrelated side-effect

explicit D(std::uint32\_t a) : a(a), noOfModifications(0) {}

//compliant, not copying the debug information about number of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

{

}

}

private:

class C

public:

{

}

{

}

private:

class D

public:

{

}

115 of 510

{

}

 }; 

{

 }; 

{

 // occur. return \*this;

std::int32\_t\* ptr;

C& operator=(const C& oth)

D& operator=(const D& oth)

if(&oth == this)

return \*this;

modifications return \*this;

void SetA(std::uint32\_t aa)

a = oth.a;

if(&oth == this)

return \*this;

return \*this;

std::int32\_t x;

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 83: An assignment operator shall assign all data members and bases that affect the class invariant (a data element

The developer's intention might have been to define an unnamed local variable that would live until the end of the scope to implement the RAII pattern (Resource Acquisition Is Initialization). But as there are no unnamed variables in C++, it is in fact only creating a temporary object that gets destroyed again at the end of the full

representing a cache, for example, would not need to be copied).

**Expression statements shall not be explicit calls to constructors of**

<sup>1</sup> // \$Id: A6-2-2.cpp 326655 2018-07-20 14:58:55Z christof.meerwald \$

<sup>13</sup> // Assignment to m\_value is not protected by lock

<sup>12</sup> std::lock\_guard<std::mutex> {m\_mtx}; // Non-compliant: temporary object

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A6-2-2 (required, implementation, automated)**

<sup>79</sup> {

<sup>82</sup> }

<sup>84</sup> {

<sup>86</sup> }

<sup>88</sup> private:

**See also**

**Rationale**

expression.

<sup>3</sup> #include <cstdint> <sup>4</sup> #include <fstream> <sup>5</sup> #include <mutex>

<sup>14</sup> m\_value = value;

<sup>10</sup> void SetValue1(std::int32\_t value)

**Example**

2

6

<sup>8</sup> {

<sup>7</sup> class A

<sup>9</sup> public:

<sup>11</sup> {

<sup>15</sup> }

116 of 510

16

87

<sup>91</sup> };

<sup>81</sup> a = aa;

<sup>85</sup> return a;

<sup>89</sup> std::uint32\_t a;

<sup>80</sup> ++noOfModifications;

<sup>83</sup> std::uint32\_t GetA() const noexcept

<span id="page-115-0"></span><sup>90</sup> std::uint64\_t noOfModifications;

**temporary objects only.**

<sup>17</sup> void SetValue2(std::int32\_t value)

<sup>20</sup> m\_value = value;

<sup>24</sup> mutable std::mutex m\_mtx; <sup>25</sup> std::int32\_t m\_value;

<sup>19</sup> std::lock\_guard<std::mutex> guard{m\_mtx}; // Compliant: local variable

• C++ Core Guidelines [\[11\]](#page-382-6): ES.84: [Don't \(try to\) declare a local variable with no](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-noname)

• C++ Core Guidelines [\[11\]](#page-382-6): CP.44: [Remember to name your lock\\_guards and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-name)

<sup>28</sup> void Print(std::string const & fname, std::string const & s)

**Rule M6-2-2 (required, implementation, partially automated)**

**Rule M6-2-3 (required, implementation, automated)**

**Rule M6-3-1 (required, implementation, automated)**

**statement shall be a compound statement.**

**The statement forming the body of a switch, while, do ... while or for**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**the null statement is a white-space character.**

**Floating-point expressions shall not be directly or indirectly tested for**

**Before preprocessing, a null statement shall only occur on a line by itself; it may be followed by a comment, provided that the first character following**

<sup>30</sup> // Compliant: Not only constructing a temporary object <sup>31</sup> std::ofstream{fname}.write(s.c\_str(), s.length());

<sup>18</sup> {

<sup>21</sup> }

<sup>23</sup> private:

22

<sup>26</sup> }; 27

<sup>29</sup> {

<span id="page-116-1"></span><sup>32</sup> }

**See also**

[name](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-noname)

[unique\\_locks](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-name)

**equality or inequality.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

117 of 510

<span id="page-116-0"></span>**6.6.3 Compound statement or block**

<span id="page-117-0"></span>**6.6.4 Selection statements**

**another if statement.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

118 of 510

**switch-clause.**

**Rule M6-4-1 (required, implementation, automated)**

**Rule M6-4-2 (required, implementation, automated)**

**Rule M6-4-3 (required, implementation, automated)**

**Rule M6-4-4 (required, implementation, automated)**

**Rule M6-4-5 (required, implementation, automated)**

**Rule M6-4-6 (required, implementation, automated)**

**The final clause of a switch statement shall be the default-clause.**

**compound statement is the body of a switch statement.**

**A switch statement shall be a well-formed switch statement.**

**A switch-label shall only be used when the most closely-enclosing**

**An unconditional throw or break statement shall terminate every non-empty**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**All if ... else if constructs shall be terminated with an else clause.**

**An if ( condition ) construct shall be followed by a compound statement. The else keyword shall be followed by either a compound statement, or**

**Rule M6-4-7 (required, implementation, automated)**

**Rule A6-4-1 (required, implementation, automated)**

Note that a switch statement with no case-clauses is redundant.

<sup>9</sup> } // Non-compliant, the switch statement is redundant

<sup>24</sup> if (choice == 0) // Compliant, an equivalent if statement

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A6-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

See MISRA C++ 2008 [\[7\]](#page-382-2)

**default label.**

an if statement more naturally.

<sup>3</sup> void F1(std::uint8\_t choice) noexcept

<sup>11</sup> void F2(std::uint8\_t choice) noexcept

<sup>22</sup> } // Non-compliant, only 1 case-clause

**Rationale**

**Example**

<sup>4</sup> {

<sup>10</sup> }

<sup>12</sup> {

18

23

<sup>25</sup> {

<sup>27</sup> } <sup>28</sup> else

<sup>14</sup> {

<sup>6</sup> {

<sup>2</sup> #include <cstdint>

<sup>5</sup> switch (choice)

<sup>7</sup> default: <sup>8</sup> break;

<sup>13</sup> switch (choice)

<sup>15</sup> case 0: <sup>16</sup> // ... <sup>17</sup> break;

<sup>19</sup> default: <sup>20</sup> // ... <sup>21</sup> break;

<sup>26</sup> // ...

119 of 510

**The condition of a switch statement shall not have bool type.**

Note: "'The condition shall be of integral type, enumeration type, or class type. If of class type, the condition is contextually implicitly converted (Clause 4) to an integral or

**A switch statement shall have at least two case-clauses, distinct from the**

A switch statement constructed with less than two case-clauses can be expressed as

enumeration type."' [C++14 Language Standard, 6.4.2 The switch statement]

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 6-4-8 Every switch statement shall have at least one

• HIC++ v4.0 [\[9\]](#page-382-4): [6.1.4 Ensure that a switch statement has at least two case labels,](http://www.codingstandard.com/rule/6-1-4-ensure-that-a-switch-statement-has-at-least-two-case-labels-distinct-from-the-default-label/)

**A for-loop that loops through all elements of the container and does not use**

A for-loop that simply loops through all elements of the container and does not use its loop-counter is equivalent to a range-based for statement that reduces the amount of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A6-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>29</sup> {

<sup>31</sup> }

<sup>35</sup> {

32

39

43

<sup>48</sup> }

<sup>30</sup> // ...

<sup>34</sup> switch (choice)

<sup>36</sup> case 0: <sup>37</sup> // ... <sup>38</sup> break;

<sup>40</sup> case 1: <sup>41</sup> // ... <sup>42</sup> break;

<sup>44</sup> default: <sup>45</sup> // ... <sup>46</sup> break; <sup>47</sup> } // Compliant

**See also**

**Rationale**

**Example**

120 of 510

<sup>5</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <iterator> <sup>4</sup> void Fn() noexcept

case-clause.

<span id="page-119-0"></span>**6.6.5 Iteration statements**

[distinct from the default label.](http://www.codingstandard.com/rule/6-1-4-ensure-that-a-switch-statement-has-at-least-two-case-labels-distinct-from-the-default-label/)

**its loop-counter shall not be used.**

code to maintain correct loop semantics.

<sup>6</sup> constexpr std::int8\_t arraySize = 7;

**Rule A6-5-1 (required, implementation, automated)**

<sup>33</sup> // ...

std::uint32\_t array[arraySize] = {0, 1, 2, 3, 4, 5, 6};

for (std::int8\_t idx = 0; idx < arraySize / 2;

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Compliant

++idx) // Compliant - for does not loop though all elements

for (std::uint32\_t\* iter = std::begin(array); iter != std::end(array);

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Non-compliant

array) // Compliant - equivalent to non-compliant loops above

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Compliant

• HIC++ v4.0 [\[9\]](#page-382-4): [6.2.1 Implement a loop that only uses element values as a range-](http://www.codingstandard.com/rule/6-2-1-implement-a-loop-that-only-uses-element-values-as-a-range-based-loop/)

• C++ Core Guidelines [\[11\]](#page-382-6): ES.71: [Prefer a range-for-statement to a for-statement](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): ES.55: [Avoid the need for range checking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-range-checking)

{

}

{

}

{

}

{

}

{

}

{

{

<span id="page-120-0"></span> } } }

**See also**

121 of 510

// ...

// ...

// ...

// ...

// ...

array[idx] = idx;

++iter) // Non-compliant

for (std::uint32\_t value :

if ((idx % 2) == 0)

[based loop.](http://www.codingstandard.com/rule/6-2-1-implement-a-loop-that-only-uses-element-values-as-a-range-based-loop/)

[when there is a choice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

**Rule A6-5-2 (required, implementation, automated)**

**floating-point type.**

then a while loop is more appropriate.

 constexpr std::int32\_t xlimit = 20; constexpr std::int32\_t ylimit = 15; constexpr float zlimit = 2.5F;

constexpr std::int32\_t ilimit = 100;

for (float z = 0.0F; z != zlimit;

 for (std::int32\_t x = 0; x < xlimit && y < ylimit; x++, y++) // Non-compliant, two loop-counters

z += 0.1F) // Non-compliant, float with !=

for (std::int32\_t i = 0; i < ilimit; ++i) // Compliant

**Rationale**

**Example**

namespace

{

}

{

{

}

{

}

{

}

{

<span id="page-121-0"></span> } }

// ...

// ...

// ...

// ...

**See also**

122 of 510

as loop-counters.

#include <cstdint>

void Fn() noexcept

std::int32\_t y = 0;

**A for loop shall contain a single loop-counter which shall not have**

// \$Id: A6-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

for (float z = 0.0F; z < zlimit; z += 0.1F) // Non-compliant, float with <

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A for loop without a loop-counter is simply a while loop. If this is the desired behavior,

Floating types, as they should not be tested for equality/inequality, are not to be used

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 6-5-1 A for loop shall contain a single loop-counter

• C++ Core Guidelines [\[11\]](#page-382-6): ES.72: [Prefer a for-statement to a while-statement](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es72-prefer-a-for-statement-to-a-while-statement-when-there-is-an-obvious-loop-variable)

**If loop-counter is not modified by** −− **or** ++**, then, within condition, the**

**The loop-counter shall not be modified within condition or statement.**

**The loop-counter shall be modified by one of:** −−**,** ++**,** − = n**, or** + = n**;**

Note: "n remains constant for the duration of the loop" means that "n" can be either a

**A loop-control-variable other than the loop-counter shall not be modified**

**A loop-control-variable other than the loop-counter which is modified in**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**loop-counter shall only be used as an operand to** <=**,** <**,** > **or** >=**.**

which shall not have floating type.

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

123 of 510

literal, a constant or constexpr value.

**within condition or expression.**

**statement shall have type bool.**

[when there is an obvious loop variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es72-prefer-a-for-statement-to-a-while-statement-when-there-is-an-obvious-loop-variable)

**Rule M6-5-2 (required, implementation, automated)**

**Rule M6-5-3 (required, implementation, automated)**

**Rule M6-5-4 (required, implementation, automated)**

**Rule M6-5-5 (required, implementation, automated)**

**Rule M6-5-6 (required, implementation, automated)**

**where** n **remains constant for the duration of the loop.**

**Rule A6-5-3 (advisory, implementation, automated)**

// \$Id: A6-5-3.cpp 291350 2017-10-17 14:31:34Z jan.babst \$

Do-statements are bug-prone, as the termination condition is checked at the end and

A do-statement may be used in a function-like macro to ensure that its invocation behaves like an expression statement consisting of a function call (see http://c-

Note: Rule [A16-0-1](#page-317-1) forbids function-like macros. This exception is kept in case rule

// Does not compile, because only the first line is used in the body of the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // if-statement. In other cases this may even cause a run-time error. // The expansion contain two semicolons in a row, which may be flagged by

**Do statements should not be used.**

**Rationale**

**Exception**

**Example**

#include <cstdint>

} while (0)

// Non-compliant

(b) = tmp;

int main(void)

 if (a > 12) SWAP(a, b);

124 of 510

 // if (a > 12) // SWAP2(a, b);

// compiler warnings.

 uint8\_t a = 24; uint8\_t b = 12;

// Compliant by exception

 #define SWAP2(a, b) \ decltype(a) tmp = (a); \ (a) = (b); \

 #define SWAP(a, b) \ do \ { \ decltype(a) tmp = (a); \ (a) = (b); \ (b) = tmp; \

{

can be overlooked.

faq.com/cpp/multistmt.html).

[A16-0-1](#page-317-1) is disabled in a project.

<sup>34</sup> // Expands to: <sup>35</sup> // if (a > 12)

<sup>37</sup> // (a) = (b); <sup>38</sup> // (b) = tmp;;

<span id="page-124-1"></span><sup>40</sup> return 0;

**See also**

**Rationale**

**Example**

3

<sup>5</sup> {

<sup>7</sup> {

<sup>9</sup> } <sup>10</sup> }

<sup>2</sup> #include <cstdint>

<sup>4</sup> void Fn() noexcept

<sup>8</sup> // ...

**See also**

125 of 510

parameter.

value for the loop.

<span id="page-124-0"></span>**6.6.6 Jump statements**

39

<sup>41</sup> }

<sup>36</sup> // decltype(a) tmp = (a);

• C++ Core Guidelines [\[11\]](#page-382-6): ES.75: [Avoid do-statements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es75-avoid-do-statements)

**For-init-statement and expression should not perform actions other than**

If only a loop-counter is used in the for-init-statement and expression, it increases

<sup>6</sup> for (std::int32\_t x = 0, MAX=10; x < MAX; x++) // compliant with A6-5-2, but

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 198: The initialization expression in a for loop will perform no actions other than to initialize the value of a single for loop

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 199: The increment expression in a for loop will perform no action other than to change a single loop parameter to the next

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A6-5-4 (advisory, implementation, automated)**

readability and it is easier to understand and maintain code.

<sup>1</sup> // \$Id: A6-5-4.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

**loop-counter initialization and modification.**

non-compliant with advisory A6-5-4

**Rule A6-6-1 (required, implementation, automated)**

Using goto statement significantly complicates the logic, makes the code difficult to read and maintain, and may lead to incorrect resources releases or memory leaks.

// \$Id: A6-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

// goto exit; // Non-compliant - jumping to exit from here crosses ptr

**The goto statement shall not be used.**

constexpr std::int32\_t loopLimit = 100;

// pointer initialization, compilation

std::int32\_t\* ptr = new std::int32\_t(n);

void F1(std::int32\_t n) noexcept

goto error; // Non-compliant

error:; // Error handling and cleanup

if ((i == j) && (j == k))

for (std::int32\_t i = 0; i < loopLimit; ++i)

for (std::int32\_t j = 0; j < loopLimit; ++j)

for (std::int32\_t k = 0; k < loopLimit; ++k)

goto loop\_break; // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**Example**

namespace

{

}

{

{

}

 // ... exit:

}

{

}

{

{

{

{

{

 } }

126 of 510

// ...

#include <cstdint>

if (n < 0)

// error

delete ptr;

// ...

// ...

void F2() noexcept

void F3() noexcept

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 189 The goto statement shall not be used.

**Any label referenced by a goto statement shall be declared in the same**

**The goto statement shall jump to a label declared later in the same function**

**The continue statement shall only be used within a well-formed for loop.**

**Constexpr or const specifiers shall be used for immutable data declaration.**

If data is declared to be const or constexpr then its value can not be changed by

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

mistake. Also, such declaration can offer the compiler optimization opportunities.

• C++ Core Guidelines [\[11\]](#page-382-6): [NR.6: Don't: Place all cleanup actions at the end of a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rnr-goto-exit)

• C++ Core Guidelines [\[11\]](#page-382-6): [ES.76: Avoid goto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-goto)

**Rule M6-6-1 (required, implementation, automated)**

**block, or in a block enclosing the goto statement.**

**Rule M6-6-2 (required, implementation, automated)**

**Rule M6-6-3 (required, implementation, automated)**

**Rule A7-1-1 (required, implementation, automated)**

[function and goto exit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rnr-goto-exit)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-126-0"></span>**6.7 Declaration**

<span id="page-126-1"></span>**6.7.1 Specifiers**

**Rationale**

127 of 510

<sup>42</sup> } <sup>43</sup> }

**See also**

**body.**

<sup>45</sup> loop\_break:; // ...

44

<span id="page-126-2"></span><sup>46</sup> }

Note that the constexpr specifier in an object declaration implies const as well.

<sup>1</sup> //% \$Id: A7-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> 5; // Non-compliant - x3 is not modified but not declared as

• C++ Core Guidelines [\[11\]](#page-382-6): [ES.25: Declare objects const or constexpr unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

• C++ Core Guidelines [\[11\]](#page-382-6): Con.4: [Use const to define objects with values that do](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con4-use-const-to-define-objects-with-values-that-do-not-change-after-construction)

**The constexpr specifier shall be used for values that can be determined at**

The constexpr specifier declares that it is possible to evaluate the value of the function or variable at compile time, e.g. integral type overflow/underflow, configuration options or some physical constants. The compile-time evaluation can have no side effects so

Note that the constexpr specifier in an object declaration implies const, and when used

Note also that since 2014 C++ Language Standard constexpr specifier in member function declaration no longer implicitly implies that the member function is const.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A7-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• C++ Core Guidelines [\[11\]](#page-382-6): Con.1: [By default, make objects immutable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con1-by-default-make-objects-immutable)

<sup>6</sup> const std::int16\_t x1 = 5; // Compliant <sup>7</sup> constexpr std::int16\_t x2 = 5; // Compliant

<sup>10</sup> // constant (const or constexpr)

[want to modify its value later on.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

[not change after construction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con4-use-const-to-define-objects-with-values-that-do-not-change-after-construction)

it is more reliable than const expressions.

in a function declaration it implies inline.

<sup>3</sup> std::int32\_t Pow1(std::int32\_t number)

<sup>5</sup> return (number \* number);

**Rule A7-1-2 (required, implementation, automated)**

**Example**

<sup>4</sup> void Fn()

**See also**

<sup>5</sup> {

<span id="page-127-0"></span><sup>11</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <limits>

<sup>8</sup> std::int16\_t x3 =

**compile time.**

**Rationale**

**Example**

128 of 510

<sup>4</sup> {

<sup>6</sup> }

<sup>2</sup> #include <cstdint>

constexpr std::int32\_t Pow2(

return (number \* number);

std::int32\_t twoSquare =

const std::int32\_t threeSquare =

 // can not be static\_assert-ed constexpr std::int32\_t fiveSquare =

static\_assert(fiveSquare == 25,

// constexpr std::int32\_t int32Max =

// Compliant - compilation error due to

// compile-time evaluation (integer overflow)

// to be static members, compilation error

**Rule M7-1-2 (required, implementation, automated)**

<span id="page-128-0"></span>constexpr A() = default; // Compliant

[at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

See MISRA C++ 2008 [\[7\]](#page-382-2)

{

}

{

}

{

};

**See also**

**See also**

129 of 510

class A

public:

void Fn()

 std::int32\_t number) // Possible compile-time computing // because of constexpr specifier

Pow1(2); // Non-compliant, possible run-time evaluation

Pow1(3); // Non-compliant, possible run-time evaluation

Pow2(5); // Compliant, evaluated at compile time

// std::numeric\_limits<std::int32\_t>::max() + 1; //

 constexpr std::int16\_t i1 = 20; // Compliant, evaluated at compile-time const std::int16\_t i2 = 20; // Non-compliant, possible run-time evaluation

// static\_assert(threeSquare == 9, "pow1(3) did not succeed."); // Value

 static constexpr double pi = 3.14159265; // Compliant - value of PI can be // determined in compile time

• C++ Core Guidelines [\[11\]](#page-382-6): [Con.5: Use constexpr for values that can be computed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

**A pointer or reference parameter in a function shall be declared as pointer to const or reference to const if the corresponding object is not modified.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// constexpr double e = 2.71828182; // Non-compliant - constexprs need

 "pow2(5) did not succeed."); // Compliant, constexpr // evaluated at compile time

• C++ Core Guidelines [\[11\]](#page-382-6): Con.3: [By default, pass pointers and references to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con3-by-default-pass-pointers-and-references-to-consts)

**CV-qualifiers shall be placed on the right hand side of the type that is a**

// \$Id: A7-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

&value1; // Non-compliant - deduced type is std::int32\_t\*

// ptr1 = &value2; // Compilation error, ptr1 is read-only variable

// ptr2 = &value2; // Compilation error, ptr2 is read-only variable

// ptr3 = &value2; // Compilation error, ptr3 is read-only variable

const ConstIntPtr ptr5 = &value1; // Non-compliant, type is const

<span id="page-129-0"></span>&value1; // Compliant - type is const std::int32\_t\* const

ConstIntPtr ptr4 = &value1; // Compliant - type is const std::int32\_t\*

// std::int32\_t\* const, not const const

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

IntConstPtr ptr3 = &value1; // Compliant - type is std::int32\_t\* const, no

&value1; // Compliant - deduced type is std::int32\_t\* const

// additional qualifiers needed

// std::int32\_t\*

If the type is a typedef or a using name, placing const or volatile qualifier on the left hand side may result in confusion over what part of the type the qualification applies

**Rule A7-1-3 (required, implementation, automated)**

[consts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con3-by-default-pass-pointers-and-references-to-consts)

**Rationale**

**Example**

#include <cstdint>

using IntPtr = std::int32\_t\*;

 std::int32\_t value1 = 10; std::int32\_t value2 = 20;

const IntPtr ptr1 =

IntPtr const ptr2 =

ConstIntPtr const ptr6 =

 using IntConstPtr = std::int32\_t\* const; using ConstIntPtr = const std::int32\_t\*;

void Fn(const std::uint8\_t& input) // Compliant

// const, not const std::int32\_t\*

to.

{

}

**See also**

130 of 510

**typedef or a using name.**

• HIC++ v4.0 [\[9\]](#page-382-4): [7.1.4 Place CV-qualifiers on the right hand side of the type they](http://www.codingstandard.com/rule/7-1-4-place-cv-qualifiers-on-the-right-hand-side-of-the-type-they-apply-to/)

This feature was deprecated in the 2011 C++ Language Standard [\[2\]](#page-382-10) and may be

Moreover, most compilers ignore register specifier and perform their own register

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 140 The register storage class specifier shall

**The auto specifier shall not be used apart from following cases: (1) to**

**type, (3) to declare parameters of a generic lambda expression, (4) to**

**declare a function template using trailing return type syntax.**

Note that it is allowed to use the auto specifier in following cases:

**declare that a variable has the same type as return type of a function call, (2) to declare that a variable has the same type as initializer of non-fundamental**

Using the auto specifier may lead to unexpected type deduction results, and therefore to developers confusion. In most cases using the auto specifier makes the code less

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A7-1-4.cpp 289448 2017-10-04 11:11:03Z michal.szczepankiewicz \$

<sup>3</sup> std::int32\_t F1(register std::int16\_t number) noexcept // Non-compliant

**Rule A7-1-4 (required, implementation, automated)**

**The register keyword shall not be used.**

[apply to](http://www.codingstandard.com/rule/7-1-4-place-cv-qualifiers-on-the-right-hand-side-of-the-type-they-apply-to/)

withdrawn in a later version.

<sup>5</sup> return ((number \* number) + number);

<sup>7</sup> void F2(std::int16\_t number) noexcept // Compliant

<sup>9</sup> register std::int8\_t x = 10; // Non-compliant <sup>10</sup> std::int32\_t result = F1(number); // Compliant

• HIC++ v4.0 [\[9\]](#page-382-4): [1.3.2 Do not use the register keyword](http://www.codingstandard.com/rule/1-3-2-do-not-use-the-register-keyword/)

**Rule A7-1-5 (required, implementation, automated)**

**Rationale**

assignments.

<sup>2</sup> #include <cstdint>

**Example**

<sup>4</sup> {

<sup>6</sup> }

<sup>8</sup> {

<sup>12</sup> }

<span id="page-130-0"></span><sup>11</sup> // ...

**See also**

**Rationale**

readable.

131 of 510

not be used.

1. When declaring a variable that is initialized with a function call or initializer of non-fundamental type. Using the auto specifier for implicit type deduction in such cases will ensure that no unexpected implicit conversions will occur. In such case,

explicit type declaration would not aid readability of the code.

**Example**

class A

 { };

{

}

{

}

{

}

{

class B

132 of 510

 #include <cstdint> #include <vector>

void F1() noexcept

return 5U;

void F2() noexcept

return (t + u);

template <typename T>

// expression type

return (x + y);

template <typename T, typename U>

std::vector<std::int32\_t> v;

auto a = A{}; // Compliant with case (2)

// std::uint16\_t type

auto lambda1 = []() -> std::uint16\_t {

2. When declaring a generic lambda expression with auto parameters

3. When declaring a function template using trailing return type syntax

// \$Id: A7-1-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 auto x1 = 5; // Non-compliant - initializer is of fundamental type auto x2 = 0.3F; // Non-compliant - initializer is of fundamental type auto x3 = {8}; // Non-compliant - initializer is of fundamental type

}; // Compliant with case (2) - lambda1 is of non-fundamental lambda

// is returned from v.size() method

auto x5 = lambda1(); // Compliant with case (1) - x5 is of

}; // Compliant with cases (2) and (3)

auto F3(T t, U u) noexcept -> decltype(t + u) // Compliant with case (4)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

auto lambda1 = [](auto x, auto y) -> decltype(x + y) {

auto y1 = lambda1(5.0, 10); // Compliant with case (1)

auto x4 = v.size(); // Compliant with case (1) - x4 is of size\_t type that

<sup>42</sup> public: <sup>43</sup> T Fn(T t);

<sup>48</sup> // ... <sup>49</sup> return t;

**See also**

**Rationale**

section.

**Example**

4

6

8

11

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <type\_traits>

<sup>9</sup> // template<typename T>

<span id="page-132-1"></span><sup>12</sup> template <typename T>

**See also**

133 of 510

<sup>45</sup> template <typename T>

<sup>46</sup> auto B<T>::Fn(T t) -> T // Compliant with case (4)

[same type as its initializer function call.](http://www.codingstandard.com/rule/7-1-8-use-auto-id-expr-when-declaring-a-variable-to-have-the-same-type-as-its-initializer-function-call/)

**Rule A7-1-6 (required, implementation, automated)**

<sup>1</sup> // \$Id: A7-1-6.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>5</sup> typedef std::int32\_t (\*fPointer1)(std::int32\_t); // Non-compliant

<sup>10</sup> // typedef std::int32\_t (\*fPointer3)(T); // Non-compliant - compilation error

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>7</sup> using fPointer2 = std::int32\_t (\*)(std::int32\_t); // Compliant

<sup>13</sup> using fPointer3 = std::int32\_t (\*)(T); // Compliant

• C++ Core Guidelines [\[11\]](#page-382-6): [Use auto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#S-unclassified)

**The typedef specifier shall not be used.**

typedef syntax makes the code less readable.

[obvious, or unimportant.](https://google.github.io/styleguide/cppguide.html#auto)

syntax instead of the typedef.

• HIC++ v4.0 [\[9\]](#page-382-4): [7.1.8 Use auto id = expr when declaring a variable to have the](http://www.codingstandard.com/rule/7-1-8-use-auto-id-expr-when-declaring-a-variable-to-have-the-same-type-as-its-initializer-function-call/)

• Google C++ Style Guide [\[12\]](#page-382-7): [Use auto to avoid type names that are noisy,](https://google.github.io/styleguide/cppguide.html#auto)

The typedef specifier can not be easily used for defining alias templates. Also, the

For defining aliases, as well as template aliases, it is recommended to use the using

Note that active issues related to the using syntax are listed below, in the "See also"

<sup>44</sup> };

<sup>47</sup> {

<span id="page-132-0"></span><sup>50</sup> }

• C++ Core Guidelines [\[11\]](#page-382-6): [T.43: Prefer using over typedef for defining aliases](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#t43-prefer-using-over-typedef-for-defining-aliases)

[alias templates.](http://www.open-std.org/jtc1/sc22/wg21/docs/cwg_active.html#1554)

**separate line.**

**Rationale**

confusing.

**Exception**

**Example**

4

7

<sup>9</sup> {

<sup>13</sup> } 14

<sup>16</sup> {

<sup>20</sup> {

<sup>22</sup> } <sup>23</sup> } 24

<sup>26</sup> {

<sup>15</sup> void Fn2()

<sup>21</sup> // ...

134 of 510

<sup>25</sup> void Fn3() noexcept

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector>

<sup>8</sup> void Fn1() noexcept

• C++ Standard Core Language Active Issues, Revision 96 [\[18\]](#page-382-11): [1554. Access and](http://www.open-std.org/jtc1/sc22/wg21/docs/cwg_active.html#1554)

• C++ Standard Core Language Defect Reports and Accepted Issues, Revision 96

**Each expression statement and identifier declaration shall be placed on a**

Declaring an identifier on a separate line makes the identifier declaration easier to find and the source code more readable. Also, combining objects, references and pointers declarations with assignments and function calls on the same line may become

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[\[18\]](#page-382-11): [1558. Unused arguments in alias template specializations.](http://open-std.org/JTC1/SC22/WG21/docs/cwg_defects.html#1558)

It is permitted to declare identifiers in initialization statement of a for loop.

<sup>1</sup> // \$Id: A7-1-7.cpp 292454 2017-10-23 13:14:23Z michal.szczepankiewicz \$

<sup>5</sup> typedef std::int32\_t\* ptr; // Compliant <sup>6</sup> typedef std::int32\_t \*pointer, value; // Non-compliant

<sup>10</sup> std::int32\_t x = 0; // Compliant <sup>11</sup> std::int32\_t y = 7, \*p1 = nullptr; // Non-compliant <sup>12</sup> std::int32\_t const \*p2, z = 1; // Non-compliant

<sup>17</sup> std::vector<std::int32\_t> v{1, 2, 3, 4, 5};

<sup>19</sup> ++iter) // Compliant by exception

<sup>18</sup> for (auto iter{v.begin()}, end{v.end()}; iter != end;

**Rule A7-1-7 (required, implementation, automated)**

• HIC++ v4.0 [\[9\]](#page-382-4): [7.1.1 Declare each identifier on a separate line in a separate](http://www.codingstandard.com/rule/7-1-1-declare-each-identifier-on-a-separate-line-in-a-separate-declaration/)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 42 Each expression-statement will be on a

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 152: Multiple variable declarations shall not be

• C++ Core Guidelines [\[11\]](#page-382-6): [NL.20: Don't place two statements on the same line.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-stmt)

**A non-type specifier shall be placed before a type specifier in a declaration.**

Placing a non-type specifier, i.e. typedef, friend, constexpr, register, static, extern, thread\_local, mutable, inline, virtual, explicit, before type specifiers makes the source

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A7-1-8.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>27</sup> std::int32\_t x{5};

<sup>30</sup> ++y; // Non-compliant

<sup>33</sup> Fn2(); // Compliant

[declaration.](http://www.codingstandard.com/rule/7-1-1-declare-each-identifier-on-a-separate-line-in-a-separate-declaration/)

separate line.

allowed on the same line.

<sup>4</sup> typedef std::int32\_t int1; // Compliant <sup>5</sup> std::int32\_t typedef int2; // Non-compliant

<sup>10</sup> virtual inline void F1(); // Compliant <sup>11</sup> inline virtual void F2(); // Compliant <sup>12</sup> void virtual inline F3(); // Non-compliant

<sup>14</sup> std::int32\_t mutable x; // Non-compliant <sup>15</sup> mutable std::int32\_t y; // Compliant

**Rule A7-1-8 (required, implementation, automated)**

<sup>29</sup> x++;

<sup>32</sup> {

<span id="page-134-0"></span><sup>34</sup> } <sup>35</sup> }

**See also**

**Rationale**

**Example**

3

6

<sup>8</sup> {

<span id="page-134-1"></span><sup>16</sup> };

<sup>7</sup> class C

<sup>9</sup> public:

<sup>13</sup> private:

135 of 510

code more readable.

<sup>2</sup> #include <cstdint>

<sup>28</sup> std::int32\_t y{15}; // Non-compliant

<sup>31</sup> for (std::int32\_t i{0}; i < 100; ++i)

• HIC++ v4.0 [\[9\]](#page-382-4): [7.1.3 Do not place type specifiers before non-type specifiers in a](http://www.codingstandard.com/rule/7-1-3-do-not-place-type-specifiers-before-non-type-specifiers-in-a-declaration/)

**A class, structure, or enumeration shall not be declared in the definition of**

Combining a type definition with a declaration of another entity can lead to readability

static constexpr enum class TWO {CC, DD} sVar = TWO::CC; // non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A7-1-9 (required, implementation, automated)**

// \$Id: A7-1-9.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

problems and can be confusing for a developer.

**See also**

**its type.**

**Rationale**

**Example**

{

{

 }; 

{

{

{

 UP, DOWN

class Foo

struct Bar

struct Bar2

struct Foo2

136 of 510

 std::uint32\_t a; } barObj; //non-compliant

std::uint32\_t a;

std::uint32\_t f;

Foo2 foo2Obj; //compliant

public:

#include <cstdint>

enum class DIRECTION

} dir; //non-compliant

enum class ONE {AA, BB}; //compliant

static constexpr ONE sVar2 = ONE::AA; //compliant

} bar2Obj, \*bar2Ptr; //non-compliant, also with A7-1-7

[declaration.](http://www.codingstandard.com/rule/7-1-3-do-not-place-type-specifiers-before-non-type-specifiers-in-a-declaration/)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 141: A class, structure, or enumeration will not

• C++ Core Guidelines [\[11\]](#page-382-6): C.7: [Don't define a class or enum and declare a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c7-dont-define-a-class-or-enum-and-declare-a-variable-of-its-type-in-the-same-statement)

It is unspecified behavior if the evaluation of an expression with enum underlying type yields a value which does not correspond to one of the enumerators of the enumeration.

Additionally, other rules in this standard assume that objects of enum type only contain values corresponding to the enumerators. This rule ensures the validity of these

One way of ensuring compliance when converting to an enumeration is to use a switch

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A7-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

be declared in the definition of its type.

<span id="page-136-0"></span>**6.7.2 Enumeration declaration**

[variable of its type in the same statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c7-dont-define-a-class-or-enum-and-declare-a-variable-of-its-type-in-the-same-statement)

**Rule A7-2-1 (required, implementation, automated)**

**corresponding to the enumerators of the enumeration.**

**An expression with enum underlying type shall only have values**

**See also**

**Rationale**

assumptions.

statement.

**Example**

<sup>5</sup> Ok = 0, <sup>6</sup> Repeat, <sup>7</sup> Error

<sup>4</sup> {

<sup>8</sup> };

<sup>10</sup> {

<sup>13</sup> {

<sup>15</sup> {

<sup>18</sup> }

<sup>20</sup> {

137 of 510

<sup>2</sup> #include <cstdint>

<sup>12</sup> switch (number)

<sup>17</sup> break;

<sup>14</sup> case 0:

<sup>19</sup> case 1:

<sup>3</sup> enum class E : std::uint8\_t

<sup>9</sup> E Convert1(std::uint8\_t number) noexcept

<sup>16</sup> result = E::Ok; // Compliant

<sup>21</sup> result = E::Repeat; // Compliant

<sup>11</sup> E result = E::Ok; // Compliant

break;

break;

break;

result =

break;

return result;

return result;

return result;

**See also**

138 of 510

 E result = E::Error; if (userInput < 3)

default:

result = E::Error; // Compliant

constexpr std::int8\_t val = 3;

E Convert2(std::uint8\_t userInput) noexcept

E Convert3(std::uint8\_t userInput) noexcept

result = static\_cast<E>(val); // Non-compliant - value 3 does not

static\_cast<E>(0); // Compliant - value 0 corresponds to E::Ok

 E result = static\_cast<E>(userInput); // Non-compliant - the range of // userInput may not correspond to

result = static\_cast<E>(userInput); // Compliant - the range of

// it to E enumerator

// userInput checked before casting

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 7-2-1 An expression with enum underlying type shall

only have values corresponding to the enumerators of the enumeration.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// any of E's enumerators

// correspond to any of E's

// enumerators

case 2:

case 3:

}

{

}

{

}

{

 } }

}

{

}

{

{

}

<span id="page-137-0"></span>}

**Rule A7-2-2 (required, implementation, automated)**

// \$Id: A7-2-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

enum E4 : std::uint8\_t // Compliant - violating another rule

enum class E5 : std::uint8\_t // Non-compliant - will not compile

// E5\_1, // E5\_1 = 256 which is outside of range of underlying type

// E5\_2 // E5\_2 = 257 which is outside of range of underlying type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

enumerators.

#include <cstdint>

enum class E1 // Non-compliant

enum E3 // Non-compliant

enum class E2 : std::uint8\_t // Compliant

**Example**

{

{

{

{

{

<span id="page-138-0"></span>};

 E10, E11, E12 };

 E20, E21, E22 };

 E30, E31, E32 };

 E40, E41, E42 };

E50 = 255,

**See also**

139 of 510

// std::uint8\_t

// std::uint8\_t

// - compilation error

// - compilation error

**Enumeration underlying base type shall be explicitly defined.**

The enumeration underlying type is implementation-defined, with the only restriction that the type must be able to represent the enumeration values. Although scoped enum will implicitly define an underlying type of int, the underlying base type of enumeration should always be explicitly defined with a type that will be large enough to store all

• HIC++ v4.0 [\[9\]](#page-382-4): [7.2.1 Use an explicit enumeration base and ensure that it is large](http://www.codingstandard.com/rule/7-2-1-use-an-explicit-enumeration-base-and-ensure-that-it-is-large-enough-to-store-all-enumerators/)

If unscoped enumeration enum is declared in a global scope, then its values can redeclare constants declared with the same identifier in the global scope. This may

Using enum-class as enumeration encloses its enumerators in its inner scope and

Note that enum class enumerators disallow implicit conversion to numeric values.

// \$Id: A7-2-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

// static std::int32\_t E1\_0 = 5; // E1\_0 symbol redeclaration, compilation

static std::int32\_t e20 = 5; // No redeclarations, no compilation error

F1(E11); // Implicit conversion from enum to std::int32\_t type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[enough to store all enumerators](http://www.codingstandard.com/rule/7-2-1-use-an-explicit-enumeration-base-and-ensure-that-it-is-large-enough-to-store-all-enumerators/)

prevent redeclaring identifiers from outer scope.

enum E1 : std::int32\_t // Non-compliant

enum class E2 : std::int32\_t // Compliant

extern void F1(std::int32\_t number)

**Rationale**

**Example**

{

{

 { } 

{

 E10, E11, E12 }; 

 E20, E21, E22 }; 

// error

void F2()

F1(0);

140 of 510

#include <cstdint>

lead to developer's confusion.

**Rule A7-2-3 (required, implementation, automated)**

**Enumerations shall be declared as scoped enum classes.**

// f1(E2::E2\_1); // Implicit conversion not possible, compilation error

• C++ Core Guidelines [\[11\]](#page-382-6): [Enum.3: Prefer class enums over "'plain"' enums.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-class)

**In an enumeration, either (1) none, (2) the first or (3) all enumerators shall be**

Explicit initialization of only some enumerators in an enumeration, and relying on

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

compiler to initialize the remaining ones, may lead to developer's confusion.

 E2::E21)); // Only explicit conversion allows to // pass E2\_1 value to f1() function

**Rule A7-2-4 (required, implementation, automated)**

//% \$Id: A7-2-4.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

enum class Enum2 : std::uint32\_t // Compliant (none)

enum class Enum3 : std::uint32\_t // Compliant (the first)

enum class Enum4 : std::uint32\_t // Compliant (all)

<span id="page-140-1"></span>}

**See also**

**initialized.**

**Rationale**

**Example**

{

};

{

};

{

};

{

<span id="page-140-0"></span>};

One,

Three

 One, Two, Three

 One = 1, Two, Three

 One = 1, Two = 2, Three = 3

**See also**

141 of 510

#include <cstdint>

enum class Enum1 : std::uint32\_t

Two = 2, // Non-compliant

F1(static\_cast<std::int32\_t>(

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 8-5-3 In an enumerator list, the = construct shall not be used to explicitly initialize members other than the first, unless all items are

• HIC++ v4.0 [\[9\]](#page-382-4): [7.2.2 Initialize none, the first only or all enumerators in an](http://www.codingstandard.com/rule/7-2-2-initialize-none-the-first-only-or-all-enumerators-in-an-enumeration/)

**Enumerations should be used to represent sets of related named constants.**

Explicit declaration of constants as an enumeration clearly shows that they are related,

Note: Using switch statement on an enumeration is a common case and such an

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 148: Enumeration types shall be used instead of integer types (and constants) to select from a limited series of choices.

• C++ Core Guidelines [\[11\]](#page-382-6): Enum.2: [Use enumerations to represent sets of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#enum2-use-enumerations-to-represent-sets-of-related-named-constants)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

explicitly initialized.

**Rule A7-2-5 (advisory, design, non-automated)**

which enhances readability and maintenance.

approach helps to detect errors, see [M6-4-6.](#page-117-0)

<sup>4</sup> enum class WebpageColors: std::uint32\_t

<sup>1</sup> //% \$Id: A7-2-5.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

[enumeration.](http://www.codingstandard.com/rule/7-2-2-initialize-none-the-first-only-or-all-enumerators-in-an-enumeration/)

**Rationale**

**Example**

<sup>3</sup> //compliant

<sup>10</sup> //non-compliant

<sup>13</sup> Yellow, <sup>14</sup> Monday, <sup>15</sup> Holiday

**See also**

142 of 510

<sup>11</sup> enum class Misc: std::uint32\_t

[related named constants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#enum2-use-enumerations-to-represent-sets-of-related-named-constants)

<span id="page-141-0"></span>**6.7.3 Namespaces**

<sup>6</sup> Red, <sup>7</sup> Blue, <sup>8</sup> Green

<sup>5</sup> {

<sup>9</sup> };

<sup>12</sup> {

<sup>16</sup> };

<sup>2</sup> #include <cstdint>

**Rule M7-3-1 (required, implementation, automated)**

**Rule M7-3-2 (required, implementation, automated)**

**Rule M7-3-3 (required, implementation, automated)**

**Rule M7-3-4 (required, implementation, automated)**

**Rule A7-3-1 (required, implementation, automated)**

using declaration helps to avoid such misleading situations.

**All overloads of a function shall be visible from where it is called.**

**Using-directives shall not be used.**

**There shall be no unnamed namespaces in header files.**

**and extern "C" declarations.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

e.g. using namespace std.

**Rationale**

**Example**

143 of 510

**function main.**

**The global namespace shall only contain main, namespace declarations**

**The identifier main shall not be used for a function other than the global**

See: [Using-directive](http://en.cppreference.com/w/cpp/language/namespace#Using-directives) [\[16\]](#page-382-9) concerns an inclusion of specific namespace with all its types,

Additional identifiers introduced by a using declaration makes only prior declarations of this identifier visible. Any potential subsequent declarations will not be added to the

Overriding or overloading a member function in a derived class causes other member functions with the same name to be hidden. Thus, a potential function call may result in a different function being called depending on if the call was made using the derived or base class reference/pointer. Introducing hidden names into the derived class by a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

current scope, which may lead to unexpected results and developers confusion.

// \$Id: A7-3-1.cpp 312801 2018-03-21 16:17:05Z michal.szczepankiewicz \$

#include <cstdint>

void P(uint32\_t);

 //derived class void P(double);

//derived class

 using Base::P; void P(double);

using Base::V;

NonCompliant d{};

Base& b{d};

void V(double) override;

class Compliant : public Base

//from the derived class

void V(double) override;

//both P(uint32\_t) and P(double)

d.P(0U); // D::P (double) called

d.V(0U); // D::V (double) called

b.P(0U); // NonCompliant::P (uint32\_t) called

b.V(0U); // NonCompliant::V (uint32\_t) called

d.P(0U); // Compliant::P (uint32\_t) called

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 virtual void V(uint32\_t); virtual void V(double);

class NonCompliant : public Base

//hides P(uint32\_t) when calling from the

//hides V(uint32\_t) when calling from the

//both P(uint32\_t) and P(double) available

class Base

public:

 }; 

{

 }; 

{

 }; 

{

 } 

{

void F2()

144 of 510

Compliant d{};

void F1()

public:

public:

{

<sup>52</sup> Base& b{d};

<sup>59</sup> namespace NS

<sup>66</sup> using NS::F;

<sup>68</sup> namespace NS

<sup>61</sup> void F(uint16\_t);

<sup>65</sup> //the current scope

<sup>70</sup> void F(uint32\_t);

<sup>73</sup> void B(uint32\_t b)

<sup>76</sup> //in this scope

[where it is called.](http://www.codingstandard.com/rule/13-1-1-ensure-that-all-overloads-of-a-function-are-visible-from-where-it-is-called/)

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-144-0"></span>**6.7.4 The asm declaration**

54

<sup>57</sup> } 58

<sup>60</sup> {

<sup>62</sup> } 63

67

<sup>69</sup> {

<sup>71</sup> } 72

<sup>74</sup> {

<sup>78</sup> }

<sup>77</sup> F(b);

**See also**

std::string.

145 of 510

<sup>53</sup> b.P(0U); // Compliant::P (uint32\_t) called

<sup>55</sup> d.V(0U); // Compliant::V (uint32\_t) called <sup>56</sup> b.V(0U); // Compliant::V (uint32\_t) called

<sup>64</sup> //includes only preceding declarations into

<sup>75</sup> //non-compliant, only F(uint16\_t) is available

**Rule M7-3-6 (required, implementation, automated)**

**scope using-declarations) shall not be used in header files.**

• MISRA C++ 2008 [\[7\]](#page-382-2): 7-3-5: Multiple declarations for an identifier in the same

• HIC++ v4.0 [\[9\]](#page-382-4): 13.1.1: [Ensure that all overloads of a function are visible from](http://www.codingstandard.com/rule/13-1-1-ensure-that-all-overloads-of-a-function-are-visible-from-where-it-is-called/)

**Using-directives and using-declarations (excluding class scope or function**

See: [Using-declaration](http://en.cppreference.com/w/cpp/language/using_declaration) [\[16\]](#page-382-9) concerns an inclusion of specific type, e.g. using

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

namespace shall not straddle a using-declaration for that identifier.

**Rule A7-4-1 (required, implementation, automated)**

Inline assembly code restricts the portability of the code.

<sup>1</sup> // \$Id: A7-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**The asm declaration shall not be used.**

<sup>3</sup> std::int32\_t Fn1(std::int32\_t b) noexcept

<sup>13</sup> : "r"(b)); // Non-compliant

<sup>16</sup> std::int32\_t Fn2(std::int32\_t b) noexcept

<sup>20</sup> ret += b; // Compliant - equivalent to asm(...) above

• HIC++ v4.0 [\[9\]](#page-382-4): [7.5.1 Do not use the asm declaration.](http://www.codingstandard.com/section/7-5-the-asm-declaration/)

**Rule M7-4-1 (required, implementation, non-automated)**

**Rule M7-4-2 (required, implementation, automated)**

**Assembler instructions shall only be introduced using the asm declaration.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**All usage of assembler shall be documented.**

**Rationale**

**Example**

<sup>6</sup> // ...

<sup>4</sup> {

<sup>15</sup> }

<sup>17</sup> {

<sup>22</sup> }

<sup>2</sup> #include <cstdint>

<sup>5</sup> std::int32\_t ret = 0;

 asm("pushq %%rax \n" "movl %0, %%eax \n" "addl %1, %%eax \n" "movl %%eax, %0 \n"

<sup>18</sup> std::int32\_t ret = 0;

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

<sup>11</sup> "popq %%rax" <sup>12</sup> : "=r"(ret)

<sup>14</sup> return ret;

<span id="page-145-0"></span><sup>21</sup> return ret;

**See also**

146 of 510

<sup>19</sup> // ...

**Rule M7-4-3 (required, implementation, automated)**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

lifetime of the reference.

and std::weak\_ptr, too.

**passed by reference to const.**

**See also**

**Rationale**

behavior.

147 of 510

<span id="page-146-0"></span>**6.7.5 Linkage specification**

**Assembly language shall be encapsulated and isolated.**

**Rule M7-5-1 (required, implementation, non-automated)**

**Rule M7-5-2 (required, implementation, non-automated)**

• C++ Core Guidelines [\[11\]](#page-382-6): F.45: [Don't return a T&&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref-ref)

**Rule A7-5-1 (required, implementation, automated)**

**(including parameters), defined within the function.**

**A function shall not return a reference or a pointer to an automatic variable**

**The address of an object with automatic storage shall not be assigned to another object that may persist after the first object has ceased to exist.**

Note: C++ specifies that binding a temporary object (e.g. automatic variable returned from a function) to a reference to const prolongs the lifetime of the temporary to the

Note: Rule 7-5-2 concerns C++11 smart pointers, i.e. std::unique\_ptr, std::shared\_ptr

**A function shall not return a reference or a pointer to a parameter that is**

"[...] Where a parameter is of const reference type a temporary object is introduced if

Any attempt to dereferencing an object which outlived its scope will lead to undefined

References to const bind to both lvalues and rvalues, so functions that accept parameters passed by reference to const should expect temporary objects too.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

needed (7.1.6, 2.13, 2.13.5, 8.3.4, 12.2)." [C++14 Language Standard [\[3\]](#page-382-1)]

Returning a pointer or a reference to such an object leads to undefined behavior on

// \$Id: A7-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 const A& Fn1(const A& ref) noexcept // Non-compliant - the function returns a // reference to const reference parameter // which may bind to temporary objects. // According to C++14 Language Standard, it

 const A& Fn2(A& ref) noexcept // Compliant - non-const reference parameter does // not bind to temporary objects, it is allowed // that the function returns a reference to such

const A\* Fn3(const A& ref) noexcept // Non-compliant - the function returns a

T& Fn4(T& v) // Compliant - the function will not bind to temporary objects

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// is undefined whether a temporary object is introduced for const

// is undefined whether a temporary object is introduced for const

explicit A(std::uint8\_t n) : number(n) {}

// a parameter

 // pointer to const reference parameter // which may bind to temporary objects. // According to C++14 Language Standard, it

accessing it.

#include <cstdint>

 ~A() { number = 0U; } // Implementation

std::uint8\_t number;

**Example**

class A

public:

private:

 // reference // parameter

 // ... return ref;

 // ... return ref;

 // reference // parameter

// ...

 // ... return v;

148 of 510

return &ref;

template <typename T>

{

};

{

}

{

}

{

}

{

 const A& ref1 = Fn1(a); // fn1 called with an lvalue parameter from an // outer scope, ref1 refers to valid object const A& ref2 = Fn2(a); // fn2 called with an lvalue parameter from an // outer scope, ref2 refers to valid object const A\* ptr1 = Fn3(a); // fn3 called with an lvalue parameter from an // outer scope, ptr1 refers to valid object

<sup>58</sup> const A& ref3 = Fn4(a); // fn4 called with T = A, an lvalue parameter from <sup>59</sup> // an outer scope, ref3 refers to valid object

<sup>62</sup> // (temporary), ref3 refers to destroyed object <sup>63</sup> // A const& ref5 = fn2(A{10}); // Compilation <sup>64</sup> // error - invalid initialization of non-const

• MISRA C++ 2008 [\[7\]](#page-382-2): A function shall not return a reference or a pointer to a

As the stack space is limited resource, use of recursion may lead to stack overflow at

Recursion in variadic template functions used to process template arguments does not violate this rule, as variadic template arguments are evaluated at compile time and the

Recursion of a constexpr function does not violate this rule, as it is evaluated at compile

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>61</sup> const A& ref4 = Fn1(A{10}); // fn1 called with an rvalue parameter

<sup>66</sup> const A\* ptr2 = Fn3(A{15}); // fn3 called with an rvalue parameter <sup>67</sup> // (temporary), ptr2 refers to destroyted

<sup>69</sup> // const A& ref6 = fn4(A{20}); // Compilation error - invalid

parameter that is passed by reference or const reference.

**Functions shall not call themselves, either directly or indirectly.**

run-time. It also may limit the scalability and portability of the program.

Recursion can be replaced with loops, iterative algorithms or worklists.

**Rule A7-5-2 (required, implementation, automated)**

<sup>65</sup> // reference

<sup>68</sup> // object

<sup>70</sup> // initialization of non-const reference

<sup>48</sup> }

<sup>50</sup> {

60

<span id="page-148-0"></span><sup>71</sup> }

**See also**

**Rationale**

**Exception**

time.

**Example**

149 of 510

call depth is known.

<sup>49</sup> void F() noexcept

<sup>51</sup> A a{5};

// \$Id: A7-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

number = number \* Fn1(number - 1); // Non-compliant

for (std::int32\_t n = number; n > 1; --n) // Compliant

number = number \* Fn3(number - 1); // Non-compliant

number = number \* Fn3(number - 1); // Non-compliant

return first + Fn5(args...); // Compliant by exception - all of the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 static std::int32\_t Fn1(std::int32\_t number); static std::int32\_t Fn2(std::int32\_t number); static std::int32\_t Fn3(std::int32\_t number); static std::int32\_t Fn4(std::int32\_t number);

std::int32\_t Fn1(std::int32\_t number)

std::int32\_t Fn2(std::int32\_t number)

number = number \* (n - 1);

std::int32\_t Fn3(std::int32\_t number)

std::int32\_t Fn4(std::int32\_t number)

template <typename T, typename... Args>

T Fn5(T first, Args... args)

#include <cstdint>

if (number > 1)

return number;

return number;

if (number > 1)

return number;

if (number == 1)

return number;

T Fn5(T value)

150 of 510

return value;

template <typename T>

{

{

}

}

{

}

{

}

{

}

{

}

{

{

}

{

}

{

}

<sup>52</sup> // arguments are known during compile time

<sup>66</sup> return Fn5(x, --n); // Compliant by exception - recursion evaluated at

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 7-5-4 Functions should not call themselves, either

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 119 Functions shall not call themselves, either

• HIC++ v4.0 [\[9\]](#page-382-4): [5.2.2 Ensure that functions do not call themselves, either directly](http://www.codingstandard.com/rule/5-2-2-ensure-that-functions-do-not-call-themselves-either-directly-or-indirectly/)

directly or indirectly (i.e. recursion shall not be allowed).

**Rule A7-6-1 (required, implementation, automated)**

**Functions declared with the [[noreturn]] attribute shall not return.**

attribute. Returning from such a function leads to undefined behavior.

<sup>1</sup> // \$Id: A7-6-1.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

<sup>5</sup> class PositiveInputException : public std::exception {};

The C++ standard specifies that functions with the [[noreturn]] attribute shall not return. Returning from such a function can be prohibited in the following way: throwing an exception, entering an infinite loop, or calling another function with the [[noreturn]]

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>56</sup> std::int32\_t sum = Fn5<std::int32\_t, std::uint8\_t, float, double>( <sup>57</sup> 10, 5, 2.5, 3.5); // An example call to variadic template function

<sup>61</sup> constexpr std::int32\_t Fn7(std::int32\_t x, std::int8\_t n)

<sup>67</sup> // compile time

directly or indirectly.

[or indirectly.](http://www.codingstandard.com/rule/5-2-2-ensure-that-functions-do-not-call-themselves-either-directly-or-indirectly/)

<span id="page-150-0"></span>**6.7.6 Attributes**

**Rationale**

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <exception>

151 of 510

4

6

<sup>53</sup> }

<sup>55</sup> {

<sup>60</sup> }

<sup>62</sup> {

<sup>64</sup> {

<sup>68</sup> }

<sup>70</sup> }

<sup>58</sup> // ... <sup>59</sup> return sum;

<sup>63</sup> if (n >= 0)

<sup>65</sup> x += x;

<sup>69</sup> return x;

**See also**

<sup>54</sup> std::int32\_t Fn6() noexcept

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): MSC53-CPP: [Do not return from a function](https://wiki.sei.cmu.edu/confluence/pages/viewpage.action?pageId=88046346)

**An init-declarator-list or a member-declarator-list shall consist of a single**

**When declaring function templates, the trailing return type syntax shall be**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>7</sup> [[noreturn]] void f(int i) //non-compliant

<sup>13</sup> //undefined behaviour for non-positive i

<sup>11</sup> throw PositiveInputException();

<sup>16</sup> [[noreturn]] void g(int i) //compliant

<sup>20</sup> throw "Received positive input";

[declared \[\[noreturn\]\].](https://wiki.sei.cmu.edu/confluence/pages/viewpage.action?pageId=88046346)

**Rule M8-0-1 (required, implementation, automated)**

**init-declarator or member-declarator respectively.**

**Rule A8-2-1 (required, implementation, automated)**

**used if the return type depends on the type of parameters.**

<sup>8</sup> {

<sup>10</sup> {

<sup>12</sup> }

<sup>14</sup> } 15

<sup>17</sup> {

22

<sup>19</sup> {

<sup>21</sup> }

<sup>24</sup> {

<sup>26</sup> } <sup>27</sup> }

<sup>9</sup> if (i > 0)

<sup>18</sup> if (i > 0)

<sup>23</sup> while(1)

**See also**

<sup>25</sup> //do processing

<span id="page-151-0"></span>**6.8 Declarators**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-151-2"></span>**6.8.2 Ambiguity resolution**

<span id="page-151-1"></span>**6.8.0 General**

152 of 510

Use of trailing return type syntax avoids a fully qualified return type of a function along

• HIC++ v4.0 [\[9\]](#page-382-4): [7.1.7 Use a trailing return type in preference to type](http://www.codingstandard.com/rule/7-1-7-use-a-trailing-return-type-in-preference-to-type-disambiguation-using-typename/)

**Parameters in an overriding virtual function shall either use the same default arguments as the function they override, or else shall not specify**

Note: Overriding non-virtual functions in a subclass is called function "hiding" or

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A8-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>13</sup> typename A<T>::Type A<T>::F(T const&) noexcept // Non-compliant

<sup>18</sup> auto A<T>::G(T const&) noexcept -> Type // Compliant

**Rule M8-3-1 (required, implementation, automated)**

[disambiguation using typename.](http://www.codingstandard.com/rule/7-1-7-use-a-trailing-return-type-in-preference-to-type-disambiguation-using-typename/)

<span id="page-152-0"></span>**6.8.3 Meaning of declarators**

**any default arguments.**

<span id="page-152-1"></span>**6.8.4 Function definitions**

153 of 510

"redefining". It is prohibited by [A10-2-1.](#page-188-0)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rationale**

**Example**

<sup>4</sup> class A

<sup>6</sup> public:

<sup>5</sup> {

8

<sup>11</sup> };

<sup>14</sup> {

<sup>16</sup> }

<sup>19</sup> {

<sup>21</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> template <typename T>

<sup>12</sup> template <typename T>

<sup>15</sup> // Implementation

<sup>17</sup> template <typename T>

<sup>20</sup> // Implementation

**See also**

with the typename keyword.

<sup>7</sup> using Type = std::int32\_t;

<sup>9</sup> Type F(T const&) noexcept; <sup>10</sup> Type G(T const&) noexcept;

**Rule A8-4-1 (required, implementation, automated)**

**Rationale**

undefined behavior.

be considered.

**Example**

<sup>5</sup> // ...

<span id="page-153-0"></span><sup>11</sup> // ...

**See also**

notation.

See MISRA C++ 2008 [\[7\]](#page-382-2)

154 of 510

2

<sup>4</sup> {

<sup>6</sup> } 7

<sup>10</sup> {

<sup>12</sup> }

**Functions shall not be defined using the ellipsis notation.**

Passing arguments via an ellipsis bypasses the type checking performed by the compiler. Additionally, passing an argument with non-POD class type leads to

Variadic templates offer a type-safe alternative for ellipsis notation. If use of a variadic template is not possible, function overloading or function call chaining can

<sup>1</sup> // \$Id: A8-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> void Print2(const First& first, const Rest&... args) // Compliant

<sup>8</sup> template <typename First, typename... Rest>

<sup>3</sup> void Print1(char\* format, ...) // Non-compliant - variadic arguments are used

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 8-4-1 Functions shall not be defined using the ellipsis

• C++ Core Guidelines [\[11\]](#page-382-6): [Type.8: Avoid reading from varargs or passing vararg](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#SS-type)

**The identifiers used for the parameters in a re-declaration of a function shall**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[9\]](#page-382-4): [14.1.1 Use variadic templates rather than an ellipsis.](http://www.codingstandard.com/section/14-1-template-declarations/)

[arguments. Prefer variadic template parameters instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#SS-type)

**Rule M8-4-2 (required, implementation, automated)**

**be identical to those in the declaration.**

• C++ Core Guidelines [\[11\]](#page-382-6): F.55: [Don't use va\\_arg arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f55-dont-use-va_arg-arguments)

**Rule A8-4-2 (required, implementation, automated)**

**return statement with an expression.**

behavior (and the compiler may not give an error).

<sup>4</sup> std::int32\_t F1() noexcept // Non-compliant

<sup>7</sup> std::int32\_t F2(std::int32\_t x) noexcept(false)

<sup>16</sup> std::int32\_t F3(std::int32\_t x, std::int32\_t y)

**Rationale**

**Exception**

**Example**

<sup>5</sup> { <sup>6</sup> }

<sup>8</sup> {

<sup>10</sup> {

<sup>12</sup> }

13

<sup>15</sup> }

<sup>17</sup> {

<sup>19</sup> {

<sup>21</sup> }

<sup>23</sup> {

<sup>25</sup> }

<span id="page-154-0"></span><sup>27</sup> }

<sup>22</sup> if (y > x)

**See also**

155 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>9</sup> if (x > 100)

<sup>14</sup> return x; // Compliant

<sup>18</sup> if (x > 100 || y > 100)

<sup>24</sup> return (y - x); // Compliant

<sup>26</sup> return (x - y); // Compliant

[from all exit paths.](https://www.securecoding.cert.org/confluence/display/cplusplus/MSC52-CPP.+Value-returning+functions+must+return+a+value+from+all+exit+paths)

**All exit paths from a function with non-void return type shall have an explicit**

In a function with non-void return type, return expression gives the value that the function returns. The absence of a return with an expression leads to undefined

A function may additionally exit due to exception handling (i.e. a throw statement).

<sup>1</sup> // \$Id: A8-4-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>11</sup> throw std::logic\_error("Logic Error"); // Compliant by exception

<sup>20</sup> throw std::logic\_error("Logic Error"); // Compliant by exception

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 8-4-3 All exit paths from a function with non-void

• SEI CERT C++ [\[10\]](#page-382-5): [MSC52-CPP. Value-returning functions must return a value](https://www.securecoding.cert.org/confluence/display/cplusplus/MSC52-CPP.+Value-returning+functions+must+return+a+value+from+all+exit+paths)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

return type shall have an explicit return statement with an expression.

**Rule M8-4-4 (required, implementation, automated)**

**Rule A8-4-3 (advisory, design, non-automated)**

following table helps meeting developer expectations.

<sup>10</sup> // Compliant: passing cheap-to-copy parameter by value

<sup>17</sup> int32\_t Sum(const std::vector<int32\_t> &v)

<sup>19</sup> return std::accumulate(v.begin(), v.end(), 0);

<sup>22</sup> // Compliant: passing in-out parameter by reference

**in/out** f(X &)

**consume** f(X &&)

**Common ways of passing parameters should be used.**

**preceded by &.**

**Rationale**

**Example**

 #include <algorithm> #include <array> #include <cstdint> #include <numeric> #include <string> #include <vector>

<sup>11</sup> int32\_t Increment(int32\_t i)

<sup>23</sup> void Decrement(int32\_t &i)

<sup>13</sup> return i + 1;

2

9

<sup>12</sup> {

<sup>14</sup> } 15

<sup>18</sup> {

<sup>20</sup> } 21

<sup>24</sup> {

156 of 510

See MISRA C++ 2008 [\[7\]](#page-382-2)

**A function identifier shall either be used to call the function or it shall be**

Using common and well-understood parameter passing patterns as summarised in the

**in** f(X) f(const X &)

**forward** template<typename T> f(T &&)

<sup>1</sup> // \$Id: A8-4-3.cpp 308906 2018-02-23 15:34:15Z christof.meerwald \$

<sup>16</sup> // Compliant: passing expensive to copy parameter by reference to const

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**out** X f() f(X &)

**Parameter passing**

cheap to copy or move only cheap to move expensive to move

--i;

struct A

std::string GetGreeting()

return "Hello";

std::string text;

s = text;

void PopulateA(A &a)

<span id="page-156-0"></span>InitArray(a.arr, a.text);

[information](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-conventional)

support return-value-optimization.

});

**See also**

**tuple.**

**Rationale**

157 of 510

// Compliant: returning out parameter by value

std::array<std::string, 1000> arr;

const std::string &text)

 // Expensive to move "out" parameter passed by reference. If // intentional, violation of A8-4-8 needs to be explained

std::for\_each(arr.begin(), arr.end(), [&text] (std::string &s) {

• C++ Core Guidelines [\[11\]](#page-382-6): F.16: [Prefer simple and conventional ways of passing](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-conventional)

**Multiple output values from a function should be returned as a struct or**

Returning multiple values from a function using a struct or tuple clearly states output parameters and allows to avoid confusion of passing them as a reference in a function call. Returning a struct or tuple will not have an additional overhead for compilers that

In C++14, a returned tuple can be conveniently processed using std::tie at the call site, which will put the tuple elements directly into existing local variables. In C++17,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void InitArray(std::array<std::string, 1000> &arr,

// Compliant: passing in-out parameter by reference

**Rule A8-4-4 (advisory, design, automated)**

 } 

{

 } 

{

 }; 

{

 } 

{

}

structured bindings allow to initialize local variables directly from members or elements

Note: For return types representing an abstraction, a struct should be preferred over a

Note: This rule applies equally to std::pair, which is a special kind of tuple for

// \$Id: A8-4-4.cpp 289816 2017-10-06 11:19:42Z michal.szczepankiewicz \$

// Non-compliant, remainder returned as the output parameter

// Compliant, both quotient and remainder returned as a tuple

return std::make\_tuple(dividend / divisor, dividend % divisor);

std::tie(quotient, remainder) = Divide2(26, 5); // store in local variables

**"consume" parameters declared as X && shall always be moved from.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): F.21: [To return multiple "out" values, prefer returning](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi)

// auto [quotient, remainder] = Divide3(26, 5); // since C++17, by

// Compliant since C++17, return tuple using list-initialization

// std::tuple<int, int> Divide3(int dividend, int divisor)

// return { dividend / divisor, dividend % divisor };

**Rule A8-4-5 (required, design, automated)**

int Divide1(int dividend, int divisor, int& remainder)

std::tuple<int, int> Divide2(int dividend, int divisor)

 remainder = dividend % divisor; return dividend / divisor;

of a returned struct or tuple.

generic tuple.

**Example**

#include <tuple>

{

 } 

{

 } 

//{

 //} 

{

<span id="page-157-0"></span>}

int main()

return 0;

**See also**

158 of 510

int quotient, remainder;

// structured bindings

[a tuple or struct.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi)

exactly two elements.

A "consume" parameter is declared with a type of rvalue reference to non-const nontemplate type (X &&). This documents that the value will be consumed in the function (i.e. left in a moved-from state) and requires an explicit 'std::move' at the call site if an lvalue is passed to the function (an rvalue reference can implicitly bind only to an

Note: Other operations may be performed on the "consume" parameter before being

<sup>1</sup> // \$Id: A8-4-5.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

<sup>10</sup> : m\_v{std::move(v)} // Compliant, move from consume parameter

<sup>22</sup> : m\_v{v} // Non-Compliant, consume parameter not moved from

• C++ Core Guidelines [\[11\]](#page-382-6): F.18: [For "consume" parameters, pass by X&& and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**"forward" parameters declared as T && shall always be forwarded.**

**Rationale**

rvalue).

moved.

2

5

13

<sup>16</sup> }; 17

<sup>19</sup> {

25

<span id="page-158-0"></span><sup>27</sup> };

<sup>7</sup> {

<sup>11</sup> { <sup>12</sup> }

<sup>6</sup> class A

<sup>8</sup> public:

<sup>14</sup> private:

<sup>18</sup> class B

<sup>23</sup> { <sup>24</sup> }

<sup>20</sup> public:

**See also**

159 of 510

**Example**

<sup>3</sup> #include <string> <sup>4</sup> #include <vector>

<sup>9</sup> explicit A(std::vector<std::string> &&v)

<sup>21</sup> explicit B(std::vector<std::string> &&v)

<sup>15</sup> std::vector<std::string> m\_v;

<sup>26</sup> std::vector<std::string> m\_v;

[std::move the parameter](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume)

**Rule A8-4-6 (required, design, automated)**

A "forward" parameter is declared with a type of forwarding reference (i.e. an rvalue reference to non-const template type (T &&)). As a forwarding reference can bind to both lvalues and rvalues, preserving lvalue-ness and cv qualifications, it is useful when

However, as the parameter can bind to anything, it should only be used for forwarding

Note: A forwarding parameter can also be declared via "auto &&" in a generic lambda

// \$Id: A8-4-6.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

return T{std::forward<Args>(args) ...}; // Compliant, forwarding args

• C++ Core Guidelines [\[11\]](#page-382-6): F.19: [For "forward" parameters, pass by TP&& and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

forwarding a value to another function using "std::forward".

without performing any other operations on the parameter.

explicit A(std::vector<std::string> &&v);

explicit B(const std::vector<std::string> &v);

template<typename T, typename ... Args>

make<A>(std::vector<std::string>{ });

[only std::forward the parameter](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

• [A18-9-2](#page-356-0) in section [6.18.9](#page-356-0)

std::vector<std::string> v;

T make(Args && ... args)

**Rationale**

**Example**

 #include <string> #include <vector>

{

 }; 

{

{

 } 

{

}

int main()

<span id="page-159-0"></span>make<B>(v);

**See also**

160 of 510

class A

class B

public:

public:

**Rule A8-4-7 (required, design, automated)**

is no longer than two words (i.e. pointers).

indirection is needed in the function body to access the value.

<sup>13</sup> // Non-Compliant, std::string is not trivially copyable

<span id="page-160-0"></span><sup>28</sup> std::cout << a.v1 << ", " << a.v2 << '\n';

[by value and others by reference to const](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in)

<sup>1</sup> // \$Id: A8-4-7.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

<sup>25</sup> // Non-Compliant, A is trivially copyable and no longer than two words

parameters should not be reflected in the calling function.

• C++ Core Guidelines [\[11\]](#page-382-6): F.16: [For "in" parameters, pass cheaply-copied types](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 116: Small, concrete-type arguments (two or three words in size) should be passed by value if changes made to formal

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**Example**

<sup>3</sup> #include <cstdint> <sup>4</sup> #include <iostream> <sup>5</sup> #include <string>

<sup>7</sup> // Compliant, pass by value <sup>8</sup> void output(std::uint32\_t i)

<sup>10</sup> std::cout << i << '\n';

<sup>14</sup> void output(std::string s)

<sup>16</sup> std::cout << s << '\n';

<sup>21</sup> std::uint32\_t v1; <sup>22</sup> std::uint32\_t v2;

<sup>26</sup> void output(const A &a)

2

6

<sup>9</sup> {

<sup>11</sup> } 12

<sup>15</sup> {

<sup>17</sup> } 18

<sup>20</sup> {

<sup>23</sup> }; 24

<sup>27</sup> {

<sup>29</sup> }

**See also**

161 of 510

<sup>19</sup> struct A

**"in" parameters for "cheap to copy" types shall be passed by value.**

Passing an argument by value documents that the argument won't be modified. Copying the value (instead of passing by reference to const) also ensures that no

For the purpose of this rule, "cheap to copy" is defined as a trivially copyable type that

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 117.1: An object should be passed as const

Output parameters are passed to a function as non-const references or pointers that can denote either in-out or out-only parameter. Using return value prevents from

Note: Prefer returning non-value types (i.e. types in a inheritance hierarchy) as

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

T& if the function should not change the value of the object.

// \$Id: A8-4-8.cpp 306164 2018-02-01 15:04:53Z christof.meerwald \$

std::vector<int> SortOutOfPlace(const std::vector<int>& inVec);

void FindAll(const std::vector<int>& inVec, std::vector<int>& outVec);

// Non-compliant: return value as an out-parameter

• [A18-9-2](#page-356-0) in section [6.18.9](#page-356-0)

possible misuse of such a parameter.

std::shared\_ptr or std::unique\_ptr.

B GetB() const& { return obj; }

B&& GetB() && { return std::move(obj); }

// Non-compliant: returns a dangling reference

// Compliant: uses compiler copy-ellision

**Rationale**

**Example**

 #include <iostream> #include <vector>

// Compliant, return value

 { }; 

{

 }; 

{

 } 

{

struct B

struct BB

B obj;

BB&& MakeBb1()

BB MakeBb2()

162 of 510

return BB();

return std::move(BB());

**Rule A8-4-8 (required, design, automated) Output parameters shall not be used.**

 } 

{

}

int main()

<span id="page-162-0"></span>return 0;

**See also**

**Rationale**

modified.

**Example**

{

 } 

{

}

s += '\n';

163 of 510

see rule: [A8-4-8](#page-160-0)

 #include <cstdint> #include <numeric> #include <string> #include <vector>

BB x = MakeBb2();

[output parameters.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out)

 auto cpd = x.GetB(); // copied value auto mvd = MakeBb2().GetB(); // moved value

**Rule A8-4-9 (required, design, automated)**

**"in-out" parameters declared as T & shall be modified.**

// \$Id: A8-4-9.cpp 306178 2018-02-01 15:52:25Z christof.meerwald \$

// Non-Compliant: does not modify the "in-out" parameter

return std::accumulate(v.begin(), v.end(), 0);

int32\_t Sum(std::vector<int32\_t> &v)

void AppendNewline(std::string &s)

// Compliant: Modifying "in-out" parameter

• C++ Core Guidelines [\[11\]](#page-382-6): F.20: [For "out" output values, prefer return values to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out)

An "in-out" parameter is declared with a type of reference to non-const. This means that a fully constructed object is passed into the function that can be read as well as

Note: Completely replacing the passed in object without reading any data from it would make it an "out" parameter instead and is not considered compliant with this rule, also

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): F.17: [For "in-out" parameters, pass by reference to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inout)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 117.2: An object should be passed as T& if the

Passing a parameter by pointer suggests that it can be NULL. If it can't be NULL (i.e. it's not optional) it should therefore be passed by reference instead. Only parameters

Note: The C++ Library Fundamentals TS v2 defines std::observer\_ptr as a near drop-in replacement for raw pointers that makes it explicit that the object is not owned

Note: boost::optional supports reference types, and in C++17 std::optional can be used in conjunction with std::reference\_wrapper (using std::optional

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

19

<sup>22</sup> {

<span id="page-163-1"></span><sup>24</sup> }

<sup>23</sup> ext = ".cpp";

[non-const](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inout)

**See also**

**Rationale**

by the pointer.

**Example**

<sup>3</sup> #include <cstdint> <sup>4</sup> #include <numeric> <sup>5</sup> #include <vector>

2

6

<sup>9</sup> {

<sup>11</sup> } 12

<sup>15</sup> {

<span id="page-163-0"></span><sup>17</sup> }

164 of 510

<sup>20</sup> // Non-Compliant: Replacing parameter value <sup>21</sup> void GetFileExtension(std::string &ext)

function may change the value of the object.

**A parameter shall be passed by reference if it can't be NULL**

with a value type would create an undesirable copy of the object)

<sup>7</sup> // Non-Compliant: non-optional parameter passed by pointer

<sup>10</sup> return std::accumulate(v->begin(), v->end(), 0);

<sup>16</sup> return std::accumulate(v.begin(), v.end(), 0);

<sup>13</sup> // Compliant: non-optional parameter passed by reference

<sup>8</sup> int32\_t Sum(const std::vector<int32\_t> \*v)

<sup>14</sup> int32\_t Sum(const std::vector<int32\_t> &v)

<sup>1</sup> // \$Id: A8-4-10.cpp 307966 2018-02-16 16:03:46Z christof.meerwald \$

**Rule A8-4-10 (required, design, automated)**

that can be NULL shall be passed by pointer.

• C++ Core Guidelines [\[11\]](#page-382-6): F.60: [Prefer T\\* over T& when "no argument" is a valid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr-ref)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 118: Arguments should be passed via pointers

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 118.1: An object should be passed as const T\*

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 118.2: An object should be passed as T\* if its

**A smart pointer shall only be used as a parameter type if it expresses**

If the object passed into the function is merely used without affecting the lifetime, it is

Keeping a copy of a std::shared\_ptr or moving a std::unique\_ptr would be

Note: When an object whose lifetime is managed by a non-local smart pointer is passed by reference or raw pointer, care needs to be taken that the lifetime of the object doesn't end during the duration of the called function. In the case of a std::shared\_ptr this can be achieved by keeping a local copy of the shared\_ptr.

A non-owning smart pointer, like std::observer\_ptr from the C++ Library Fundamentals TS v2, that documents the non-owning property of the parameter does

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A8-4-11.cpp 307966 2018-02-16 16:03:46Z christof.meerwald \$

**See also**

[option](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr-ref)

if NULL values are possible.

value may be modified.

examples that affect the lifetime.

**lifetime semantics**

**Rationale**

**Exception**

**Example**

2

7

<sup>9</sup> {

<sup>12</sup> };

<sup>8</sup> class A

<sup>10</sup> public:

165 of 510

not violate this rule.

 #include <cstdint> #include <memory> #include <numeric> #include <vector>

<sup>11</sup> void do\_stuff();

if its value should not be modified.

**Rule A8-4-11 (required, design, automated)**

preferable to pass it by reference or raw pointer instead.

{

 } else {

 } } 

{

{

 } else {

class B

{

}

 }; 

{

<span id="page-165-0"></span>}

public:

private:

b.add\_a(a);

**See also**

166 of 510

{

 if (a) {

// ...

void bar(A \*a)

// ...

if (a != nullptr)

a->do\_stuff();

m\_v.push\_back(a);

// Non-Compliant: passing object as smart pointer

// Compliant: passing as raw pointer instead

void add\_a(std::shared\_ptr<A> a)

std::vector<std::shared\_ptr<A>> m\_v;

[explicitly express lifetime semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam)

void bar(B &b, std::shared\_ptr<A> a)

// Compliant: storing the shared pointer (affecting lifetime)

• C++ Core Guidelines [\[11\]](#page-382-6): R.30: [Take smart pointers as parameters only to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void foo(std::shared\_ptr<A> a)

a->do\_stuff();

• C++ Core Guidelines [\[11\]](#page-382-6): R.37: [Do not pass a pointer or reference obtained](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r37-do-not-pass-a-pointer-or-reference-obtained-from-an-aliased-smart-pointer)

• C++ Core Guidelines [\[11\]](#page-382-6): F.7: [For general use, take T\\* or T& arguments rather](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-smart)

**A std::unique\_ptr shall be passed to a function as: (1) a copy to express the**

Transferring ownership in the (1) case is unconditional. A temporary std::unique\_ptr is constructed implicitly and move-initialized from the caller's std::unique\_ptr and then passed to the function. This guarantees that the caller's std::unique\_ptr object is

Passing an lvalue reference is suggested to be used if a called function is supposed to replace the object managed by the passed std::unique\_ptr, e.g. call assignment operator or reset method. Otherwise, it is recommended to pass an lvalue reference

Note: Passing a const lvalue reference to std::unique\_ptr does not take ownership and does not allow to replace the managed object. Also, the const qualifier does not apply to the underlying object, but to the smart pointer itself. It is suggested to pass a

It is allowed to transfer ownership by passing a std::unique\_ptr by an rvalue reference in case this reference is moved into a std::unique\_ptr object inside the called function.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

const lvalue reference to the underlying object instead, see [A8-4-11,](#page-163-0) [A8-4-10.](#page-163-1)

<sup>1</sup> // \$Id: A8-4-12.cpp 308795 2018-02-23 09:27:03Z michal.szczepankiewicz \$

**function assumes ownership (2) an lvalue reference to express that the**

[from an aliased smart pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r37-do-not-pass-a-pointer-or-reference-obtained-from-an-aliased-smart-pointer)

**Rule A8-4-12 (required, design, automated)**

to the underlying object instead, see [A8-4-11,](#page-163-0) [A8-4-10.](#page-163-1)

**function replaces the managed object.**

[than smart pointers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-smart)

**Rationale**

empty.

**Exception**

**Example**

<sup>3</sup> #include <memory> <sup>4</sup> #include <iostream>

<sup>12</sup> v.reset();

167 of 510

<sup>6</sup> //compliant, transfers an ownership <sup>7</sup> void Value(std::unique\_ptr<int> v) { }

<sup>10</sup> void Lv1(std::unique\_ptr<int>& v)

<sup>9</sup> //compliant, replaces the managed object

2

5

8

<sup>11</sup> {

<sup>13</sup> } 14

• [A18-5-2](#page-344-0) in section [6.18.5](#page-344-0)

//non-compliant, does not replace the managed object

void Lv2(std::unique\_ptr<int>& v) {}

void Rv1(std::unique\_ptr<int>&& r)

std::unique\_ptr<int> v(std::move(r));

void Rv2(std::unique\_ptr<int>&& r) {}

auto sp = std::make\_unique<int>(7);

auto sp2 = std::make\_unique<int>(9);

auto sp3 = std::make\_unique<int>(9);

//sp2 is empty, because it was moved from in Rv1 function

//sp3 is not empty, because it was not moved from in Rv1 function

[express that a function assumes ownership of a widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r32-take-a-unique_ptrwidget-parameter-to-express-that-a-function-assumes-ownership-of-a-widget)

[express that a function reseats the widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r33-take-a-unique_ptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

**Rule A8-4-13 (required, design, automated)**

**express that the function retains a reference count.**

• HIC++ v4.0 [\[9\]](#page-382-4): 8.2.4: [Do not pass std::unique\\_ptr by const reference.](http://www.codingstandard.com/rule/8-2-4-do-not-pass-stdunique_ptr-by-const-reference/)

• C++ Core Guidelines [\[11\]](#page-382-6): R.32: [Take a unique\\_ptr<widget> parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r32-take-a-unique_ptrwidget-parameter-to-express-that-a-function-assumes-ownership-of-a-widget)

• C++ Core Guidelines [\[11\]](#page-382-6): R.33: [Take a unique\\_ptr<widget>& parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r33-take-a-unique_ptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

• C++ Core Guidelines [\[11\]](#page-382-6): I.11: [Never transfer ownership by a raw pointer \(T\\*\) or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#i11-never-transfer-ownership-by-a-raw-pointer-t-or-reference-t)

**A std::shared\_ptr shall be passed to a function as: (1) a copy to express the**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**function shares ownership (2) an lvalue reference to express that the function replaces the managed object (3) a const lvalue reference to**

//compliant by exception

Value(std::move(sp));

Rv1(std::move(sp2));

Rv2(std::move(sp3));

[reference \(T&\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#i11-never-transfer-ownership-by-a-raw-pointer-t-or-reference-t)

//non-compliant

int main(void)

//sp is empty

<span id="page-167-0"></span>return 0;

**See also**

168 of 510

 

{

 } 

}

{

Passing a std::shared\_ptr by value (1) is clear and makes ownership sharing explicit.

Passing an lvalue reference (2) to std::shared\_ptr is suggested to be used if a called function replaces the managed object on at least one code path, e.g. call assignment operator or reset method. Otherwise, it is recommended to pass an lvalue reference

Functions that take a const lvalue reference (3) to std::shared\_ptr as a parameter are supposed to copy it to another std::shared\_ptr on at least one code path, otherwise the parameter should be passed by a const lvalue reference to the underlying object

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A8-4-13.cpp 308795 2018-02-23 09:27:03Z michal.szczepankiewicz \$

to the underlying object instead, see [A8-4-11,](#page-163-0) [A8-4-10.](#page-163-1)

instead, see [A8-4-11,](#page-163-0) [A8-4-10.](#page-163-1)

 //compliant, explicit ownership sharing void Value(std::shared\_ptr<int> v) { }

//compliant, replaces the managed object

 //non-compliant, does not replace the managed object //shall be passed by int& so that API that does not //extend lifetime of an object is not polluted

//compliant, shared\_ptr copied in the called function

//non-compliant, const lvalue reference not copied

void Lv1(std::shared\_ptr<int>& v)

void Lv2(std::shared\_ptr<int>& v)

void Clv1(const std::shared\_ptr<int>& v)

//to a shared\_ptr object on any code path

void Clv2(const std::shared\_ptr<int>& v)

//shall be passed by const int&

std::cout << \*v << std::endl;

**Rationale**

**Example**

 #include <memory> #include <iostream>

v.reset();

//with smart pointers

{

 } 

{

 } 

{

 } 

{

}

++(\*v);

Value(v);

169 of 510

• C++ Core Guidelines [\[11\]](#page-382-6): R.34: [Take a shared\\_ptr<widget> parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r34-take-a-shared_ptrwidget-parameter-to-express-that-a-function-is-part-owner)

• C++ Core Guidelines [\[11\]](#page-382-6): R.35: [Take a shared\\_ptr<widget>& parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r35-take-a-shared_ptrwidget-parameter-to-express-that-a-function-might-reseat-the-shared-pointer)

• C++ Core Guidelines [\[11\]](#page-382-6): R.36: [Take a const shared\\_ptr<widget>& parameter](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r36-take-a-const-shared_ptrwidget-parameter-to-express-that-it-might-retain-a-reference-count-to-the-object-)

A large number of parameters of fundamental type (particularly of arithmetic type) can be an indication of bad interface design as it does not make it obvious what the units are, and there is no way for the compiler to warn when parameters are passed in the

When several parameters are related, combining the parameters into a separate user-

Similarly, a type of pointer to void does not provide any type safety and alternatives like a pointer to a common base class or using a (potentially constrained) template

37

<sup>38</sup> //non-compliant

**See also**

**Rationale**

**Example**

170 of 510

<sup>3</sup> #include <cstdint> <sup>4</sup> #include <chrono>

2

5

8

11 12

<sup>39</sup> void Rv1(std::shared\_ptr<int>&& r) {}

defined type should be considered.

parameter should be considered.

<sup>7</sup> void Sleep(std::uint32\_t duration);

<sup>9</sup> // Compliant: strongly typed

<sup>6</sup> // Non-compliant: unit of duration not obvious

<sup>13</sup> // Non-compliant: list of related parameters with same type

<sup>14</sup> void SetAlarm(std::uint32\_t year, std::uint32\_t month, std::uint32\_t day, <sup>15</sup> std::uint32\_t hour, std::uint32\_t minute, std::uint32\_t second);

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>10</sup> void Sleep(std::chrono::seconds duration);

[express that a function is part owner.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r34-take-a-shared_ptrwidget-parameter-to-express-that-a-function-is-part-owner)

**Rule A8-4-14 (required, design, non-automated) Interfaces shall be precisely and strongly typed.**

[express that a function might reseat the shared pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r35-take-a-shared_ptrwidget-parameter-to-express-that-a-function-might-reseat-the-shared-pointer)

[to express that it might retain a reference count to the object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r36-take-a-const-shared_ptrwidget-parameter-to-express-that-it-might-retain-a-reference-count-to-the-object-)

Using precise and strong types in interfaces helps using them correctly.

wrong order (as the types are the same or implicitly convertible).

<sup>1</sup> // \$Id: A8-4-14.cpp 326058 2018-07-16 07:52:31Z christof.meerwald \$

16

**See also**

**Rationale**

behavior.

initialized.

**Example**

<sup>8</sup> void local()

171 of 510

4

7

12

16

<sup>9</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string>

immediately when they are defined.

<span id="page-170-0"></span>**6.8.5 Initializers**

<sup>17</sup> // Compliant: strongly typed

<sup>18</sup> void SetAlarm(std::chrono::system\_clock::time\_point const & when);

**Rule A8-5-0 (required, implementation, automated) All memory shall be initialized before it is read.**

<sup>1</sup> // \$Id: A8-5-0.cpp 307536 2018-02-14 12:35:11Z jan.babst \$

<sup>11</sup> std::int32\_t b{}; // Compliant - zero initialization

<sup>13</sup> b = a; // Non-compliant - uninitialized memory read

<sup>15</sup> b = a; // Compliant - read from initialized memory

<sup>6</sup> // is zero-initialized.

<sup>10</sup> std::int32\_t a; // No initialization

<sup>14</sup> a = zero; // Compliant - a is zero now

• C++ Core Guidelines [\[11\]](#page-382-6): I.4: [Make interfaces precisely and strongly typed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-typed)

Objects with automatic or dynamic storage duration are default-initialized if no initializer is specified. Default initialization produces indeterminate values for objects of neither class nor array types. Default initialization of array types leads to default initialization of each array element. Reading from indeterminate values may produce undefined

Thus, all local variables, member variables, or objects allocated dynamically must be explicitly initialized before their values are read, unless they are of class type or array of non-fundamental type. It is recommended practice to initialize all such objects

Note: Zero-initialization will happen before any other initialization for any objects with static or thread-local storage duration. Thus, such objects need not be explicitly

<sup>5</sup> static std::int32\_t zero; // Compliant - Variable with static storage duration

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::string s; // Compliant - default constructor is a called

auto const a = new std::int32\_t; // No initialization

\*b = \*a; // Non-compliant - uninitialized memory read

\*b = \*a; // Compliant - read from initialized memory

auto const b = new std::int32\_t{}; // Compliant - zero initialization

new std::string; // Compliant - default constructor is a called

// Members of Bad are default-initialized by the (implicitly generated) default

Bad bad; // Default constructor is called, but members a not initialized

Good good; // Default constructor is called and initializes members

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

bad.b = bad.a; // Non-compliant - uninitialized memory read

bad.b = bad.a; // Compliant - read from initialized memory

bad.a = zero; // Compliant - bad.a is zero now

std::int32\_t x = good.a; // Compliant

// Note: These examples violate A18-5-2

\*a = zero; // Compliant - a is zero now

// constructor. Note that this violates A12-1-1.

// Compliant - Members of Good are explicitly initialized.

// read from s

void dynamic()

 delete b; delete a;

delete s;

struct Bad

struct Good

void members()

172 of 510

auto const s =

// read from \*s

 std::int32\_t a; std::int32\_t b;

 std::int32\_t a{0}; std::int32\_t b{0};

// This also complies to A12-1-1.

 } 

{

 } 

{

 }; 

{

 }; 

{

• MISRA C++ 2008 [\[7\]](#page-382-2): 8-5-1: All variables shall have a defined value before they

• HIC++ v4.0 [\[9\]](#page-382-4): 8.4.1: [Do not access an invalid object or an object with](http://www.codingstandard.com/rule/8-4-1-do-not-access-an-invalid-object-or-an-object-with-indeterminate-value/)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 142: All variables shall be initialized before

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): EXP53-CPP: [Do not read uninitialized](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP53-CPP.+Do+not+read+uninitialized+memory)

**In an initialization list, the order of initialization shall be following: (1) virtual base classes in depth and left to right order of the inheritance graph, (2) direct base classes in left to right order of inheritance list, (3) non-static data members in the order they were declared in the class definition.**

To avoid confusion and possible use of uninitialized data members, it is recommended

Regardless of the order of member initializers in a initialization list, the order of

• Virtual base classes in depth and left to right order of the inheritance graph.

Note that "The order of derivation is relevant only to determine the order of default initialization by constructors and cleanup by destructors." [C++14 Language Standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Direct non-virtual base classes in left to right order of inheritance list.

• Non-static member data in order of declaration in the class definition.

• C++ Core Guidelines [\[11\]](#page-382-6): ES.20: [Always initialize an object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#es20-always-initialize-an-object)

<sup>68</sup> std::int32\_t y = good.b; // Compliant

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 8.5: [dcl.init]

**Rule A8-5-1 (required, implementation, automated)**

that the initialization list matches the actual initialization order.

<sup>1</sup> // \$Id: A8-5-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<span id="page-172-0"></span><sup>69</sup> }

**See also**

are used.

use.

**Rationale**

[\[3\]](#page-382-1)]

<sup>4</sup> class A

173 of 510

<sup>5</sup> {

**Example**

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string>

initialization is always:

[memory](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP53-CPP.+Do+not+read+uninitialized+memory)

[indeterminate value](http://www.codingstandard.com/rule/8-4-1-do-not-access-an-invalid-object-or-an-object-with-indeterminate-value/)

 }; class B

 { };

{

 }; class D

 { }; class E

 { };

{

public:

private:

**See also**

174 of 510

{

<span id="page-173-0"></span>};

F(F const& oth)

 std::int32\_t number1; std::uint8\_t number2;

[they are declared](http://www.codingstandard.com/rule/12-4-4-write-members-in-an-initialization-list-in-the-order-in-which-they-are-declared/)

See MISRA C++ 2008 [\[7\]](#page-382-2)

 } // Non-compliant - incorrect // order of initialization

public:

private:

std::string s;

class C : public virtual B, public A

C() : B(), A(), s() {} // Compliant

// C() : A(), B() { } // Non-compliant - incorrect order of initialization

class F : public virtual A, public B, public virtual D, public E

**Rule M8-5-2 (required, implementation, automated)**

**initialization of arrays and structures.**

F() : A(), D(), B(), E(), number1(0), number2(0U) {} // Compliant

: B(), E(), A(), D(), number1(oth.number1), number2(oth.number2)

• HIC++ v4.0 [\[9\]](#page-382-4)[:12.4.4 Write members in an initialization list in the order in which](http://www.codingstandard.com/rule/12-4-4-write-members-in-an-initialization-list-in-the-order-in-which-they-are-declared/)

**Braces shall be used to indicate and match the structure in the non-zero**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A8-5-2 (required, implementation, automated)**

numeric values, and it is immune to C++'s most vexing parse.

assignment, because different function calls are involved.

function declaration which returns an object of type "Class".

braced-initialization {} within templates.

<sup>9</sup> std::int8\_t x2{50}; // Compliant

<sup>15</sup> std::int8\_t x6(x5); // Non-compliant

<sup>11</sup> // and more readable

**initialization.**

**Rationale**

**Exception**

**Example**

<sup>5</sup> {

<sup>16</sup> }

<sup>18</sup> {

21

<sup>17</sup> class A

<sup>19</sup> public:

175 of 510

<sup>2</sup> #include <cstdint>

<sup>4</sup> void F1() noexcept

<sup>6</sup> std::int32\_t x1 =

<sup>12</sup> std::int8\_t x4 =

<sup>3</sup> #include <initializer\_list>

**Braced-initialization {}, without equals sign, shall be used for variable**

Braced-initialization using {} braces is simpler and less ambiguous than other forms of initialization. It is also safer, because it does not allow narrowing conversions for

The use of an equals sign for initialization misleads into thinking that an assignment is taking place, even though it is not. For built-in types like int, the difference is academic, but for user-defined types, it is important to explicitly distinguish initialization from

Note that most vexing parse is a form of syntactic ambiguity resolution in C++, e.g. "Class c()" could be interpreted either as a variable definition of class "Class" or a

Note that in order to avoid grammar ambiguities, it is highly recommended to use only

If a class declares both a constructor taking std::initializer\_list argument and a constructor which invocation will be ignored in favor of std::initializer\_list constructor,

this rule is not violated by calling a constructor using () parentheses, see [A8-5-4.](#page-176-0)

<sup>1</sup> // \$Id: A8-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> 7.9; // Non-compliant - x1 becomes 7 without compilation error <sup>8</sup> // std::int32\_t y {7.9}; // Compliant - compilation error, narrowing

<sup>10</sup> std::int8\_t x3 = {50}; // Non-compliant - std::int8\_t x3 {50} is equivalent

<sup>13</sup> 1.0; // Non-compliant - implicit conversion from double to std::int8\_t

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> std::int8\_t x5 = 300; // Non-compliant - narrowing occurs implicitly

<sup>20</sup> A(std::int32\_t first, std::int32\_t second) : x{first}, y{second} {}

private:

struct B

public:

private:

};

{

 }; class C

{

};

{

};

{

};

{

}

 std::int32\_t x; std::int32\_t y;

 std::int16\_t x; std::int16\_t y;

 std::int32\_t x; std::int32\_t y;

void F2() noexcept

A a3(1, 5); // Non-compliant

// constructor is

// called

// is

std::int32\_t x = 0;

// Compilation error

void F3() noexcept

176 of 510

C(std::int32\_t first, std::int32\_t second) : x{first}, y{second} {}

C(std::initializer\_list<std::int32\_t> list) : x{0}, y{0} {}

A a1{1, 5}; // Compliant - calls constructor of class A

B b1{5, 0}; // Compliant - struct members initialization

// C(std::int32\_t, std::int32\_t) constructor

// called with an empty initializer\_list

// C(std::initializer\_list<std::int32\_t>)

// auto y = T(u); // Non-compliant - is it construction or cast?

<span id="page-175-0"></span>F1(0, "abcd"); // Compile-time error, cast from const char\* to int

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

C c4({2, 2}); // Compliant by exception -

// constructor is called

T v2{x}; // Compliant - v2 is a variable

 template <typename T, typename U> void F1(T t, U u) noexcept(false)

T v1(x); // Non-compliant

A a2 = {1, 5}; // Non-compliant - calls a default constructor of class A

// and not copy constructor or assignment operator.

C c1{2, 2}; // Compliant - C(std::initializer\_list<std::int32\_t>)

C c2(2, 2); // Compliant by exception - this is the only way to call

C c3{{}}; // Compliant - C(std::initializer\_list<std::int32\_t>) constructor

• C++ Core Guidelines [\[11\]](#page-382-6): [ES.23 Prefer the {} initializer syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-list)

**Rule A8-5-3 (required, implementation, automated)**

**A variable of type auto shall not be initialized using {} or ={}**

will be introduced into the C++ Language Standard with C++17.

<sup>7</sup> // not compliant with A8-5-2.

<sup>12</sup> // non-compliant with A8-5-2.

<sup>15</sup> std::int8\_t x5{10}; // Compliant

<sup>1</sup> // \$Id: A8-5-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> auto x2{10}; // Non-compliant - according to C++14 standard the

<sup>6</sup> auto x1(10); // Compliant - the auto-declared variable is of type int, but

<sup>9</sup> // auto-declared variable is of type std::initializer\_list. <sup>10</sup> // However, it can behave differently on different compilers. <sup>11</sup> auto x3 = 10; // Compliant - the auto-declared variable is of type int, but

<sup>13</sup> auto x4 = {10}; // Non-compliant - the auto-declared variable is of type <sup>14</sup> // std::initializer\_list, non-compliant with A8-5-2.

• Effective Modern C++ [\[13\]](#page-382-12): Item 2. Understand auto type deduction.

• Effective Modern C++ [\[13\]](#page-382-12): Item 7. Distinguish between () and {} when creating

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

• C++ Core Guidelines [\[11\]](#page-382-6): [T.68: Use {} rather than \(\) within templates to avoid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namert-castat68-use--rather-than--within-templates-to-avoid-ambiguities)

• Effective Modern C++ [\[13\]](#page-382-12): Item 7. Distinguish between () and {} when creating

If an initializer of a variable of type auto is enclosed in braces, then the result of type deduction may lead to developer confusion, as the variable initialized using {} or ={} will

Note that some compilers, e.g. GCC or Clang, can implement this differently initializing a variable of type auto using {} will deduce an integer type, and initializing using ={} will deduce a std::initializer\_list type. This is desirable type deduction which

• C++ Core Guidelines [\[11\]](#page-382-6): ES.64: [Use the T{e} notation for construction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es64-use-the-tenotation-for-construction)

**See also**

[ambiguities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namert-castat68-use--rather-than--within-templates-to-avoid-ambiguities)

objects.

**Rationale**

**Example**

<sup>5</sup> {

<span id="page-176-0"></span><sup>16</sup> }

**See also**

177 of 510

objects.

<sup>2</sup> #include <cstdint>

<sup>4</sup> void Fn() noexcept

<sup>3</sup> #include <initializer\_list>

**braced-initialization.**

always be of std::initializer\_list type.

**Rule A8-5-4 (advisory, implementation, automated)**

**member function constructors.**

on which constructor was intended to be called.

<sup>8</sup> //non-compliant, there are other constructors <sup>9</sup> //apart from initializer\_list one defined

<sup>28</sup> std::vector<std::size\_t> collection;

**Rationale**

**Example**

5

7

<sup>11</sup> {

<sup>19</sup> }; 20

<sup>22</sup> {

26

<sup>21</sup> class B

<sup>23</sup> public:

<sup>27</sup> private:

178 of 510

<sup>10</sup> class A

<sup>12</sup> public:

<sup>2</sup> #include <cstdint>

<sup>4</sup> #include <vector>

<sup>6</sup> #include <iostream>

<sup>13</sup> A() = default;

<sup>17</sup> std::size\_t x; <sup>18</sup> std::size\_t y;

<sup>24</sup> B() = default;

} <sup>16</sup> private:

<sup>3</sup> #include <initializer\_list>

**If a class has a user-declared constructor that takes a parameter of type std::initializer\_list, then it shall be the only constructor apart from special**

If an object is initialized using {} braced-initialization, the compiler strongly prefers constructor taking parameter of type std::initializer\_list to other constructors. Thus, if it is defined in the class, it is initially a sole member of the candidate set of the two-phase overload resolution. Only if no viable std::initializer\_list is found,

Such a case can be non-intuitive for developers and can lead to reviewers' confusion

If other constructors (besides the std::initializer\_list one and special member functions) are declared in a class, then it is suggested to use, e.g. the std::vector<int >( {1,1} ) syntax instead of std::vector<int> v{1, 1}, which makes the intent clear.

the rest of constructors are considered in the second overload resolution.

<sup>1</sup> // \$Id: A8-5-4.cpp 319328 2018-05-15 10:30:25Z michal.szczepankiewicz \$

<sup>14</sup> A(std::size\_t num1, std::size\_t num2) : x{num1}, y{num2} {}

<sup>25</sup> B(std::initializer\_list<std::size\_t> list) : collection{list} { }

<sup>15</sup> A(std::initializer\_list<std::size\_t> list) : x{list.size()}, y{list.size()} {

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>29</sup> }; 30

<sup>32</sup> {

<sup>38</sup> }

<sup>40</sup> {

<sup>45</sup> }

<sup>31</sup> void F1() noexcept

recommended

by exception

recommended

recommended

objects.

<span id="page-178-0"></span>**6.9 Classes**

**to class-data.**

179 of 510

<span id="page-178-1"></span>**6.9.3 Member function**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**See also**

<sup>39</sup> void F2() noexcept

<sup>33</sup> A a1{}; // Calls A::A()

<sup>41</sup> B b1{}; // Calls B::B()

<sup>34</sup> A a2{{}}; // Calls A::A(std::initializer\_list<std::size\_t>) <sup>35</sup> A a3{0, 1}; // Calls A::A(std::initializer\_list<std::size\_t>), not

<sup>42</sup> B b2{{}}; // Calls B::B(std::initializer\_list<std::size\_t>) <sup>43</sup> B b3{1, 2}; // Calls B::B(std::initializer\_list<std::size\_t>), not

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 13.3.1.7: [over.match.list]

**Rule M9-3-1 (required, implementation, automated)**

Note: This rule applies to smart pointers, too.

<sup>44</sup> B b4({1, 2}); // Calls B::B(std::initializer\_list<std::size\_t>),

• Effective Modern C++ [\[13\]](#page-382-12): Item 7. Distinguish between () and {} when creating

**Const member functions shall not return non-const pointers or references**

Note: "The class-data for a class is all non-static member data and any resources

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

acquired in the constructor or released in the destructor." [MISRA C++ 2008 [\[7\]](#page-382-2)]

<sup>36</sup> A a4({0, 1});// Calls A::A(std::initializer\_list<std::size\_t>), recommended <sup>37</sup> A a5(0, 1); // Calls A::A(std::size\_t, std::size\_t), compliant with A8-5-2

**Rule A9-3-1 (required, implementation, partially automated)**

**to private or protected data owned by the class.**

**Rationale**

See: [Ownership](#page-502-1).

**Exception**

**Example**

<sup>5</sup> class A

<sup>7</sup> public:

<sup>6</sup> {

<sup>12</sup> {

<sup>14</sup> }

<sup>16</sup> private:

<sup>21</sup> A a{10};

15

<sup>18</sup> };

<sup>20</sup> {

<sup>24</sup> }

<sup>26</sup> {

<sup>25</sup> class B

<sup>27</sup> public:

180 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory> <sup>4</sup> #include <utility>

<sup>9</sup> // Implementation <sup>10</sup> std::int32\_t&

<sup>13</sup> return x;

<sup>17</sup> std::int32\_t x;

<sup>19</sup> void Fn1() noexcept

<sup>29</sup> // Implementation

<sup>22</sup> std::int32\_t& number = a.GetX();

**Member functions shall not return non-const "raw" pointers or references**

By implementing class interfaces with member functions the implementation retains more control over how the object state can be modified and helps to allow a class to be maintained without affecting clients. Returning a handle to data that is owned by the class allows for clients to modify the state of the object without using an interface.

Note that this rule applies to data that are owned by the class (i.e. are class-data). Nonconst handles to objects that are shared between different classes may be returned.

Classes that mimic smart pointers and containers do not violate this rule.

<sup>1</sup> // \$Id: A9-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>11</sup> GetX() noexcept // Non-compliant - x is a resource owned by the A class

<sup>28</sup> explicit B(std::shared\_ptr<std::int32\_t> ptr) : sharedptr(std::move(ptr)) {}

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>23</sup> number = 15; // External modification of private class data

<sup>30</sup> std::shared\_ptr<std::int32\_t> GetSharedPtr() const

<sup>8</sup> explicit A(std::int32\_t number) : x(number) {}

noexcept // Compliant - sharedptr is a variable being shared between

std::shared\_ptr<std::int32\_t> ptr = std::make\_shared<std::int32\_t>(10);

\*ptr = 50; // External modification of ptr which shared between b1 and b2

\*shared = 100; // External modification of ptr which shared between b1 and

noexcept // Non-compliant - only unique\_ptr is const, the object that

: ownedptr{std::make\_unique<std::int32\_t>(number)}

const std::unique\_ptr<std::int32\_t>& GetOwnedPtr() const

const std::int32\_t& GetData() const noexcept // Compliant

 // data = 20; // Can not modify data, it is a const reference const std::unique\_ptr<std::int32\_t>& ptr = c.GetOwnedPtr();

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// it is pointing to is modifiable

std::unique\_ptr<std::int32\_t> ownedptr;

const std::int32\_t& data = c.GetData();

<span id="page-180-0"></span>\*ptr = 20; // Internal data of class C modified

// instances

std::shared\_ptr<std::int32\_t> sharedptr;

return sharedptr;

// instances

auto shared = b1.GetSharedPtr();

// b2 instances

explicit C(std::int32\_t number)

void Fn2() noexcept

 B b1{ptr}; B b2{ptr};

{

}

private:

};

{

}

{

class C

 { }

{

}

{

}

private:

C c{10};

181 of 510

};

{

}

public:

// Implementation

return ownedptr;

return \*ownedptr;

void Fn3() noexcept

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 9-3-2 Member functions shall not return non-const

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 112: Function return values should not obscure

**If a member function can be made static then it shall be made static,**

Note: Static methods can only modify static members of a class, they are not able to

Note: Const methods can only modify static members of a class or mutable-declared

• C++ Core Guidelines [\[11\]](#page-382-6): Con.2: [By default, make member functions const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con2-by-default-make-member-functions-const)

Unions are not type safe and their usage can be misleading and easily misinterpreted

It is allowed to use tagged unions until std::variant is available in the C++ Standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A9-5-1.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

**otherwise if it can be made const then it shall be made const.**

**See also**

**See also**

<span id="page-181-0"></span>**6.9.5 Unions**

**Rationale**

**Exception**

**Example**

<sup>4</sup> // Compliant <sup>5</sup> struct Tagged

182 of 510

2

<sup>6</sup> {

by developers.

Library (C++17)

<sup>3</sup> #include <cstdint>

<sup>7</sup> enum class TYPE

handles to class-data.

resource ownership.

See MISRA C++ 2008 [\[7\]](#page-382-2)

access data of a class instance.

members of a class instance.

**Unions shall not be used.**

**Rule M9-3-3 (required, implementation, automated)**

**Rule A9-5-1 (required, implementation, automated)**

<sup>8</sup> {

<sup>11</sup> }; <sup>12</sup> union {

<sup>15</sup> };

<sup>17</sup> }; 18

<sup>20</sup> {

22

25

28

<sup>30</sup> }

<sup>9</sup> UINT, <sup>10</sup> FLOAT

<sup>13</sup> uint32\_t u; <sup>14</sup> float f;

<sup>16</sup> TYPE which;

<sup>19</sup> int main(void)

<sup>21</sup> Tagged un;

<sup>23</sup> un.u = 12;

<sup>29</sup> return 0;

**See also**

[unions](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c182-use-anonymous-unions-to-implement-tagged-unions)

<span id="page-182-0"></span>**6.9.6 Bit-fields**

183 of 510

See MISRA C++ 2008 [\[7\]](#page-382-2)

<sup>26</sup> un.u = 3.14f;

<sup>24</sup> un.which = Tagged::TYPE::UINT;

<sup>27</sup> un.which = Tagged::TYPE::FLOAT;

integral or enumeration types only

• MISRA C++ 2008 [\[7\]](#page-382-2): M9-5-1: Unions shall not be used

• C++ Core Guidelines [\[11\]](#page-382-6): C.181: [Avoid "naked" unions](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c181-avoid-naked-unions)

**Rule M9-6-1 (required, implementation, non-automated)**

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 153: Bit-fields shall have explicitly unsigned

• C++ Core Guidelines [\[11\]](#page-382-6): C.182: [Use anonymous unions to implement tagged](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c182-use-anonymous-unions-to-implement-tagged-unions)

• C++ Core Guidelines [\[11\]](#page-382-6): Type.7: [Avoid naked union: Use variant instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c181-avoid-naked-unions)

**When the absolute positioning of bits representing a bit-field is required,**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**then the behavior and packing of bit-fields shall be documented.**

**Rule A9-6-1 (required, design, partially automated)**

**members of types with defined sizes.**

with an underlying type that has a defined size.

a two's complement representation.

**Rationale**

[6-2.](#page-184-0)

3

<sup>5</sup> {

<sup>11</sup> {

<sup>17</sup> {

<sup>23</sup> {

<sup>30</sup> {

<sup>6</sup> E11, <sup>7</sup> E12, <sup>8</sup> E13 <sup>9</sup> };

<sup>12</sup> E21, <sup>13</sup> E22, <sup>14</sup> E23 <sup>15</sup> };

<sup>18</sup> E31, <sup>19</sup> E32, <sup>20</sup> E33 <sup>21</sup> }; <sup>22</sup> enum E4

<sup>24</sup> E41, <sup>25</sup> E42, <sup>26</sup> E43 <sup>27</sup> }; 28

<sup>29</sup> class C

184 of 510

<sup>16</sup> enum class E3

**Example**

<sup>2</sup> #include <cstdint>

<sup>4</sup> enum class E1 : std::uint8\_t

<sup>10</sup> enum class E2 : std::int16\_t

**Data types used for interfacing with hardware or conforming to**

**communication protocols shall be trivial, standard-layout and only contain**

When the layout of data types is important, only those types that have a defined size shall be used (see [A3-9-1,](#page-66-0) this excludes bool, wchar\_t, pointers, and pointers to members). Enumeration types may be used if they have been explicitly declared

Note: As the use of bit-fields is only allowed for interfacing with hardware or conforming to communication protocols, this restriction on types also applies to bit-fields, see [A9-](#page-184-0)

Note: The signed exact-width integer types like std::int16\_t are guaranteed to have

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A9-6-1.cpp 319312 2018-05-15 08:29:17Z christof.meerwald \$

public:

defined

// type

 }; 

{

 }; 

{

}

C c;

**See also**

185 of 510

void Fn() noexcept

<span id="page-184-0"></span>c.f1 = E1::E11;

struct D

 std::int32\_t a : 2; // Compliant std::uint8\_t b : 2U; // Compliant

char d : 2; // Non-compliant

 E1 f1 : 2; // Compliant E2 f2 : 2; // Compliant

// underlying type

std::int8\_t a; // Compliant

 std::uint16\_t c1 : 8; // Compliant std::uint16\_t c2 : 8; // Compliant

unsigned or signed integral type

integral or enumeration types only

**Rule A9-6-2 (required, design, non-automated)**

[enumeration type](http://www.codingstandard.com/section/9-2-bit-fields/)

**communication protocols.**

bool c : 1; // Non-compliant - the size of bool is implementation defined

wchar\_t e : 2; // Non-compliant - the size of wchar\_t is implementation

E3 f3 : 2; // Non-compliant - E3 enum class does not explicitly define

E4 f4 : 2; // Non-compliant - E4 enum does not explicitly define underlying

• MISRA C++ 2008 [\[7\]](#page-382-2): A9-6-2: Bit-fields shall be either bool type or an explicitly

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 154: Bit-fields shall have explicitly unsigned

• HIC++ v4.0 [\[9\]](#page-382-4): 9.2.1: [Declare bit-fields with an explicitly unsigned integral or](http://www.codingstandard.com/section/9-2-bit-fields/)

**Bit-fields shall be used only when interfacing to hardware or conforming to**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

bool b; // Non-compliant - the size of bool is

// implementation defined

Usage of bit-fields increases code complexity and certain aspects of bit-field manipulation can be error prone and implementation-defined. Hence a bit-field usage is reserved only when interfacing to hardware or conformance to communication

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 155: Bit-fields will not be used to pack data into

**Named bit-fields with signed integer type shall have a length of more than**

Note: The signed exact-width integer types like std::int16\_t are guaranteed to have a two's complement representation (see also [A9-6-1\)](#page-182-0). In this case, a single bit signed bit-field contains only a sign bit, thus it can represent values either (-1) or (0). Therefore, to avoid developers' confusion, it is recommended to use unsigned types

Note: [A9-6-1](#page-182-0) restricts the types allowed to be used in these contexts.

a word for the sole purpose of saving space.

**Rule A10-0-1 (required, design, non-automated)**

See: [Is-a-relationship](#page-507-0), [Has-a-relationship](#page-507-1)

**Public inheritance shall be used to implement "is-a" relationship.**

Public and non-public inheritance have a very different application and it shall be used

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 91: Public inheritance will be used to implement

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M9-6-4 (required, implementation, automated)**

**Rationale**

protocols

**See also**

**one bit.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

for single bit bit-fields.

<span id="page-185-1"></span>**6.10.0 General**

**Rationale**

accordingly.

**See also**

186 of 510

<span id="page-185-0"></span>**6.10 Derived Classes**

"is-a" relationships.

**Rule A10-0-2 (required, design, non-automated)**

See: [Is-a-relationship](#page-507-0), [Has-a-relationship](#page-507-1)

**Rule A10-1-1 (required, implementation, automated)**

**relationship.**

**Rationale**

accordingly.

**See also**

<span id="page-186-0"></span>**6.10.1 Multiple base Classes**

the code more difficult to maintain.

<sup>6</sup> void F1() noexcept(false) {}

<sup>15</sup> void F2() noexcept(false) {}

See: [Diamond-Problem](#page-505-2), [Interface-Class](#page-505-3)

**interface class.**

**Rationale**

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

<sup>8</sup> private:

<sup>14</sup> public:

<sup>17</sup> private:

187 of 510

<sup>4</sup> {

7

<sup>11</sup> }; <sup>12</sup> class B

<sup>13</sup> {

16

<sup>2</sup> #include <cstdint>

<sup>9</sup> std::int32\_t x{0}; <sup>10</sup> std::int32\_t y{0};

**Membership or non-public inheritance shall be used to implement "has-a"**

Public and non-public inheritance have a very different application and it shall be used

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 93: "has-a" or "is-implemented-in-terms-of" relationships will be modeled through membership or non-public inheritance.

**Class shall not be derived from more than one base class which is not an**

Multiple inheritance exposes derived class to multiple implementations. This makes

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A10-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

public B // Non-compliant - A and B are both not interface classes

public E // Non-compliant - A and B are both not interface classes

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 88 Multiple inheritance shall only be allowed in the following restricted form: n interfaces plus m private implementations, plus at

• HIC++ v4.0 [\[9\]](#page-382-4): [10.3.1 Ensure that a derived class has at most one base class](http://www.codingstandard.com/section/10-3-abstract-classes/)

• C++ Core Guidelines [\[11\]](#page-382-6): [C.135: Use multiple inheritance to represent multiple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-mi-interfaceac135-use-multiple-inheritance-to-represent-multiple-distinct-interfaces)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

public E // Compliant - D and E are interface classes

**Rule M10-1-1 (advisory, implementation, automated) Classes should not be derived from virtual bases.**

std::int32\_t x{0};

class C : public A,

virtual ~D() = 0;

virtual ~E() = 0;

 class F : public A, public B, public D,

 class G : public A, public D,

**See also**

188 of 510

 virtual void F3() noexcept = 0; virtual void F4() noexcept = 0;

virtual void F5() noexcept = 0;

static constexpr std::int32\_t value{10};

most one protected implementation.

[which is not an interface class.](http://www.codingstandard.com/section/10-3-abstract-classes/)

[distinct interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-mi-interfaceac135-use-multiple-inheritance-to-represent-multiple-distinct-interfaces)

See MISRA C++ 2008 [\[7\]](#page-382-2)

};

 { }; class D

{

 }; class E

{

};

 { };

<span id="page-187-0"></span> { };

public:

public:

**Rule M10-1-2 (required, implementation, automated)**

**Rule M10-1-3 (required, implementation, automated)**

**Rule M10-2-1 (advisory, implementation, automated)**

**Rule A10-2-1 (required, implementation, automated)**

manipulate it, resulting in unnecessary complexity and error.

Redefinition of functions from private inheritance do not violate this rule.

**hierarchy.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**same hierarchy.**

**be unique.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**derived classes.**

class are not affected by this rule.

**Rationale**

**Exception**

**Example**

189 of 510

<span id="page-188-0"></span>**6.10.2 Member name lookup**

**A base class shall only be declared virtual if it is used in a diamond**

**An accessible base class shall not be both virtual and non-virtual in the**

**All accessible entity names within a multiple inheritance hierarchy should**

**Non-virtual public or protected member functions shall not be redefined in**

A non-virtual member function specifies an invariant over the hierarchy. It cannot be overridden in derived classes, but it can be hidden by a derived class member (data or function) with the same identifier. The effect of this hiding is to defeat polymorphism by causing an object to behave differently depending on which interface is used to

Note that a maintenance change to a private implementation detail could impact clients of the base class, and often it will be the case that those clients may not be in a position to fix the problem. Therefore, redefinitions of functions which are private in the base

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A10-2-1.cpp 317123 2018-04-23 08:48:11Z ilya.burylov \$

F() noexcept {} // Non-compliant - F() function from A class hidden by B

void G() noexcept override {} // Compliant - G() function from A class

void H() noexcept {} // Compliant - H() function is private in A class

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 94 An inherited nonvirtual function shall not be

• C++ Core Guidelines [\[11\]](#page-382-6): [ES.12: Do not reuse names in nested scopes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-reuse)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

F() noexcept {} // Compliant by exception - private inheritance

// overridden by B class

class A

public:

private:

 public: void

private:

public:

 virtual ~A() = default; void F() noexcept {}

void H() noexcept {}

class B : public A

class

class C : private A

void Fn2() noexcept

void Fn1(A& object) noexcept

 object.F(); // Calls F() function from A object.G(); // Calls G() function from B

redefined in a derived class.

<span id="page-189-0"></span>**6.10.3 Virtual functions**

virtual void G() noexcept {}

{

};

{

};

{

};

{

}

{

}

 B b; Fn1(b);

**See also**

190 of 510

**Rule A10-3-1 (required, implementation, automated)**

declaration is redundant and a potential source of errors.

 virtual ~A() {} // Compliant virtual void F() noexcept = 0; // Compliant

virtual void K() noexcept // Compliant

virtual void M() noexcept // Compliant

virtual void Z() noexcept // Compliant

virtual void J() noexcept {}

Note that this applies to virtual destructors and virtual operators, too.

// function is redundant

virtual A& operator+=(A const& rhs) noexcept // Compliant

~B() override {} // Compliant

H() noexcept final // Non-compliant - function is virtual and final

// \$Id: A10-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

virtual void G() noexcept final = 0; // Non-compliant - virtual final pure

virtual void F() noexcept override // Non-compliant - function is specified

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// with virtual and override

**(1) virtual, (2) override, (3) final.**

**Rationale**

declaration.

**Example**

class A

public:

virtual void

{

 { }

 { }

 { }

 { }

{

 } };

public:

191 of 510

{

// ...

return \*this;

class B : public A

**Virtual function declaration shall contain exactly one of the three specifiers:**

Specifying more than one of these three specifiers along with virtual function

It is recommended to use the virtual specifier only for new virtual function declaration, the override specifier for overrider declaration, and the final specifier for final overrider

final // Non-compliant - function is specified with override and final

void J() noexcept // Non-compliant - virtual function but not marked as

 A& operator+=(A const& rhs) noexcept override // Compliant - to override // the operator correctly, // its signature needs to be // the same as in the base

• C++ Core Guidelines [\[11\]](#page-382-6): [C.128: Virtual functions should specify exactly one of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

**Each overriding virtual function shall be declared with the override or final**

Explicit use of the override or final specifier enables the compiler to catch mismatch of

Also, note that this rule applies to a pure virtual function which overrides another pure

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

types and names between base and derived classes virtual functions.

// \$Id: A10-3-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

Note that this rule applies to virtual destructor overriders, too.

virtual void M() noexcept // Compliant - violates A10-3-2

// class

**Rule A10-3-2 (required, implementation, automated)**

 { }

 { }

 { }

 { }

 { }

{

<span id="page-191-0"></span> } };

// ...

**See also**

**specifier.**

virtual function.

**Example**

192 of 510

class A

{

**Rationale**

return \*this;

void K() noexcept override

void Z() noexcept override // Compliant

// overrider

[virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

public:

};

{

public:

 { }

 { }

 { }

{

 } };

 { }

 { }

 { }

{

<span id="page-192-0"></span> } };

**See also**

193 of 510

public:

{

return \*this;

return \*this;

[function](http://www.codingstandard.com/rule/10-2-1-use-the-override-special-identifier-when-overriding-a-virtual-function/)

[virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

class C : public A

virtual ~A() {}

class B : public A

 virtual void F() noexcept = 0; virtual void G() noexcept {} virtual void Z() noexcept {}

 ~B() override {} // Compliant void F() noexcept // Non-compliant

virtual A& operator+=(A const& oth) = 0;

virtual void G() noexcept // Non-compliant

B& operator+=(A const& oth) override // Compliant

 ~C() {} // Non-compliant void F() noexcept override // Compliant

void G() noexcept override // Compliant

void Z() noexcept override // Compliant

C& operator+=(A const& oth) // Non-compliant

• HIC++ v4.0 [\[9\]](#page-382-4): [10.2.1 Use the override special identifier when overriding a virtual](http://www.codingstandard.com/rule/10-2-1-use-the-override-special-identifier-when-overriding-a-virtual-function/)

• C++ Core Guidelines [\[11\]](#page-382-6): [C.128: Virtual functions should specify exactly one of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

void Z() noexcept override // Compliant

**Rule A10-3-3 (required, implementation, automated) Virtual functions shall not be introduced in a final class.**

in the inherited class, which is inconsistent.

Declaring a class as final explicitly specifies that the class cannot be inherited. Declaring a virtual function inside a class specifies that the function can be overridden

<sup>1</sup> // \$Id: A10-3-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• HIC++ v4.0 [\[9\]](#page-382-4): [9.1.5 Do not introduce virtual functions in a final class.](http://www.codingstandard.com/rule/9-1-5-do-not-introduce-virtual-functions-in-a-final-class/)

If an overloaded operator is declared virtual in a base class A, then in its subclasses B and C identical arguments list needs to be provided for the overriders. This allows to call an assignment operator of class B that takes an argument of type C which may

Note that this rule applies to all assignment operators, as well to copy and move

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>11</sup> public:

<sup>13</sup> { <sup>14</sup> }

<sup>16</sup> { <sup>17</sup> }

<span id="page-193-0"></span><sup>20</sup> { <sup>21</sup> } <sup>22</sup> };

**See also**

**Rationale**

194 of 510

lead to undefined behavior.

assignment operators.

<sup>5</sup> virtual ~A() = default;

<sup>9</sup> class B final : public A

<sup>6</sup> virtual void F() noexcept = 0; <sup>7</sup> virtual void G() noexcept {}

<sup>12</sup> void F() noexcept final // Compliant

<sup>15</sup> void G() noexcept override // Non-compliant

<sup>18</sup> virtual void H() noexcept = 0; // Non-compliant <sup>19</sup> virtual void Z() noexcept // Non-compliant

**Rule A10-3-5 (required, implementation, automated) A user-defined assignment operator shall not be virtual.**

<sup>3</sup> {

<sup>8</sup> };

<sup>10</sup> {

// \$Id: A10-3-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

B& operator=(A const& oth) override // It needs to take an argument of type

 B& operator+=(A const& oth) override // It needs to take an argument of // type A& in order to override

C& operator=(A const& oth) override // It needs to take an argument of type

 C& operator+=(A const& oth) override // It needs to take an argument of // type A& in order to override

// D& operator=(D const& oth) override // Compile time error - this method

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// A& in order to override

 virtual A& operator=(A const& oth) = 0; // Non-compliant virtual A& operator+=(A const& rhs) = 0; // Non-compliant

// A& in order to override

**Example**

class A

public:

public:

{

}

{

}

{

 } };

{

}

{

}

{

 } };

//{

// public:

// {

195 of 510

// signature

public:

{

class B : public A

return \*this;

return \*this;

return \*this;

return \*this;

return \*this;

return \*this;

// class D : public A

class C : public A

B& operator-=(B const& oth) // Compliant

C& operator-=(C const& oth) // Compliant

// does not override because of different

{

};

{

<sup>53</sup> // D& operator+=(D const& oth) override // Compile time error - this method

 b = c; // Calls B::operator= and accepts an argument of type C b += c; // Calls B::operator+= and accepts an argument of type C c = b; // Calls C::operator= and accepts an argument of type B c += b; // Calls C::operator+= and accepts an argument of type B // b -= c; // Compilation error, because of types mismatch. Expected

<sup>70</sup> // c -= b; // Compilation error, because of types mismatch. Expected

**A virtual function shall only be overridden by a pure virtual function if it is**

Software design that provides common and standardized interfaces without committing

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M10-3-3 (required, implementation, automated)**

See: [A10-3-2](#page-191-0) for pure virtual function overriders declaration.

**Rule A10-4-1 (advisory, design, non-automated) Hierarchies should be based on interface classes.**

**itself declared as pure virtual.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-195-0"></span>**6.10.4 Abstract Classes**

to a particular implementation:

<sup>51</sup> // return \*this;

<sup>57</sup> // return \*this;

<sup>54</sup> // does not override because of different

<sup>52</sup> // }

<sup>56</sup> // {

<sup>58</sup> // } <sup>59</sup> //};

<sup>62</sup> B b; <sup>63</sup> C c;

<sup>61</sup> {

72

<span id="page-195-1"></span><sup>77</sup> }

<sup>55</sup> // signature

<sup>60</sup> void Fn() noexcept

<sup>69</sup> // behavior

<sup>71</sup> // behavior

<sup>73</sup> B b2; <sup>74</sup> C c2; <sup>75</sup> b -= b2; <sup>76</sup> c -= c2;

**See also**

**Rationale**

196 of 510

• none

• eliminates of potential redundancy.

• facilitates different objects iteration.

Well-defined interfaces are less prone to require further reworking and maintenance.

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 87: Hierarchies should be based on abstract

• C++ Core Guidelines [\[11\]](#page-382-6): I.25: [Prefer abstract classes as interfaces to class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#i25-prefer-abstract-classes-as-interfaces-to-class-hierarchies)

• C++ Core Guidelines [\[11\]](#page-382-6): C.122: [Use abstract classes as interfaces when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c122-use-abstract-classes-as-interfaces-when-complete-separation-of-interface-and-implementation-is-needed)

[complete separation of interface and implementation is needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c122-use-abstract-classes-as-interfaces-when-complete-separation-of-interface-and-implementation-is-needed)

**Rule M11-0-1 (required, implementation, automated) Member data in non-POD class types shall be private.**

**Rule A11-0-1 (advisory, implementation, automated)**

**A non-POD type should be defined as class.**

See: [POD-type](#page-504-0), [Standard-Layout-Class](#page-504-1), [Trivially-Copyable](#page-504-2)

its invariant, interface and could provide custom-defined constructors.

Types that are not POD types are supposed to be defined as class objects, as a class specifier forces the type to provide private access control for all its members by default. This is consistent with developer expectations, because it is expected that a class has

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• increases software reusability.

• hides implementation details.

<span id="page-196-0"></span>**6.11 Member access control**

• can be easily extended.

See: [Interface-Class](#page-505-3)

classes.

<span id="page-196-1"></span>**6.11.0 General**

**Rationale**

**Example**

197 of 510

See MISRA C++ 2008 [\[7\]](#page-382-2)

[hierarchies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#i25-prefer-abstract-classes-as-interfaces-to-class-hierarchies)

**See also**

// \$Id: A11-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

std::int32\_t x; // Data member is private by default

 static constexpr std::int32\_t maxValue = std::numeric\_limits<std::int32\_t>::max();

 A& operator=(A const&) = default; A& operator=(A&&) = default;

explicit A(std::int32\_t number) : x(number) {}

std::int32\_t GetX() const noexcept { return x; }

 static constexpr std::int32\_t maxValue = std::numeric\_limits<std::int32\_t>::max();

 B& operator=(B const&) = default; B& operator=(B&&) = default;

explicit B(std::int32\_t number) : x(number) {}

std::int32\_t GetX() const noexcept { return x; }

struct C // Compliant - POD type defined as struct

void SetX(std::int32\_t number) noexcept { x = number; }

std::int32\_t x; // Need to provide private access specifier for x member

class D // Compliant - POD type defined as class, but not compliant with

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void SetX(std::int32\_t number) noexcept { x = number; }

struct B // Non-compliant - non-POD type defined as struct

class A // Compliant - A provides user-defined constructors, invariant and

 #include <cstdint> #include <limits>

{

public:

};

{

};

{

};

{

<span id="page-197-0"></span>};

public:

198 of 510

private:

 std::int32\_t x; std::int32\_t y;

// M11-0-1

 std::int32\_t x; std::int32\_t y;

public:

// interface

A() : x(maxValue) {}

B() : x(maxValue) {}

 B(B const&) = default; B(B&&) = default;

 A(A const&) = default; A(A&&) = default;

• C++ Core Guidelines [\[11\]](#page-382-6): [C.2: Use class if the class has an invariant; use struct](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#c2-use-class-if-the-class-has-an-invariant-use-struct-if-the-data-members-can-vary-independently)

• stackoverflow.com [\[17\]](#page-382-13): [When should you use a class vs a struct in C++?](http://stackoverflow.com/questions/54585/when-should-you-use-a-class-vs-a-struct-in-c)

**A type defined as struct shall: (1) provide only public data members, (2) not provide any special member functions or methods, (3) not be a base of another struct or class, (4) not inherit from another struct or class.**

This is consistent with developer expectations that a class provides its invariant, interface and encapsulation guarantee, while a struct is only an aggregate without any

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A11-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

[if the data members can vary independently.](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#c2-use-class-if-the-class-has-an-invariant-use-struct-if-the-data-members-can-vary-independently)

**Rule A11-0-2 (required, implementation, automated)**

**See also**

**Rationale**

class-like features.

See: [POD-type](#page-504-0).

<sup>2</sup> #include <cstdint> <sup>3</sup> struct A // Compliant

<sup>5</sup> std::int32\_t x;

<sup>10</sup> std::uint8\_t x;

<sup>15</sup> float x = 0.0f; <sup>16</sup> std::int32\_t y = 0; <sup>17</sup> std::uint8\_t z = 0U;

<sup>22</sup> std::int32\_t x;

<sup>25</sup> std::int32\_t y;

<sup>8</sup> struct B // Compliant

<sup>13</sup> struct C // Compliant

<sup>19</sup> struct D // Non-compliant

<sup>6</sup> double y;

**Example**

<sup>4</sup> {

<sup>7</sup> };

<sup>9</sup> {

<sup>12</sup> };

<sup>14</sup> {

<sup>18</sup> };

<sup>20</sup> {

23

26

<sup>21</sup> public:

<sup>24</sup> protected:

<sup>27</sup> private:

199 of 510

<sup>11</sup> A a;

An example of a struct type is POD type.

<sup>28</sup> std::int32\_t z;

<sup>33</sup> std::int32\_t x;

<sup>30</sup> struct E // Non-compliant

<sup>34</sup> void Fn() noexcept {}

<sup>37</sup> void F1() noexcept(false) {}

<sup>39</sup> struct F : public D // Non-compliant

• stackoverflow.com [\[17\]](#page-382-13): [When should you use a class vs a struct in C++?](http://stackoverflow.com/questions/54585/when-should-you-use-a-class-vs-a-struct-in-c)

Friend declarations reduce encapsulation and result in code that is more difficult to

It is allowed to declare comparison operators as friend functions, see [A13-5-5.](#page-242-0)

<sup>6</sup> friend A const operator+(A const& lhs, A const& rhs); // Non-compliant

<sup>12</sup> friend bool operator ==(B const& lhs, B const& rhs) // Compliant by

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A11-3-1.cpp 325916 2018-07-13 12:26:22Z christof.meerwald \$

**Rule A11-3-1 (required, implementation, automated)**

**Friend declarations shall not be used.**

<sup>29</sup> };

<sup>31</sup> {

35

<sup>38</sup> };

<sup>40</sup> { <sup>41</sup> };

<sup>32</sup> public:

<sup>36</sup> private:

**See also**

**Rationale**

maintain.

**Exception**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>10</sup> public:

200 of 510

<sup>13</sup> {

exception

<sup>5</sup> A& operator+=(A const& oth);

<sup>11</sup> B& operator+=(B const& oth);

<sup>3</sup> {

<sup>7</sup> }; <sup>8</sup> class B

<sup>9</sup> {

<span id="page-199-0"></span>**6.11.3 Friends**

<sup>14</sup> // Implementation

<sup>20</sup> // Implementation

<span id="page-200-1"></span>**6.12.0 General**

**Rationale**

201 of 510

• the copy constructor,

• the move constructor,

• and the destructor,

• the copy assignment operator,

• the move assignment operator,

**See also**

<sup>18</sup> B const operator+(B const& lhs, B const& rhs) // Compliant

a member of the class for logical or efficiency reasons.

• HIC++ v4.0 [\[9\]](#page-382-4): [11.2.1 Do not use friend declarations.](http://www.codingstandard.com/rule/11-2-1-do-not-use-friend-declarations/)

**Rule A12-0-1 (required, implementation, automated)**

The semantics of five of the special member functions,

the copy and move operations to properly handle this resource.

**If a class declares a copy or move operation, or a destructor, either via "=default", "=delete", or via a user-provided declaration, then all others of**

are closely related to each other. If, for example, there is need to provide a non-default destructor to release a resource, special handling usually also needs to be added in

Language rules exist to generate the special member functions under certain conditions. For historical reasons, these language rules are not entirely consistent. For example, the presence of a destructor does not prevent the compiler from generating copy operations. However, it prevents the move operations from being generated. Thus

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**these five special member functions shall be declared as well.**

<span id="page-200-0"></span>**6.12 Special member functions**

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 70 A class will have friends only when a function or object requires access to the private elements of the class, but is unable to be

<sup>15</sup> } <sup>16</sup> }; 17

<sup>19</sup> {

<sup>21</sup> }

it is required, in order to maintain consistency and document the programmer's intent,

This rule is also known as "the rule of zero", or "the rule of five" respectively. It is highly

Note that the default constructor (which is also a special member function) is not part of this rule. The presence of any user-declared constructor inhibits the generation of the default constructor. Therefore, if a user-declared constructor is present, it may be necessary (depending on requirements) to also declare the default constructor. However, the presence of a user-declared default constructor does not inhibit the generation of the other five special member functions. This rule therefore allows to follow the rule of zero when the class only has a user-declared default constructor (and possibly one or more constructors which are not special member functions).

recommended to design classes in a way that the rule of zero can be followed.

that either none or all of the five functions are declared.

// \$Id: A12-0-1.cpp 309769 2018-03-01 17:40:29Z jan.babst \$

// New requirement: Destructor needs to be added.

// still compiles, but may perform worse.

// Class is copyable and moveable via the compiler generated funtions.

// Now the class is no longer moveable, but still copyable. The program

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// Non-compliant - Unclear if this was the developers intent.

**Example**

namespace v1

class A

private:

namespace v2

class A

}

{

};

 public: ~A() {

private:

namespace v3

202 of 510

// ...

// Member data ...

} // namespace v2

{

{

};

{

{

#include <string>

// Compliant - rule of zero.

// Member data ...

} // namespace v1

// Move operations are brought back by defaulting them.

// same as v1::A.

A() = default;

 A(A const&) = default; A(A&&) = default;

 A& operator=(A const&) = default; A& operator=(A&&) = default;

// A class with regular (value) semantics.

: d\_(d), s\_(std::move(s))

class A

public:

 ~A() {

private:

class Simple

public:

 { }

 }; 

{

// Member data ...

// Compliant - rule of zero.

} // namespace v3

// assignment.

// A base class.

// Compliant - rule of five.

 private: double d\_; std::string s\_;

class Base

public:

203 of 510

}

{

};

// ...

{

// Copy operations are defaulted since they are no longer generated

// Default constructor is defaulted since it is no longer generated

// User defined constructor, also acts as default constructor.

// Compiler generated copy c'tor, move c'tor, d'tor, copy assignment, move

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

explicit Simple(double d = 0.0, std::string s = "Hello")

 Base(Base const&) = delete; // see also A12-8-6 Base(Base&&) = delete; // see also A12-8-6

// (complies to A12-0-1 but will also be a compiler error if they are needed).

 // (not required by A12-0-1 but will be a compiler error if it is needed). // Compliant - rule of five. Programmer's intent is clear, class behaves the

<sup>87</sup> virtual ~Base() = default; // see also A12-4-1 <sup>88</sup> Base& operator=(Base const&) = delete; // see also A12-8-6 <sup>89</sup> Base& operator=(Base&&) = delete; // see also A12-8-6

<sup>94</sup> Base() = default; // in order to allow construction of derived objects

• C++ Core Guidelines [\[11\]](#page-382-6): C.21: [If you define or =delete any default operation,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#c21-if-you-define-or-delete-any-default-operation-define-or-delete-them-all)

• C++ Core Guidelines [\[11\]](#page-382-6): C.81: [Use =delete when you want to disable default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

<sup>91</sup> // Declarations of pure virtual functions ...

90

92

<sup>95</sup> }; 96

<sup>100</sup> {

108

<span id="page-203-0"></span><sup>111</sup> };

<sup>93</sup> protected:

<sup>99</sup> class MoveOnly

<sup>102</sup> MoveOnly();

<sup>105</sup> ~MoveOnly();

<sup>101</sup> public:

<sup>109</sup> private: <sup>110</sup> // ...

**See also**

**Rationale**

**Example**

204 of 510

accessors or mutators.

<sup>97</sup> // A move-only class.

<sup>98</sup> // Compliant - rule of five.

<sup>103</sup> MoveOnly(MoveOnly const&) = delete; <sup>104</sup> MoveOnly(MoveOnly&&) noexcept;

[define or =delete them all.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#c21-if-you-define-or-delete-any-default-operation-define-or-delete-them-all)

<sup>106</sup> MoveOnly& operator=(MoveOnly const&) = delete; <sup>107</sup> MoveOnly& operator=(MoveOnly&&) noexcept;

[behavior \(without wanting an alternative\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

**memory shall not be performed on objects.**

**Rule A12-0-2 (required, implementation, partially automated)**

<sup>1</sup> // \$Id: A12-0-2.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

**Bitwise operations and operations that assume data representation in**

Object representations may consist of more than only the declared fields (unless the objects are standard-layout or trivially copyable). Performing bitwise operations on objects may access bits that are not part of the value representation, which may lead to undefined behavior. Operations on objects (e.g. initialization, copying, comparing, setting, accessing) shall be done by dedicated constructors, overloaded operators,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A(uint8\_t c, uint32\_t i, int8\_t d, int32\_t h) : c(c), i(i), d(d), h(h) {}

std::memset(((uint8\_t\*)&noninit)+sizeof(uint8\_t)+3, 5, 1); //non-compliant

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 156: All the members of a structure (or class)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

shall be named and shall only be accessed via their names.

bool operator==(const A& rhs) const noexcept

std::memset(&noninit, 3, 1); //non-compliant

if (0 == std::memcmp(&noninit, &init, sizeof(init)))

{ //non-compliant, includes padding bytes

A init(3, 5, 7, 9); //compliant

if (noninit == init) //compliant

return c==rhs.c && i==rhs.i && d==rhs.d && h==rhs.h;

//

class A

public:

{

}

private:

 uint8\_t c; uint32\_t i; int8\_t d; int32\_t h;

int main(void)

A noninit;

//setting field c

//setting field i

{

}

{

}

}

return 0;

**See also**

205 of 510

{

 #include <cstdint> #include <cstring>

A() = default;

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 210: Algorithms shall not make assumptions concerning how data is represented in memory (e.g. big endian vs. little endian, base class subobject ordering in derived classes, nonstatic data member ordering

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 210.1: Algorithms shall not make assumptions concerning the order of allocation of nonstatic data members separated by an

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 211: Algorithms shall not assume that shorts,

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): EXP42-C: [Do not compare padding data](https://wiki.sei.cmu.edu/confluence/display/c/EXP42-C.+Do+not+compare+padding+data)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): EXP62-C: [Do not access the bits of an](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP62-CPP.+Do+not+access+the+bits+of+an+object+representation+that+are+not+part+of+the+object%27s+value+representation) [object representation that are not part of the object's value representation](https://wiki.sei.cmu.edu/confluence/display/cplusplus/EXP62-CPP.+Do+not+access+the+bits+of+an+object+representation+that+are+not+part+of+the+object%27s+value+representation)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): OOP57-CPP: [Prefer special member](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP57-CPP.+Prefer+special+member+functions+and+overloaded+operators+to+C+Standard+Library+functions)

[functions and overloaded operators to C Standard Library functions](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP57-CPP.+Prefer+special+member+functions+and+overloaded+operators+to+C+Standard+Library+functions)

**Constructors shall explicitly initialize all virtual base classes, all direct**

data members reduces the risk of an invalid state after successful construction.

A constructor of a class is supposed to completely initialize its object. Explicit initialization of all virtual base classes, direct non-virtual base classes and non-static

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A12-1-1 (required, implementation, automated)**

**non-virtual base classes and all non-static data members.**

<sup>1</sup> // \$Id: A12-1-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>10</sup> class A : public virtual VirtualBase, public Base

<sup>13</sup> A() : VirtualBase{}, Base{}, i{0}, j{0} // Compliant

ints, longs, floats, doubles or long doubles begin at particular addresses.

across access specifiers, etc.)

access specifier.

<span id="page-205-0"></span>**6.12.1 Constructors**

**Rationale**

**Example**

<sup>3</sup> class Base

<sup>4</sup> {

<sup>6</sup> };

<sup>8</sup> { <sup>9</sup> };

<sup>11</sup> {

<sup>12</sup> public:

206 of 510

<sup>14</sup> { <sup>15</sup> }

<sup>2</sup> #include <cstdint>

<sup>7</sup> class VirtualBase

<sup>5</sup> // Implementation

<sup>17</sup> : Base{}, j{0} // Non-compliant - VirtualBase base class and member

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 12-1-2 All constructors of a class should explicitly call a constructor for all of its immediate base classes and all virtual base classes.

• HIC++ v4.0 [\[9\]](#page-382-4)[:12.4.2 Ensure that a constructor initializes explicitly all base](http://www.codingstandard.com/rule/12-4-2-ensure-that-a-constructor-initializes-explicitly-all-base-classes-and-non-static-data-members/)

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 71: Calls to an externally visible operation of an object, other than its constructors, shall not be allowed until the object has been

**An object's dynamic type shall not be used from the body of its constructor**

Note: This rule prohibits both direct and indirect usage of object's dynamic type from

• C++ Core Guidelines [\[11\]](#page-382-6): C.50: [Use a factory function if you need "virtual](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c50-use-a-factory-function-if-you-need-virtual-behavior-during-initialization)

**Both NSDMI and a non-static member initializer in a constructor shall not be**

Since 2011 C++ Language Standard it is allowed to initialize a non-static member along with the declaration of the member in the class body using NSDMI ("non-static data member initializer"). To avoid possible confusion which values are actually used,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>16</sup> A(A const& oth)

<sup>23</sup> std::int32\_t i; <sup>24</sup> std::int32\_t j;

<sup>27</sup> std::int32\_t A::k{0};

<sup>25</sup> static std::int32\_t k;

fully initialized.

See MISRA C++ 2008 [\[7\]](#page-382-2)

its constructor or destructor.

**used in the same type.**

[behavior" during initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c50-use-a-factory-function-if-you-need-virtual-behavior-during-initialization)

**or destructor.**

**See also**

**Rationale**

207 of 510

<sup>19</sup> { <sup>20</sup> }

<sup>22</sup> private:

**See also**

21

<span id="page-206-0"></span><sup>26</sup> };

<sup>18</sup> // i not initialized

[classes and non-static data members.](http://www.codingstandard.com/rule/12-4-2-ensure-that-a-constructor-initializes-explicitly-all-base-classes-and-non-static-data-members/)

**Rule M12-1-1 (required, implementation, automated)**

**Rule A12-1-2 (required, implementation, automated)**

if any member is initialized by NSDMI or with a constructor, then all others should be

The move and copy constructors are exempt from this rule, because these constructors

initialized the same way.

copy the existing values from other objects.

// \$Id: A12-1-2.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

 A() : i1{0}, i2{0} // Compliant - i1 and i2 are initialized by the // constructor only. Not compliant with A12-1-3

0}; // Compliant - both i1 and i2 are initialized by NSDMI only

C() : i2{0} // Non-compliant - i1 is initialized by NSDMI, i2 is in

C(C const& oth) : i1{oth.i1}, i2{oth.i2} // Compliant by exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

i2{std::move(oth.i2)} // Compliant by exception

// member in member initializer list

**Exception**

**Example**

class A

 { }

public:

private:

public:

private:

public:

 { }

 { }

 { }

C(C&& oth)

208 of 510

// Implementation

: i1{std::move(oth.i1)},

{

 }; class B

{

 }; class C

{

 #include <cstdint> #include <utility>

// Implementation

 std::int32\_t i1; std::int32\_t i2;

// Implementation

 std::int32\_t i1{0}; std::int32\_t i2{

• HIC++ v4.0 [\[9\]](#page-382-4)[:12.4.3 Do not specify both an NSDMI and a member initializer in](http://www.codingstandard.com/rule/12-4-3-do-not-specify-both-an-nsdmi-and-a-member-initializer-in-a-constructor-for-the-same-non-static-member/)

**If all user-defined constructors of a class initialize data members with constant values that are the same across all constructors, then data**

// \$Id: A12-1-3.cpp 291949 2017-10-19 21:26:22Z michal.szczepankiewicz \$

Using NSDMI lets the compiler to generate the function that can be more efficient than a user-defined constructor that initializes data member variables with pre-defined

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[a constructor for the same non static member](http://www.codingstandard.com/rule/12-4-3-do-not-specify-both-an-nsdmi-and-a-member-initializer-in-a-constructor-for-the-same-non-static-member/)

**Rule A12-1-3 (required, implementation, automated)**

**members shall be initialized using NSDMI instead.**

A() : x(0), y(0.0F), str() // Non-compliant

 std::int32\_t x = 0; // Compliant float y = 0.0F; // Compliant std::string str = ""; // Compliant

<span id="page-208-0"></span>};

private:

**See also**

**Rationale**

**Example**

class A

 { } // ...

public:

private:

 public: // ...

private:

209 of 510

float y;

std::int32\_t x;

std::string str;

{

 }; class B

{

};

constant values.

 #include <cstdint> #include <string>

 std::int32\_t i1{0}; std::int32\_t i2;

class C

 { }

 { } // ...

private:

**See also**

**Rationale**

**Example**

class A

public:

210 of 510

{

#include <cstdint>

 A(A const&) = default; A(A&&) = default;

A& operator=(A const&) = default;

A& operator=(A&&) = default;

std::int32\_t x =

<span id="page-209-0"></span>};

public:

C() : C(0, 0.0F, decltype(str)()) // Compliant

// class with user input

// class with user input

**type shall be declared explicit.**

fundamental type to the class type.

See: [Fundamental-Types](#page-506-0).

C(std::int32\_t i, float f, std::string s) : x(i), y(f), str(s) // Compliant

0; // Non-compliant - there's a constructor that initializes C

float y = 0.0F; // Non-compliant - there's a constructor that initializes C

• C++ Core Guidelines [\[11\]](#page-382-6): [C.45: Don't define a default constructor that only](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

std::string str = ""; // Non-compliant - there's a constructor that

[initializes data members; use in-class member initializers instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

**All constructors that are callable with a single argument of fundamental**

The explicit keyword prevents the constructor from being used to implicitly convert a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A12-1-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

explicit A(std::int32\_t number) : x(number) {} // Compliant

// initializes C class with user input

**Rule A12-1-4 (required, implementation, automated)**

{

private:

public:

private:

std::int32\_t x;

void F1(A a) noexcept

void F2(B b) noexcept

// to type of class A

**delegating constructor.**

void F3() noexcept

F1(A(10));

F2(B(20));

**See also**

**Rationale**

**Example**

211 of 510

#include <cstdint>

 }; class B

{

};

 { }

 { }

{

}

std::int32\_t x;

 B(B const&) = default; B(B&&) = default;

 B& operator=(B const&) = default; B& operator=(B&&) = default;

// possible to implicitly convert integer

B(std::int32\_t number) : x(number) {} // Non-compliant

// f1(10); // Compilation error - because of explicit constructor it is not

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 12-1-3 (Required) All constructors that are callable

with a single argument of fundamental type shall be declared explicit.

**Common class initialization for non-constant members shall be done by a**

Common initialization of non-constant members in a delegating constructor prevents

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-210-0"></span>F2(20); // No compilation error - implicit conversion occurs

**Rule A12-1-5 (required, implementation, partially automated)**

from code repetition, accidental differences and maintenance problems.

// \$Id: A12-1-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 }; 

{

<span id="page-211-0"></span>};

class B

public:

private:

**See also**

**Rationale**

**Example**

class A

public:

212 of 510

#include <cstdint>

{

{

class A

public:

private:

// Compliant

 std::int32\_t x; std::int32\_t y;

// Non-compliant

 std::int32\_t x; std::int32\_t y;

A(std::int32\_t x, std::int32\_t y) : x(x + 8), y(y) {}

B(std::int32\_t x, std::int32\_t y) : x(x + 8), y(y) {}

[common actions for all constructors of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c51-use-delegating-constructors-to-represent-common-actions-for-all-constructors-of-a-class)

**Rule A12-1-6 (required, implementation, automated)**

may lead to using wrong base class constructor accidentally.

A(std::int32\_t x, std::int32\_t y) : x(x + 8), y(y) {}

• HIC++ v4.0 [\[9\]](#page-382-4): 12.4.5: [Use delegating constructors to reduce code duplication.](http://www.codingstandard.com/rule/12-4-5-use-delegating-constructors-to-reduce-code-duplication/)

• C++ Core Guidelines [\[11\]](#page-382-6): C.51: [Use delegating constructors to represent](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c51-use-delegating-constructors-to-represent-common-actions-for-all-constructors-of-a-class)

**Derived classes that do not need further explicit initialization and require all**

Reimplementing constructors that do not need further initialization is error-prone and

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**the constructors from the base class shall use inheriting constructors.**

// \$Id: A12-1-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

explicit B(std::int32\_t x) : x(x + 8), y(0) {}

explicit A(std::int32\_t x) : A(x, 0) {}

<sup>9</sup> explicit A(std::int32\_t x) : A(x, 0) {}

<sup>20</sup> B(std::int32\_t x, std::int32\_t y) : A(x, y) {}

**Rule A12-4-1 (required, implementation, automated)**

class, the destructor in the base class is supposed to be protected.

<sup>1</sup> // \$Id: A12-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Destructor of a base class shall be public virtual, public override or**

If an object is supposed to be destroyed through a pointer or reference to its base class, the destructor in the base class needs to be virtual. Otherwise, destructors for

Note that if it is prohibited to destroy an object through a pointer or reference to its base

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): C.52: [Use inheriting constructors to import](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c52-use-inheriting-constructors-to-import-constructors-into-a-derived-class-that-does-not-need-further-explicit-initialization) [constructors into a derived class that does not need further explicit initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c52-use-inheriting-constructors-to-import-constructors-into-a-derived-class-that-does-not-need-further-explicit-initialization)

<sup>21</sup> explicit B(std::int32\_t x) : A(x) {}

10

<sup>14</sup> }; 15

<sup>18</sup> {

<sup>22</sup> }; 23

<sup>26</sup> {

<sup>29</sup> };

<sup>11</sup> private:

<sup>19</sup> public:

<sup>24</sup> // Compliant

<sup>27</sup> public:

<sup>25</sup> class C : public A

<span id="page-212-0"></span>**6.12.4 Destructors**

**protected non-virtual.**

derived types will not be invoked.

<sup>5</sup> ~A() // Non-compliant

<sup>28</sup> using A::A;

**See also**

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

213 of 510

<sup>3</sup> {

<sup>12</sup> std::int32\_t x; <sup>13</sup> std::int32\_t y;

<sup>16</sup> // Non-compliant <sup>17</sup> class B : public A

 { } };

 { }; class C

{

 { }; class E

{

};

 { };

{

}

{

<span id="page-213-0"></span>}

public:

 { } };

class B : public A

class D : public C

~E(); // Compliant

void F1(A\* obj1, C\* obj2)

define a virtual destructor.

[type used as a base class.](http://www.codingstandard.com/section/12-2-destructors/)

[object without a virtual destructor.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP52-CPP.+Do+not+delete+a+polymorphic+object+without+a+virtual+destructor)

[and virtual, or protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

 delete obj1; // Only destructor of class A will be invoked delete obj2; // Both destructors of D and C will be invoked

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 78 All base classes with a virtual function shall

• HIC++ v4.0 [\[9\]](#page-382-4): [12.2.1 Declare virtual, private or protected the destructor of a](http://www.codingstandard.com/section/12-2-destructors/)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): OOP52-CPP: [Do not delete a polymorphic](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP52-CPP.+Do+not+delete+a+polymorphic+object+without+a+virtual+destructor)

• C++ Core Guidelines [\[11\]](#page-382-6): [C.35: A base class destructor should be either public](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

class F : public E

protected:

// ...

void F2()

**See also**

214 of 510

 A\* a = new B; C\* c = new D; F1(a, c);

virtual ~C() // Compliant

• C++ Core Guidelines [\[11\]](#page-382-6): [Discussion: Make base class destructors public and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namesd-dtoradiscussion-make-base-class-destructors-public-and-virtual-or-protected-and-nonvirtual)

**If a public destructor of a class is non-virtual, then the class should be**

If a public destructor of a class is non-virtual (i.e. no virtual, override or final keyword), then the class is not supposed to be used as a base class in inheritance hierarchy.

Note that a destructor needs to be virtual in a base class in order to correctly destroy

[virtual, or protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namesd-dtoradiscussion-make-base-class-destructors-public-and-virtual-or-protected-and-nonvirtual)

**declared final.**

**Rationale**

**Example**

public:

A() = default;

{

};

{

};

{

public:

215 of 510

C() = default;

 C(C const&) = default; C(C&&) = default;

public:

B() = default;

 B(B const&) = default; B(B&&) = default;

// not declared final

 A& operator=(A const&) = default; A& operator=(A&&) = default;

 B& operator=(B const&) = default; B& operator=(B&&) = default;

// can be used as a base class

 C& operator=(C const&) = default; C& operator=(C&&) = default;

 A(A const&) = default; A(A&&) = default;

**Rule A12-4-2 (advisory, implementation, automated)**

an instance of a derived class through a pointer to the base class.

// its destructor is not virtual, but it is

~A() = default; // Public non-virtual destructor

// because its destructor is not virtual

~B() = default; // Public non-virtual destructor

// \$Id: A12-4-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

class A // Non-compliant - class A should not be used as a base class because

class B final // Compliant - class B can not be used as a base class, because

class C // Compliant - class C is not final, and its destructor is virtual. It

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// it is declared final, and it should not be derived

<sup>35</sup> virtual ~C() = default; // Public virtual destructor

<sup>40</sup> // class BA : public B // Compilation error - can not derive from final base

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): OOP52-CPP: [Do not delete a polymorphic](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP52-CPP.+Do+not+delete+a+polymorphic+object+without+a+virtual+destructor)

**All class data members that are initialized by the constructor shall be**

Using the constructor's member initializers is more efficient than assigning a copy of passed values to data members in the constructor's body. Also, it supports the

Note that if a data member is already initialized using member initializer, then changing

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>36</sup> };

<sup>38</sup> { <sup>39</sup> };

<sup>42</sup> //{ <sup>43</sup> //};

<sup>45</sup> { <sup>46</sup> };

<sup>48</sup> {

53

<sup>56</sup> }

<sup>41</sup> // class B

<sup>37</sup> class AA : public A

<sup>44</sup> class CA : public C

<sup>47</sup> void Fn() noexcept

<sup>51</sup> A& ref1 = obj1; <sup>52</sup> C& ref2 = obj2;

<span id="page-215-0"></span>**6.12.6 Initialization**

<sup>54</sup> ref1.~A(); // Calls A::~A() only

<sup>55</sup> ref2.~C(); // Calls both CA::~CA() and C::~C()

[object without a virtual destructor.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/OOP52-CPP.+Do+not+delete+a+polymorphic+object+without+a+virtual+destructor)

**initialized using member initializers.**

**Rule A12-6-1 (required, implementation, automated)**

programmer to prevent "data usage before initialization" errors.

<sup>1</sup> // \$Id: A12-6-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

its value in the constructor's body does not violate this rule.

<sup>49</sup> AA obj1; <sup>50</sup> CA obj2;

**See also**

**Rationale**

**Example**

<sup>4</sup> class A

216 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string>

A(std::int32\_t n, std::string s) : number{n}, str{s} // Compliant

B(std::int32\_t n, std::string s) // Non-compliant - no member initializers

C(std::int32\_t n, std::string s) : number{n}, str{s} // Compliant

str.begin() + 1); // This does not violate the rule

• C++ Core Guidelines [\[11\]](#page-382-6): [C.49: Prefer initialization to assignment in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

n += 1; // This does not violate the rule

{

 }; class B

{

public:

private:

public:

{

}

private:

public:

{

}

private:

**See also**

217 of 510

};

 }; class C

{

// Implementation

 number = n; str = s;

// Implementation

 std::int32\_t number; std::string str;

str.erase(str.begin(),

// Implementation

 std::int32\_t number; std::string str;

[constructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

<span id="page-216-0"></span>**6.12.7 Construction and destructions**

 std::int32\_t number; std::string str;

 { }

**Rule A12-7-1 (required, implementation, automated)**

**"=default" or be left undefined.**

<sup>7</sup> A() : x(0), y(0) {} // Compliant

<sup>21</sup> : x(std::move(oth.x)),

<sup>22</sup> y(std::move(

**Rationale**

**Example**

<sup>4</sup> class A

<sup>6</sup> public:

<sup>5</sup> {

<sup>18</sup> { <sup>19</sup> }

<sup>25</sup> { <sup>26</sup> }

<sup>28</sup> { <sup>29</sup> }

218 of 510

30

<sup>20</sup> A(A&& oth)

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <utility>

Compliant

 // anyway, such // a constructor // cannot be // defaulted. A(const A& oth) : x(oth.x),

**If the behavior of a user-defined special member function is identical to implicitly defined special member function, then it shall be defined**

If a user-defined version of a special member function is the same as would be provided by the compiler, it will be less error prone and more maintainable to replace it with

See: [Implicitly-Defined-Default-Constructor](#page-506-1), [Implicitly-Defined-](#page-506-2)[Copy-Constructor](#page-506-2), [Implicitly-Defined-Move-Constructor](#page-506-3), [Implicitly-Defined-Copy-Assignment-Operator](#page-506-4), [Implicitly-Defined-](#page-506-5)

"=default" definition or leave it undefined to let the compiler define it implicitly.

Note that this rule applies to all special member functions of a class.

<sup>1</sup> // \$Id: A12-7-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

[Move-Assignment-Operator](#page-506-5), [Implicitly-Defined-Destructor](#page-507-2)

<sup>8</sup> A(std::int32\_t first, std::int32\_t second) : x(first), y(second) {} //

<sup>16</sup> y(oth.y) // Non-compliant - equivalent to the implicitly

<sup>23</sup> oth.y)) // Non-compliant - equivalent to the implicitly

<sup>27</sup> ~A() // Non-compliant - equivalent to the implicitly defined destructor

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>17</sup> // defined copy constructor

<sup>24</sup> // defined move constructor

<sup>9</sup> // -

private:

public:

B(B&&) =

private:

public:

public:

 private: C\* ptr;

**See also**

219 of 510

 }; class B

{

 }; class C

{

 }; class D

{

};

 { };

 std::int32\_t x; std::int32\_t y;

Compliant B(const B&) =

 std::int32\_t x; std::int32\_t y;

 C() = default; // Compliant C(const C&) = default; // Compliant C(C&&) = default; // Compliant

D(C\* p) : ptr(p) {} // Compliant

// the same object

 B() {} // Non-compliant - x and y are not initialized // should be replaced with: B() : x{0}, y{0} {}

B(std::int32\_t first, std::int32\_t second) : x(first), y(second) {} //

default; // Compliant - equivalent to the copy constructor of class A

 default; // Compliant - equivalent to the move constructor of class A ~B() = default; // Compliant - equivalent to the destructor of class A

 D() : ptr(nullptr) {} // Compliant - this is not equivalent to what the // implicitly defined default constructor would do

// constructor is needed to perform deep copy on ptr variable

// needed to delete allocated memory

// class E uses only implicit definitions

D(const D&) = default; // Shallow copy will be performed, user-defined copy

D(D&&) = default; // ptr variable will be moved, so ptr will still point to

~D() = default; // ptr will not be deleted, the user-defined destructor is

class E // Compliant - special member functions definitions are not needed as

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[9\]](#page-382-4): [12.5.2 Define special members =default if the behavior is](http://www.codingstandard.com/rule/12-5-2-define-special-members-default-if-the-behavior-is-equivalent/)

• C++ Core Guidelines [\[11\]](#page-382-6): [C.80: Use =default if you have to be explicit about](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

**Move and copy constructors shall move and respectively copy base classes**

It is expected behavior that the move/copy constructors are only used to move/copy

Move and copy constructors of an object are frequently called by STL algorithms and containers, so they are not supposed to provide any performance overhead or side

Note: Class members that are not essential for a class invariant may not need to be

the object of the class type and possibly set moved-from object to a valid state.

<sup>1</sup> // \$Id: A12-8-1.cpp 303582 2018-01-11 13:42:56Z michal.szczepankiewicz \$

<sup>21</sup> oth.ptr = nullptr; // Compliant - this is not a side-effect, in this <sup>22</sup> // case it is essential to leave moved-from object <sup>23</sup> // in a valid state, otherwise double deletion will

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[equivalent.](http://www.codingstandard.com/rule/12-5-2-define-special-members-default-if-the-behavior-is-equivalent/)

**Rationale**

**Example**

<sup>4</sup> class A

<sup>9</sup> { <sup>10</sup> }

<sup>6</sup> public:

<sup>12</sup> private:

<sup>17</sup> public:

220 of 510

<sup>20</sup> {

<sup>5</sup> {

11

<sup>14</sup> }; <sup>15</sup> class B

<sup>16</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <utility>

<sup>7</sup> // Implementation

<sup>13</sup> std::int32\_t x;

<sup>18</sup> // Implementation

[using the default semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

<span id="page-219-0"></span>**6.12.8 Copying and moving class objects**

**Rule A12-8-1 (required, implementation, automated)**

effects that could affect moving or copying the object.

copied (e.g. caches, debug information).

<sup>8</sup> A(A const& oth) : x(oth.x) // Compliant

<sup>19</sup> B(B&& oth) : ptr(std::move(oth.ptr)) // Compliant

**and data members of a class, without any side effects.**

// occur.

~B() { delete ptr; }

std::int32\_t\* ptr;

// Implementation

std::int32\_t x;

C(C const& oth) : x(oth.x)

about number of modifications

std::uint32\_t GetA() const noexcept

std::uint64\_t noOfModifications;

[moves/copies base and member objects.](http://www.codingstandard.com/rule/12-5-3-ensure-that-a-user-defined-movecopy-constructor-only-movescopies-base-and-member-objects/)

void SetA(std::uint32\_t aa)

++noOfModifications;

x = x % 2; // Non-compliant - unrelated side-effect

explicit D(std::uint32\_t a) : a(a), noOfModifications(0) {}

D(const D& d) : D(d.a) {} //compliant, not copying the debug information

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 12-8-1 A copy constructor shall only initialize its base

• HIC++ v4.0 [\[9\]](#page-382-4): [12.5.3 Ensure that a user defined move/copy constructor only](http://www.codingstandard.com/rule/12-5-3-ensure-that-a-user-defined-movecopy-constructor-only-movescopies-base-and-member-objects/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

classes and the nonstatic members of the class of which it is a member.

}

private:

public:

// ...

{

}

private:

class D

public:

{

}

{

}

private:

**See also**

221 of 510

<span id="page-220-0"></span>};

a = aa;

return a;

std::uint32\_t a;

 }; 

{

 }; class C

{

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 77: A copy constructor shall copy all data members and bases that affect the class invariant (a data element representing

**User-defined copy and move assignment operators should use user-defined**

Using a non-throwing swap operation in the copy and move assignment operators helps to achieve Strong Exception Safety. Each assignment operator is also simplified

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A12-8-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

a cache, for example, would not need to be copied).

**Rule A12-8-2 (advisory, implementation, automated)**

because it does not require check for assignment to itself.

**no-throw swap function.**

**Rationale**

**Example**

class A

{

}

{

}

{

}

{

}

{

}

private:

222 of 510

std::int32\_t\* ptr1;

public:

{

 #include <cstdint> #include <utility>

A(const A& oth)

A(A&& oth) noexcept

A& operator=(const A& oth) & // Compliant

A& operator=(A&& oth) & noexcept // Compliant

static void Swap(A& lhs, A& rhs) noexcept

 std::swap(lhs.ptr1, rhs.ptr1); std::swap(lhs.ptr2, rhs.ptr2);

// ...

// ...

A tmp(oth);

 Swap(\*this, tmp); return \*this;

 A tmp(std::move(oth)); Swap(\*this, tmp); return \*this;

std::int32\_t\* ptr2;

if (this != &oth)

return \*this;

return \*this;

 std::int32\_t\* ptr1; std::int32\_t\* ptr2;

if (this != &oth)

 oth.ptr1 = nullptr; oth.ptr2 = nullptr;

B& operator=(const B& oth) & // Non-compliant

ptr1 = new std::int32\_t(\*oth.ptr1);

// a memory leak of ptr1

B& operator=(B&& oth) & noexcept // Non-compliant

[the copy and move assignment operators](http://www.codingstandard.com/rule/12-5-6-use-an-atomic-non-throwing-swap-operation-to-implement-the-copy-and-move-assignment-operators/)

**Moved-from object shall not be read-accessed.**

may result in abnormal behavior and portability concerns.

**Rule A12-8-3 (required, implementation, partially automated)**

\*oth.ptr2); // Exception thrown here results in

• HIC++ v4.0 [\[9\]](#page-382-4): [12.5.6 Use an atomic, non-throwing swap operation to implement](http://www.codingstandard.com/rule/12-5-6-use-an-atomic-non-throwing-swap-operation-to-implement-the-copy-and-move-assignment-operators/)

Except in rare circumstances, an object will be left in an unspecified state after its values has been moved into another object. Accessing data members of such object

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

ptr2 = new std::int32\_t(

 ptr1 = std::move(oth.ptr1); ptr2 = std::move(oth.ptr2);

 }; class B

{

public:

{

}

}

{

{

}

private:

**See also**

**Rationale**

223 of 510

}

<span id="page-222-0"></span>};

{

It is permitted to access internals of a moved-from object if it is guaranteed to be left in

The following Standard Template Library functions are guaranteed to leave the moved-

"converting" move assignment of std::unique\_ptr type

"converting" move assignment of std::shared\_ptr type

"converting" move assignment of std::weak\_ptr type

• move constructor and move assignment of std::basic\_filebuf type

• move constructor and move assignment of std::unique\_lock type

• move constructor and move assignment of std::shared\_lock type

• move constructor and move assignment of std::promise type

• move constructor and move assignment of std::future type

"converting" move assignment of std::shared\_future type

• move constructor and move assignment of std::packaged\_task type

<sup>1</sup> // \$Id: A12-8-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>11</sup> std::cout << s1 << "\n"; // Non-compliant - s1 does not contain "string"

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>12</sup> // value after move operation

• move constructor and move assignment of std::thread type

• move construction, move assignment, "converting" move construction and

• move construction, move assignment, "converting" move construction,

• move construction and move assignment from a std::unique\_ptr of

• move construction, move assignment, "converting" move construction and

• move construction, move assignment, "converting" move construction and

**Exception**

**Example**

<sup>6</sup> void F1()

<sup>10</sup> // ...

<sup>14</sup> void F2()

224 of 510

<sup>7</sup> {

<sup>13</sup> }

 #include <cstdint> #include <iostream> #include <memory> #include <string>

<sup>8</sup> std::string s1{"string"}; <sup>9</sup> std::string s2{std::move(s1)};

a well-specified state.

from object in a well-specified state:

std::shared\_ptr type

• std::move() of std::basic\_ios type

<sup>16</sup> std::unique\_ptr<std::int32\_t> ptr1 = std::make\_unique<std::int32\_t>(0);

<sup>18</sup> std::cout << ptr1.get() << std::endl; // Compliant by exception - move <sup>19</sup> // construction of std::unique\_ptr <sup>20</sup> // leaves moved-from object in a

• SEI CERT C++ [\[10\]](#page-382-5): [EXP63-CPP Do not rely on the value of a moved-from object.](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP63-CPP.+Do+not+rely+on+the+value+of+a+moved-from+object)

**Move constructor shall not initialize its class members and base classes**

Data members or base classes initialization in move constructor needs to be done with move semantics. Move construction is an optimization strategy and the copyinitialization for data members and base classes will have negative impact on the

In move constructor, copy initialization for data members of scalar types does not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

program's performance, as well as it does not meet developer expectations.

<sup>1</sup> // \$Id: A12-8-4.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>9</sup> : x(std::move(oth.x)), // Compliant <sup>10</sup> s(std::move(oth.s)) // Compliant

<span id="page-224-0"></span><sup>21</sup> // well-specified state

**Rule A12-8-4 (required, implementation, automated)**

<sup>17</sup> std::unique\_ptr<std::int32\_t> ptr2{std::move(ptr1)};

<sup>15</sup> {

<sup>22</sup> }

**See also**

**Rationale**

**Exception**

**Example**

<sup>4</sup> class A

<sup>6</sup> public: <sup>7</sup> // ... <sup>8</sup> A(A&& oth)

<sup>5</sup> {

<sup>11</sup> { <sup>12</sup> }

<sup>14</sup> private:

225 of 510

<sup>15</sup> std::int32\_t x; <sup>16</sup> std::string s;

13

<sup>17</sup> };

violate this rule.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string>

See: [Scalar-Types](#page-506-6).

**using copy semantics.**

<sup>23</sup> : x(oth.x), // Compliant by exception, std::int32\_t is of scalar

• SEI CERT C++ [\[10\]](#page-382-5): [OOP11-CPP Do not copy-initialize members or base classes](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP11-CPP.+Do+not+copy-initialize+members+or+base+classes+from+a+move+constructor)

User-defined copy assignment operator and move assignment operator need to prevent self-assignment, so the operation will not leave the object in an indeterminate state. If the given parameter is the same object as the local object, destroying object-local resources will invalidate them. It violates the copy/move assignment

Note that STL containers assume that self-assignment of an object is correctly handled.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Otherwise it may lead to unexpected behavior of an STL container.

<sup>38</sup> : x(oth.x), // Compliant by exception

**Rule A12-8-5 (required, implementation, automated)**

**A copy assignment and a move assignment operators shall handle**

<sup>39</sup> s(std::move(oth.s)) // Compliant

<sup>18</sup> class B

<sup>26</sup> { <sup>27</sup> }

<sup>29</sup> private:

<sup>35</sup> public: <sup>36</sup> // ... <sup>37</sup> C(C&& oth)

<sup>40</sup> { <sup>41</sup> }

<sup>43</sup> private:

**See also**

**Rationale**

postconditions.

226 of 510

<sup>44</sup> std::int32\_t x = 0;

**self-assignment.**

<span id="page-225-0"></span><sup>45</sup> std::string s = "Default string";

[from a move constructor.](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP11-CPP.+Do+not+copy-initialize+members+or+base+classes+from+a+move+constructor)

42

<sup>46</sup> };

<sup>30</sup> std::int32\_t x; <sup>31</sup> std::string s;

28

<sup>32</sup> }; <sup>33</sup> class C

<sup>34</sup> {

<sup>20</sup> public: <sup>21</sup> // ... <sup>22</sup> B(B&& oth)

<sup>24</sup> // type

<sup>25</sup> s(oth.s) // Non-compliant

<sup>19</sup> {

Self-assignment problem can also be solved using swap operators. See rule: [A12-8-2.](#page-220-0)

 aPtr = new A(\*oth.aPtr); // If this is the self-copy case, then // the oth.a\_ptr is already deleted

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A12-8-5.cpp 271773 2017-03-23 13:16:53Z piotr.tanski \$

B& operator=(B const& oth) // Non-compliant

**Example**

struct A

 public: // ...

 try {

}

{

}

private:

public:

{

}

227 of 510

{

}

 i = oth.i; delete aPtr;

catch (std::bad\_alloc&)

aPtr = nullptr;

return \*this;

 std::int16\_t i = 0; A\* aPtr = nullptr;

if (this != &oth)

 i = oth.i; delete aPtr; aPtr = tmpPtr;

C& operator=(C const& oth) // Compliant

A\* tmpPtr = new A(\*oth.aPtr);

{

{

 }; class B

{

 }; class C

{

 #include <cstdint> #include <stdexcept>

 std::int32\_t number; std::int32\_t\* ptr; // Implementation

return \*this;

if (this != &oth)

 i = oth.i; delete aPtr; aPtr = tmpPtr;

return \*this;

 std::int16\_t i = 0; A\* aPtr = nullptr;

C& operator=(C&& oth) // Compliant

A\* tmpPtr = new A{std::move(\*oth.aPtr)};

• SEI CERT C++ [\[10\]](#page-382-5): [OOP54-CPP Gracefully handle self-assignment.](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP54-CPP.+Gracefully+handle+self-assignment)

**Rule A12-8-6 (required, implementation, automated)**

in "slicing" where only the base sub-objects being copied or moved.

// \$Id: A12-8-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• C++ Core Guidelines [\[11\]](#page-382-6): [C.62: Make copy assignment safe for self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-selfac62-make-copy-assignment-safe-for-self-assignment)

**Copy and move constructors and copy assignment and move assignment operators shall be declared protected or defined "=delete" in base class.**

Invoking copy or move constructor or copy assignment or move assignment operator from the top of a class hierarchy bypasses the underlying implementations. This results

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}

{

<span id="page-227-0"></span>};

{

}

private:

**See also**

**Rationale**

**Example**

{

public:

228 of 510

 #include <memory> #include <utility> #include <vector>

A() = default;

virtual ~A() = 0;

class A // Abstract base class

 A(A const&) = default; // Non-compliant A(A&&) = default; // Non-compliant

A& operator=(A const&) = default; // Non-compliant

}

A& operator=(A&&) = default; // Non-compliant

 C(C const&) = default; // Compliant C(C&&) = default; // Compliant C& operator=(C const&) = default; // Compliant C& operator=(C&&) = default; // Compliant

 E(E const&) = delete; // Compliant E(E&&) = delete; // Compliant E& operator=(E const&) = delete; // Compliant E& operator=(E&&) = delete; // Compliant

 G(G const&) = default; // Non-compliant G(G&&) = default; // Non-compliant G& operator=(G const&) = default; // Non-compliant G& operator=(G&&) = default; // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

};

 { };

{

};

 { };

{

};

 { };

{

};

 { };

{

public:

public:

public:

protected:

class B : public A

 C() = default; virtual ~C() = 0;

class D : public C

 E() = default; virtual ~E() = 0;

class F : public E

G() = default;

class H : public G

void Fn1() noexcept

A\* ptr1 = &obj1;

 B obj1; B obj2;

229 of 510

virtual ~G() = default;

class C // Abstract base class

class E // Abstract base class

class G // Non-abstract base class

A\* ptr2 = &obj2;

 C\* ptr3 = &obj3; C\* ptr4 = &obj4;

// is protected

 E\* ptr5 = &obj5; E\* ptr6 = &obj6;

 G\* ptr7 = &obj7; G\* ptr8 = &obj8;

 I() = default; ~I() = default;

class J : public I

 J() = default; ~J() = default;

void Fn2() noexcept

230 of 510

std::vector<I> v1;

 J(J const&) = default; J(J&&) = default;

 J& operator=(J const&) = default; J& operator=(J&&) = default;

// assignment operator

class I // Non-abstract base class

// operator

 H obj7; H obj8;

}

{

};

{

};

{

public:

public:

protected:

// of class C is protected

 D obj3; D obj4;

 F obj5; F obj6;

\*ptr1 = \*ptr2; // Partial assignment only

\*ptr7 = \*ptr8; // Partial assignment only

\*ptr7 = std::move(\*ptr8); // Partial move only

 I(I const&) = default; // Compliant I(I&&) = default; // Compliant I& operator=(I const&) = default; // Compliant I& operator=(I&&) = default; // Compliant

//\*ptr3 = \*ptr4; // Compilation error - copy assignment operator of class C

//\*ptr3 = std::move(\*ptr4); // Compilation error - move assignment operator

//\*ptr5 = \*ptr6; // Compilation error - use of deleted copy assignment

//\*ptr5 = std::move(\*ptr6); // Compilation error - use of deleted move

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

\*ptr1 = std::move(\*ptr2); // Partial move only

<sup>115</sup> // v1.push\_back(J{}); // Compilation-error on calling a deleted move

<sup>117</sup> // v1.push\_back(I{}); // Compilation-error on calling a deleted move

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 12-8-2 The copy assignment operator shall be

• HIC++ v4.0 [\[9\]](#page-382-4): [12.5.8 Make the copy assignment operator of an abstract class](http://www.codingstandard.com/rule/12-5-8-make-the-copy-assignment-operator-of-an-abstract-class-protected-or-define-it-delete/)

• C++ Core Guidelines [\[11\]](#page-382-6): [C.67: A base class should suppress copying, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-virtualac67-a-base-class-should-suppress-copying-and-provide-a-virtual-clone-instead-if-copying-is-desired)

• C++ Core Guidelines [\[11\]](#page-382-6): C.81: [Use =delete when you want to disable default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

User declared assignment operators differ from built-in operators in a way that they accept rvalues as parameters, which is confusing. Adding & to the function declaration prohibits rvalue parameters and ensures that all of the calls can only be made on lvalue

Note that this rule applies to all assignment operators, e.g. operator=(), operator\*=(),

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 v3.push\_back(std::unique\_ptr<I>{}); // No compilation error v3.push\_back(std::make\_unique<I>()); // No compilation error v3.push\_back(std::make\_unique<J>()); // No compilation error v3.emplace\_back(); // No compilation error

declared protected or private in an abstract class.

[provide a virtual clone instead if "'copying"' is desired.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-virtualac67-a-base-class-should-suppress-copying-and-provide-a-virtual-clone-instead-if-copying-is-desired)

[behavior \(without wanting an alternative\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

<sup>7</sup> A& operator\*=(std::int32\_t i) // Non-compliant

**Rule A12-8-7 (advisory, implementation, automated)**

objects, which results with the same behavior as for built-in types.

<sup>1</sup> // \$Id: A12-8-7.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Assignment operators should be declared with the ref-qualifier &.**

<sup>116</sup> // constructor of I class, slicing does not occur

<sup>121</sup> v2.push\_back(J{}); // No compilation error

<sup>123</sup> std::vector<std::unique\_ptr<I>> v3;

[protected or define it =delete.](http://www.codingstandard.com/rule/12-5-8-make-the-copy-assignment-operator-of-an-abstract-class-protected-or-define-it-delete/)

<sup>118</sup> // constructor of I class

<sup>120</sup> std::vector<J> v2;

119

122

<span id="page-230-0"></span><sup>128</sup> }

**See also**

**Rationale**

operator+=.

<sup>2</sup> #include <cstdint>

<sup>6</sup> A() = default;

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

231 of 510

<sup>4</sup> {

{

 } };

{

}

{

class B

{

 } };

{

}

{

}

{

;

;

**See also**

232 of 510

}

public:

// ...

A F1() noexcept

return A{};

B() = default;

return \*this;

std::int32\_t F3() noexcept

// error.

<span id="page-231-0"></span>**6.13 Overloading**

<span id="page-231-1"></span>**6.13.1 Overloadable declarations**

int main(int, char\*\*)

// ...

B F2() noexcept

return B{};

return 1;

B& operator\*=(std::int32\_t) & // Compliant

F1() \*= 10; // Temporary result of f1() multiplied by 10. No compile-time

• HIC++ v4.0 [\[9\]](#page-382-4): [12.5.7 Declare assignment operators with the ref-qualifier &.](http://www.codingstandard.com/rule/12-5-7-declare-assignment-operators-with-the-ref-qualifier/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// f2() \*= 10; // Compile-time error due to ref-qualifier

// f3() \*= 10; // Compile-time error on built-in type

• cppreference.com [\[16\]](#page-382-9): [Assignment operators.](http://en.cppreference.com/w/cpp/language/operator_assignment)

return \*this;

**Rule A13-1-2 (required, implementation, automated)**

**underscore followed by one or more letters.**

**Rationale**

**Example**

<sup>4</sup> // Implementation <sup>5</sup> return meters;

<sup>9</sup> // Implementation <sup>10</sup> return kilograms;

<sup>14</sup> // Implementation <sup>15</sup> return meters;

<sup>20</sup> // Implementation <sup>21</sup> return kilograms;

<sup>25</sup> long double weight = 20.0\_kg; <sup>26</sup> long double distance = 204.8\_m;

<sup>17</sup> constexpr long double operator"" kilograms( <sup>18</sup> long double kilograms) // Non-compliant

**Rule A13-1-3 (required, implementation, automated)**

**User defined literals operators shall only perform conversion of passed**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>3</sup> {

<sup>6</sup> }

<sup>8</sup> {

<sup>11</sup> }

<sup>13</sup> {

<sup>16</sup> }

<sup>19</sup> {

<sup>22</sup> }

<sup>24</sup> {

<span id="page-232-0"></span><sup>27</sup> }

<sup>23</sup> void Fn()

**See also**

233 of 510

• none

**parameters.**

provided by the standard library.

**User defined suffixes of the user defined literal operators shall start with**

Suffixes that do not begin with the underscore character are reserved for operators

<sup>1</sup> // \$Id: A13-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$ <sup>2</sup> constexpr long double operator"" \_m(long double meters) // Compliant

<sup>7</sup> constexpr long double operator"" \_kg(long double kilograms) // Compliant

<sup>12</sup> constexpr long double operator"" m(long double meters) // Non-compliant

It is expected behavior that the user-defined literals operators are only used to convert passed parameters to the type of declared return value. User-defined literals are not

// \$Id: A13-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

constexpr explicit Cube(unsigned long long int v) : volume(v) {}

constexpr explicit Temperature(unsigned long long int k) : kelvins(k) {}

constexpr Temperature operator"" \_K(unsigned long long int kelvins)

explicit Distance(long double kms) : kilometers(kms) {}

SumDistances(meters); // Non-compliant - function has a side-effect

// does not perform conversion and has a

std::cout << str << '\n'; // Non-compliant - user-defined literal operator

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constexpr Cube operator"" \_m3(unsigned long long int volume)

**Rationale**

**Example**

struct Cube

{

};

{

}

{

};

{

}

{

}

{

};

{

}

{

}

**See also**

234 of 510

struct Distance

 #include <cstdint> #include <iostream>

struct Temperature

supposed to provide any other side-effects.

unsigned long long int volume;

return Cube(volume); // Compliant

unsigned long long int kelvins;

overallDistance += distance;

long double kilometers;

return Temperature(kelvins); // Compliant

static void SumDistances(std::int32\_t distance)

static std::int32\_t overallDistance = 0;

Distance operator"" \_m(long double meters)

return Distance(meters / 1000);

void operator"" \_print(const char\* str)

// side-effect

• none

**Rationale**

Library.

class A

{

 } }; 

class B

{

 } }; 

class C

{

 } }; 

 public: // ...

// ...

235 of 510

return \*this;

{

 public: // ...

// ...

return \*this;

{

 public: // ...

// ...

return \*this;

{

**Example**

<span id="page-234-0"></span>**6.13.2 Declaration matching**

**Rule A13-2-1 (required, implementation, automated)**

**An assignment operator shall return a reference to "this".**

// \$Id: A13-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

A& operator=(const A&) & // Compliant

Returning a type "T&" from an assignment operator is consistent with the C++ Standard

const B& operator=(const B&) & // Non-compliant - violating consistency

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// with standard types

C operator=(const C&) & // Non-compliant

• HIC++ v4.0 [\[9\]](#page-382-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

• C++ Core Guidelines [\[11\]](#page-382-6): [F.47: Return T& from assignment operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerf-assignment-opaf47-return-t-from-assignment-operators)

**A binary arithmetic operator and a bitwise operator shall return a "prvalue".**

Returning a type "T" from binary arithmetic and bitwise operators is consistent with the

class D

{

<span id="page-235-0"></span> } };

 public: // ...

// ...

**See also**

**Rationale**

**Example**

class A

 { }; 

{

}

{

}

{

}

{

C++ Standard Library.

See: [prvalue](#page-506-7).

#include <cstdint>

return A{};

return 0;

return A{};

236 of 510

return this;

D\* operator=(const D&) & // Non-compliant

[operator matches the built-in counterparts.](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**Rule A13-2-2 (required, implementation, automated)**

// \$Id: A13-2-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

std::int32\_t operator/(A const&, A const&) noexcept // Compliant

const A operator-(A const&, std::int32\_t) noexcept // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A operator+(A const&, A const&) noexcept // Compliant

A operator&(A const&, A const&)noexcept // Compliant

{

return A{};

**See also**

**Rationale**

Library.

class A

 { }; 

{

}

{

}

{

}

{

}

{

}

**Example**

#include <cstdint>

return true;

return false;

return -1;

return A{};

237 of 510

return !(operator==(lhs, rhs));

return new A{};

A\* operator|(A const&, A const&) noexcept // Non-compliant

[operator matches the built-in counterparts.](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**Rule A13-2-3 (required, implementation, automated) A relational operator shall return a boolean value.**

// \$Id: A13-2-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

bool operator==(A const&, A const&) noexcept // Compliant

bool operator<(A const&, A const&) noexcept // Compliant

A operator>=(A const&, A const&) noexcept // Non-compliant

bool operator!=(A const& lhs, A const& rhs) noexcept // Compliant

std::int32\_t operator>(A const&, A const&) noexcept // Non-compliant

const A& operator<=(A const& lhs, A const& rhs) noexcept // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[9\]](#page-382-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

Returning a type "bool" from a relational operator is consistent with the C++ Standard

}

{

<span id="page-236-0"></span>}

• HIC++ v4.0 [\[9\]](#page-382-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**A function that contains "forwarding reference" as its argument shall not be**

A template parameter that is declared "T&&" (Scott Meters called it a "universal reference", while C++ Language Standard calls it a "forwarding reference") will deduce for any type. Overloading functions with "forwarding reference" argument may lead to

Declaring an overloading function that takes a "forwarding reference" parameter to be

Declaring a "forwarding constructor" that is constrained (via SFINAE) to not match any

<sup>8</sup> std::int32\_t&& t) noexcept // Non-compliant - overloading a function with

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[operator matches the built-in counterparts.](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**Rule A13-3-1 (required, implementation, automated)**

developer's confusion on which function will be called.

other overloads also does not violate this rule, see [A14-5-1.](#page-247-0)

<sup>9</sup> // forwarding reference

<sup>16</sup> void F2(std::int32\_t&) = delete; // Compliant by exception

<sup>1</sup> // \$Id: A13-3-1.cpp 309903 2018-03-02 12:54:18Z christof.meerwald \$

<sup>29</sup> {

<sup>31</sup> }

<sup>30</sup> return lhs;

<span id="page-237-0"></span>**6.13.3 Overload resolution**

"=delete" does not violate this rule.

**overloaded.**

**Rationale**

**Exception**

**Example**

<sup>5</sup> { <sup>6</sup> }

<sup>10</sup> { <sup>11</sup> }

<sup>14</sup> { <sup>15</sup> }

17

<sup>7</sup> void F1(

238 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> template <typename T>

<sup>12</sup> template <typename T>

<sup>4</sup> void F1(T&& t) noexcept(false)

<sup>13</sup> void F2(T&& t) noexcept(false)

**See also**

<sup>21</sup> // Compliant by exception, constrained to not match copy/move ctors

<sup>35</sup> // f2(x); // Compilation error, the overloading function is deleted

• HIC++ v4.0 [\[9\]](#page-382-4): [13.1.2 If a member of a set of callable functions includes a](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/) [universal reference parameter, ensure that one appears in the same position for](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/)

• Effective Modern C++ [\[13\]](#page-382-12): Item 26. Avoid overloading on universal references.

**If "operator[]" is to be overloaded with a non-const version, const version**

A non-const overload of the subscript operator allows an object to be modified, by returning a reference to member data, but it does not allow reading from const objects. The const version of "operator[]" needs to be implemented to ensure that the operator

Note that one can provide a const version of operator[] (to support read-only access to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A13-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>23</sup> std::enable\_if\_t<! std::is\_same<std::remove\_cv\_t<std::

remove\_reference\_t<T>>, A>::value> \* = nullptr>

<sup>30</sup> F1(x); // Calls f1(T&&) with T = int& <sup>31</sup> F1(+x); // Calls f1(std::int32\_t&&) <sup>32</sup> F1(0); // Calls f1(std::int32\_t&&)

<sup>34</sup> F2(0); // Calls f2(T&&) with T = int

[all other members.](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/)

<span id="page-238-0"></span>**6.13.5 Overloaded operators**

**shall also be implemented.**

can be invoked on a const object.

elements), but without a non-const version.

<sup>33</sup> F1(0U); // Calls f1(T&&) with T = unsigned int

**Rule A13-5-1 (required, implementation, automated)**

<sup>18</sup> class A

<sup>20</sup> public:

<sup>22</sup> template<typename T,

<sup>24</sup> A(T &&value);

<sup>27</sup> int main(int, char\*\*)

<sup>29</sup> std::int32\_t x = 0;

<sup>19</sup> {

<sup>25</sup> }; 26

<sup>28</sup> {

<sup>36</sup> }

**See also**

**Rationale**

**Example**

239 of 510

<sup>2</sup> #include <cstdint>

class Container1

std::int32\_t& operator[](

std::int32\_t operator[](

return container[index];

return container[index];

std::int32\_t container[maxSize];

 e = c2[0]; // Const version called // c2[0] = 20; // Compilation error

static constexpr std::int32\_t maxSize = 10;

[implement both const and non-const versions.](http://www.codingstandard.com/rule/13-2-4-when-overloading-the-subscript-operator-operator-implement-both-const-and-non-const-versions/)

**Rule A13-5-2 (required, implementation, automated)**

conversion sequence, which can lead to accidental errors.

**All user-defined conversion operators shall be defined explicit.**

static constexpr std::int32\_t maxSize = 10;

 std::int32\_t e = c1[0]; // Non-const version called c1[0] = 20; // Non-const version called

class Container2 // Non-compliant - only non-const version of operator[]

std::int32\_t& operator[](std::int32\_t index) { return container[index]; }

• HIC++ v4.0 [\[9\]](#page-382-4): [13.2.4 When overloading the subscript operator \(operator\[\]\)](http://www.codingstandard.com/rule/13-2-4-when-overloading-the-subscript-operator-operator-implement-both-const-and-non-const-versions/)

Without explicit keyword, a single user defined conversion can be invoked in a standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int32\_t index) // Compliant - non-const version

std::int32\_t index) const // Compliant - const version

public:

{

}

{

}

private:

void Fn() noexcept

Container1 c1;

Container1 const c2{};

// implemented

<span id="page-239-0"></span>std::int32\_t container[maxSize];

};

{

}

{

};

public:

private:

**See also**

**Rationale**

240 of 510

{

// \$Id: A13-5-2.cpp 303121 2018-01-09 09:03:52Z michal.szczepankiewicz \$

A a{3.1415926535897932384626433832795028841971693993751058209749445923078};

// float tmp2{a}; //compilation error instead of warning, prevents from data

• HIC++ v4.0 [\[9\]](#page-382-4): 12.1.1: [Do not declare implicit user defined conversions.](http://www.codingstandard.com/rule/12-1-1-do-not-declare-implicit-user-defined-conversions/)

Explicitly named conversions using dedicated member function eliminate any potential

If using conversion operators is fundamental in an application domain, see [A13-5-2.](#page-239-0)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A13-5-3 (advisory, implementation, automated) User-defined conversion operators should not be used.**

errors that can arise if the type conversion operators have to be used.

// \$Id: A13-5-3.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

 Complex (double r, double i = 0.0) : re(r), im(i) {} explicit operator double() const noexcept { return re; }

double AsDouble() const noexcept { return re; }

explicit operator double() const { return d; } // Compliant

**Example**

class A

public:

 private: double d;

int main(void)

return 0;

**See also**

**Rationale**

**Example**

class Complex

 double re; double im;

241 of 510

{

public:

private:

#include <iostream>

double tmp1{a};

// precision loss

explicit A(double d) : d(d) {}

{

 }; 

{

<span id="page-240-0"></span>}

<sup>13</sup> }; 14

<sup>16</sup> {

18

21

<sup>23</sup> }

<sup>15</sup> int main(void)

<span id="page-241-0"></span><sup>22</sup> return 0;

**See also**

**other.**

**Rationale**

**Example**

<sup>5</sup> class A

<sup>7</sup> public:

<sup>11</sup> {

<sup>13</sup> }

<sup>15</sup> {

<sup>17</sup> }

242 of 510

3

9

<sup>6</sup> {

<sup>2</sup> #include <cstdint>

<sup>4</sup> // non-compliant

be avoided.

<sup>17</sup> Complex c(2.0f);

compliant with A13-5-3

<sup>19</sup> std::cout << (double) c << std::endl; //compliant with A13-5-2, non-

• C++ Core Guidelines [\[11\]](#page-382-6): C.164: [Avoid conversion operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c164-avoid-conversion-operators)

**Rule A13-5-4 (required, implementation, automated)**

operator== and operator< and using namespace rel\_ops.

<sup>1</sup> // \$Id: A13-5-4.cpp 328319 2018-08-03 14:08:42Z christof.meerwald \$

<sup>10</sup> friend bool operator==(A const & lhs, A const & rhs) noexcept

<sup>14</sup> friend bool operator!=(A const & lhs, A const & rhs) noexcept

accidental errors during code development.

<sup>8</sup> explicit A(std::uint32\_t d) : d(d) {}

<sup>12</sup> return lhs.d == rhs.d;

<sup>16</sup> return lhs.d != rhs.d;

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 177: User-defined conversion functions should

**If two opposite operators are defined, one shall be defined in terms of the**

Defining one operator in terms of the other simplifies maintenance and prevents from

Note: Completeness of relational operators can be achieved by implementing just

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>20</sup> std::cout << c.AsDouble() << std::endl; //compliant

18

<sup>21</sup> }; 22

<sup>25</sup> {

28

33

<sup>26</sup> public:

<sup>30</sup> {

<sup>32</sup> }

<sup>35</sup> {

<sup>37</sup> } <sup>38</sup> private:

<span id="page-242-0"></span><sup>40</sup> };

<sup>19</sup> private:

<sup>23</sup> // compliant <sup>24</sup> class B

<sup>20</sup> std::uint32\_t d;

<sup>27</sup> explicit B(std::uint32\_t d) : d(d) {}

<sup>31</sup> return lhs.d == rhs.d;

<sup>36</sup> return !(lhs == rhs);

**parameter types and noexcept.**

Note: This rule applies to ==, !=, <, <=, >, and >=

<sup>39</sup> std::uint32\_t d;

**See also**

**Rationale**

**Example**

243 of 510

<sup>2</sup> #include <cstdint>

<sup>29</sup> friend bool operator==(B const & lhs, B const & rhs) noexcept

<sup>34</sup> friend bool operator!=(B const & lhs, B const & rhs) noexcept

**Rule A13-5-5 (required, implementation, automated)**

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 85: When two operators are opposites (such as == and !=), both will be defined and one will be defined in terms of the other.

**Comparison operators shall be non-member functions with identical**

allow user-defined conversions to be applied (but the right hand side would).

similar to a member function and is allowed by exception in rule [A11-3-1.](#page-199-0)

<sup>1</sup> // \$Id: A13-5-5.cpp 325916 2018-07-13 12:26:22Z christof.meerwald \$

Since comparison is a fundamental operation, it should never throw an exception.

Note: Declaring a comparison operator as a friend allows it to access internal data

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Any asymmetric behavior for comparison functions can be confusing. In order to achieve fully symmetric treatment, comparison functions need to be defined as nonmember functions, as the implicit object parameter of a member function does not

 }; 

{

 }; 

{

{

 }; 

{

};

class B

public:

{ }

{

}

private:

class D

public:

244 of 510

std::uint32\_t m\_d;

operator B() const;

: m\_d(d)

{

class A

public:

{ }

{

}

private:

class C

public:

: m\_d(d)

explicit A(std::uint32\_t d)

return m\_d == rhs.m\_d;

std::uint32\_t m\_d;

operator A() const;

void Foo(A const & a, C const & c)

explicit B(std::uint32\_t d)

return lhs.m\_d == rhs.m\_d;

bool operator ==(A const & rhs) const // Non-compliant: member, not noexcept

a == c; // asymmetric as "a ==c" compiles, but "c == a" doesn't compile

 // Compliant: non-member, identical parameter types, noexcept friend bool operator ==(B const & lhs, B const & rhs) noexcept

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): C.86: [Make == symmetric with respect to operand](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

**Digit sequences separators ' shall only be used as follows: (1) for decimal, every 3 digits, (2) for hexadecimal, every 2 digits, (3) for binary, every 4**

Since C++14 Language Standard it is allowed (optionally) to separate any two digits in digit sequences with separator '. However, to meet developer expectations, usage of

• for decimal values, separator can be placed every 3 digits, e.g. 3'000'000,

• for hexadecimal values, separator can be placed every 2 digits, e.g.

• for binary values, separator can be placed very 4 digits, e.g. 0b1001'1101'0010

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

separator in integer and floating-point digit sequences should be unified:

<sup>1</sup> // \$Id: A13-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 std::uint32\_t decimal1 = 3'000'000; // Compliant std::uint32\_t decimal2 = 4'500; // Compliant std::uint32\_t decimal3 = 54'00'30; // Non-compliant float decimal4 = 3.141'592'653; // Compliant float decimal5 = 3.1'4159'265'3; // Non-compliant std::uint32\_t hex1 = 0xFF'FF'FF'FF; // Compliant std::uint32\_t hex2 = 0xFAB'1'FFFFF; // Non-compliant std::uint8\_t binary1 = 0b1001'0011; // Compliant std::uint8\_t binary2 = 0b10'00'10'01; // Non-compliant

54

<sup>56</sup> {

<sup>59</sup> }

<sup>57</sup> b == d; <sup>58</sup> d == b;

**See also**

**digits.**

**Rationale**

**Example**

<sup>4</sup> {

<sup>14</sup> }

245 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> void Fn() noexcept

<sup>55</sup> void Bar(B const & b, D const & d)

[types and noexcept](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

<span id="page-244-0"></span>**6.13.6 Build-in operators**

3.141'592'653

0xFF'FF'FF'FF

**Rule A13-6-1 (required, implementation, automated)**

**See also**

<span id="page-245-0"></span>**6.14 Templates**

<span id="page-245-2"></span>**6.14.1 Template parameters**

<span id="page-245-1"></span>**6.14.0 General**

**template.**

**Rationale**

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

<sup>4</sup> {

<sup>12</sup> }; <sup>13</sup> class B

<sup>14</sup> {

<sup>21</sup> };

<sup>15</sup> public:

246 of 510

<sup>2</sup> #include <utility>

<sup>6</sup> A() = default; <sup>7</sup> ~A() = default;

<sup>10</sup> A(A&&) = delete;

<sup>16</sup> B() = default;

<sup>19</sup> B(B&&) = default;

<sup>22</sup> template <typename T>

<sup>8</sup> A(A const&) = delete;

<sup>17</sup> B(B const&) = default;

<sup>9</sup> A& operator=(A const&) = delete;

<sup>18</sup> B& operator=(B const&) = default;

<sup>20</sup> B& operator=(B&&) = default;

<sup>11</sup> A& operator=(A&&) = delete;

• ISO 26262-6 [\[5\]](#page-382-14): 8.4.4 e) readability and comprehensibility

**Rule A14-1-1 (advisory, implementation, non-automated)**

without having any information about the specific class.

This can be achieved in compile time using static\_assert assertion.

<sup>1</sup> // \$Id: A14-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**A template should check if a specific template argument is suitable for this**

If a template class or function requires specific characteristics from a template type (e.g. if it is move constructible, copyable, etc.), then it needs to check whether the type matches the requirements to detect possible faults. The goal of this rule is to ensure that a template defines all of the preconditions that a template argument needs to fulfill

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void F1(T const& obj) noexcept(false)

std::is\_copy\_constructible<T>(),

"Given template type is not copy constructible."); // Compliant

"Given template type is not trivially copy constructible.");

"Given template type is not trivially move constructible.");

"Given template type is not trivially copy assignable.");

"Given template type is not trivially move assignable.");

 D(D const&) = default; // Non-compliant - T may not be copyable D& operator=(D const&) = default; // Non-compliant - T may not be copyable D(D&&) = default; // Non-compliant - T may not be movable D& operator=(D&&) = default; // Non-compliant - T may not be movable

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

static\_assert(std::is\_trivially\_copy\_constructible<T>(),

static\_assert(std::is\_trivially\_move\_constructible<T>(),

static\_assert(std::is\_trivially\_copy\_assignable<T>(),

static\_assert(std::is\_trivially\_move\_assignable<T>(),

{

}

{

};

{

};

{

class C

static\_assert(

template <typename T>

// Compliant

// Compliant

// Compliant

// Compliant

C() = default;

C(C&&) = default;

template <typename T>

D() = default;

void F2() noexcept

C(C const&) = default;

C& operator=(C const&) = default;

C& operator=(C&&) = default;

public:

 private: T c;

class D

public:

 private: T d;

A a;

247 of 510

<sup>75</sup> // f1<A>(a); // Class A is not copy constructible, compile-time error

<sup>82</sup> // D<A> d2 = d1; // Class D can not be copied, because class A is not

<sup>78</sup> // C<A> c1; // Class A can not be used for template class C, compile-time

<sup>84</sup> // D<A> d3 = std::move(d1); // Class D can not be moved, because class A is

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 103: Constraint checks should be applied to

• C++ Core Guidelines [\[11\]](#page-382-6): [T.150: Check that a class matches a concept using](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

**A template constructor shall not participate in overload resolution for a**

A template constructor is never a copy or move constructor and therefore doesn't prevent the implicit definition of a copy or move constructor even if the template

At the same time, copy or move operations do not necessarily only use a copy or move constructor, but go through the normal overload resolution process to find the best

• a template constructor that looks like a copy/move constructor is not selected for a copy/move operation because the compiler has generated an implicit copy/move

• a template constructor is selected in preference over a copy/move constructor

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<sup>77</sup> F1<B>(b); // Class B is copy constructible

<sup>83</sup> // copyable, compile=time error occurs

<sup>85</sup> // not movable, compile-time error occurs

<sup>80</sup> C<B> c2; // Class B can be used for template class C

**Rule A14-5-1 (required, implementation, automated)**

**single argument of the enclosing class type.**

constructor looks similar and might easily be confused.

because the template constructor is a better match

This can cause confusion in the following cases:

<sup>74</sup> B b;

<sup>76</sup> // occurs

<sup>81</sup> D<A> d1;

<sup>86</sup> D<B> d4; <sup>87</sup> D<B> d5 = d4;

**See also**

**Rationale**

248 of 510

<sup>89</sup> }

<sup>79</sup> // error occurs

<sup>88</sup> D<B> d6 = std::move(d4);

template arguments.

<span id="page-247-0"></span>**6.14.5 Template declarations**

[static\\_assert.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

matching function to use.

constructor as well

To avoid these confusing situations, template constructors shall not participate in overload resolution for a single argument of the enclosing class type to avoid a template constructor being selected for a copy/move operation. It also makes it clear that the constructor is not a copy/move constructor and that it does not prevent the implicit

// \$Id: A14-5-1.cpp 309903 2018-03-02 12:54:18Z christof.meerwald \$

// Compliant: template constructor does not participate in overload

std::enable\_if\_t<! std::is\_same<std::remove\_cv\_t<T>, A>::value> \* =

A myA { a }; // will use the implicit copy ctor, not the template converting

// Compliant: forwarding constructor does not participate in overload

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::enable\_if\_t<! std::is\_same<std::remove\_cv\_t<std::

// resolution for copy/move operations

A a2 { 2 }; // will use the template converting ctor

// resolution for copy/move operations

remove\_reference\_t<T>>, B>::value> \* = nullptr>

generation of copy/move constructors.

**Example**

class A

{ }

private:

 }; 

{

 } 

{

 }; 

{

class B

public:

public:

{

 #include <cstdint> #include <type\_traits>

template<typename T,

std::int32\_t m\_value;

 B(const B &) = default; B(B &&) = default;

template<typename T,

B(T &&value);

void Bar(B b)

249 of 510

void Foo(A const &a)

ctor

nullptr> A(const T &value) : m\_value { value }

B myB { b }; // will use the copy ctor, not the forwarding ctor

// Non-Compliant: unconstrained template constructor

C myC { c }; // will use template ctor instead of copy ctor

**Rule A14-5-2 (advisory, design, partially-automated)**

// \$Id: A14-5-2.cpp 323444 2018-06-22 14:38:18Z christof.meerwald \$

enum State // Non-Compliant: member doesn't depend on template parameter

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**should be defined in a separate base class.**

• MISRA C++ 2008 [\[7\]](#page-382-2): M14-5-2: A copy constructor shall be declared when there is a template constructor with a single parameter that is a generic parameter.

**Class members that are not dependent on template class parameters**

Having non-dependent members in a class template can lead to unnecessary template instantiations and potential code bloat. It is therefore preferred to move those members to a non-dependent base class so they can be used without any template instantiation.

 } 

{

 }; 

{

<span id="page-249-0"></span>}

class C

public:

C(T &);

void Bar(C c)

**See also**

**Rationale**

**Example**

class A

{

};

public:

 State1, State2

250 of 510

{

#include <cstdint>

template<typename T>

State GetState();

 C(const C &) = default; C(C &&) = default;

template<typename T>

<sup>15</sup> }; 16

<sup>18</sup> {

<sup>17</sup> class B\_Base

<sup>22</sup> State1, <sup>23</sup> State2

<sup>27</sup> template<typename T> <sup>28</sup> class B : B\_Base

<sup>31</sup> State GetState();

[in a non-templated base class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nondependent)

cv-qualified) form of T, or T & or T &&.

**Rule A14-5-3 (advisory, design, automated)**

which is likely to be inconsistent with developer expectation.

<sup>20</sup> enum State // Compliant: not a member of a class template

• C++ Core Guidelines [\[11\]](#page-382-6): T.62: [Place non-dependent class template members](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nondependent)

**A non-member generic operator shall only be declared in a namespace that does not contain class (struct) type, enum type or union type declarations.**

Argument-dependent lookup (ADL) adds additional associated namespaces to the set of scopes searched when lookup is performed for the names of called functions. A generic operator found in one of these additional namespaces would be added to the overload set and choosen by overload resolution. ADL is complicated by several possible use forms for operators (via function calls and via expression, operators can be declared as members and as non-members) and lookup in those cases is different,

Generic operator is a non-member operator template that can be called without explicit template arguments and has at least one generic parameter. A template type parameter T is a generic parameter if, in the function declaration, it has the (possibly

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>19</sup> public:

<sup>21</sup> {

<sup>24</sup> }; <sup>25</sup> }; 26

<sup>30</sup> public:

**See also**

**Rationale**

**Example**

251 of 510

3

<sup>1</sup> // \$Id: A14-5-3.cpp \$ <sup>2</sup> #include <cstdint>

<sup>4</sup> template<typename T>

<sup>29</sup> {

<span id="page-250-0"></span><sup>32</sup> };

class B

public:

void f()

namespace NS1

namespace NS2

void g();

**See also**

252 of 510

class A {};

template<typename T>

template<typename T>

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-251-0"></span>**6.14.6 Name resolution**

bool operator+( T, std::int32\_t ); // Non-Compliant: a member of namespace

 bool operator+( T, std::int32\_t ); // Compliant: a member of namespace // with declarations of functions only

<span id="page-251-1"></span>template class B<NS1::A>; // NS1::operator+ will be used in function B::f()

declared in a namespace that containes only operator declarations.

**A copy assignment operator shall be declared when there is a template**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**assignment operator with a parameter that is a generic parameter.**

• MISRA C++ 2008 [\[7\]](#page-382-2): M14-5-1: A non-member generic function shall only be

// instead of B::operator+

**Rule M14-5-3 (required, implementation, automated)**

// with other declarations

\*this + 10;

{

 } }; 

{

 } 

{

 } 

bool operator+( long rhs );

{

**Rule M14-6-1 (required, implementation, automated)**

<span id="page-252-0"></span>**6.14.7 Template instantiation and specialization**

**Rule A14-7-1 (required, implementation, automated)**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**by the template.**

**Rationale**

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

<sup>9</sup> private:

<sup>12</sup> struct B

<sup>17</sup> public:

<sup>21</sup> class D

<sup>26</sup> {

<sup>23</sup> public:

<sup>27</sup> T t;

253 of 510

<sup>24</sup> void F1() {} <sup>25</sup> void F2()

<sup>4</sup> {

8

<sup>11</sup> };

<sup>13</sup> { <sup>14</sup> }; <sup>15</sup> class C

<sup>16</sup> {

<sup>19</sup> };

<sup>22</sup> {

<sup>2</sup> #include <cstdint>

<sup>7</sup> void DoSomething() noexcept {}

<sup>18</sup> void DoSomething() noexcept {}

<sup>10</sup> std::int32\_t property;

<sup>20</sup> template <typename T>

**In a class template with a dependent base, any name that may be found in that dependent base shall be referred to using a qualified-id or this->.**

**A type used as a template argument shall provide all members that are used**

If a type used as a template argument does not provide all the members used by the template, the instantiation of the template will result in an ill-formed program. It is not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

clear for developer whether the template should be used with the type.

<sup>1</sup> // \$Id: A14-7-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>6</sup> void SetProperty(std::int32\_t x) noexcept { property = x; }

t.SetProperty(0);

t.DoSomething();

D<A> d1; // Compliant - struct A provides all needed members

// d2.f2(); // Compilation error - no 'property' in struct B

D<C> d3; // Non-compliant - struct C does not provide property

// d3.F2(); // Compilation error - no property in struct C

**Rule A14-7-2 (required, implementation, automated)**

D<B> d2; // Non-compliant - struct B does not provide needed members

// d2.f3(); // Compilation error - no member named 'doSomething' in struct

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 14-7-2 (Required) For any given template specialization, an explicit instantiation of the template with the template arguments used in the specialization shall not render the program ill-formed.

**Template specialization shall be declared in the same file (1) as the primary template (2) as a user-defined type, for which the specialization is declared.**

It is undefined behavior, when a compiler sees the (partial or explicit) template specialization after it already has instantiated the primary or less specialized template. Moreover, the case (2) allows compile-time interfaces to be extensible, as developers

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

can safely provide custom specializations e.g. for traits classes or std::hash.

// \$Id: A14-7-2.cpp 312645 2018-03-21 11:44:35Z michal.szczepankiewicz \$

void Fn() noexcept

}

{

 } }; 

{

<span id="page-253-0"></span>}

void F3()

T t;

 d1.F1(); d1.F2(); d1.F3();

d2.F1();

d3.F1();

d3.F3();

**See also**

**Rationale**

**Example**

254 of 510

#include <cstdint>

// B

//in A.hpp

struct A

#include <functional>

std::uint8\_t x;

//compliant, case (2)

//template specialization for the user-defined type

size\_t operator()(const A& a) const noexcept

return std::hash<decltype(a.x)>()(a.x);

struct is\_serializable : std::false\_type {};

struct is\_serializable<std::uint8\_t> : std::true\_type {};

struct is\_serializable<std::uint16\_t> : std::true\_type {};

std::vector<std::uint8\_t> serialize(const T& t)

template <typename T, typename = std::enable\_if<is\_serializable<T>::value>>

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

//in the same file as the type declaration

namespace std {

 template <> struct hash<A>

//traits.hpp

template <>

//func.cpp

template <>

255 of 510

#include <vector>

 //in the same file as //is\_serializable class

//only a basic stub

//non-compliant, not declared

 #include <type\_traits> #include <cstdint>

template <typename T>

//compliant, case (1)

{

 }; 

{

{

{

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 14-7-2 (Required) For any given template specialization, an explicit instantiation of the template with the template arguments used in the specialization shall not render the program ill-formed.

Specializations of function templates do not participate in overload resolution. They are only considered after their primary template has been selected during overload resolution. This is highly dependent on the declaration order of overloads and

A non-template function is always selected over a function template specialization if they are otherwise an equally good match, which also may be confusing for developers.

Function templates cannot be partially specialized, which may lead to troublesome implementations. If a partial specialization is required, then it is recommended to write a single function template that delegates to a class template (which can be partially

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>55</sup> return std::vector<std::uint8\_t>{t};

<span id="page-255-0"></span>**6.14.8 Function template specializations**

**Rule A14-8-2 (required, implementation, automated)**

**Explicit specializations of function templates shall not be used.**

specializations and may be inconsistent with developer expectations.

<sup>1</sup> // \$Id: A14-8-2.cpp 312698 2018-03-21 13:17:36Z michal.szczepankiewicz \$

<sup>61</sup> serialize(std::uint8\_t{3});

<sup>56</sup> } 57

<sup>60</sup> {

<sup>62</sup> }

<sup>58</sup> #include <string>

<sup>59</sup> int main()

**See also**

**Rationale**

specialized).

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory> <sup>4</sup> #include <iostream>

<sup>6</sup> template <typename T>

<sup>9</sup> //compliant, (a)

<sup>10</sup> std::cout << "(a)" << std::endl;

**Example**

<sup>7</sup> void F1(T t)

256 of 510

5

<sup>8</sup> {

<sup>11</sup> }

{

 } 

{

 } 

{

 } 

{

 } 

{

}

**See also**

257 of 510

template <>

//order

void F1(T\* p)

template <>

void F1<>(uint16\_t\* p)

 //(x), explicit specialization of //(a), not (b), due to declaration

std::cout << "(x)" << std::endl;

 //compliant, (b), overloads (a) std::cout << "(b)" << std::endl;

 //(c), explicit specialization of (b) std::cout << "(c)" << std::endl;

std::cout << "(d)" << std::endl;

explicitly specialized.

//(d), plain function, overloads with (a), (b)

 auto sp8 = std::make\_unique<uint8\_t>(3); auto sp16 = std::make\_unique<uint16\_t>(3);

F1(sp8.get()); //calls (d), which might be

F1(sp16.get()); //calls (b), which might be

//confusing, but (c) is non-compliant

//confusing, but (b) is non-compliant

• MISRA C++ 2008 [\[7\]](#page-382-2): 14-8-1: Overloaded function templates shall not be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

//non-compliant

template <typename T>

void F1<>(uint8\_t\* p)

//non-compliant

void F1(uint8\_t\* p)

//but not with (c)

//compliant

int main(void)

• MISRA C++ 2008 [\[7\]](#page-382-2): 14-8-2: The viable function set for a function call should either contain no function specializations, or only contain function specializations.

• HIC++ v4.0 [\[9\]](#page-382-4): 14.2.2: [Do not explicitly specialize a function template that is](http://www.codingstandard.com/rule/14-2-2-do-not-explicitly-specialize-a-function-template-that-is-overloaded-with-other-templates/)

"The exception handling mechanism can provide an effective and clear means of handling error conditions, particularly where a function needs to return both some desired result together with an indication of success or failure. However, because of its ability to transfer control back up the call tree, it can also lead to code that is difficult to understand. Hence it is required that the mechanism is only used to capture behavior that is in some sense undesirable, and which is not expected to be seen in

"The preferred mechanism for reporting errors in a C++ program is exceptions rather than using error codes. A number of core language facilities, including dynamic\_cast, operator new(), and typeid, report failures by throwing exceptions. In addition, the C++ standard library makes heavy use of exceptions to report several different kinds of failures. Few C++ programs manage to avoid using some of these facilities." [ISO C++

Consequently, C++ programs need to be prepared for exceptions to occur and need to

Correctness of the exception handling Exception handling mechanism is implemented by

Hidden control flow ISO 26262-6 (Table \*) recommends "no hidden

— AUTOSAR CONFIDENTIAL —

safety requirements.

assigned task.

the compiler (by its library functions and machine code generator) and defined by the C++ Language Standard. Rule [A1-2-1](#page-35-0) requires that the compiler (including its exception handling routines), when used for safety-related software, meets appropriate

data flow or control flow" for ASIL A software and highly recommends it for ASIL B/C/D. Therefore, the Rule [A15-0-1](#page-259-0) prohibits the usage of exceptions for normal control flow of software - they are allowed only for errors where a function failed to perform its

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): T.144: [Don't specialize function templates.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t144-dont-specialize-function-templates)

[overloaded with other templates.](http://www.codingstandard.com/rule/14-2-2-do-not-explicitly-specialize-a-function-template-that-is-overloaded-with-other-templates/)

normal program execution." [MISRA C++ 2008]

**Issue: Solution:**

<span id="page-257-0"></span>**6.15 Exception handling**

**Advantages of using exceptions**

Core Guidelines].

258 of 510

handle each appropriately.

**Challenges of using exceptions**

entry and one exit point in subprograms and functions" for ASIL A software. Therefore, the Rule [A15-0-1](#page-259-0) prohibits the usage of exceptions for normal control flow of software - they are allowed only for errors where a function failed to perform its

using checked and unchecked exception types, see Rules: [A15-0-4](#page-267-0) and [A15-0-5,](#page-269-0) the code is easier to read and maintain than if using error codes. It avoids

The Rule [A15-0-2](#page-263-0) requires that functions provide at least "basic exception safety" (Note: this C++ term

conditions do not occur), then there could be a little overhead due to exception handling mechanism initialization. However, some compilers offer "zero cost exception handling", which means that there is no performance overhead if the exception is not

exception handling mechanism provides real-time implementation. Note that this is not the case for e.g. GCC compiler that allocates dynamic memory on throwing an exception. However, it is possible to

programming languages, not only in C++, but also in e.g. Ada, Java, Modula-3, ML, OCaml, Python,

compilers (e.g. gcc, clang, visual studio), IDEs (e.g. eclipse, clion, visual studio), static analysis tools (e.g. QA C++, Coverity Prevent) and compiler

Exceptions need to be used properly in the code, therefore this document specifies almost 40 precise rules defining how to code using exceptions, in particular defining the rules for checked/unchecked

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

fix it simply by avoiding memory allocation.

Ruby, C#, Lisp, Eiffel, and Modula-2.

validation suites (e.g. SuperTest).

nesting if/else error-checking statements.

is not related to functional safety)

Additional exit point from functions ISO 26262-6 (Table \*) highly recommends "one

Code readability If exceptions are used correctly, in particularly by

Impact on runtime performance If a function does not throw an exception (i.e. error

thrown.

Impact on worst-case execution time The [A15-0-7](#page-272-0) rule requires that the

Maturity of exceptions Exceptions are a widespread concept in several

Tool support There are several tools that support exceptions well:

exceptions.

**Table 6.1: Challenges of exceptions usage**

— AUTOSAR CONFIDENTIAL —

Exception safety and program state consistency after exception is

Appropriate usage of exceptions in

**Checked and unchecked exceptions**

implementation

259 of 510

thrown

assigned task.

Like MISRA introduces a concept of "underlying type", AUTOSAR C++14 Guidelines introduces a concept of unchecked and checked exceptions. This is based on the classification used in Java language, having as a goal an efficient, complete and consistent way of specifying the exceptions. There are therefore two exclusive

• Checked Exceptions: Used to represent errors that are expected and reasonable to recover from, so they are supposed to be documented by functions using a dedicated tag (e.g. @throws) and have to be either handled or documented (in the same way) by caller functions. Exceptions are marked as Checked using a separate tag (e.g. @checkedException) that precedes an exception class

• Unchecked Exceptions: Used to represent errors that a program typically can not recover from. However, unchecked exceptions can be documented by functions, i.e in cases when all preconditions of thrown exception are defined and known. It is context dependent where such an exception can be caught (e.g. is it done before main function) and what is the proper handling (e.g. other than program termination). However, it is not forced so that unchecked exceptions are documented by caller functions (even if they are documented by called functions). By default, all exceptions are unchecked (also from third-party libraries used),

"Checked exceptions are a wonderful feature of the Java programming language. Unlike return codes, they force the programmer to deal with exceptional conditions,

The following sections specify several specific rules defining the usage of exceptions,

**A function shall not exit with an exception if it is able to complete its task.**

"The notion of an exception is provided to help get information from the point where an error is detected to a point where it can be handled. A function that cannot cope with a problem throws an exception, hoping that its (direct or indirect) caller can handle the problem. A function that wants to handle a kind of problem indicates that by catching

Exceptions are only supposed to be used to capture incorrect, and which is not expected to be seen in normal program, execution. Using exception handling mechanism to transfer control back up the call stack, in error-free situation, leads to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

unless their definition is preceded by the dedicated tag.

in particular concerning the use of unchecked and checked exceptions.

**Rule A15-0-1 (required, architecture / design / implementation,**

the corresponding exception." [The C++ Programming Language [\[14\]](#page-382-16)]

greatly enhancing reliability." [Effective Java 2nd Edition [\[15\]](#page-382-15)]

categories of exceptions:

declaration.

<span id="page-259-0"></span>**6.15.0 General**

**Rationale**

260 of 510

**non-automated)**

code that is difficult to understand and significantly less efficient than returning from a

Note that most of the monitoring or supervision functions are not supposed to throw an

//% \$Id: A15-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

"Computed CRC is invalid."); // Non-compliant - CheckMessageCRC()

false; // Compliant - if CRC is not correct, then return "false"

 throw std::logic\_error("Preconditions are not met."); // Compliant - // SendData() was // not able to // perform its

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// task

 // was able to perform // its task, nothing exceptional about its invalid result

function.

**Example**

{

{

}

return true;

isCorrect =

return isCorrect;

if (message.empty())

bool isCorrect = true;

}

{

}

{

{

261 of 510

{

}

 #include <fstream> #include <stdexcept> #include <string> #include <vector>

exception when an error is detected.

 std::uint8\_t ComputeCrc(std::string& msg); bool IsMessageCrcCorrect1(std::string& message)

std::uint8\_t receivedCRC = message.at(0);

bool IsMessageCrcCorrect2(std::string& message)

std::uint8\_t receivedCRC = message.at(0);

if (computedCRC != receivedCRC)

void SendData(std::string message)

std::uint8\_t computedCRC = ComputeCrc(message);

if (computedCRC != receivedCRC)

throw std::logic\_error(

std::uint8\_t computedCRC = ComputeCrc(message);

}

{

 } }

 try {

{

{

 } } }

catch (std::size\_t

return foundIdx;

return -1;

return -1;

catch (std::out\_of\_range&

{

}

{

 try {

262 of 510

{

}

{

}

bool sendTimeoutReached = false;

throw std::runtime\_error(

std::size\_t size = v.size();

for (std::size\_t i = 0U; i < size; ++i)

// value in vector

// value in vector

bool ReadFile(std::string& filename) noexcept

std::ifstream file(filename, std::ios\_base::in);

 "Timeout on sending a message has been reached."); // Compliant - // SendData() // did not // perform its

std::int32\_t FindIndex(std::vector<std::int32\_t>& v, std::int32\_t x) noexcept

if (v.at(i) == x) // v.at() throws an std::out\_of\_range exception

throw i; // Non-compliant - nothing exceptional about finding a

foundIdx) // Non-compliant - nothing exceptional about finding a

e) // Compliant - std::out\_of\_range error shall be handled

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// task

// Implementation

if (sendTimeoutReached)

if (!file.is\_open())

char c = file.get();

catch (std::exception& e)

return false;

return true;

if (x < 10)

throw 10;

// Action "A"

// Action "B"

// Action "B"

catch (std::int32\_t y)

if (!file.good())

throw std::runtime\_error(

throw std::runtime\_error(

 "File cannot be opened"); // Compliant - error on opening a // file is an exceptional case

"Cannot read from file"); // Compliant - error on reading from

std::uint32\_t x) // Non-compliant - inefficient and less readable version

std::uint32\_t x) // Compliant - the same functionality as fn1() function

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// than its obvious alternative, e.g. fn2()

// file is an exceptional case

{

}

{

 } }

{

}

void Fn1(

// function

 try {

{

}

}

{

 } }

{

}

{

void Fn2(

if (x < 10)

263 of 510

}

{

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-0-1 (Document) Exceptions shall only be used for error

• Effective Java 2nd Edition [\[15\]](#page-382-15): [Item 57: Use exceptions only for exceptional](http://jtechies.blogspot.com/2012/07/item-57-use-exceptions-only-for.html)

• C++ Core Guidelines [\[11\]](#page-382-6): [E.3: Use exceptions for error handling only](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

**Rule A15-0-2 (required, architecture / design / implementation, partially**

**At least the basic guarantee for exception safety shall be provided for all operations. In addition, each function may offer either the strong guarantee**

Exceptions introduce additional data flow into a program. It is important to consider all the effects of code taking such paths to always recover from an exception error properly

"Well-designed functions are exception safe, meaning they offer at least the basic exception safety guarantee (i.e., the basic guarantee). Such functions assure callers that even if an exception is thrown, program invariants remain intact (i.e., no data structures are corrupted) and no resources are leaked. Functions offering the strong exception safety guarantee (i.e., the strong guarantee) assure callers that if an exception arises, the state of the program remains as it was prior to the call." [effective

The C++ standard library always provides one of the following guarantees for its

• Basic guarantee for all operations: The basic invariants of all objects are maintained, and no resources, such as memory, are leaked. In particular, the basic invariants of every built-in and standard-library type guarantee that you can

• Strong guarantee for key operations: in addition to providing the basic guarantee,

• Nothrow guarantee for some operations: in addition to providing the basic

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

guarantee, some operations are guaranteed not to throw any exception.

— AUTOSAR CONFIDENTIAL —

operations, the same needs to be followed by code compliant to the guidelines. "

destroy an object or assign to it after every standard-library operation

either the operation succeeds, or it has no effect.

• The C++ Programming Language [\[14\]](#page-382-16), 13.1.1. Exceptions

<sup>147</sup> else <sup>148</sup> {

**See also**

<span id="page-263-0"></span><sup>150</sup> } <sup>151</sup> }

<sup>149</sup> // Action "A"

handling.

[conditions](http://jtechies.blogspot.com/2012/07/item-57-use-exceptions-only-for.html)

**automated)**

**Rationale**

modern c++]

264 of 510

**or the nothrow guarantee**

and always preserve object's invariants.

Nothrow means in this context that the function not only does not exit with an exception,

//% \$Id: A15-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

CopyBad(rhs); // Non-compliant - if an exception is thrown, an object

CopyGood(rhs); // Compliant - full object will be properly copied or

e = nullptr; // e changed before the block where an exception can

s = rhs.s; // s changed before the block where an exception can be

e = new std::int32\_t[s]; // If an exception will be thrown

eTmp = new std::int32\_t[rhs.s]; // If an exception will be thrown

// object will be left unchanged

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::memcpy(eTmp, rhs.e, rhs.s \* sizeof(std::int32\_t));

 // here, the // object will be left in an indeterminate

// here, the

std::memcpy(e, rhs.e, s \* sizeof(std::int32\_t));

// will be left in an indeterminate state

// none of its properties will be changed

" [C++ Programming Reference]

**Example**

class C1

public:

{

}

{

{

{

 #include <cstdint> #include <cstring>

C1(const C1& rhs)

~C1() { delete[] e; }

if (this != &rhs)

delete[] e;

if (s > 0)

// state

if (rhs.s > 0)

{

 } } }

{

{

}

265 of 510

void CopyBad(const C1& rhs)

// be thrown

// thrown

void CopyGood(const C1& rhs)

std::int32\_t\* eTmp = nullptr;

but also that internally an exception cannot occur.

 }; class A

{

};

{

};

{

}

private:

public:

class C2

public:

 private: A\* a1; A\* a2;

class C3

public:

 try {

}

{

 } }

 private: A\* a1;

266 of 510

a1 = new A;

catch (...)

throw;

 delete a1; a1 = nullptr; delete a2; a2 = nullptr;

{

 { }

 delete[] e; e = eTmp; s = rhs.s;

 std::int32\_t\* e; std::size\_t s;

A() = default;

 C2() : a1(new A), a2(new A) // Non-compliant - if a2 memory allocation // fails, a1 will never be deallocated

a2 = new A; // If memory allocation for a2 fails, catch-block will

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

C3() : a1(nullptr), a2(nullptr) // Compliant

// deallocate a1

• SEI CERT C++ [\[10\]](#page-382-5): [ERR56-CPP. Guarantee exception safety](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR56-CPP.+Guarantee+exception+safety)

**Exception safety guarantee of a called function shall be considered.**

Supplying an external function with an object that throws an exception on specific operations (e.g. in special member functions) may lead to function's unexpected

Note that the result of a function call supplied with an object which throws on specific operations may differ when the function guarantees the basic exception safety and the

**Rule A15-0-3 (required, implementation, non-automated)**

//% \$Id: A15-0-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

explicit A(std::int32\_t value) noexcept(false) : x(value)

throw std::invalid\_argument("Constructor: Invalid Argument");

std::vector<A> vec1; // Constructor and assignment operator of A class

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A\* a2;

**See also**

**Rationale**

behavior.

**Example**

class A

{

public:

{

 } }

private:

{

};

{

 try {

{

267 of 510

 #include <cstdint> #include <stdexcept> #include <vector>

if (x == 0)

std::int32\_t x;

int main(int, char\*\*)

constexpr std::int32\_t limit = 10;

// throw exceptions

for (std::int32\_t i = 1; i < limit; ++i)

strong exception safety.

<span id="page-266-0"></span>};

vec1.push\_back(A(i)); // Constructor of A class will not throw for

 0); // Non-compliant - constructor A(0) throws in an // emplace() method of std::vector. This leads to // unexpected result of emplace() method. Throwing an // exception inside an object constructor in emplace() // leads to duplication of one of vector's elements.

// Vector invariants are valid and the object is destructible.

 vec2.push\_back(A(i)); // Compliant - constructor of A(0) throws for // i = 0, but in this case strong exception // safety is guaranteed. While push\_back() // offers strong exception safety guarantee, // push\_back can only succeed to add a new // element or fails and does not change the

**Rule A15-0-4 (required, architecture / design / implementation,**

**caller cannot reasonably be expected to recover.**

**Unchecked exceptions shall be used to represent errors from which the**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// value from 1 to 10

for (std::int32\_t i = limit - 1; i >= 0; --i)

// container

catch (std::invalid\_argument& e)

// Handle an exception

vec1.emplace(vec1.begin(),

catch (std::invalid\_argument& e)

// Handle an exception

 std::vector<A> vec2; vec2.reserve(limit);

}

}

{

}

 try {

{

 } }

{

}

return 0;

**See also**

268 of 510

• none

**non-automated)**

<span id="page-267-0"></span>}

Problems that are unpreventable and not expected by the caller are represented with

• Software errors, i.e. preconditions/postconditions violations, arithmetic errors, failed assertions, sanity checks or invalid variable access, that in C++ are typically represented by logic\_error, bad\_exception, bad\_cast and bad\_typeid exceptions

• Internal errors of the executable (like VirtualMachineError of Java language), that in C++ are represented by bad\_alloc and bad\_array\_new\_length exceptions

instances of unchecked exceptions category. Such problems include:

It is not possible to recover from such errors in a meaningful way.

//% \$Id: A15-0-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 class InvalidArguments : public std::logic\_error // Compliant - invalid // arguments error is // "unchecked" exception

 class OutOfMemory : public std::bad\_alloc // Compliant - insufficient memory // error is "unchecked" exception

class DivisionByZero : public std::logic\_error // Compliant - division by zero

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// error is "unchecked"

 class CommunicationError : public std::logic\_error // Non-compliant - // communication error // should be "checked"

double Division(std::int32\_t a, std::int32\_t b) noexcept(false)

// exception

**Rationale**

**Example**

{

};

{

};

{

};

{

};

{

public:

public:

public:

public:

 // ... if (b == 0)

269 of 510

 #include <cstdint> #include <stdexcept> #include <vector>

or their subclasses

using std::logic\_error::logic\_error;

using std::bad\_alloc::bad\_alloc;

using std::logic\_error::logic\_error;

// exception but defined to be "unchecked"

using std::logic\_error::logic\_error;

"Division by zero error"); // Unchecked exception thrown correctly

{

}

// ...

// ...

// ...

{

 } }

// ...

// ...

{

 } }

{

<span id="page-269-0"></span> } }

270 of 510

{

{

}

{

}

{

throw DivisionByZero(

void Allocate(std::uint32\_t bytes) noexcept(false)

void SendData(std::int32\_t socket) noexcept(false)

void InitializeSocket() noexcept(false)

bool validParameters = true;

bool isSentSuccessfully = true;

if (!isSentSuccessfully)

if (!validParameters)

throw OutOfMemory(); // Unchecked exception thrown correctly

 throw InvalidArguments("Invalid parameters passed"); // Unchecked // exception // thrown // correctly

 throw CommunicationError("Could not send data"); // Unchecked exception // thrown when checked // exception should

// be.

std::uint64\_t length) noexcept(false)

for (std::uint64\_t idx{0U}; idx < length; ++idx)

// correctly

void IterateOverContainer(const std::vector<std::int32\_t>& container,

 int32\_t value = container.at(idx); // at() throws std::out\_of\_range // exception when passed integer // exceeds the size of container. // Unchecked exception thrown

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Effective Java: [Item 58: Use checked exceptions for recoverable conditions and](http://thefinestartist.com/effective-java/58) [runtime exceptions for programming errors,](http://thefinestartist.com/effective-java/58) [Item 60: Favor the use of standard](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

**Checked exceptions shall be used to represent errors from which the caller**

All expected by the caller, but also reasonable to recover from, problems are represented with instances of checked exceptions. Such problems include input/output and other application's runtime errors. It is possible to handle such errors in a

"Overuse of checked exceptions can make an API far less pleasant to use. If a method throws one or more checked exceptions, the code that invokes the method must handle the exceptions in one or more catch blocks, or it must declare that it throws the exceptions and let them propagate outward. Either way, it places a nontrivial burden

The burden is justified if the exceptional condition cannot be prevented by proper use of the API and the programmer using the API can take some useful action once confronted with the exception. Unless both of these conditions hold, an unchecked

exception is more appropriate." [Effective Java 2nd Edition [\[15\]](#page-382-15)]

<sup>1</sup> //% \$Id: A15-0-5.cpp 309502 2018-02-28 09:17:39Z michal.szczepankiewicz \$

<sup>8</sup> : public std::exception // Compliant - communication error is "checked"

<sup>13</sup> CommunicationError& operator=(CommunicationError const&) noexcept = default;

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>11</sup> explicit CommunicationError(const char\* message) : msg(message) {} <sup>12</sup> CommunicationError(CommunicationError const&) noexcept = default;

<sup>16</sup> const char\* what() const noexcept override { return msg; }

<sup>14</sup> ~CommunicationError() override = default;

**Rule A15-0-5 (required, architecture / design / implementation,**

**See also**

**Rationale**

meaningful way.

on the programmer.

**Example**

5

<sup>9</sup> {

15

17

<sup>10</sup> public:

<sup>18</sup> private:

271 of 510

<sup>19</sup> const char\* msg;

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept> <sup>4</sup> #include <system\_error>

<sup>6</sup> // @checkedException <sup>7</sup> class CommunicationError

[exceptions](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

**non-automated)**

**can reasonably be expected to recover.**

 }; 

{

 }; 

{

 }; 

{

 }; 

{

// ...

{

 } }

{

}

// ...

272 of 510

{

// @checkedException

// @checkedException

// @checkedException

// Implementation

bool sentSuccessfully = true;

throw CommunicationError(

bool initSuccessfully = true;

bool sentSuccessfully = true;

if (!initSuccessfully)

if (!sentSuccessfully)

: public CommunicationError // Compliant - bus error is "checked"

class Timeout : public std::runtime\_error // Compliant - communication timeout

 class PreconditionsError : public std::exception // Non-compliant - error on // preconditions check should // be "unchecked" but is // defined to be "checked"

void Fn1(std::uint8\_t\* buffer, std::uint8\_t bufferLength) noexcept(false)

"Could not send data"); // Checked exception thrown correctly

void Fn2(std::uint8\_t\* buffer, std::uint8\_t bufferLength) noexcept(false)

 throw PreconditionsError(); // An exception thrown on preconditions // check failure should be "Unchecked", but

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// PreconditionsError is "Checked"

using CommunicationError::CommunicationError;

using std::runtime\_error::runtime\_error;

// is "checked"

class BusError

public:

public:

bool isTimeout = false;

if (!sentSuccessfully)

void Fn3(std::uint8\_t\* buffer) noexcept(false)

class Thread // Class which mimics the std::thread

[runtime exceptions for programming errors.](http://thefinestartist.com/effective-java/58)

bool isResourceBusy = false;

throw std::runtime\_error(

if (isResourceBusy)

// Implementation

Thread() noexcept(false)

if (!resourcesAvailable)

throw std::system\_error(

bool resourcesAvailable = false;

"Could not send data"); // Checked exception thrown correctly

throw Timeout("Timeout reached"); // Checked exception thrown correctly

"Resource is busy now"); // Checked exception thrown correctly

 static\_cast<int>(std::errc::resource\_unavailable\_try\_again), std::generic\_category()); // Compliant - correct usage of // checked exception system\_error

• Effective Java: [Item 58 - Use checked exceptions for recoverable conditions and](http://thefinestartist.com/effective-java/58)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw BusError(

// ...

// ...

// ...

{

 } }

{

public:

// ...

{

<span id="page-272-0"></span> } } };

**See also**

273 of 510

{

if (isTimeout)

{

}

{

 } }

{

**Rule A15-0-6 (required, verification / toolchain, non-automated)**

in the sense that it has a deterministic behavior.

**Rationale**

project.

**See also**

**Rationale**

• none

**time execution time.**

mechanism routines:

• \_\_cxa\_throw

• \_\_cxa\_allocate\_exception

• \_\_cxa\_free\_exception

• \_\_cxa\_begin\_catch

• \_\_cxa\_end\_catch

274 of 510

**An analysis shall be performed to analyze the failure modes of exception handling. In particular, the following failure modes shall be analyzed: (a) worst time execution time not existing or cannot be determined, (b) stack not correctly unwound, (c) exception not thrown, other exception thrown, wrong catch activated, (d) memory not available while exception handling.**

Note that the worst-case execution time and behavior of exception handling can be hardware specific. This rule requires only that the exception handling is deterministic

Note: this analysis can be performed by the compiler supplier or it can be done by the

**Rule A15-0-7 (required, verification / toolchain, partially automated)**

**Exception handling mechanism shall guarantee a deterministic worst-case**

Compilers, i.e. GCC or Clang, uses dynamic memory allocation in order to allocate currently thrown exception in their exception handling mechanism implementations. This causes a non-deterministic execution time and run-time allocation errors. A possible working approach is to modify the memory allocator so that the dynamic

A static code analysis can search for a use of dynamic memory in the implementation of the try/catch mechanism of the compiler, to show if worst-case time cannot be ensured.

GCC compiler uses following gcc library's functions to provide exception handling

• Specific stack unwinding functions, i.e. \_Unwind\_RaiseException,

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

\_Unwind\_Resume, \_Unwind\_DeleteException, etc.

memory does not need to be obtained (from OS) when an exception is thrown.

//% \$Id: A15-0-7.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

extern "C" void\* CxaAllocateExceptionDynamically(size\_t thrownSize)

FatalError("Not enough memory to allocate exception!");

extern "C" void\* CxaAllocateExceptionStatically(size\_t thrownSize)

CxaException\* buffer = static\_cast<CxaException\*>(StaticMalloc(

FatalError("Not enough memory to allocate exception!");

size)); // Compliant - memory allocation on static memory pool used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

malloc(size)); // Non-compliant - dynamic memory allocation used

**Example**

{

};

{

 } 

{

}

{

}

{

<span id="page-274-0"></span>}

{

}

**See also**

275 of 510

• none

{

}

 #include <cstdlib> #include <cstring> struct CxaException

if (!buffer)

return buffer + 1;

void\* mem = NULL;

return mem;

if (!buffer)

return buffer + 1;

// Exception's structure implementation

extern "C" void FatalError(const char\* msg)

memset(buffer, 0, sizeof(CxaException));

extern "C" void\* StaticMalloc(size\_t size)

// Allocates memory using static memory pool

size\_t size = thrownSize + sizeof(CxaException);

memset(buffer, 0, sizeof(CxaException));

// Reports an error and terminates the program

 size\_t size = thrownSize + sizeof(CxaException); CxaException\* buffer = static\_cast<CxaException\*>(

**Rule A15-0-8 (required, verification / toolchain, non-automated) A worst-case execution time (WCET) analysis shall be performed to**

**particular the exceptions processing.**

**Rationale**

boundaries.

**See also**

**Rationale**

unique.

<sup>4</sup> class A

276 of 510

**Example**

<sup>2</sup> #include <memory> <sup>3</sup> #include <stdexcept>

handling.

[Performance](http://www.open-std.org/jtc1/sc22/wg21/docs/TR18015.pdf)

<span id="page-275-0"></span>**6.15.1 Throwing an exception**

**Rule A15-1-1 (advisory, implementation, automated)**

programmers are already familiar.". [Effective Java 2nd Edition [\[15\]](#page-382-15)]

<sup>1</sup> //% \$Id: A15-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

from std::exception base class should be used for exceptions.

**determine maximum execution time constraints of the software, covering in**

Some systems require a guarantee that an action will be performed within predictable time constraints. Such real-time systems are allowed to use exception handling mechanism only if there is a tool support for accurate predicting such maximum time

"Before deciding that you cannot afford or don't like exception-based error handling, have a look at the alternatives; they have their own complexities and problems. Also, as far as possible, measure before making claims about efficiency." [C++ Core Guidelines]

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-0-1 (Document) Exceptions shall only be used for error

• open-std.org [\[18\]](#page-382-11): [ISO/IEC TR 18015:2006\(E\). Technical Report on C++](http://www.open-std.org/jtc1/sc22/wg21/docs/TR18015.pdf)

**Only instances of types derived from std::exception should be thrown.**

If an object that inherits from std::exception is thrown, there's a guarantee that it serves to document the cause of an exception in an unified way. Also, "it makes your code easier to learn and re-use, because it matches established conventions with which

This means that only standard library exceptions or user-defined exceptions that inherit

Note that direct instances of std::exception are not to be thrown as they can not be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

{

};

{

};

{

}

{

}

{

}

{

}

{

}

{

}

{

public:

void F1()

void F2()

void F3()

void F4()

void F5()

void F6()

void F7()

F6();

 try {

}

{

}

277 of 510

// Implementation

// Implementation

class MyException : public std::logic\_error

throw - 1; // Non-compliant - integer literal thrown

throw nullptr; // Non-compliant - null-pointer-constant thrown

"Logic Error"}; // Compliant - std library exception thrown

 throw MyException{"Logic Error"}; // Compliant - user-defined type that // inherits from std::exception thrown

 std::logic\_error("Logic Error")); // Non-compliant - shared\_ptr does // not inherit from std::exception

// std::shared\_ptr<std::exception> type will not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw A(); // Non-compliant - user-defined type that does not inherit from

using std::logic\_error::logic\_error;

// std::exception thrown

throw std::make\_shared<std::exception>(

catch (std::exception& e) // An exception of

// be caught here

// Handle an exception

throw std::logic\_error{

<sup>56</sup> catch (std::shared\_ptr<std::exception>& e) // An exception of

• HIC++ v4.0 [\[9\]](#page-382-4): [15.1.1 Only use instances of std::exception for exceptions](http://www.codingstandard.com/rule/15-1-1-only-use-instances-of-stdexception-for-exceptions)

• C++ Core Guidelines [\[11\]](#page-382-6): [E.14: Use purpose-designed user-defined types as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

• Effective Java 2nd Edition [\[15\]](#page-382-15): [Item 60: Favor the use of standard exceptions](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

If an exception object of pointer type is thrown and that pointer refers to a dynamically created object, then it may be unclear which function is responsible for destroying it,

If an exception object of pointer type is thrown and that pointer refers to an automatic variable, it allows using a variable after its destruction, leading to undefined behavior.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>57</sup> // std::shared\_ptr<std::exception> <sup>58</sup> // type will be caught here, but

[exceptions \(not built-in types\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

and when. This may lead to memory leak.

**Rule A15-1-2 (required, implementation, automated)**

This ambiguity does not exist if a copy of the object is thrown.

<sup>15</sup> throw a1; // Compliant - copyable object thrown

<sup>1</sup> //% \$Id: A15-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**An exception object shall not be a pointer.**

<sup>60</sup> // std::logic\_error information

<sup>62</sup> // Handle an exception

<sup>59</sup> // unable to access

<sup>61</sup> {

<span id="page-277-0"></span><sup>63</sup> } <sup>64</sup> }

**See also**

**Rationale**

**Example**

<sup>3</sup> class A

<sup>9</sup> A a1; <sup>10</sup> A& a2 = a1; <sup>11</sup> A\* a3 = new A;

<sup>13</sup> if (i < 10)

278 of 510

<sup>4</sup> {

<sup>6</sup> };

<sup>8</sup> {

12

<sup>14</sup> {

<sup>16</sup> }

<sup>2</sup> #include <cstdint>

<sup>5</sup> // Implementation

<sup>7</sup> void Fn(std::int16\_t i)

{

}

{

}

{

}

{

}

{

}

<span id="page-278-0"></span> } }

 else {

**See also**

279 of 510

[object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

**switch statement.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

else if (i < 20)

else if (i < 30)

else if (i < 40)

else if (i < 50)

else if (i < 60)

throw A(); // Compliant - copyable object thrown

throw a2; // Compliant - copyable object thrown

throw & a1; // Non-compliant - pointer type thrown

throw a3; // Non-compliant - pointer type thrown

throw new A; // Non-compliant - pointer type thrown

**Rule M15-0-3 (required, implementation, automated)**

throw(\*a3); // Compliant - memory leak occurs, violates other rules

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-0-2 An exception object should not have pointer type.

• C++ Core Guidelines [\[11\]](#page-382-6): [E.13: Never throw while being the direct owner of an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

**Control shall not be transferred into a try or catch block using a goto or a**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M15-1-1 (required, implementation, automated)**

**Rule M15-1-2 (required, implementation, automated)**

**Rule M15-1-3 (required, implementation, automated)**

**Rule A15-1-3 (advisory, implementation, automated)**

**All thrown exceptions should be unique.**

not occur in any other place in the project

<sup>6</sup> static std::string ComposeMessage(const char\* file, <sup>7</sup> const char\* func, <sup>8</sup> std::int32\_t line,

**NULL shall not be thrown explicitly.**

**exception to be thrown.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**catch handler.**

**Rationale**

fulfilled:

**Example**

280 of 510

<sup>10</sup> {

 #include <iostream> #include <sstream> #include <stdexcept> #include <string>

<sup>11</sup> std::stringstream s;

**The assignment-expression of a throw statement shall not itself cause an**

**An empty throw (throw;) shall only be used in the compound statement of a**

Defining unique exceptions in the project significantly simplifies debug process.

An exception is considered to be unique if at least one of the following conditions is

• The error message (i.e. message itself, error code, etc.) of the exception does

• The type of the exception does not occur in any other place in the project

<sup>1</sup> //% \$Id: A15-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> const std::string& message) noexcept

<sup>12</sup> s << "(" << file << ", " << func << ":" << line << "): " << message;

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

return s.str();

throw std::logic\_error("Error");

throw std::invalid\_argument(

void F4() noexcept(false)

void F5() noexcept(false)

throw std::logic\_error(ComposeMessage(

catch (std::invalid\_argument& e)

throw std::logic\_error("Error"); // Non-compliant - both exception type and

throw std::logic\_error("f3(): preconditions were not met"); // Compliant -

"postconditions were not met")); // Compliant - error message is unique

std::cout << e.what() << '\n'; // Only f3() throws this type of

// function threw

// exception, it is easy to deduce which

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // error // message is // unique

// error message are not unique

"Error"); // Compliant - exception type is unique

}

{

}

{

}

{

}

{

}

{

}

{

 try {

}

{

}

281 of 510

 F1(); F2(); F3();

void F1()

// ...

void F2()

// ...

void F3()

// ...

// ...

// ...

 \_\_FILE\_\_, \_\_func\_\_, \_\_LINE\_\_,

void F6() noexcept

<sup>67</sup> std::cout << e.what() << '\n'; // f1() and f2() throw exactly the same <sup>68</sup> // exceptions, unable to deduce which

<sup>80</sup> std::cout << e.what() << '\n'; // Debugging process simplified, because <sup>81</sup> // of unique error message it is known

• Effective Java 2nd Edition [\[15\]](#page-382-15): [Item 63: Include failure-capture information in](http://jtechies.blogspot.com/2012/07/item-63-include-failure-capture.html)

**If a function exits with an exception, then before a throw, the function shall place all objects/resources that the function constructed in valid states or it**

If the only handler to dynamically allocated memory or system resource (e.g. file, lock, network connection or thread) goes out of scope due to throwing an exception, memory leak occurs. Memory leaks lead to performance degradation, security violations and

Allocated memory or system resource can be released by explicit call to resource deinitialization or memory deallocation function (such as operator delete), before each return/try/break/continue statement. However, this solution is error prone and difficult

The recommended way of releasing dynamically allocated objects and resources is to follow RAII ("'Resource Acquisition Is Initialization"') design pattern, also known as Scope-Bound Resource Management or "Constructor Acquires, Destructor Releases" (CADRe). It allows to bind the life cycle of the resource to the lifetime of a scope-bound object. It guarantees that resources are properly deinitialized and released when data

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>69</sup> // function threw

<sup>82</sup> // which function threw

**Rule A15-1-4 (required, implementation, partially automated)**

64

71

77

<sup>66</sup> {

<sup>70</sup> }

<sup>76</sup> }

<sup>79</sup> {

<span id="page-281-0"></span><sup>83</sup> } <sup>84</sup> }

**See also**

**Rationale**

software crashes.

flow reaches the end of the scope.

to maintain.

282 of 510

<sup>72</sup> try <sup>73</sup> {

<sup>74</sup> F4(); <sup>75</sup> F5();

<sup>65</sup> catch (std::logic\_error& e)

<sup>78</sup> catch (std::logic\_error& e)

[detail messages](http://jtechies.blogspot.com/2012/07/item-63-include-failure-capture.html)

**shall delete them.**

Examples of RAII design pattern that significantly simplifies releasing objects/resources on throwing an exception are C++ smart pointers: std::unique\_ptr

//% \$Id: A15-1-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

throw(\*e); // Non-compliant - fVeryBad() is not able to clean-up

 throw std::logic\_error("Logic Error 2"); // Non-compliant - exits from // fBad() without cleaning-up // allocated resources and // causes a memory leak

 throw std::runtime\_error("Runtime Error 3"); // Non-compliant - exits // from fBad() without // cleaning-up allocated // resources and causes a

delete x; // Deallocates claimed resource only in the end of fBad() scope

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// memory leak

std::logic\_error\* e = new std::logic\_error("Logic Error 1");

and std::shared\_ptr.

 #include <cstdint> #include <memory> #include <stdexcept>

 extern std::uint32\_t F1(); void FVeryBad() noexcept(false)

std::uint32\_t i = F1();

void FBad() noexcept(false)

std::uint32\_t i = F1();

// allocated memory

std::int32\_t\* x = new std::int32\_t(0);

**Example**

// ...

if (i < 10)

{

}

{

{

}

{

}

// ...

283 of 510

}

{

}

 // ... delete e;

// ...

if (i < 10)

else if (i < 20)

void FGood() noexcept(false)

std::uint32\_t i = F1();

std::int32\_t\* y = new std::int32\_t(0);

 delete y; // Deletes allocated resource before throwing an exception throw std::logic\_error("Logic Error 4"); // Compliant - deleting y // variable before exception // leaves the fGood() scope

 delete y; // Deletes allocated resource before throwing an exception throw std::runtime\_error("Runtime Error 5"); // Compliant - deleting y

delete y; // Deletes allocated resource before throwing an exception

delete y; // Deallocates claimed resource also in the end of fGood() scope

std::unique\_ptr<std::int32\_t> z = std::make\_unique<std::int32\_t>(0);

 throw std::logic\_error("Logic Error 6"); // Compliant - leaving the // fBest() scope causes // deallocation of all

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // variable before // exception leaves the

// fGood() scope

// again, difficult to maintain

// fGood() scope

// automatic variables, unique\_ptrs, too

 "Invalid Argument 1"); // Compliant - deleting // y variable before // exception leaves the

throw std::invalid\_argument(

void FBest() noexcept(false)

std::uint32\_t i = F1();

{

{

}

{

}

{

}

// ...

// ...

if (i < 10)

}

{

{

}

284 of 510

// ...

if (i < 10)

else if (i < 20)

else if (i < 30)

 throw std::runtime\_error("Runtime Error 3"); // Compliant - leaving the // fBest() scope causes // deallocation of all // automatic variables, // unique\_ptrs, too

 "Invalid Argument 2"); // Compliant - leaving the fBest() scope // causes deallocation of all automatic

 throw std::logic\_error("Logic Error 7"); // Compliant - leaving the // fBest2() scope causes a1 // variable deallocation

 throw std::runtime\_error("Runtime Error 4"); // Compliant - leaving the // fBest2() scope causes

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// automatically

// variables, unique\_ptrs,

else if (i < 20)

else if (i < 30)

// too

// ...

public:

{

}

private:

// ...

if (i < 10)

else if (i < 20)

};

{

{

}

{

285 of 510

~CRaii()

 delete x; x = nullptr;

std::int32\_t\* x;

void FBest2() noexcept(false)

std::uint32\_t i = F1();

CRaii a1(new std::int32\_t(10));

throw std::invalid\_argument(

// z is deallocated automatically here, too

class CRaii // Simple class that follows RAII pattern

CRaii(std::int32\_t\* pointer) noexcept : x(pointer) {}

{

}

{

}

}

{

<sup>149</sup> // a1 variable <sup>150</sup> // deallocation <sup>151</sup> // automatically

<sup>156</sup> "Invalid Argument 3"); // Compliant - leaving the fBest2() scope

• SEI CERT C++ [\[10\]](#page-382-5): [ERR57-CPP. Do not leak resources when handling](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR57-CPP.+Do+not+leak+resources+when+handling+exceptions)

An execution boundary is the delimitation between code compiled by differing compilers, including different versions of a compiler produced by the same vendor. For instance, a function may be declared in a header file but defined in a library that is loaded at runtime. The execution boundary is between the call site in the executable and the function implementation in the library. Such boundaries are also called ABI (application binary interface) boundaries because they relate to the interoperability of

Throwing an exception across an execution boundary requires that both sides of the execution boundary use the same ABI for exception handling, which may be difficult to

If it can be ensured that the execution boundaries use the same ABI for exception handling routines on both sides, then throwing an exception across these execution

• SEI CERT C++ [\[10\]](#page-382-5): [ERR59-CPP. Do not throw an exception across execution](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR59-CPP.+Do+not+throw+an+exception+across+execution+boundaries)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<sup>157</sup> // causes a1 variable deallocation

• C++ Core Guidelines [\[11\]](#page-382-6): [E.6: Use RAII to prevent leaks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-raii)

**Rule A15-1-5 (required, implementation, non-automated)**

**Exceptions shall not be thrown across execution boundaries.**

<sup>152</sup> }

<sup>154</sup> {

<sup>159</sup> }

<sup>161</sup> // ...

**See also**

**Rationale**

ensure.

**Exception**

**See also**

286 of 510

application binaries.

boundaries is allowed.

[boundaries](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR59-CPP.+Do+not+throw+an+exception+across+execution+boundaries)

[exceptions](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR57-CPP.+Do+not+leak+resources+when+handling+exceptions)

160

<sup>163</sup> }

<sup>153</sup> else if (i < 30)

<sup>155</sup> throw std::invalid\_argument(

<sup>158</sup> // automatically

<span id="page-285-0"></span><sup>162</sup> // a1 is deallocated automatically here, too

<span id="page-286-0"></span>**6.15.2 Constructors and destructors**

**startup.**

**Rationale**

**Example**

class A

{

}

{

}

{

 try {

}

 { } }

private:

287 of 510

};

// ...

// ...

std::int32\_t x;

public:

// ...

// ...

{

 #include <cstdint> #include <stdexcept>

A() noexcept : x(0)

explicit A(std::int32\_t n) : x(n)

throw std::runtime\_error("Unexpected error");

throw std::runtime\_error("Error");

catch (std::exception& e)

A(std::int32\_t i, std::int32\_t j) noexcept : x(i + j)

**Rule A15-2-1 (required, implementation, automated)**

**Constructors that are not noexcept shall not be invoked before program**

Before the program starts executing the body of main function, it is in a start-up phase, constructing and initializing static objects. There is nowhere an exception handler can be placed to catch exceptions thrown during this phase, so if an exception is thrown it

Such errors may be more difficult to find because an error message can not be logged,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

leads to the program being terminated in an implementation-defined manner.

due to lack of exception handling mechanism during static initialization.

//% \$Id: A15-2-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

 static A a1; // Compliant - default constructor of type A is noexcept static A a2(5); // Non-compliant - constructor of type A throws, and the

static A a3(5, 10); // Compliant - constructor of type A is noexcept, it

• SEI CERT C++ [\[10\]](#page-382-5): [ERR51-CPP. Handle all exceptions.](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR58-CPP.+Handle+all+exceptions+thrown+before+main%28%29+begins+executing)

**Rule A15-2-2 (required, implementation, partially automated)**

**If a constructor is not noexcept and the constructor cannot finish object initialization, then it shall deallocate the object's resources and it shall**

Leaving the constructor with invalid object state leads to undefined behavior.

//% \$Id: A15-2-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 : a1(new A), a2(new A) // Non-compliant - if a2 memory allocation // fails, a1 will never be deallocated

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// handles exceptions internally

int main(int, char\*\*)

// program code

// Handle exceptions

**throw an exception.**

catch (...)

return 0;

**See also**

**Rationale**

**Example**

class A

public:

class C1

 public: C1()

{

288 of 510

{

};

{

 #include <fstream> #include <stdexcept>

A() = default;

noexcept(false)

{

 try {

}

{

}

<span id="page-287-0"></span>}

// exception will not be caught by the handler in main function

 noexcept : a1(pA1), a2(pA2) // Compliant - memory allocated outside of C1 // constructor, and no exceptions can be thrown

a2 = new A; // If memory allocation for a2 fails, catch-block will

throw; // Non-compliant - whenever a2 allocation throws an

C3() noexcept(false) : a1(nullptr), a2(nullptr), file("./filename.txt")

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw std::runtime\_error("Could not open file.");

// exception, a1 will never be deallocated

C2() noexcept(false) : a1(nullptr), a2(nullptr)

}

 { }

 private: A\* a1; A\* a2;

class C2

public:

 try {

}

{

 } }

 private: A\* a1; A\* a2;

class C3

public:

 try {

{

 } }

289 of 510

 a1 = new A; a2 = new A;

if (!file.good())

catch (std::exception& e)

{

};

{

a1 = new A;

// deallocate a1

catch (std::exception& e)

{

};

{

C1(A\* pA1, A\* pA2)

throw; // Compliant - all resources are deallocated before the

// Does not need to check preconditions here - x and y initialized with

y); // Compliant - if constructor failed to create a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// valid object, then throw an exception

std::int32\_t y) noexcept(false)

"Preconditions of class C4 were not met");

"Preconditions of class C4 were not met");

 std::int32\_t x; // Acceptable range: <0; 1000> std::int32\_t y; // Acceptable range: <0; 1000>

// constructor exits with an exception

{

 } }

 private: A\* a1; A\* a2;

class C4

public:

{

}

{

}

{

{

}

{

 } }

private:

290 of 510

};

};

{

 delete a1; a1 = nullptr; delete a2; a2 = nullptr; file.close();

std::ofstream file;

C4() : x(0), y(0)

// correct values

CheckPreconditions(x,

if (x < 0 || x > 1000)

C4(std::int32\_t first, std::int32\_t second)

static void CheckPreconditions(std::int32\_t x,

noexcept(false) : x(first), y(second)

throw std::invalid\_argument(

throw std::invalid\_argument(

else if (y < 0 || y > 1000)

• C++ Core Guidelines [\[11\]](#page-382-6): [C.42: If a constructor cannot construct a valid object,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

**See also**

**Rationale**

**Example**

6

<sup>9</sup> {

<sup>11</sup> }; 12

15

22

<sup>17</sup> {

<sup>18</sup> try <sup>19</sup> {

<sup>21</sup> }

291 of 510

 #include <cstdint> #include <iostream> #include <stdexcept> #include <memory>

<sup>7</sup> /// @checkedException

<sup>10</sup> // Implementation

<sup>20</sup> Send(data);

<sup>23</sup> catch (CommunicationError& e)

<sup>8</sup> class CommunicationError : public std::exception

<sup>13</sup> /// @throw CommunicationError Exceptional communication errors

<sup>14</sup> extern void Send(std::uint8\_t\* buffer) noexcept(false);

<sup>16</sup> void SendData1(std::uint8\_t\* data) noexcept(false)

[throw an exception](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

<span id="page-290-0"></span>**6.15.3 Handling an exception**

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rule M15-3-1 (required, implementation, automated)**

**Rule A15-3-2 (required, implementation, non-automated)**

**actions can be taken, otherwise it shall be propagated.**

**Exceptions shall be raised only after start-up and before termination.**

**If a function throws an exception, it shall be handled when meaningful**

<sup>1</sup> //% \$Id: A15-3-2.cpp 309502 2018-02-28 09:17:39Z michal.szczepankiewicz \$

Provide exception handlers only for functions that actually are able to take recovery or cleanup actions. Implementing meaningless exception handlers that only re-throw caught exception results in an implementation that is inefficient and difficult to maintain.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

{

 } }

{

 try {

}

{

 } }

 // ... try {

}

{

 } }

 try {

}

{

292 of 510

{

{

Send(data);

BufferClean();

void F1() noexcept

 extern void BusRestart() noexcept; extern void BufferClean() noexcept;

catch (CommunicationError& e)

std::uint8\_t\* buffer = nullptr;

catch (CommunicationError& e)

catch (CommunicationError& e)

void SendData3(std::uint8\_t\* data) noexcept

SendData2(buffer);

BusRestart();

Send(data);

 BufferClean(); BusRestart();

// fully handled

void SendData2(std::uint8\_t\* data) noexcept(false)

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

// Compliant - including SendData2() exception handler, exception is now

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw; // Compliant - exception is partially handled and re-thrown

throw; // Non-compliant - exception is not handled, just re-thrown

// Compliant - exception is fully handled

return std::make\_unique<A[]>(999999999999999999);

//because nothing meaningful can be done here

//because nothing meaningful can be done here

 } } 

{

 }; 

{

 } 

{

 } 

{

 } 

{

 try {

}

{

}

return 0;

**See also**

293 of 510

• none

<span id="page-292-0"></span>}

struct A

std::uint32\_t x;

std::unique\_ptr<A[]> Func1()

std::unique\_ptr<A[]> Func2()

std::unique\_ptr<A[]> Func3()

extern void Cleanup() noexcept;

catch (const std::exception& ex)

 //catches std::bad\_alloc here and //terminates the application

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

return Func1();

return Func2();

int main(void)

Func3();

 //gracefully Cleanup();

//rather throws std::bad\_alloc

//does not catch std::bad\_alloc

//does not catch std::bad\_alloc

**Rule A15-3-3 (required, implementation, partially-automated)**

**otherwise unhandled exceptions.**

terminates in a consistent manner.

<sup>5</sup> class ExtLibraryBaseException {};

<sup>13</sup> catch (std::runtime\_error& e)

<sup>15</sup> // Handle runtime errors

<sup>17</sup> catch (std::logic\_error& e)

<sup>19</sup> // Handle logic errors

<sup>26</sup> catch (std::exception& e)

<sup>21</sup> catch (ExtLibraryBaseException &e)

<sup>24</sup> // from an external library

<sup>23</sup> // Handle all expected exceptions

<sup>28</sup> // Handle all expected exceptions

<sup>7</sup> int MainGood(int, char\*\*) // Compliant

**Rationale**

**Example**

3

6

<sup>8</sup> {

<sup>9</sup> try <sup>10</sup> {

<sup>12</sup> }

<sup>14</sup> {

<sup>16</sup> }

<sup>18</sup> {

<sup>20</sup> }

<sup>22</sup> {

<sup>25</sup> }

<sup>27</sup> {

<sup>29</sup> }

<sup>31</sup> {

<sup>30</sup> catch (...)

294 of 510

<sup>2</sup> #include <stdexcept>

<sup>11</sup> // program code

**Main function and a task main function shall catch at least: base class exceptions from all third-party libraries used, std::exception and all**

If a program throws an unhandled exception in main function, as well as in init thread function, the program terminates in an implementation-defined manner. In particular, it is implementation-defined whether the call stack is unwound, before termination, so the destructors of any automatic objects may or may not be executed. By enforcing the provision of a "last-ditch catch-all", the developer can ensure that the program

Exceptions hierarchy from external libraries may be completely separate from C++ Standard Library std::exception. Handling such base exception classes separately

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

may provide some additional information about application termination causes.

<sup>1</sup> //% \$Id: A15-3-3.cpp 309502 2018-02-28 09:17:39Z michal.szczepankiewicz \$

<sup>4</sup> //base exception class from external library that is used

// Handle all unexpected exceptions

 int MainBad(int, char\*\*) // Non-compliant - neither unexpected exceptions // nor external libraries exceptions are caught

}

return 0;

// program code

catch (std::runtime\_error& e)

// Handle runtime errors

catch (std::logic\_error& e)

// Handle logic errors

catch (std::exception& e)

// Handle all expected exceptions

void ThreadMainGood() // Compliant

catch (ExtLibraryBaseException &e)

// from an external library

catch (std::exception& e)

// Handle all expected exceptions

// Handle all expected exception

// Handle all unexpected exception

 void ThreadMainBad() // Non-compliant - neither unexpected exceptions // nor external libraries exceptions are caught

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}

{

 try {

}

{

}

{

}

{

}

return 0;

// thread code

}

{

 try {

}

{

}

{

}

{

 } } 

{

295 of 510

catch (...)

<sup>83</sup> try <sup>84</sup> {

<sup>86</sup> }

<sup>88</sup> {

<sup>90</sup> }

**See also**

**Rationale**

**Example**

<sup>6</sup> {

<sup>7</sup> try <sup>8</sup> {

<sup>11</sup> }

12

<sup>10</sup> // ...

<sup>13</sup> // ...

296 of 510

<sup>2</sup> #include <stdexcept> <sup>3</sup> #include <thread>

<sup>5</sup> void F1() noexcept(false)

<sup>9</sup> std::int32\_t ret = Fn();

<sup>14</sup> catch (...) // Compliant

code that is difficult to maintain.

91

<sup>93</sup> }

<sup>85</sup> // thread code

<sup>87</sup> catch (std::exception& e)

<sup>89</sup> // Handle all expected exceptions

catch all otherwise unhandled exceptions.

• SEI CERT C++ [\[10\]](#page-382-5): [ERR51-CPP. Handle all exceptions](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR51-CPP.+Handle+all+exceptions)

**Rule A15-3-4 (required, implementation, non-automated)**

**exceptions not according to AUTOSAR C++14 guidelines.**

• Effective Java 2nd Edition [\[15\]](#page-382-15): [Item 65: Don't ignore exceptions](http://jtechies.blogspot.com/2012/07/item-65-dont-ignore-exceptions.html)

**Catch-all (ellipsis and std::exception) handlers shall be used only in (a) main, (b) task main functions, (c) in functions that are supposed to isolate independent components and (d) when calling third-party code that uses**

Catching an exception through catch-all handlers does not provide any detailed information about caught exception. This does not allow to take meaningful actions to recover from an exception other than to re-throw it. This is inefficient and results in

<sup>1</sup> //% \$Id: A15-3-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>4</sup> extern std::int32\_t Fn(); // Prototype of external third-party library function

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-295-0"></span><sup>92</sup> // Uncaught unexpected exception will cause an immediate program termination

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-3-2 There should be at least one exception handler to

{

 } }

{

}

{

}

{

}

 } }

 try {

}

{

 } }

 try {

}

{

{

F2();

throw;

F3();

297 of 510

{

 else {

{

void F2() noexcept(false)

throw std::underflow\_error("Error");

throw std::overflow\_error("Error");

throw std::range\_error("Error");

std::int32\_t ret =

else if (ret < 20)

else if (ret < 30)

void F3() noexcept(false)

// Nothing to do

void F4() noexcept(false)

if (ret < 10)

// ...

// Handle all unexpected exceptions from fn() function

Fn(); // Non-compliant - can not be sure whether fn() throws or not

 catch (std::exception& e) // Non-compliant - caught exception is too // general, no information which error occured

catch (...) // Non-compliant - no information about the exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// Nothing to do

class ExecutionManager

 ExecutionManager() = default; void Execute() noexcept(false)

catch (...) // Compliant

void ThreadMain() noexcept

catch (...) // Compliant

int main(int, char\*\*)

catch (std::exception& e) // Compliant

// Handle all unexpected exceptions

catch (std::exception& e) // Compliant

// Handle all unexpected exceptions

ExecutionManager execManager;

std::thread t(&ThreadMain);

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

execManager.Execute();

// Handle all expected exceptions

// Handle all expected exceptions

throw;

 } }

{

public:

 try {

}

{

}

{

 } } };

 try {

}

{

}

{

 } }

 try {

// ...

298 of 510

{

F3();

// ...

{

F3();

// ...

{

<sup>117</sup> // ... <sup>118</sup> F4();

<sup>122</sup> catch (std::exception& e) // Compliant

<sup>128</sup> // Handle all unexpected exceptions

**Rule M15-3-3 (required, implementation, automated)**

**Rule M15-3-4 (required, implementation, automated)**

**Rule A15-3-5 (required, implementation, automated)**

**Handlers of a function-try-block implementation of a class constructor or destructor shall not reference non-static members from this class or its**

**Each exception explicitly thrown in the code shall have a handler of a**

**A class type exception shall be caught by reference or const reference.**

If a class type exception object is caught by value, slicing occurs. That is, if the exception object is of a derived class and is caught as the base, only the base class's functions (including virtual functions) can be called. Also, any additional member data in the derived class cannot be accessed. If the exception is caught by reference or

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**compatible type in all call paths that could lead to that point.**

<sup>124</sup> // Handle all expected exceptions

<sup>126</sup> catch (...) // Compliant

<sup>119</sup> }

<sup>123</sup> {

<sup>125</sup> }

<sup>127</sup> {

<sup>129</sup> }

<span id="page-298-0"></span><sup>131</sup> return 0;

**See also**

• none

**bases.**

**Rationale**

**Example**

299 of 510

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

const reference, slicing does not occur.

130

<sup>132</sup> }

<sup>121</sup> // ...

120

//% \$Id: A15-3-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

catch (const std::logic\_error& e) // Compliant - caught by const reference

std::cout << e.what() << "\n"; // "Error" or "Exception error message"

e) // Non-compliant - derived types will be caught as the base type

 << "\n"; // Will always call what() method from std::runtime\_error throw e; // The exception re-thrown is of the std::runtime\_error type,

• SEI CERT C++ [\[10\]](#page-382-5): [ERR61-CPP. Catch exceptions by lvalue reference](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR61-CPP.+Catch+exceptions+by+lvalue+reference)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-3-5 A class type exception shall always be caught by

catch (std::runtime\_error& e) // Compliant - caught by reference

throw e; // The exception re-thrown is of its original type

 #include <iostream> #include <stdexcept>

{

public:

{

 } };

{

void Fn()

// ...

// ...

 try {

}

{

}

{

}

{

<span id="page-299-0"></span> } }

**See also**

300 of 510

catch (

std::cout

class Exception : public std::runtime\_error

using std::runtime\_error::runtime\_error;

return "Exception error message";

throw std::runtime\_error("Error");

// will be printed, depending upon the

// not the original exception type

// actual type of thrown object

throw Exception("Error");

// Handle exception

std::runtime\_error

<< e.what()

reference.

const char\* what() const noexcept(true) override

• C++ Core Guidelines [\[11\]](#page-382-6): [E.15: Catch exceptions from a hierarchy by reference](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

**Where multiple handlers are provided in a single try-catch statement or function-try-block for a derived class and some or all of its bases, the**

**Where multiple handlers are provided in a single try-catch statement or**

This feature was deprecated in the 2011 C++ Language Standard (See: [Deprecating](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html)

1. Run-time checking: Exception specifications are checked at runtime, so the program does not guarantee that all exceptions will be handled. The run-time

2. Run-time overhead: Run-time checking requires the compiler to produce

3. Unusable in generic code: It is not possible to know what types of exceptions may be thrown from templates arguments operations, so a precise exception

In place of dynamic exception-specification, use noexcept specification that allows to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**function-try-block, any ellipsis (catch-all) handler shall occur last.**

**Rule M15-3-6 (required, implementation, automated)**

**handlers shall be ordered most-derived to base class.**

**Rule M15-3-7 (required, implementation, automated)**

**Rule A15-4-1 (required, implementation, automated) Dynamic exception-specification shall not be used.**

Main issues with dynamic exception specifications are:

failure mode does not lend itself to recovery.

additional code that hampers optimizations.

declare whether a function throws or does not throw exceptions.

specification cannot be written.

Note: std::unexpected\_handler shall not be used.

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

[Exception Specifications\)](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html).

**Rationale**

**Example**

301 of 510

<span id="page-300-0"></span>**6.15.4 Exception specifications**

<sup>1</sup> //% \$Id: A15-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>5</sup> void F2() throw(); // Non-compliant - dynamic exception-specification is

<sup>11</sup> ...); // Non-compliant - dynamic exception-specification is deprecated

• open-std.org [\[18\]](#page-382-11): [open std Deprecating Exception Specifications](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html)

**If a function is declared to be noexcept, noexcept(true) or noexcept(<true**

If a function declared to be noexcept, noexcept(true) or noexcept(true condition) throws an exception, then std::terminate() is called immediately. It is implementation-defined

To ensure that the rule is not violated, if function's noexcept specification can not be

• C++ Core Guidelines [\[11\]](#page-382-6): [E.12: Use noexcept when exiting a function because](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

<sup>3</sup> void F1() noexcept; // Compliant - note that noexcept is the same as

<sup>8</sup> void F4() throw(std::runtime\_error); // Non-compliant - dynamic

<sup>2</sup> #include <stdexcept>

<sup>10</sup> void F5() throw(

**See also**

**Rationale**

**Example**

<sup>3</sup> // library.h

<sup>8</sup> // ...

302 of 510

<sup>7</sup> {

<sup>12</sup> }

<sup>2</sup> #include <stdexcept>

<sup>4</sup> void LibraryFunc(); <sup>5</sup> // project.cpp <sup>6</sup> void F1() noexcept

<sup>13</sup> void F2() noexcept(true)

<span id="page-301-0"></span><sup>12</sup> template <class T>

<sup>4</sup> // noexcept(true)

<sup>9</sup> // exception-specification is deprecated

<sup>7</sup> void F3() noexcept(false); // Compliant

<sup>13</sup> void F6() noexcept(noexcept(T())); // Compliant

[of a throw is impossible or unacceptable](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

• mill22: [A Pragmatic Look at Exception Specifications](http://www.gotw.ca/publications/mill22.htm)

**Rule A15-4-2 (required, implementation, automated)**

**condition>), then it shall not exit with an exception.**

determined, then always declare it to be noexcept(false).

whether the call stack is unwound before std::terminate() is called.

<sup>1</sup> //% \$Id: A15-4-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> throw std::runtime\_error("Error"); // Non-compliant - f1 declared to be <sup>10</sup> // noexcept, but exits with exception. <sup>11</sup> // This leads to std::terminate() call

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>6</sup> // deprecated

<sup>14</sup> {

<sup>15</sup> try <sup>16</sup> {

<sup>20</sup> }

<sup>22</sup> {

<sup>24</sup> } <sup>25</sup> }

<sup>28</sup> // ...

<sup>27</sup> {

<sup>30</sup> }

<sup>33</sup> {

<span id="page-302-0"></span><sup>35</sup> }

<sup>17</sup> // ...

<sup>18</sup> throw std::runtime\_error(

<sup>21</sup> catch (std::runtime\_error& e)

of the indicated type(s).

<sup>23</sup> // Handle runtime error

<sup>26</sup> void F3() noexcept(false)

<sup>31</sup> void F4() noexcept(

<sup>34</sup> LibraryFunc();

implicitly.

[std::terminate](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

[the program.](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR50-CPP.+Do+not+abruptly+terminate+the+program)

**function and an overrider.**

**See also**

**Rationale**

303 of 510

<sup>19</sup> "Error"); // Compliant - exception will not leave f2

<sup>32</sup> false) // Compliant - no information whether library\_func() throws or not

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-5-2: Where a function's declaration includes an exception-specification, the function shall only be capable of throwing exceptions

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-5-3: The terminate() function shall not be called

• HIC++ v4.0 [\[9\]](#page-382-4): 15.3.2: [Ensure that a program does not result in a call to](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): ERR50-CPP: [Do not abruptly terminate](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR50-CPP.+Do+not+abruptly+terminate+the+program)

**The noexcept specification of a function shall either be identical across all translation units, or identical or more restrictive between a virtual member**

Declarations of the same function, even in different translation units, have to specify the same noexcept specification. Overriding functions have to specify the same or a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

stricter noexcept specification than the base class function which they override.

<sup>29</sup> throw std::runtime\_error("Error"); // Compliant

**Rule A15-4-3 (required, implementation, automated)**

Note that in many cases, a violation of this rule will lead to a compilation error. This is not guaranteed, however, in particular when function declarations appear in separate

//% \$Id: A15-4-3.cpp 317753 2018-04-27 07:44:02Z jan.babst \$

void Fn() noexcept(false) // Non-compliant - different exception specifier

// void A::F() noexcept(false) // Non-compliant - different exception specifier

// void A::G() noexcept // Non-compliant - different exception specifier than

// void V1() noexcept(false) override // Non-compliant - less restrictive

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

translation units.

void Fn() noexcept;

// #include <f1.hpp>

// Implementation

// #include <f1.hpp>

// Implementation

void F() noexcept;

// than in declaration

// Implementation

// Implementation

// Implementation

// in declaration

class B : public A

void G() noexcept(false);

virtual void V1() noexcept = 0;

void A::F() noexcept // Compliant

virtual void V2() noexcept(false) = 0;

void A::G() noexcept(false) // Compliant

void V1() noexcept override // Compliant

// exception specifier in derived method, non-compilable

void Fn() noexcept // Compliant

**Example**

// f1.hpp

// f1.cpp

// f2.cpp

{

 } 

{

 } 

{

};

{

}

{

}

{

public:

304 of 510

{

class A

public:

<sup>48</sup> void V2() noexcept override // Compliant - stricter noexcept specification

shall be declared with the same set of type-ids.

**Rule A15-4-4 (required, implementation, automated)**

specify its behavior using noexcept(<condition>) specifier.

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-4-1: If a function is declared with an exceptionspecification, then all declarations of the same function (in other translation units)

**A declaration of non-throwing function shall contain noexcept specification.**

Noexcept specification is a method for a programmer to inform the compiler whether or not a function should throw exceptions. The compiler can use this information to enable certain optimizations on non-throwing functions as well as enable the noexcept operator, which can check at compile time if a particular expression is declared to throw

Noexcept specification is also a method to inform other programmers that a function

A non-throwing function needs to declare noexcept specifier. A function that may or may not throw exceptions depending on a template argument, needs to explicitly

Note that it is assumed that a function which does not contain explicit noexcept specification throws exceptions, similarly to functions that declare noexcept(false)

<sup>1</sup> //% \$Id: A15-4-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 void F2() noexcept; // Compliant - f2 does not throw exceptions void F3() noexcept(true); // Compliant - f3 does not throw exceptions void F4() noexcept(false); // Compliant - f4 declares to throw exceptions void F5() noexcept // Compliant - f5 does not throw exceptions

<sup>4</sup> void F1(); // Compliant - f1, without noexcept specification, declares to throw

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>47</sup> }

<sup>49</sup> {

<span id="page-304-0"></span><sup>51</sup> } <sup>52</sup> };

**See also**

**Rationale**

any exceptions.

specifier.

**Example**

<sup>10</sup> {

<sup>11</sup> try <sup>12</sup> {

305 of 510

<sup>2</sup> #include <iostream> <sup>3</sup> #include <stdexcept>

does not throw any exceptions.

<sup>5</sup> // exceptions implicitly

<sup>50</sup> // Implementation

F1(); // Exception handling needed, f1 has no noexcept specification

F2(); // Exception handling not needed, f2 is noexcept

F3(); // Exception handling not needed, f3 is noexcept(true)

F4(); // Exception handling needed, f4 is noexcept(false)

 void F6() noexcept(noexcept(T())); // Compliant - function f6() may be // noexcept(true) or noexcept(false) // depending on constructor of class T

A() noexcept(noexcept(T())) // Compliant - constructor of class A may be

true) // Compliant - constructor of class C1 does not throw exceptions

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

C2() // Compliant - constructor of class C2 throws exceptions

// noexcept(true) or noexcept(false) depending on

}

{

}

 try {

}

{

 } }

class A

 { } };

{

class C1

 public: C1() noexcept(

 { } // ...

class C2

public:

306 of 510

 { }

};

{

public:

{

catch (std::exception& e)

// Handle exceptions

catch (std::exception& e)

// Handle exceptions

// constructor of class T

template <class T>

template <class T>

<sup>64</sup> // ...

<sup>66</sup> void F7() noexcept // Compliant - f7 does not throw exceptions

**Rule A15-4-5 (required, implementation, automated)**

**function declarations and for all its overriders.**

based on Java exception handling mechanism.

and not listed by f in the function comment.

<sup>6</sup> class CommunicationError : public std::exception

 std::cout << noexcept(A<C1>()) << '\n'; // prints '1' - constructor of // A<C1> class is noexcept(true) // because constructor of C1 class // is declared to be noexcept(true) std::cout << noexcept(A<C2>()) << '\n'; // prints '0' - constructor of // A<C2> class is noexcept(false) // because constructor of C2 class

<span id="page-306-0"></span><sup>75</sup> // has no noexcept specifier

**Checked exceptions that could be thrown from a function shall be specified**

In C++ language, all exceptions are unchecked, because the compiler does not force to either handle the exception or specify it. Because dynamic-exception specification is obsolete and error prone, an alternative mechanism of specifying checked exceptions using C++ comments along with function declarations is used. It is a concept that is

When analyzing a given function f, a static code analysis needs to analyze functions invoked by f and analyze if they throw any checked exceptions that are not caught by f

Within generic code, it is not generally possible to know what types of exceptions may be thrown from operations on template arguments, so a precise exception specification

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

cannot be written. Therefore, this rule does not apply for templates.

<sup>1</sup> //% \$Id: A15-4-5.cpp 309502 2018-02-28 09:17:39Z michal.szczepankiewicz \$

**together with the function declaration and they shall be identical in all**

<sup>65</sup> };

<sup>67</sup> {

<sup>76</sup> }

**See also**

**Rationale**

**Exception**

**Example**

307 of 510

4

<sup>7</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>5</sup> /// @checkedException

• none

// Implementation

/// @checkedException

// Implementation

/// @checkedException

// Implementation

/// @throw BusError Bus error

throw CommunicationError();

throw Timeout("Timeout reached");

/// @throw CommunicationError Communication error

throw BusError();

std::uint8\_t\* buffer,

throw CommunicationError();

throw Timeout("Timeout reached");

class MemoryPartitioningError : std::exception

/// @throw CommunicationError Communication error

std::uint8\_t\* buffer,

class BusError : public CommunicationError

class Timeout : public std::runtime\_error

using std::runtime\_error::runtime\_error;

/// @throw CommunicationError Communication error

// specified

 std::uint8\_t bufferLength) noexcept(false) // Compliant - All and only // those checked exceptions // that can be thrown are

 std::uint8\_t bufferLength) noexcept(false) // Non-compliant - checked // exceptions that can be // thrown are missing from

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// specification

/// @throw Timeout On send timeout exception

};

{

};

{

};

{

}

{

}

{

};

public:

void Send1(

// ...

// ...

// ...

// ...

void Send2(

// ...

// ...

// ...

308 of 510

// Implementation

<sup>59</sup> /// @throw BusError Bus error

<sup>70</sup> throw CommunicationError();

<sup>72</sup> throw Timeout("Timeout reached");

<sup>62</sup> /// from being sent.

<sup>64</sup> std::uint8\_t\* buffer,

<sup>63</sup> void Send3(

<sup>69</sup> // ...

<sup>71</sup> // ...

<sup>73</sup> // ...

**See also**

**Rationale**

309 of 510

[method](http://jtechies.blogspot.com/2012/07/item-62-document-all-exceptions-thrown.html)

<span id="page-308-0"></span>**6.15.5 Special functions**

**these functions as appropriate.**

guarantees if these are not noexcept.

<sup>68</sup> {

<sup>74</sup> }

<sup>60</sup> /// @throw Timeout On send timeout exception

<sup>61</sup> /// @throw MemoryPartitioningError Memory partitioning error prevents message

<sup>65</sup> std::uint8\_t bufferLength) noexcept(false) // Non-compliant - additional <sup>66</sup> // checked exceptions are

• Effective Java 2nd Edition [\[15\]](#page-382-15): [Item 62: Document all exceptions thrown by each](http://jtechies.blogspot.com/2012/07/item-62-document-all-exceptions-thrown.html)

<sup>67</sup> // specified

**Rule A15-5-1 (required, implementation, automated)**

will terminate in an implementation-defined manner.

**All user-provided class destructors, deallocation functions, move**

**constructors, move assignment operators and swap functions shall not exit with an exception. A noexcept exception specification shall be added to**

When an exception is thrown, the call stack is unwound up to the point where the exception is to be handled. The destructors for all automatic objects declared between the point where the exception is thrown and where it is to be handled will be invoked. If one of these destructors or delete operators exits with an exception, then the program

Move constructors and move assignment operators are usually expected to be nonthrowing. If they throw exceptions, strong exception safety cannot be guaranteed,

Note that some operations in the standard library statically check the noexcept specification of the move constructors and move assignment operators of parameter types. They may choose less efficient algorithms or provide fewer exception safety

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

because the original type values could be already modified or partially modified.

The standard-library containers and algorithms will not work correctly if swapping of two elements exits with an exception. A non-throwing swap function is also an important basic tool to implement the strong exception safety guarantee in a copy assignment

Note that it is acceptable for a destructor or deallocation function to throw an exception

Note that deallocation functions are declared noexcept by default. A destructor is declared as noexcept by default unless a destructor of any base class or member is potentially-throwing. Using a base class or member with a potentially-throwing destructor is a violation of this rule. The respective base class or member destructor must be fixed in order to comply to this rule. The intention of this rule is that the implementation of a user-provided destructor is ensured to not exit with an exception. Only then, the default noexcept specification added implicitly to the user-provided destructor is correct. It may be explicitly restated as noexcept for documentation

The compiler also adds a noexcept specification implicitly for any defaulted special member function. This noexcept specification depends on the noexcept specification of the member and base class operations that the defaulted special member function will call implicitly. It is therefore not required to default a special member function *only* to add the noexcept specification. Reasons to default a special member function exist

Generic move constructors, generic move assignment operators, and generic swap functions may have noexcept specifications which depend on type properties of the

<sup>10</sup> // Compliant - move constructor is non-throwing and declared to be noexcept

<sup>13</sup> // Compliant - move assignment operator is non-throwing and declared to be

<sup>17</sup> // Compliant - destructor is non-throwing and declared to be noexcept by

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

that is handled within this function, for example within a try-catch block.

independently from this rule, for example due to [A12-0-1.](#page-200-1)

<sup>1</sup> //% \$Id: A15-5-1.cpp 309720 2018-03-01 14:05:17Z jan.babst \$

<sup>15</sup> C1& operator=(C1&& rhs) noexcept { return \*this; }

operator (see [A12-8-2\)](#page-220-0).

purposes.

**Exception**

**Example**

<sup>5</sup> class C1

<sup>7</sup> public:

4

9

12

16

<sup>6</sup> {

template parameters.

<sup>2</sup> #include <stdexcept> <sup>3</sup> #include <type\_traits>

<sup>8</sup> C1() = default;

<sup>14</sup> // noexcept

<sup>18</sup> // default

310 of 510

<sup>11</sup> C1(C1&& rhs) noexcept {}

C1& rhs) noexcept // Compliant - swap function is non-throwing and

// Compliant - move constructor is non-throwing and declared to be noexcept

"Error"); // Exception will not escape this function

"Error"); // Exception will not escape this function

// Compliant - destructor is non-throwing and declared to be noexcept by

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// declared to be noexcept

~C1() noexcept {}

// Implementation

C2() = default;

// ...

C2(C2&& rhs) noexcept

throw std::runtime\_error(

catch (std::exception& e)

C2& operator=(C2&& rhs) noexcept

throw std::runtime\_error(

catch (std::exception& e)

// Handle error

return \*this;

// Handle error

void Swap(C1& lhs,

 }; 

{

 } 

{

class C2

public:

{

 try {

}

{

 } }

 try {

}

{

}

 // default ~C2() {

311 of 510

}

// ...

{

 try {

}

{

 } } }; 

// ...

class C3

public:

{

}

{

}

{

}

{

 } }; 

{

void Fn()

312 of 510

C3() = default;

// ...

// ...

// ...

return \*this;

{

 } 

{

// ...

throw std::runtime\_error(

void Swap(C2& lhs, C2& rhs) noexcept(false)

throw std::runtime\_error("Error");

throw std::runtime\_error("Error");

throw std::runtime\_error("Error");

catch (std::exception& e)

// Handle error

"Error"); // Exception will not escape this function

// Non-compliant - swap function is declared to be noexcept(false)

// Non-compliant - Implementation exits with an exception

C3(C3&& rhs) // Non-compliant - move constructor throws

~C3() // Non-compliant - destructor exits with an exception

static void operator delete(void\* ptr, std::size\_t sz)

C3& operator=(C3&& rhs) // Non-compliant - move assignment operator throws

 throw std::runtime\_error("Error"); // Non-compliant - deallocation // function exits with an exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw std::runtime\_error("Swap function failed");

C3 c1; // program terminates when c1 is destroyed

delete c2; // program terminates when c2 is deleted

std::is\_nothrow\_move\_constructible<T>::value)

 Optional& operator=(Optional&& other) noexcept( std::is\_nothrow\_move\_assignable<T>::value&&

std::is\_nothrow\_move\_constructible<T>::value)

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-5-1: A class destructor shall not exit with an exception.

• C++ Core Guidelines [\[11\]](#page-382-6): E.16: [Destructors, deallocation, and swap must never](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

• HIC++ v4.0 [\[9\]](#page-382-4): 15.2.1: [Do not throw an exception from a destructor](http://www.codingstandard.com/rule/15-2-1-do-not-throw-an-exception-from-a-destructor/)

• C++ Core Guidelines [\[11\]](#page-382-6): C.85: [Make swap noexcept](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 20.2.4, paragraph 9: [forward]

**Rule A15-5-2 (required, implementation, partially automated)**

**Program shall not be abruptly terminated. In particular, an implicit or**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 15.4: [except.spec]

• [A12-0-1](#page-200-1) in section [6.12.0](#page-200-1)

• [A12-8-2](#page-220-0) in section [6.12.8](#page-220-0)

C3\* c2 = new C3;

template <typename T>

// Compliant by exception

// Compliant by exception

Optional(Optional&& other) noexcept(

class Optional

// ...

// ...

return \*this;

 public: // ...

{

}

{

}

<span id="page-312-0"></span>// ...

**See also**

[fail](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

313 of 510

};

// ...

 } 

{

**explicit invocation of std::abort(), std::quick\_exit(), std::\_Exit(),**

is implementation-defined whether or not stack unwinding will occur.

//% \$Id: A15-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

F1(); // A call to throwing f1() may result in an implicit call to

F1(); // Handles all exceptions from f1() and does not re-throw

std::exit(0); // Call std::exit() function which safely cleans up resources

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Functions that are used to terminate the program in an immediate fashion, i.e. std::abort(), std::quick\_exit(), std::\_Exit(), do so without calling exit handlers or calling destructors of automatic, thread or static storage duration objects. It is implementationdefined whether opened streams are flushed and closed, and temporary files are

The std::terminate() function calls std::abort() implicitly in its terminate handler, and it

**std::terminate() shall not be done.**

Note: std::terminate\_handler shall not be used.

**Rationale**

removed.

**Example**

{

}

{

 try {

}

{

 } }

// ...

{

}

{

 try {

}

{

F1();

314 of 510

catch (...)

catch (...)

 #include <cstdlib> #include <exception>

 void F1() noexcept(false); void F2() // Non-compliant

void F3() // Compliant

// std::terminate()

// Handle an exception

void F5() // Compliant by exception

void F4(const char\* log)

// Report a log error

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-5-3 (Required) The terminate() function shall not be

• HIC++ v4.0 [\[9\]](#page-382-4): [15.3.2 Ensure that a program does not result in a call to](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

• SEI CERT C++ [\[10\]](#page-382-5): [ERR50-CPP. Do not abruptly terminate the program](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR50-CPP.+Do+not+abruptly+terminate+the+program)

It is implementation-defined whether the call stack is unwound before std::terminate() is called. There is no guarantee that the destructors of automatic thread or static storage

These are following ways to call std::terminate() function implicitly, according to

1. an exception is thrown and not caught (it is implementation-defined whether any

2. an exception is thrown during exception handling (e.g. from a destructor of some local object, or from a function that had to be called during exception handling)

3. the constructor or the destructor of a static or thread-local object throws an

4. a function registered with std::atexit or std::at\_quick\_exit throws an exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A15-5-3 (required, implementation, automated)**

**The std::terminate() function shall not be called implicitly.**

<sup>35</sup> F4("f1() function failed");

<sup>40</sup> if (std::atexit(&F2) != 0)

<sup>45</sup> if (std::atexit(&F3) != 0)

<sup>42</sup> // Handle an error

<sup>47</sup> // Handle an error

called implicitly.

[std::terminate](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

duration objects will be called.

exception

315 of 510

[\(std::terminate\(\) in CppReference](http://en.cppreference.com/w/cpp/error/terminate) [\[16\]](#page-382-9)):

stack unwinding is done in this case)

<sup>38</sup> int main(int, char\*\*)

<sup>36</sup> } <sup>37</sup> }

<sup>41</sup> {

<sup>43</sup> }

<sup>46</sup> {

<sup>48</sup> }

<sup>50</sup> // ... <sup>51</sup> return 0;

**See also**

**Rationale**

<sup>39</sup> {

44

49

<span id="page-314-0"></span><sup>52</sup> }

5. a noexcept specification is violated (it is implementation-defined whether any

6. a dynamic exception specification is violated and the default handler for

7. a non-default handler for std::unexpected throws an exception that violates the previously violated dynamic exception specification, if the specification does not

8. std::nested\_exception::rethrow\_nested is called for an object that isn't holding a

9. an exception is thrown from the initial function of std::thread

//% \$Id: A15-5-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 throw std::runtime\_error("Error2"); // Non-compliant - std::terminate() // called on throwing an exception // from noexcept(true) destructor

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

10. a joinable std::thread is destroyed or assigned to

Note: std::terminate\_handler shall not be used.

throw std::runtime\_error("Error1");

throw std::runtime\_error("Error3");

stack unwinding is done in this case)

std::unexpected is executed

include std::bad\_exception

captured exception

**Example**

class A

{

 } ~A() {

 } }; class B

{

 } };

{

void F2()

throw;

316 of 510

public:

// ...

{

public:

// ...

// ...

{

 #include <stdexcept> #include <thread> extern bool F1();

A() noexcept(false)

~B() noexcept(false)

A a; // Throws an exception from a's constructor and does not handle it in

std::thread t(&ThreadFunc); // Non-compliant - std::terminate() called

F2(); // Non-compliant - std::terminate() called if there is no

 B b; // Non-compliant - std::terminate() called on throwing an // exception from b's destructor during exception handling

static A a; // Non-compliant - std::terminate() called on throwing an exception

• MISRA C++ 2008 [\[7\]](#page-382-2): 15-5-3 (Required) The terminate() function shall not be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

F3(); // Non-compliant - std::terminate() called if std::logic\_error is

// on throwing an exception from

// thread\_func()

// active exception to be re-thrown by f2

throw std::logic\_error("Error4");

// during program's start-up phase

}

{

}

{

void F3()

{

}

 } }

{

 } }

{

}

catch (...)

 // ... F2();

int main(int, char\*\*)

// thrown

called implicitly.

return 0;

**See also**

317 of 510

 else {

 try {

void ThreadFunc()

if (F1())

// thread\_func()

<span id="page-317-0"></span>**6.16 Preprocessing directives**

functions and templates are to be used.

**Rule A16-0-1 (required, implementation, automated)**

**The pre-processor shall only be used for unconditional and conditional file inclusion and include guards, and using the following directives: (1) #ifndef, (2) #ifdef, (3) #if, (4) #if defined, (5) #elif, (6) #else, (7) #define, (8) #endif, (9)**

C++ provides safer, more readable and easier to maintain ways of achieving what is often done using the pre-processor. The pre-processor does not obey the linkage, lookup and function call semantics. Instead, constant objects, constexprs, inline

// \$Id: A16-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

#pragma once // Non-compliant - implementation-defined feature

#include <cstdint> // Compliant - unconditional file inclusion

#include <windows.h> // Compliant - conditional file inclusion

std::int16\_t y) noexcept; // Non-compliant - not a file inclusion

#include <array> // Compliant - conditional file inclusion

#include <vector> // Compliant - conditional file inclusion

#error "MAX\_ARRAY\_SIZE has not been defined" // Non-compliant

#define MIN(a, b) (((a) < (b)) ? (a) : (b)) // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 #ifndef HEADER\_FILE\_NAME // Compliant - include guard #define HEADER\_FILE\_NAME // Compliant - include guard

#if defined VERSION && VERSION > 2011L // Compliant

 #define MAX\_ARRAY\_SIZE 1024U // Non-compliant #ifndef MAX\_ARRAY\_SIZE // Non-compliant

#elif VERSION > 1998L // Compliant

#endif // Compliant

 #endif // Non-compliant #undef MAX\_ARRAY\_SIZE // Non-compliant

<span id="page-317-1"></span>**6.16.0 General**

**#include.**

**Rationale**

**Example**

#ifdef WIN32

 #ifdef WIN32 std::int32\_t fn1( std::int16\_t x,

#endif

#endif

318 of 510

<sup>32</sup> #define PLUS2(X) ((X) + 2) // Non-compliant - function should be used instead <sup>33</sup> #define PI 3.14159F // Non-compliant - constexpr should be used instead <sup>34</sup> #define std ::int32\_t long // Non-compliant - 'using' should be used instead

<sup>35</sup> #define STARTIF if( // Non-compliant - language redefinition <sup>36</sup> #define HEADER "filename.h" // Non-compliant - string literal

<sup>40</sup> #ifdef \_\_linux\_\_ // Non-compliant - ifdef not used for file inclusion

<sup>44</sup> #elif WIN32 // Non-compliant - elif not used for file inclusion

<sup>52</sup> #else // Non-compliant - else not used for file inclusion

guards, type qualifiers, or storage class specifiers.

shall be used: 1. #ifndef 2. #define 3. #endif 4. #include.

the multiple inclusions of header files will not be used.

<span id="page-318-0"></span><sup>59</sup> #endif // Compliant - include guard

of the same header file.

inclusion and include guards.

<sup>48</sup> #elif \_\_APPLE\_\_ // Non-compliant - elif not used for file inclusion

<sup>56</sup> #endif // Non-compliant - endif not used for file inclusion or include guards

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 16-2-1 The pre-processor shall only be used for file

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 16-2-2 C++ macros shall only be used for: include

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 26 Only the following pre-processor directives

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 27 #ifndef, #define and #endif will be used to prevent multiple inclusions of the same header file. Other techniques to prevent

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 28 The #ifndef and #endif pre-processor directives will only be used as defined in AV Rule 27 to prevent multiple inclusions

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 29 The #define pre-processor directive shall not be used to create inline macros. Inline functions shall be used instead.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

37

41

43

45

47

49

51

53

55

<sup>57</sup> } 58

<sup>39</sup> {

<sup>42</sup> // ...

<sup>46</sup> // ...

<sup>50</sup> // ...

<sup>54</sup> // ...

**See also**

319 of 510

<sup>38</sup> void Fn2() noexcept

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 30 The #define pre-processor directive shall not be used to define constant values. Instead, the const qualifier shall be applied to

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 31 The #define pre-processor directive will only be used as part of the technique to prevent multiple inclusions of the same

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 32 The #include pre-processor directive will

• HIC++ v4.0 [\[9\]](#page-382-4): [16.1.1 Use the preprocessor only for implementing include](http://www.codingstandard.com/rule/16-1-1-use-the-preprocessor-only-for-implementing-include-guards-and-including-header-files-with-include-guards/)

**#include directives in a file shall only be preceded by other pre-processor**

**Macros shall only be #define'd or #undef'd in the global namespace.**

**Arguments to a function-like macro shall not contain tokens that look like**

Note: Function-like macros are anyway not allowed, see [A16-0-1.](#page-317-1) This rule is kept in

**In the definition of a function-like macro, each instance of a parameter shall be enclosed in parentheses, unless it is used as the operand of # or ##.**

Note: Function-like macros are anyway not allowed, see [A16-0-1.](#page-317-1) This rule is kept in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

variable declarations to specify constant values.

[guards, and including header files with include guards.](http://www.codingstandard.com/rule/16-1-1-use-the-preprocessor-only-for-implementing-include-guards-and-including-header-files-with-include-guards/)

**Rule M16-0-1 (required, implementation, automated)**

**Rule M16-0-2 (required, implementation, automated)**

**Rule M16-0-5 (required, implementation, automated)**

**Rule M16-0-6 (required, implementation, automated)**

only be used to include header (\*.h) files.

header file.

**directives or comments.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

320 of 510

**pre-processing directives.**

case [A16-0-1](#page-317-1) is disabled in a project.

case [A16-0-1](#page-317-1) is disabled in a project.

**Rule M16-0-7 (required, implementation, automated)**

[1.](#page-317-1) This rule is kept in case [A16-0-1](#page-317-1) is disabled in a project.

**Rule M16-0-8 (required, implementation, automated)**

**Rule M16-1-1 (required, implementation, automated)**

This rule is kept in case [A16-0-1](#page-317-1) is disabled in a project.

**Rule M16-1-2 (required, implementation, automated)**

**Rule M16-2-3 (required, implementation, automated)**

**file as the #if or #ifdef directive to which they are related.**

**immediately followed by a pre-processing token.**

**If the # token appears as the first token on a line, then it shall be**

**The defined pre-processor operator shall only be used in one of the two**

Note: "#if defined" is anyway only allowed for conditional file inclusion, see [A16-0-1.](#page-317-1)

**All #else, #elif and #endif pre-processor directives shall reside in the same**

Note: "#if", "#elif", "#else" and "#ifded" are anyway only allowed for conditional file

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

inclusion, see [A16-0-1.](#page-317-1) This rule is kept in case [A16-0-1](#page-317-1) is disabled in a project.

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**standard forms.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-320-1"></span>**6.16.2 Source file inclusion**

See MISRA C++ 2008 [\[7\]](#page-382-2)

321 of 510

**Include guards shall be provided.**

<span id="page-320-0"></span>**6.16.1 Conditional inclusion**

**directives, except as operands to the defined operator.**

**Undefined macro identifiers shall not be used in #if or #elif pre-processor**

Note: "#if" and "#elif" are anyway only allowed for conditional file inclusion, see [A16-0-](#page-317-1)

**Rule A16-2-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A16-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>3</sup> // #include <directory/headerfile.hpp> // Compliant

<sup>5</sup> // #include "directory/headerfile.hpp" // Compliant

<span id="page-321-0"></span><sup>10</sup> // #include <directory\\headerfile.hpp> // Non-compliant

**Rule A16-2-2 (required, implementation, automated)**

contains declarations of symbols not used in the source file.

makes the code base larger and introduces unneeded dependencies.

<sup>1</sup> // \$Id: A16-2-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>2</sup> #include <algorithm> // Non-compliant - nothing from algorithm header file is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**There shall be no unused include directives.**

**#include directive.**

directive, between < and > or " " delimiters.

<sup>4</sup> // #include <headerfile.hpp> // Compliant

 // #include "headerfile.hpp" // Compliant // #include <directory/\*.hpp> // Non-compliant // #include <header'file.hpp> // Non-compliant // #include <"headerfile.hpp"> // Non-compliant

**Rationale**

**Example**

**See also**

**Rationale**

**Example**

used

322 of 510

name.

header file name.

2

**The ', ", /\*, //, \ characters shall not occur in a header file name or in**

It is undefined behavior if the ', ", /\*, //, \\ characters are used in #include

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 16-2-4 The ', ", /\* or // characters shall not occur in a

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 16-2-5 The \character shall not occur in a header file

Presence of unused include directives considerably slows down compilation phase,

Note: In order to determine what an unused include directive is, only the immediate level of includes, and the specifications of external libraries shall be considered. So, for example, if a source file uses the standard library algorithm std::copy, it is required (see also rule [A16-2-3\)](#page-322-0) to include the standard library header <algorithm>. It is not a violation of this rule if <algorithm>, possibly through inclusion of other headers,

#include <array> // Non-compliant - nothing from array header file is used

• HIC++ v4.0 [\[9\]](#page-382-4): [16.1.5 Include directly the minimum number of headers required](http://www.codingstandard.com/rule/16-1-5-include-directly-the-minimum-number-of-headers-required-for-compilation/)

**An include directive shall be added explicitly for every symbol used in a file.**

All header files that define types or functions used in a file should be included explicitly. The actual header to include depends on the specification of the library/component

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A16-2-3 (required, implementation, non-automated)**

Types defined via forward declarations do not violate this rule.

// \$Id: A16-2-3.hpp 319944 2018-05-21 09:00:40Z ilya.burylov \$

#include <cstdint> // Compliant - std::int32\_t, std::uint8\_t are used

#include <iostream> // Compliant - cout is used

void Fn1() noexcept

std::int32\_t x = 0;

std::uint8\_t y = 0;

void Fn2() noexcept(false)

std::uint8\_t idx = 3;

[for compilation.](http://www.codingstandard.com/rule/16-1-5-include-directly-the-minimum-number-of-headers-required-for-compilation/)

catch (std::out\_of\_range& e)

std::vector<std::int32\_t> v;

std::int32\_t value = v.at(idx);

std::cout << e.what() << '\n';

{

}

{

// ...

// ...

 try {

}

{

<span id="page-322-0"></span> } }

**See also**

**Rationale**

**Exception**

**Example**

323 of 510

#ifndef HEADER\_HPP

used.

// ...

#include <vector> // Compliant - vector is used

#include <stdexcept> // Compliant - out\_of\_range is used

class B; // Compliant - type B can be included using forward declaration

: public std::out\_of\_range // Non-compliant - <stdexcept> which defines

 // out\_of\_range included // implicitly through <array>

mArray; // Compliant - <array> included explicitly

**Rule M16-3-1 (required, implementation, automated)**

**There shall be at most one occurrence of the # or ## operators in a single**

Note: Operators # and ## are anyway not allowed, see [M16-3-2.](#page-323-0) This rule is kept in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int32\_t mX; // Compliant - <cstdint> included explicitly

using std::out\_of\_range::out\_of\_range;

#define HEADER\_HPP

class OutOfRangeException

// Interface of class A

std::array<std::uint32\_t, 10>

<span id="page-323-0"></span>**6.16.3 Macro replacement**

**macro definition.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

case [M16-3-2](#page-323-0) is disabled in a project.

 #include <array> #include <cstdint>

{

 }; 

{

 }; 

#endif

public:

class A

public:

private:

B\* mB;

**See also**

324 of 510

• none

**Rule M16-3-2 (advisory, implementation, automated)**

**Rule A16-6-1 (required, implementation, automated)**

more readable and does not rely on pre-processor directives.

be evaluated as a per-instance template deduction.

Using the pre-processor #error directive may lead to code that is complicated and not clear for developers. The #error directive can not be applied to templates as it will not

Static assertion, similarly to #error directive, provides a compile-time error checking. However, static\_assert behaves correctly in all C++ concepts and makes the code

Note: "#error" is anyway not allowed, see [A16-0-1.](#page-317-1) This rule is kept in case [A16-0-1](#page-317-1) is

<sup>1</sup> // \$Id: A16-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>10</sup> static\_assert(value <= 10, "Incorrect value"); // Compliant

<sup>17</sup> "f2() function requires copying"); // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>16</sup> static\_assert(std::is\_copy\_constructible<T>::value,

**The # and ## operators should not be used.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-324-0"></span>**6.16.6 Error directive**

disabled in a project.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <type\_traits>

<sup>8</sup> void F1() noexcept

<sup>13</sup> template <typename T>

<sup>5</sup> #if value > 10

<sup>7</sup> #endif

<sup>11</sup> // ...

<sup>18</sup> // ...

**See also**

325 of 510

• none

<sup>14</sup> void F2(T& a)

<sup>9</sup> {

<sup>12</sup> }

<sup>15</sup> {

<sup>19</sup> }

<sup>4</sup> constexpr std::int32\_t value = 0;

<sup>6</sup> #error "Incorrect value" // Non-compliant

**Example**

**Rationale**

**#error directive shall not be used.**

<span id="page-325-0"></span>**6.16.7 Pragma directive**

**Rationale**

**Example**

5

7

<sup>6</sup> // ...

<sup>8</sup> #endif

**See also**

<sup>4</sup> #define A16\_7\_1\_HPP

documented.

<span id="page-325-2"></span>**6.17.1 General**

**Rationale**

326 of 510

**Rule A16-7-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A16-7-1.hpp 270497 2017-03-14 14:58:50Z piotr.tanski \$ <sup>2</sup> // #pragma once // Non-compliant - implementation-defined manner

<sup>3</sup> #ifndef A16\_7\_1\_HPP // Compliant - equivalent to #pragma once directive

The #pragma directive is implementation-defined and causes the implementation to

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 16-6-1 All uses of the #pragma directive shall be

**Reserved identifiers, macros and functions in the C++ standard library shall**

It is generally bad practice to #undef a macro that is defined in the standard library. It is also bad practice to #define a macro name that is a C++ reserved identifier, or C++ keyword or the name of any macro, object or function in the standard library. For example, there are some specific reserved words and function names that are known to give rise to undefined behavior if they are redefined or undefined, including defined,

Refer to C++ Language Standard for a list of the identifiers that are reserved. Generally,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

\_\_LINE\_\_, \_\_FILE\_\_, \_\_DATE\_\_, \_\_TIME\_\_, \_\_STDC\_\_, errno and assert.

all identifiers that begin with the underscore character are reserved.

**The #pragma directive shall not be used.**

behave in implementation-defined manner.

<span id="page-325-1"></span>**6.17 Library introduction - partial**

**not be defined, redefined or undefined.**

**Rule A17-0-1 (required, implementation, automated)**

Note that this rule applies regardless of which header files, if any, are actually included.

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 17-0-1 Reserved identifiers, macros and functions in

the standard library shall not be defined, redefined or undefined.

**The names of standard library functions shall not be overridden.**

**All project's code including used libraries (including standard and**

**user-defined libraries) and any third-party user code shall conform to the**

Note that library code can be provided as source code or be provided in a compiled

As for any rule in this standard, a deviation procedure can be performed for this rule and the project needs to argue what are the measures ensuring that non-compliant

1. interference from the non-compliant code (for example, a library function

<span id="page-326-1"></span>2. residual errors in non-compliant code resulting with its wrong outputs, which are subsequently used (for example, a library function delivers wrong return value

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**The names of standard library macros and objects shall not be reused.**

<sup>1</sup> // \$Id: A17-0-1.cpp 271389 2017-03-21 14:41:05Z piotr.tanski \$

**Rule M17-0-2 (required, implementation, automated)**

**Rule M17-0-3 (required, implementation, automated)**

**Rule A17-0-2 (required, implementation, non-automated)**

**AUTOSAR C++14 Coding Guidelines.**

form. The rule applies for any form of libraries.

libraries can be used in a project, addressing:

used by the caller).

overwrites the stack or heap of the caller)

<span id="page-326-0"></span><sup>2</sup> #undef \_\_TIME\_\_ // Non-compliant <sup>3</sup> #define \_\_LINE\_\_ 20 // Non-compliant

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rationale**

327 of 510

**Example**

**See also**

If a function is defined in a library or any third-party user code but it is ensured that the function will not be used (directly or indirectly) in the project, then the function may not

conform to the AUTOSAR C++14 Coding Guidelines.

**Rule M17-0-5 (required, implementation, automated)**

**Rule A17-1-1 (required, implementation, non-automated)**

**Use of the C Standard Library shall be encapsulated and isolated.**

<sup>1</sup> // \$Id: A17-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> void Fn1(const char\* filename) // Compliant - C code is isolated; fn1()

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>9</sup> // function is a wrapper.

<sup>14</sup> throw std::system\_error(errno, std::system\_category());

<sup>11</sup> FILE\* handle = fopen(filename, "rb");

The C Standard Library leaves the responsibility for handling errors, data races and security concerns up to developers. Therefore, use of the C Standard Library needs to be separated and wrapped with functions that will be fully responsible for all specific

**The setjmp macro and the longjmp function shall not be used.**

**Exception**

**See also**

• none

See: [A6-6-1.](#page-124-0)

**Rationale**

**Example**

7

<sup>10</sup> {

<sup>13</sup> {

<sup>15</sup> } <sup>16</sup> // ...

 #include <cerrno> #include <cstdio> #include <cstring> #include <iostream> #include <stdexcept>

<sup>12</sup> if (handle == NULL)

<sup>17</sup> fclose(handle);

328 of 510

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-327-0"></span>**6.17.2 The C standard library**

checks and error handling.

Fn1("filename.txt"); // Compliant - fn1() allows you to use C code like

std::cerr << "Error: " << e.code() << " - " << e.what() << '\n';

std::int32\_t Fn3(const char\* filename) noexcept // Non-compliant - placing C

std::cerr << "An error occured: " << errno << " - " << strerror(errno)

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 19-3-1 The error indicator errno shall not be used.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 } 

{

 try {

}

{

 } } 

{

{

}

}

{

}

{

}

}

 try {

// ...

void Fn2() noexcept

// ...

// cleanup, etc.

if (handle == NULL)

fclose(handle);

fclose(handle);

fclose(handle);

return errno;

**See also**

329 of 510

catch (std::system\_error& e)

catch (std::exception& e)

 << '\n'; return errno;

// C++ code

catch (std::system\_error& e)

 // functions calls along with C++ // code forces a developer to be // responsible for C-specific error // handling, explicit resource

FILE\* handle = fopen(filename, "rb");

• HIC++ v4.0 [\[9\]](#page-382-4): [17.2.1 Wrap use of the C Standard Library.](http://www.codingstandard.com/rule/17-2-1-wrap-use-of-the-c-standard-library/)

The corresponding section in the C++14 standard provides a glossary only.

**Non-standard entities shall not be added to standard namespaces.**

namespace posix or its sub-namespaces leads to undefined behavior.

of a standard library class or class template leads to undefined behavior.

<sup>1</sup> // \$Id: A17-6-1.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

<sup>11</sup> // Non-compliant - An alias definition is added to namespace std.

Adding declarations or definitions to namespace std or its sub-namespaces, or to

Declaring an explicit specialization of a member function or member function template

Declaring an explicit or partial specialization of a member class template of a standard

It is allowed by the language standard to add a specialization to namespace std if the declaration depends on a user-defined type, meets the requirements for the original

It is allowed by the language standard to explicitly instantiate a template defined in the standard library if the declaration depends on a user defined type and meets the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A17-6-1 (required, implementation, automated)**

library class or class template leads to undefined behavior.

25.

**Rationale**

**Exception**

**Example**

<sup>8</sup> namespace std

330 of 510

7

<sup>9</sup> { 10

 #include <cstdint> #include <limits> #include <memory> #include <type\_traits> #include <utility>

<span id="page-329-0"></span>**6.17.3 Definitions**

<span id="page-329-1"></span>**6.17.6 Library-wide requirements**

template and is not explicitly forbidden.

requirements for the original template.

• JSF December 2005 [\[8\]](#page-382-3): Chapter 4.5.1: Standard Libraries, AV Rule 17 - AV Rule

// This is a compile error in C++17, since std::byte is already defined.

pair<int, int> operator+(pair<int, int> const& x, pair<int, int> const& y)

// Non-compliant - A function definition added to namespace std.

return pair<int, int>(x.first + y.first, x.second + y.second);

// Non-compliant - std::numeric\_limits may not be specialized for

// Compliant - std::hash may be specialized for a user type if the

// specialization fulfills the requirements in [unord.hash].

 using result\_type = size\_t; // deprecated in C++17 using argument\_type = MyType; // deprecated in C++17

size\_t operator()(MyType const& x) const noexcept

// Non-compliant - Structures in <type\_traits>, except for std::common\_type,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// non-arithmetic types [limits.numeric].

// may not be specialized [meta.type.synop].

struct is\_arithmetic<MyType> : true\_type

return hash<int>()(x.value);

struct numeric\_limits<MyType> : numeric\_limits<int>

using byte = std::uint8\_t;

} // namespace std

struct MyType

int value;

namespace std

template <>

template <>

template <>

struct hash<MyType>

} // namespace std

**See also**

331 of 510

{

 } 

{

 }; 

 { 

 { }; 

 { }; 

{

{

 } }; 

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): DCL58-CPP: [Do not modify the standard](https://wiki.sei.cmu.edu/confluence/display/cplusplus/DCL58-CPP.+Do+not+modify+the+standard+namespaces)

• C++ Core Guidelines [\[11\]](#page-382-6): SL.3: [Do not add non-standard entities to namespace](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#sl3-do-not-add-non-standard-entities-to-namespace-std)

The corresponding chapter in the C++ standard defines the fundamental support

**The C library facilities shall only be accessed through C++ library headers.**

C libraries (e.g. <stdio.h>) also have corresponding C++ libraries (e.g. <cstdio>). This

• MISRA C++ 2008 [\[7\]](#page-382-2): Rule 18-0-1 (Required) The C library shall not be used.

Error conditions of a string-to-number conversion must be detected and properly

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[9\]](#page-382-4): [1.3.3 Do not use the C Standard Library .h headers.](http://www.codingstandard.com/rule/1-3-3-do-not-use-the-c-standard-library-h-headers/)

**The error state of a conversion from string to a numeric value shall be**

libraries, including integer types, dynamic memory, start and termination.

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 17.6.4.2: [namespace.constraints]

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 18.3.2.1: [limits.numeric]

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 20.10.2: [meta.type.synop]

**Rule A18-0-1 (required, implementation, automated)**

**Rule A18-0-2 (required, implementation, automated)**

handled. Such errors can happen when an input string:

• contains a number, but it is out of range;

• does not contain a number;

rule requires that the C++ version is used.

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 20.9.13: [unord.hash]

<span id="page-331-0"></span>**6.18 Language support library - partial**

[namespaces](https://wiki.sei.cmu.edu/confluence/display/cplusplus/DCL58-CPP.+Do+not+modify+the+standard+namespaces)

[std](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#sl3-do-not-add-non-standard-entities-to-namespace-std)

<span id="page-331-1"></span>**6.18.0 General**

**Rationale**

**See also**

**checked.**

**Rationale**

332 of 510

• contains additional data after a number.

istream::operator>>()), by using basic\_ios::fail().

std::int32\_t F1(const char\* str) noexcept

// be converted

// \$Id: A18-0-2.cpp 312092 2018-03-16 15:47:01Z jan.babst \$

std::int32\_t F2(std::string const& str) noexcept(false)

std::uint16\_t ReadFromStdin1() // non-compliant

std::cin >> a; // no error detection

std::uint16\_t ReadFromStdin2() // compliant

std::cin.clear(); // clear all flags

throw std::runtime\_error{"unable to read an integer"};

std::cin.clear(); // clear all flags for subsequent operations

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Example**

{

}

{

 } 

{

 } 

{

{

}

}

<span id="page-332-0"></span>return a;

**See also**

333 of 510

 #include <cstdint> #include <cstdlib> #include <iostream> #include <string>

std::uint16\_t a;

std::uint16\_t a;

std::cin >> a;

if (std::cin.fail())

return a;

Some functions for string-to-number conversion from the C Standard library have undefined behavior when a string cannot be converted to a number, e.g. atoi(). Since the C++11 Language Standard, new numeric conversion functions are available [\(see:](http://en.cppreference.com/w/cpp/string/basic_string/stol)

Moreover, errors shall be checked also for formatted input stream functions (e.g.

std::stoi(), std::stol(), [std::stoll\(\)](http://en.cppreference.com/w/cpp/string/basic_string/stol) [\[16\]](#page-382-9)). These guarantee defined behavior.

return atoi(str); // Non-compliant - undefined behavior if str can not

 return std::stoi(str); // Compliant - throws a std::invalid\_argument // exception if str can not be converted

• MISRA C++ 2008 [\[7\]](#page-382-2): 18-0-2: The library functions atof, atoi and atol from library

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): ERR34-C: [Detect errors when converting](https://wiki.sei.cmu.edu/confluence/display/c/ERR34-C.+Detect+errors+when+converting+a+string+to+a+number)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): ERR62-CPP: [Detect errors when](https://wiki.sei.cmu.edu/confluence/display/cplusplus/ERR62-CPP.+Detect+errors+when+converting+a+string+to+a+number)

**The library functions abort, exit, getenv and system from library <cstdlib>**

<cstdlib> shall not be used.

[converting a string to a number](https://wiki.sei.cmu.edu/confluence/display/cplusplus/ERR62-CPP.+Detect+errors+when+converting+a+string+to+a+number)

**Rule M18-0-3 (required, implementation, automated)**

**Rule M18-0-4 (required, implementation, automated)**

**Rule M18-0-5 (required, implementation, automated)**

**Rule A18-0-3 (required, implementation, automated)**

Note: Facilities from <chrono> shall be used instead.

**The time handling functions of library <ctime> shall not be used.**

**The unbounded functions of library <cstring> shall not be used.**

Note: The intention of this rule is to prohibit the functions from <cstring> which have a char\* or char const\* parameter, but no additional size\_t parameter placing a bound on the underlying loop. Other functions from <cstring> taking a char\* or char const\* parameter fall under the restrictions of rule [A27-0-4.](#page-0-0) Use of memchr, memcmp, memset, memcpy, and memmove is still allowed by this rule, but limited by rule

**The library <clocale> (locale.h) and the setlocale function shall not be used.**

A call to the setlocale function introduces a data race with other calls to setlocale

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[a string to a number](https://wiki.sei.cmu.edu/confluence/display/c/ERR34-C.+Detect+errors+when+converting+a+string+to+a+number)

**shall not be used.**

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

See MISRA C++ 2008 [\[7\]](#page-382-2)

• Rule [A12-0-2](#page-203-0) in section [6.12.0](#page-203-0)

• Rule [A27-0-4](#page-0-0) in section [6.27.1](#page-0-0)

[A12-0-2.](#page-203-0)

**See also**

**Rationale**

function.

334 of 510

It may also introduce a data race with calls to functions that are affected by the current locale settings: fprintf, isprint, iswdigit, localeconv, tolower, fscanf, ispunct, iswgraph, mblen, toupper, isalnum, isspace, iswlower, mbstowcs, towlower, isalpha, isupper, iswprint, mbtowc, towupper, isblank, iswalnum, iswpunct, setlocale, wcscoll, iscntrl, iswalpha, iswspace, strcoll, wcstod, isdigit, iswblank, iswupper, strerror, wcstombs, isgraph, iswcntrl, iswxdigit, strtod, wcsxfrm, islower, iswctype, isxdigit, strxfrm, wctomb.

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 19 <locale.h> and the setlocale function shall

A C-style array is implicitly convertible to a raw pointer and easily loses information about its size. This construct is unsafe, unmaintainable, and a source of potential

For fixed-size, stack-allocated arrays, std::array is supposed to be used instead.

It is allowed to declare a static constexpr data member of a C-style array type.

<sup>12</sup> std::sort(a2.begin(), a2.end()); // More readable and maintainable way of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>13</sup> // working with STL algorithms

<sup>1</sup> // \$Id: A18-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A18-1-1 (required, implementation, automated)**

This type is designed to work with standard library algorithms.

<sup>8</sup> std::int32\_t a1[size]; // Non-compliant <sup>9</sup> std::array<std::int32\_t, size> a2; // Compliant

**C-style arrays shall not be used.**

**See also**

<span id="page-334-0"></span>**6.18.1 Types**

**Rationale**

errors.

**Exception**

**Example**

<sup>10</sup> // ...

<sup>6</sup> {

<sup>14</sup> }

<sup>16</sup> {

<sup>15</sup> class A

<sup>17</sup> public:

335 of 510

 #include <algorithm> #include <array> #include <cstdint> void Fn() noexcept

<sup>7</sup> const std::uint8\_t size = 10;

<sup>11</sup> std::sort(a1, a1 + size);

not be used.

<sup>18</sup> static constexpr std::uint8\_t array[]{0, 1, 2}; // Compliant by exception

**Rule A18-1-2 (required, implementation, automated) The std::vector<bool> specialization shall not be used.**

elements as it does for the primary template std::vector<T>.

<sup>1</sup> // \$Id: A18-1-2.cpp 312108 2018-03-16 17:56:49Z jan.babst \$

<sup>9</sup> constexpr BoolWrapper(bool b) : b\_(b) {} // implicit by design <sup>10</sup> constexpr operator bool() const { return b\_; } // implicit by design

<sup>17</sup> std::vector<std::uint8\_t> v1; // Compliant <sup>18</sup> std::vector<bool> v2; // Non-compliant <sup>19</sup> std::vector<BoolWrapper> v3{true, false, true, false}; // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): ES.27: [Use std::array or stack\\_array for arrays on the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es27-use-stdarray-or-stack_array-for-arrays-on-the-stack)

• C++ Core Guidelines [\[11\]](#page-382-6): SL.con.1: [Prefer using STL array or vector instead of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#slcon1-prefer-using-stl-array-or-vector-instead-of-a-c-array)

The std::vector<bool> specialization does not work with all STL algorithms as expected. In particular, operator[]() does not return a contiguous sequence of

The C++ Language Standard guarantees that distinct elements of an STL container can be safely modified concurrently, except when the container is a std::vector<

Note that std::bitset<N>, std::array<bool, N>, std::deque<bool>, or using std::vector with a value type which wraps bool are possible alternatives.

<span id="page-335-0"></span><sup>19</sup> };

**See also**

**Rationale**

bool>.

**Example**

4

<sup>6</sup> {

<sup>13</sup> }; 14

<sup>16</sup> {

<span id="page-335-1"></span><sup>20</sup> }

<sup>7</sup> public:

<sup>11</sup> private: <sup>12</sup> bool b\_{};

**See also**

336 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector>

<sup>5</sup> class BoolWrapper

<sup>15</sup> void Fn() noexcept

<sup>8</sup> BoolWrapper() = default;

[stack.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es27-use-stdarray-or-stack_array-for-arrays-on-the-stack)

[a C array.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#slcon1-prefer-using-stl-array-or-vector-instead-of-a-c-array)

• HIC++ v4.0 [\[9\]](#page-382-4): 17.1.1: [Do not use std::vector<bool>.](http://www.codingstandard.com/rule/17-1-1-do-not-use-stdvector/)

**Rule A18-1-3 (required, implementation, automated)**

The std::auto\_ptr type has been deprecated since the C++11 Language Standard and is removed from the C++17 Language Standard. Due to the lack of move semantics in pre C++11 standards, it provides unusual copy semantics and cannot

The correct alternative is std::unique\_ptr, which shall be used instead.

<sup>1</sup> // \$Id: A18-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> std::auto\_ptr<std::int32\_t> ptr1(new std::int32\_t(10)); // Non-compliant

• HIC++ v4.0 [\[9\]](#page-382-4): 1.3.4: [Do not use deprecated STL library features.](http://www.codingstandard.com/rule/1-3-4-do-not-use-deprecated-stl-library-features/)

**A pointer pointing to an element of an array of objects shall not be passed**

A dynamically allocated array of objects needs a corresponding deallocation function, e.g. allocation by new[] requires deallocation by delete[], see also rule [A18-5-3](#page-347-0) in section [6.18.5.](#page-347-0) Smart pointers of a single object type, e.g. std::unique\_ptr <T> and std::shared\_ptr<T>, by default have a deleter associated with them which is only capable of deleting a single object. Therefore, it is undefined behavior if a pointer pointing to an element of an array of objects is passed to such a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>9</sup> std::make\_unique<std::int32\_t>(10); // Compliant <sup>10</sup> std::vector<std::auto\_ptr<std::int32\_t>> v; // Non-compliant

**Rule A18-1-4 (required, implementation, automated)**

**The std::auto\_ptr type shall not be used.**

**Rationale**

**Example**

<sup>6</sup> {

<span id="page-336-0"></span><sup>11</sup> }

**See also**

**Rationale**

337 of 510

 #include <cstdint> #include <memory> #include <vector> void Fn() noexcept

be placed in STL containers.

<sup>8</sup> std::unique\_ptr<std::int32\_t> ptr2 =

• cppreference.com [\[16\]](#page-382-9): [std::auto\\_ptr.](http://en.cppreference.com/w/cpp/memory/auto_ptr)

**to a smart pointer of single object type.**

• [A1-1-1](#page-32-1) in section [6.1.1](#page-32-1)

smart pointer. With the standard library smart pointer templates std::unique\_ptr and std::shared\_ptr, this is possible when calling the constructor or the reset

Note that the standard library provides a specialization of the std::unique\_ptr template for array types, std::unique\_ptr<T[]>, and corresponding overloads for

Note that corresponding features for std::shared\_ptr are only available in C++17 (usage of std::shared\_ptr<T[]> with C++11 and C++14 will lead to compilation

Furthermore, note that it is possible to create a smart pointer of single object type with a custom deleter handling an array of objects. This is well behaving as long as this smart pointer is actually managing an array of objects. However, such a use is errorprone, since the smart pointer can be assigned a single object again in the reset function; it may no longer be possible in C++17 (moving a std::unique\_ptr<T[]> into a std::shared\_ptr<T> is no longer allowed); and it is superseded by better alternatives in C++17 (availability of std:shared\_ptr<T[]>). Therefore such usage

In many cases, using a container such as std::array or std::vector or a smart pointer to a container, e.g. std::shared\_ptr<std::vector<T>>, is a better

errors). The overloads for std::make\_shared will only be available in C++20.

std::make\_unique. Usage of these features is conforming to this rule.

is considered not compliant to this rule.

alternative than a smart pointer to an array of objects.

<sup>1</sup> // \$Id: A18-1-4.cpp 313638 2018-03-26 15:34:51Z jan.babst \$

<sup>9</sup> auto up1 = std::make\_unique<A[]>(10); // Compliant

<sup>15</sup> auto up1 = std::make\_unique<A[]>(10); // Compliant

<sup>22</sup> auto up = std::make\_unique<A[]>(10); // Compliant

<sup>24</sup> std::shared\_ptr<A> sp{up.release()}; // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>18</sup> up2.reset(up1.release()); // Non-compliant

<sup>11</sup> std::unique\_ptr<A> up2{up1.release()}; // Non-compliant

<sup>8</sup> // Create a dynamically allocated array of 10 objects of type A.

function.

**Example**

<sup>3</sup> class A

<sup>6</sup> void F1()

<sup>13</sup> void F2()

<sup>20</sup> void F3()

338 of 510

<sup>17</sup> std::unique\_ptr<A> up2;

<sup>4</sup> { <sup>5</sup> };

<sup>7</sup> {

10

<sup>12</sup> }

<sup>14</sup> {

<sup>19</sup> }

<sup>21</sup> {

<sup>25</sup> }

23

16

<sup>2</sup> #include <memory>

<sup>26</sup> void F4()

<sup>33</sup> void F5()

<sup>42</sup> void F6()

**See also**

**Rationale**

exception.

**Example**

339 of 510

<sup>30</sup> std::shared\_ptr<A> sp;

<sup>28</sup> auto up = std::make\_unique<A[]>(10); // Compliant

<sup>35</sup> auto up = std::make\_unique<A[]>(10); // Compliant

<sup>44</sup> auto up = std::make\_unique<A[]>(10); // Compliant

<sup>49</sup> sp.reset(new A{}); // leads to undefined behavior

<sup>46</sup> // Well behaving, but error-prone <sup>47</sup> std::shared\_ptr<A> sp{up.release(),

• Rule [A18-5-3](#page-347-0) in section [6.18.5](#page-347-0)

**function call operator.**

<sup>37</sup> // sp will obtain its deleter from up, so the array will be correctly

<sup>40</sup> sp.reset(new A{}); // leads to undefined behavior

<sup>48</sup> std::default\_delete<A[]>{}}; // Non-compliant

• HIC++ v4.0 [\[9\]](#page-382-4): 17.3.4: [Do not create smart pointers of array type.](http://www.codingstandard.com/rule/17-3-4-do-not-create-smart-pointers-of-array-type/)

**All std::hash specializations for user-defined types shall have a noexcept**

Some of standard library containers use std::hash indirectly. Function call operator should be defined as noexcept to prevent container simple access from throwing an

Note: Consider own hash specializations to use standard library specializations

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

combined with XOR (ˆ) operation as implemented by boost::hash\_combine: seed ^= std::hash< decltype (v)>{}(v) + 0x9e3779b9 + (seed << 6) + (seed >> 2);

<sup>1</sup> // \$Id: A18-1-6.cpp 311792 2018-03-15 04:15:08Z christof.meerwald \$

• ISO/IEC 14882:2014 [\[3\]](#page-382-1): 20.8 Smart pointers: [smartptr]

**Rule A18-1-6 (required, implementation, automated)**

<sup>38</sup> // deallocated. However, this is no longer allowed in C++17. <sup>39</sup> std::shared\_ptr<A> sp{std::move(up)}; // Non-compliant

<sup>31</sup> sp.reset(up.release()); // Non-compliant

<sup>27</sup> {

<sup>32</sup> }

<sup>34</sup> {

<sup>41</sup> }

<sup>43</sup> {

<span id="page-338-0"></span><sup>50</sup> }

45

36

29

 #include <cstdint> #include <functional> #include <string>

 }; 

{

 }; 

{

{

{

 } }; 

340 of 510

class B

public:

 private: uint32\_t x; uint32\_t y;

namespace std

 // Compliant template <> struct hash<A>

return seed;

{

class A

public:

 private: uint32\_t x; uint32\_t y;

#include <unordered\_map>

A(uint32\_t x, uint32\_t y) noexcept : x(x), y(y) {}

B(uint32\_t x, uint32\_t y) noexcept : x(x), y(y) {}

 uint32\_t GetX() const noexcept { return x; } uint32\_t GetY() const noexcept { return y; }

{ return lhs.x == rhs.x && lhs.y == rhs.y; }

std::size\_t operator()(const A& a) const noexcept

std::size\_t seed { h1 + 0x9e3779b9 };

auto h1 = std::hash<decltype(a.GetX())>{}(a.GetX());

 auto h2 = std::hash<decltype(a.GetY())>{}(a.GetY()); seed ^= h2 + 0x9e3779b9 + (seed << 6) + (seed >> 2);

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

friend bool operator == (const A &lhs, const A &rhs) noexcept

friend bool operator == (const B &lhs, const B &rhs) noexcept

 uint32\_t GetX() const noexcept { return x; } uint32\_t GetY() const noexcept { return y; }

{ return lhs.x == rhs.x && lhs.y == rhs.y; }

// Non-compliant: string concatenation can potentially throw

std::unordered\_map<A, bool> m1 { { A{5, 7}, true } };

std::unordered\_map<B, bool> m2 { { B{5, 7}, true } };

// Lookup can potentially throw if hash function throws

• C++ Core Guidelines [\[11\]](#page-382-6): C.89: [Make a hash noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c89-make-a-hash-noexcept)

**Rule M18-2-1 (required, implementation, automated)**

The dynamic memory management provides flexible mechanism of allocating and deallocating blocks of memory during run-time phase of the program. The application is allowed to acquire as much memory as it needs in its current state, and return it once

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::string s{std::to\_string(b.GetX()) + ',' + std::to\_string(b.GetY())};

std::size\_t operator()(const B& b) const

return std::hash<std::string>{}(s);

if (m1.count(A{4, 3}) != 0)

if (m2.count(B{4, 3}) != 0)

<span id="page-340-0"></span>**6.18.2 Implementation properties**

See MISRA C++ 2008 [\[7\]](#page-382-2)

the memory is not used.

341 of 510

**The macro offsetof shall not be used.**

<span id="page-340-1"></span>**6.18.5 Dynamic memory management**

 template <> struct hash<B>

{

{

 } }; } 

{

{

}

{

 } }

int main()

// ....

// ....

**See also**

for managing resource and memory acquisition and release [\(A18-5-2\)](#page-344-0). It is prohibited to make calls to new and delete operators explicitly, to force programmers to assign each allocated memory block to manager object which deallocates the memory automatically on leaving its scope. Also, the form of delete operator used for memory deallocation needs to match the form of new operator used for memory allocation [\(A18-5-3\)](#page-347-0).

guarantee that no memory fragmentation occurs

used in the project, so memory block can not be accessed as it would be of another type. Memory allocator used in the project needs to guarantee that objects do not overlap in the physical storage [\(A18-](#page-348-0)

maximum amount of dynamic memory it needs, so running out of memory must not occur during faultless execution. The memory would be preallocated before run-time phase of the program

Memory allocator used in the project needs to guarantee that memory allocation and deallocation are executed within defined time constraints that are appropriate for the response time constraints defined for the real-time system and its programs

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Moreover, this is a convenient way of extending lifetime of objects outside the functions where the objects were created. In other words, a function can create objects on dynamic memory and then exit and the objects that were created in the dynamic

The dynamic memory management uses the Operating System routines to allocate and deallocate memory, what introduces several issues. Therefore, the AUTOSAR C++14 Coding Guidelines defines specific rules for appropriate usage and

Memory leaks RAII design pattern usage is highly recommended

Memory fragmentation Memory allocator used in the project needs to

Invalid memory access C-style functions malloc/calloc/realloc must not be

[5-5\)](#page-348-0).

Erroneous memory allocations The application program needs to define the

[\(A18-5-5\)](#page-348-0).

[\(A18-5-7\)](#page-350-0).

**Table 6.2: Challenged of dynamic memory usage**

— AUTOSAR CONFIDENTIAL —

[\(A18-5-5\)](#page-348-0).

memory are preserved and can be used subsequently by other functions.

implementation of dynamic memory management.

**Issue: Solution:**

Not deterministic execution time of memory

allocation and deallocation

342 of 510

**Challenges arising due to dynamic memory usage**

Memory allocated dynamically requires strict control of objects or functions that are responsible for deallocating it when it is no longer needed. Such lifetime manipulation and maintenance of managing dynamically allocated memory is called Ownership.

• if it is exclusive, then it is possible to transfer it from one scope to another.

• if it is shared, then memory deletion is typically responsibility of the last owner

• if it is temporary, then a non-owning/weak reference has to be converted to

• std::unique\_ptr wraps a pointer to an object in an exclusive way. Such std:: unique\_ptr object guarantees that only one pointer to the underlying object exists at a time, as std::unique\_ptr is not copyable. It is movable and such an operation represents ownership transfer. When the std::unique\_ptr instance is goes out of

• std::shared\_ptr wraps a pointer to an object in a shared way. Multiple std:: shared\_ptr are capable to point at the same object, as std::shared\_ptr is copyable and it contains a reference counting mechanism. When the last std::shared\_ptr instance goes out of scope (and the reference counter drops to 0), the underlying

• std::weak\_ptr wraps a pointer to an object, but it has to be converted to a std ::shared\_ptr in order to access the referenced object. The main purpose of the std::weak\_ptr is to break potential circular references among multiple std ::shared\_ptr objects, which would prevent reference counting from dropping to 0 and removing the underlying pointer. If only std::weak\_ptr objects exist at a time,

then conversion to std::shared\_ptr will return an empty std::shared\_ptr.

The main purpose of smart pointers is prevent from possible memory leaks to provide

• with possibility of sharing ownership among multiple std::shared\_ptr objects.

However, this solution bases purely on the reference-counting and smart pointers destructors calling and it does not involve independent process that periodically cleans

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• with almost no overhead over raw pointers for std::unique\_ptr, unless user-

Since C++11, management of Ownership is done by smart pointer types. Smart pointers are allocated on stack, which guarantees destructor execution and possible object deallocation (if that is the last or sole owner) at the end of the scope. Pointer-like

<span id="page-342-0"></span>**Ownership and smart pointers**

Ownership has the following features:

that releases that ownership.

shared ownership before accessing the object.

pointer is deleted and memory is deallocated.

limited garbage-collection feature:

specified deleter is used.

up memory that is no longer referenced.

343 of 510

behavior is done by overloading operator-> and operator\* methods.

The following standard smart pointer classes are available since C++11:

scope, the underlying pointer is deleted and memory is deallocated.

Usage of smart pointers makes Ownership matters unambiguous and selfdocumenting. It also facilitates memory management issues and eliminates multiple

There are also other types of memory managing objects that follow RAII design pattern,

C-style allocation/deallocation using malloc/calloc/realloc/free functions is not type safe

Note that invoking free function on a pointer allocated with new, as well as invoking delete on a pointer allocated with malloc/realloc/calloc function, result in undefined

Also, note that realloc function should only be used on memory allocated via malloc or

This rule does not apply to dynamic memory allocation/deallocation performed in userdefined overloads of new and delete operators or malloc and free functions custom

<sup>1</sup> // \$Id: A18-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>21</sup> static\_cast<std::int32\_t\*>(calloc(10, sizeof(std::int32\_t)));

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>7</sup> std::int32\_t\* p1 = static\_cast<std::int32\_t\*>(malloc(sizeof(std::int32\_t)));

error types that can be made by developers.

**Rule A18-5-1 (required, implementation, automated)**

and does not invoke class's constructors and destructors.

**Functions malloc, calloc, realloc and free shall not be used.**

e.g. std::string and std::vector.

**Rationale**

behavior.

**Exception**

**Example**

<sup>8</sup> \*p1 = 0;

<sup>10</sup> // Compliant

<sup>13</sup> // Compliant <sup>14</sup> delete p2;

<sup>17</sup> free(p1);

344 of 510

<sup>16</sup> // Non-compliant

<sup>19</sup> // Non-compliant

<sup>20</sup> std::int32\_t\* array1 =

<sup>5</sup> {

9

12

15

18

calloc functions.

implementations.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <cstdlib>

<sup>6</sup> // Non-compliant

<sup>4</sup> void F1() noexcept(false)

<sup>11</sup> std::int32\_t\* p2 = new std::int32\_t(0);

static\_cast<std::int32\_t\*>(realloc(array1, 10 \* sizeof(std::int32\_t)));

std::int32\_t\* p1 = static\_cast<std::int32\_t\*>(malloc(sizeof(std::int32\_t)));

• HIC++ v4.0 [\[9\]](#page-382-4): [5.3.2 Allocate memory using new and release it using delete.](http://www.codingstandard.com/rule/5-3-2-allocate-memory-using-new-and-release-it-using-delete/)

If a resource returned by a non-placement new expression is assigned to a raw pointer,

It is highly recommended to follow RAII design pattern or use manager objects that

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

then a developer's mistake, an exception or a return may lead to memory leak.

• C++ Core Guidelines [\[11\]](#page-382-6): [R.10: Avoid malloc\(\) and free\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-mallocfree)

**Rule A18-5-2 (required, implementation, partially automated) Non-placement new or delete expressions shall not be used.**

manage the lifetime of variables with dynamic storage duration, e.g.:

• std::unique\_ptr along with std::make\_unique

}

{

}

{

}

// Non-compliant

// Compliant

 // Compliant delete[] array3;

 // Non-compliant free(array2);

 // Non-compliant free(array1);

// Non-compliant

delete p1;

**See also**

**Rationale**

345 of 510

void F2() noexcept(false)

// Non-compliant - undefined behavior

void operator delete(void\* ptr) noexcept

<span id="page-344-0"></span>std::free(ptr); // Compliant by exception

 std::int32\_t\* p2 = new std::int32\_t(0); // Compliant free(p2); // Non-compliant - undefined behavior

std::int32\_t\* array2 =

std::int32\_t\* array3 = new std::int32\_t[10];

• std::shared\_ptr along with std::make\_shared

for memory allocation, then it is not a violation of this rule.

// \$Id: A18-5-2.cpp 316977 2018-04-20 12:37:31Z christof.meerwald \$

new std::int32\_t{0}; // Non-compliant - new expression

return 1; // Memory leak could occur here

delete ptr; // Non-compilant - delete expression

throw std::runtime\_error{"Error"}; // Memory leak could occur here

std::unique\_ptr<std::int32\_t> ptr1 = std::make\_unique<std::int32\_t>(

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Placement new expression is allowed, see [A18-5-10.](#page-0-0)

defined RAII classes and managers.

Note: Functions that do not extend lifetime shall not take parameters as smart pointers,

If the result of explicit resource allocation using a new expression is immediately passed to a manager object or an RAII class which does not provide a safe alternative

This rule does not apply to dynamic memory allocation/deallocation performed in user-

• std::string

• std::vector

see [A8-4-11.](#page-163-0)

**Exception**

**Example**

// ...

{

 } // ...

{

}

// ...

346 of 510

}

{

{

 #include <cstdint> #include <memory> #include <vector> std::int32\_t Fn1()

std::int32\_t errorCode{0};

std::int32\_t\* ptr =

if (errorCode != 0)

if (errorCode != 0)

return errorCode;

std::int32\_t errorCode{0};

std::int32\_t Fn2()

0); // Compliant - alternative for 'new std::int32\_t(0)'

 0}); // Non-compliant - unique\_ptr provides make\_unique // function which shall be used instead of explicit

// alternative for dynamic array

throw std::runtime\_error{"Error"}; // No memory leaks

std::unique\_ptr<std::int32\_t> ptr2(new std::int32\_t{

std::make\_shared<std::int32\_t>(0); // Compliant

std::vector<std::int32\_t> array; // Compliant

// new expression

if (errorCode != 0)

if (errorCode != 0)

 template <typename T> class ObjectManager

// Implementation

std::int32\_t Fn3()

if (errorCode != 0)

if (errorCode != 0)

std::int32\_t errorCode{0};

ObjectManager<std::int32\_t> manager{

return 1; // No memory leak

std::shared\_ptr<std::int32\_t> ptr3 =

return 1; // No memory leaks

return errorCode; // No memory leaks

explicit ObjectManager(T\* obj) : object{obj} {}

new std::int32\_t{0}}; // Compliant by exception

throw std::runtime\_error{"Error"}; // No memory leak

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

~ObjectManager() { delete object; } // Compliant by exception

{

 } // ...

{

 } // ...

}

{

};

{

{

 } // ...

{

}

347 of 510

public:

 private: T\* object;

<sup>84</sup> // ...

**See also**

**Rationale**

**Example**

<sup>4</sup> void Fn1()

<sup>9</sup> // ...

<sup>13</sup> void Fn2()

<sup>18</sup> // ...

<sup>22</sup> void Fn3()

348 of 510

3

<sup>5</sup> {

<sup>12</sup> }

<sup>14</sup> {

<sup>21</sup> }

<sup>23</sup> {

<sup>2</sup> #include <cstdint>

<sup>6</sup> std::int32\_t\* array =

<sup>11</sup> // to be used

<sup>20</sup> // to be used

<span id="page-347-0"></span><sup>86</sup> }

<sup>85</sup> return errorCode; // No memory leak

[management functions.](hhttp://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-newaes60-avoid-new-and-delete-outside-resource-management-functions)

to deallocate it and vice versa.

[resource allocation to a manager object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-immediate-allocar12-immediately-give-the-result-of-an-explicit-resource-allocation-to-a-manager-object)

**expression used to allocate the memory.**

<sup>8</sup> // array object

<sup>24</sup> std::int32\_t\* object = new std::int32\_t{0};

**Rule A18-5-3 (required, implementation, automated)**

• C++ Core Guidelines [\[11\]](#page-382-6): [R.11: Avoid calling new and delete explicitly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-newdeletear11-avoid-calling-new-and-delete-explicitly)

**The form of the delete expression shall match the form of the new**

<sup>1</sup> // \$Id: A18-5-3.cpp 316977 2018-04-20 12:37:31Z christof.meerwald \$

<sup>7</sup> new std::int32\_t[10]; // new expression used to allocate an

<sup>10</sup> delete array; // Non-compliant - array delete expression supposed

<sup>15</sup> std::int32\_t\* object = new std::int32\_t{0}; // new operator used to

<sup>17</sup> // integer type

<sup>16</sup> // allocate the memory for an

<sup>19</sup> delete[] object; // Non-compliant - non-array delete expression supposed

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): [R.12: Immediately give the result of an explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-immediate-allocar12-immediately-give-the-result-of-an-explicit-resource-allocation-to-a-manager-object)

• C++ Core Guidelines [\[11\]](#page-382-6): [ES.60: Avoid new and delete outside resource](hhttp://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-newaes60-avoid-new-and-delete-outside-resource-management-functions)

Plain and array forms of new and delete expressions must not be mixed. If an array was allocated using a new expression, then an array delete expression must be used

• HIC++ v4.0 [\[9\]](#page-382-4): [5.3.3 Ensure that the form of delete matches the form of new](http://www.codingstandard.com/rule/5-3-3-ensure-that-the-form-of-delete-matches-the-form-of-new-used-to-allocate-the-memory/)

**If a project has sized or unsized version of operator "delete" globally**

Since C++14 Language Standard it is allowed to overload both sized and unsized versions of the "delete" operator. Sized version provides more efficient way of memory deallocation than the unsized one, especially when the allocator allocates in size

**defined, then both sized and unsized versions shall be defined.**

<sup>25</sup> std::int32\_t\* array = new std::int32\_t[10];

[used to allocate the memory.](http://www.codingstandard.com/rule/5-3-3-ensure-that-the-form-of-delete-matches-the-form-of-new-used-to-allocate-the-memory/)

**Rule A18-5-4 (required, implementation, automated)**

categories instead of storing the size nearby the object.

<sup>1</sup> //% \$Id: A18-5-4.cpp 289415 2017-10-04 09:10:20Z piotr.serwa \$

<sup>4</sup> void\* ptr) noexcept // Compliant - sized version is defined

**Rule A18-5-5 (required, toolchain, partially automated)**

<sup>10</sup> std::size\_t size) noexcept // Compliant - unsized version is defined

**Memory management functions shall ensure the following: (a) deterministic**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**behavior resulting with the existence of worst-case execution time, (b) avoiding memory fragmentation, (c) avoid running out of memory, (d)**

<sup>27</sup> delete[] array; // Compliant <sup>28</sup> delete object; // Compliant

<sup>26</sup> // ...

**See also**

**Rationale**

**Example**

<sup>5</sup> {

<sup>7</sup> }

<sup>11</sup> {

<span id="page-348-0"></span><sup>13</sup> }

<sup>2</sup> #include <cstdlib> <sup>3</sup> void operator delete(

<sup>6</sup> std::free(ptr);

<sup>12</sup> std::free(ptr);

<sup>9</sup> void\* ptr,

**See also**

349 of 510

• none

<sup>8</sup> void operator delete(

<span id="page-348-1"></span><sup>29</sup> }

**avoiding mismatched allocations or deallocations, (e) no dependence on**

Memory management errors occur commonly and they can affect application stability and correctness. The main problems of dynamic memory management are as

• Non deterministic worst-case execution time of allocation and deallocation

Custom memory management functions (custom allocators) need to address all of this

To ensure the worst-case execution time, the memory management functions need to

To prevent running out of memory, an executable is supposed to define its maximal

Memory management functions include operators new and delete, as well as lowlevel functions malloc and free. Nevertheless code written in C++ language uses new and delete operators, and direct use of malloc and free operations do not occur, some libraries, e.g. exception handling mechanism routines of libgcc uses malloc and free functions directly and omits new and delete operators usage. Custom memory management functionality needs to provide custom implementation of C++ new and delete operators, as well as implementation of malloc and free operations to hide

Note: If custom memory management requires to use custom std::new\_handler, its

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• throw an exception of type bad\_alloc or a class derived from bad\_alloc

• terminate execution of the program without returning to the caller

<sup>1</sup> //% \$Id: A18-5-5.cpp 289815 2017-10-06 11:19:11Z michal.szczepankiewicz \$

memory needs, which are pre-allocated for this executable during its startup.

incorrect dynamic memory allocation/deallocation in linked libraries.

• make more storage available for allocation and then return

implementation shall perform one of the following:

**non-deterministic calls to kernel.**

• Invalid memory access

• Memory fragmentation

• Running out of memory

• Mismatched allocations and deallocations

problems for the project and all libraries used in the project.

be executed without context switch and without syscalls.

**Rationale**

following:

**Example**

350 of 510

<sup>3</sup> #define \_\_GNU\_SOURCE <sup>4</sup> #include <dlfcn.h> <sup>5</sup> #include <cstddef>

2

6

<sup>7</sup> void\* MallocBad(size\_t size) // Non-compliant, malloc from libc does not <sup>8</sup> // guarantee deterministic execution time

<sup>10</sup> void\* (\*libcMalloc)(size\_t) = (void\* (\*)(size\_t))dlsym(RTLD\_NEXT, "malloc");

<sup>14</sup> void FreeBad(void\* ptr) // Non-compliant, malloc from libc does not guarantee

<sup>21</sup> void\* MallocGood(size\_t size) // Compliant - custom malloc implementation that <sup>22</sup> // will guarantee deterministic execution time

<sup>24</sup> // Custom implementation that provides deterministic worst-case execution

<sup>28</sup> void FreeGood(void\* ptr) // Compliant - custom malloc implementation that will

<sup>31</sup> // Custom implementation that provides deterministic worst-case execution

**Rule A18-5-6 (required, verification / toolchain, non-automated)**

**An analysis shall be performed to analyze the failure modes of dynamic memory management. In particular, the following failure modes shall be analyzed: (a) non-deterministic behavior resulting with nonexistence of worst-case execution time, (b) memory fragmentation, (c) running out of memory, (d) mismatched allocations and deallocations, (e) dependence on**

The worst-case execution time and behavior of memory management functions are specific to each implementation. In order to use dynamic memory in the project, an analysis needs to be done to determine possible errors and worst-case execution time

Note that standard C++ implementation violates some of this requirements. However, listed problems can be addressed by implementing or using a custom memory

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>29</sup> // guarantee deterministic execution time

<sup>17</sup> void (\*libcFree)(void\*) = (void (\*)(void\*))dlsym(RTLD\_NEXT, "free");

<sup>15</sup> // deterministic execution time

<sup>9</sup> {

<sup>12</sup> } 13

<sup>16</sup> {

<sup>19</sup> } 20

<sup>23</sup> {

<sup>26</sup> } 27

<sup>30</sup> {

<span id="page-350-0"></span><sup>33</sup> }

<sup>25</sup> // time

<sup>32</sup> // time

**See also**

**Rationale**

allocator.

351 of 510

• none

**non-deterministic calls to kernel.**

of allocation and deallocation functions.

<sup>11</sup> return libcMalloc(size);

<sup>18</sup> libcFree(ptr);

**See also**

**Rationale**

**Example**

{

{

{

}

{

 } }

352 of 510

}

{

return retCode;

int main(int, char\*\*)

See: [Real-time](#page-502-2).

 #include <cstdint> #include <memory> #include <vector>

while (true)

std::int8\_t AppMainLoop() noexcept

for (std::int8\_t i = 0; i < 10; ++i)

// requires real-time

arr[i] = new std::int32\_t{

// real-time

std::unique\_ptr<std::int32\_t> ptr =

static std::int32\_t\* object =

 std::int8\_t retCode = 0; std::int32\_t\* arr[10];

 // Implementation for (auto& i : arr)

• none

**Rule A18-5-7 (required, implementation, non-automated)**

be used e.g. during initialization or non-realtime state transitions.

i}; // Non-compliant - allocation in a phase that

new std::int32\_t{0}; // Compliant- allocating in start-up phase

std::make\_unique<std::int32\_t>(0); // Compliant

delete i; // Non-compliant - deallocation in a phase that requires

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

//% \$Id: A18-5-7.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**during non-realtime program phases.**

**If non-realtime implementation of dynamic memory management functions is used in the project, then memory shall only be allocated and deallocated**

If worst-case execution time of memory management functions can not be determined, then dynamic memory usage is prohibited during realtime program phase, but it can

<sup>33</sup> std::vector<std::int32\_t> vec; // Compliant <sup>34</sup> vec.reserve(10); // Compliant

**Rule A18-5-8 (required, implementation, partially automated)**

the object to internally allocate additional memory on heap.

<sup>9</sup> constexpr static size\_t maxSize = 65535;

<sup>10</sup> using BitmapRawType = std::array<uint8\_t, maxSize>;

<sup>13</sup> // read bitmapSize bytes from the file path

<sup>11</sup> StackBitmap(const std::string& path, uint32\_t bitmapSize)

<sup>16</sup> const BitmapRawType& GetBitmap() const noexcept { return bmp; }

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A18-5-8.cpp 311792 2018-03-15 04:15:08Z christof.meerwald \$

**Objects that do not outlive a function shall have automatic storage duration.**

Creating objects with automatic storage duration implies that there is no additional allocation and deallocation cost, which would occur when using dynamic storage.

Note: This rule applies only to objects created in a function scope, it does not forbid

Objects causing high memory utilization may be allocated on heap using memory

<sup>36</sup> std::int8\_t code = AppMainLoop();

35

<span id="page-352-0"></span><sup>38</sup> }

<sup>37</sup> return code;

• none

**See also**

**Rationale**

**Exception**

**Example**

5

<sup>7</sup> {

<sup>12</sup> {

<sup>14</sup> }

<sup>18</sup> private:

353 of 510

<sup>19</sup> BitmapRawType bmp;

15

17

<sup>20</sup> }; 21

<sup>8</sup> public:

managing objects.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory> <sup>4</sup> #include <vector>

<sup>6</sup> class StackBitmap

<sup>22</sup> void AddWidgetToLayout(int32\_t row, int32\_t col)

<sup>26</sup> row, col); // Non-compliant

<sup>27</sup> // addWidget to index idx

<sup>33</sup> // read bitmap from path

<sup>40</sup> AddWidgetToLayout(5, 8);

[unnecessarily.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r5-prefer-scoped-objects-dont-heap-allocate-unnecessarily)

lead to undefined behaviour.

<sup>7</sup> if (void \*ret = custom\_alloc(count))

<sup>35</sup> bmp2.GetBitmap();

<sup>38</sup> int main(int, char\*\*)

<sup>24</sup> auto idx = std::make\_pair(row, col); // Compliant

<sup>32</sup> std::vector<uint8\_t> bmp1(bitmapSize); // Compliant

<sup>34</sup> StackBitmap bmp2(path, bitmapSize); // Non-compliant

<sup>41</sup> CalcAverageBitmapColor("path/to/bitmap.bmp", 32000);

**Rule A18-5-9 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A18-5-9.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

<sup>4</sup> void\* operator new(std::size\_t count, const std::nothrow\_t& tag)

<sup>25</sup> auto spIdx = std::make\_shared<std::pair<int32\_t, int32\_t>>(

<sup>30</sup> uint8\_t CalcAverageBitmapColor(const std::string& path, uint32\_t bitmapSize)

• C++ Core Guidelines [\[11\]](#page-382-6): R.5: [Prefer scoped objects, don't heap-allocate](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r5-prefer-scoped-objects-dont-heap-allocate-unnecessarily)

**Custom implementations of dynamic memory allocation and deallocation**

It is possible to provide custom implementations of global dynamic memory allocation/deallocation functions. Requirements for custom implementations for each function declaration are specified in the C++ Standard in the section "Required behaviour". If the provided function do not implement the required semantics, it can

<sup>6</sup> extern void\* custom\_alloc(std::size\_t); // Implemented elsewhere; may return

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**functions shall meet the semantic requirements specified in the corresponding "Required behaviour" clause from the C++ Standard.**

<sup>23</sup> {

<sup>28</sup> } 29

<sup>31</sup> {

<sup>36</sup> } 37

<sup>39</sup> {

<span id="page-353-0"></span><sup>42</sup> }

**See also**

**Rationale**

**Example**

3

<sup>5</sup> {

<sup>2</sup> #include <new>

nullptr

354 of 510

<sup>11</sup> throw std::bad\_alloc(); //non-compliant, this version of new method shall not

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): MEM55-CPP: [Honor replacement dynamic](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MEM55-CPP.+Honor+replacement+dynamic+storage+management+requirements)

Placement new can be useful for cases in which allocation is required separately from type initialization, e.g. memory allocators, generic containers. Correct usage

Violating above constrains will result in an object constructed at a misaligned location or memory initialization outside of the allocated bounds, which leads to undefined behaviour. An initial memory pointer used for placement new shall not be used after

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>8</sup> {

<sup>10</sup> }

**See also**

**Rationale**

the call.

**Example**

<sup>3</sup> #include <new> <sup>4</sup> #include <cstdint>

<sup>8</sup> uint8\_t c;

<sup>6</sup> void Foo()

<sup>13</sup> void Bar()

355 of 510

2

5

<sup>7</sup> {

<sup>11</sup> } 12

<sup>14</sup> {

<sup>12</sup> }

<sup>9</sup> return ret;

throw exceptions

**sufficient storage capacity.**

• is suitably aligned

[storage management requirements](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MEM55-CPP.+Honor+replacement+dynamic+storage+management+requirements)

of placement new requires passing a pointer that:

• provides sufficient storage memory

<sup>9</sup> uint64\_t\* ptr = ::new (&c) uint64\_t; <sup>10</sup> //non-compliant, insufficient storage

<sup>17</sup> uint64\_t\* ptr = ::new (buf) uint64\_t;

<sup>16</sup> uint8\_t buf[sizeof(uint64\_t)];

<sup>15</sup> uint8\_t c; // Used elsewhere in the function

**Rule A18-5-10 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A18-5-10.cpp 305629 2018-01-29 13:29:25Z piotr.serwa \$

**Placement new shall be used only with properly aligned pointers to**

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): MEM54-CPP: [Provide placement new with](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MEM54-CPP.+Provide+placement+new+with+properly+aligned+pointers+to+sufficient+storage+capacity)

Providing a custom allocation function (operator new) for a class or program implies the use of a custom memory management scheme different to the default one. It is therefore unlikely that memory allocated using a custom allocation function can be

<sup>18</sup> //non-compliant, storage not properly aligned

[properly aligned pointers to sufficient storage capacity](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MEM54-CPP.+Provide+placement+new+with+properly+aligned+pointers+to+sufficient+storage+capacity)

**"operator new" and "operator delete" shall be defined together.**

deallocated by the default deallocation function (operator delete).

<sup>1</sup> //% \$Id: A18-5-11.cpp 316977 2018-04-20 12:37:31Z christof.meerwald \$

<sup>6</sup> static void \* operator new(std::size\_t s); // Compliant: operator new <sup>7</sup> static void operator delete(void \*ptr); // defined together with

<sup>13</sup> static void \* operator new(std::size\_t s); // Non-compliant: operator <sup>14</sup> static void \* operator new [](std::size\_t s); // new defined without <sup>15</sup> // corresponding operator

• HIC++ v4.0 [\[9\]](#page-382-4): 12.3.1: [Correctly declare overloads for operator new and delete](http://www.codingstandard.com/rule/12-3-1-correctly-declare-overloads-for-operator-new-and-delete/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>8</sup> // operator delete

<sup>16</sup> // delete

**Rule M18-7-1 (required, implementation, automated)**

**The signal handling facilities of <csignal> shall not be used.**

**Rule A18-5-11 (required, implementation, automated)**

<span id="page-355-1"></span><sup>19</sup> }

**See also**

**Rationale**

**Example**

<sup>4</sup> class A { <sup>5</sup> public:

<sup>11</sup> class B { <sup>12</sup> public:

**See also**

356 of 510

<span id="page-355-0"></span>**6.18.9 Other runtime support**

3

<sup>9</sup> }; 10

<sup>17</sup> };

<sup>2</sup> #include <cstdlib>

See MISRA C++ 2008 [\[7\]](#page-382-2)

**Rationale**

**Example**

class A

{

};

{

}

{

}

{

<span id="page-356-0"></span>}

 #include <cstdint> #include <functional>

// Implementation

// Implementation

void F1() noexcept

double y = 0.0;

 A const a{}; function(a);

void F2() noexcept

 Fn(a, y); }; // Compliant

 A const a{}; lambda(a);

// ...

**See also**

357 of 510

double y = 0.0;

// ...

**The std::bind shall not be used.**

void Fn(A const& a, double y) noexcept

auto lambda = [](A const& a) -> void {

**Rule A18-9-1 (required, implementation, automated)**

likely to inline the functions that are created using std::bind.

// \$Id: A18-9-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

auto function = std::bind(&Fn, std::placeholders::\_1, y); // Non-compliant

• Effective Modern C++ [\[13\]](#page-382-12): Item 34: Prefer lambdas to std::bind

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

It is recommended to use lambda expressions instead.

Using the std::bind function makes the function call less readable and may lead to the developer confusing one function parameter with another. Also, compilers are less

**Rule A18-9-2 (required, implementation, automated)**

rvalue. Both functions should be used as follows:

rvalue reference always bounds to rvalue

**reference.**

the purpose of this rule.

<sup>8</sup> explicit A(std::string&& s)

**Rationale**

**Example**

<sup>5</sup> class A

<sup>7</sup> public:

<sup>13</sup> private:

<sup>14</sup> std::string str;

<sup>19</sup> void Fn1(const B& lval)

<sup>22</sup> void Fn1(B&& rval)

<sup>25</sup> template <typename T> <sup>26</sup> void Fn2(T&& param)

<sup>30</sup> template <typename T>

358 of 510

<sup>6</sup> {

<sup>10</sup> { <sup>11</sup> }

12

<sup>15</sup> }; <sup>16</sup> class B

<sup>17</sup> { <sup>18</sup> };

<sup>20</sup> { <sup>21</sup> }

<sup>23</sup> { <sup>24</sup> }

<sup>27</sup> {

<sup>29</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string> <sup>4</sup> #include <utility>

**Forwarding values to other functions shall be done via: (1) std::move if the**

The std::move function unconditionally casts an rvalue reference to rvalue, while the std::forward function does the same if and only if the argument was initialized with an

• std::move should be used for forwarding rvalue references to other functions, as

• std::forward should be used for forwarding forwarding references to other

Note that parameter of type "auto&&" is also considered as a forwarding reference for

functions, as forwarding reference might be bound to lvalue or rvalue

<sup>1</sup> // \$Id: A18-9-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> : str(std::move(s)) // Compliant - forwarding rvalue reference

<sup>28</sup> Fn1(std::forward<T>(param)); // Compliant - forwarding forwarding reference

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**value is an rvalue reference, (2) std::forward if the value is forwarding**

<sup>33</sup> Fn1(std::move(param)); // Non-compliant - forwarding forwarding reference

• HIC++ v4.0 [\[9\]](#page-382-4)[:17.3.2 Use std::forward to forward universal references](http://www.codingstandard.com/rule/17-3-2-use-stdforward-to-forward-universal-references/)

**The std::move shall not be used on objects declared const or const&.**

<sup>1</sup> // \$Id: A18-9-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>10</sup> A a2 = a1; // Compliant - copy constructor is called <sup>11</sup> A a3 = std::move(a1); // Non-compliant - copy constructor is called <sup>12</sup> // implicitly instead of move constructor

If an object is declared const or const&, then it will actually never be moved using the

• HIC++ v4.0 [\[9\]](#page-382-4): [17.3.1 Do not use std::move on objects declared with const or](http://www.codingstandard.com/rule/17-3-1-do-not-use-stdmove-on-objects-declared-with-const-or-const-type/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Effective Modern C++ [\[13\]](#page-382-12): Item 25. Use std::move on rvalue references,

<sup>31</sup> void Fn3(T&& param)

<sup>36</sup> void Fn4() noexcept

<sup>39</sup> B& b2 = b1;

**See also**

**Rationale**

std::move.

**Example**

<sup>3</sup> class A

<sup>7</sup> void F1()

**See also**

359 of 510

<sup>4</sup> {

<sup>6</sup> };

<sup>8</sup> {

<span id="page-358-1"></span><sup>13</sup> }

<sup>2</sup> #include <utility>

<sup>9</sup> const A a1{};

<sup>5</sup> // Implementation

[const& type.](http://www.codingstandard.com/rule/17-3-1-do-not-use-stdmove-on-objects-declared-with-const-or-const-type/)

<sup>34</sup> // via std::move

 Fn2(b2); // fn1(const B&) is called Fn2(std::move(b1)); // fn1(B&&) is called Fn3(b2); // fn1(B&&) is called Fn3(std::move(b1)); // fn1(B&&) is called

std::forward on universal references.

**Rule A18-9-3 (required, implementation, automated)**

<sup>32</sup> {

<sup>35</sup> }

<sup>37</sup> {

<span id="page-358-0"></span><sup>44</sup> }

<sup>38</sup> B b1;

**Rule A18-9-4 (required, implementation, automated)**

be in indeterminate state after the call to std::forward.

<sup>12</sup> f1(std::forward<T1>(t1), std::forward<T2>(t2));

<span id="page-359-0"></span>**6.19 Diagnostics library - partial**

**Rule M19-3-1 (required, implementation, automated)**

**The error indicator errno shall not be used.**

<span id="page-359-2"></span>**6.20 General utilities library - partial**

**Rationale**

**Example**

<sup>7</sup> // ...

**See also**

<sup>8</sup> };

<sup>11</sup> {

<sup>14</sup> };

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <iostream> <sup>4</sup> #include <utility>

<sup>5</sup> template <typename T1, typename T2> <sup>6</sup> void F1(T1 const& t1, T2& t2){

<sup>9</sup> template <typename T1, typename T2>

<sup>10</sup> void F2(T1&& t1, T2&& t2)

<sup>13</sup> ++t2; // Non-compliant

<span id="page-359-1"></span>**6.19.4 Error numbers**

See MISRA C++ 2008 [\[7\]](#page-382-2)

<span id="page-359-3"></span>**6.20.8 Smart pointers**

360 of 510

**An argument to std::forward shall not be subsequently used.**

<sup>1</sup> // \$Id: A18-9-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

Depending on the value category of parameters used in the call, std::forward may result in a move of the parameter. When the value is an lvalue, modifications to the parameter will affect the argument of the caller. If the value is an rvalue, the value may

• HIC++ v4.0 [\[9\]](#page-382-4): [17.3.3 Do not subsequently use the argument to std::forward.](http://www.codingstandard.com/rule/17-3-3-do-not-subsequently-use-the-argument-to-stdforward/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A20-8-1 (required, implementation, automated)**

**pointer.**

**Rationale**

**Example**

<sup>5</sup> void Foo()

<sup>12</sup> void Bar()

**See also**

**Rationale**

**Example**

361 of 510

<sup>3</sup> #include <memory>

<sup>7</sup> uint32\_t \*i = new uint32\_t{5}; <sup>8</sup> std::shared\_ptr<uint32\_t> p1(i);

<sup>9</sup> std::shared\_ptr<uint32\_t> p2(i); // non-compliant

<sup>15</sup> std::shared\_ptr<uint32\_t> p2(p1); //compliant

<sup>14</sup> std::shared\_ptr<uint32\_t> p1 = std::make\_shared<uint32\_t>(5);

[owned pointer value in an unrelated smart pointer](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MEM56-CPP.+Do+not+store+an+already-owned+pointer+value+in+an+unrelated+smart+pointer)

**Rule A20-8-2 (required, implementation, automated)**

states developers intentions and ownership status of the object.

transferring ownership using move semantics.

**A std::unique\_ptr shall be used to represent exclusive ownership.**

2

4

<sup>6</sup> {

<sup>10</sup> } 11

<sup>13</sup> {

<span id="page-360-0"></span><sup>16</sup> }

shall not be created.

**An already-owned pointer value shall not be stored in an unrelated smart**

Smart pointers (e.g. std::shared\_ptr) that allow to manage the same underlying pointer value using multiple smart pointer objects, shall be created in a way that creates a relationship between two smart pointer objects (e.g. via copy assignment). Unrelated smart pointer objects with a pointer value that is owned by another smart pointer object

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): MEM56-CPP: [Do not store an already-](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MEM56-CPP.+Do+not+store+an+already-owned+pointer+value+in+an+unrelated+smart+pointer)

std::unique\_ptr is a smart pointer that owns and manages another object and removes it when it goes out of scope. It has almost no overhead over a raw pointer and clearly

Note: Further usage of the instance of std::unique\_ptr in another scope requires

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A20-8-1.cpp 305588 2018-01-29 11:07:35Z michal.szczepankiewicz \$

// \$Id: A20-8-2.cpp 308981 2018-02-26 08:11:52Z michal.szczepankiewicz \$

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 112: Function return values should not obscure

• C++ Core Guidelines [\[11\]](#page-382-6): F.26: [Use a unique\\_ptr<T> to transfer ownership](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f26-use-a-unique_ptrt-to-transfer-ownership-where-a-pointer-is-needed)

• C++ Core Guidelines [\[11\]](#page-382-6): R.20: [Use unique\\_ptr or shared\\_ptr to represent](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r20-use-unique_ptr-or-shared_ptr-to-represent-ownership)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A(std::uint8\_t xx, std::uint8\_t yy) : x(xx), y(yy) {}

 A\* a = new A(3,5); //non-compliant with A18-5-2 std::unique\_ptr<A> spA = std::make\_unique<A>(3,5);

//non-compliant, not clear if function assumes

//compliant, it is clear that function Bar

std::thread th3{&Bar, std::move(spA)};

{

 }; 

<span id="page-361-0"></span>}

{

struct A

 #include <thread> #include <memory>

 std::uint8\_t x; std::uint8\_t y;

void Foo(A\* obj) { }

int main(void)

//consumes object obj or just uses it

void Bar(std::unique\_ptr<A> obj) { }

 //ownership of the object std::thread th1{&Foo, a}; std::thread th2{&Foo, a};

resource ownership.

[ownership](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r20-use-unique_ptr-or-shared_ptr-to-represent-ownership)

[where a pointer is needed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f26-use-a-unique_ptrt-to-transfer-ownership-where-a-pointer-is-needed)

**Rule A20-8-3 (required, implementation, automated)**

**A std::shared\_ptr shall be used to represent shared ownership.**

//assumes ownership

 th1.join(); th2.join(); th3.join(); return 0;

**See also**

362 of 510

std::shared\_ptr allows to retain shared ownership by keeping multiple std::shared\_ptr instances pointing at the same object. The object is removed when the last std ::shared\_ptr instance goes out of scope. Although reference counting mechanism included brings some overhead over a raw pointer, it clearly states ownership status of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

the object and effectively prevents from possible memory leaks.

A(std::uint8\_t xx, std::uint8\_t yy) : x(xx), y(yy) {}

// \$Id: A20-8-3.cpp 308507 2018-02-21 13:23:57Z michal.szczepankiewicz \$

**Rationale**

**Example**

struct A

 #include <memory> #include <cstdint> #include <thread>

 std::uint8\_t x; std::uint8\_t y;

 void Foo(A\* obj) { } void Bar(A\* obj) { }

 //for deleting object a std::thread th1{&Foo, a}; std::thread th2{&Bar, a};

int main(void)

 th1.join(); th2.join(); th3.join(); th4.join();

<span id="page-362-0"></span>return 0;

363 of 510

 void Foo2(std::shared\_ptr<A> obj) { } void Bar2(std::shared\_ptr<A> obj) { }

 A\* a = new A(3,5); //non-compliant with A18-5-2 std::shared\_ptr<A> spA = std::make\_shared<A>(3,5);

//non-compliant, not clear who is responsible

 //compliant, object spA gets deleted //when last shared\_ptr gets destructed

 std::thread th3{&Foo2, spA}; std::thread th4{&Bar2, spA};

{

 }; 

}

{

• JSF December 2005 [\[8\]](#page-382-3): AV Rule 112: Function return values should not obscure

• C++ Core Guidelines [\[11\]](#page-382-6): R.20: [Use unique\\_ptr or shared\\_ptr to represent](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r20-use-unique_ptr-or-shared_ptr-to-represent-ownership)

**A std::unique\_ptr shall be used over std::shared\_ptr if ownership sharing is**

std::unique\_ptr is more predictable in terms of its destruction, as it happens at the end of the scope unless ownership transfer occurred. It also has lower overhead than a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): F.27: [Use a shared\\_ptr<T> to share ownership](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f27-use-a-shared_ptrt-to-share-ownership)

**Rule A20-8-4 (required, implementation, automated)**

std::shared\_ptr, as it does not keep internal reference counting.

<sup>9</sup> A(std::uint8\_t xx, std::uint8\_t yy) : x(xx), y(yy) {}

<sup>16</sup> auto spA = std::make\_shared<A>(3,5);

<sup>21</sup> void Foo(std::unique\_ptr<A> obj) { } <sup>22</sup> void Bar(std::shared\_ptr<A> obj) { }

<sup>17</sup> //non-compliant, shared\_ptr used only locally

<sup>26</sup> std::shared\_ptr<A> spA = std::make\_shared<A>(3,5); <sup>27</sup> std::unique\_ptr<A> upA = std::make\_unique<A>(4,6);

<sup>29</sup> //compliant, object accesses in parallel

<sup>1</sup> // \$Id: A20-8-4.cpp 308507 2018-02-21 13:23:57Z michal.szczepankiewicz \$

**See also**

resource ownership.

[ownership](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r20-use-unique_ptr-or-shared_ptr-to-represent-ownership)

**not required.**

**Rationale**

**Example**

<sup>7</sup> struct A

<sup>14</sup> void Func()

<sup>24</sup> int main(void)

364 of 510

<sup>3</sup> #include <memory> <sup>4</sup> #include <cstdint> <sup>5</sup> #include <thread>

<sup>10</sup> std::uint8\_t x; <sup>11</sup> std::uint8\_t y;

<sup>18</sup> //without copying it

2

6

<sup>8</sup> {

<sup>12</sup> }; 13

<sup>15</sup> {

<sup>19</sup> } 20

23

28

<sup>25</sup> {

<sup>30</sup> std::thread th1{&Bar, spA}; <sup>31</sup> std::thread th2{&Bar, spA}; <sup>32</sup> std::thread th3{&Bar, spA};

<sup>34</sup> //compliant, object accesses only by 1 thread

• C++ Core Guidelines [\[11\]](#page-382-6): R.21: [Prefer unique\\_ptr over shared\\_ptr unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r21-prefer-unique_ptr-over-shared_ptr-unless-you-need-to-share-ownership)

Using std::make\_unique to create instances of std::unique\_ptr<T> provides object allocation without explicit call of new function, see [A18-5-2.](#page-344-0) It also ensures exception safety in complex expressions and prevents from memory leaks caused by unspecified-

It is allowed to use explicit new function call to create an instance of std::unique\_ptr<T>,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A20-8-5.cpp 308507 2018-02-21 13:23:57Z michal.szczepankiewicz \$

<sup>35</sup> std::thread th4{&Foo, std::move(upA)};

[need to share ownership](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r21-prefer-unique_ptr-over-shared_ptr-unless-you-need-to-share-ownership)

**std::unique\_ptr.**

evaluation order-expressions.

if it requires a custom deleter.

<sup>8</sup> A() { throw std::runtime\_error("example"); }

<sup>9</sup> A(std::uint8\_t xx, std::uint8\_t yy) : x(xx), y(yy) {}

**Rule A20-8-5 (required, implementation, automated)**

**std::make\_unique shall be used to construct objects owned by**

33

36

41

<sup>43</sup> }

 th1.join(); th2.join(); th3.join(); th4.join();

<span id="page-364-0"></span><sup>42</sup> return 0;

**See also**

**Rationale**

**Exception**

**Example**

<sup>6</sup> struct A

365 of 510

5

<sup>7</sup> {

<sup>12</sup> };

<sup>2</sup> #include <memory> <sup>3</sup> #include <cstdint> <sup>4</sup> #include <functional>

<sup>10</sup> std::uint8\_t x; <sup>11</sup> std::uint8\_t y;

13

15

22

29

32

<span id="page-365-0"></span><sup>34</sup> }

<sup>17</sup> {

<sup>16</sup> int main(void)

<sup>18</sup> //compliant

<sup>20</sup> //non-compliant

<sup>27</sup> //compliant, no memory leaks

<sup>30</sup> //compliant by exception

[by unique\\_ptrs](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c150-use-make_unique-to-construct-objects-owned-by-unique_ptrs)

**std::shared\_ptr.**

order expressions.

shared\_ptr using std::allocate\_shared.

**Exception**

366 of 510

b; } );

<sup>33</sup> return 0;

**See also**

**Rationale**

<sup>14</sup> void Foo(std::unique\_ptr<A> a, std::unique\_ptr<A> b) { }

<sup>19</sup> std::unique\_ptr<A> upA = std::make\_unique<A>(4,6);

<sup>21</sup> std::unique\_ptr<A> upA2 = std::unique\_ptr<A>(new A(5,7));

<sup>24</sup> Foo(std::unique\_ptr<A>(new A()), std::unique\_ptr<A>(new A()));

<sup>26</sup> Foo(std::make\_unique<A>(4,6), std::unique\_ptr<A>(new A()));

<sup>28</sup> Foo(std::make\_unique<A>(4,6), std::make\_unique<A>(4,6));

**Rule A20-8-6 (required, implementation, automated)**

**std::make\_shared shall be used to construct objects owned by**

<sup>23</sup> //non-compliant, potential memory leak, as A class constructor throws

<sup>25</sup> //non-compliant, potential memory leak, as A class constructor throws

<sup>31</sup> std::unique\_ptr<A, std::function<void(A\*)>> ptr(new A(4,5), [](A\* b) { delete

• C++ Core Guidelines [\[11\]](#page-382-6): R.23: [Use make\\_unique\(\) to make unique\\_ptrs](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r23-use-make_unique-to-make-unique_ptrs)

• C++ Core Guidelines [\[11\]](#page-382-6): C.150: [Use make\\_unique\(\) to construct objects owned](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c150-use-make_unique-to-construct-objects-owned-by-unique_ptrs)

std::shared\_ptr manages two entities: a control block (for meta data such as reference counter or type-erased deleter) and an allocated object. Using std::make\_shared typically performs a single heap allocation (as it is recommended by the Standard) for both control block and allocated object. std::make\_shared function also provides object allocation without explicit call of new function, see [A18-5-2.](#page-344-0) It also ensures exception safety and prevents from memory leaks caused by unspecified-evaluation-

It is allowed to use explicit new function call to create an instance of std::shared\_ptr, if it requires a custom deleter. It is also allowed to construct objects owned by std::

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A20-8-6.cpp 308507 2018-02-21 13:23:57Z michal.szczepankiewicz \$

A() { throw std::runtime\_error("example"); }

A(std::uint8\_t xx, std::uint8\_t yy) : x(xx), y(yy) {}

void Foo(std::shared\_ptr<A> a, std::shared\_ptr<A> b) { }

std::shared\_ptr<A> upA = std::make\_shared<A>(4,6);

std::shared\_ptr<A> upA2 = std::shared\_ptr<A>(new A(5,7));

Foo(std::shared\_ptr<A>(new A()), std::shared\_ptr<A>(new A()));

Foo(std::make\_shared<A>(4,6), std::shared\_ptr<A>(new A()));

std::shared\_ptr<A> ptr(new A(4,5), [](A\* b) { delete b; } );

**Rule A20-8-7 (required, implementation, non-automated)**

Foo(std::make\_shared<A>(4,6), std::make\_shared<A>(4,6));

//non-compliant, potential memory leak, as A class constructor throws

//non-compliant, potential memory leak, as A class constructor throws

• C++ Core Guidelines [\[11\]](#page-382-6): R.22: [Use make\\_shared\(\) to make shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r22-use-make_shared-to-make-shared_ptrs)

**A std::weak\_ptr shall be used to represent temporary shared ownership.**

A cyclic structure of std::shared\_ptr results in reference counting mechanism never dropping to zero, which prevents from pointed object deallocation. Breaking such

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[11\]](#page-382-6): C.151: [Use make\\_shared\(\) to construct objects owned](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c151-use-make_shared-to-construct-objects-owned-by-shared_ptrs)

**Example**

struct A

{

 }; 

}

<span id="page-366-0"></span>return 0;

**See also**

**Rationale**

367 of 510

{

 #include <memory> #include <cstdint> #include <functional>

 std::uint8\_t x; std::uint8\_t y;

int main(void)

//compliant

//non-compliant

//compliant, no memory leaks

//compliant by exception

[by shared\\_ptrs](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c151-use-make_shared-to-construct-objects-owned-by-shared_ptrs)

cycles is done using std::weak\_ptr which must be converted to std::shared\_ptr in order

// \$Id: A20-8-7.cpp 308795 2018-02-23 09:27:03Z michal.szczepankiewicz \$

to access the referenced object.

template <template <typename> class T, typename U>

using Shared = Base<std::shared\_ptr, T>;

 struct SFooSBar : public Shared<SBarSFoo> {}; struct SBarSFoo : public Shared<SFooSBar> {};

 struct SFooWBar : public Shared<WBarSFoo> {}; struct WBarSFoo : public Weak<SFooWBar> {};

 std::shared\_ptr<SFooSBar> f = std::make\_shared<SFooSBar>(); std::shared\_ptr<SBarSFoo> b = std::make\_shared<SBarSFoo>();

 //non-compliant, both f and b have ref\_count() == 2 //destructors of f and b reduce ref\_count() to 1, //destructors of underlying objects are never called, //so destructors of shared\_ptrs sp are not called

//non-compliant, object 'a' destructor does not call

 std::shared\_ptr<SFooWBar> f2 = std::make\_shared<SFooWBar>(); std::shared\_ptr<WBarSFoo> b2 = std::make\_shared<WBarSFoo>();

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::shared\_ptr<A> a = std::make\_shared<A>();

using Weak = Base<std::weak\_ptr, T>;

struct A : public Shared<A> {};

**Example**

struct Base

T<U> sp;

#include <memory>

template <typename T>

template <typename T>

struct SBarSFoo;

struct WBarSFoo;

int main()

 f->sp = b; b->sp = f;

a->sp = a;

 f2->sp = b2; b2->sp = f2;

368 of 510

//and memory is leaked

//underlying memory destructor

{

 }; 

{

<sup>48</sup> //compliant, b2->sp holds weak\_ptr to f2, so f2 destructor

• C++ Core Guidelines [\[11\]](#page-382-6): R.24: [Use std::weak\\_ptr to break cycles of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r24-use-stdweak_ptr-to-break-cycles-of-shared_ptrs)

**Arguments to character-handling functions shall be representable as an**

This rule applies to the character handling functions in <cctype>. They all take an int parameter as input and specify that its value either shall be EOF or otherwise shall be representable as an unsigned char. On platforms where char is signed, it can have negative values that are not representable as an unsigned char, so that

Thus, this rule mandates that all character arguments passed to such functions shall

Note: Of all the functions in <cctype>, isdigit and isxdigit are the only ones whose behavior does not depend on the currently installed locale. See [A18-0-3](#page-332-0) in

<sup>49</sup> //is able to properly destroy underlying object

<span id="page-368-1"></span>**6.21.8 Null-terminated sequence utilities**

be explicitly cast to unsigned char.

<sup>6</sup> void RemoveDigits\_Bad(std::string& s)

<sup>8</sup> s.erase(std::remove\_if(s.begin(), <sup>9</sup> s.end(), <sup>10</sup> [](char c) {

<sup>12</sup> }),

**Rule A21-8-1 (required, implementation, automated)**

passing a char to such a function can result in undefined behavior.

section [6.18.0](#page-332-0) for a rule concerning the setlocale function.

<sup>1</sup> // \$Id: A21-8-1.cpp 312606 2018-03-21 09:52:14Z jan.babst \$

<sup>11</sup> return std::isdigit(c); // non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

50

<sup>52</sup> }

<sup>51</sup> return 0;

**See also**

[shared\\_ptrs](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r24-use-stdweak_ptr-to-break-cycles-of-shared_ptrs)

<span id="page-368-0"></span>**6.21 Strings library**

**unsigned char.**

**Rationale**

**Example**

369 of 510

5

<sup>7</sup> {

<sup>2</sup> #include <algorithm> <sup>3</sup> #include <cctype> <sup>4</sup> #include <string>

<sup>13</sup> s.cend());

<sup>16</sup> void RemoveDigits\_Good(std::string& s)

<sup>18</sup> s.erase(std::remove\_if(s.begin(), <sup>19</sup> s.end(), <sup>20</sup> [](char c) {

• Rule [A18-0-3](#page-332-0) in section [6.18.0](#page-332-0)

<span id="page-369-0"></span>**6.23 Containers library - partial**

<sup>23</sup> }),

<sup>24</sup> s.cend());

<span id="page-369-1"></span>**6.23.1 General**

**Rationale**

**Example**

4

<sup>6</sup> {

<sup>11</sup> {

370 of 510

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector>

<sup>8</sup> end{v.cend()}; <sup>9</sup> iter != end;

<sup>10</sup> ++iter) // Compliant

<sup>21</sup> return std::isdigit(

<sup>22</sup> static\_cast<unsigned char>(c)); // compliant

[handling functions must be representable as an unsigned char.](https://wiki.sei.cmu.edu/confluence/display/c/STR37-C.+Arguments+to+character-handling+functions+must+be+representable+as+an+unsigned+char)

• cppreference.com [\[16\]](#page-382-9): [Standard library header <cctype>.](http://en.cppreference.com/w/cpp/header/cctype)

**Rule A23-0-1 (required, implementation, automated)**

return to a const\_iterator, removes implicit conversions.

<sup>5</sup> void Fn1(std::vector<std::int32\_t>& v) noexcept

**An iterator shall not be implicitly converted to const\_iterator.**

<sup>1</sup> //% \$Id: A23-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> for (std::vector<std::int32\_t>::const\_iterator iter{v.cbegin()},

The Standard Template Library introduced methods for returning const iterators to containers. Making a call to these methods and immediately assigning the value they

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): STR37-C: [Arguments to character-](https://wiki.sei.cmu.edu/confluence/display/c/STR37-C.+Arguments+to+character-handling+functions+must+be+representable+as+an+unsigned+char)

<sup>14</sup> } 15

<sup>17</sup> {

<sup>25</sup> }

**See also**

// ...

// ...

 end{v.end()}; iter != end;

++iter) // Non-compliant

[converted to a const iterator.](http://www.codingstandard.com/rule/17-4-1-use-const-container-calls-when-result-is-immediately-converted-to-a-const-iterator/)

**iterators, and pointers.**

void Fn2(std::vector<std::int32\_t>& v) noexcept

void Fn3(std::vector<std::int32\_t>& v) noexcept

++iter) // Compliant

for (auto iter{v.cbegin()}, end{v.cend()}; iter != end;

for (std::vector<std::int32\_t>::const\_iterator iter{v.begin()},

**Rule A23-0-2 (required, implementation, automated)**

pointers to container elements which were previously stored.

// \$Id: A23-0-2.cpp 309868 2018-03-02 10:47:23Z jan.babst \$

• HIC++ v4.0 [\[9\]](#page-382-4): [17.4.1 Use const container calls when result is immediately](http://www.codingstandard.com/rule/17-4-1-use-const-container-calls-when-result-is-immediately-converted-to-a-const-iterator/)

Some operations on standard library containers invalidate references, iterators, and

The behavior of the standard library containers and their operations with respect to the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

invalidation of references, iterators, and pointers is well documented, e.g. in [\[16\]](#page-382-9).

**Elements of a container shall only be accessed via valid references,**

 } } 

{

 } } 

{

<span id="page-370-0"></span> } }

// ...

**See also**

**Rationale**

**Example**

void f()

371 of 510

 #include <algorithm> #include <cstdint> #include <list> #include <vector>

{

{

<sup>8</sup> {

10

12

17

<sup>19</sup> } 20

<sup>22</sup> {

<sup>30</sup> }

24

<sup>21</sup> void g()

<sup>26</sup> l.remove(7); <sup>27</sup> l.push\_back(9);

**See also**

<sup>15</sup> v.push\_back(8); <sup>16</sup> v.push\_back(9);

<sup>18</sup> \*it = 42; // Non-compliant

<sup>9</sup> std::vector<int32\_t> v{0, 1, 2, 3, 4, 5, 6, 7};

<sup>14</sup> // and thus may invalidate the iterator it.

<sup>23</sup> std::list<int32\_t> l{0, 1, 2, 3, 4, 5, 6, 7};

<sup>29</sup> // l is now {0, 1, 2, 3, 4, 42, 6, 9 }

<span id="page-371-0"></span>**6.25 Algorithms library**

<span id="page-371-1"></span>**6.25.1 General**

**Rationale**

algorithms.

372 of 510

<sup>25</sup> auto it = std::find(l.begin(), l.end(), 5); // \*it is 5

<sup>28</sup> \*it = 42; // Compliant - previous operations do not invalidate iterators

[pointers, and iterators to reference elements of a container.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR51-CPP.+Use+valid+references%2C+pointers%2C+and+iterators+to+reference+elements+of+a+container)

[pointers, and iterators to reference elements of a basic\\_string.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/STR52-CPP.+Use+valid+references%2C+pointers%2C+and+iterators+to+reference+elements+of+a+basic_string)

• cppreference.com [\[16\]](#page-382-9): [Containers library. Iterator invalidation.](http://en.cppreference.com/w/cpp/container)

**Rule A25-1-1 (required, implementation, automated)**

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): CTR51-CPP: [Use valid references,](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR51-CPP.+Use+valid+references%2C+pointers%2C+and+iterators+to+reference+elements+of+a+container)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): STR52-CPP: [Use valid references,](https://wiki.sei.cmu.edu/confluence/display/cplusplus/STR52-CPP.+Use+valid+references%2C+pointers%2C+and+iterators+to+reference+elements+of+a+basic_string)

**Non-static data members or captured values of predicate function objects**

Generic algorithms available in the C++ Standard Library accept a predicate function object. The ISO/IEC 14882:2014 C++ Language Standard states that it is implementation-defined whether predicate function objects can be copied by the STL

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**that are state related to this object's identity shall not be copied.**

<sup>11</sup> auto it = std::find(v.begin(), v.end(), 5); // \*it is 5

<sup>13</sup> // These calls may lead to a reallocation of the vector storage

To prevent from unexpected results while using predicate function objects, any such

• implement a function call operator that is const and does not modify any data

• be passed to an STL algorithm wrapped as a std::reference\_wrapper.

members or captured values that have a mutable specifier.

class ThirdElemPred : public std::unary\_function<int, bool>

class ThirdElemPred2 : public std::unary\_function<int, bool>

class ValueFivePred: public std::unary\_function<int, bool>

bool operator()(const int& v) const { return v == 5; }

//compliant, const call operator that does not

//non-compliant, predicate object state modified

//display values that are NOT to be removed

//modify the predicate object state

bool operator()(const int &) const { return (++timesCalled) == 3; }

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

bool operator()(const int &) { return (++timesCalled) == 3; }

ThirdElemPred() : timesCalled(0) {}

//modifies the predicate object field

ThirdElemPred2() : timesCalled(0) {}

mutable size\_t timesCalled;

void F1(std::vector<int> v)

int timesCalled = 0;

 //non-compliant, const call operator that //modifies the mutable predicate object field

//non-compliant, non-const call operator that

//% \$Id: A25-1-1.cpp 309784 2018-03-01 20:18:29Z michal.szczepankiewicz \$

object shall either:

 #include <iostream> #include <vector> #include <algorithm> #include <functional> #include <iterator>

**Example**

{

public:

private:

public:

private:

public:

 }; 

{

 }; 

{

373 of 510

 }; 

{

size\_t timesCalled;

std::copy(v.begin(), std::remove\_if(v.begin(), v.end(), [timesCalled](const

 std::copy(v.begin(), std::remove\_if(v.begin(), v.end(), ThirdElemPred()), std ::ostream\_iterator<std::vector<int>::value\_type>(std::cout, " ") );

 std::copy(v.begin(), std::remove\_if(v.begin(), v.end(), ThirdElemPred2()), std::ostream\_iterator<std::vector<int>::value\_type>(std::cout, " ") );

 std::copy(v.begin(), std::remove\_if(v.begin(), v.end(), std::ref(pred)), std ::ostream\_iterator<std::vector<int>::value\_type>(std::cout, " ") );

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

vector<int>::value\_type>(std::cout, " ") );

//non-compliant, predicate object state modified

//non-compliant, predicate object state modified

 //compliant, predicate object that has its state //modified is passed as a std::reference\_wrapper

std::vector<int> v{0, 1, 2, 3, 4, 5, 6, 7, 8, 9};

//output for g++-5.5, correct result only for F3

std::cout << std::endl;

void F2(std::vector<int> v)

std::cout << std::endl;

void F22(std::vector<int> v)

std::cout << std::endl;

void F3(std::vector<int> v)

std::cout << std::endl;

ThirdElemPred pred;

 //F1 0 1 3 4 6 7 8 9 //F2 0 1 3 4 6 7 8 9 //F22 0 1 3 4 6 7 8 9 //F3 0 1 3 4 5 6 7 8 9

int main(void)

 F1(v); F2(v); F22(v); F3(v);

return 0;

**See also**

374 of 510

 } 

{

 } 

{

 } 

{

 } 

{

}

int &) mutable { return (++timesCalled) == 3; }), std::ostream\_iterator<std::

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): CTR58-CPP: [Predicate function objects](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR58-CPP.+Predicate+function+objects+should+not+be+mutable)

**Ordering predicates used with associative containers and STL sorting and**

Ordering predicates that can be passed to associative containers or sorting STL algorithms and related operations must fulfill requirements for a strict weak ordering,

Ordering predicates not adhering to these requirements will result in these algorithms

not working correctly, which may include infinite loops and other erratic behavior.

<sup>1</sup> //% \$Id: A25-4-1.cpp 309738 2018-03-01 15:08:00Z michal.szczepankiewicz \$

[should not be mutable](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR58-CPP.+Predicate+function+objects+should+not+be+mutable)

**Rationale**

**Example**

<sup>7</sup> int main(void)

<sup>13</sup> //returns 0

<sup>19</sup> //returns 1

<sup>22</sup> return 0;

375 of 510

<sup>3</sup> #include <functional> <sup>4</sup> #include <iostream> <sup>5</sup> #include <set>

<sup>10</sup> //for equal values

<sup>12</sup> auto r = s.equal\_range(5);

<sup>17</sup> std::set<int> s2{2, 5, 8}; <sup>18</sup> auto r2 = s2.equal\_range(5);

2

6

15

21

<sup>8</sup> {

e.g.:

<span id="page-374-0"></span>**6.25.4 Sorting and related operations**

• irreflexivity: FOR ALL x: x < x == false

• assymetry: FOR ALL x, y: if x < y then !(y < x)

<sup>9</sup> //non-compliant, given predicate does not return false

<sup>14</sup> std::cout << std::distance(r.first, r.second) << std::endl;

<sup>20</sup> std::cout << std::distance(r2.first, r2.second) << std::endl;

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>11</sup> std::set<int, std::greater\_equal<int>> s{2, 5, 8};

<sup>16</sup> //compliant, using default std::less<int>

• transitivity: FOR ALL x, y, z: if x < y && y < z then x < z

• cppreference.com [\[16\]](#page-382-9): [C++ concepts: Predicate](http://en.cppreference.com/w/cpp/concept/Predicate)

**Rule A25-4-1 (required, implementation, non-automated)**

**related algorithms shall adhere to a strict weak ordering relation.**

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): CTR57-CPP: [Provide a valid ordering](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR57-CPP.+Provide+a+valid+ordering+predicate)

• cppreference.com [\[16\]](#page-382-9): [C++ concepts: Compare](http://en.cppreference.com/w/cpp/concept/Compare)

**Rule A26-5-1 (required, implementation, automated)**

**Pseudorandom numbers shall not be generated using std::rand().**

functionalities from <random> is recommended instead of using std::rand().

<sup>1</sup> // \$Id: A26-5-1.cpp 311495 2018-03-13 13:02:54Z michal.szczepankiewicz \$

<sup>13</sup> std::cout << "Random value using std::rand(): " << r1 << std::endl;

<sup>19</sup> std::cout << "Random value using std::random\_device: " << r2 << std::endl;

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Using a pseudo-random sequence of numbers requires that it is generated with good statistical properties. Some implementations of std::rand() function have a comparatively short cycle, as a result the numbers can be predictable. Using

Note: std::random\_shuffle should not be used, as it is deprecated since C++14 (see [A1-1-1\)](#page-32-1) and one of the available overloads is often implemented in terms of std::rand.

<span id="page-375-0"></span>**6.26.5 Random number generation**

<sup>23</sup> }

**See also**

**Rationale**

**Example**

<sup>9</sup> int main()

<span id="page-375-1"></span><sup>21</sup> return 0;

376 of 510

 #include <cstdlib> #include <cstdint> #include <ctime> #include <iostream> #include <random>

<sup>11</sup> std::srand(std::time(nullptr));

<sup>18</sup> int r2 = ud(eng); //compliant

<sup>15</sup> std::random\_device rd;

<sup>12</sup> int r1 = std::rand() % 100; //non-compliant

<sup>17</sup> std::uniform\_int\_distribution<int> ud{0, 100};

<sup>16</sup> std::default\_random\_engine eng{rd()};

2

8

14

20

<sup>22</sup> }

<sup>10</sup> {

[predicate](https://wiki.sei.cmu.edu/confluence/display/cplusplus/CTR57-CPP.+Provide+a+valid+ordering+predicate)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): MSC50-CPP: [Do not use std::rand\(\) for](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MSC50-CPP.+Do+not+use+std%3A%3Arand%28%29+for+generating+pseudorandom+numbers)

Using a pseudo-random number generator gives different results that depend on a used seed value. Initializing random number engines by default initializes pseudorandom generator with a *default\_seed* constant value. However, this can be not obvious for a developer and can lead to unexpected program behaviour (generating

For consistent testing purposes it can be convenient to seed the random number engine with a fixed value to get a deterministic sequence, but never within production

**See also**

**Rationale**

**Exception**

**Example**

<sup>6</sup> int main()

<sup>3</sup> #include <iostream> <sup>4</sup> #include <random>

<sup>8</sup> std::random\_device rd;

<sup>11</sup> int r1 = ud(eng);

<sup>17</sup> int r2 = ud2(eng);

<sup>20</sup> return 0;

**See also**

377 of 510

2

5

13 14

19

<sup>21</sup> }

<sup>7</sup> {

[generating pseudorandom numbers.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MSC50-CPP.+Do+not+use+std%3A%3Arand%28%29+for+generating+pseudorandom+numbers)

**Rule A26-5-2 (required, implementation, automated) Random number engines shall not be default-initialized.**

the same random sequences among different program executions).

code where real randomness is required, e.g. for security reasons.

<sup>9</sup> std::default\_random\_engine eng{rd()}; //compliant <sup>10</sup> std::uniform\_int\_distribution<int> ud{0, 100};

<sup>15</sup> std::default\_random\_engine eng2{}; //non-compliant <sup>16</sup> std::uniform\_int\_distribution<int> ud2{0, 100};

[generator is properly seeded.](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MSC51-CPP.+Ensure+your+random+number+generator+is+properly+seeded)

<sup>1</sup> // \$Id: A26-5-2.cpp 311495 2018-03-13 13:02:54Z michal.szczepankiewicz \$

<sup>12</sup> std::cout << "Random value using std::random\_device: " << r1 << std::endl;

<sup>18</sup> std::cout << "Random value using std::random\_device: " << r2 << std::endl;

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): MSC51-CPP: [Ensure your random number](https://wiki.sei.cmu.edu/confluence/display/cplusplus/MSC51-CPP.+Ensure+your+random+number+generator+is+properly+seeded)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<span id="page-377-0"></span>**6.27 Input/output library - partial**

**Rule M27-0-1 (required, implementation, automated)**

**The stream input/output library <cstdio> shall not be used.**

**Rule A27-0-1 (required, implementation, non-automated) Inputs from independent components shall be validated.**

memory locations or execute code with permissions of the process.

dedicated libraries (e.g. boost::format or libfmt).

<sup>7</sup> static const char format[] = "Name: %s ."; <sup>8</sup> size\_t len = strlen(name) + sizeof(format);

<sup>9</sup> char\* msg = new char[len];

<sup>11</sup> if (msg == nullptr)

<sup>16</sup> std::int32\_t ret = <sup>17</sup> snprintf(msg, <sup>18</sup> len, <sup>19</sup> format,

<sup>22</sup> if (ret < 0)

378 of 510

<sup>13</sup> // Handle an error

An "attacker" who fully or partially controls the content of an application's buffer can crash the process, view the content of the stack, view memory content, write to random

This rule concerns network inputs, as well as inputs that are received from other

Note: If more advanced style formatting is required, this can be done using C++

processes or other software components over IPC or through component APIs.

<sup>1</sup> // \$Id: A27-0-1.cpp 311495 2018-03-13 13:02:54Z michal.szczepankiewicz \$

<sup>5</sup> void F1(const char\* name) // name restricted to 256 or fewer characters

<sup>20</sup> name); // Non-compliant - no additional check for overflows

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-377-1"></span>**6.27.1 General**

**Rationale**

**Example**

<sup>6</sup> {

10

15

21

<sup>12</sup> {

<sup>14</sup> }

<sup>2</sup> #include <cstring> <sup>3</sup> #include <cstdint> <sup>4</sup> #include <cstdio>

See MISRA C++ 2008 [\[7\]](#page-382-2)

{

}

{

}

}

{

}

{

}

**See also**

**Rationale**

**Example**

void F1()

379 of 510

{

 #include <iostream> #include <string> #include <list>

std::string string1;

// Handle an error

// Handle truncated output

static const char format[] = "Name: %s .";

 //compliant, untrusted input not passed //as a part of vulnerable format string

**C-style strings shall not be used.**

 fprintf(stderr, format, name); // Compliant - untrusted input passed as one // of the variadic arguments, not as part of

• SEI CERT C++ [\[10\]](#page-382-5): [FIO30-C. Exclude user input from format strings.](https://www.securecoding.cert.org/confluence/display/c/FIO30-C.+Exclude+user+input+from+format+strings)

It is required that an underlying buffer for a C-style string needs to be of sufficient size to hold character data and a null terminator. In addition, a C-style string implies all other disadvantages of built-in arrays (see [A18-1-1](#page-334-0) in section [6.18.1\)](#page-334-0). Using std:: string provides correct memory allocation, copying, gradual expansion and iteration. It

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

is self-explanatory in terms of ownership and offers more readable interface.

// \$Id: A27-0-4.cpp 311495 2018-03-13 13:02:54Z michal.szczepankiewicz \$

// vulnerable format string

**Rule A27-0-4 (required, implementation, automated)**

else if (ret >= len)

fprintf(stderr, msg);

void F2(const char\* name)

void F3(const std::string& name)

std::cerr << "Name: " << name;

delete[] msg;

std::string string2;

ret.push\_back(s);

std::list<std::string> ret;

 } 

{

{

}

}

<span id="page-379-0"></span>return ret;

**terminator.**

**Rationale**

project.

**Example**

{

}

{

}

380 of 510

 #include <iostream> #include <string> void F1() noexcept

char buffer[10];

void F2() noexcept

 std::string string1; std::string string2;

void F3(std::istream& in) noexcept

**See also**

std::cin >> string1 >> string2; // Compliant - no buffer overflows

//read a single word until it is different from the given terminator sequence

• C++ Core Guidelines [\[11\]](#page-382-6): SL.str.1: [Use std::string to own character sequences.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#slstr1-use-stdstring-to-own-character-sequences)

To prevent buffer overflows, it needs to be ensured that the destination is of sufficient

Note that C-style string requires additional space for null character to indicate the end

Note: This rule is deliberately redundant, in case the rule [A27-0-4](#page-0-0) is disabled in a

**A C-style string shall guarantee sufficient space for data and the null**

std::list<std::string> F2(const std::string& terminator)

for (std::string s; std::cin >> s && s != terminator; )

**Rule A27-0-2 (advisory, implementation, automated)**

size to hold the character data to be copied and the null terminator.

// \$Id: A27-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

std::cin >> string1 >> string2; // Compliant - no buffer overflows

std::cin >> buffer; // Non-compliant - this could lead to a buffer overflow

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

of the string, while the C++ std::basic\_string does that implicitly.

{

 try {

}

{

}

}

{

 try {

}

{

}

**See also**

**Rationale**

381 of 510

}

char buffer[32];

in.read(buffer, sizeof(buffer));

std::string str(buffer); // Non-compliant - if 'buffer' is not null

// to undefined behavior.

<span id="page-380-0"></span>std::string str(buffer, in.gcount()); // Compliant

[sufficient space for character data and the null terminator.](https://www.securecoding.cert.org/confluence/display/cplusplus/STR50-CPP.+Guarantee+that+storage+for+strings+has+sufficient+space+for+character+data+and+the+null+terminator)

**Rule A27-0-3 (required, implementation, automated)**

**without an intervening flush or positioning call.**

of class basic\_filebuf<charT, traits>:

// terminated, then constructing std::string leads

• SEI CERT C++ [\[10\]](#page-382-5): [STR50-CPP. Guarantee that storage for strings has](https://www.securecoding.cert.org/confluence/display/cplusplus/STR50-CPP.+Guarantee+that+storage+for+strings+has+sufficient+space+for+character+data+and+the+null+terminator)

**Alternate input and output operations on a file stream shall not be used**

There are following restrictions on reading and writing operations called for an object

fflush function or to a file positioning function (fseek, fsetpos, or rewind).

— AUTOSAR CONFIDENTIAL —

• output shall not be directly followed by input without an intervening call to the

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

catch (std::ios\_base::failure&)

void F4(std::istream& in) noexcept

in.read(buffer, sizeof(buffer));

catch (std::ios\_base::failure&)

// Handle an error

// Handle an error

char buffer[32];

• input shall not be directly followed by output without an intervening call to a file

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): FIO39-C: [Do not alternately input and](https://wiki.sei.cmu.edu/confluence/display/c/FIO39-C.+Do+not+alternately+input+and+output+from+a+stream+without+an+intervening+flush+or+positioning+call)

• SEI CERT C++ Coding Standard [\[10\]](#page-382-5): FIO50-CPP: [Do not alternately input and](https://wiki.sei.cmu.edu/confluence/display/cplusplus/FIO50-CPP.+Do+not+alternately+input+and+output+from+a+file+stream+without+an+intervening+positioning+call)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[output from a stream without an intervening flush or positioning call](https://wiki.sei.cmu.edu/confluence/display/c/FIO39-C.+Do+not+alternately+input+and+output+from+a+stream+without+an+intervening+flush+or+positioning+call)

[output from a file stream without an intervening positioning call](https://wiki.sei.cmu.edu/confluence/display/cplusplus/FIO50-CPP.+Do+not+alternately+input+and+output+from+a+file+stream+without+an+intervening+positioning+call)

It is recommended to use a file stream either for output (std::ofstream) or input(std:: ifstream) and not for both in the same context. This avoids the mentioned problem

positioning function, unless the input operation encounters end-of-file.

<sup>1</sup> // \$Id: A27-0-3.cpp 311495 2018-03-13 13:02:54Z michal.szczepankiewicz \$

altogether.

**Example**

<sup>3</sup> #include <fstream> <sup>4</sup> #include <string>

<sup>10</sup> f << "Output"; <sup>11</sup> std::string str1;

<sup>19</sup> return 0;

**See also**

382 of 510

<sup>14</sup> f << "More output"; <sup>15</sup> std::string str2;

<sup>8</sup> std::fstream f("testfile");

<sup>12</sup> f >> str1; // non-compliant

<sup>16</sup> f.seekg(0, std::ios::beg); <sup>17</sup> f >> str2; //compliant

<sup>6</sup> int main(void)

2

5

9

13

18

<sup>20</sup> }

<sup>7</sup> {

[1] *ISO/IEC 14882:2003, The C++ Standard Incorporating Technical Corrigendum 1*,

<span id="page-382-10"></span>[2] *ISO/IEC 14882:2011, ISO International Standard ISO/IEC 14882:2011(E) - Programming Language C++*, International Organization of Standardization, 2011.

<span id="page-382-1"></span>[3] *ISO/IEC 14882:2014, ISO International Standard ISO/IEC 14882:2014(E) - Programming Language C++*, International Organization for Standardization, 2016.

[4] *ISO 26262-6, Road vehicles - Functional safety - Part 6: Product development at*

<span id="page-382-14"></span>[5] *ISO 26262-6, Road vehicles - Functional safety - Part 6: Product development at*

<span id="page-382-8"></span>[6] *ISO 26262-8, Road vehicles - Functional safety - Part 8: Supporting processes*,

<span id="page-382-2"></span>[7] *MISRA C++:2008 Guidelines for the use of the C++ language in critical systems*,

<span id="page-382-3"></span>[8] *Joint Strike Fighter Air Vehicle C++ Coding Standards for the System Development and Demonstration Program*, Document Number 2RDU00001 Rev C, Lockheed

<span id="page-382-5"></span><span id="page-382-4"></span>[9] *High Integrity C++ Coding Standard Version 4.0*, Programming Research Ltd, 2013.

[10] *Software Engineering Institute CERT C++ Coding Standard*, Software

<span id="page-382-16"></span>[13] Scott Meyers, *Effective Modern C++*, ISBN: 978-1-491-90399-5, O'Reilly, 2015.

[14] Bjarne Stroustrup, *The C++ Programming Language, Fourth Edition*, ISBN: 978-

<span id="page-382-15"></span>[15] Joshua Bloch, *Effective Java, Second Edition*, ISBN: 978-0321356680, Addison-

<span id="page-382-9"></span>[16] *cppreference.com, online reference for the C and C++ languages and standard*

[18] *open-std.org, site holding a number of web pages for groups producing open*

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Engineering Institute Division at Carnegie Mellon University, 2016.

<span id="page-382-6"></span>[11] Bjarne Stroustrup, Herb Sutter, *C++ Core Guidelines*, 2017.

*the software level*, International Organization for Standardization, 2011.

*the software level*, International Organization for Standardization, 2011.

International Organization for Standardization, 2003.

International Organization for Standardization, 2011.

Martin Corporation, 2005.

Wesley, 2008

*libraries*, 2017

*standards*, 2017

383 of 510

<span id="page-382-12"></span><span id="page-382-7"></span>[12] *Google C++ Style Guide*, Google, 2017.

0-321-56384-2, Addison-Wesley, 2013.

<span id="page-382-13"></span><span id="page-382-11"></span>[17] *stackoverflow.com, community of programmers*, 2017

The Motor Industry Software Reliability Association, 2008.

<span id="page-382-0"></span>**7 References**

**Bibliography**

<span id="page-383-0"></span>[19] *IEC 61508-3, Functional safety of electrical/electronic/programmable electronic safety-related systems – Annex C, Overview of techniques and measures for achieving software safety integrity*, International Electrotechnical Commission,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2010.

384 of 510

<span id="page-384-0"></span>**A Allocation of rules to work products**

of software architectural design specification.

<span id="page-384-1"></span>**A.1 Rules allocated to architecture**

385 of 510

specification, software unit design specification, toolchain and others).

This chapter lists the rules that are allocated to ISO 26262 work products or activities that are impacted by the usage of C++ (in particular for software architectural design

The rules listed below can be used as guidelines for peforming those activities or as checklists for performing reviews. For example, it can be used for performing the review

A2-3-1 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [37](#page-36-1)

A2-8-1 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [43](#page-42-0)

A2-8-2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [44](#page-42-0)

M2-10-1 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [44](#page-43-0)

A2-10-1. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [.44](#page-43-0)

A2-13-1. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [.50](#page-48-1)

A2-13-6. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [.50](#page-49-0)

M2-13-2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [51](#page-50-0)

M2-13-3 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [51](#page-50-0)

M2-13-4 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [52](#page-50-0)

A2-13-3. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [.53](#page-52-0)

A2-13-4. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [.53](#page-52-1)

A3-1-1 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [54](#page-53-1)

A3-1-2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [55](#page-54-0)

A3-1-3 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [56](#page-54-1)

A4-10-1. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [.73](#page-72-0)

A15-0-1 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [260](#page-259-0)

A15-0-2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [264](#page-263-0)

A15-0-4 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [268](#page-267-0)

A15-0-5 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [271](#page-269-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

**rule:**

2 - Small differences [M0-1-2](#page-19-2) Note about

1 - Identical [M0-1-1](#page-19-2) -

1 - Identical [M0-1-3](#page-19-2) -

1 - Identical [M0-1-4](#page-19-2) -

3 - Significant differences [A0-1-6](#page-0-0) Obligation

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Comment:**

added.

constexpr functions

level changed to

"Advisory".

1. Identical (only for MISRA C++): the rule text, rationale, exceptions, code example are identical. Only the rule classification can be different. There can be also an

2. Small differences: the content of the rule is included by AUTOSAR C++14 rules

3. Significant differences: the content of the rule is included by AUTOSAR C++14

4. Rejected: the rule in the referred document is rejected by AUTOSAR C++14

6. Implemented (only for ISO 26262): A clause is implemented by the AUTOSAR

7. Partially implemented (only for ISO 26262): A clause covered to some extent that

8. Not applicable (only for ISO 26262): A clause that is out of scope of this

MISRA C++:2008 [\[7\]](#page-382-2) is a required prerequisite for readers of the document. MISRA

The following table demonstrates the traceability to MISRA C++:2008. This is not considered as a reproduction of a part of MISRA C++:2008, but a mean to compare

— AUTOSAR CONFIDENTIAL —

5. Not yet analyzed: The rule is not yet analyzed in the current release.

additional note with clarifications.

rules with significant differences.

is in scope of this document.

<span id="page-400-0"></span>**B.1 Traceability to MISRA C++:2008**

C++:2008 can be purchased over MISRA web store.

**MISRA Rule: Relation type: Related**

with minor differences.

guidelines.

C++14 rules.

document.

the two standards.

contain unreachable code.

contain infeasible paths.

contain unused variables.

having only one use.

401 of 510

0-1-1 (Required) A project shall not

0-1-2 (Required) A project shall not

0-1-3 (Required) A project shall not

0-1-4 (Required) A project shall not contain non-volatile POD variables

0-1-5 (Required) A project shall not contain unused type declarations.

2 - Small differences [A0-1-1](#page-19-2) Example reworked.

[A0-1-2](#page-21-0)

2 - Small differences [A0-1-2](#page-21-0) Rationale

1 - Identical [M0-1-8](#page-22-0) -

1 - Identical [M0-1-9](#page-22-0) -

3 - Significant differences [A0-1-4](#page-24-0) Unused

3 - Significant differences [A0-1-5](#page-26-0) Unused

1 - Identical [M0-2-1](#page-28-0) -

1 - Identical [M0-3-1](#page-28-1) -

1 - Identical [M0-3-2](#page-28-1) -

1 - Identical [M0-4-1](#page-29-0) -

1 - Identical [M0-4-2](#page-29-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [M0-1-10,](#page-22-0)

0-1-6 (Required) A project shall not contain instances of non-volatile variables being given values that are

0-1-7 (Required) The value returned by a function having a non-void return type that is not an overloaded operator

0-1-8 (Required) All functions with void return type shall have external side

0-1-9 (Required) There shall be no

0-1-10 (Required) Every defined function shall be called

0-1-11 (Required) There shall be no unused parameters (named or unnamed) in non-virtual functions.

0-1-12 (Required) There shall be no unused parameters (named or unnamed) in the set of parameters for a virtual function and all the functions

0-2-1 (Required) An object shall not be assigned to an overlapping object.

0-3-1 (Document) Minimization of runtime failures shall be ensured by the use of at least one of: (a) static analysis tools/techniques; (b) dynamic analysis tools/techniques; (c) explicit coding of checks to handle run-time

0-3-2 (Required) If a function generates error information, then that error information shall be tested.

0-4-1 (Document) Use of scaledinteger or fixed-point arithmetic shall

0-4-2 (Document) Use of floating-point arithmetic shall be documented.

never subsequently used.

shall always be used.

effect(s).

dead code.

at least once.

that override it.

faults.

402 of 510

be documented.

critical and safety-related systems AUTOSAR AP Release 18-10

reformulated.

Rule divided into: (1) Identical rule with obligation level "Advisory", (2) Rule with obligation level

which applies to static functions and private methods.

are allowed to be

are allowed to be

"Required"

parameters

unnamed.

parameters

unnamed.

3 - Significant differences [A0-4-1](#page-29-0) Specified that

2 - Small differences [A1-1-1](#page-32-1) Specified that the

3 - Significant differences [A0-4-2](#page-30-0) Specified that

2 - Small differences [A2-5-1](#page-37-0) All trigraphs listed

3 - Significant differences [A2-5-2](#page-38-0) Obligation

2 - Small differences [A2-7-1](#page-39-0) Commenting-

2 - Small differences [A2-7-1](#page-39-0) Obligation

2 - Small differences [A2-10-1](#page-43-0) Added a note to

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1 - Identical [M2-7-1](#page-39-0) -

1 - Identical [M2-10-1](#page-43-0) -

— AUTOSAR CONFIDENTIAL —

1 - Identical [M1-0-2](#page-33-0) -

3 - Significant differences [A2-3-1](#page-36-1)

0-4-3 (Document) Floating-point implementations shall comply with a

1-0-1 (Required) All code shall conform to ISO/IEC 14882:2003 "The C++ Standard Incorporating Technical

1-0-2 (Document) Multiple compilers shall only be used if they have a

1-0-3 (Document) The implementation of integer division in the chosen compiler shall be determined and

2-2-1 (Document) The character set and the corresponding encoding shall

2-3-1 (Required) Trigraphs shall not be

2-5-1 (Advisory) Digraphs should not

2-7-1 (Required) The character sequence /\* shall not be used within a C-style comment.

2-7-2 (Required) Sections of code shall not be commented out using C-style

2-7-3 (Advisory) Sections of code should not be "commented out" using

2-10-1 (Required) Different identifiers shall be typographically unambiguous.

2-10-2 (Required) Identifiers declared in an inner scope shall not hide an identifier declared in an outer scope.

common, defined interface.

defined floating-point standard.

Corrigendum 1".

documented.

be documented.

used.

be used.

comments.

403 of 510

C++ comments.

critical and safety-related systems AUTOSAR AP Release 18-10

> floating-point implementations need to comply with IEEE 754 standard.

> code shall conform to ISO/IEC 14882:2014.

> the implementation of integer division shall comply with the C++ Language

> in rationale. Example extended.

> level changed to

out code sections is not allowed.

level changed to

rationale. Example

extended.

"Required". Commentingout code sections is not allowed.

"Required".

Standard.

4 - Rejected This rule is

4 - Rejected This rule is

2 - Small differences [A2-13-1](#page-48-1) Standard changed

2 - Small differences [A2-13-2](#page-50-0) Example extended.

2 - Small differences [A3-1-4](#page-54-1) Specified that

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A3-1-1](#page-53-1) Rationale

3 - Significant differences [A2-10-4](#page-0-0) Obligation

2 - Small differences [A2-10-6](#page-45-0)

1 - Identical [M2-13-2](#page-50-0) -

1 - Identical [M2-13-3](#page-50-0) -

1 - Identical [M2-13-4](#page-50-0) -

1 - Identical [M3-1-2](#page-54-1) -

1 - Identical [M3-2-1](#page-58-0) -

1 - Identical [M3-2-2](#page-58-0) -

1 - Identical [M3-2-3](#page-58-0) -

— AUTOSAR CONFIDENTIAL —

2-10-3 (Required) A typedef name (including qualification, if any) shall be

2-10-4 (Required) A class, union or enum name (including qualification, if any) shall be a unique identifier.

2-10-5 (Advisory) The identifier name of a non-member object or function with static storage duration should not

2-10-6 (Required) If an identifier refers to a type, it shall not also refer to an object or a function in the same scope.

2-13-1 (Required) Only those escape sequences that are defined in ISO/IEC

2-13-2 (Required) Octal constants (other than zero) and octal escape sequences (other than "\0" ) shall not

2-13-3 (Required) A "U" suffix shall be applied to all octal or hexadecimal integer literals of unsigned type.

2-13-4 (Required) Literal suffixes shall

2-13-5 (Required) Narrow and wide string literals shall not

3-1-1 (Required) It shall be possible to include any header file in multiple translation units without violating the

3-1-2 (Required) Functions shall not be

3-1-3 (Required) When an array is declared, its size shall either be stated explicitly or defined implicitly by

3-2-1 (Required) All declarations of an object or function shall have

3-2-2 (Required) The One Definition

3-2-3 (Required) A type, object or function that is used in multiple translation units shall be declared in

14882:2003 shall be used.

a unique identifier.

be reused.

be used.

be upper case.

be concatenated.

One Definition Rule.

initialization.

compatible types.

Rule shall not be violated.

one and only one file.

404 of 510

declared at block scope.

critical and safety-related systems AUTOSAR AP Release 18-10

considered as too

considered as too

level changed to "Required". Scope of the rule

to ISO/IEC 14882:2014.

reformulated. Example extended.

this rule applies to arrays with external linkage only.

restrictive.

restrictive.

changed.

2 - Small differences [A3-3-1](#page-59-0) Added a note to

1 - Identical [M3-2-4](#page-58-0) -

1 - Identical [M3-3-2](#page-63-2) -

1 - Identical [M3-4-1](#page-63-0) -

1 - Identical [M3-9-1](#page-66-0) -

3 - Significant differences [M3-9-1](#page-66-0) Rule

1 - Identical [M3-9-3](#page-67-2) -

1 - Identical [M4-5-1](#page-67-1) -

1 - Identical [M4-5-3](#page-70-1) -

1 - Identical [M4-10-1](#page-72-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A4-5-1](#page-67-1) Changed the rule

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3-2-4 (Required) An identifier with external linkage shall have exactly one

3-3-1 (Required) Objects or functions with external linkage shall be declared

3-3-2 (Required) If a function has internal linkage then all re-declarations shall include the static storage class

3-4-1 (Required) An identifier declared to be an object or type shall be defined in a block that minimizes its visibility.

3-9-1 (Required) The types used for an object, a function return type, or a function parameter shall be token-fortoken identical in all declarations and

3-9-2 (Advisory) typedefs that indicate size and signedness should be used in place of the basic numerical types.

3-9-3 (Required) The underlying bit representations of floating-point values

4-5-1 (Required) Expressions with type bool shall not be used as operands to built-in operators other than the assignment operator =, the logical operators &&, ||, !, the equality operators == and !=, the unary & operator, and the conditional operator.

4-5-2 (Required) Expressions with type enum shall not be used as operands to built-in operators other than the subscript operator [ ], the assignment operator =, the equality operators == and !=, the unary & operator, and the relational operators <, <=, >, >=.

4-5-3 (Required) Expressions with type (plain) char and wchar\_t shall not be used as operands to built-in operators other than the assignment operator =, the equality operators == and !=, and

4-10-1 (Required) NULL shall not be

the unary & operator.

405 of 510

used as an integer value.

definition.

specifier.

in a header file.

re-declarations.

shall not be used.

critical and safety-related systems AUTOSAR AP Release 18-10

rationale. Example

title and rationale reformulated to use types from <cstdint> header file. All types that should be used were listed. Example changed.

so it applies to enum classes too.

Rationale reformulated. Example extended.

extended.

1 - Identical [M4-10-2](#page-73-2) -

1 - Identical [M5-0-2](#page-77-0) -

1 - Identical [M5-0-3](#page-77-0) -

1 - Identical [M5-0-4](#page-77-0) -

1 - Identical [M5-0-5](#page-77-0) -

1 - Identical [M5-0-6](#page-77-0) -

1 - Identical [M5-0-7](#page-77-0) -

1 - Identical [M5-0-8](#page-78-0) -

1 - Identical [M5-0-9](#page-78-0) -

1 - Identical [M5-0-10](#page-78-0) -

1 - Identical [M5-0-11](#page-78-0) -

1 - Identical [M5-0-12](#page-78-0) -

1 - Identical [M5-0-14](#page-81-0) -

1 - Identical [M5-0-15](#page-81-0) -

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A5-0-2](#page-78-0) Example extended.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1 - Identical [A5-0-1](#page-73-1) Example

4-10-2 (Required) Literal zero (0) shall not be used as the null-pointer-

5-0-1 (Required) The value of an expression shall be the same under any order of evaluation that the

5-0-2 (Advisory) Limited dependence should be placed on C++ operator precedence rules in expressions.

5-0-3 (Required) A cvalue expression shall not be implicitly converted to a

5-0-4 (Required) An implicit integral conversion shall not change the signedness of the underlying type.

5-0-5 (Required) There shall be no implicit floating-integral conversions.

5-0-6 (Required) An implicit integral or floating-point conversion shall not reduce the size of the underlying type.

5-0-7 (Required) There shall be no explicit floating-integral conversions of

5-0-8 (Required) An explicit integral or floating-point conversion shall not increase the size of the underlying type

5-0-9 (Required) An explicit integral conversion shall not change the signedness of the underlying type

5-0-10 (Required) If the bitwise operators and « are applied to an operand with an underlying type of unsigned char or unsigned short, the result shall be immediately cast to the

5-0-11 (Required) The plain char type shall only be used for the storage and

5-0-12 (Required) signed char and unsigned char type shall only be used for the storage and use of numeric

5-0-13 (Required) The condition of an if-statement and the condition of an iteration statement shall have type

5-0-14 (Required) The first operand of a conditional-operator shall have type

5-0-15 (Required) Array indexing shall be the only form of pointer arithmetic.

underlying type of the operand.

use of character values.

values.

bool.

bool.

406 of 510

constant.

standard permits.

different underlying type.

a cvalue expression.

of a cvalue expression.

of a cvalue expression.

critical and safety-related systems AUTOSAR AP Release 18-10

> rewritten to compile with C++ compiler

2 - Small differences [A5-0-3](#page-84-0) Example changed

3 - Significant differences [A5-2-6](#page-99-0) Rule formulation

2 - Small differences [A5-2-3](#page-97-0) Added a note to

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

- typedef replaced

with using.

simplified.

title and rationale reformulated, detailed

explanation and

alternatives added. Example reworked.

rationale. Example

possible

reworked.

1 - Identical [M5-0-16](#page-81-0) -

1 - Identical [M5-0-17](#page-81-0) -

1 - Identical [M5-0-18](#page-84-0) -

1 - Identical [M5-0-20](#page-85-0) -

1 - Identical [M5-0-21](#page-85-0) -

1 - Identical [M5-2-2](#page-94-0) -

1 - Identical [M5-2-3](#page-94-0) -

1 - Identical [M5-2-6](#page-98-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A5-2-2](#page-95-0) Rule

5-0-16 (Required) A pointer operand and any pointer resulting from pointer arithmetic using that operand shall both address elements of the same

5-0-17 (Required) Subtraction between pointers shall only be applied to pointers that address elements of the

5-0-18 (Required) >, >=, <, <= shall not be applied to objects of pointer type, except where they point to the same

5-0-19 (Required) The declaration of objects shall contain no more than two

5-0-20 (Required) Non-constant operands to a binary bitwise operator shall have the same underlying type.

5-0-21 (Required) Bitwise operators shall only be applied to operands of

5-2-1 (Required) Each operand of a logical && or || shall be a postfix

5-2-2 (Required) A pointer to a virtual base class shall only be cast to a pointer to a derived class by means of

5-2-3 (Advisory) Casts from a base class to a derived class should not be performed on polymorphic types.

5-2-4 (Required) C-style casts (other than void casts) and functional notation casts (other than explicit constructor

5-2-5 (Required) A cast shall not remove any const or volatile qualification from the type of a pointer

5-2-6 (Required) A cast shall not convert a pointer to a function to any other pointer type, including a pointer

levels of pointer indirection.

unsigned underlying type.

expression.

dynamic\_cast.

or reference.

to function type.

407 of 510

calls) shall not be used.

array.

array.

same array.

3 - Significant differences [A5-2-4](#page-98-0) Rule

1 - Identical [M5-2-8](#page-100-0) -

1 - Identical [M5-2-11](#page-100-0) -

1 - Identical [M5-2-12](#page-103-1) -

1 - Identical [M5-3-1](#page-103-0) -

1 - Identical [M5-3-2](#page-103-0) -

1 - Identical [M5-3-3](#page-103-0) -

1 - Identical [M5-3-4](#page-103-0) -

1 - Identical [M5-8-1](#page-110-0) -

1 - Identical [M5-14-1](#page-111-0) -

1 - Identical [M5-17-1](#page-112-0) -

1 - Identical [M5-18-1](#page-112-1) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-9](#page-100-0) Obligation

2 - Small differences [M5-2-10](#page-100-0) Obligation

5-2-7 (Required) An object with pointer type shall not be converted to an unrelated pointer type, either directly or

5-2-8 (Required) An object with integer type or pointer to void type shall not be converted to an object with pointer

5-2-9 (Advisory) A cast shall not convert a pointer type to an integral

5-2-10 (Advisory) The increment (++) and decrement (–) operators shall not be mixed with other operators in an

5-2-11 (Required) The comma operator, && operator and the operator shall not be overloaded.

5-2-12 (Required) An identifier with array type passed as a function argument shall not decay to a pointer.

5-3-1 (Required) Each operand of the ! operator, the logical && or the logical ||operators shall have type bool.

5-3-2 (Required) The unary minus operator shall not be applied to an expression whose underlying type is

5-3-3 (Required) The unary & operator

5-3-4 (Required) Evaluation of the operand to the sizeof operator shall not

5-8-1 (Required) The right hand operand of a shift operator shall lie between zero and one less than the width in bits of the underlying type of

5-14-1 (Required) The right hand operand of a logical && or ||operator

5-17-1 (Required) The semantic equivalence between a binary operator and its assignment operator form shall

(Required) The comma operator shall

shall not be overloaded.

contain side effects.

the left hand operand.

be preserved.

not be used.

5-18-1

408 of 510

shall not contain side effects.

indirectly.

type.

type.

expression.

unsigned.

critical and safety-related systems AUTOSAR AP Release 18-10

> title and rationale reformulated to

> level changed to

level changed to

"Required".

"Required".

reinterpret\_cast usage. Example

prohibit

reworked.

2 - Small differences [M5-19-1](#page-112-2) Obligation

1 - Identical [M6-2-1](#page-112-4) -

1 - Identical [M6-2-2](#page-116-1) -

1 - Identical [M6-2-3](#page-116-1) -

1 - Identical [M6-3-1](#page-116-0) -

1 - Identical [M6-4-1](#page-117-0) -

1 - Identical [M6-4-2](#page-117-0) -

1 - Identical [M6-4-3](#page-117-0) -

1 - Identical [M6-4-4](#page-117-0) -

1 - Identical [M6-4-5](#page-117-0) -

1 - Identical [M6-4-6](#page-117-0) -

1 - Identical [M6-4-7](#page-117-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A6-4-1](#page-117-0) Rule reformulated.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Example reworked.

5-19-1 (Required) Evaluation of constant unsigned integer expressions

(Required) Assignment operators shall

6-2-2 (Required) Floating-point expressions shall not be directly or indirectly tested for equality

6-2-3 (Required) Before preprocessing, a null statement shall only occur on a line by itself; it may be followed by a comment, provided that the first character following the null statement is a white-space character.

3-1 (Required) The statement forming the body of a switch, while, do ... while or for statement shall be a compound

6-4-1 (Required) An if ( condition ) construct shall be followed by a compound statement. The else keyword shall be followed by either a compound statement, or another if

6-4-2 (Required) All if ... else if constructs shall be terminated with an

3 (Required) A switch statement shall be a well-formed switch statement.

6-4-4 (Required) A switch-label shall only be used when the most closelyenclosing compound statement is the

6-4-5 (Required) An unconditional throw or break statement shall terminate every non-empty switch

6-4-6 (Required) The final clause of a switch statement shall be the default-

6-4-7 (Required) The condition of a switch statement shall not have bool

4-8 (Required) Every switch statement shall have at least one case-clause.

body of a switch statement.

shall not lead to wrap-around.

not be used in subexpressions.

6-2-1

6-

statement.

statement.

else clause.

6-4-

clause.

clause.

type.

409 of 510

6-

or inequality.

critical and safety-related systems AUTOSAR AP Release 18-10

level changed to

"Required".

2 - Small differences [A6-5-2](#page-120-0) Additional

1 - Identical [M6-5-2](#page-121-0) -

1 - Identical [M6-5-3](#page-121-0) -

1 - Identical [M6-5-4](#page-121-0) -

1 - Identical [M6-5-5](#page-121-0) -

1 - Identical [M6-5-6](#page-121-0) -

1 - Identical [M6-6-1](#page-126-2) -

1 - Identical [M6-6-2](#page-126-2) -

1 - Identical [M6-6-3](#page-126-2) -

3 - Significant differences [A7-1-1,](#page-126-1) [A7-](#page-127-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected The goto statement

4 - Rejected See [Single-](#page-507-3)

<span id="page-409-0"></span>[1-2](#page-127-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

6-5-1 (Required) A for loop shall contain a single loop-counter which

6-5-2 (Required) If loop-counter is not modified by – or ++, then, within condition, the loop-counter shall only be used as an operand to <=, <, > or

6-5-3 (Required) The loop-counter shall not be modified within condition

6-5-4 (Required) The loop-counter shall be modified by one of: –, ++, - =n, or +=n; where n remains constant

6-5-5 (Required) A loop-controlvariable other than the loop-counter shall not be modified within condition

5-6 (Required) A loop-control-variable other than the loop-counter which is modified in statement shall have type

6-6-1 (Required) Any label referenced by a goto statement shall be declared in the same block, or in a block

6-6-2 (Required) The goto statement shall jump to a label declared later in

6-6-3 (Required) The continue statement shall only be used within a

6-6-4 (Required) For any iteration statement there shall be no more than one break or goto statement used for

6-6-5 (Required) A function shall have a single point of exit at the end of the

7-1-1 (Required) A variable which is not modified shall be const qualified.

enclosing the goto statement.

the same function body.

well-formed for loop.

loop termination.

function.

410 of 510

for the duration of the loop.

shall not have floating type.

>=.

or statement.

or expression.

6-

bool.

critical and safety-related systems AUTOSAR AP Release 18-10

> note about floating types added. Rule

> shall not be used, see: [A6-6-1.](#page-124-0) There can be more than one break in an iteration statement.

[point-of-exit](#page-507-3).

constexpr and const specifiers are recommended.

extended.

2 - Small differences [A7-1-2](#page-127-0) Example extended.

1 - Identical [M7-1-2](#page-128-0) -

1 - Identical [M7-3-1](#page-141-0) -

1 - Identical [M7-3-2](#page-141-0) -

1 - Identical [M7-3-3](#page-141-0) -

1 - Identical [M7-3-4](#page-141-0) -

1 - Identical [M7-3-6](#page-0-0) -

1 - Identical [M7-4-1](#page-145-0) -

1 - Identical [M7-4-2](#page-145-0) -

1 - Identical [M7-4-3](#page-145-0) -

1 - Identical [M7-5-1](#page-146-0) -

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M7-5-2](#page-146-0) Added

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

a note saying that the rule applies to std::unique\_ptr, std::shared\_ptr and std::weak\_ptr

too.

2 - Small differences [A7-3-1](#page-141-0)

7-1-2 (Required) A pointer or reference parameter in a function shall be declared as pointer to const or reference to const if the corresponding

7-2-1 (Required) An expression with enum underlying type shall only have values corresponding to the enumerators of the enumeration.

7-3-1 (Required) The global namespace shall only contain main, namespace declarations and extern

7-3-2 (Required) The identifier main shall not be used for a function other

7-3-3 (Required) There shall be no unnamed namespaces in header files.

7-3-4 (Required) Using-directives shall

7-3-5 (Required) Multiple declarations for an identifier in the same namespace shall not straddle a using-declaration for that identifier.

(Required) using-directives and usingdeclarations (excluding class scope or function scope using-declarations) shall not be used in header files.

1 (Document) All usage of assembler

4-2 (Required) Assembler instructions shall only be introduced using the asm

7-4-3 (Required) Assembly language shall be encapsulated and isolated.

7-5-1 (Required) A function shall not return a reference or a pointer to an automatic variable (including parameters), defined within

7-5-2 (Required) The address of an object with automatic storage shall not be assigned to another object that may persist after the first object has ceased

shall be documented.

than the global function main.

object is not modified.

"C" declarations.

not be used.

7-3-6

7-4-

7-

declaration.

the function.

to exist.

411 of 510

3 - Significant differences [A7-5-2](#page-148-0) Rule reformulated

2 - Small differences [A7-5-1](#page-146-0) Obligation

1 - Identical [M8-0-1](#page-151-1) -

1 - Identical [M8-3-1](#page-152-0) -

1 - Identical [M8-4-2](#page-153-0) -

1 - Identical [M8-4-4](#page-154-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A8-4-1](#page-152-1) Rationale

2 - Small differences [A8-4-2](#page-153-0) Rule reformulated

2 - Small differences [A8-5-0](#page-170-0) Rule reworded to

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

7-5-3 (Required) A function shall not return a reference or a pointer to a parameter that is passed by reference

7-5-4 (Advisory) Functions should not call themselves, either directly or

8-0-1 (Required) An init-declaratorlist or a member-declarator-list shall consist of a single init-declarator or member-declarator respectively.

8-3-1 (Required) Parameters in an overriding virtual function shall either use the same default arguments as the function they override, or else shall not

8-4-1 (Required) Functions shall not be defined using the ellipsis notation.

8-4-2 (Required) The identifiers used for the parameters in a re-declaration of a function shall be identical to those

8-4-3 (Required) All exit paths from a function with non-void return type shall have an explicit return statement with

8-4-4 (Required) A function identifier shall either be used to call the function

8-5-1 (Required) All variables shall have a defined value before they are

or it shall be preceded by &.

in the declaration.

an expression.

used.

412 of 510

specify any default arguments.

or const reference.

indirectly.

critical and safety-related systems AUTOSAR AP Release 18-10

> so it is allowed to return a reference or a pointer to nonconst reference

> level changed to

Example reworked.

parameter. Rationale reformulated. Example reworked.

"Required".

reformulated. Added a note that variadic templates should be used instead. Example

extended.

int.

so it applies to void return type functions. Example reworked so there is no throwing an exception of type

also include objects with dynamic storage.

3 - Significant differences [A7-2-4](#page-140-1) Rule and rationale

1 - Identical [M8-5-2](#page-173-0) -

1 - Identical [M9-3-1](#page-178-1) -

1 - Identical [M9-3-3](#page-180-0) -

2 - Small differences [A9-5-1](#page-181-0) -

1 - Identical [M9-6-1](#page-182-0) -

1 - Identical [M9-6-4](#page-184-0)

1 - Identical [M10-1-2](#page-187-0)

— AUTOSAR CONFIDENTIAL —

1 - Identical [M10-1-1](#page-187-0) -

1 - Identical [M10-1-3](#page-187-0) -

1 - Identical [M10-2-1](#page-188-0) -

3 - Significant differences [A9-6-1](#page-182-0) Only types

4 - Rejected - Permitted types

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A9-3-1](#page-178-1) Explanation

8-5-2 (Required) Braces shall be used to indicate and match the structure in the non-zero initialization of arrays and

8-5-3 (Required) In an enumerator list, the = construct shall not be used to explicitly initialize members other than the first, unless all items are explicitly

1 (Required) const member functions shall not return non-const pointers or

9-3-2 (Required) Member functions shall not return non-const handles to

9-3-3 (Required) If a member function can be made static then it shall be made static, otherwise if it can be made const then it shall be made

9-5-1 (Required) Unions shall not be

9-6-1 (Required) When the absolute positioning of bits representing a bitfield is required, then the behavior and packing of bit-fields shall be

9-6-2 (Required) Bit-fields shall be either bool type or an explicitly unsigned or signed integral type.

9-6-3 (Required) Bit-fields shall not

9-6-4 (Required) Named bit-fields with signed integer type shall have a length

10-1-1 (Advisory) Classes should not

10-1-2 (Required) A base class shall only be declared virtual if it is used in

10-1-3 (Required) An accessible base class shall not be both virtual and non-

10-2-1 (Advisory) All accessible entity names within a multiple inheritance

references to class-data.

structures.

initialized.

class-data.

const.

used.

documented.

have enum type.

of more than one bit.

a diamond hierarchy.

413 of 510

be derived from virtual bases

virtual in the same hierarchy.

hierarchy should be unique.

9-3-

critical and safety-related systems AUTOSAR AP Release 18-10

> reformulated. Example reworked.

improved.

Example reworked.

with a defined size are allowed to be used for bit-fields, also see [A9-6-2.](#page-184-0)

changed. New rule introduced: [A9-6-](#page-182-0)

[1.](#page-182-0)

3 - Significant differences [A10-3-2](#page-191-0) Rule and rationale

4 - Rejected - Rule

1 - Identical [M10-3-3](#page-195-1) -

1 - Identical [M11-0-1](#page-196-1) -

1 - Identical [M12-1-1](#page-206-0) -

3 - Significant differences [A12-1-1](#page-205-0) Obligation

2 - Small differences [A12-1-4](#page-209-0) Example reworked.

3 - Significant differences [A12-8-1](#page-219-0) Rule reformulated

3 - Significant differences [A12-8-6](#page-227-0) Rule reformulated

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

10-3-1 (Required) There shall be no more than one definition of each virtual function on each path through the

10-3-2 (Required) Each overriding virtual function shall be declared with

10-3-3 (Required) A virtual function shall only be overridden by a pure virtual function if it is itself declared as

11-0-1 (Required) Member data in non-POD class types shall be private.

12-1-1 (Required) An object's dynamic type shall not be used from the body of

12-1-2 (Advisory) All constructors of a class should explicitly call a constructor for all of its immediate base classes

12-1-3 (Required) All constructors that are callable with a single argument of fundamental type shall be declared

12-8-1 (Required) A copy constructor shall only initialize its base classes and the non-static members of the class of

8-2 (Required) The copy assignment operator shall be declared protected or

private in an abstract class.

its constructor or destructor.

and all virtual base classes.

inheritance hierarchy.

the virtual keyword.

pure virtual.

explicit.

12-

414 of 510

which it is a member.

critical and safety-related systems AUTOSAR AP Release 18-10

already covered by

reformulated so the

specifier should be used instead of virtual keyword. Example reworked.

level changed to "Required". Rule reformulated to cover non-static class data

to cover move constructors, too. Rationale reformulated. Example reworked.

to cover move

operators and all

classes. Rationale reformulated. Example reworked.

assignment

base

members. Rationale reformulated. Example reworked.

[A10-1-1.](#page-186-0)

override

3 - Significant differences [A12-8-1](#page-219-0) Rule reformulated

3 - Significant differences [A14-5-3](#page-250-0) Changed the

3 - Significant differences [A14-5-1](#page-247-0) Avoids

1 - Identical [M14-5-3](#page-251-1) -

1 - Identical [M14-6-1](#page-251-0) -

— AUTOSAR CONFIDENTIAL —

4 - Rejected - Usage of the

4 - Rejected - It is allowed to not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

12-

8-2 (Required) The copy assignment operator shall be declared protected or

14-5-1 (Required) A nonmember generic function shall only be declared in a namespace that is not an

14-5-2 (Required) A copy constructor shall be declared when there is a template constructor with a single parameter that is a generic parameter.

14-5-3 (Required) A copy assignment operator shall be declared when there is a template assignment operator with a parameter that is a generic

14-6-1 (Required) In a class template with a dependent base, any name that may be found in that dependent base shall be referred to using a qualified-id

14-6-2 (Required) The function chosen by overload resolution shall resolve to a function declared previously in the

14-7-1 (Required) All class templates, function templates, class template member functions and class template static members shall be instantiated at

parameter.

or this->.

translation unit.

least once.

415 of 510

private in an abstract class.

associated namespace.

critical and safety-related systems AUTOSAR AP Release 18-10

> to cover move constructors, too. Rationale reformulated. Example reworked.

> scope of the rule from all generic functions to operators only, as most problematic case. Changed severity to

> the ambiguity by requiring the

> parameter to be constrained to

> match a copy/move

ADL functionality is allowed. It is also used in STL for overloaded operators lookup in e.g. out streams, STL containers.

use all of the public methods of a class.

Advisory.

template

never

constructor.

3 - Significant differences [A14-7-1](#page-252-0) Rule reformulated

3 - Significant differences [A14-7-2](#page-253-0) Allowed to declare

3 - Significant differences [A14-8-2](#page-255-0) Function templates

3 - Small differences [A14-8-2](#page-255-0) Function templates

3 - Significant differences [A15-0-1](#page-259-0) Rule reformulated,

3 - Significant differences [A15-1-2](#page-277-0) Obligation

1 - Identical [M15-0-3](#page-278-0) -

1 - Identical [M15-1-1](#page-278-0) -

1 - Identical [M15-1-2](#page-278-0) -

1 - Identical [M15-1-3](#page-278-0) -

1 - Identical [M15-3-1](#page-290-0) -

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A15-3-3](#page-292-0) Obligation level

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

14-7-2 (Required) For any given template specialization, an explicit instantiation of the template with the template-arguments used in the specialization shall not render the

14-7-3 (Required) All partial and explicit specializations for a template shall be declared in the same file as the declaration of their primary template.

14-8-1 (Required) Overloaded function templates shall not be explicitly

14-8-2 (Advisory) The viable function set for a function call should either contain no function specializations, or only contain function specializations.

15-0-1 (Document) Exceptions shall

15-0-2 (Advisory) An exception object

15-0-3 (Required) Control shall not be transferred into a try or catch block using a goto or a switch statement.

15-1-1 (Required) The assignmentexpression of a throw statement shall

15-1-2 (Required) NULL shall not be

15-1-3 (Required) An empty throw (throw;) shall only be used in the compound-statement of a

15-3-1 (Required) Exceptions shall be raised only after start-up and before

15-3-2 (Advisory) There should be at least one exception handler to catch all otherwise unhandled exceptions.

only be used for error handling.

should not have pointer type.

not itself cause an exception.

termination of the program.

thrown explicitly.

catch handler.

416 of 510

program ill-formed.

specialized.

critical and safety-related systems AUTOSAR AP Release 18-10

> to explicitly state what is required. Example reworked.

> in a header file that declares user-

> type, for which the specialization is

> specialization is

specialization is

level changed, rule reformulated.

changed. Rule extended to cover multi-threading.

defined

declared.

forbidden.

forbidden.

example significantly extended.

2 - Small differences [A15-3-5](#page-298-0) Possibility to catch

3 - Significant differences [A15-4-3](#page-302-0) Dynamic exception

3 - Significant differences [A15-5-1](#page-308-0) Rule significantly

3 - Significant differences [A15-4-2](#page-301-0) Dynamic exception

2 - Small differences [A15-5-3](#page-314-0) Rationale and

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1 - Identical [M16-0-1](#page-318-0) -

— AUTOSAR CONFIDENTIAL —

1 - Identical [M15-3-3](#page-298-0) -

1 - Identical [M15-3-4](#page-298-0) -

1 - Identical [M15-3-6](#page-299-0) -

1 - Identical [M15-3-7](#page-299-0) -

15-3-3 (Required) Handlers of a function-try-block implementation of a class constructor or destructor shall not reference non-static members from

15-3-4 (Required) Each exception explicitly thrown in the code shall have a handler of a compatible type in all call paths that could lead to that point.

3-5 (Required) A class type exception shall always be caught by reference.

15-3-6 (Required) Where multiple handlers are provided in a single trycatch statement or function-try-block for a derived class and some or all of its bases, the handlers shall be ordered

15-3-7 (Required) Where multiple handlers are provided in a single trycatch statement or function-try-block, any ellipsis (catch-all) handler shall

15-4-1 (Required) If a function is declared with an exceptionspecification, then all declarations of the same function (in other translation units) shall be declared with the same

15-5-1 (Required) A class destructor

15-5-2 (Required) Where a function's declaration includes an exceptionspecification, the function shall only be capable of throwing exceptions of the

15-5-3 (Required) The std::terminate() function shall not be called implicitly.

16-0-1 (Required) #include directives in a file shall only be preceded by other preprocessor directives or comments.

shall not exit with an exception.

most-derived to base class.

this class or its bases.

15-

occur last.

set of type-ids.

indicated type(s).

417 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

by const reference

specification was prohibited. Rule was reformulated in terms of the

with other special functions and

specification was prohibited. Rule was reformulated in terms of the

example extended.

noexcept specification.

extended

operators.

noexcept specification.

added

1 - Identical [M16-0-2](#page-318-0) -

4 - Rejected - The

4 - Rejected - The

1 - Identical [M16-0-5](#page-318-0) -

1 - Identical [M16-0-6](#page-318-0) -

1 - Identical [M16-0-7](#page-318-0) -

1 - Identical [M16-0-8](#page-318-0) -

1 - Identical [M16-1-1](#page-320-0) -

1 - Identical [M16-1-2](#page-320-0) -

4 - Rejected - The

4 - Rejected - The

1 - Identical [M16-2-3](#page-320-1) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

16-0-2 (Required) Macros shall only be #define'd or #undef'd in the global

16-0-3 (Required) #undef shall not be

16-0-4 (Required) Function-like

16-0-5 (Required) Arguments to a function-like macro shall not contain tokens that look like preprocessing

16-0-6 (Required) In the definition of a function-like macro, each instance of a parameter shall be enclosed in parentheses, unless it is used as the

16-0-7 (Required) Undefined macro identifiers shall not be used in #if or #elif preprocessor directives, except as operands to the defined operator.

16-0-8 (Required) If the # token appears as the first token on a line, then it shall be immediately followed by

1 (Required) The defined preprocessor operator shall only be used in one of

16-1-2 (Required) All #else, #elif and #endif pre-processor directives shall reside in the same file as the #if or #ifdef directive to which they are

16-2-1 (Required) The pre-processor shall only be used for file inclusion and

16-2-2 (Required) C++ macros shall only be used for include guards, type qualifiers, or storage class specifiers.

16-2-3 (Required) Include guards shall

macros shall not be defined.

namespace.

directives.

operand of # or ##.

a pre-processing token.

the two standard forms.

16-1-

related.

include guards.

be provided

418 of 510

used.

critical and safety-related systems AUTOSAR AP Release 18-10

> rule replaced with global rule: [A16-0-](#page-317-1)

> rule replaced with global rule: [A16-0-](#page-317-1)

> rule replaced with global rule: [A16-0-](#page-317-1)

> rule replaced with global rule: [A16-0-](#page-317-1)

[1.](#page-317-1)

[1.](#page-317-1)

[1.](#page-317-1)

[1.](#page-317-1)

2 - Small differences [A16-2-1](#page-320-1) Merged with

4 - Rejected - These are the only

4 - Rejected - The #pragma

2 - Small differences [A17-0-1](#page-325-2) Example extended.

4 - Rejected - The rule

2 - Small differences [A18-0-1](#page-331-1) Rule reformulated.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A16-2-1](#page-320-1) Obligation

1 - Identical [M16-3-1](#page-323-0) -

1 - Identical [M16-3-2](#page-323-0) -

1 - Identical [M17-0-2](#page-326-0) -

1 - Identical [M17-0-3](#page-326-0) -

1 - Identical [M17-0-5](#page-326-1) -

2 - Small differences [A18-0-2](#page-331-1)

— AUTOSAR CONFIDENTIAL —

16-2-4 (Required) The ', ", /\* or // characters shall not occur in a header

16-2-5 (Advisory) The character \should not occur in a header

16-2-6 (Required) The #include directive shall be followed by either a <filename> or "filename" sequence.

16-3-1 (Required) There shall be at most one occurrence of the # or ## operators in a single macro definition.

16-3-2 (Advisory) The # and ##

1 (Required) All uses of the #pragma

17-0-1 (Required) Reserved identifiers, macros and functions in the standard library shall not be defined,

17-0-2 (Required) The names of standard library macros and objects

17-0-3 (Required) The names of standard library functions shall not be

17-0-4 (Required) All library code shall

17-0-5 (Required) The setjmp macro and the longjmp function shall not be

18-0-1 (Required) The C library shall

18-0-2 (Required) The library functions atof, atoi and atol from library <cstdlib>

operators should not be used.

directive shall be documented.

redefined or undefined.

conform to MISRA C++.

shall not be reused.

overridden.

used.

419 of 510

not be used.

shall not be used.

file name.

file name.

16-6-

critical and safety-related systems AUTOSAR AP Release 18-10

MISRA Rule 16-2-

level changed to

Merged with MISRA Rule 16-2-

forms allowed by the C++ Language Standard; No need for a new rule.

directive shall not be used, see: [A16-](#page-325-0)

replaced with [A17-](#page-326-0) [0-2](#page-326-0) saying that all code shall conform

AUTOSAR C++14 Coding Guidelines.

[7-1.](#page-325-0)

to

"Required".

5.

4.

4 - Rejected - Dynamic heap

**rule:**

2 - Small differences [A1-1-1](#page-32-1) Specified that the

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

memory allocation usage is allowed conditionally, see: [A18-5-1,](#page-342-0) [A18-5-2,](#page-344-0)

[A18-5-3.](#page-347-0)

**Comment:**

14882:2014

code shall conform to ISO/IEC

1 - Identical [M18-0-3](#page-332-0) -

1 - Identical [M18-0-4](#page-332-0) -

1 - Identical [M18-0-5](#page-332-0) -

1 - Identical [M18-2-1](#page-340-0) -

1 - Identical [M18-7-1](#page-355-0) -

1 - Identical [M19-3-1](#page-359-1) -

1 - Identical [M27-0-1](#page-377-1) -

**Table B.1: MISRA C++**

The following table demonstrates the traceability to High Integrity C++ Coding Standard Version 4.0 [\[9\]](#page-382-4). This is not considered as a reproduction, but a mean to compare the

This document complies with the conditions of use of HIC++ v4.0, as any rule in this

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M0-1-1](#page-19-2)

2 - Small differences [M0-1-9](#page-22-0)

2 - Small differences [M4-5-1](#page-67-1)

document that is based on HIC++ v4.0 refers to the related HIC++ v4.0 rule.

**HIC++ Rule: Relation type: Related**

1.3.2 Do not use the register keyword. 2 - Small differences [A7-1-4](#page-129-0)

18-0-3 (Required) The library functions abort, exit, getenv and system from library <cstdlib> shall not be used.

18-0-4 (Required) The time handling functions of library <ctime> shall not be

18-0-5 (Required) The unbounded functions of library <cstring> shall not

18-2-1 (Required) The macro offsetof

18-4-1 (Required) Dynamic heap memory allocation shall not be used.

18-7-1 (Required) The signal handling facilities of <csignal> shall not be used.

19-3-1 (Required) The error indicator

0-1 (Required) The stream input/output library <cstdio> shall not be used.

<span id="page-419-0"></span>**B.2 Traceability to HIC++ v4.0**

1.1.1 Ensure that code complies with the 2011 ISO C++ Language Standard.

1.2.1 Ensure that all statements are

1.2.2 Ensure that no expression or

1.3.1 Do not use the increment operator (++) on a variable of type bool

sub-expression is redundant.

errno shall not be used.

two standards.

reachable.

420 of 510

used.

be used.

27-

shall not be used.

[1-3,](#page-335-1) [A18-9-1](#page-355-0)

4 - Rejected AUTOSAR C++

[5-2](#page-38-0)

[10-6](#page-45-0)

3 - Significant differences [A3-3-2](#page-61-0) Limited to

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A18-0-1](#page-331-1)

2 - Small differences [A15-4-1](#page-300-0)

2 - Small differences [M2-7-1](#page-39-0)

2 - Small differences [M2-10-1](#page-43-0)

2 - Small differences [A2-13-2](#page-50-0)

2 - Small differences [M2-13-2](#page-50-0)

2 - Small differences [A4-10-1](#page-72-0)

2 - Small differences [M3-1-2](#page-54-1)

2 - Small differences [M7-5-1](#page-146-0)

2 - Small differences [M7-5-2](#page-146-0)

3.4.3 Use RAII for resources. 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

2.2.1 Do not use digraphs or trigraphs. 2 - Small differences [A2-5-1,](#page-37-0) [A2-](#page-38-0)

3.1.1 Do not hide declarations. 2 - Small differences [A2-10-1,](#page-43-0) [A2-](#page-45-0)

2.3.2 Do not comment out code. 2 - Small differences [A2-7-2](#page-39-1)

2 - Small differences [A1-1-1,](#page-32-1) [A18-](#page-335-1)

1.3.3 Do not use the C Standard

1.3.4 Do not use deprecated STL

1.3.5 Do not use throw exception

2.1.1 Do not use tab characters in

2.3.1 Do not use the C comment

2.4.1 Ensure that each identifier is distinct from any other visible identifier.

2.5.1 Do not concatenate strings with

2.5.2 Do not use octal constants (other

2.5.3 Use nullptr for the null pointer

3.2.1 Do not declare functions at block

3.3.1 Do not use variables with static

3.4.1 Do not return a reference or a pointer to an automatic variable

3.4.2 Do not assign the address of a variable to a pointer with a greater

defined within the function.

different encoding prefixes.

Library .h headers

library features

specifications.

source files.

delimiters /\* ... \*/.

than zero).

constant.

scope.

lifetime.

421 of 510

storage duration.

critical and safety-related systems AUTOSAR AP Release 18-10

> Coding Guidelines does not introduce rules related to coding style or

constant-initialized objects only.

Coding Guidelines does not define rules for coding patterns. Note that usage of RAII is recommended, see: [A15-1-4.](#page-281-0)

naming convention.

[M3-9-3,](#page-67-2) [M5-](#page-81-0) [0-15,](#page-81-0) [M5-0-](#page-85-0) [21,](#page-85-0) [A9-5-1,](#page-181-0) [M18-2-1](#page-340-0)

[0-4,](#page-77-0) [M5-0-6,](#page-77-0) [M5-0-9](#page-78-0)

[0-1,](#page-73-1) [A5-2-6,](#page-99-0) [M5-2-10,](#page-100-0)

[3-4,](#page-103-0) [M5-14-1](#page-111-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

are related: [M5-0-](#page-77-0) [3,](#page-77-0) [M5-0-5,](#page-77-0) [M5-0-6,](#page-77-0)

The condition\_variable::wait is not yet covered, this will be addressed in future when C++ libraries are analyzed.

[M5-0-7,](#page-77-0)

[0-6](#page-77-0)

4 - Rejected Rules that

2 - Small differences [A3-9-1,](#page-66-0)

2 - Small differences [M5-2-12](#page-103-1)

2 - Small differences [M2-13-2](#page-50-0)

2 - Small differences [A4-7-1,](#page-70-0) [M5-](#page-77-0)

2 - Small differences [A4-7-1,](#page-70-0) [M5-](#page-77-0)

2 - Small differences [A5-1-1](#page-86-0)

2 - Small differences [A5-0-1](#page-73-1)

2 - Small differences [A5-1-2](#page-87-0)

2 - Small differences [A5-1-3](#page-88-0)

2 - Small differences [A5-2-5](#page-100-0)

2 - Small differences [A7-5-2](#page-148-0)

2 - Small differences [M5-3-2](#page-103-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A5-3-1,](#page-103-0) [M5-](#page-103-0)

2 - Small differences [A5-](#page-73-1)

3.5.1 Do not make any assumptions about the internal representation of a

4.1.1 Ensure that a function argument does not undergo an array-to-pointer

4.2.1 Ensure that the U suffix is applied to a literal used in a context requiring an unsigned integral expression.

4.2.2 Ensure that data loss does not demonstrably occur in an integral

4.3.1 Do not convert an expression of wider floating point type to a narrower

4.4.1 Do not convert floating values to integral types except through use of

5.1.1 Use symbolic names instead of

5.1.2 Do not rely on the sequence of evaluation within an expression.

5.1.3 Use parentheses in expressions to specify the intent of the expression.

5.1.4 Do not capture variables implicitly

5.1.5 Include a (possibly empty) parameter list in every lambda

5.1.6 Do not code side effects into the right-hand operands of: &&, ||, sizeof, typeid or a function passed to

5.2.1 Ensure that pointer or array access is demonstrably within bounds

5.2.2 Ensure that functions do not call themselves, either directly or indirectly.

5.3.1 Do not apply unary minus to

operands of unsigned type.

value or object.

conversion.

expression.

floating point type.

standard library functions.

literal values in code.

in a lambda.

expression.

condition\_variable::wait.

of a valid object.

422 of 510

2 - Small differences [A18-5-1](#page-342-0) Note that operators

2 - Small differences [A18-5-3](#page-347-0) Note that operators

[2-2,](#page-95-0) [A5-2-3,](#page-97-0) [A5-2-4](#page-98-0)

[2-3,](#page-94-0) [A5-2-1](#page-94-0)

4 - Rejected It is allowed to cast

2 - Small differences [A5-2-1,](#page-94-0) [A5-](#page-95-0)

3 - Small differences [M5-2-2,](#page-94-0) [M5-](#page-94-0)

2 - Small differences [A5-6-1](#page-109-0)

2 - Small differences [M5-0-21](#page-85-0)

2 - Small differences [M6-2-2](#page-116-1)

2 - Small differences [A5-10-1](#page-110-1)

2 - Small differences [A5-16-1](#page-111-1)

2 - Small differences [M6-4-2](#page-117-0)

2 - Small differences [M6-4-5](#page-117-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-3-1,](#page-116-0) [M6-](#page-117-0)

[4-1](#page-117-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5.3.2 Allocate memory using new and

5.3.3 Ensure that the form of delete matches the form of new used to

5.4.1 Only use casting forms: static\_cast (excl. void\*), dynamic\_cast

5.4.2 Do not cast an expression to an

5.4.3 Do not convert from a base class

5.5.1 Ensure that the right hand operand of the division or remainder operators is demonstrably non-zero.

5.6.1 Do not use bitwise operators with

5.7.1 Do not write code that expects floating point calculations to yield exact

5.7.2 Ensure that a pointer to member that is a virtual function is only

5.8.1 Do not use the conditional operator (?:) as a sub-expression.

6.1.1 Enclose the body of a selection or an iteration statement in a compound

6.1.2 Explicitly cover all paths through

6.1.3 Ensure that a non-empty case statement block does not fall through

multi-way selection statements.

compared (==) with nullptr.

release it using delete.

allocate the memory.

or explicit constructor call.

enumeration type.

to a derived class.

signed operands.

results.

statement.

423 of 510

to the next label.

critical and safety-related systems AUTOSAR AP Release 18-10

> new and delete shall not be used explicitly, see:

> new and delete shall not be used explicitly, see:

> an expression to an enumeration type, but an expression shall have a value that corresponds to an enumerator of the enumeration, see: [A7-2-1.](#page-136-0)

> Note that the dynamic\_cast is unsuitable for use with real-time

systems.

[A18-5-2.](#page-344-0)

[A18-5-2.](#page-344-0)

3 - Significant differences [M6-5-3](#page-121-0) It is prohibited to

[1-2](#page-127-0)

3 - Significant differences [A7-1-3](#page-128-0) Placement of cv-

3 - Significant differences [A3-9-1](#page-66-0) AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A6-4-1](#page-117-0)

2 - Small differences [A6-5-1](#page-119-0)

2 - Small differences [A6-5-2](#page-120-0)

2 - Small differences [M6-5-3](#page-121-0)

2 - Small differences [M6-6-1](#page-126-2)

2 - Small differences [A8-4-2](#page-153-0)

2 - Small differences [M3-4-1](#page-63-0)

2 - Small differences [A7-1-7](#page-132-1)

2 - Small differences [A7-1-8](#page-134-0)

2 - Small differences [A8-2-1](#page-151-2)

7.1.5 Do not inline large functions. 4 - Rejected Code metrics are

— AUTOSAR CONFIDENTIAL —

7.1.2 Use const whenever possible. 2 - Small differences [A7-1-1,](#page-126-1) [A7-](#page-127-0)

6.1.4 Ensure that a switch statement has at least two case labels, distinct

6.2.1 Implement a loop that only uses element values as a range-based loop.

6.2.2 Ensure that a loop has a single loop counter, an optional control variable, and is not degenerate.

6.2.3 Do not alter a control or counter variable more than once in a loop.

6.2.4 Only modify a for loop counter in

6.3.1 Ensure that the label(s) for a jump statement or a switch condition appear later, in the same or an

6.3.2 Ensure that execution of a function with a non-void return type ends in a return statement with a value.

6.4.1 Postpone variable definitions as

7.1.1 Declare each identifier on a separate line in a separate declaration.

7.1.3 Do not place type specifiers before non-type specifiers in

7.1.4 Place CV-qualifiers on the right hand side of the type they apply to.

7.1.6 Use class types or typedefs to abstract scalar quantities and standard

7.1.7 Use a trailing return type in preference to type disambiguation

from the default label.

the for expression.

enclosing block.

long as possible.

a declaration.

integer types.

using typename.

424 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> alter a control or counter variable within condition or statement of a

loop.

qualifiers

typedefs.

is only restricted for

not covered by AUTOSAR C++ Coding Guidelines.

Coding Guidelines forces to use typedefs for built-in numerical types.

4 - Rejected To avoid implicit

3 - Significant differences [A16-6-1](#page-324-0) It is recommended

3 - Significant differences [A7-1-5](#page-130-0) The

2 - Small differences [A7-2-2](#page-137-0)

2 - Small differences [A7-2-4](#page-140-1)

2 - Small differences [A3-1-1,](#page-53-1) [M3-](#page-58-0)

2 - Small differences [A3-1-1,](#page-53-1) [M3-](#page-58-0)

2 - Small differences [M3-9-1](#page-66-0)

— AUTOSAR CONFIDENTIAL —

[2-2](#page-58-0)

[2-4](#page-58-0)

3 - Significant differences [A5-0-3](#page-84-0) At most two levels

4 - Rejected Code metrics are

4 - Rejected The rule is vague,

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

of

pointer indirection are allowed.

not covered by AUTOSAR C++ Coding Guidelines.

"small" has no technical meaning.

7.1.8 Use auto id = expr when declaring a variable to have the same type as its initializer function call.

7.1.9 Do not explicitly specify the return

7.1.10 Use static\_assert for assertions involving compile time constants.

7.2.1 Use an explicit enumeration base and ensure that it is large enough to

7.2.2 Initialize none, the first only or all enumerators in an enumeration.

7.4.1 Ensure that any objects, functions or types to be used from a single translation unit are defined in an unnamed namespace

7.4.2 Ensure that an inline function, a function template, or a type used from multiple translation units is defined in a

7.4.3 Ensure that an object or a function used from multiple translation units is declared in a single header file.

8.1.1 Do not use multiple levels of

8.2.1 Make parameter names absent

8.2.2 Do not declare functions with an excessive number of parameters.

8.2.3 Pass small objects with a trivial

or identical in all declarations.

copy constructor by value.

425 of 510

7.3.1 Do not use using directives. 2 - Small differences [M7-3-4](#page-141-0)

7.5.1 Do not use the asm declaration. 2 - Small differences [A7-4-1](#page-144-0)

store all enumerators.

in the main source file.

single header file.

pointer indirection.

type of a lambda.

critical and safety-related systems AUTOSAR AP Release 18-10

rule is formulated

type conversion return type of lambda expression needs to be specified explicitly, see: [A5-1-6.](#page-90-0)

to use the static\_assert instead of #error

directive.

differently.

[4-12](#page-165-0)

4 - Rejected Code metrics are

4 - Rejected Code metrics are

[A18-9-3](#page-358-0)

[8-3](#page-222-0)

[3-1](#page-178-1)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A8-4-11,](#page-163-0) [A8-](#page-165-0)

2 - Small differences [A13-3-1,](#page-237-0)

2 - Small differences [M8-5-2](#page-173-0)

2 - Small differences [M9-3-3](#page-180-0)

2 - Small differences [M8-3-1](#page-152-0)

2 - Small differences [A10-3-3](#page-192-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M9-3-1,](#page-178-1) [A9-](#page-178-1)

3 - Significant differences [A9-3-1](#page-178-1) It

2 - Small differences [A8-5-0,](#page-170-0) [A12-](#page-222-0)

8.3.3 Do not use default arguments. 4 - Rejected Using

8.2.4 Do not pass std::unique\_ptr by

8.3.1 Do not write functions with an excessive McCabe Cyclomatic

8.3.2 Do not write functions with a high

8.3.4 Define =delete functions with parameters of type rvalue reference to

8.4.1 Do not access an invalid object or an object with indeterminate value.

8.4.2 Ensure that a braced aggregate initializer matches the layout of the

9.1.1 Declare static any member function that does not require this. Alternatively, declare const any member function that does not modify the externally visible state

9.1.2 Make default arguments the same or absent when overriding a

9.1.3 Do not return non-const handles to class data from const member

9.1.4 Do not write member functions which return non-const handles to data less accessible than the member

9.1.5 Do not introduce virtual functions

static program path count.

const reference.

Complexity.

const.

aggregate object.

of the object.

virtual function.

functions.

function.

426 of 510

in a final class.

critical and safety-related systems AUTOSAR AP Release 18-10

> [A8-4-12](#page-165-0) covers how to pass a std::unique\_ptr, [A8-4-11](#page-163-0) covers when not to pass by std::unique\_ptr.

not covered by AUTOSAR C++ Coding Guidelines.

not covered by AUTOSAR C++ Coding Guidelines.

default arguments is allowed with some restrictions, see e.g. [M8-3-1.](#page-152-0)

is allowed to return non-const handles to static data.

3 - Significant differences [A9-6-1](#page-182-0) Any

2 - Small differences [A10-3-2](#page-191-0)

2 - Small differences [M11-0-1](#page-196-1)

3 - Significant differences [A12-1-4,](#page-209-0)

2 - Small differences [A18-5-11](#page-355-1)

2 - Small differences [M12-1-1](#page-206-0)

2 - Small differences [A12-1-1](#page-205-0)

2 - Small differences [A8-5-1](#page-172-0)

2 - Small differences [A12-1-5](#page-210-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A10-1-1](#page-186-0) Inheritance

2 - Small differences [A10-1-1](#page-186-0) Note that

[A13-5-2](#page-239-0)

3 - Significant differences [A12-4-1](#page-212-0) Destructor of

2 - Significant differences [A12-1-2](#page-206-0) Using both NSDMI

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

9.2.1 Declare bit-fields with an explicitly unsigned integral or

10.1.1 Ensure that access to base class subobjects does not require

10.2.1 Use the override special identifier when

10.3.1 Ensure that a derived class has at most one base class which is not an

11.1.1 Declare all data members

12.1.1 Do not declare implicit user

12.2.1 Declare virtual, private or protected the destructor of a type used

12.3.1 Correctly declare overloads for

12.4.1 Do not use the dynamic type of an object unless the object is fully

12.4.2 Ensure that a constructor initializes explicitly all base classes and

12.4.3 Do not specify both an NSDMI and a member initializer in a constructor for

12.4.4 Write members in an initialization list in the order in which they are declared.

12.4.5 Use delegating constructors to

11.2.1 Do not use friend declarations. 2 - Small differences [A11-3-1](#page-199-0)

enumeration type.

explicit disambiguation.

overriding a virtual function.

interface class.

defined conversions.

operator new and delete.

non-static data members.

the same non static member.

reduce code duplication.

427 of 510

as a base class.

constructed.

private.

critical and safety-related systems AUTOSAR AP Release 18-10

> type with a defined size is allowed to be used for a bit-

> from more than one base class is

> the definition of an interface changed, see: [Interface-](#page-505-3)

> a base class shall be public virtual, public override or

protected non-virtual.

and

member initializer list in one class is

not allowed.

prohibited.

[Class](#page-505-3).

field.

3 - Significant differences [A15-5-1](#page-308-0) AUTOSAR C++

3 - Significant differences [A12-8-6](#page-227-0) AUTOSAR C++

3 - Significant differences [A13-3-1](#page-237-0) A function taking

[M5-3-3](#page-103-0)

4 - Rejected Non-generic

[2-1,](#page-234-0) [A13-2-](#page-235-0) [2,](#page-235-0) [A13-2-3](#page-236-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Coding Guidelines

additional functions to be noexcept.

Coding Guidelines

additional functions to be comply with

requires

this rule.

"forwarding

design

rule.

reference" shall not be overloaded.

principle; There is no need for a new

requires

3 - Significant differences [A12-0-1](#page-200-1)

2 - Small differences [A12-7-1](#page-216-0)

2 - Small differences [A12-8-1](#page-219-0)

2 - Small differences [A12-8-1](#page-219-0)

2 - Small differences [A12-8-2](#page-220-0)

2 - Small differences [A12-8-7](#page-230-0)

2 - Small differences [A7-3-1](#page-141-0)

2 - Small differences [M5-2-11,](#page-100-0)

2 - Small differences [A13-5-1](#page-238-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A13-](#page-234-0)

12.5.1 Define explicitly =default or =delete implicit special member functions of concrete

12.5.2 Define special members =default if the behavior is equivalent.

12.5.3 Ensure that a user defined move/copy constructor only moves/copies base and member

12.5.4 Declare noexcept the move constructor and move assignment

12.5.5 Correctly reset moved-from handles to resources in the move

12.5.6 Use an atomic, non-throwing swap operation to implement the copy and move assignment operators.

12.5.7 Declare assignment operators

12.5.8 Make the copy assignment operator of an abstract class protected

13.1.1 Ensure that all overloads of a function are visible from where it is

13.1.2 If a member of a set of callable functions includes a universal reference parameter, ensure that one appears in the same position for all

13.2.1 Do not overload operators with

13.2.2 Ensure that the return type of an overloaded binary operator matches

13.2.3 Declare binary arithmetic and bitwise operators as non-members.

13.2.4 When overloading the subscript operator (operator[]) implement both

const and non-const versions.

classes.

objects.

operator.

constructor.

with the ref-qualifier &.

or define it =delete.

called.

428 of 510

other members.

special semantics.

the built-in counterparts.

4 - Rejected Non-generic

3 - Significant differences [A8-4-1](#page-152-1) AUTOSAR C++

3 - Significant differences [A14-7-2](#page-253-0) Allowed to declare

3 - Significant differences [A14-8-2](#page-255-0) Function templates

[A15-5-3](#page-314-0)

3 - Significant differences [A16-2-1](#page-320-1) Path specifier /is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A16-0-1](#page-317-1) Conditional

4 - Rejected

4 - Rejected

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A15-1-1](#page-275-0)

2 - Small differences [A15-5-1](#page-308-0)

2 - Small differences [M15-3-3](#page-298-0)

2 - Small differences [A15-5-2,](#page-312-0)

13.2.5 Implement a minimal set of operators and use them to implement

14.1.1 Use variadic templates rather

14.2.1 Declare template specializations in the same file as the primary template they specialize.

14.2.2 Do not explicitly specialize a function template that is overloaded

14.2.3 Declare extern an explicitly

15.1.1 Only use instances of

15.2.1 Do not throw an exception from

15.3.1 Do not access non-static members from a catch handler of constructor/destructor

15.3.2 Ensure that a program does not

16.1.1 Use the preprocessor only for implementing include guards, and including header files with include

16.1.2 Do not include a path specifier in filenames supplied in #include

16.1.3 Match the filename in a #include directive to the one on the file system.

result in a call to std::terminate.

with other templates.

instantiated template.

a destructor.

guards.

directives.

429 of 510

function try block.

std::exception for exceptions.

all other related operators.

than an ellipsis.

critical and safety-related systems AUTOSAR AP Release 18-10

design

rule.

variadic arguments.

defined

declared.

forbidden.

principle; There is no need for a new

Coding Guidelines prohibits usage of

in a header file that declares user-

type, for which the specialization is

specialization is

and unconditional file inclusion is

allowed to specify a path relative to path passed to the

allowed.

compiler.

4 - Rejected The rule defines a

4 - Rejected There shall be

3 - Significant differences [A18-1-4](#page-336-0) Rule reformulated

4 - Rejected The rule is only a

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A17-1-1](#page-327-0)

2 - Small differences [A18-9-3](#page-358-0)

2 - Small differences [A18-9-2](#page-356-0)

2 - Small differences [A18-9-4](#page-358-1)

2 - Small differences [A23-0-1](#page-369-1)

— AUTOSAR CONFIDENTIAL —

16.1.4 Use <> brackets for system and standard library headers. Use quotes

16.1.5 Include directly the minimum number of headers required

17.2.1 Wrap use of the C Standard

17.3.1 Do not use std::move on objects declared with const or const & type.

17.3.2 Use std::forward to forward

17.3.3 Do not subsequently use the

17.3.4 Do not create smart pointers of

17.3.5 Do not create an rvalue

17.4.1 Use const container calls when result is immediately converted to a

17.1.1 Do not use std::vector<bool>. 2 - Small differences [A18-1-2](#page-335-0)

for all other headers.

for compilation.

Library.

array type.

universal references.

argument to std::forward.

reference of std::array.

const iterator.

430 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

coding style.

these are the only forms allowed by the C++ Language Standard. No need for a new rule.

no unused include directives, however all needed headers shall be included explicitly. See: [A16-2-2,](#page-321-0) [A16-2-3.](#page-322-0)

to better capture the problem cases and to allow use of smart pointer specializations for

saying that passing std::array by rvalue reference would be less efficient than passing it by

However, usage depends on the case, and it should be allowed to pass std::array by rvalue

array types.

reference.

reference.

hint

Anyway,

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

3 - Significant differences [A2-11-1](#page-48-0) Volatile keyword

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

4 - Rejected The

3 - Significant differences [A18-5-2](#page-344-0) [A18-5-](#page-344-0)

2 - Small differences [A0-1-2](#page-21-0)

17.4.2 Use API calls that construct

17.5.1 Do not ignore the result of std::remove, std::remove\_if or

18.1.1 Do not use platform specific

18.2.1 Use high\_integrity::thread in

18.2.2 Synchronize access to data shared between threads using a single

18.2.3 Do not share volatile data

18.2.4 Use std::call\_once rather than the Double-Checked Locking pattern.

18.3.1 Within the scope of a lock, ensure that no static path results in a

18.3.2 Ensure that order of nesting of

locks in a project forms a DAG.

lock of the same mutex.

431 of 510

objects in place.

std::unique.

multi-threading facilities.

place of std::thread.

between threads.

lock.

critical and safety-related systems AUTOSAR AP Release 18-10

> [2](#page-344-0) prohibits explicit calls to new and delete operators, std::make\_shared, std::make\_unique and similar constructions are recommended.

> chapter is not yet covered, this will be addressed in

high\_integrity::thread is not part of the C++ Language

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

future.

Standard.

future.

future.

future.

future.

forbidden.

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

**rule:**

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

18.3.6 Do not use relaxed atomics. 5 - Not yet analyzed The "Concurrency"

**Table B.2: HIC++ v4.0**

The following table demonstrates the traceability to Joint Strike Fighter Air Vehicle C++ Coding Standard [\[8\]](#page-382-3). This is not considered as a reproduction, but a mean to compare

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A1-1-1](#page-32-1)

2 - Small differences [A2-3-1](#page-36-1)

Note that the copyright of JSF-AV 2005 allows an unlimited distribution anyway.

**JSF Rule: Relation type: Related**

18.3.3 Do not use

18.3.4 Only use std::unique\_lock when std::lock\_guard cannot be used.

18.3.5 Do not access the members of

18.4.1 Do not use std::condition\_variable\_any on

<span id="page-431-0"></span>**B.3 Traceability to JSF**

AV Rule 8 All code shall conform to ISO/IEC 14882:2002(E) standard C++.

AV Rule 9 Only those characters specified in the C++ basic source

character set will be used. [...].

the two standards.

432 of 510

std::recursive\_mutex.

std::mutex directly.

a std::mutex

critical and safety-related systems AUTOSAR AP Release 18-10

> chapter is not yet covered, this will be addressed in

> chapter is not yet covered, this will be addressed in

> chapter is not yet covered, this will be addressed in

> chapter is not yet covered, this will be addressed in

> chapter is not yet covered, this will be addressed in

future.

future.

future.

future.

future.

**Comment:**

4 - Rejected Agreed for wchar\_t

4 - Rejected JSF-specific rule.

4 - Rejected Source

2 - Small differences [A2-5-2](#page-38-0)

2 - Small differences [M2-13-4](#page-50-0)

2 - Small differences [M0-3-1](#page-28-1)

2 - Small differences [M19-3-1](#page-359-1)

2 - Small differences [M18-2-1](#page-340-0)

2 - Small differences [A18-0-3](#page-332-0)

2 - Small differences [M17-0-5](#page-326-1)

2 - Small differences [M18-7-1](#page-355-0)

2 - Small differences [M27-0-1](#page-377-1)

2 - Small differences [A18-0-2](#page-331-1)

2 - Small differences [M18-0-3](#page-332-0)

2 - Small differences [M18-0-4](#page-332-0)

2 - Small differences [A16-0-1](#page-317-1)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

AV Rule 10 Values of character types will be restricted to a defined and documented subset of ISO 10646-1.

AV Rule 12 The following digraphs will

AV Rule 13 Multi-byte characters and wide string literals will not be used.

AV Rule 14 Literal suffixes shall use uppercase rather than lowercase

AV Rule 15 Provision shall be made for run-time checking (defensive

AV Rule 16 Only DO-178B level A [15] certifiable or SEAL 1 C/C++ libraries shall be used with safety-critical (i.e.

AV Rule 17 The error indicator errno

AV Rule 18 The macro offsetof, in library <stddef.h>, shall not be used.

AV Rule 19 <locale.h> and the setlocale function shall not be used.

AV Rule 20 The setjmp macro and the longjmp function shall not be used.

AV Rule 21 The signal handling facilities of <signal.h> shall not be

AV Rule 22 The input /output library

AV Rule 23 The library functions atof, atoi and atol from library <stdlib.h>

AV Rule 24 The library functions abort, exit, getenv and system from library

AV Rule 25 The time handling functions of library

AV Rule 26 Only the following preprocessor directives shall be used: 1. #ifndef 2. #define 3. #endif 4.

<stdio.h> shall not be used.

<stdlib.h> shall not be used.

<time.h> shall not be used.

shall not be used.

#include.

433 of 510

not be used [...].

letters.

used.

programming).

SEAL 1) code.

shall not be used.

AV Rule 11 Trigraphs will not be used. 2 - Small differences [A2-5-1](#page-37-0)

critical and safety-related systems AUTOSAR AP Release 18-10

> files encoding is too restrictive and not covered by AUTOSAR C++ Coding Guidelines.

type only, [A2-13-3.](#page-52-0)

[M16-2-3](#page-320-1)

2 - Small differences [A16-0-1,](#page-317-1)

2 - Small differences [A16-0-1](#page-317-1)

2 - Small differences [A16-0-1](#page-317-1)

2 - Small differences [A16-0-1](#page-317-1)

2 - Small differences [A16-0-1](#page-317-1)

2 - Small differences [A16-0-1](#page-317-1)

2 - Small differences [A3-3-1](#page-59-0)

2 - Small differences [M16-2-3](#page-320-1)

2 - Small differences [A16-2-2,](#page-321-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected The

[A16-2-3](#page-322-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Including

files using quotes is also possible.

rule is vague; more precisely explained by AV Rules 37 and

38.

AV Rule 27 #ifndef, #define and #endif will be used to prevent multiple inclusions of the same header file. Other techniques to prevent the multiple inclusions of header files will

AV Rule 28 The #ifndef and #endif preprocessor directives will only be used as defined in AV Rule 27 to prevent multiple inclusions of the same header

AV Rule 29 The #define pre-processor directive shall not be used to create inline macros. Inline functions shall be

AV Rule 30 The #define pre-processor directive shall not be used to define constant values. Instead, the const qualifier shall be applied to variable declarations to

AV Rule 31 The #define pre-processor directive will only be used as part of the technique to prevent multiple inclusions of the same header file.

AV Rule 32 The #include preprocessor directive will only be used to

AV Rule 33 The #include directive shall use the <filename.h> notation to

AV Rule 34 Header files should contain logically related declarations only.

AV Rule 35 A header file will contain a mechanism that prevents multiple

AV Rule 36 Compilation dependencies should be minimized when possible.

AV Rule 37 Header (include) files should include only those header files that are required for them to successfully compile. Files that are only used by the associated .cpp file should be placed in the .cpp file - not

not be used.

used instead.

specify constant values.

include header (\*.h) files.

include header files.

inclusions of itself.

the .h file.

434 of 510

file.

3 - Significant differences [A16-2-3](#page-322-0) Forward

[3-1](#page-59-0)

[3-1](#page-59-0)

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M3-2-4,](#page-58-0) [A3-](#page-59-0)

2 - Small differences [M3-2-4,](#page-58-0) [A3-](#page-59-0)

2 - Small differences [A7-1-7](#page-132-1)

3 - Significant differences [A17-0-1](#page-325-2)

— AUTOSAR CONFIDENTIAL —

AV Rule 43 Tabs should be avoided. 4 - Rejected Coding style is not

AV Rule 38 Declarations of classes that are only accessed via pointers (\*) or references (&) should be supplied by forward headers that contain only

AV Rule 39 Header files (\*.h) will not contain non-const variable definitions

AV Rule 40 Every implementation file shall include the header files that uniquely define the inline functions,

AV Rule 41 Source lines will be kept to a length of 120 characters or less.

AV Rule 42 Each expression-statement will be on

AV Rule 44 All indentations will be at least two spaces and be consistent

AV Rule 45 All words in an identifier will be separated by the "\_" character.

AV Rule 46 User-specified identifiers (internal and external) will not rely on significance of more than 64

AV Rule 47 Identifiers will not begin with the underscore character "\_".

within the same source file.

forward declarations.

or function definitions.

a separate line.

characters.

435 of 510

types, and templates used.

critical and safety-related systems AUTOSAR AP Release 18-10

> declarations considered as a possible solution for unnecessarry

inclusions.

covered

covered

covered

covered

covered

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A3-1-2](#page-54-0)

2 - Small differences [A16-2-1](#page-320-1)

2 - Small differences [A3-1-3](#page-54-1)

2 - Small differences [A2-8-1](#page-42-0)

2 - Small differences [A2-8-2](#page-42-0)

— AUTOSAR CONFIDENTIAL —

AV Rule 48 Identifiers will not differ by: (a) Only a mixture of case, (b) The presence/absence of the underscore character, (c) The interchange of the letter "O", with the number "0" or the letter "D", (d) The interchange of the letter "I", with the number "1" or the letter "l", (e) The interchange of the letter "S" with the number "5", (f) The interchange of the letter "Z" with the number "2", (g) The interchange of the

AV Rule 49 All acronyms in an identifier will be composed of uppercase letters.

AV Rule 50 The first word of the name of a class, structure, namespace, enumeration, or type created with typedef will begin with an uppercase letter. All others letters will be

AV Rule 51 All letters contained in function and variable names will be composed entirely of lowercase letters.

AV Rule 52 Identifiers for constant and enumerator values shall be lowercase.

AV Rule 53 Header files will always have a file name extension of ".h".

AV Rule 53.1 The following character sequences shall not appear in header

AV Rule 54 Implementation files will always have a file name extension of

AV Rule 55 The name of a header file should reflect the logical entity for

AV Rule 56 The name of an implementation file should reflect the logical entity for which it provides definitions and have a ".cpp" extension (this name will normally be identical to the header file that provides the corresponding declarations.)

which it provides declarations.

file names: ', \, /\*, //, or ".

".cpp".

436 of 510

letter "n" with the letter "h".

lowercase.

critical and safety-related systems AUTOSAR AP Release 18-10

covered

covered

covered

covered

covered

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Code metrics are

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A11-0-2](#page-197-0)

3 - Significant differences [A11-0-1](#page-196-1)

2 - Small differences [M11-0-1](#page-196-1)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-3-1](#page-116-0)

AV Rule 57 The public, protected, and private sections of a class will be declared in that order (the public section is declared before the protected section which is declared

AV Rule 58 When declaring and defining functions with more than two parameters, the leading parenthesis and the first argument will be written on the same line as the function name. Each additional argument will be written on a separate line (with the closing parenthesis directly after the

AV Rule 59 The statements forming the body of an if, else if, else, while, do...while or for statement shall always be enclosed in braces, even if the

AV Rule 60 Braces ("{}") which enclose a block will be placed in the same column, on separate lines directly

AV Rule 61 Braces ("{}") which enclose a block will have nothing else on the line except comments (if necessary).

AV Rule 62 The dereference operator "\*" and the address-of operator "&" will be directly connected with the type-

AV Rule 63 Spaces will not be used around "." or "->", nor between unary

AV Rule 64 A class interface should be

AV Rule 65 A structure should be used to model an entity that does not require

AV Rule 66 A class should be used to model an entity that maintains an

AV Rule 67 Public and protected data should only be used in structs - not

operators and operands.

complete and minimal.

an invariant.

invariant.

classes.

437 of 510

braces form an empty block.

before and after the block.

before the private section).

last argument).

specifier.

critical and safety-related systems AUTOSAR AP Release 18-10

covered

covered

covered

covered

covered

covered

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

not covered by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

4 - Rejected Friend declarations

[1-4,](#page-89-0) [M7-5-1,](#page-146-0) [M7-5-2,](#page-146-0) [A7-](#page-146-0) [5-1,](#page-146-0) [M12-1-1](#page-206-0)

[2,](#page-287-0) [M11-0-1,](#page-196-1) [M9-3-1,](#page-178-1) [A9-](#page-178-1)

[3-1](#page-178-1)

4 - Rejected No rule needed.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[M12-1-1](#page-206-0)

3 - Significant differences [A12-0-1](#page-200-1) It

2 - Small differences [M9-3-3](#page-180-0)

2 - Small differences [A3-8-1,](#page-63-1) [A5-](#page-89-0)

2 - Small differences [A12-1-1,](#page-205-0)

2 - Small differences [M12-1-1](#page-206-0)

3 - Significant differences [A15-2-](#page-287-0)

2 - Small differences [A12-6-1](#page-215-0)

2 - Small differences [A8-5-1](#page-172-0)

2 - Small differences [A12-7-1](#page-216-0)

— AUTOSAR CONFIDENTIAL —

AV Rule 68 Unneeded implicitly generated member functions

AV Rule 69 A member function that does not affect the state of an object (its instance variables) will be declared

AV Rule 70 A class will have friends only when a function or object requires access to the private elements of the class, but is unable to be a member of the class for logical or efficiency

AV Rule 70.1 An object shall not be improperly used before its lifetime

AV Rule 71 Calls to an externally visible operation of an object, other than its constructors, shall not be allowed until the object has been fully

AV Rule 71.1 A class's virtual functions shall not be invoked from its destructor

AV Rule 72 The invariant for a class should be: (a) a part of the postcondition of every class constructor, (b) a part of the precondition of the class destructor (if any), (c) a part of the precondition and postcondition of every other publicly

AV Rule 73 Unnecessary default constructors shall not be defined.

AV Rule 74 Initialization of nonstatic class members will be performed through the member initialization list rather than through assignment in the

AV Rule 75 Members of the initialization list shall be listed in the order in which they are declared in

AV Rule 76 A copy constructor and an assignment operator shall be declared for classes that contain pointers to data

items or nontrivial destructors.

or any of its constructors.

accessible operation.

body of a constructor.

the class.

438 of 510

begins or after its lifetime ends.

shall be explicitly disallowed.

const.

reasons.

initialized.

critical and safety-related systems AUTOSAR AP Release 18-10

> is allowed to follow both "Rule of zero" and "Rule of five".

> are prohibited, see:

No enforcement on pre/postcondition checking in the Coding Guidelines

[A11-3-1.](#page-199-0)

4 - Rejected No ambiguity in

[A18-5-2](#page-344-0)

4 - Rejected The rule is vague.

4 - Rejected The rule is vague.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A12-8-1](#page-219-0)

2 - Small differences [A12-4-1](#page-212-0)

2 - Small differences [A15-1-4,](#page-281-0)

2 - Small differences [A12-0-1](#page-200-1)

2 - Small differences [A12-8-5](#page-225-0)

2 - Small differences [A13-2-1](#page-234-0)

2 - Small differences [A6-2-1](#page-112-4)

2 - Small differences [A13-5-4](#page-241-0)

2 - Small differences [A10-4-1](#page-195-0)

3 - Significant differences [A10-1-1](#page-186-0)

— AUTOSAR CONFIDENTIAL —

AV Rule 77 A copy constructor shall copy all data members and bases that affect the class invariant (a data element representing a cache, for example, would not need to be copied).

AV Rule 77.1 The definition of a member function shall not contain default arguments that produce a signature identical to that of the implicitly-declared copy constructor for the corresponding class/structure.

AV Rule 78 All base classes with a virtual function shall define a virtual

AV Rule 79 All resources acquired by a class shall be released by the class's

AV Rule 80 The default copy and assignment operators will be used for classes when those operators offer

AV Rule 81 The assignment operator shall handle self-assignment correctly.

AV Rule 82 An assignment operator shall return a reference to \*this.

AV Rule 83 An assignment operator shall assign all data members and bases that affect the class invariant (a data element representing a cache, for example, would not need to be copied).

AV Rule 84 Operator overloading will be used sparingly and in a

AV Rule 85 When two operators are opposites (such as == and !=), both will be defined and one will be defined in

AV Rule 86 Concrete types should be used to represent simple independent

AV Rule 87 Hierarchies should be

AV Rule 88 Multiple inheritance shall only be allowed in the following restricted form: n interfaces plus m private implementations, plus at most

based on abstract classes.

one protected implementation.

destructor.

destructor.

reasonable semantics.

conventional manner.

terms of the other.

concepts.

439 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

C++14, see

14882:2014 C++14 12.8 [class.copy]2

ISO/IEC

Design

rule.

Design

rule.

principle; There is no need for a new

principle; There is no need for a new

4 - Rejected Virtual inheritance

4 - Rejected The rule is vague.

4 - Rejected The rule is vague.

2 - Small differences [M10-1-3](#page-187-0)

2 - Small differences [A10-0-1](#page-185-1)

2 - Small differences [A10-0-2](#page-185-1)

2 - Small differences [A10-2-1](#page-188-0)

2 - Small differences [M8-3-1](#page-152-0)

2 - Small differences [A5-0-4](#page-81-0)

2 - Small differences [M5-2-12](#page-103-1)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A5-10-1](#page-110-1) Testing for equality

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

AV Rule 88.1 A stateful virtual base shall be explicitly declared in each

AV Rule 89 A base class shall not be both virtual and non-virtual in the same

AV Rule 90 Heavily used interfaces should be minimal, general

AV Rule 91 Public inheritance will be used to implement "is-a" relationships.

AV Rule 92 A subtype (publicly derived classes) will conform to the following guidelines with respect to all classes involved in the polymorphic assignment of different subclass instances to the same variable or parameter during the execution of the system: (1) Preconditions of derived methods must be at least as weak as the preconditions of the methods they override. (2) Postconditions of derived methods must be at least as strong as the postconditions of the methods they override. In other words, subclass methods must expect less and deliver more than the base class methods they override. This rule implies that subtypes will conform to the Liskov

derived class that accesses it.

hierarchy.

and abstract.

Substitution Principle.

public inheritance.

derived class.

polymorphically.

should be used.

440 of 510

AV Rule 93 "has-a" or "is-implementedin-terms-of" relationships will be modeled through membership or non-

AV Rule 94 An inherited nonvirtual function shall not be redefined in a

AV Rule 95 An inherited default parameter shall never be redefined.

AV Rule 96 Arrays shall not be treated

AV Rule 97 Arrays shall not be used in interfaces. Instead, the Array class

AV Rule 97.1 Neither operand of an equality operator (== or !=) shall be a pointer to a virtual member function.

critical and safety-related systems AUTOSAR AP Release 18-10

> should not be used, see: [M10-1-1.](#page-187-0)

> principle; There is no need for a new

> principle; There is no need for a new

> with nullpointer-constant is

allowed.

Design

rule.

Design

4 - Rejected Not compliant with

[3-6](#page-0-0)

4 - Rejected Rule concerns

4 - Rejected Rule concerns test

4 - Rejected This rule is vague.

4 - Rejected This rule is vague.

3 - Significant differences [A3-1-5](#page-55-0) Also included

4 - Rejected Code metrics are

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M7-3-1](#page-141-0)

3 - Significant differences [M7-3-4,](#page-141-0) [M7-](#page-0-0)

2 - Small differences [A14-1-1](#page-245-2)

2 - Small differences [A14-7-2](#page-253-0)

2 - Small differences [M3-1-2](#page-54-1)

2 - Small differences [A8-4-1](#page-152-1)

— AUTOSAR CONFIDENTIAL —

AV Rule 98 Every nonlocal name, except main(), should be placed in

AV Rule 99 Namespaces will not be nested more than two levels deep.

AV Rule 100 Elements from a namespace should be selected as follows: (a) using declaration or explicit qualification for few (approximately five) names, (b) using directive for many names.

AV Rule 101 Templates shall be reviewed as follows: (1) with respect to the template in isolation considering assumptions or requirements placed on its arguments, (2) with respect to all functions instantiated by actual

AV Rule 102 Template tests shall be created to cover all actual template

AV Rule 103 Constraint checks should be applied to template arguments.

AV Rule 104 A template specialization shall be declared before its use.

AV Rule 105 A template definition's

on its instantiation contexts should be

AV Rule 106 Specializations for pointer types should be made where

AV Rule 107 Functions shall always be

AV Rule 108 Functions with variable numbers of arguments shall not be

AV Rule 109 A function definition should not be placed in a class specification unless the function is

AV Rule 110 Functions with more than

7 arguments will not be used.

some namespace.

arguments.

instantiations.

dependence

minimized.

appropriate.

used.

441 of 510

declared at file scope.

intended to be inlined.

critical and safety-related systems AUTOSAR AP Release 18-10

the

AUTOSAR general requirements.

code review

"Minimized" has no technical meaning.

template methods and methods of template classes.

not covered by AUTOSAR C++ Coding Guidelines.

process.

process.

"Where appropriate" has no technical

meaning.

[3-1,](#page-178-1) [A20-8-](#page-360-0) [2,](#page-360-0) [A20-8-3](#page-361-0)

[point-of-exit](#page-507-3).

It is not a coding

not covered by AUTOSAR C++ Coding Guidelines.

rule.

4 - Rejected See [Single-](#page-507-3)

2 - Small differences [M7-5-2](#page-146-0)

2 - Small differences [A8-4-2](#page-153-0)

2 - Small differences [A8-4-2](#page-153-0)

2 - Small differences [A8-4-7](#page-159-0)

2 - Small differences [A8-4-10](#page-163-1)

2 - Small differences [A8-4-7](#page-159-0)

2 - Small differences [A8-4-9](#page-162-0)

3 - Significant differences [A8-4-10](#page-163-1)

3 - Significant differences [A8-4-10](#page-163-1)

3 - Significant differences [A8-4-10](#page-163-1)

2 - Small differences [A7-5-2](#page-148-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected This rule is vague.

4 - Rejected Code metrics are

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M9-3-1,](#page-178-1) [A9-](#page-178-1)

AV Rule 111 A function shall not return a pointer or reference to a non-static

AV Rule 112 Function return values should not

AV Rule 113 Functions will have a

AV Rule 114 All exit points of valuereturning functions shall be through

AV Rule 115 If a function returns error information, then that error information

AV Rule 116 Small, concrete-type arguments (two or three words in size) should be passed by value if changes made to formal parameters should not be reflected in the calling function.

AV Rule 117 Arguments should be passed by reference if NULL values

AV Rule 117.1 An object should be passed as const T& if the function should not change the value of the

AV Rule 117.2 An object should be passed as T& if the function may

AV Rule 118 Arguments should be passed via pointers if NULL values are

AV Rule 118.1 An object should be passed as const T\* if its value should

AV Rule 118.2 An object should be passed as T\* if its value may be

AV Rule 119 Functions shall not call themselves, either directly or indirectly (i.e. recursion shall not be allowed).

AV Rule 120 Overloaded operations or methods should form families that use the same semantics, share the same name, have the same purpose, and that are differentiated by formal

AV Rule 121 Only functions with 1 or 2 statements should be considered

candidates for inline functions.

change the value of the object.

obscure resource ownership.

local object.

single exit point.

return statements.

will be tested.

are not possible.

object.

possible.

modified.

parameters.

442 of 510

not be modified.

4 - Rejected This rule is vague.

4 - Rejected Forwarding

[4-3](#page-35-1)

2 - Small differences [A3-1-6](#page-57-0)

2 - Small differences [M0-1-9,](#page-22-0) [A1-](#page-35-1)

2 - Small differences [M2-7-1](#page-39-0)

2 - Small differences [A2-7-2](#page-39-1)

2 - Small differences [A2-7-5](#page-42-1)

3 - Significant differences [A2-7-3](#page-40-0)

3 - Significant differences [A2-7-3](#page-40-0)

2 - Small differences [A2-10-1](#page-43-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected

4 - Rejected

4 - Rejected

4 - Rejected

— AUTOSAR CONFIDENTIAL —

AV Rule 122 Trivial accessor and mutator functions should be inlined.

AV Rule 123 The number of accessor and mutator functions should be

AV Rule 124 Trivial forwarding

AV Rule 125 Unnecessary temporary

AV Rule 126 Only valid C++ style

AV Rule 127 Code that is not used (commented out) shall be deleted.

AV Rule 128 Comments that document actions or sources (e.g. tables, figures, paragraphs, etc.) outside of the file being documented will not be allowed.

AV Rule 129 Comments in header files should describe the externally visible behavior of the functions or classes

AV Rule 130 The purpose of every line of executable code should be explained by a comment, although one comment may describe more than one

AV Rule 131 One should avoid stating in comments what is better stated in code (i.e. do not simply repeat what

AV Rule 132 Each variable declaration, typedef, enumeration value, and structure member will be commented.

AV Rule 133 Every source file will be documented with an introductory comment that provides information on the file name, its contents, and any program-required information (e.g. legal statements,

AV Rule 134 Assumptions (limitations) made by functions should be documented in the

AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and

copyright information, etc).

therefore hide that identifier.

function's preamble.

443 of 510

functions should be inlined.

objects should be avoided.

comments (//) shall be used.

being documented.

line of code.

is in the code).

minimized.

critical and safety-related systems AUTOSAR AP Release 18-10

It is not a coding

functions are

templates and they most likely will be

rule.

mostly

inlined.

2 - Small differences [M3-4-1](#page-63-0)

3 - Significant differences [A3-3-1](#page-59-0)

2 - Small differences [M3-3-2](#page-63-2)

2 - Small differences [M3-2-3](#page-58-0)

2 - Small differences [A7-1-4](#page-129-0)

2 - Small differences [A7-1-9](#page-134-1)

2 - Small differences [A8-5-0](#page-170-0)

2 - Small differences [M3-4-1](#page-63-0)

2 - Small differences [M8-5-2](#page-173-0)

2 - Small differences [A7-2-4](#page-140-1)

2 - Small differences [A0-4-1](#page-29-0)

2 - Small differences [M3-9-3](#page-67-2)

2 - Small differences [A7-2-5](#page-140-0)

2 - Small differences [M2-13-2](#page-50-0)

2 - Small differences [A2-13-5](#page-0-0)

2 - Small differences [A5-1-1](#page-86-0)

2 - Small differences [A2-13-4](#page-52-1)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

AV Rule 136 Declarations should be at

AV Rule 137 All declarations at file scope should be static where possible.

AV Rule 138 Identifiers shall not simultaneously have both internal and external linkage in the same translation

AV Rule 139 External objects will not be declared in more than one file.

AV Rule 140 The register storage class

AV Rule 141 A class, structure, or enumeration will not be declared in the

AV Rule 142 All variables shall be

AV Rule 143 Variables will not be introduced until they can be initialized

AV Rule 144 Braces shall be used to indicate and match the structure in the non-zero initialization of arrays and

AV Rule 145 In an enumerator list, the "=" construct shall not be used to explicitly initialize members other than the first, unless all items are explicitly

AV Rule 146 Floating point implementations shall comply with a defined floating point standard. The standard that will be

AV Rule 147 The underlying bit representations of floating point numbers shall not be used in any way by the programmer.

AV Rule 148 Enumeration types shall be used instead of integer types (and constants) to select from a limited

AV Rule 149 Octal constants (other

AV Rule 150 Hexadecimal constants will be represented using all uppercase

AV Rule 151 Numeric values in code will not be used; symbolic values will

AV Rule 151.1 A string literal shall not

than zero) shall not be used.

used is the ANSI/IEEE Std 754

the smallest feasible scope.

specifier shall not be used.

definition of its type.

initialized before use.

with meaningful values.

structures.

initialized.

series of choices.

be used instead.

be modified.

444 of 510

letters.

unit.

2 - Small differences [A7-1-7](#page-132-1)

2 - Small differences [A9-6-2](#page-184-0)

2 - Small differences [A12-0-2](#page-203-0)

2 - Small differences [M5-14-1](#page-111-0)

2 - Small differences [A5-2-6](#page-99-0)

2 - Small differences [M5-2-11,](#page-100-0)

2 - Small differences [M6-2-1](#page-112-4)

2 - Small differences [M5-0-4,](#page-77-0) [M5-](#page-78-0)

2 - Small differences [M5-0-4,](#page-77-0) [M5-](#page-78-0)

2 - Small differences [M5-8-1](#page-110-0)

2 - Small differences [M5-8-1](#page-110-0)

2 - Small differences [M5-3-2](#page-103-0)

2 - Small differences [M5-3-4](#page-103-0)

3 - Significant differences [A0-4-2](#page-30-0)

2 - Small differences [M5-18-1](#page-112-1)

3 - Significant differences [A5-0-3](#page-84-0)

— AUTOSAR CONFIDENTIAL —

[M5-3-3](#page-103-0)

[0-9](#page-78-0)

[0-9](#page-78-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A9-6-1](#page-182-0) Any

AV Rule 152 Multiple variable declarations shall not be allowed on the same line.

AV Rule 154 Bit-fields shall have explicitly unsigned integral or enumeration types only.

AV Rule 155 Bit-fields will not be used to pack data into a word for the sole

AV Rule 156 All the members of a structure (or class) shall be named and shall only be accessed via their names.

AV Rule 157 The right hand operand of a && or ||operator shall not contain side

AV Rule 158 The operands of a logical && or ||shall be parenthesized if the operands contain binary operators.

AV Rule 159 Operators ||, &&, and unary & shall not be overloaded.

AV Rule 160 An assignment expression shall be used only as the expression in an expression statement.

AV Rule 162 Signed and unsigned values shall not be mixed in arithmetic

AV Rule 163 Unsigned arithmetic shall

AV Rule 164 The right hand operand of a shift operator shall lie between zero and one less than the width in bits of the left-hand operand (inclusive).

AV Rule 164.1 The left-hand operand of a right-shift operator shall not have a

AV Rule 165 The unary minus operator shall not be applied to an unsigned

AV Rule 166 The sizeof operator will not be used on expressions that

AV Rule 167 The implementation of integer division in the chosen compiler shall be determined, documented and

AV Rule 168 The comma operator shall

AV Rule 169 Pointers to pointers should be avoided when possible.

or comparison operations.

not be used.

negative value.

contain side effects.

taken into account.

not be used.

445 of 510

expression.

purpose of saving space.

effects.

AV Rule 153 Unions shall not be used. 2 - Small differences [A9-5-1](#page-181-0)

critical and safety-related systems AUTOSAR AP Release 18-10

> type with a defined size is allowed to be used for a bit-

field.

4 - Rejected Only nullptr

4 - Rejected Implementation

[2-6](#page-99-0)

3 - Significant differences [M5-2-9](#page-100-0) Not fully covered.

4 - Rejected It is not a coding

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constant shall be used, see: [A4-10-](#page-72-0)

principle. There is no need for a new

[1.](#page-72-0)

rule.

rule.

3 - Significant differences [A5-0-3](#page-84-0)

2 - Small differences [M5-0-18](#page-84-0)

2 - Small differences [M7-5-2](#page-146-0)

2 - Small differences [A5-3-2](#page-104-0)

2 - Small differences [A13-5-3](#page-240-0)

2 - Small differences [M5-2-3](#page-94-0)

2 - Small differences [A4-7-1](#page-70-0)

2 - Small differences [M0-1-9](#page-22-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-2,](#page-94-0) [A5-](#page-99-0)

AV Rule 170 More than 2 levels of pointer indirection shall not be used.

AV Rule 171 Relational operators shall not be applied to pointer types except where both operands are of the same type and point to: (a) the same object, (b) the same function, (c) members of the same object, or (d) elements of the same array (including one past the end

AV Rule 173 The address of an object with automatic storage shall not be assigned to an object which persists after the object has ceased to exist.

AV Rule 174 The null pointer shall not

AV Rule 175 A pointer shall not be compared to NULL or be assigned

AV Rule 176 A typedef will be used to simplify program syntax when

AV Rule 177 User-defined conversion

AV Rule 178 Down casting (casting from base to derived class) shall only be allowed through one of the following mechanism: (a) Virtual functions that act like dynamic casts (most likely useful in relatively simple cases), (b) Use of the visitor (or similar) pattern (most likely useful in complicated

AV Rule 179 A pointer to a virtual base class shall not be converted to a

AV Rule 180 Implicit conversions that may result in a loss of information shall

AV Rule 181 Redundant explicit casts

AV Rule 182 Type casting from any type to or from pointers shall not be

AV Rule 183 Every possible measure should be taken to avoid type casting.

pointer to a derived class.

of the same array).

be de-referenced.

NULL; use plain 0 instead.

declaring function pointers.

functions should be avoided.

cases)

not be used.

used.

446 of 510

will not be used.

4 - Rejected The continue

[4-5](#page-117-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

statement usage is allowed within forloops, see: [M6-6-3.](#page-126-2)

2 - Small differences [M5-0-5](#page-77-0)

2 - Small differences [A5-2-2](#page-95-0)

2 - Small differences [M0-1-1](#page-19-2)

2 - Small differences [M0-1-9](#page-22-0)

3 - Significant differences [A6-6-1](#page-124-0)

2 - Small differences [A6-6-1](#page-124-0)

2 - Small differences [M6-4-5](#page-117-0)

2 - Small differences [M6-4-2](#page-117-0)

2 - Small differences [M6-4-6](#page-117-0)

2 - Small differences [M6-4-7](#page-117-0)

2 - Small differences [A6-4-1](#page-117-0)

2 - Small differences [M6-5-2](#page-121-0)

2 - Small differences [A6-5-4](#page-124-1)

2 - Small differences [A6-5-4](#page-124-1)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-4-3,](#page-117-0) [M6-](#page-117-0)

AV Rule 184 Floating point numbers shall not be converted to integers unless such a conversion is a specified algorithmic requirement or is necessary for a hardware interface.

Rule 185 C++ style casts (const\_cast, reinterpret\_cast, and static\_cast) shall be used instead of the traditional C-

AV Rule 186 There shall be no

AV Rule 187 All non-null statements shall potentially have a side-effect.

AV Rule 188 Labels will not be used,

AV Rule 189 The goto statement shall

AV Rule 190 The continue statement

AV Rule 191 The break statement shall not be used (except to terminate the

AV Rule 192 All if, else if constructs will contain either a final else clause or a comment indicating why a final else

AV Rule 193 Every non-empty case clause in a switch statement shall be terminated with a break statement.

AV Rule 194 All switch statements that do not intend to test for every enumeration value shall contain a final

AV Rule 195 A switch expression will

AV Rule 196 Every switch statement will have at least two cases and a

AV Rule 197 Floating point variables shall not be used as loop counters.

AV Rule 198 The initialization expression in a for loop will perform no actions other than to initialize the value

AV Rule 199 The increment expression in a for loop will perform no action other than to change a single loop parameter

not represent a Boolean value.

of a single for loop parameter.

to the next value for the loop.

cases of a switch statement).

clause is not necessary.

default clause.

potential default.

447 of 510

except in switch statements.

AV

style casts.

not be used.

shall not be used.

unreachable code.

[A7-1-2](#page-127-0)

3 - Significant differences [M6-2-1](#page-112-4) Some of presented

3 - Significant differences [A2-11-1](#page-48-0) Volatile keyword

3 - Significant differences [A3-3-2](#page-61-0) Restriction to

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected C++

examples are not misleading and some of them are already covered.

forbidden.

constant-initialized objects only.

exceptions may be used conditionally.

3 - Significant differences [A6-5-2](#page-120-0)

2 - Small differences [M6-5-3](#page-121-0)

2 - Small differences [M6-2-2](#page-116-1)

2 - Small differences [M5-19-1,](#page-112-2)

2 - Small differences [A5-0-1](#page-73-1)

2 - Small differences [A18-5-3](#page-347-0)

2 - Small differences [A3-9-1](#page-66-0)

— AUTOSAR CONFIDENTIAL —

AV Rule 200 Null initialize or increment expressions in for loops will not be used; a while loop will be used instead.

AV Rule 201 Numeric variables being used within a for loop for iteration counting shall not be modified in the

AV Rule 202 Floating point variables shall not be tested for exact equality or

AV Rule 203 Evaluation of expressions shall not lead to overflow/underflow (unless required algorithmically and then should be heavily documented).

AV Rule 204 A single operation with side-effects shall only be used in the following contexts: 1. by itself 2. the right-hand side of an assignment 3. a condition 4. the only argument expression with a side-effect in a function call 5. condition of a loop 6. switch condition 7. single part of a

AV Rule 204.1 The value of an expression shall be the same under any order of evaluation that the

AV Rule 205 The volatile keyword shall not be used unless directly interfacing

AV Rule 206 Allocation/deallocation from/to the free store (heap) shall not

AV Rule 207 Unencapsulated global

AV Rule 208 C++ exceptions shall not be used (i.e. throw, catch and try shall

AV Rule 209 The basic types of int, short, long, float and double shall not be used, but specificlength equivalents should be typedef'd accordingly for each compiler, and these type names used in the code.

body of the loop.

chained operation.

standard permits.

with hardware.

not be used.)

448 of 510

occur after initialization.

data will be avoided.

inequality.

2 - Small differences [A12-0-2](#page-203-0)

2 - Small differences [A12-0-2](#page-203-0)

2 - Small differences [A12-0-2](#page-203-0)

2 - Small differences [A4-7-1](#page-70-0)

2 - Small differences [A5-0-1](#page-73-1)

4 - Rejected [A16-6-1,](#page-324-0)

3 - Significant differences [A1-1-2](#page-33-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A3-3-2](#page-61-0) Intent

3 - Significant differences [M5-0-15](#page-81-0) Pointer arithmetic

4 - Rejected It is not a coding

[4-3](#page-35-1)

4 - Rejected It is not a coding

4 - Rejected It is not a coding

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[A14-1-1,](#page-245-2) [A1-](#page-35-1)

of the rule achieved by restriction to constant-initialized

may be used for array indexing.

This rule is too generic, some cases are covered.

objects.

rule.

rule.

rule.

AV Rule 210 Algorithms shall not make assumptions concerning how data is represented in memory (e.g. big

vs. little endian, base class subobject ordering in derived classes, nonstatic data member ordering across access

AV Rule 210.1 Algorithms shall not make assumptions concerning the order of allocation of nonstatic data members separated by an access

AV Rule 211 Algorithms shall not assume that shorts, ints, longs, floats, doubles or long doubles begin at

AV Rule 212 Underflow or overflow functioning shall not be depended on

AV Rule 213 No dependence shall be placed on C++'s operator precedence rules, below arithmetic operators, in

AV Rule 214 Assuming that non-local static objects, in separate translation units, are initialized in a special order

AV Rule 215 Pointer arithmetic will not

AV Rule 216 Programmers should not attempt to prematurely optimize code.

AV Rule 217 Compile-time and linktime errors should be preferred over

AV Rule 218 Compiler warning levels will be set in compliance with project

AV Rule 219 All tests applied to a base class interface shall be applied to all derived class interfaces as well. If the derived class poses stronger postconditions/invariants, then the new postconditions /invariants shall be substituted in the derived class tests.

AV Rule 220 Structural coverage algorithms shall be applied against

endian

specifiers, etc.)

particular addresses.

in any special way.

shall not be done.

run-time errors.

flattened classes.

449 of 510

policies.

expressions.

be used.

specifier.

4 - Rejected It is not a coding

**rule:**

[A17-0-1](#page-325-2)

[A18-5-4](#page-348-1)

5 - Not yet analyzed The Security

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A3-3-2](#page-61-0) Intent

2 - Small differences [A1-1-1](#page-32-1) Covered by a more

**Table B.3: JSF**

The following table demonstrates the traceability to SEI CERT C++ Coding Standard [\[10\]](#page-382-5). This is not considered as a reproduction, but a mean to compare the two

Note that the copyright of SEI CERT C++ Coding Standard allows an unlimited

2 - Small differences [M7-5-2](#page-146-0)

2 - Small differences [M3-9-1](#page-66-0)

2 - Small differences [A8-4-1](#page-152-1)

2 - Small differences [A13-1-2,](#page-231-1)

2 - Small differences [A8-5-2](#page-173-0)

3 - Significant differences [A18-5-3,](#page-347-0)

— AUTOSAR CONFIDENTIAL —

**SEI CERT Rule: Relation type: Related**

AV Rule 221 Structural coverage of a class within an inheritance hierarchy containing virtual functions shall include testing every possible resolution for each set of identical

<span id="page-449-0"></span>**B.4 Traceability to SEI CERT C++**

polymorphic references.

standards.

object.

variadic function.

a reserved identifier.

type with const or volatile.

ambiguous declarations.

same scope.

DCL55-

boundary.

450 of 510

distribution anyway.

DCL30-C. Declare objects with

DCL40-C. Do not create incompatible declarations of the same function or

DCL50-CPP. Do not define a C-style

DCL51-CPP. Do not declare or define

DCL52-CPP. Never qualify a reference

DCL53-CPP. Do not write syntactically

DCL54-CPP. Overload allocation and deallocation functions as a pair in the

CPP. Avoid information leakage when passing a class object across a trust

DCL56-CPP. Avoid cycles during

initialization of static objects.

appropriate storage durations.

critical and safety-related systems AUTOSAR AP Release 18-10

rule.

**Comment:**

general rule.

chapter is not yet covered, this will be addressed in

of the rule achieved by restriction to constant-initialized

future.

objects.

3 - Significant differences [A15-5-1](#page-308-0) AUTOSAR C++

4 - Rejected Not applicable to

[2-8](#page-100-0)

[2-4](#page-98-0)

[2-1](#page-112-4)

4 - Rejected Use of

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A17-6-1](#page-329-1)

2 - Small differences [M7-3-3](#page-141-0)

2 - Small differences [M3-2-2](#page-58-0)

2 - Small differences [A5-3-2](#page-104-0)

2 - Small differences [A5-2-4,](#page-98-0) [M5-](#page-100-0)

2 - Small differences [A5-2-2,](#page-95-0) [A5-](#page-98-0)

2 - Small differences [A5-0-2,](#page-78-0) [M6-](#page-112-4)

4 - Rejected Use

2 - Small differences [A12-0-2](#page-203-0)

2 - Small differences [A5-0-1](#page-73-1)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-6](#page-98-0) The

DCL57-CPP. Do not let exceptions escape from destructors

DCL58-CPP. Do not modify the

DCL59-CPP. Do not define an unnamed namespace in a header

DCL60-CPP. Obey the one-definition

EXP34-C. Do not dereference null

EXP35-C. Do not modify objects with

EXP36-C. Do not cast pointers into more strictly aligned pointer types.

EXP37-C. Call functions with the correct number and type of arguments.

EXP39-C. Do not access a variable through a pointer of an incompatible

EXP42-C. Do not compare padding

EXP45-C. Do not perform assignments

EXP46-C. Do not use a bitwise operator with a Boolean-like operand.

EXP47-C. Do not call va\_arg with an

EXP50-CPP. Do not depend on the order of evaluation for side effects.

argument of the incorrect type.

in selection statements.

or deallocation functions.

standard namespaces.

file.

rule.

type.

data.

451 of 510

pointers.

temporary lifetime.

critical and safety-related systems AUTOSAR AP Release 18-10

> Coding Guidelines specify more functions that need to be noexcept.

> C++. See EXP54-

Direct and indirect casting of pointer types is prohibited via existing rules.

only case possible in C++ is prohibited via existing rule.

prohibited by existing rules.

of bitwise operators

to following cases: [M5-0-10,](#page-78-0) [M5-0-20,](#page-85-0)

variable arguments are prohibited, see:

restricted

[M5-0-21.](#page-85-0)

[A8-4-1.](#page-152-1)

Effectively

CPP.

[A18-1-1](#page-334-0)

[1-4,](#page-89-0) [M7-5-1,](#page-146-0) [M7-5-2,](#page-146-0) [A7-](#page-146-0) [5-1,](#page-146-0) [M12-1-1](#page-206-0)

[2-2,](#page-95-0) [A5-2-4](#page-98-0)

4 - Rejected Use of

4 - Rejected Use of offsetof()

[19-1](#page-112-2)

[0-15](#page-81-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[3-1](#page-103-0)

2 - Small differences [M5-2-12,](#page-103-1)

3 - Significant differences [M5-3-4,](#page-103-0) [A5-](#page-103-0)

2 - Small differences [A3-8-1,](#page-63-1) [A5-](#page-89-0)

2 - Small differences [A8-5-0](#page-170-0)

2 - Small differences [A5-2-3](#page-97-0)

2 - Small differences [M5-2-6](#page-98-0)

2 - Small differences [M1-0-2](#page-33-0)

2 - Small differences [A5-1-4](#page-89-0)

2 - Small differences [A12-0-2](#page-203-0)

2 - Small differences [A12-8-3](#page-222-0)

2 - Small differences [A4-7-1](#page-70-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A4-7-1,](#page-70-0) [M5-](#page-112-2)

3 - Significant differences [A4-7-1,](#page-70-0) [M5-](#page-81-0)

3 - Significant differences [A5-3-3,](#page-0-0) [A5-](#page-95-0)

EXP51-CPP. Do not delete an array through a pointer of the incorrect type.

EXP52-CPP. Do not rely on side effects

EXP53-CPP. Do not read uninitialized

EXP54-CPP. Do not access an object

EXP55-CPP. Do not access a cv-qualified object through a

EXP56-CPP. Do not call a function with a mismatched language linkage.

EXP57-CPP. Do not cast or delete

EXP58-CPP. Pass an object of the

EXP59-CPP. Use offsetof() on valid

Do not pass a nonstandard-layout type object across execution boundaries.

EXP61-CPP. A lambda object must not outlive any of its reference captured

EXP62-CPP. Do not access the bits of an object representation that are not part of the

EXP63-CPP. Do not rely on the value

INT30-C. Ensure that unsigned integer

INT31-C. Ensure that integer conversions do not result

INT32-C. Ensure that operations on signed integers do not result in

object's value representation.

in lost or misinterpreted data.

of a moved-from object.

operations do not wrap.

pointers to incomplete classes.

correct type to va\_start.

types and members.

EXP60-CPP.

objects.

overflow.

452 of 510

in unevaluated operands.

outside of its lifetime.

cv-unqualified type.

memory.

critical and safety-related systems AUTOSAR AP Release 18-10

Covered

The

first part of EXP57- CPP is entirely covered by [A5-3-3,](#page-0-0) the second part is implicitly rule out by [A5-2-2](#page-95-0) and [A5-2-4.](#page-98-0)

variable arguments are prohibited, see:

is prohibited, see:

[A8-4-1.](#page-152-1)

[M18-2-1.](#page-340-0)

by a combination of existing rules.

[2-9](#page-100-0)

[16,](#page-81-0) [M5-0-17,](#page-81-0) [A5-2-5](#page-100-0)

[16,](#page-81-0) [M5-0-17,](#page-81-0) [A5-2-5](#page-100-0)

RuleLinkM5-

arrays, apart from static constexpr

is prohibited. See:

members,

[A18-1-1.](#page-334-0)

0-16

4 - Rejected Use of C-style

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[M5-0-17](#page-81-0)

2 - Small differences [A5-6-1](#page-109-0)

2 - Small differences [M5-8-1](#page-110-0)

3 - Significant differences [A3-9-1](#page-66-0)

2 - Small differences [A7-2-1](#page-136-0)

2 - Small differences [A5-2-5](#page-100-0)

2 - Small differences [A23-0-2](#page-370-0)

2 - Small differences [A5-2-5](#page-100-0)

3 - Significant differences [M5-0-16,](#page-81-0)

3 - Significant differences [M5-0-](#page-81-0)

2 - Small differences [A5-0-4](#page-81-0)

2 - Small differences [A25-4-1](#page-374-0)

2 - Small differences [A25-1-1](#page-371-1)

3 - Significant differences [A5-2-5](#page-100-0)

3 - Significant differences [M5-0-15](#page-81-0)

3 - Significant differences [M5-0-15](#page-81-0)

3 - Significant differences

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-8,](#page-100-0) [M5-](#page-100-0)

INT33-C. Ensure that division and remainder operations do not result in

INT34-C. Do not shift an expression by a negative number of bits or by greater than or equal to the number of bits that

INT35-C. Use correct integer

INT36-C. Converting a pointer to

INT50-CPP. Do not cast to an out-of-

CTR50-CPP. Guarantee that container indices and iterators are within the

CTR51-CPP. Use valid references, pointers, and iterators to reference

CTR52-CPP. Guarantee that library

CTR54-CPP. Do not subtract iterators that do not refer to the same container.

CTR55-CPP. Do not use an additive operator on an iterator if the result

CTR56-CPP. Do not use pointer arithmetic on polymorphic

CTR57-CPP. Provide a valid ordering

CTR58-CPP. Predicate function

ARR30-C. Do not form or use out-ofbounds pointers or array subscripts.

ARR37-C. Do not add or subtract an integer to a pointer to a non-array

C. Guarantee that library functions do

ARR39-C. Do not add or subtract a

STR30-C. Do not attempt to modify

objects should not be mutable.

not form invalid pointers.

scaled integer to a pointer.

CTR53-CPP. Use valid iterator ranges. 3 - Significant differences [M5-0-](#page-81-0)

divide-by-zero errors.

exist in the operand.

integer or integer to pointer.

range enumeration value.

elements of a container.

functions do not overflow.

precisions.

valid range.

would overflow.

objects.

predicate.

object.

ARR38-

string literals.

453 of 510

3 - Significant differences [A5-2-5](#page-100-0) Effectively covered

4 - Rejected Use of functions

[13-3](#page-52-0)

3 - Significant differences [A5-2-5](#page-100-0) Effectively covered

3 - Significant differences [A5-3-2](#page-104-0) This is a special

3 - Significant differences [A5-2-5](#page-100-0) The specific case

[A18-5-2](#page-344-0)

4 - Rejected Use of

4 - Rejected Use of

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [M5-0-4](#page-77-0)

2 - Small differences [A21-8-1](#page-368-1)

2 - Small differences [A23-0-2](#page-370-0)

3 - Significant differences [A15-1-4,](#page-281-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A2-13-2,](#page-50-0) [A2-](#page-52-0)

STR31-C. Guarantee that storage for strings has sufficient space for character data and the null terminator.

STR32-C. Do not pass a non-nullterminated character sequence to a library function that expects a string

STR34-C. Cast characters to unsigned char before converting to larger integer

STR37-C. Arguments to character-handling functions must be representable as an unsigned char.

STR38-C. Do not confuse narrow and wide character strings and functions.

STR50-CPP. Guarantee that storage for strings has sufficient space for character data and the null terminator.

STR51-CPP. Do not attempt to create

STR52-CPP. Use valid references, pointers, and iterators to reference

STR53-CPP. Range check element

MEM31-C. Free dynamically allocated memory when no longer needed.

MEM34-C. Only free memory allocated

MEM35-C. Allocate sufficient memory

a std::string from a null pointer.

elements of a basic\_string.

access.

dynamically.

for an object.

454 of 510

sizes.

critical and safety-related systems AUTOSAR AP Release 18-10

> by prohibiting outof-range array

> from <cstring> is prohibited by [M18-](#page-332-0)

> Use of wchar\_t is

by prohibiting outof-range array

case of a more general rule.

Intent of this rule is covered by

demanding the use of the RAII pattern.

malloc, calloc and realloc functions is prohibited, see:

malloc, calloc and realloc functions is prohibited, see:

prohibited.

access.

of [A5-2-5.](#page-100-0)

effectively

[A18-5-1.](#page-342-0)

[A18-5-1.](#page-342-0)

access.

[0-5.](#page-332-0)

4 - Rejected Use of

3 - Significant differences [A18-5-3](#page-347-0) Use of

[0-2,](#page-263-0) [A15-2-](#page-287-0) [2,](#page-287-0) [A15-3-3,](#page-292-0) [A15-5-3](#page-314-0)

4 - Rejected Current approach

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected [A18-5-2](#page-344-0) Explicit

2 - Small differences [A3-8-1](#page-63-1)

3 - Significant differences [A15-](#page-263-0)

2 - Small differences [A18-5-10](#page-0-0)

2 - Small differences [A18-5-9](#page-353-0)

2 - Small differences [A20-8-1](#page-359-3)

2 - Small differences [A27-0-3](#page-380-0)

— AUTOSAR CONFIDENTIAL —

MEM36-C.

memory.

MEM52-CPP.

errors.

by calling realloc().

Do not modify the alignment of objects

MEM50-CPP. Do not access freed

MEM51-CPP. Properly deallocate dynamically allocated resources.

Detect and handle memory allocation

MEM53-CPP. Explicitly construct and destruct objects when manually

MEM54-CPP. Provide placement new with properly aligned pointers to

Honor replacement dynamic storage

MEM56-CPP. Do not store an alreadyowned pointer value in an unrelated

MEM57-CPP. Avoid using default operator new for over-aligned types.

FIO50-CPP. Do not alternately input and output from a file stream without

an intervening positioning call.

managing object lifetime.

sufficient storage capacity.

management requirements.

MEM55-CPP.

smart pointer.

455 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> malloc, calloc and realloc functions is prohibited, see:

> memory allocation and deallocation

> limited by [A18-5-2,](#page-344-0)

use of operators new and delete is

object lifetime also covered by [A18-5-](#page-342-0)

is to use managed memory objects, which does not allow to work on a raw storage, but on a type storage, thus no need for

this rule.

prohibited. Managing

[1,](#page-342-0) [A18-5-3.](#page-347-0)

[A18-5-1.](#page-342-0)

operators

[A18-5-4.](#page-348-1)

4 - Rejected Usage of RAII

4 - Rejected Non-generic

4 - Rejected [M27-0-1](#page-377-1) The C IO library is

4 - Rejected [M27-0-1](#page-377-1) The C IO library is

4 - Rejected [M27-0-1](#page-377-1) The C IO library is

4 - Rejected [M27-0-1](#page-377-1) The C IO library is

4 - Rejected [M27-0-1](#page-377-1) The C IO library is

4 - Rejected [M27-0-1](#page-377-1) The C IO library is

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A27-0-1](#page-377-1)

FIO38-C. Do not copy a FILE object. 4 - Rejected [M27-0-1](#page-377-1) The C IO library is

FIO46-C. Do not access a closed file. 4 - Rejected [M27-0-1](#page-377-1) The C IO library is

FIO47-C. Use valid format strings. 4 - Rejected [M27-0-1](#page-377-1) The C IO library is

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A27-0-3](#page-380-0)

FIO51-CPP. Close files when they are

FIO30-C. Exclude user input from

FIO32-C. Do not perform operations on devices that are only appropriate for

FIO34-C. Distinguish between characters read from a file and EOF or

FIO37-C. Do not assume that fgets() or fgetws() returns a nonempty string

FIO39-C. Do not alternately input and output from a stream without an intervening flush or positioning call.

FIO40-C. Reset strings on fgets() or

FIO41-C. Do not call getc(), putc(), getwc(), or putwc() with a stream

FIO42-C. Close files when they are no

FIO44-C. Only use values for fsetpos() that are returned from fgetpos().

FIO45-C. Avoid TOCTOU race conditions while accessing files.

argument that has side effects.

no longer needed.

format strings.

files.

WEOF.

when successful.

fgetws() failure.

longer needed.

456 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> solves the problem and is recommended, see: [A15-1-4,](#page-281-0) [A18-](#page-344-0)

> rule affecting only particular file types on some operating

systems.

not used.

not used.

not used.

not used.

not used.

not used.

not used.

CP.2

not used.

not used.

and Parallelism" chapter is not yet covered, this will be addressed in future. See also

[5-2.](#page-344-0)

4 - Rejected Use of the errno

4 - Rejected Use of the errno

[A15-0-3](#page-266-0)

[A15-5-3](#page-314-0)

[A15-5-3](#page-314-0)

3 - Significant differences [M15-3-3](#page-298-0) Use of function-try-

[M15-3-7](#page-299-0)

3 - Significant differences [A15-4-2](#page-301-0) Use of

[0-2,](#page-263-0) [A15-1-](#page-277-0) [2,](#page-277-0) [A15-1-4](#page-281-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Small differences [M0-3-2,](#page-28-1)

2 - Small differences [A18-0-2](#page-331-1)

2 - Small differences [A15-5-2,](#page-312-0)

2 - Small differences [M17-0-5](#page-326-1)

2 - Small differences [M15-3-6,](#page-299-0)

2 - Small differences [A15-0-2](#page-263-0)

2 - Small differences [A15-2-1](#page-286-0)

2 - Small differences [A15-1-5](#page-285-0)

3 - Significant differences [A15-5-3](#page-314-0)

2 - Small differences [A15-3-5](#page-298-0)

2 - Small differences [A18-0-2](#page-331-1)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A15-](#page-263-0)

ERR30-C. Set errno to zero before calling a library function known to set errno, and check errno only after the function returns a value indicating

ERR32-C. Do not rely on indeterminate

ERR33-C. Detect and handle standard

ERR34-C. Detect errors when converting a string to a number.

ERR50-CPP. Do not abruptly terminate

ERR52-CPP. Do not use setjmp() or

ERR53-CPP. Do not reference base classes or class data members in a constructor or destructor function-try-

ERR54-CPP. Catch handlers should order their parameter types from most

ERR55-CPP. Honor exception

ERR56-CPP. Guarantee exception

ERR57-CPP. Do not leak resources

ERR58-CPP. Handle all exceptions thrown before main() begins executing.

CPP. Do not throw an exception across

ERR60-CPP. Exception objects must

ERR61-CPP. Catch exceptions by

CPP. Detect errors when converting a

be nothrow copy constructible.

when handling exceptions.

execution boundaries.

lvalue reference.

string to a number.

ERR51-CPP. Handle all exceptions. 2 - Small differences [A15-3-3,](#page-292-0)

failure.

values of errno.

library errors.

the program.

longjmp().

block handler.

specifications.

safety.

ERR59-

ERR62-

457 of 510

derived to least derived.

critical and safety-related systems AUTOSAR AP Release 18-10

is prohibited, see:

is prohibited, see:

blocks is anyway not recommended. See: [A15-3-5.](#page-298-0)

dynamic exception specification is prohibited, see:

[4-1.](#page-300-0) The noexcept specifier should be used instead.

[A15-](#page-300-0)

[M19-3-1.](#page-359-1)

[M19-3-1.](#page-359-1)

[A15-3-5](#page-298-0)

[A12-4-2](#page-213-0)

[5-5,](#page-348-0) [A15-5-](#page-312-0) [2,](#page-312-0) [A15-5-3,](#page-314-0) [A15-4-1](#page-300-0)

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::terminate and std::unexpected handler forbidden, std::new\_handler comments added.

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

future.

future.

future.

2 - Small differences [M12-1-1](#page-206-0)

2 - Small differences [A12-8-6,](#page-227-0)

2 - Small differences [A12-4-1,](#page-212-0)

2 - Small differences [A8-5-1](#page-172-0)

2 - Small differences [A12-8-5](#page-225-0)

2 - Small differences [A5-5-1](#page-107-0)

3 - Significant differences [A18-](#page-348-0)

2 - Small differences [A12-0-2](#page-203-0)

2 - Small differences [A12-8-1](#page-219-0)

— AUTOSAR CONFIDENTIAL —

OOP50-CPP. Do not invoke virtual functions from constructors or

OOP51-CPP. Do not slice derived

OOP52-CPP. Do not delete a polymorphic object without a

Write constructor member initializers in

OOP54-CPP. Gracefully handle self-

OOP55-CPP. Do not use pointer-to-member operators to access

OOP56-CPP. Honor replacement

OOP57-CPP. Prefer special member functions and overloaded operators to

OOP58-CPP. Copy operations must

CON50-CPP. Do not destroy a mutex

CON51-CPP. Ensure actively held locks are released on exceptional

CON52-CPP. Prevent data races when accessing bit-fields from multiple

C Standard Library functions.

not mutate the source object.

while it is locked.

conditions.

threads.

458 of 510

destructors.

virtual destructor.

the canonical order.

nonexistent members.

handler requirements.

copy assignment.

OOP53-CPP.

objects.

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

4 - Rejected Use of signal

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

CON53-CPP. Avoid deadlock by

CON54-CPP. Wrap functions that can

CON55-CPP. Preserve thread safety and liveness when using condition

CON56-CPP. Do not speculatively lock a non-recursive mutex that is already

CON33-C. Avoid race conditions when

CON37-C. Do not call signal() in a

CON40-C. Do not refer to an atomic

variable twice in an expression.

owned by the calling thread.

using library functions.

multithreaded program

459 of 510

locking in a predefined order.

spuriously wake up in a loop.

variables.

critical and safety-related systems AUTOSAR AP Release 18-10

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> handling facilities of <csignal> is prohibited, see:

> and Parallelism" chapter is not yet covered, this will be addressed in

future.

future.

future.

future.

future.

[M18-7-1.](#page-355-0)

future.

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

4 - Rejected Use of time

4 - Rejected Error indicator

4 - Rejected Use of

4 - Rejected Use of signal

[0-6,](#page-77-0) [M5-0-7](#page-77-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A26-5-1](#page-375-0)

2 - Small differences [A26-5-2](#page-375-1)

2 - Small differences [A8-4-2](#page-153-0)

2 - Small differences [A7-6-1](#page-150-0)

2 - Small differences [A6-5-2](#page-120-0)

2 - Small differences [A0-4-4](#page-30-1)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [M5-0-5,](#page-77-0) [M5-](#page-77-0)

CON41-C. Wrap functions that can fail

CON43-C. Do not allow data races in

MSC33-C. Do not pass invalid data to

MSC38-C. Do not treat a predefined identifier as an object if it might only be

MSC39-C. Do not call va\_arg() on a va\_list that has an indeterminate value.

MSC50-CPP. Do not use std::rand() for generating pseudorandom numbers.

MSC51-CPP. Ensure your random number generator is properly seeded.

MSC52-CPP. Value-returning functions must return a value from all exit paths.

MSC53-CPP. Do not return from a

MSC54-CPP. A signal handler must be

FLP30-C. Do not use floating-point

FLP32-C. Prevent or detect domain and range errors in math functions.

FLP34-C. Ensure that floating-point conversions are within range of the

function declared [[noreturn]].

variables as loop counters.

a plain old function.

new type.

460 of 510

MSC40-C. Do not violate constraints. 2 - Small differences [A1-1-1](#page-32-1)

spuriously in a loop.

multithreaded code.

the asctime() function.

implemented as a macro.

critical and safety-related systems AUTOSAR AP Release 18-10

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> handling functions of <ctime> is prohibited, see:

> errno, setjmp() and variadic arguments shall not be used, see: [M19-3-1,](#page-359-1) [M17-0-5,](#page-326-1) [A8-4-1.](#page-152-1)

> variadic arguments is prohibited, see:

> handling facilities of <csignal> is prohibited, see:

[M18-7-1.](#page-355-0)

[A8-4-1.](#page-152-1)

future.

future.

[M18-0-4.](#page-332-0)

[0-6,](#page-77-0) [M5-0-7](#page-77-0)

[0-3,](#page-332-0) [M18-0-](#page-332-0) [4,](#page-332-0) [A18-0-3,](#page-332-0) [A17-1-1](#page-327-0)

[A15-5-3](#page-314-0)

[M19-3-1](#page-359-1)

4 - Rejected Use of signal

4 - Rejected Use of signal

4 - Rejected Use of signal

4 - Rejected Forbidden by [A2-3-](#page-36-1)

3 - Significant differences Defining function-

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Listed functions are prohibited by separate rules.

general, a project shall not rely on environmentspecific

implementations.

handling facilities of <csignal> is prohibited, see:

handling facilities of <csignal> is prohibited, see:

handling facilities of <csignal> is prohibited, see:

like macros is prohibited, see:

[M18-7-1.](#page-355-0)

[M18-7-1.](#page-355-0)

[M18-7-1.](#page-355-0)

[A16-0-1.](#page-317-1)

[1.](#page-36-1)

[3](#page-332-0)

3 - Significant differences [M5-0-5,](#page-77-0) [M5-](#page-77-0)

4 - Rejected In

2 - Small differences [M3-9-3](#page-67-2)

2 - Small differences [M18-](#page-332-0)

3 - Significant differences [A15-5-2,](#page-312-0)

3 - Significant differences [A18-0-3,](#page-332-0)

ENV33-C. Do not call system(). 2 - Small differences Covered by [M18-0-](#page-332-0)

— AUTOSAR CONFIDENTIAL —

FLP36-C. Preserve precision when converting integral values to floating-

FLP37-C. Do not use object representations to compare

ENV30-C. Do not modify the object referenced by the return value of

ENV31-C. Do not rely on an environment pointer following an

ENV32-C. All exit handlers must return

ENV34-C. Do not store pointers returned by certain

SIG31-C. Do not access shared

SIG34-C. Do not call signal() from within interruptible signal handlers.

SIG35-C. Do not return from a computational exception

PRE30-C. Do not create a universal character name

C. Avoid side effects in arguments to

objects in signal handlers.

operation that may invalidate it.

point type.

normally.

functions.

signal handler.

PRE31-

461 of 510

unsafe macros.

through concatenation.

floating-point values.

certain functions.

**rule:**

3 - Significant differences The rule is covered

[3-2](#page-28-1)

[1-2,](#page-21-0) [M0-3-2,](#page-28-1) [A5-2-5,](#page-100-0) [A15-](#page-267-0) [0-4,](#page-267-0) [A15-0-5](#page-269-0)

[5-1,](#page-342-0) [A18-5-](#page-344-0) [2,](#page-344-0) [A15-1-4](#page-281-0)

[1-1,](#page-19-2) [M0-1-8,](#page-22-0) [M0-1-9](#page-22-0)

4 - Rejected The rule is vague.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Table B.4: SEI CERT C++**

The following table demonstrates the traceability to C++ Core Guidelines [\[11\]](#page-382-6). This is

[P.1: Express ideas directly in code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-direct) 4 - Rejected The rule is vague.

[P.3: Express intent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-what) 4 - Rejected The rule is vague.

3 - Significant differences [M0-3-1](#page-28-1)

2 - Small differences [A7-1-1](#page-126-1)

[I.1: Make interfaces explicit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-explicit) 4 - Rejected The rule is vague.

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A0-1-2,](#page-21-0) [M0-](#page-28-1)

not considered as a reproduction, but a mean to compare the two standards.

**C++ Core Guidelines Rule: Relation type: Related**

[P.2: Write in ISO Standard C++.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-Cplusplus) 2 - Small differences [A0-4-3](#page-30-1)

[P.7: Catch run-time errors early.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-early) 3 - Significant differences [A0-](#page-21-0)

[P.8: Don't leak any resources.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-leak) 3 - Significant differences [A18-](#page-342-0)

[P.9: Don't waste time or space.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-waste) 3 - Significant differences [M0-1-1,](#page-19-2) [A0-](#page-19-2)

Note that the [copyright of C++ Core Guidelines](https://github.com/isocpp/CppCoreGuidelines/blob/master/LICENSE) allows a derivative work anyway.

PRE32-C. Do not use preprocessor directives in invocations of function-like

[P.4: Ideally, a program should be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-typesafe)

[P.5: Prefer compile-time checking to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-compile-time)

[P.6: What cannot be checked at](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time) [compile time should be checkable at](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time)

[P.10: Prefer immutable data to mutable](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-mutable)

[P.11: Encapsulate messy constructs,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library) [rather than spreading through the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library)

[statically type safe.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-typesafe)

[run-time checking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-compile-time)

[run time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time)

[data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-mutable)

[code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library)

462 of 510

<span id="page-461-0"></span>**B.5 Traceability to C++ Core Guidelines**

macros.

critical and safety-related systems AUTOSAR AP Release 18-10

> Defining functionlike macros is prohibited, see:

[A16-0-1.](#page-317-1)

**Comment:**

by: [A5-2-1,](#page-94-0) [A5-2-](#page-95-0) [2,](#page-95-0) [A5-2-4,](#page-98-0) [M5-2-](#page-103-1) [12,](#page-103-1) [A8-5-2,](#page-173-0) [A9-5-1](#page-181-0)

4 - Rejected Expects() is not

4 - Rejected Ensures() is not

4 - Rejected The not\_null is not

4 - Rejected AUTOSAR C++

4 - Rejected Design rule,

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[I.2 Avoid global variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global) 3 - Significant differences [A3-3-2](#page-61-0) [A3-3-2](#page-61-0) covers only

[I.3: Avoid singletons.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-singleton) 3 - Significant differences [A3-3-2](#page-61-0) [A3-3-2](#page-61-0) covers only

[I.5: State preconditions \(if any\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-pre) 4 - Rejected The rule is vague.

[I.7: State postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-post) 4 - Rejected The rule is vague.

3 - Significant differences [A14-1-1](#page-245-2)

2 - Small differences [A15-0-1](#page-259-0)

2 - Small differences [A8-4-12](#page-165-0)

2 - Small differences [M5-2-12](#page-103-1)

2 - Small differences [A10-4-1](#page-195-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A3-3-2](#page-61-0) Intent

2 - Small differences [A8-4-14](#page-0-0) -

[I.4: Make interfaces precisely and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-typed)

[I.6: Prefer Expects\(\) for expressing](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-expects)

[I.8: Prefer Ensures\(\) for expressing](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-ensures)

[If an interface is a template, document](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

[I.10: Use exceptions to signal a failure](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-except)

[I.11: Never transfer ownership by a raw](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-raw)

[I.12: Declare a pointer that must not be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nullptr)

[I.13: Do not pass an array as a single](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-array)

[I.22: Avoid complex initialization of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global-init)

[I.23: Keep the number of function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nargs)

[I.24: Avoid adjacent unrelated](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-unrelated)

[I.25: Prefer abstract classes as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abstract)

[parameters of the same type.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-unrelated)

[interfaces to class hierarchies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abstract)

[its parameters using concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

[to perform a required task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-except)

[strongly typed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-typed)

[preconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-expects)

[postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-ensures)

[pointer \(T\\*\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-raw)

[pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-array)

[null as not\\_null.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nullptr)

[global objects.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global-init)

[arguments low.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nargs)

463 of 510

[I.9:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

critical and safety-related systems AUTOSAR AP Release 18-10

> the initialization of global objects.

> the initialization of static objects.

> part of Language

part of Language

part of Language

of the rule achieved by restriction to constant-initialized

Coding Guidelines does not define code metrics, see:

requiring case-bycase reasoning to

Standard.

objects.

[A1-4-1.](#page-35-1)

apply.

Standard.

Standard.

4 - Rejected AUTOSAR C++

2 - Small differences [A8-4-11](#page-163-0) Added as a

[1-5](#page-26-0)

3 - Significant differences [A8-4-4](#page-156-0) Prefer to return as

3 - Significant differences [M5-2-12](#page-103-1) The owner<T\*> is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M1-0-2](#page-33-0) -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

2 - Small differences [A7-1-2](#page-127-0)

2 - Small differences [A15-4-4](#page-304-0)

2 - Small differences [A0-1-4,](#page-24-0) [A0-](#page-26-0)

2 - Small differences [A8-4-3](#page-154-0)

2 - Small differences [A8-4-7](#page-159-0)

2 - Small differences [A8-4-9](#page-162-0)

2 - Small differences [A8-4-5](#page-157-0)

2 - Small differences [A8-4-6](#page-158-0)

2 - Small differences [A8-4-8](#page-160-0)

— AUTOSAR CONFIDENTIAL —

[F.8: Prefer pure functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-pure) 4 - Rejected - There is no need

[F.3: Keep functions short and simple.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-single) 4 - Rejected AUTOSAR C++

[I.26: If you want a cross-compiler ABI,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abi)

[F.1: "Package" meaningful operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-package)

[F.2: A function should perform a single](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-logical)

[F.4: If a function may have to be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr) [evaluated at compile time, declare it](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr)

[F.5: If a function is very small and time-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inline)

[F.6: If your function may not throw,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-noexcept)

[F.7: For general use, take T\\* or T&](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-smart) [arguments rather than smart pointers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-smart)

[F.9: Unused parameters should be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unused)

[F.15: Prefer simple and conventional](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-conventional)

[F.16: For "in" parameters, pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in) [cheaply-copied types by value and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in)

[F.17: For "in-out" parameters, pass by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inout)

[F.18: For "consume" parameters, pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume) [by X&& and std::move the parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume)

[F.19: For "forward" parameters, pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward) [by TP&& and only std::forward the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

[F.20: For "out" output values, prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out) [return values to output parameters.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out)

[F.21: To return multiple "out" values,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi) [prefer returning a tuple or struct.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi)

[F.22: Use T\\* or owner<T\\*> to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr)

[designate a single object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr)

[ways of passing information.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-conventional)

[others by reference to const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in)

[reference to non-const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inout)

[use a C-style subset.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abi)

[logical operation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-logical)

[constexpr.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr)

[unnamed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unused)

[parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

464 of 510

[critical, declare it inline.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inline)

[declare it noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-noexcept)

[as carefully named functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-package)

critical and safety-related systems AUTOSAR AP Release 18-10

> Coding Guidelines does not define code metrics, see:

> Coding Guidelines does not define code metrics, see:

[A1-4-1.](#page-35-1)

[A1-4-1.](#page-35-1)

reference.

a tuple.

Standard.

part of Language

not

for a new rule.

4 - Rejected The not\_null<T> is

[0-15,](#page-81-0) [M5-0-](#page-81-0) [16,](#page-81-0) [M5-0-17,](#page-81-0) [M5-0-18](#page-84-0)

2 - Small differences [M7-5-2](#page-146-0) Added as a note to

3 - Significant differences [A9-3-1](#page-178-1) Do not return non-

2 - Small differences [A13-2-1](#page-234-0) Added as

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Neither

4 - Rejected Neither

2 - Small differences [A20-8-2](#page-360-0)

2 - Small differences [A20-8-3](#page-361-0)

3 - Significant differences [A8-4-10](#page-163-1)

3 - Significant differences [M5-](#page-81-0)

[F.45: Don't return a T&&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref-ref) 2 - Small differences [M7-5-2](#page-146-0) Added as

[F.46: int is the return type for main\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-main) 2 - Small differences [A0-4-3](#page-30-1) Added as

— AUTOSAR CONFIDENTIAL —

[F.23: Use a not\\_null<T> to indicate that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-nullptr)

[F.24: Use a span<T> or a span\\_p<T>](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-range) [to designate a half-open sequence.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-range)

[Use a zstring or a not\\_null<zstring> to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-string)

[F.26: Use a unique\\_ptr<T> to transfer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unique_ptr) [ownership where a pointer is needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unique_ptr)

[F.27: Use a shared\\_ptr<T> to share](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-shared_ptr)

[F.60: Prefer T\\* over T& when no](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr-ref)

[F.42: Return a T\\* to indicate a position](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ptr)

[F.43: Never \(directly or indirectly\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-dangle) [return a pointer or a reference to a local](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-dangle)

[F.44: Return a T& when copy is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref) [undesirable and returning no object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref)

[F.47: Return T& from assignment](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-assignment-op)

[designate a C-style string.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-string)

[argument is a valid option.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr-ref)

["null" is not a valid value.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-nullptr)

[F.25:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-string)

[ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-shared_ptr)

[\(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ptr)

[object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-dangle)

[isn't needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref)

[operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-assignment-op)

465 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

not

Standard.

Standard.

Standard.

this rule.

rule.

rule.

rule.

const reference to private fields.

a reference to this

a reference to this

a reference to this

are

part of Language

the span<T> nor the span\_p<T> are part of Language

the zstring nor the not\_null<zstring>

part of Language

4 - Rejected Design

4 - Rejected Design

2 - Small differences [A5-1-4](#page-89-0)

[F.55: Don't use va\\_arg arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f55-dont-use-va_arg-arguments) 2 - Small differences [A8-4-1](#page-152-1) Added as

4 - Rejected This rule

3 - Significant differences [A5-1-2](#page-87-0) AUTOSAR C++

3 - Significant differences Class shall be used

4 - Rejected This rule is vague.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M9-3-3](#page-180-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Design

[F.50: Use a lambda when a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload) [won't do \(to capture local variables, or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload)

[F.51: Where there is a choice, prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-default-args) [default arguments over overloading.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-default-args)

[F.52: Prefer capturing by reference](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-reference-capture) [in lambdas that will be used locally,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-reference-capture)

[F.53: Avoid capturing by reference in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture) [lambdas that will be used nonlocally,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture) [including returned, stored on the heap,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture)

[F.54: If you capture this, capture all](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-this-capture) [variables explicitly \(no default capture\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-this-capture)

[C.1: Organize related data into](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-org)

[C.2: Use class if the class has](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-struct) [an invariant; use struct if the data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-struct) [members can vary independently.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-struct)

[C.3: Represent the distinction between](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-interface) [an interface and an implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-interface)

[C.4: Make a function a member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-member) [only if it needs direct access to the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-member)

[using a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-interface)

466 of 510

[representation of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-member)

[structures \(structs or classes\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-org)

[including passed to algorithms.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-reference-capture)

[or passed to another thread.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture)

[to write a local function\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload)

critical and safety-related systems AUTOSAR AP Release 18-10

> principle. Prefer using lambda over functions while variables capture is required or it is defined in a local

> principle. Prefer default arguments over overloading.

> is too specific and this is a matter of ownership, not only

> Coding Guidelines prohibits implicit variables capturing into a lambda

> a reference to this

principle. There is no need for a new

for all non-POD types (see: [A11-](#page-196-1) [0-1\)](#page-196-1), and a struct for types defined in

expression.

rule.

rule..

[A11-0-2.](#page-197-0)

scope.

lambda.

[A11-0-1](#page-196-1)

4 - Rejected This rule is vague.

2 - Small differences [A12-0-1](#page-200-1) Following "the rule

[A12-8-1](#page-219-0)

4 - Rejected Design principle.

4 - Rejected Implementation

4 - Rejected Memory managing

4 - Rejected Memory managing

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[3-1,](#page-178-1) [M11-0-1](#page-196-1)

Concrete types and class

are highly context

"Concrete types" has no technical

zero" is permitted if no special member functions need to

Destructor shall be defined only if a class needs an explicit action at object destruction.

principle. There is no need for a new

objects are recommended.

objects are recommended.

rule.

hierarchies

dependent.

meaning.

be defined.

of

5 - Not yet analyzed - -

2 - Small differences [A7-1-9](#page-134-1)

2 - Small differences [M11-0-1,](#page-196-1)

2 - Small differences [A12-0-1](#page-200-1)

2 - Small differences [A12-1-1,](#page-205-0)

— AUTOSAR CONFIDENTIAL —

[C.11: Make concrete types regular.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-regular) 4 - Rejected This rule is vague.

[C.9: Minimize exposure of members.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-private) 3 - Significant differences [M9-3-1,](#page-178-1) [A9-](#page-178-1)

[C.5: Place helper functions in the same](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-helper) [namespace as the class they support.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-helper)

[C.7: Don't define a class or enum and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-standalone) [declare a variable of its type in the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-standalone)

[C.8: Use class rather than struct if any](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-class)

[C.10 Prefer concrete types over class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-concrete)

[C.20: If you can avoid defining default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-zero)

[C.21: If you define or =delete any](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five) [default operation, define or =delete](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

[C.22: Make default operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-matched)

[C.30: Define a destructor if a class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor) [needs an explicit action at object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor)

[C.31: All resources acquired by a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-release) [class must be released by the class's](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-release)

[C.32: If a class has a raw pointer \(T\\*\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr) [or reference \(T&\), consider whether it](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr)

[C.33: If a class has an owning pointer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr2)

[member, define a destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr2)

[same statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-standalone)

[hierarchies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-concrete)

[operations, do.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-zero)

[them all.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

[consistent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-matched)

[destruction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor)

[destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-release)

467 of 510

[might be owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr)

[member is non-public.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-class)

4 - Rejected Memory managing

[A12-1-1,](#page-205-0) [A8-](#page-170-0)

[5-0](#page-170-0)

4 - Rejected This rule is vague.

[A12-7-1](#page-216-0)

3 - Significant differences [A12-1-3](#page-208-0) AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Non-generic

2 - Small differences [A12-4-1](#page-212-0)

2 - Small differences [A15-2-2,](#page-287-0)

2 - Small differences [A15-2-2](#page-287-0)

2 - Small differences [A12-1-3,](#page-208-0)

2 - Small differences [A12-1-4](#page-209-0)

2 - Small differences [A8-5-1](#page-172-0)

2 - Small differences [A12-6-1](#page-215-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [M12-1-1](#page-206-0) Added

4 - Rejected Design

[C.34: If a class has an owning](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ref) [reference member, define a destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ref)

[C.35: A base class destructor](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual) [should be either public and virtual, or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

[C.40: Define a constructor if a class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor)

[C.41: A constructor should create a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-complete)

[C.42: If a constructor cannot construct](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw) [a valid object, throw an exception.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

[C.43: Ensure that a class has a default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default0)

[C.44: Prefer default constructors to be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default00)

[Don't define a default constructor that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default) [only initializes data members; use in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)[class member initializers instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

[C.46: By default, declare single-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-explicit)

[C.47: Define and initialize member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order) [variables in the order of member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order)

[C.48: Prefer in-class initializers to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer) [member initializers in constructors for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer)

[C.49: Prefer initialization to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

[C.50: Use a factory function if](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory) [you need "virtual behavior" during](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory)

[assignment in constructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

[argument constructors explicit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-explicit)

[C.36: A destructor may not fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-fail) 2 - Small differences [A15-5-1](#page-308-0) [C.37: Make destructors noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-noexcept) 2 - Small differences [A15-5-1](#page-308-0)

[protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

[has an invariant.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor)

[fully initialized object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-complete)

[simple and non-throwing.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default00)

[constructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default0)

[C.45:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

[declaration.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order)

[initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory)

468 of 510

[constant initializers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer)

critical and safety-related systems AUTOSAR AP Release 18-10

> objects are recommended.

> principle. There is no need for a new

rule.

design

rule.

with

principle; There is no need for a new

Coding Guidelines states that NSDMI shall not be mixed

member initializer list of constructors, see: [A12-1-2.](#page-206-0)

as a reference to this rule, as it has a good example of virtual behaviour during initialization.

[A13-2-1](#page-234-0)

[A12-8-2](#page-220-0)

[A13-2-1](#page-234-0)

[A12-8-4](#page-224-0)

[A12-8-6](#page-227-0)

3 - Significant differences [A12-8-2](#page-220-0) The swap

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

function is explicitly recommended for copy and move

is implicitly covered by adhering to [A13-](#page-242-0)

[5-5.](#page-242-0)

assignment operators only.

2 - Small differences [A12-1-5](#page-210-0)

2 - Small differences [A12-1-6](#page-211-0)

2 - Small differences [A10-3-5,](#page-193-0)

2 - Small differences [A12-8-5](#page-225-0)

2 - Small differences [A10-3-5,](#page-193-0)

2 - Small differences [A12-8-1,](#page-219-0)

2 - Small differences [A12-8-5](#page-225-0)

2 - Small differences [A15-5-1](#page-308-0)

2 - Small differences [A12-8-6](#page-227-0)

2 - Small differences [A12-7-1](#page-216-0)

2 - Small differences [A12-0-1,](#page-200-1)

2 - Small differences [M12-1-1](#page-206-0)

2 - Small differences [A13-5-5](#page-242-0) -

[C.87: Beware of == on base classes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq-base) 2 - Small differences [A13-5-5](#page-242-0) This rule

— AUTOSAR CONFIDENTIAL —

[C.51: Use delegating constructors](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delegating) [to represent common actions for all](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delegating)

[C.52: Use inheriting constructors to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting) [import constructors into a derived class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting) [that does not need further explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting)

[C.60: Make copy assignment non](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-assignment)[virtual, take the parameter by const&,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-assignment)

[C.62: Make copy assignment safe for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-self)

[C.63: Make move assignment non](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-assignment)[virtual, take the parameter by &&, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-assignment)

[C.64: A move operation should move](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-semantic) [and leave its source in a valid state.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-semantic)

[C.65: Make move assignment safe for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-self)

[C.66: Make move operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-noexcept)

[C.67: A base class should suppress](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-virtual) [copying, and provide a virtual clone](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-virtual)

[C.80: Use =default if you have to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault) [be explicit about using the default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

[C.81: Use =delete when you want](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delete) [to disable default behavior \(without](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delete)

[C.82: Don't call virtual functions in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor-virtual)

[C.83: For value-like types, consider](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap) [providing a noexcept swap function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap)

[C.86: Make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq) == [symmetric with respect to operand](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

[instead if copying" is desired.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-virtual)

[wanting an alternative\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delete)

[types and noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

469 of 510

[constructors and destructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor-virtual)

[C.61: A copy operation should copy.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-semantic) 2 - Small differences [A12-8-1,](#page-219-0)

[C.84: A swap function may not fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap-fail) 2 - Small differences [A15-5-1](#page-308-0) [C.85: Make swap noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap-noexcept) 2 - Small differences [A15-5-1](#page-308-0)

[C.89: Make a hash noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-hash) 2 - Small differences [A18-1-6](#page-338-0)

[constructors of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delegating)

[and return by non-const&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-assignment)

[initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting)

[self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-self)

[self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-self)

[noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-noexcept)

[semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

[return by non-const&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-assignment)

4 - Rejected Non-generic

4 - Rejected Non-generic

4 - Rejected Non-generic

4 - Rejected Non-generic

[A11-0-2](#page-197-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A10-4-1](#page-195-0)

2 - Small differences [A12-4-1](#page-212-0)

2 - Small differences [A10-3-1](#page-189-0)

2 - Small differences [A12-8-6](#page-227-0)

2 - Small differences [M11-0-1,](#page-196-1)

[C.131: Avoid trivial getters and setters.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-get) 4 - Rejected All members

[C.133: Avoid protected data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-protected) 3 - Significant differences [M11-0-1](#page-196-1) All members

— AUTOSAR CONFIDENTIAL —

2 - Small differences AUTOSAR C++

[C.120: Use class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain) [hierarchies to represent concepts with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain) [inherent hierarchical structure \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain)

[C.121: If a base class is used as an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract) [interface, make it a pure abstract class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract)

[C.122: Use abstract classes as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation) [interfaces when complete separation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation) [of interface and implementation is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation)

[C.126: An abstract class typically](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract-ctor)

[C.127: A class with a virtual function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor) [should have a virtual or protected](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor)

[C.128: Virtual functions should specify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override) [exactly one of virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

[C.129: When](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind) [designing a class hierarchy, distinguish](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind) [between implementation inheritance](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind)

[C.130: Redefine or prohibit copying](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy) [for a base class; prefer a virtual clone](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy)

[C.132: Don't make a function virtual](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-virtual)

[C.134: Ensure all non-const data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-public) [members have the same access level.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-public)

[doesn't need a constructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract-ctor)

[and interface inheritance.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind)

[function instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy)

[without reason.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-virtual)

470 of 510

[needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation)

[destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor)

critical and safety-related systems AUTOSAR AP Release 18-10

design

rule.

Coding

definition,

[Class](#page-505-3).

design

rule.

design

rule.

design

rule.

principle; There is no need for a new

Guidelines defines an interface class

see: [Interface-](#page-505-3)

principle; There is no need for a new

principle; There is no need for a new

in non-POD types shall be private.

principle; There is no need for a new

in non-POD types shall be private.

4 - Rejected It is allowed to use

[A15-3-5](#page-298-0)

4 - Rejected The dynamic\_cast

4 - Rejected The dynamic\_cast

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A10-1-1](#page-186-0)

4 - Rejected Multiple

4 - Rejected Design

[C.139: Use final sparingly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-final) 3 - Significant differences [A12-4-2](#page-213-0) Class shall

2 - Small differences [M8-3-1](#page-152-0)

3 - Significant differences [A12-8-6,](#page-227-0)

2 - Small differences [A5-2-1](#page-94-0)

2 - Small differences [A18-5-2](#page-344-0)

2 - Small differences [A20-8-5](#page-364-0)

2 - Small differences [A20-8-6](#page-365-0)

— AUTOSAR CONFIDENTIAL —

[C.135: Use multiple inheritance to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-interface) [represent multiple distinct interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-interface)

[C.136: Use multiple inheritance to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation) [represent the union of implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation)

[C.137: Use virtual bases to avoid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-vbase)

[C.138: Create an overload set for a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-using) [derived class and its bases with using.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-using)

[C.140: Do not provide different default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider) [arguments for a virtual function and an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider)

[C.145: Access polymorphic objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-poly) [through pointers and references.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-poly)

[C.146: Use dynamic\\_cast where class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast) [hierarchy navigation is unavoidable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

[C.147: Use dynamic\\_cast to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast) [reference type when failure to find the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast) [required class is considered an error.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast)

[C.148: Use dynamic\\_cast to a pointer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast) [type when failure to find the required](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast) [class is considered a valid alternative.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast)

[C.149: Use unique\\_ptr or shared\\_ptr](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart) [to avoid forgetting to delete objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart)

[C.150: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique) [make\\_unique\(\) to construct objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique)

[C.151: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared) [make\\_shared\(\) to construct objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared)

[created using new.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart)

[owned by unique\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique)

[owned by shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared)

471 of 510

[overly general base classes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-vbase)

[attributes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation)

[overrider.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider)

critical and safety-related systems AUTOSAR AP Release 18-10

> implementation inheritance is

> by AUTOSAR C++ Coding Guidelines, it allows only multiple interface

> virtual inheritance only in a diamond hierarchy, see: [M10-1-1,](#page-187-0) [M10-1-2.](#page-187-0)

> principle. There is no need for a new

> be declared final if it has a non-virtual

> Functionalities that could lead to slicing are prohibited.

> should not be used, see: [A5-2-1.](#page-94-0)

> should not be used, see: [A5-2-1.](#page-94-0)

destructor.

rule.

prohibited

inheritance.

[2-3,](#page-94-0) [A5-2-1](#page-94-0)

2 - Small differences [M5-2-12](#page-103-1)

3 - Significant differences [M5-2-2,](#page-94-0) [M5-](#page-94-0)

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

4 - Rejected Implementation

3 - Significant differences [M5-3-3](#page-103-0) The unary

[C.152: Never assign a pointer to an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array) [array of derived class objects to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array)

[C.153: Prefer virtual function to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c153-prefer-virtual-function-to-casting)

[C.160: Define operators primarily to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conventional)

[C.161: Use nonmember functions for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-symmetric)

[C.162: Overload operations that are](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent)

[C.163: Overload only for operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent-2)

[C.165: Use using for customization](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-custom)

[C.166: Overload unary & only as part](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of) [of a system of smart pointers and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of)

[Use an operator for an operation with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

[C.168: Define overloaded operators in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-namespace) [the namespace of their operands.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-namespace)

[C.170: If you feel like overloading a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-lambda)

[lambda, use a generic lambda.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-lambda)

[its conventional meaning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

[C.164: Avoid conversion operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conversion) 2 - Small differences [A13-5-3](#page-240-0)

[that are roughly equivalent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent-2)

[pointer to its base.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array)

[mimic conventional usage.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conventional)

[symmetric operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-symmetric)

[roughly equivalent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent)

[points.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-custom)

[references.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of)

[C.167:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

472 of 510

[casting.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c153-prefer-virtual-function-to-casting)

critical and safety-related systems AUTOSAR AP Release 18-10

> principle. There is no need for a new

> principle. There is no need for a new

> principle. There is no need for a new

> principle. There is no need for a new

> principle. There is no need for a new

> & operator shall not be overloaded.

> principle; There is no need for a new

> principle. There is no need for a new

> principle; There is no need for a new rule. Creating generic lambda expressions is allowed, see: [A7-1-](#page-130-0)

rule.

rule.

rule.

rule.

rule.

rule.

rule.

[5.](#page-130-0)

2 - Small differences [A9-5-1](#page-181-0) Tagged

4 - Rejected Design

2 - Small differences [A7-2-5](#page-140-0)

2 - Small differences [A7-2-3](#page-138-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Unions shall not be

3 - Significant differences [A16-0-1](#page-317-1) Usage of macros is

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-2-3](#page-138-0) Enum classes shall

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[C.180: Use unions to save memory.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-union) 4 - Rejected Unions shall not be

[C.181: Avoid "naked" unions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-naked) 2 - Small differences [A9-5-1](#page-181-0)

[C.182: Use anonymous unions to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-anonymous)

[C.183: Don't use a union for type](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-pun)

[Enum.1: Prefer enumerations over](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-macro)

[Use enumerations to represent sets of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-set)

[Enum.3: Prefer class enums over](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-class)

[Enum.4: Define operations on](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-oper) [enumerations for safe and simple use.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-oper)

[Enum.5: Don't use ALL\\_CAPS for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-caps)

[Enum.6: Avoid unnamed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-unnamed)

[Enum.7: Specify the underlying type of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-underlying) [an enumeration only when necessary.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-underlying)

[implement tagged unions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-anonymous)

[related named constants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-set)

[punning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-pun)

[macros.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-macro)

[Enum.2:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-set)

["plain" enums.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-class)

[enumerators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-caps)

[enumerations.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-unnamed)

473 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

used, see: [A9-5-1.](#page-181-0)

unions allowed as an exception, but only as POD.

used, see: [A9-5-1.](#page-181-0)

principle. There is no need for a new

Coding Guidelines does not introduce rules related to coding style or

be used instead of enums; it is not allowed to declare unnamed enum

Coding Guidelines

a programmer to specify the

base type explicitly, as only fixed-width numeric types shall be used. See: [A3-](#page-66-0)

rule.

naming convention.

class.

forces

[9-1.](#page-66-0)

underlying

prohibited.

3 - Significant differences [A7-2-4](#page-140-1) It is defined how

4 - Rejected AUTOSAR C++

4 - Rejected Ownership is

4 - Rejected Ownership is

2 - Small differences [M5-2-12](#page-103-1)

2 - Small differences [A18-5-8](#page-352-0)

2 - Small differences [A18-5-2](#page-344-0)

2 - Small differences [A18-5-2](#page-344-0)

2 - Small differences [A5-0-1](#page-73-1)

3 - Significant differences [A18-5-3](#page-347-0)

2 - Small differences [A20-8-2,](#page-360-0)

2 - Small differences [A20-8-4](#page-362-0)

2 - Small differences [A20-8-6](#page-365-0)

— AUTOSAR CONFIDENTIAL —

[A20-8-3](#page-361-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[R.6: Avoid non-const global variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-global) 3 - Significant differences [A3-3-2](#page-61-0) [A3-3-2](#page-61-0) covers only

[R.10: Avoid malloc\(\) and free\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-mallocfree) 2 - Small differences [A18-5-1](#page-342-0)

[R.14: ??? array vs. pointer parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ap) 2 - Small differences [M5-2-12](#page-103-1)

[Enum.8: Specify enumerator values](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-value)

[R.1: Manage resources automatically](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-raii) [using resource handles and RAII](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-raii) [\(Resource Acquisition Is Initialization\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-raii)

[R.2: In interfaces, use raw pointers to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-use-ptr) [denote individual objects \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-use-ptr)

[R.3: A raw pointer \(a T\\*\) is non-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ptr)

[R.4: A raw reference \(a T&\) is non-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ref)

[R.5: Don't heap-allocate](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-scoped)

[R.11: Avoid calling new and delete](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-newdelete)

[R.12: Immediately give the result of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-immediate-alloc) [an explicit resource allocation to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-immediate-alloc)

[R.13: Perform at most one](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-single-alloc) [explicit resource allocation in a single](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-single-alloc)

[R.15: Always overload matched](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-pair)

[R.20: Use unique\\_ptr or shared\\_ptr to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-owner)

[R.21: Prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-unique) [unique\\_ptr over shared\\_ptr unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-unique)

[R.22: Use make\\_shared\(\) to make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_shared)

[owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ptr)

[owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ref)

[unnecessarily.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-scoped)

[explicitly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-newdelete)

[manager object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-immediate-alloc)

[expression statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-single-alloc)

[represent ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-owner)

[shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_shared)

474 of 510

[need to share ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-unique)

[allocation/deallocation pairs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-pair)

[only when necessary.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-value)

critical and safety-related systems AUTOSAR AP Release 18-10

> enumerators values should be

> Coding Guidelines does not define rules for coding patterns. Note that usage of RAII is recommended, see: [A15-1-4,](#page-281-0) [A18-](#page-344-0)

> covered by memory managing objects, see: [A18-](#page-344-0)

> covered by memory managing objects, see: [A18-](#page-344-0)

> the initialization of global objects.

specified.

[5-2.](#page-344-0)

[5-2.](#page-344-0)

[5-2.](#page-344-0)

4 - Rejected There is no need

[A18-5-2](#page-344-0)

2 - Small differences [M3-4-1](#page-63-0) As an exeception

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Design

4 - Rejected Design

2 - Small differences [A20-8-5](#page-364-0)

2 - Small differences [A20-8-7](#page-366-0)

2 - Small differences [A8-4-11](#page-163-0)

2 - Small differences [A8-4-12](#page-165-0)

2 - Small differences [A8-4-12](#page-165-0)

2 - Small differences [A8-4-13](#page-167-0)

2 - Small differences [A8-4-13](#page-167-0)

2 - Small differences [A8-4-13](#page-167-0)

2 - Small differences [A8-4-11,](#page-163-0)

[R.23: Use make\\_unique\(\) to make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_unique)

[R.24: Use std::weak\\_ptr to break](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-weak_ptr)

[R.30: Take](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam) [smart pointers as parameters only to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam) [explicitly express lifetime semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam)

[R.31: If you have non-std smart](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smart) [pointers, follow the basic pattern from](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smart)

[R.32: Take a unique\\_ptr<widget>](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-uniqueptrparam) [parameter to express that a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-uniqueptrparam) [assumes ownership of a widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-uniqueptrparam)

[R.33: Take a unique\\_ptr<widget>&](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-reseat) [parameter to express that a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-reseat)

[R.34: Take a shared\\_ptr<widget>](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-owner) [parameter to express that a function is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-owner)

[R.35: Take a shared\\_ptr<widget>&](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam) [parameter to express that a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam) [might reseat the shared pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam)

[R.36: Take a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const) [const shared\\_ptr<widget>& parameter](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const) [to express that it might retain a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const) [reference count to the object ???.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const)

[R.37: Do not pass a pointer or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrget) [reference obtained from an aliased](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrget)

[ES.1: Prefer the standard library to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lib) [other libraries and to "handcrafted](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lib)

[ES.2: Prefer suitable abstractions to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-abstr) [direct use of language features.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-abstr)

[ES.6: Declare names in for-statement](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-cond) [initializers and conditions to limit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-cond)

[ES.5: Keep scopes small.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-scope) 2 - Small differences [M3-4-1](#page-63-0)

— AUTOSAR CONFIDENTIAL —

[unique\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_unique)

[std.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smart)

[cycles of shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-weak_ptr)

[reseats thewidget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-reseat)

[part owner.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-owner)

[smart pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrget)

[code".](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lib)

[scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-cond)

475 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> for a new rule. Smart pointers are a part of Language

> Added as a reference in these rules and a note in

> principle; There is no need for a new

> principle; There is no need for a new

> from the [A7-](#page-132-1) [1-7,](#page-132-1) it is allowed to declare variables in for-statement initializer.

[A8-4-11.](#page-163-0)

rule.

rule.

Standard.

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-1-5](#page-130-0) It is

[5-0](#page-170-0)

[5-2,](#page-344-0) [A15-1-](#page-281-0) [4,](#page-281-0) [A18-1-3](#page-335-1)

4 - Rejected This rule is vague.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[ES.7: Keep common and local names](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-length) [short, and keep uncommon and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-length)

[ES.10: Declare one name \(only\) per](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-one)

[ES.11: Use auto to avoid redundant](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-auto)

[ES.12: Do not reuse names in nested](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-reuse)

[ES.21: Don't introduce a variable \(or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-introduce) [constant\) before you need to use it.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-introduce)

[ES.22: Don't declare a variable until](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-init) [you have a value to initialize it with.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-init)

[ES.24: Use a unique\\_ptr<T> to hold](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unique)

[ES.25: Declare an object const or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const) [constexpr unless you want to modify its](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

[ES.26: Don't use a variable for two](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-recycle)

[repetition of type names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-auto)

[declaration.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-one)

[scopes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-reuse)

[pointers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unique)

[value later on.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

476 of 510

[unrelated purposes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-recycle)

[ES.8: Avoid similar-looking names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-similar) 2 - Small differences [M2-10-1](#page-43-0)

[ES.20: Always initialize an object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-always) 2 - Small differences [A8-5-0](#page-170-0)

[ES.23: Prefer the {} initializer syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-list) 2 - Small differences [A8-5-2](#page-173-0)

[ES.9: Avoid ALL\\_CAPS names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-not-CAPS) 4 - Rejected AUTOSAR C++

2 - Small differences [A7-1-7](#page-132-1)

2 - Small differences [A2-10-1](#page-43-0)

2 - Small differences [M3-4-1](#page-63-0)

3 - Significant differences [A18-](#page-344-0)

2 - Small differences [A7-1-1](#page-126-1)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M3-4-1,](#page-63-0) [A8-](#page-170-0)

[nonlocal names longer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-length)

critical and safety-related systems AUTOSAR AP Release 18-10

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> not recommended to use the auto specifier, but it is

> AUTOSAR C++ Coding Guidelines does not force a programmer to use std::unique\_ptr, it is just highly recommended within examples and rationales.

> "Unrelated" is highly context

dependent.

naming convention.

naming convention.

allowed.

3 - Significant differences [A18-1-1](#page-334-0) C-style arrays shall

2 - Small differences [A16-0-1](#page-317-1) Usage of macros is

2 - Small differences [A16-0-1](#page-317-1) Usage of macros is

4 - Rejected AUTOSAR C++

4 - Rejected Design principle;

3 - Significant differences [A6-5-1](#page-119-0) It is recommended

3 - Significant differences [A6-5-2](#page-120-0) It is required that a

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Design

2 - Small differences [M2-10-1](#page-43-0)

2 - Small differences [A8-4-1](#page-152-1)

2 - Small differences [A6-5-2](#page-120-0)

— AUTOSAR CONFIDENTIAL —

[ES.27: Use std::array or stack\\_array](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-stack)

[ES.28: Use lambdas](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lambda-init) [for complex initialization, especially of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lambda-init)

[ES.30: Don't use macros for program](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros)

[ES.31: Don't use macros for constants](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros2)

[ES.32: Use ALL\\_CAPS for all macro](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ALL_CAPS)

[ES.33: If you must use macros, give](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-MACROS)

[ES.34: Don't define a \(C-style\) variadic](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ellipses)

[ES.70: Prefer a switch-statement to an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-switch-if) [if-statement when there is a choice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-switch-if)

[ES.71: Prefer a range-for-statement to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range) [a for-statement when there is a choice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

[ES.72: Prefer a for-statement to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-while) [a while-statement when there is an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-while)

[ES.73: Prefer a while-statement to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-while-for) [for-statement when there is no obvious](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-while-for)

[obvious loop variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-while)

[loop variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-while-for)

477 of 510

[for arrays on the stack.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-stack)

[const variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lambda-init)

[text manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros)

[them unique names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-MACROS)

[or "functions".](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros2)

[names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ALL_CAPS)

[function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ellipses)

critical and safety-related systems AUTOSAR AP Release 18-10

> not be used, and it is recommended to use std::array

> principle. There is no need for a new

instead.

rule.

prohibited.

prohibited.

naming convention.

Coding Guidelines does not introduce rules related to coding style or

The switch

shall have at least two case-clauses, distinct from the default label. See:

to use range-based for statement to replace equivalent for-statements.

for-loop contains a loop-counter.

statement

[A6-4-1.](#page-117-0)

3 - Significant differences [M3-4-1](#page-63-0) It is required that

4 - Rejected There is no need

[4-1,](#page-117-0) [M6-4-1](#page-117-0)

[0-2](#page-77-0)

[0-6](#page-77-0)

[2-2,](#page-95-0) [A5-2-3,](#page-97-0) [A5-2-4](#page-98-0)

3 - Significant differences [A6-5-1](#page-119-0) [A6-5-1](#page-119-0) only covers

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[15,](#page-81-0) [M5-0-16,](#page-81-0) [A5-2-5](#page-100-0)

2 - Small differences [M6-4-5](#page-117-0)

2 - Small differences [M6-5-3](#page-121-0)

2 - Small differences [A5-2-6,](#page-99-0) [M5-](#page-77-0)

3 - Significant differences [M5-0-](#page-81-0)

2 - Small differences [A5-0-1](#page-73-1)

2 - Small differences [A5-0-1](#page-73-1)

2 - Small differences [A5-1-1](#page-86-0)

2 - Small differences [A4-10-1](#page-72-0)

2 - Small differences [A5-2-2](#page-95-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A4-7-1,](#page-70-0) [M5-](#page-77-0)

[ES.40: Avoid complicated expressions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-complicated) 4 - Rejected This rule is vague.

2 - Small differences [A6-2-2](#page-115-0) -

[ES.74: Prefer to declare a loop](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-init) [variable in the initializer part of a for-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-init)

[ES.78: Always end a non-empty case](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-break)

[ES.79: Use default to handle common](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-default)

[ES.84: Don't \(try to\) declare a local](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-noname)

[ES.86: Avoid modifying loop control](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-loop-counter) [variables inside the body of raw for-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-loop-counter)

[ES.41: If in doubt about operator](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-parens)

[ES.42: Keep use of pointers simple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ptr)

[ES.43: Avoid expressions with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-order)

[ES.44: Don't depend on order of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-order-fct) [evaluation of function arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-order-fct)

[ES.45: Avoid "magic constants"; use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-magic)

[ES.46: Avoid lossy \(narrowing,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-narrowing) [truncating\) arithmetic conversions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-narrowing)

[ES.47: Use nullptr rather than 0 or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-nullptr)

[ES.49: If you must use a cast, use a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-named)

[ES.55: Avoid the need for range](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-range-checking)

[undefined order of evaluation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-order)

[precedence, parenthesize.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-parens)

[and straightforward.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ptr)

[symbolic constants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-magic)

[NULL.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-nullptr)

[named cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-named)

[checking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-range-checking)

478 of 510

[ES.75: Avoid do-statements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-do) 2 - Small differences [A6-5-3](#page-121-0) [ES.76: Avoid goto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-goto) 2 - Small differences [A6-6-1](#page-124-0)

[ES.85: Make empty statements visible.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-empty) 2 - Small differences [M6-3-1,](#page-116-0) [M6-](#page-117-0)

[ES.48: Avoid casts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts) 2 - Small differences [A5-2-1,](#page-94-0) [A5-](#page-95-0)

[ES.50: Don't cast away const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-const) 2 - Small differences [A5-2-3](#page-97-0)

[statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-init)

[with a break.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-break)

[cases \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-default)

[loops.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-loop-counter)

[variable with no name.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-noname)

critical and safety-related systems AUTOSAR AP Release 18-10

> each identifier is defined in a block that minimizes its

visibility.

for a new rule.

Order of evaluation is covered by [A5-0-](#page-73-1)

is not covered as it is not part of the language standard.

[1.](#page-73-1)

'span'

for-loops

[8-3,](#page-222-0) [A18-9-](#page-356-0) [2,](#page-356-0) [A18-9-3](#page-358-0)

[A15-3-5](#page-298-0)

[0-9](#page-78-0)

[19-1](#page-112-2)

4 - Rejected Implementation

4 - Rejected Implementation

4 - Rejected Implementation

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A12-](#page-222-0)

2 - Small differences [A18-5-2](#page-344-0)

2 - Small differences [A18-5-3](#page-347-0)

2 - Small differences [M5-0-16](#page-81-0)

2 - Small differences [A8-5-2](#page-173-0)

2 - Small differences [A5-3-2](#page-104-0)

2 - Small differences [M5-0-21](#page-85-0)

[Per.1: Don't optimize without reason.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-reason) 4 - Rejected Implementation

[Per.2: Don't optimize prematurely.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-Knuth) 4 - Rejected Implementation

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-0-4,](#page-77-0) [M5-](#page-78-0)

3 - Significant differences [A4-7-1,](#page-70-0) [M5-](#page-112-2)

[ES.56: Write std::move\(\) only when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move) [you need to explicitly move an object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move)

[ES.60: Avoid new and delete outside](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-new) [resource management functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-new)

[ES.61: Delete arrays using delete\[\]](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-del)

[ES.62: Don't compare pointers into](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-arr2)

[ES.64: Use the T{e} notation for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es65-dont-dereference-an-invalid-pointer)

[ES.65: Don't dereference an invalid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es65-dont-dereference-an-invalid-pointer)

[ES.100: Don't mix signed and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-mix)

[ES.101: Use unsigned types for bit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unsigned)

[ES.102: Use signed types for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-signed)

[Per.3: Don't optimize something that's](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-critical)

[Per.4: Don't assume that complicated](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple) [code is necessarily faster than simple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple)

[Per.5: Don't assume that low-level](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low) [code is necessarily faster than high-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low)

[not performance critical.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-critical)

[code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple)

[level code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low)

479 of 510

[ES.63: Don't slice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-slice) 3 - Significant differences [A12-8-6,](#page-227-0)

[ES.103: Don't overflow.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-overflow) 2 - Small differences [A4-7-1](#page-70-0) [ES.104: Don't underflow.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-underflow) 2 - Small differences [A4-7-1](#page-70-0) [ES.105: Don't divide by zero.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-zero) 2 - Small differences [A5-6-1](#page-109-0)

[and non-arrays using delete.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-del)

[to another scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move)

[different arrays.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-arr2)

[construction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es65-dont-dereference-an-invalid-pointer)

[manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unsigned)

[arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-signed)

[unsigned arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-mix)

[pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es65-dont-dereference-an-invalid-pointer)

critical and safety-related systems AUTOSAR AP Release 18-10

> Vulnerabilities of std::move() are

> The functionalities that could lead to slicing were

> principle; There is no need for a new

> principle; There is no need for a new

> principle; There is no need for a new

> principle; There is no need for a new

> principle; There is no need for a new

rule.

rule.

rule.

rule.

rule.

prohibited.

explained.

4 - Rejected Implementation

[1-1,](#page-126-1) [A7-1-2](#page-127-0)

4 - Rejected This rule is

4 - Rejected This rule is

4 - Rejected This rule is

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[Per.7: Design to enable optimization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-efficiency) 4 - Rejected Design

[Per.10: Rely on the static type system.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-type) 4 - Rejected Implementation

[Per.12: Eliminate redundant aliases](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per12-eliminate-redundant-aliases) 4 - Rejected This rule is

[Per.16: Use compact data structures](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per16-use-compact-data-structures) 4 - Rejected This rule is

[Per.18: Space is time](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per18-space-is-time) 4 - Rejected This rule is

[CP.2: Avoid data races.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-races) 5 - Not yet analyzed The "Concurrency

— AUTOSAR CONFIDENTIAL —

[Per.19: Access memory predictably.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-access) 4 - Rejected Implementation

2 - Small differences [A3-3-2,](#page-61-0) [A7-](#page-126-1)

[Per.6: Don't make claims about](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-measure) [performance without measurements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-measure)

[Per.11: Move computation from run](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per11-move-computation-from-run-time-to-compile-time)

[Per.13: Eliminate redundant](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per13-eliminate-redundant-indirections)

[Per.14: Minimize the number of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per14-minimize-the-number-of-allocations-and-deallocations)

[Per.15: Do not allocate on a critical](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per15-do-not-allocate-on-a-critical-branch)

[CP.1: Assume that your code will run](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-multi) [as part of a multi-threaded program.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-multi)

[allocations and deallocations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per14-minimize-the-number-of-allocations-and-deallocations)

[time to compile time](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per11-move-computation-from-run-time-to-compile-time)

[indirections](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per13-eliminate-redundant-indirections)

[branch](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#per15-do-not-allocate-on-a-critical-branch)

480 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> principle; There is no need for a new

> principle; There is no need for a new

> principle; There is no need for a new

rule.

rule.

rule.

incomplete.

incomplete.

incomplete.

incomplete.

incomplete.

incomplete.

rule.

future.

future.

principle. There is no need for a new

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

3 - Significant differences [A2-11-1](#page-48-0) Volatile keyword

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

[CP.3: Minimize explicit sharing of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data)

[CP.4: Think in terms of tasks, rather](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-task)

[CP.8: Don't try to use volatile for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile)

[CP.20: Use RAII, never plain](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii)

[CP.21: Use std::lock\(\) to acquire](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lock)

[CP.22: Never call unknown code while](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-unknown) [holding a lock \(e.g., a callback\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-unknown)

[CP.23: Think of a joining thread as a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join)

[CP.24: Think of a detached thread as a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detach)

[writable data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data)

[than threads.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-task)

[synchronization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile)

[lock\(\)/unlock\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii)

[multiple mutexes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lock)

[scoped container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join)

[global container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detach)

481 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

future.

future.

future.

future.

future.

future.

future.

forbidden.

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

[CP.25: Prefer gsl::raii\\_thread over](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii_thread) [std::thread unless you plan to detach\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii_thread)

[CP.26: Prefer gsl::detached\\_thread](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detached_thread) [over std::thread if you plan to detach\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detached_thread)

[CP.27: Use plain std::thread for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread) [threads that detach based on a run-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread)

[CP.28: Remember to join scoped](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join-undetached) [threads that are not detach\(\)ed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join-undetached)

[CP.30: Do not pass pointers to local](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RRconc-pass)

[CP.31: Pass small amounts of data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value) [between threads by value, rather than](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value)

[\[CP.32: To share ownership between](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-shared) [unrelated threads use shared\\_ptr.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-shared)

[variables to non-raii\\_threads.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RRconc-pass)

[by reference or pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value)

482 of 510

[time condition \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread)

critical and safety-related systems AUTOSAR AP Release 18-10

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

future.

future.

future.

future.

future.

future.

future.

55 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

2 - Small differences [A6-2-2](#page-115-0) This is a special

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[CP.40: Minimize context switching.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-switch) 5 - Not yet analyzed The "Concurrency

[CP.42: Don't wait without a condition.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-wait) 5 - Not yet analyzed The "Concurrency

— AUTOSAR CONFIDENTIAL —

[CP.41: Minimize thread creation and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-create)

[CP.43: Minimize time spent in a critical](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-time)

[CP.44: Remember to name your](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-name)

[P.50: Define a mutex together with the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-mutex)

[CP.60: Use a future to return a value](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-future)

[CP.61: Use a async\(\) to spawn a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-async)

[lock\\_guards and unique\\_locks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-name)

[destruction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-create)

[section.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-time)

[data it guards.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-mutex)

[from a concurrent task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-future)

[concurrent task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-async)

483 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> case of the more generic rule.

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

future.

future.

future.

future.

future.

future.

future.

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

3 - Significant differences [A2-11-1](#page-48-0) Volatile keyword

4 - Rejected Design

4 - Rejected Design

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A15-0-1](#page-259-0)

2 - Small differences [A15-0-1](#page-259-0)

— AUTOSAR CONFIDENTIAL —

[CP.102: Carefully study the literature.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-literature) 5 - Not yet analyzed The "Concurrency

[CP.100: Don't](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree) [use lock-free programming unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree)

[CP.101: Distrust your](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-distrust) [hardware/compiler combination.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-distrust)

[CP.110: Do not write your own double](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double)[checked locking for initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double)

[CP.111: Use a conventional pattern](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern) [if you really need double-checked](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern)

[CP.200: Use volatile only to talk to non-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile2)

[E.1: Develop an error-handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design)

[E.2: Throw an exception to signal that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw) [a function can't perform its assigned](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw)

[E.3: Use exceptions for error handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

[E.4: Design your error-handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design-invariants)

[strategy early in a design.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design)

[strategy around invariants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design-invariants)

[locking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern)

[C++ memory.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile2)

[task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw)

[only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

484 of 510

[absolutely have to.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree)

critical and safety-related systems AUTOSAR AP Release 18-10

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> and Parallelism" chapter is not yet covered, this will be addressed in

> principle; There is no need for a new

> principle; There is no need for a new

future.

future.

future.

future.

future.

rule.

rule.

forbidden.

3 - Significant differences [A15-1-4](#page-281-0) It is required to

3 - Significant differences [A15-1-1](#page-275-0) It is

2 - Small differences [A15-3-2](#page-290-0) AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A15-2-2](#page-287-0)

2 - Small differences [A15-4-4](#page-304-0)

2 - Small differences [A15-3-5](#page-298-0)

2 - Small differences [A15-5-1](#page-308-0)

— AUTOSAR CONFIDENTIAL —

[E.6: Use RAII to prevent leaks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-raii) 4 - Rejected Design

[E.7: State your preconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-precondition) 4 - Rejected Design

[E.8: State your postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-postcondition) 4 - Rejected Design

[E.5: Let a constructor establish an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-invariant)

[E.12: Use noexcept when exiting](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept) [a function because of a throw is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

[E.13: Never throw while being the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

[E.14: Use purpose-designed user](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)[defined types as exceptions \(not built-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

[Catch exceptions from a hierarchy by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

[E.16: Destructors, deallocation, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

[E.17: Don't try to catch every](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-not-always)

[impossible or unacceptable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

[direct owner of an object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

[in types\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

[E.15:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

[reference.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

485 of 510

[swap must never fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

[exception in every function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-not-always)

[invariant, and throw if it cannot.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-invariant)

critical and safety-related systems AUTOSAR AP Release 18-10

> principle; There is no need for a new

> principle; There is no need for a new

> principle; There is no need for a new

> release all acquired resources and objects before a throw or a return

> required that userdefined exceptions

> from std::exception

Coding Guidelines introduces checked and unchecked

Whether an exception should be caught depends if meaningful action can be performed in a given context.

exceptions.

statement.

inherit

class.

rule.

rule.

4 - Rejected Implementation

3 - Rejected the RAII is a coding

4 - Rejected Implementation

4 - Rejected AUTOSAR C++

2 - Small differences [M19-3-1](#page-359-1)

2 - Small differences [A7-1-1](#page-126-1)

2 - Small differences [M9-3-3](#page-180-0)

2 - Small differences [M7-1-2](#page-128-0)

2 - Small differences [A7-1-1](#page-126-1)

2 - Small differences [A7-1-2](#page-127-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Design

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected The

[E.18: Minimize the use of explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-catch)

[E.19: Use a final\\_action object to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally) [express cleanup if no suitable resource](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally)

[E.25: If you can't throw](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii) [exceptions, simulate RAII for resource](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii)

[E.26: If you can't throw exceptions,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-crash)

[E.27: If you can't throw exceptions, use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-codes)

[E.28: Avoid error handling based on](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw)

[Con.1: By default, make objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-immutable)

[Con.2: By default, make member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-fct)

[Con.3: By default, pass pointers and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-ref)

[Con.4: Use const to define objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const) [with values that do not change after](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const)

[Con.5: Use constexpr for values that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr) [can be computed at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

[T.1: Use templates to raise the level of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-raise)

[try/catch.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-catch)

[handle is available.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally)

[management.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii)

[consider failing fast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-crash)

[error codes systematically.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-codes)

[global state \(e.g. errno\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw)

[immutable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-immutable)

[functions const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-fct)

[construction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const)

486 of 510

[references to consts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-ref)

[abstraction of code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-raise)

critical and safety-related systems AUTOSAR AP Release 18-10

> principle; There is no need for a new

> finally is not part of the C++ Language

> pattern; There is no need for a new rule. On the other hand, usage of RAII is recommended in the example of the

> principle; There is no need for a new

> Coding Guidelines does not force any specific error

> mechanism. It requires that every error information will be tested, see:

> principle; There is no need for a new

rule.

rule.

Standard.

[A15-1-4.](#page-281-0)

rule.

handling

[M0-3-2.](#page-28-1)

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

[T.2: Use templates to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo) [express algorithms that apply to many](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo)

[T.3: Use templates to express](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cont)

[T.4: Use templates to express syntax](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-expr)

[T.5: Combine](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo) [generic and OO techniques to amplify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo)

[T.10: Specify concepts for all template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concepts)

[T.11: Whenever possible use standard](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-concepts)

[T.12: Prefer concept names over auto](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-auto)

[T.13: Prefer the shorthand notation for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand) [simple, single-type argument](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand)

[T.20: Avoid "concepts" without](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-low)

[T.21: Require a complete set of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RT-operations)

[their strengths, not their costs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo)

[argument types.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo)

[containers and ranges.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cont)

[tree manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-expr)

[arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concepts)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-concepts)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand)

487 of 510

[for local variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-auto)

[meaningful semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-low)

[operations for a concept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RT-operations)

critical and safety-related systems AUTOSAR AP Release 18-10

> principle; There is no need for a new

> principle; There is no need for a new

> principle; There is no need for a new

> principle; There is no need for a new

> part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

rule.

rule.

rule.

rule.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Implementation

4 - Rejected Concepts are not

4 - Rejected Implementation

4 - Rejected Implementation

4 - Rejected Implementation

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A7-1-6](#page-132-0)

— AUTOSAR CONFIDENTIAL —

[T.22: Specify axioms for concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-axiom) 4 - Rejected Concepts are not

[T.23: Differentiate a refined concept](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine) [from its more general case by adding](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine)

[T.24: Use tag classes or traits to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag) [differentiate concepts that differ only in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag)

[T.25: Avoid complementary](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-not)

[T.26: Prefer to define concepts in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use) [terms of use-patterns rather than](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use)

[T.40: Use function objects to pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fo)

[T.41: Require only essential properties](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-essential)

[T.42: Use template aliases to simplify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias) [notation and hide implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias)

[T.43: Prefer using over typedef for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-using)

[T.44: Use function templates to deduce](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce) [class template argument types \(where](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce)

[T.46: Require template arguments to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-regular) [be at least Regular or SemiRegular.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-regular)

[new use patterns..](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine)

[semantics..](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag)

[constraints.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-not)

[simple syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use)

[details.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias)

[feasible\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce)

488 of 510

[defining aliases.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-using)

[operations to algorithms.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fo)

[in a template's concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-essential)

critical and safety-related systems AUTOSAR AP Release 18-10

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

principle; There is no need for a new

part of the C++14

principle. There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

Language Standard.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

rule.

rule.

rule.

rule.

Language Standard.

[M17-0-3](#page-326-0)

4 - Rejected Implementation

4 - Rejected This rule

4 - Rejected This rule is vague.

[A14-7-1](#page-252-0)

4 - Rejected Implementation

4 - Rejected Implementation

4 - Rejected There is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected [M17-0-2,](#page-326-0)

2 - Small differences [A14-1-1,](#page-245-2)

2 - Small differences [A8-5-2](#page-173-0)

2 - Small differences [A5-0-4](#page-81-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A14-5-2](#page-249-0) -

5 - Not yet analyzed - -

4 - Rejected Design

[T.47: Avoid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-visible) [highly visible unconstrained templates](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-visible)

[T.48: If your compiler does not support](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concept-def) [concepts, fake them with enable\\_if.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concept-def)

[T.49: Where possible, avoid type-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-erasure)

[T.60: Minimize a template's context](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-depend)

[T.61: Do not over-parameterize](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-scary)

[T.62: Place non-dependent class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nondependent) [template members in a non-templated](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nondependent)

[Use tag dispatch to provide alternative](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag-dispatch)

[T.68: Use rather than \(\) within](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cast)

[T.69: Inside a template, don't make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-customization) [an unqualified nonmember function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-customization) [call unless you intend it to be a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-customization)

[T.80: Do not naively templatize a class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-hier)

[T.81: Do not mix hierarchies and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-array)

[T.83: Do not declare a member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-virtual)

[T.84: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi) [a non-template core implementation to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi) [provide an ABI-stable interface.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi)

[implementations of a function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag-dispatch)

[templates to avoid ambiguities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cast)

[customization point.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-customization)

[function template virtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-virtual)

[hierarchy.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-hier)

[arrays.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-array)

489 of 510

[with common names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-visible)

[erasure.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-erasure)

[dependencies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-depend)

[base class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nondependent)

[T.65:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag-dispatch)

[members \(SCARY\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-scary)

critical and safety-related systems AUTOSAR AP Release 18-10

> This rule is vague. "Highly visible" and "common names" have no technical

> principle; There is no need for a new

> is incomplete. This

is vague. "Where possible" has no technical meaning.

principle; There is no need for a new

principle. There is no need for a new

no need for a new rule. Handled by a

principle. There is no need for a new

compiler.

rule.

meaning.

rule.

rule

rule.

4 - Rejected This rule is

4 - Rejected There is no need

4 - Rejected There is no need

4 - Rejected This rule is vague.

4 - Rejected Implementation

4 - Rejected Implementation

4 - Rejected Implementation

4 - Rejected There is no need

4 - Rejected This rule is vague.

4 - Rejected This rule is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A5-1-9](#page-93-0) Only

2 - Small differences [A8-4-1](#page-152-1)

[T.100: Use variadic templates when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic) [you need a function that takes a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic) [variable number of arguments of a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic)

[T.101: How to pass arguments to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t101--how-to-pass-arguments-to-a-variadic-template-)

[T.102: How to process arguments to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t102-how-to-process-arguments-to-a-variadic-template)

[T.103: Don't use variadic templates for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t103-dont-use-variadic-templates-for-homogeneous-argument-lists)

[T.120: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta) [template metaprogramming only when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta)

[T.121: Use template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate) [metaprogramming primarily to emulate](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate)

[T.122: Use templates \(usually template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp) [aliases\) to compute types at compile](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp)

[T.123: Use constexpr functions to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fct) [compute values at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fct)

[T.124: Prefer to use standard-library](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-tmp)

[T.125: If you need to go beyond the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lib) [standard-library TMP facilities, use an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lib)

[T.140: Name all operations with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-name)

[T.141: Use an unnamed lambda if you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda) [need a simple function object in one](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda)

[T.142: Use template variables to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-var)

4 - Rejected

— AUTOSAR CONFIDENTIAL —

[homogeneous argument lists.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t103-dont-use-variadic-templates-for-homogeneous-argument-lists)

[variety of types.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic)

[variadic template.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t101--how-to-pass-arguments-to-a-variadic-template-)

[variadic template.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#t102-how-to-process-arguments-to-a-variadic-template)

[you really need to.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate)

[time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp)

[TMP facilities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-tmp)

[existing library.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lib)

[potential for reuse.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-name)

[simplify notation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-var)

[place only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda)

490 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

incomplete.

for a new rule.

for a new rule.

"When you really need to" has no technical meaning.

principle. There is no need for a new

principle. There is no need for a new

principle. There is no need for a new

for a new rule.

meaning.

incomplete.

"beyond the standard-library TMP facilities" has no technical

forbids duplication of identical lambda expressions.

rule.

rule.

[A18-0-1](#page-331-1)

4 - Rejected There is no need

[1-3](#page-54-1)

[3-1](#page-59-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

3 - Significant differences [A3-1-2,](#page-54-0) [A3-](#page-54-1)

2 - Small differences [A3-1-1](#page-53-1)

2 - Small differences [M3-2-2,](#page-58-0) [A3-](#page-59-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Design

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M16-0-1](#page-318-0)

2 - Small differences [M7-3-6](#page-0-0)

2 - Small differences [M16-2-3](#page-320-1)

2 - Small differences [M7-3-3](#page-141-0)

2 - Small differences [A17-6-1](#page-329-1)

[SL.1: Use libraries wherever possible.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-lib) 4 - Rejected Design

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A14-8-2](#page-255-0)

2 - Small differences [A14-1-1](#page-245-2)

[T.143: Don't write unintentionally](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nongeneric)

[T.144: Don't specialize function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-specialize-function)

[T.150: Check that a class matches a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

[CPL.2: If you must use C, use the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-subset) [common subset of C and C++, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-subset)

[CPL.3: If you must use C for interfaces,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-interface) [use C++ in the calling code using such](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-interface)

[SF.1: Use a .cpp suffix for code](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-file-suffix) [files and .h for interface files if your](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-file-suffix) [project doesn't already follow another](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-file-suffix)

[SF.2: A .h file may not contain](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-inline) [object definitions or non-inline function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-inline)

[SF.3: Use .h files for all declarations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-declaration-header)

[SF.4: Include .h files before other](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-include-order)

[SF.5: A .cpp file must include the .h](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-consistency)

[SF.7: Don't write using namespace in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-using-directive)

[SF.8: Use #include guards for all .h](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-guards)

[SF.9: Avoid cyclic dependencies](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-cycles)

[SF.21: Don't use an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed) [unnamed \(anonymous\) namespace in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed)

[SF.22: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed2) [an unnamed \(anonymous\) namespace](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed2) [for all internal/nonexported entities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed2)

[SL.2: Prefer the standard library to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-sl)

[SL.3: Do not add non-standard entities](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#sl3-do-not-add-non-standard-entities-to-namespace-std)

[used in multiple source files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-declaration-header)

[file\(s\) that defines its interface.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-consistency)

[declarations in a file.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-include-order)

[among source files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-cycles)

[CPL.1: Prefer C++ to C.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-C) 2 - Small differences [A17-1-1,](#page-327-0)

[concept using static\\_assert.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

[compile the C code as C++.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-subset)

[nongeneric code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nongeneric)

[templates.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-specialize-function)

[interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-interface)

[convention.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-file-suffix)

[definitions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-inline)

[a header file.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-using-directive)

[files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-guards)

[a header.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed)

[other libraries.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-sl)

[to namespace std.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines.html#sl3-do-not-add-non-standard-entities-to-namespace-std)

491 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

for a new rule.

For header file names, AUTOSAR C++ Coding Guidelines allows either ".h", ".hpp" or ".hxx" extension.

principle; There is no need for a new

principle; There is no need for a new

rule.

4 - Rejected This rule is vague.

2 - Small differences [A18-1-1](#page-334-0)

2 - Small differences [A27-0-4](#page-0-0)

2 - Small differences [M5-2-2](#page-94-0)

2 - Small differences [A5-2-3](#page-97-0)

2 - Small differences [A5-2-2](#page-95-0)

2 - Small differences [A8-5-0](#page-170-0)

2 - Small differences [A12-1-1](#page-205-0)

2 - Small differences [A9-5-1](#page-181-0)

2 - Small differences [A8-4-1](#page-152-1)

2 - Small differences [M5-0-15](#page-81-0)

2 - Small differences [A5-2-5](#page-100-0)

[NL.2: State intent in comments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments-intent) 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[SL.io.50: Avoid endl.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rio-endl) 5 - Not yet analyzed - -

[Type.1: Don't use reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-reinterpretcast) 2 - Small differences [A5-2-4](#page-98-0)

[Bounds.3: No array-to-pointer decay.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-decay) 2 - Small differences [M5-2-12](#page-103-1)

[SL.con.1: Prefer using STL array or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-arrays)

[SL.con.2: Prefer using STL vector by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector) [default unless you have a reason to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector)

[SL.str.1: Use std::string to own](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#slstr1-use-stdstring-to-own-character-sequences)

[Don't use static\\_cast downcasts. Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

[Type.3: Don't use const\\_cast to cast](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-constcast)

[Type.4: Don't](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast) [use C-style \(T\) expression casts that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast) [would perform a static\\_cast downcast,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast)

[Type.5: Don't use a variable before it](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-init)

[Type.6: Always initialize a member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-memberinit)

[Type.7: Avoid accessing members of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-unions) [raw unions. Prefer variant instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-unions)

[Type.8: Avoid reading from varargs](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-varargs) [or passing vararg arguments. Prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-varargs) [variadic template parameters instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-varargs)

[Bounds.1: Don't use pointer arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arithmetic)

[Bounds.2: Only index into arrays using](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arrayindex)

[Bounds.4: Don't use standard library](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-stdlib) [functions and types that are not](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-stdlib)

[NL.1: Don't say in comments what can](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments)

[const\\_cast, or reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast)

[vector instead of a C array.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-arrays)

[use a different container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector)

[character sequences](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#slstr1-use-stdstring-to-own-character-sequences)

[dynamic\\_cast instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

[away const \(i.e., at all\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-constcast)

[has been initialized.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-init)

[Use span instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arithmetic)

[bounds-checked.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-stdlib)

492 of 510

[constant expressions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arrayindex)

[be clearly stated in code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments)

[variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-memberinit)

[Type.2:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

critical and safety-related systems AUTOSAR AP Release 18-10

> "have a reason to" has no technical

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

naming convention.

naming convention.

meaning.

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[NL.3: Keep comments crisp.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments-crisp) 4 - Rejected AUTOSAR C++

[NL.8: Use a consistent naming style.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name) 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

[NL.4: Maintain a consistent indentation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-indent)

[NL.5 Don't encode type information in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-type)

[NL.7: Make the length of a name](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length) [roughly proportional to the length of its](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length)

[NL.9: Use ALL\\_CAPS for macro](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-all-caps)

[style.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-indent)

[names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-type)

[scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length)

[names only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-all-caps)

493 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

naming convention.

naming convention.

naming convention.

naming convention.

naming convention.

naming convention.

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-1-7](#page-132-1) It is required for

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[NL.10: Avoid CamelCase.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-camel) 4 - Rejected AUTOSAR C++

[NL.15: Use spaces sparingly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-space) 4 - Rejected AUTOSAR C++

[NL.17: Use K&R-derived layout.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-knr) 4 - Rejected AUTOSAR C++

2 - Small differences [M2-10-1](#page-43-0)

2 - Small differences [A7-1-7](#page-132-1)

**Table B.5: C++ Core Guidelines**

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

5 - Not yet analyzed - -

[NL.16: Use a conventional class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-order)

[NL.18: Use C++-style declarator](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-ptr)

[NL.19: Avoid names that are easily](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-misread)

[NL.20: Don't place two statements on](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-stmt)

[NL.21: Declare one name \(only\) per](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-dcl)

[NL.25: Don't use void as an argument](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-void)

[NL.26: Use conventional const](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-const)

[layout.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-ptr)

[misread.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-misread)

[the same line.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-stmt)

[declaration.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-dcl)

[type.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-void)

[notation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-const)

494 of 510

[member declaration order.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-order)

critical and safety-related systems AUTOSAR AP Release 18-10

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

> Coding Guidelines does not introduce rules related to coding style or

declarations only.

naming convention.

naming convention.

naming convention.

naming convention.

naming convention.

Each method in the tables referenced from the ISO 26262 standard is an entry that is

Consecutive methods are marked by a sequence number, e.g. 1, 2, 3. Alternative

This chapter traces mostly principles and recommendations from Section 8 (Software unit design and implementation) of the Part 6 of the ISO 26262. The rest of the document is not applicable to the AUTOSAR C++14 Coding Guidelines. Although AUTOSAR C++14 Coding Guidelines contain multiple rules allocated to other work products (e.g. software architectural design, verification), those are considered as recommendations for doing review of such work products, not as a direct fulfillment of

**rule:**

6 - Implemented [A15-0-1,](#page-259-0)

6 - Implemented [A8-4-14,](#page-0-0)

— AUTOSAR CONFIDENTIAL —

14882:2014], [A2-13-2,](#page-50-0) [A1-1-1](#page-32-1)

[A15-0-4,](#page-267-0) [A15-0-5,](#page-269-0) [A15-0-6,](#page-272-0) [A15-0-7,](#page-272-0) [A15-0-8,](#page-274-0) [A18-5-5,](#page-348-0) [A18-5-6,](#page-350-0) [A18-5-7](#page-350-0)

[A10-0-1,](#page-185-1) [A10-0-2,](#page-185-1) [A10-4-1](#page-195-0)

**Comment:**

handling.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Syntax and semantics of the language unambiguously defined. Restrictions on using conditionally-supported or deprecated features.

Introduction of Checked and Unchecked Exceptions. Usage of exceptions limited only to error handling. Additional requirements on toolchain support for memory management and exceptions

Recommendations on which constructs to use to increase software reusability and hide implementation details.

• alternative – an appropriate combination of methods shall be applied.

recommendation level that depends on the ASIL level.

entries are marked by a number followed by a letter, e.g. 1a, 1b, 1c.

**Part 6: Product development at the software level**

**5.4: Requirements and recommendations**

**5: Initiation of product development at the software level**

**ISO 26262 requirement: Relation type: Related**

1 an unambiguous definition 6 - Implemented [\[3,](#page-382-1) ISO/IEC

• consecutive – all methods shall be applied as recommended, but with different

<span id="page-494-0"></span>**B.6 Traceability to ISO 26262**

one of the following:

ISO 26262 requirements.

2 the support for embedded real time software and runtime error handling

3 the support for modularity, abstraction and structured

constructs

495 of 510

**Table B.6: The criteria that shall be considered when selecting a suitable modeling or**

1b Use of language subsets 6 - Implemented [3.1](#page-11-1) Plenty of AUTOSAR C++14

6 - Implemented [A0-4-4,](#page-30-1)

6 - Implemented [6.18.5,](#page-342-0)

— AUTOSAR CONFIDENTIAL —

**rule:**

[M5-2-3,](#page-94-0) [A5-2-2,](#page-95-0) [A5-2-3,](#page-97-0) [M5-2-6,](#page-98-0) [A5-2-4,](#page-98-0) [M5-2-9,](#page-100-0) [A8-4-14,](#page-0-0) [A7-2-3](#page-138-0)

[A4-7-1,](#page-70-0) [A5-2-5,](#page-100-0) [A6-5-1,](#page-119-0) [A14-1-1,](#page-245-2) [A15-3-4](#page-295-0)

[A18-5-2,](#page-344-0) [A0-1-4](#page-24-0)

6 - Implemented [A1-4-1](#page-35-1) Requirements on code metrics.

**programming language. Paragraph 5.4.6 from [\[5\]](#page-382-14).**

1a Enforcement of low

1d Use of defensive implementation techniques

1e Use of established design

principles

496 of 510

complexity

**ISO 26262 requirement: Relation type: Related**

1c Enforcement of strong typing 6 - Implemented [M5-2-2,](#page-94-0)

critical and safety-related systems AUTOSAR AP Release 18-10

<span id="page-495-0"></span>**Comment:**

[M10-2-1,](#page-188-0) [A10-2-1.](#page-188-0)

Plenty of AUTOSAR C++14 Coding Guidelines rules forbid constructs that introduce unnecessary complexity and are error-prone, e.g. [A9-6-2,](#page-184-0)

Coding Guidelines rules forbid constructs that are allowed from the C++ language perspective, but (1) lead to unstructured designs, (2) are misleading for a developer, (3) are implementation defined. In case some features are to be used in a particular project nonetheless, see chapter [5.4.](#page-17-3)

Restrictions on type casting. Recommendations on stronglytyped interfaces and scoped

Error checking required for math functions, integer expressions, array access. Limitations on iteration statements. Recommendations on how to cope with external

Recommendation on RAII, exception in rules that facilitate correct usage of SFINAE and Concepts. Multiple rules contain references to corresponding rules from multiple standards, which confirms that the provided rule set reflects widely approved

enums.

code failures.

coding techniques.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

8 - Not applicable Recommendations on graphical

1g Use of style guides 8 - Not applicable AUTOSAR C++14 Coding

**Table B.7: Topics to be covered by modelling and coding guidelines. Table 1 from [\[5\]](#page-382-14).**

**Table B.8: Notations for software unit design. Table 7 from [\[5\]](#page-382-14).**

6 - Implemented [A18-5-5,](#page-348-0)

— AUTOSAR CONFIDENTIAL —

**rule:**

[A18-5-6,](#page-350-0) [A18-5-7,](#page-350-0) [A18-5-2,](#page-344-0) [A18-5-9,](#page-353-0) [A18-5-10](#page-0-0)

1h Use of naming conventions 8 - Not applicable AUTOSAR

**ISO 26262 requirement: Relation type: Related rule: Comment:**

implemented

**ISO 26262 requirement: Relation type: Related**

1f Use of unambiguous graphical representation

**8: Software unit design and implementation**

**8.4: Requirements and recommendations**

1a Natural language 7 - Partially

1b Informal notations 1c Semi-formal notations 1d Formal notations

1a One entry and one exit point in subprograms

1b No dynamic objects or variables, or else online test during their

creation

497 of 510

and functions

critical and safety-related systems AUTOSAR AP Release 18-10

Guidelines.

representation is out of scope of AUTOSAR C++14 Coding

Guidelines does not introduce rules related to coding style.

C++14 Coding Guidelines does not introduce rules related to

documentation for user-defined types, content and structure of

naming convention.

[A2-7-3,](#page-40-0) [A2-7-5](#page-42-1) Requirements on: providing

**Comment:**

6 - Implemented See [Single-point-of-exit](#page-507-3). All

shared

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

the documentation.

the benefits from this approach are handled by different measures. Code modularity aspects are also ensured by techniques and limitations that fulfill other ISO26262 requirements, see: [Enforcement of low complexity,](#page-495-0) [Readability and comprehensibility,](#page-499-0)

Dynamic memory allowed, but under multiple constraints affecting memory management. Allocated objects lifetime maintenance delegated to

pointers and memory management objects. Restrictions set for custom implementations of dynamic memory

allocation and placement new.

[Suitability for modifications.](#page-499-1)

requirements

6 - Implemented [A8-5-0,](#page-170-0)

6 - Implemented [M2-10-1,](#page-43-0)

6 - Implemented [A4-5-1,](#page-67-1)

— AUTOSAR CONFIDENTIAL —

7 - Partially

implemented

1f Limited use of pointers 6 - Implemented [A8-4-11,](#page-163-0)

[A3-3-2,](#page-61-0) [A6-5-4,](#page-124-1) [A8-5-1,](#page-172-0) [A8-5-3,](#page-175-0) [A8-5-4,](#page-176-0) [A12-1-1,](#page-205-0) [A12-1-2,](#page-206-0) [A12-1-6](#page-211-0)

[A2-10-1,](#page-43-0) [A2-10-6,](#page-45-0) [A2-10-4,](#page-0-0) [A2-10-5,](#page-47-0) [M3-4-1](#page-63-0)

[A8-4-10,](#page-163-1) [M5-0-15,](#page-81-0) [M5-0-16,](#page-81-0) [M5-0-17,](#page-81-0) [M5-0-18,](#page-84-0) [A5-0-4,](#page-81-0) [A5-0-3](#page-84-0)

[A4-7-1,](#page-70-0) [M4-10-1,](#page-72-0) [M5-0-4,](#page-77-0) [M5-0-5,](#page-77-0) [M5-0-6,](#page-77-0) [A7-2-3,](#page-138-0) [A8-5-2,](#page-173-0) [A13-5-2,](#page-239-0) [A13-5-3,](#page-240-0) [A23-0-1](#page-369-1)

1c Initialization of

1d No multiple use of variable names

1e Avoid global variables or else justify their

1g No implicit type conversions

498 of 510

usage

variables

critical and safety-related systems AUTOSAR AP Release 18-10

> Required is: memory initialization before access, constant initialization of static and thread–local objects, loop counters initialization. Defined are

> for: initialization lists, initialization of type auto, user-declared constructors, NSDMI, delegating constructors.

> Limitations on identifier hiding and requirements on

> Lifetime semantics is to be handled using smart pointers and usage of raw pointers is limited only to passing parameters that are not owned by the pointer (as currently no constructs from C++14 Standard could replace it), which resolves problems with possible memory leaks. Restrictions on pointers arithmetic, no more than two levels of pointer indirection, pointers usage limited only to single objects. Listed rule set fulfills also all the requirements described in [\[19\]](#page-383-0), chapter C.2.6.6 "Limited use of pointers", apart from "Data exchange should be done via the operating system", which is out of scope of this

> It is forbidden to use: enums in arithmetic contexts, integer conversions that lead to data loss, NULL as an integer value, non-scoped enumerations, conversion from iterator to const\_iterator. It is additionally protected by forcing: braced initialization of variables and restrictions on user-

defined conversion operators.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

typographical unambiguity.

[A3-3-2](#page-61-0) Global variables shall be constant-

initialized.

document.

[A15-0-6,](#page-272-0) [A15-0-7,](#page-272-0) [A15-0-8,](#page-274-0) [6.15](#page-257-0)

1h No hidden data or control flow

1i No unconditional

jumps

499 of 510

7 - Partially

6 - Implemented [A6-6-1,](#page-124-0)

— AUTOSAR CONFIDENTIAL —

1j No recursions 6 - Implemented [A7-5-2](#page-148-0)

[M17-0-2](#page-326-0)

implemented

critical and safety-related systems AUTOSAR AP Release 18-10

from the ISO26262-6 [\[5\]](#page-382-14).

higher level languages".

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Lack of exact definition of "unconditional jump" in ISO 26262 [\[5\]](#page-382-14) and C++14 Standard [\[3\]](#page-382-1), therefore the statement from IEC 61508 Annex C [\[19\]](#page-383-0) was assumed: "avoid unconditional jumps (goto) in

Usage of exceptions as a method for error handling is not enforced by the AUTOSAR Coding Guidelines. However, if it is to be used in a particular project, it (1) is allowed only if strict requirements on a toolchain are fulfilled, e.g. analysis of failure modes of exception handling, deterministic worstcase execution time. (2) is forbidden as part of the typical program flow and is limited only for handling errors where a function failed to perform its assigned task. (3) requires analysis of maximum execution time constraints for a particular software project. Using Checked Exceptions for signaling recoverable errors brings benefits to completeness of error handling procedure, as it enforces developers to provide a dedicated handling hook for each type of such errors. Rules for stack unwinding are unambiguously defined by [\[3,](#page-382-1) ISO/IEC 14882:2014], thus it is possible to establish a matching catch clause for each exception thrown in the software, to which the control flow will jump after exception is thrown. By default, handling of Unchecked Exceptions should lead to proper program termination, therefore stack unwinding ensures correct invocation of destructors for all objects with automatic storage duration, which prevents from possible memory leaks in case of errors (considering no violations of available rules for memory management). However, usage of exceptions still introduces a hidden control flow into a program execution, thus such an approach only partially implements this requirement

**Table B.9: Design principles for software unit design and implementation. Table 8 from**

6 - Implemented [A15-4-1,](#page-300-0)

6 - Implemented [M1-0-2,](#page-33-0)

6 - Implemented [M0-3-1](#page-28-1)

6 - Implemented [A1-4-1,](#page-35-1)

— AUTOSAR CONFIDENTIAL —

**rule:**

[A15-4-2,](#page-301-0) [A15-5-2,](#page-312-0) [A15-5-3](#page-314-0)

[A15-1-5](#page-285-0)

[A15-0-1,](#page-259-0) [A15-0-4,](#page-267-0) [A15-0-5,](#page-269-0) [A15-3-2,](#page-290-0) [A15-3-3,](#page-292-0) [A15-3-4,](#page-295-0) [M15-0-3,](#page-278-0) [A6-6-1](#page-124-0)

[A8-4-3,](#page-154-0) [A10-1-1,](#page-186-0) [A14-7-2](#page-253-0)

[A1-4-3,](#page-35-1) [A5-1-1,](#page-86-0) [A5-1-9,](#page-93-0) [A10-2-1,](#page-188-0) [M10-2-1,](#page-188-0) [A12-7-1,](#page-216-0) [A14-7-2](#page-253-0)

[M0-3-2,](#page-28-1) [A1-1-1,](#page-32-1) [A15-0-2,](#page-263-0) [A15-0-3,](#page-266-0) [A15-0-6,](#page-272-0) [A15-0-7,](#page-272-0) [A18-5-6](#page-350-0)

**ISO 26262 requirement: Relation type: Related**

1d simplicity 6 - Implemented [A1-4-1,](#page-35-1)

1f robustness 6 - Implemented [M0-3-1,](#page-28-1)

**[\[5\]](#page-382-14).**

1a correct order of execution of subprograms and functions within the software units, based on the software

1b consistency of the interfaces between the software units

1c correctness of data flow and control flow between and within the software units

1e readability and comprehensibility

500 of 510

architectural design

critical and safety-related systems AUTOSAR AP Release 18-10

**Comment:**

destructors.

Restrictions on constructs that may lead to program termination without calling proper exit handlers and

Restrictions on: passing nonstandard layout type objects and exceptions across

Checked and Unchecked exceptions are to be used only for error handling, they are forbidden for handling the normal control flow. Additional explanation of this property from [\[19\]](#page-383-0): "The software design shall include, commensurate with the required safety integrity level, self-monitoring of control flow and data flow. On failure detection, appropriate actions

Forcing limitations for cases that limit maintainability and

Enforcing code metrics, forbidding constructs that are confusing, lead to code duplication or introduce unnecessary complexity.

Checked exceptions concept which facilitates tracking if a particular error type is handled. Recommendations on how to report errors in an application. Requirements on analysis of failure modes and worst-case

time for exception handling and

<span id="page-499-1"></span>memory management.

execution boundaries.

shall be taken."

<span id="page-499-0"></span>readability.

execution

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[A10-0-1,](#page-185-1) [A10-0-2,](#page-185-1) [A10-4-1](#page-195-0)

[A1-4-1,](#page-35-1) [A3-3-2](#page-61-0)

**rule:**

[M0-1-1,](#page-19-2) [M0-1-2,](#page-19-2) [M0-1-8,](#page-22-0) [M0-1-9,](#page-22-0) [M0-1-10,](#page-22-0) [A0-1-3](#page-22-0)

6 - Implemented [A8-4-14,](#page-0-0)

**Table B.10: Properties to be achieved by applying design principles from Table 8.**

1a Walk-through 8 - Not applicable Process of system examination

1b Inspection 8 - Not applicable Structured processes (at any

1g suitability for software

**Paragraph 8.4.4 from [\[5\]](#page-382-14).**

1d Formal verification

501 of 510

1h testability 6 - Implemented [A1-2-1,](#page-35-0)

**ISO 26262 requirement: Relation type: Related**

1c Semi-formal verification 8 - Not applicable Aspects

implemented

— AUTOSAR CONFIDENTIAL —

1e Control flow analysis 7 - Partially

modification

critical and safety-related systems AUTOSAR AP Release 18-10

> Recommending constructs that increase software reusability, eliminate redundancy and hide

> Requirements on: testing error information if this is generated, using code metrics which will increase code quality and modularity. Restrictions on constructs that obscure code maintainability. Suggestions on how to perform extensive

> to reveal discrepancies between a specification and implementation is out of scope of AUTOSAR C++14 Coding

> level of rigour) of revealing defects in developed software components are out of scope of AUTOSAR C++14 Coding

of proving the correctness of a program basing on an abstract model are out of scope of AUTOSAR C++14

Available are rules oriented on finding suspect areas of code (e.g. inaccessible code, infeasible paths), but analysis of directed program graph (from the definition from paragraph C.5.9 [\[19\]](#page-383-0)) is out of scope of AUTOSAR C++14 Coding

Coding Guidelines.

implementation details.

testing.

**Comment:**

Guidelines.

Guidelines.

Guidelines.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[M0-1-4,](#page-19-2) [A0-1-1,](#page-19-2) [A0-1-4,](#page-24-0) [A0-1-5,](#page-26-0) [A0-1-6,](#page-0-0) [A8-5-0](#page-170-0)

1g Static code analysis 6 - Implemented All automated rules included

**Table B.11: Methods for the verification of software unit design and implementation.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1h Semantic code analysis 8 - Not applicable Mathematical

1f Data flow analysis 6 - Implemented [M0-1-3,](#page-19-2)

**Table 9 from [\[5\]](#page-382-14).**

502 of 510

critical and safety-related systems AUTOSAR AP Release 18-10

deleting variables.

Guidelines.

Available are rules oriented on analysis of sequences of creating, referencing and

in AUTOSAR C++14 Coding Guidelines are enforceable by means of static code analysis.

source code analysis by use of an abstract representation of possible values is out of scope of AUTOSAR C++14 Coding

within defined time constraints. The latency must be less than a defined value, usually measured in seconds or milliseconds. Whether or not a given application program qualifies as an RTA depends on the worst-case execution time (WCET) - the maximum length of time a defined task requires on a given

fully managed by the single class instance or tied with the class

<span id="page-502-0"></span>**C Glossary**

503 of 510

**Abbreviation / Acronym: Description:**

<span id="page-502-2"></span>Real-time application (RTA) A real-time application is a program that guarantees response

cvalue expression An expression that should not undergo further conversions, either

<span id="page-502-1"></span>Ownership Ownership of a resource means that the resource's lifetime is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

implicitly or explicitly, is called a cvalue expression.

instance lifetime. See also: chapter [6.18.5](#page-342-0)

hardware platform.

MISRA Motor Industry Software Reliability Association.

HIC++ High Integrity C++ Coding Standard.

• There shall be one and only one definition of any variable, function, class type, enumeration type, or template in a translation unit. Some of these may have multiple

• There shall be one and only one definition of every noninline function or variable that is odr-used in the entire

• An inline function definition is required in every translation

• There shall be one and only one definition of a class in any translation unit where the class is used in a way that

• There can be more than one definition of any class, enumeration type, inline function with external linkage, class template, non-static function template, static data member of a class template, member function of a class template, partial template specialization in a program, as

**–** each definition consists of the same sequence of tokens (typically, appears in the same header file) **–** name lookup from within each definition finds the same entities (after overload-resolution), except that constants with internal or no linkage may refer to different objects as long as they are not ODR-used and have the same values in every definition. **–** overloaded operators, including conversion, allocation, and deallocation functions refer to the same function from each definition (unless referring

**–** the language linkage is the same (e.g. the include

**–** the three rules above apply to every default

**–** if the definition is for a class with an implicitlydeclared constructor, every translation unit where it is odr-used must call the same constructor for the

**–** if the definition is for a template, then all these requirements apply to both names at the point of definition and dependent names at the point of

If all these requirements are satisfied, the program behaves as if there is only one definition in the entire

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

program. Otherwise, the behavior is undefined.

bound to it. A function is odr-used if a function call to it is made

to one defined within the definition)

file isn't inside an extern "C" block)

argument used in each definition

base and members

instantiation

ODR-use An object is odr-used if its address is taken, or a reference is

— AUTOSAR CONFIDENTIAL —

or its address is taken.

504 of 510

declarations, but only one definition is allowed.

program.

unit where it is odr-used.

requires it to be complete.

long as all of the following is true:

One definition rule The rule states that:

types used in the C programming language, can be manipulated using C library functions, and can be exchanged with C libraries

• where each copy constructor, move constructor, copy assignment operator, move assigment operator is either

• that has at least one non-deleted copy constructor, move constructor, copy assignment operator, or move

• has no non-static data members of type non-standardlayout class (or array of such types) or reference • has no virtual functions and no virtual base classes

• has the same access control for all non-static data

• has at most one base class subobject of any given type • has all non-static data members and bit-fields in the class and its base classes first declared in the same class • has no element of the set M(X) of types as a base class

**–** If X is a non-union class type, the set M(X) is empty if X has no (possibly inherited) non-static data members; otherwise, it consists of the type of the first non-static data member of X (where said member may be an anonymous union), X0, and the

**–** If X is a union type, the set M(X) is the union of all M(Ui) and the set containing all Ui, where each Ui is the type of the i-th non-static data member of X. **–** If X is a non-class type, the set M(X) is empty.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-504-0"></span>POD Type POD (Plain Old Data) type is the type that is compatible with

deleted or trivial

assignment operator, and

• that has a trivial, non-deleted destructor

• has no non-standard-layout base classes

where M(X) is defined as follows:

elements of M(X0).

— AUTOSAR CONFIDENTIAL —

directly in its binary form.

<span id="page-504-2"></span>Trivially Copyable Class A class (C++ Language Standard [\[3\]](#page-382-1), chapter 9):

<span id="page-504-1"></span>Standard-Layout Class A class that (C++ Language Standard [\[3\]](#page-382-1), chapter 9):

members

505 of 510

• Undefined (U): The value of the variable is indeterminate. • Referenced (R): The variable is used in some way (e.g. in

• Defined (D): The variable is explicitly initialized or assigned

• UR dataflow anomaly: Variable not assigned a value before the specified use (this may result in undefined

• DU dataflow anomaly: Variable is assigned a value that is

• DD dataflow anomaly: Variable is assigned a value twice

expressions whose removal would not affect the output program.

flow) path, e.g. a function which is never called, either directly or

classes B and C inherit from A, and class D inherits from both B and C. If there is a method provided by class A, that is overriden in both B and C and D does not override it, then there is an ambiguity which version of the method does D actually inherit.

• if there are any, all member functions are public pure

• if there are any, all data members are public static

specifies extended precision formats, that are recommended for allowing a greater precision format than that provided by the

For an extended format the exponent range must be as great as that of the next wider basic format. For instance, 64-bit extended precision binary number must have an "exponent max" of at least 16383, which is equal to "exponent max" of 128 bit binary floating-point. The 80-bit extended format meets this

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Given the above, the following dataflow anomalies can be

<span id="page-505-0"></span>Dataflow Anomaly The state of a variable at a point in a program can be described using the following terms:

an expression).

a value.

behavior).

never subsequently used.

with no intermediate use.

Dead Code Dead code (also known as redundant code) consists of evaluated

Unreachable Code Unreachable code is code to which there is no syntactic (control

<span id="page-505-2"></span>Diamond Problem The "diamond problem" is an ambiguity that arises when two

<span id="page-505-3"></span>Interface class An interface class is a class which has following properties:

virtual

basic formats.

requirement.

506 of 510

constexpr

<span id="page-505-1"></span>Extended precision format The IEEE Standard for Floating-Point Arithmetic (IEEE 754)

— AUTOSAR CONFIDENTIAL —

See: [Wikipedia.org](https://en.wikipedia.org/wiki/Multiple_inheritance) for more details.

defined:

indirectly.

chapter 3.9.1, e.g. char, signed char, unsigned char, int, long long int, wchar\_t, bool, float, double, void, std::nullptr\_t, etc.

or a bit-field, or computes the value of the operand of an operator.

Implicitly-defined default constructor calls default constructors of its base classes and non-static data members. It has exactly the same effect as a user-defined constructor with empty body and

Implicitly-defined copy constructor of a class type (class or struct) performs full member-wise copy of the object's bases and nonstatic data members, in their initialization order, using direct

Implicitly-defined move constructor of a class type (class or struct) performs full member-wise move of the object's bases and non-static members, in their initialization order, using direct

Implicitly-defined copy assignment operator of a class type (class or struct) performs full member-wise copy assignment of the object's bases and non-static data members, in their initialization order, using built-in assignment for the scalars and

Implicitly-defined move assignment operator of a class type (class or struct) performs full member-wise move assignment of the object's direct bases and immediate non-static data members, in their initialization order, using built-in assignment for the scalars, member-wise move-assignment for arrays, and move assignment operator for class types (called non-virtually).

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-506-0"></span>Fundamental types C++ built-in types defined in C++ Language Standard [\[3\]](#page-382-1) in

• integral types

• enumerations • std::nullptr\_t

• floating point types

glvalue A glvalue is an expression whose evaluation determines the

xvalue An xvalue refers to an object, usually near the end of its lifetime, so that its resources may be moved.

<span id="page-506-7"></span>prvalue A prvalue is an expression whose evaluation initializes an object

• pointers and pointers to members

identity of an object, bit-field, or function.

<span id="page-506-6"></span>Scalar types The following types are scalar types:

rvalue An rvalue is an xvalue or a prvalue.

<span id="page-506-1"></span>Implicitly-defined default

<span id="page-506-2"></span>Implicitly-defined copy

<span id="page-506-3"></span>Implicitly-defined move

<span id="page-506-4"></span>Implicitly-defined copy

<span id="page-506-5"></span>Implicitly-defined move

assignment operator

assignment operator

507 of 510

constructor

constructor

constructor

lvalue An lvalue is a glvalue that is not an xvalue.

empty initializer list.

initialization with an xvalue argument.

copy assignment operator for class types.

— AUTOSAR CONFIDENTIAL —

initialization.

the destructor is executed, the destructors for all non-static nonvariant data members of the class are called, in reverse order of declaration. Then it calls destructors of all direct non-virtual base classes, in reverse order of construction, and then it calls

subclass of another class A (i.e. B is a more specialized concept than A), then B class specification implies A class specification and a B class object can be used for any expression that requires

• IEC 61508 [\[19\]](#page-383-0), as one of methods for providing modular

• ISO26262 part 6 [\[5\]](#page-382-14) with the requirement for ASIL A-D.

AUTOSAR Coding Guidelines consider that the only reason for such an approach is improving robustness of resource handling, e.g. ensuring that resources are properly released in case of an early exit from the function. However, it is fully ensured by other

• enforce usage of smart pointers and memory management objects for expressing

• enforce allocate local objects on stack [\(A18-5-8\)](#page-352-0) • recommend usage of RAII [\(A15-1-4,](#page-281-0) [A18-5-2\)](#page-344-0)

Single point of exit is considered to decrease code readability and will not bring any additional benefits for improving coding standards, thus it is not enforced by the AUTOSAR Coding

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• MISRA-C++ 2008 with the rule [M6-6-5.](#page-409-0)

rules existing in the document that:

**Table C.2: Definitions**

— AUTOSAR CONFIDENTIAL —

lifetime semantics [\(A18-5-2\)](#page-344-0)

of another object with respect to the rules of ownership.

<span id="page-507-2"></span>Implicitly-defined destructor Implicitly-defined destructor has an empty body. After the body of

the destructors of all virtual bases.

<span id="page-507-0"></span>Is-a relationship Subsumption relationship between types. If one class B is a

<span id="page-507-1"></span>Has-a relationship Composition relationship where one object is a part or member

**Table C.1: Acronyms**

approach

Guidelines.

an A class object.

**Definition: Description:**

508 of 510

<span id="page-507-3"></span>Single point of exit Approach background:

[1-2,](#page-128-0) [M7-5-2,](#page-146-0) [A7-1-1,](#page-126-1) [A7-1-7,](#page-132-1) [A8-4-1,](#page-152-1) [M9-3-3,](#page-180-0) [A12-0-1,](#page-200-1) [A12-8-6,](#page-227-0)

Core Guidelines (see [B.5\)](#page-461-0). Added changelog appendix chapter.

[1,](#page-219-0) [A13-3-1,](#page-237-0) [A15-0-5,](#page-269-0) [A15-3-2,](#page-290-0) [A15-3-3,](#page-292-0) [A15-4-5,](#page-306-0) [A15-5-1,](#page-308-0) [A18-](#page-331-1)

[6.2.10](#page-43-0) [\(A2-10-1,](#page-43-0) [A2-10-4,](#page-0-0) [A2-10-5\)](#page-47-0), [A15-0-6,](#page-272-0) [A15-0-7,](#page-272-0) [A15-0-8,](#page-274-0)

[A5-2-5,](#page-100-0) [M5-2-2,](#page-94-0) [A6-5-1,](#page-119-0) [A7-1-7,](#page-132-1) [A8-5-2,](#page-173-0) [A9-3-1,](#page-178-1) [A12-1-1,](#page-205-0) [A12-4-](#page-212-0) [1,](#page-212-0) [A12-4-2,](#page-213-0) [A13-5-2,](#page-239-0) [A14-1-1,](#page-245-2) [A15-0-4,](#page-267-0) [A15-0-5,](#page-269-0) [A15-4-1,](#page-300-0) [A15-](#page-312-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-508-2"></span>**D Changelog**

<span id="page-508-1"></span>**D.1 Release 17-10**

<span id="page-508-0"></span>**D.2 Release 18-03**

509 of 510

**Type of change: Modified rules:**

**Type of change: Modified rules:**

Rule classification [A9-3-1](#page-178-1)

This section shows changes done between document releases.

Title, example, exceptions [A7-1-7,](#page-132-1) [A15-0-4,](#page-267-0) [A15-0-5,](#page-269-0) A15-3-1, [A18-5-2](#page-344-0)

MISRA review changes [A0-1-3,](#page-22-0) [A2-10-5,](#page-47-0) [A5-1-7,](#page-91-0) [M10-1-2](#page-187-0)

References [A0-4-3,](#page-30-1) [M3-4-1,](#page-63-0) [M5-2-12,](#page-103-1) [A5-0-1,](#page-73-1) [A5-1-2,](#page-87-0) [A5-1-4,](#page-89-0) [A6-5-2,](#page-120-0) [M7-](#page-128-0)

New rule [A0-1-4,](#page-24-0) [A0-1-5,](#page-26-0) [A6-5-3,](#page-121-0) [A8-4-4,](#page-156-0) [A9-5-1,](#page-181-0) [A12-1-5,](#page-210-0) [A12-1-6,](#page-211-0) [A13-](#page-239-0)

Other Traceability updated for HIC (see [B.2\)](#page-419-0), CERT (see [B.4\)](#page-449-0), C++

**Table D.1: Changelog for release 17-10.**

Title, example, exceptions [A1-4-1,](#page-35-1) [A2-3-1,](#page-36-1) [A2-7-3,](#page-40-0) [A2-8-1,](#page-42-0) [A3-3-2,](#page-61-0) [A5-2-5,](#page-100-0) [A12-0-1,](#page-200-1) [A12-8-](#page-219-0)

Rule classification, numbering [A5-6-1,](#page-109-0) [A2-13-1,](#page-48-1) [A2-13-2,](#page-50-0) [A2-13-3,](#page-52-0) [6.2.5](#page-37-0) [\(A2-5-2\)](#page-38-0), [6.2.8](#page-42-0) [\(A2-8-1\)](#page-42-0)

Chapter numbering [6.2.3](#page-36-1) [\(A2-3-1\)](#page-36-1), [6.2.5](#page-37-0) [\(A2-5-2\)](#page-38-0), [6.2.8](#page-42-0) [\(A2-8-1\)](#page-42-0) [6.2.10](#page-43-0) [\(A2-10-1,](#page-43-0)

References, notes [M0-1-9,](#page-22-0) [A2-7-3,](#page-40-0) [A2-8-1,](#page-42-0) [A3-3-2,](#page-61-0) [A4-7-1,](#page-70-0) [A5-0-1,](#page-73-1) [M5-0-2,](#page-77-0) [A5-2-1,](#page-94-0)

— AUTOSAR CONFIDENTIAL —

[A15-1-1,](#page-275-0) [A15-3-3,](#page-292-0) [A18-1-1](#page-334-0)

[A2-10-4,](#page-0-0) [A2-10-5\)](#page-47-0)

[0-2,](#page-331-1) [A18-1-1,](#page-334-0) [A18-1-4,](#page-336-0) [A18-1-6,](#page-338-0) [A18-5-8](#page-352-0)

[5-2,](#page-312-0) [A15-5-3,](#page-314-0) [M18-0-4,](#page-332-0) [M18-0-5,](#page-332-0) [A18-5-5](#page-348-0)

[A18-5-2,](#page-344-0) [A18-9-2](#page-356-0)

[5-2,](#page-239-0) [A18-1-6,](#page-338-0) [A18-5-8](#page-352-0)

[1,](#page-48-0) [A2-13-4,](#page-52-1) [A2-13-5,](#page-0-0) [A2-13-6,](#page-49-0) [A3-1-5,](#page-55-0) [A3-1-6,](#page-57-0) [A3-8-1,](#page-63-1) [A5-0-4,](#page-81-0) [A5-1-9,](#page-93-0) [A5-2-6,](#page-99-0) [A5-3-2,](#page-104-0) [A5-3-3,](#page-0-0) [A5-5-1,](#page-107-0) [A6-2-1,](#page-112-4) [A6-5-4,](#page-124-1) [A7-1-9,](#page-134-1) [A7-2-5,](#page-140-0) [A7-3-1,](#page-141-0) [A7-6-1,](#page-150-0) [A8-4-5,](#page-157-0) [A8-4-6,](#page-158-0) [A8-4-8,](#page-160-0) [A8-4-9,](#page-162-0) [A8-4-10,](#page-163-1) [A8-4-11,](#page-163-0) [A8-4-12,](#page-165-0) [A8-4-13,](#page-167-0) [A8-5-0,](#page-170-0) [A10-0-1,](#page-185-1) [A10-0-2,](#page-185-1) [A10-4-1,](#page-195-0) [A12-0-2,](#page-203-0) [A13-5-3,](#page-240-0) [A13-5-4,](#page-241-0) [A14-5-1,](#page-247-0) [A14-7-2,](#page-253-0) [A14-8-2,](#page-255-0) [A17-6-1,](#page-329-1) [A18-5-9,](#page-353-0) [A18-5-10,](#page-0-0) [A20-8-1,](#page-359-3) [A20-8-2,](#page-360-0) [A20-8-3,](#page-361-0) [A20-8-4,](#page-362-0) [A20-8-](#page-364-0) [5,](#page-364-0) [A20-8-6,](#page-365-0) [A20-8-7,](#page-366-0) [A21-8-1,](#page-368-1) [A23-0-2,](#page-370-0) [A25-1-1,](#page-371-1) [A25-4-1,](#page-374-0) [A26-](#page-375-0)

2-1, M7-3-5, M8-5-1, A13-1-1, M14-5-2, M14-7-3, A14-8-1, M14-

(see [B.3\)](#page-431-0), CERT (see [B.4\)](#page-449-0), C++ Core Guidelines (see [B.5\)](#page-461-0)

(see [B.5\)](#page-461-0), HIC++ (see [B.2\)](#page-419-0). Traceability added for ISO 26262

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

New rule [A0-1-6,](#page-0-0) [A0-4-4,](#page-30-1) [A1-4-3,](#page-35-1) [M2-7-1,](#page-39-0) [A2-7-5,](#page-42-1) [A2-8-2,](#page-42-0) [A2-10-6,](#page-45-0) [A2-11-](#page-48-0)

[5-1,](#page-375-0) [A26-5-2,](#page-375-1) [A27-0-3,](#page-380-0) [A27-0-4](#page-0-0)

Removed rule M0-1-5, A1-4-2, A2-7-4, A2-10-2, A2-10-3, M2-10-6, A5-1-5, M5-

8-1, A15-3-1, A15-4-6, A18-1-5

Other Traceability updated for MISRA (see [B.1\)](#page-400-0), HIC++ (see [B.2\)](#page-419-0), JSF

**Table D.2: Changelog for release 18-03.**

Title, example, exceptions [A8-5-2,](#page-173-0) [A8-5-4,](#page-176-0) [A9-6-1,](#page-182-0) [A10-2-1,](#page-188-0) [A11-3-1,](#page-199-0) [A13-5-4,](#page-241-0) [A15-4-3,](#page-302-0) [A16-2-2,](#page-321-0) [A16-2-3,](#page-322-0) [A18-5-2,](#page-344-0) [A18-5-3](#page-347-0)

New rule [A6-2-2,](#page-115-0) [A8-4-14,](#page-0-0) [M9-6-4,](#page-184-0) [A13-5-5,](#page-242-0) [A14-5-2,](#page-249-0) [A14-5-3,](#page-250-0) [A18-5-11](#page-355-1)

Other Traceability updated for MISRA (see [B.1\)](#page-400-0), C++ Core Guidelines

**Table D.3: Changelog for release 18-10.**

— AUTOSAR CONFIDENTIAL —

(see [B.6\)](#page-494-0).

Definitions [Is-a-relationship](#page-507-0), [Has-a-relationship](#page-507-1)

<span id="page-509-0"></span>**D.3 Release 18-10**

510 of 510

**Type of change: Modified rules:**

References, notes [A5-0-4](#page-81-0)