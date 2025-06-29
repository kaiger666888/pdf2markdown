**Document Change History**

— AUTOSAR CONFIDENTIAL —

Guidelines for the use of the C++14 language in critical and

• Updated traceability for HIC, CERT,

• Partially included MISRA review of

• Changes and fixes for existing rules, more details in the Changelog [\(C.1\)](#page-396-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

C++ Core Guideline

the 2017-03 release

• Initial release

safety-related systems

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 839

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 397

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

2 of 397

writing from the publisher.

[1 Background](#page-6-0) 7

[2 The vision](#page-7-0) 8

[3 Scope](#page-9-0) 10

[4 Using AUTOSAR C++14](#page-13-0) 14

[5 Introduction to the rules](#page-14-0) 15

[6 AUTOSAR C++14 coding rules](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[6.0 Language independent issues](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [6.0.1 Unnecessary constructs](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [6.0.2 Storage](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.0.3 Runtime failures](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.0.4 Arithmetic](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.1 General](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.1.1 Scope](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.1.2 Normative references](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [6.1.4 Implementation compliance](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [6.2 Lexical conventions](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [6.2.3 Character sets](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [6.2.5 Trigraph sequences](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [6.2.6 Alternative tokens](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.2.8 Comments](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.2.9 Header names](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.2.11 Identifiers](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.2.14 Literals](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [6.3 Basic concepts](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[5.1 Rule classification](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Rule classification according to compatibility with MISRA](#page-14-2) . . 15 [5.1.2 Rule classification according to obligation level](#page-14-3) . . . . . . . . 15 [5.1.3 Rule classification according to enforcement by static analysis](#page-14-4) 15 [5.1.4 Rule classification according to allocated target](#page-15-0) . . . . . . . . 16 [5.2 Organization of rules](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 Exceptions to the rules](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 Redundancy in the rules](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.5 Presentation of rules](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.6 Understanding the issue references](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [5.7 Scope of rules](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[2.1 Rationale for the production of AUTOSAR C++14](#page-7-1) . . . . . . . . . . . . 8 [2.2 Objectives of AUTOSAR C++14](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Allowed features of C++ language](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Limitations](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

3 of 397

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 of 397

[6.3.1 Declarations and definitions](#page-47-1) . . . . . . . . . . . . . . . . . . . 48 [6.3.2 One Definition Rule](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [6.3.3 Scope](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.3.4 Name lookup](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.3.9 Types](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.4 Standard conversions](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [6.4.5 Integral promotions](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . 57 [6.4.7 Integral conversion](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [6.4.10 Pointer conversions](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . 62 [6.5 Expressions](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [6.5.0 General](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [6.5.1 Primary expression](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [6.5.2 Postfix expressions](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [6.5.3 Unary expressions](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.5.6 Multiplicative operators](#page-91-0) . . . . . . . . . . . . . . . . . . . . . 92 [6.5.8 Shift operators](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [6.5.10 Equality operators](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . 93 [6.5.14 Logical AND operator](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . 94 [6.5.16 Conditional operator](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . 94 [6.5.18 Assignment and compound assignment operation](#page-94-0) . . . . . . 95 [6.5.19 Comma operator](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.5.20 Constant expression](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . 95 [6.6 Statements](#page-94-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.6.2 Expression statement](#page-94-4) . . . . . . . . . . . . . . . . . . . . . . 95 [6.6.3 Compound statement or block](#page-95-0) . . . . . . . . . . . . . . . . . 96 [6.6.4 Selection statements](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . 96 [6.6.5 Iteration statements](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . 99 [6.6.6 Jump statements](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . 103 [6.7 Declaration](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [6.7.1 Specifiers](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [6.7.2 Enumeration declaration](#page-112-0) . . . . . . . . . . . . . . . . . . . . 113 [6.7.3 Namespaces](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [6.7.4 The asm declaration](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . 119 [6.7.5 Linkage specification](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . 121 [6.8 Declarators](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.8.0 General](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.8.2 Ambiguity resolution](#page-124-2) . . . . . . . . . . . . . . . . . . . . . . . 125 [6.8.3 Meaning of declarators](#page-125-0) . . . . . . . . . . . . . . . . . . . . . 126 [6.8.4 Function definitions](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . 127 [6.8.5 Initializers](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [6.9 Classes](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [6.9.3 Member function](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . 137 [6.9.5 Unions](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [6.9.6 Bit-fields](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [6.10 Derived Classes](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [6.10.1 Multiple base Classes](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . 143

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 of 397

[6.10.2 Member name lookup](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . 145 [6.10.3 Virtual functions](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . 146 [6.11 Member access control](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [6.11.0 General](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [6.11.3 Friends](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [6.12 Special member functions](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [6.12.0 General](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [6.12.1 Constructors](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [6.12.4 Destructors](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [6.12.6 Initialization](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [6.12.7 Construction and destructions](#page-167-0) . . . . . . . . . . . . . . . . . 168 [6.12.8 Copying and moving class objects](#page-169-0) . . . . . . . . . . . . . . . 170 [6.13 Overloading](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [6.13.1 Overloadable declarations](#page-182-1) . . . . . . . . . . . . . . . . . . . 183 [6.13.2 Declaration matching](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . 186 [6.13.3 Overload resolution](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . 189 [6.13.5 Overloaded operators](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . 190 [6.13.6 Build-in operators](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . 192 [6.14 Templates](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [6.14.0 General](#page-192-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [6.14.1 Template parameters](#page-192-2) . . . . . . . . . . . . . . . . . . . . . . 193 [6.14.5 Template declarations](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . 195 [6.14.6 Name resolution](#page-195-0) . . . . . . . . . . . . . . . . . . . . . . . . . 196 [6.14.7 Template instantiation and specialization](#page-195-1) . . . . . . . . . . . 196 [6.14.8 Function template specializations](#page-197-0) . . . . . . . . . . . . . . . 198 [6.15 Exception handling](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 200 [6.15.0 General](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 203 [6.15.1 Throwing an exception](#page-217-0) . . . . . . . . . . . . . . . . . . . . . 218 [6.15.2 Constructors and destructors](#page-228-0) . . . . . . . . . . . . . . . . . . 229 [6.15.3 Handling an exception](#page-232-0) . . . . . . . . . . . . . . . . . . . . . . 233 [6.15.4 Exception specifications](#page-243-0) . . . . . . . . . . . . . . . . . . . . . 244 [6.15.5 Special functions](#page-251-0) . . . . . . . . . . . . . . . . . . . . . . . . . 252 [6.16 Preprocessing directives](#page-259-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 260 [6.16.0 General](#page-259-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 260 [6.16.1 Conditional inclusion](#page-262-0) . . . . . . . . . . . . . . . . . . . . . . . 263 [6.16.2 Source file inclusion](#page-262-1) . . . . . . . . . . . . . . . . . . . . . . . 263 [6.16.3 Macro replacement](#page-265-0) . . . . . . . . . . . . . . . . . . . . . . . 266 [6.16.6 Error directive](#page-266-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 267 [6.16.7 Pragma directive](#page-266-1) . . . . . . . . . . . . . . . . . . . . . . . . . 267 [6.17 Library introduction - partial](#page-267-0) . . . . . . . . . . . . . . . . . . . . . . . . 268 [6.17.1 General](#page-267-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 268 [6.17.2 The C standard library](#page-269-0) . . . . . . . . . . . . . . . . . . . . . . 270 [6.17.3 Definitions](#page-271-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 272 [6.18 Language support library - partial](#page-271-1) . . . . . . . . . . . . . . . . . . . . . 272 [6.18.0 General](#page-271-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 272 [6.18.1 Types](#page-273-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 274

[7 References](#page-300-0) 301

[A Traceability to existing standards](#page-301-0) 302

[B Glossary](#page-390-0) 391

[C Changelog](#page-396-1) 397

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

6 of 397

[C.1 Release 17-10](#page-396-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 397

[A.1 Traceability to MISRA C++:2008](#page-301-1) . . . . . . . . . . . . . . . . . . . . . . 302 [A.2 Traceability to HIC++ v4.0](#page-320-0) . . . . . . . . . . . . . . . . . . . . . . . . . 321 [A.3 Traceability to JSF](#page-332-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 333 [A.4 Traceability to SEI CERT C++](#page-348-0) . . . . . . . . . . . . . . . . . . . . . . . 349 [A.5 Traceability to C++ Core Guidelines](#page-358-0) . . . . . . . . . . . . . . . . . . . . 359

[6.18.2 Implementation properties](#page-279-0) . . . . . . . . . . . . . . . . . . . 280 [6.18.5 Dynamic memory management](#page-279-1) . . . . . . . . . . . . . . . . 280 [6.18.9 Other runtime support](#page-291-0) . . . . . . . . . . . . . . . . . . . . . . 292 [6.19 Diagnostics library - partial](#page-295-0) . . . . . . . . . . . . . . . . . . . . . . . . . 296 [6.19.4 Error numbers](#page-295-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 296 [6.23 Containers library - partial](#page-295-2) . . . . . . . . . . . . . . . . . . . . . . . . . 296 [6.23.1 General](#page-295-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 296 [6.27 Input/output library - partial](#page-296-0) . . . . . . . . . . . . . . . . . . . . . . . . 297 [6.27.1 General](#page-296-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 297

See chapter 1. Background" in MISRA C++:2008, which is applicable for this document

This document specifies coding guidelines for the usage of the C++14 language as defined by ISO/IEC 14882:2014 [\[3\]](#page-300-1), in the safety-related and critical systems. The main application sector is automotive, but it can be used in other embedded application

This document is defined as an update of MISRA C++:2008 [\[6\]](#page-300-2). The rules that are adopted from MISRA C++ without modifications, are only referred in this document by ID and rule text, without repeating their complete contents. Therefore, MISRA C++:2008 is required prerequisite for the readers of this document. MISRA C++:2008 can be purchased over MISRA web store. The reference to the adopted MISRA C++:2008 rules is not considered as a reproduction of a part of MISRA C++:2008.

Most of the rules are automatically enforceable by static analysis. Some are partially enforceable or even non-enforceable and they need to be enforced by a manual code

Most of the rules are typical coding guidelines i.e. how to write code. However, for the sake of completeness and due to the fact that some rules are relaxed with respect to MISRA C+++:2008 (e.g. exceptions and dynamic memory is allowed), there are also some rules related to compiler toolchain and process-related rules concerning

This document is not about the style of code in a sense of naming conventions, layout or indentation. But as there are several C++ code examples, they need some form of style guide convention. Therefore, the code examples are written in a similar way like

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-6-0"></span>**1 Background**

as well.

sectors.

review.

7 of 397

e.g. analysis or testing.

the MISRA C++:2008 code examples.

Currently, no appropriate coding standards for C++14 or C++11 exist for the use in critical and safety-related software. Existing standards are incomplete, covering old C++ versions or not applicable for critical/safety-related. In particular, MISRA C++:2008 does not cover C++11/14. Therefore this document is to cover this gap.

MISRA C++:2008 is covering the C++03 language, which is 13 years old at the time of

2. more widespread use of object-oriented languages in safety-related and critical

4. availability of better testing, verification and analysis tools appropriate for C++

6. higher acceptance of object-oriented languages by safety engineers and

7. strong needs of development teams for a powerful C++ language features

5. availability of better development methodologies (e.g. continuous integration) that

8. creation of ISO 26262 safety standard, which HIC++, JSF++, CERT C++, C++

As a result, MISRA C++:2008 requires an update. This document is therefore an add-

2. a number of updated MISRA rules (for rules that only needed some

Moreover, at the time of writing, MISRA C++:2008 was already not complete / fully appropriate. For example, it completely disallows dynamic memory, standard libraries

This document specifies coding guidelines for the usage of the C++14 language, in the safety-related and critical environments, as an update of MISRA C++:2008, based on other leading coding standards and the research/analysis done by AUTOSAR. The

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1. which MISRA rules are obsolete and do not need to be followed

<span id="page-7-1"></span>**Rationale for the production of AUTOSAR C++14**

writing this document. In the meantime, the market evolved, by:

1. substantial evolution/improvement of C++ language

<span id="page-7-0"></span>**2 The vision**

environments

Core Guidelines

on on MISRA and it specifies:

improvements)

8 of 397

3. several additional rules.

are not fully covered, security is not covered.

<span id="page-7-2"></span>**Objectives of AUTOSAR C++14**

3. availability of better compilers

allow to detect/handle errors earlier

main application sector is automotive, but it can be used in other embedded application

The AUTOSAR C++14 Coding Guidelines addresses high-end embedded microcontrollers that provide efficient and full C++14 language support, on 32 and 64 bit

For the ISO 26262 clauses allocated to software architecture, unit design and implementation, the document provides an interpretation of how these clauses apply

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

micro-controllers, using POSIX or similar operating systems.

sectors.

9 of 397

specifically to C++.

See also chapter "3. Scope" in MISRA C++:2008, which is applicable for this document

This document specifies coding guidelines for the usage of the C++14 language as defined by ISO/IEC 14882:2014 [\[3\]](#page-300-1), in the safety-related and critical environments, as an update of MISRA C++:2008. The main application sector is automotive, but it can

The document is built using the MISRA C++:2008 document structure, document logic and convention and formatting. Each rule is specified using the MISRA C++:2008

Several rules from MISRA C++:2008 were adopted without modifications. See [A.1](#page-301-1) for the comparison. The adopted MISRA rules are only referenced by ID and title, without

1. 154 rules are adopted without modifications from MISRA C++:2008 (this means

The MISRA C++:2008 rules are referenced by ID and title. The inclusion of ID and of

Several other coding standards and resources are referenced in this document or used

This document allows most of C++ language features, but with detailed restrictions, as expressed by the rules. This has an important impact on the compiler toolchains, as well as other software development tools, as these tools need to provide a full support of the C++ features (as long as these features are used in accordance to the coding

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-9-0"></span>**3 Scope**

pattern and style.

providing the full contents.

be used in other embedded application sectors.

The standard specifies 342 rules, from which:

as a basis of the rules in this document:

3. CERT C++ Coding Standard [\[9\]](#page-300-5)

4. C++ Core Guidelines [\[10\]](#page-300-6)

guidelines).

10 of 397

5. Google C++ Style Guide [\[11\]](#page-300-7)

<span id="page-9-1"></span>**Allowed features of C++ language**

67% of MISRA is adopted without modifications).

2. 131 rules are derived/based on existing C++ standards

1. Joint Strike Fighter Air Vehicle C++ Coding Standards [\[7\]](#page-300-3)

2. High Integrity C++ Coding Standard Version 4.0 [\[8\]](#page-300-4)

3. 57 rules are based on research or other literature or other resources.

the rule title for the adopted rules is considered not be be a "reproduction".

as well.

The document allows in particular the usage of dynamic memory, exceptions, templates, inheritance and virtual functions. On the other side, the compiler toolchain

The explanatory summary table [3.1](#page-10-0) lists features introduced in C++11 and C++14 and it also summarizes pre-C++11 features, together with their support by the coding

> Dynamic memory management - X Floating-point arithmetic - X

> Operators new and delete - X

Sized deallocation C++11 X

Namespaces - X

Fixed width integer types C++11 X

Nullptr pointer literal C++11 X

static\_cast conversion - X Lambda expressions C++11 X Binary literals C++14 X

Range-based for loops C++11 X

constexpr specifier C++11 X auto specifier C++11 X decltype specifier C++11 X Generic lambda expressions C++14 X Trailing return type syntax C++11 X

using specifier C++11 X Scoped enumerations C++11 X

— AUTOSAR CONFIDENTIAL —

malloc and free functions - X

C-style casts - X

const\_cast conversion - X

dynamic\_cast conversion - X

reinterpret\_cast conversion - X

goto statement - X

Return type deduction C++14 X

typedef specifier - X

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

needs to provide them correctly. In most cases, this requires a tool qualification.

<span id="page-10-0"></span>**Category: Feature: Since: May be**

standard.

issues

[6.1](#page-29-0) General

[6.2](#page-33-0) Lexical conventions

[6.4](#page-56-0) Standard Conversions

[6.3](#page-47-0) Basic Concepts

[6.5](#page-62-0) Expressions

[6.6](#page-94-3) Statements

[6.7](#page-104-0) Declaration

11 of 397

[6.0](#page-17-1) Language independent

AUTOSAR AP Release 17-10

**used:**

**Shall not be used:**

[6.8](#page-124-0) Declarators

[6.9](#page-136-0) Classes

[6.10](#page-142-0) Derived Classes

[6.11](#page-151-0) Member Access Control

[6.12](#page-155-0) Special Member Functions

[6.13](#page-182-0) Overloading

[6.14](#page-192-0) Templates

12 of 397

[6.15](#page-199-0) Exception Handling

[6.16](#page-259-0) Preprocessing Directives

std::initializer\_list C++11 X

Default arguments - X

List initialization C++11 X

Bit-fields - X

Inheritance - X

Virtual functions - X override specifier C++11 X final specifier C++11 X

Defaulted and deleted functions C++11 X Delegating constructors C++11 X Member initializer lists - X

explicit specifier - X Move semantics C++11 X

Digit sequences separators ' C++14 X

Variadic templates C++11 X Variable templates C++14 X

Exceptions - X

noexcept specifier C++11 X

Static assertion C++11 X

Implementation defined behavior control (#pragma

**Table 3.1: C++14 features**

— AUTOSAR CONFIDENTIAL —

Non-static data member

initializer

directive)

asm declaration - X

Variadic arguments - X

Unions - X

Multiple inheritance - X

friend declaration - X

User-defined literals C++11 X

Function-try-blocks - X

Dynamic exception specification - X

C++11 X

- X

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3. The rule set for security (as long as it is not common to critical software or safety-

If the user of this document uses parallel computing, C++ standard libraries or develops security-related software, then they are responsible to apply their own guidelines for

Further analysis of the following rules will be made for the next release: [A2-8-4,](#page-38-0) [A5-1-8,](#page-80-0) [A7-1-5,](#page-108-0) [A12-1-1,](#page-156-0) [A12-1-2,](#page-157-0) [A12-1-3,](#page-158-0) [A15-0-4,](#page-210-0) [A15-0-5,](#page-212-0) [A16-7-1,](#page-266-1) [A18-5-2,](#page-282-0) [A18-9-2.](#page-292-0)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

In the current release, the following are known limitations:

1. The rule set for parallel computing is not provided

5. The traceability to ISO 26262 is not provided

related software) is not provided

2. The rule set for C++ standard libraries is only initial (incomplete)

4. The traceability to JSF, ISO CPP contains some non-analyzed rules

The limitations will be addressed in future versions of this document.

<span id="page-12-0"></span>**Limitations**

these topics.

13 of 397

See chapter "4. Using MISRA C++" in MISRA C++:2008, which is applicable for this

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-13-0"></span>**4 Using AUTOSAR C++14**

document as well.

14 of 397

The rules in this document are defined as a "delta" to MISRA C++:2008. Therefore,

• required: These are mandatory requirements placed on the code. C++ code that is claimed to conform to AUTOSAR C++14 shall comply with every "Required"

• advisory: These are requirements placed on the code that should normally be followed. However they do not have the mandatory status of "Required" rules. Note that the status of "Advisory" does not mean that these items can be ignored, but that they should be followed as far as is reasonably practical. Formal deviations are not necessary for "Advisory" rules, but may be raised if it

rule. Formal deviations must be raised where this is not the case.

<span id="page-14-4"></span>**Rule classification according to enforcement by static analysis**

The rules are classified according to enforcement by static code analysis tools:

• automated: These are rules that are automatically enforceable by means of static

• partially automated: These are the rules that can be supported by static code analysis, e.g. by heuristic or by covering some error scenarios, as a support for

• non-automated: These are the rules where the static analysis cannot provide any reasonable support by a static code analysis and they require other means, e.g.

Most of the rules are automatically enforceable by a static analysis. A static code analysis tool that claims a full compliance to this standard shall fully check all "enforceable static analysis" rules and it shall check the rules that are "partially

The compliance to all rules that are not "enforceable by static analysis" shall be ensured

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

enforceable by static analysis" to the extent that is possible/reasonable.

<span id="page-14-0"></span>**5 Introduction to the rules**

the rules are of two types from this perspective:

<span id="page-14-3"></span>**Rule classification according to obligation level**

The rules are classified according to obligation level:

is considered appropriate.

a manual code review.

manual code review or other tools.

by means of manual activities like review, analyses.

analysis.

15 of 397

<span id="page-14-2"></span>**Rule classification according to compatibility with MISRA**

<span id="page-14-1"></span>**Rule classification**

• implementation: These are the rules that apply to the implementation of the

• verification: These are the rules that apply to the verification activities (e.g. code

• toolchain: These are the rules that apply to the toolchain (preprocessor, compiler,

• infrastructure: These are the rules that apply to the operating system and the

The rules are organized in chapter [6,](#page-17-0) similar to the structure of ISO/IEC 14882:2014 document. In addition, rules that do not fit to this structure are defined in chapter [6.0.](#page-17-1)

Some rules contain an Exception section that lists one or more exceptional conditions under which the rule need not be followed. These exceptions effectively modify the

There are a few cases within this document where rules are partially overlapping

Firstly, this approach brings often more clarity and completeness. Secondly, it is because several redundant rules are reused from MISRA C++:2008. Third, it may be that the developer chooses to raise a deviation against one of the partially overlapping

For example, goto statement is prohibited by rule [A6-6-1](#page-102-0) and the usage of goto is restricted by rules [M6-6-1](#page-103-0) and [M6-6-2](#page-103-0) that are overlapping to [A6-6-1.](#page-102-0) So if the developer decides to deviate from [A6-6-1,](#page-102-0) they can still comply to [M6-6-1](#page-103-0) and [M6-6-2.](#page-103-0)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-15-0"></span>**Rule classification according to allocated target**

review, analysis, testing).

linker, compiler libraries).

hardware.

<span id="page-15-1"></span>**Organization of rules**

<span id="page-15-2"></span>**Exceptions to the rules**

<span id="page-15-3"></span>**Redundancy in the rules**

(redundant). This is intentional.

rules, but not against others.

headline rule.

16 of 397

Finally, the rules are classified according to the target:

project (code and to software design and architecture).

The individual rules are presented in the format similar to the format of MISRA

In this document release, references to C++ Language Standard are not provided.

While the majority of rules can be applied within a single translation unit, all rules shall

In general, the intent is that all the rules shall be applied to templates. However, some

Unless otherwise specified, all rules shall apply to implicitly-declared or implicitlydefined special member functions (e.g. default constructor, copy constructor, copy

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-16-0"></span>**Presentation of rules**

<span id="page-16-1"></span>**Understanding the issue references**

be applied with the widest possible interpretation.

rules are only meaningful for instantiated templates.

assignment operator and destructor).

C++:2008.

<span id="page-16-2"></span>**Scope of rules**

17 of 397

Note: A path can also be infeasible because of a call to constexpr function which returned value, known statically, will never fulfill the condition of a condition statement.

**A project shall not contain non-volatile POD variables having only one use.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

This chapter contains the specification of AUTOSAR C++14 coding rules.

<span id="page-17-0"></span>**6 AUTOSAR C++14 coding rules**

**Rule M0-1-1 (required, implementation, automated)**

**Rule M0-1-2 (required, implementation, automated)**

**Rule M0-1-3 (required, implementation, automated)**

**Rule M0-1-4 (required, implementation, automated)**

**Rule M0-1-5 (required, implementation, automated) A project shall not contain unused type declarations.**

**A project shall not contain unused variables.**

**A project shall not contain infeasible paths.**

**A project shall not contain unreachable code.**

<span id="page-17-1"></span>**Language independent issues**

<span id="page-17-2"></span>**Unnecessary constructs**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

18 of 397

**A project shall not contain instances of non-volatile variables being given**

Known as a DU dataflow anomaly, this is a process whereby there is a data flow in which a variable is given a value that is not subsequently used. At best this is inefficient, but may indicate a genuine problem. Often the presence of these constructs is due to

**Rule A0-1-1 (required, implementation, automated)**

the wrong choice of statement aggregates such as loops.

Loop control variables (see Section 6.6.5) are exempt from this rule.

//% \$Id: A0-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

0}; // Non-compliant - DU data flow anomaly; Variable defined,

 std::int8\_t x{10U}; // Compliant - variable defined and will be used std::int8\_t y{20U}; // Compliant - variable defined and will be used

x = 0; // Non-compliant - DU data flow anomaly; Variable defined, but x is

y = 0; // Non-compliant - DU data flow anomaly; Variable defined, but y is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int16\_t result = x + y; // x and y variables used

// not subsequently used and goes out of scope

// not subsequently used and goes out of scope

std::int32\_t Fn3(std::int32\_t param) noexcept

**values that are not subsequently used.**

std::uint8\_t Fn1(std::uint8\_t param) noexcept

**Rationale**

**Exception**

**Example**

{

{

 } else {

 } }

{

}

{

19 of 397

 #include <array> #include <cstdint>

std::int32\_t x{

if (param > 0)

return 1;

return 0;

return result;

std::int32\_t x{param +

// but not used

std::int32\_t Fn2() noexcept

See: [DU-Anomaly](#page-393-0).

1}; // Compliant - variable defined, and will be used in

1}; // Compliant - variable defined, and will be used in

for (std::uint8\_t i{0U}; i < limit; ++i) // Compliant by exception - on the

++x; // Non-compliant - DU data flow anomaly on the final loop, value

variables being given values that are never subsequently used.

• MISRAC++2008: 0-1-6 A project shall not contain instances of non-volatile

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// However, scope of x variable could be reduced

// one of the branches

std::int32\_t Fn4(std::int32\_t param) noexcept

// some of the branches

std::array<std::int32\_t, 100> arr{};

constexpr std::uint8\_t limit{100U};

// defined and not used

// final loop, value of i defined will

if (param > 20)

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

return x;

return 0;

{

}

{

}

{

 } else {

 } }

{

<span id="page-19-0"></span> } }

**See also**

20 of 397

{

}

{

**The value returned by a function having a non-void return type that is not an**

A called function may provide essential information about its process status and result through return statement. Calling a function without using the return value should be a

Overloaded operators are excluded, as they should behave in the same way as built-in

The return value of a function call may be discarded by use of a static\_cast<void> cast,

**Rule A0-1-2 (required, implementation, automated)**

warning that incorrect assumptions about the process were made.

<sup>1</sup> // \$Id: A0-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

so intentions of a programmer are explicitly stated.

<sup>11</sup> std::uint8\_t x = Fn1(); // Compliant <sup>12</sup> Fn1(); // Non-compliant

<sup>13</sup> static\_cast<void>(Fn1()); // Compliant by exception

<sup>17</sup> std::vector<std::int8\_t> v{0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5}; <sup>18</sup> std::unique(v.begin(), v.end()); // Non-compliant <sup>19</sup> v.erase(std::unique(v.begin(), v.end()), v.end()); // Compliant

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 0-1-7 The value returned by a function having a non-

• HIC++ v4.0 [\[8\]](#page-300-4): [17.5.1 Do not ignore the result of std::remove, std::remove\\_if or](http://www.codingstandard.com/section/17-5-algorithms-library/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void return type that is not an overloaded operator shall always be used.

**overloaded operator shall be used.**

**Rationale**

operators.

**Exception**

**Example**

<sup>7</sup> return 0U;

<sup>9</sup> void Fn2() noexcept

<sup>6</sup> {

<sup>8</sup> }

<sup>10</sup> {

<sup>14</sup> }

<sup>16</sup> {

<span id="page-20-0"></span><sup>20</sup> }

<sup>15</sup> void Fn3()

**See also**

21 of 397

[std::unique.](http://www.codingstandard.com/section/17-5-algorithms-library/)

<sup>2</sup> #include <algorithm> <sup>3</sup> #include <cstdint> <sup>4</sup> #include <vector>

<sup>5</sup> std::uint8\_t Fn1() noexcept

Note: This rule enforces developers to statically and explicitly use every function in the source code. A function does not necessarily need to be called at run-time. Rule

**Every function defined in an anonymous namespace, or static function with**

Functions which are not callable from outside the compilation unit in which they are defined, or from outside the class implementation to which they pertain, and which are not used may be symptomatic of serious problems, such as poor software design or

This rule enforces developers to statically and explicitly use every such function in the source code. A function does not necessarily need to be called at run-time. Rule

Note that this rule applies equally to static and non-static private member functions.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**All functions with void return type shall have external side effect(s).**

**Rule M0-1-8 (required, implementation, automated)**

**Rule M0-1-9 (required, implementation, automated)**

**Rule M0-1-10 (advisory, implementation, automated) Every defined function should be called at least once.**

[M0-1-1](#page-17-2) detects all unreachable code occurrences.

[M0-1-1](#page-17-2) detects all unreachable code occurrences.

<sup>1</sup> //% \$Id: A0-1-3.cpp 291350 2017-10-17 14:31:34Z jan.babst \$

**Rule A0-1-3 (required, implementation, automated)**

**internal linkage, or private member function shall be used.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

missing paths in flow control.

<sup>3</sup> static void F1() // Compliant

**Rationale**

**Example**

<sup>7</sup> namespace

22 of 397

<sup>4</sup> { <sup>5</sup> } 6

<sup>8</sup> {

<sup>2</sup> #include <cstdint>

**There shall be no dead code.**

void F2() // Non-compliant, defined function never used

void M1(std::int32\_t i) // Compliant, member function is used

std::int32\_t j) // Compliant, never used but declared

// as protected

void M1ProtectedImpl(std::int32\_t j) // Compliant, never used but declared

std::int32\_t j) // Non-compliant, private member function never used

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 0-1-10 required Every defined function shall be called

• HIC++ v4.0 [\[8\]](#page-300-4): 1.2.2 Ensure that no expression or sub-expression is redundant.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 { } } 

{

class C

{

}

{

}

{

}

{

 } };

 F1(); C c; c.M1(1); return 0;

**See also**

23 of 397

{

<span id="page-22-0"></span>}

protected:

x = j;

x = j;

 std::int32\_t x; void M1PrivateImpl(

int main(int, char\*\*)

at least once.

private:

public:

C() : x(0) {}

void M2(std::int32\_t i,

x = (i > j) ? i : j;

// as public

x = i;

**There shall be no unused named parameters in non-virtual functions.**

Unused named parameters are often a result of a design changes and can lead to

Note: This rule does not apply to unnamed parameters, as they are widely used in

**Rule A0-1-4 (required, implementation, automated)**

//% \$Id: A0-1-3.cpp 291350 2017-10-17 14:31:34Z jan.babst \$

constexpr static console\_t console = console\_t();

void init(file\_t, const std::string& prefix);

void Logger::init(file\_t, const std::string& prefix)

//initialization for a file logger for a given prefix path

struct WriteMessagePolicy final : public MessagePolicy { };

template <typename T, typename Policy = MessagePolicy>

template <typename T> struct is\_mutable : std::false\_type {};

template <> struct is\_mutable<WriteMessagePolicy> : std::true\_type {};

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constexpr static file\_t file = file\_t();

**Rationale**

**Example**

 //Logger.hpp class Logger

 #include <type\_traits> #include <string>

 struct console\_t {}; struct file\_t {};

void init(console\_t);

void Logger::init(console\_t)

struct MessagePolicy {};

//initialization for a console logger

 }; 

{

}

{

 } 

//Logger.cpp

//Message.h

class Message

24 of 397

{

public:

mismatched parameter lists.

SFINAE and concept compliance.

static\_assert(std::is\_base\_of<MessagePolicy, Policy>::value == true, "Given

void set(T&& u, typename std::enable\_if<is\_mutable<Policy>::value, U>::type\*

• C++ Core Guidelines [\[10\]](#page-300-6): F.9: [Unused parameters should be unnamed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unused)

**There shall be no unused named parameters in the set of parameters for a**

Unused named parameters are often a result of a design changes and can lead to

Note: This rule does not apply to unnamed parameters, as overridden methods for

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

parameter is not derived from MessagePolicy");

{

 }; 

{

}

public:

{

}

private:

= 0)

v = u;

value\_type v;

Logger log;

<span id="page-24-0"></span>return 0;

**See also**

**Rationale**

**Example**

25 of 397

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

using value\_type = T;

template<typename U = void>

//% \$Id: A0-1-3.cpp 291350 2017-10-17 14:31:34Z jan.babst \$

raw\_memory\_type Compress(const raw\_memory\_type& in, uint8\_t ratio);

virtual raw\_memory\_type \_\_Compress(const raw\_memory\_type& in, uint8\_t ratio)

raw\_memory\_type \_\_Compress(const raw\_memory\_type& in, uint8\_t ratio) override

JPEGCompressor::raw\_memory\_type JPEGCompressor::\_\_Compress(const raw\_memory\_type&

raw\_memory\_type \_\_Compress(const raw\_memory\_type& in, uint8\_t) override;

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Compressor::raw\_memory\_type Compressor::Compress(const raw\_memory\_type& in,

using raw\_memory\_type = std::vector<uint8\_t>;

 }; 

{

 } 

{

 }; 

{

 } 

{

 }; 

private:

26 of 397

private:

;

{

public:

private:

= 0;

//Compressor.cpp

//JPEGCompressor.h

//JPEGCompressor.cpp

return ret;

raw\_memory\_type ret;

//HuffmanCompressor.h

//JPEGCompressor.cpp

in, uint8\_t ratio)

//jpeg compression, ratio used

class HuffmanCompressor : public Compressor

uint8\_t ratio)

return \_\_Compress(in, ratio);

class JPEGCompressor : public Compressor

 #include <cstdint> #include <vector>

 //Compressor.h class Compressor

<sup>47</sup> HuffmanCompressor::raw\_memory\_type HuffmanCompressor::\_\_Compress(const

<sup>50</sup> //Huffman compression, no ratio parameter available in the algorithm

**Rule M0-2-1 (required, implementation, automated)**

**An object shall not be assigned to an overlapping object.**

**Rule M0-3-2 (required, implementation, non-automated)**

**Rule M0-3-1 (required, implementation/verification, non-automated)**

**Minimization of run-time failures shall be ensured by the use of at least one of: (a) static analysis tools/techniques; (b) dynamic analysis tools/techniques; (c) explicit coding of checks to handle run-time faults.**

**If a function generates error information, then that error information shall be**

Note: This rule does not cover exceptions due to different behavior. Exception handling

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[10\]](#page-300-6): F.9: [Unused parameters should be unnamed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unused)

raw\_memory\_type& in, uint8\_t)

<sup>49</sup> raw\_memory\_type ret;

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

is described in chapter [6.15.](#page-199-0)

**tested.**

<span id="page-26-2"></span>**Arithmetic**

27 of 397

<span id="page-26-1"></span>**Runtime failures**

<sup>51</sup> return ret;

**See also**

<span id="page-26-0"></span>**Storage**

<sup>48</sup> {

<sup>52</sup> }

**Rule M0-4-1 (required, implementation, non-automated)**

**Rule M0-4-2 (required, implementation, non-automated) Use of floating-point arithmetic shall be documented.**

<sup>1</sup> //% \$Id: A0-4-1.cpp 271389 2017-03-21 14:41:05Z piotr.tanski \$

<sup>5</sup> "Type float does not comply with IEEE 754 single precision format");

<sup>8</sup> "Type float does not comply with IEEE 754 single precision format");

<sup>12</sup> "type double does not comply with IEEE 754 double precision format");

<sup>15</sup> "Type double does not comply with IEEE 754 double precision format");

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 0-4-3 Floating-point implementations shall comply

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

**Rule A0-4-1 (required, infrastructure/toolchain, non-automated) Floating-point implementation shall comply with IEEE 754 standard.**

Floating-point arithmetic has a range of problems associated with it. Some of these can be overcome by using an implementation that conforms to IEEE 754 (IEEE Standard

Note that the rule implies that toolchain, hardware, C++ Standard Library and C++ built-in types (i.e. float, double) will provide full compliance to IEEE 754 standard in

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

for Floating-Point Arithmetic).

Also, see: [A0-4-2.](#page-27-0)

<sup>2</sup> #include <limits> <sup>3</sup> static\_assert(

<sup>6</sup> static\_assert(

<sup>10</sup> static\_assert(

<sup>13</sup> static\_assert(

**See also**

28 of 397

9

**Example**

order to use floating-points in the project.

<sup>4</sup> std::numeric\_limits<float>::is\_iec559,

<sup>7</sup> std::numeric\_limits<float>::digits == 24,

<sup>11</sup> std::numeric\_limits<double>::is\_iec559,

<span id="page-27-0"></span><sup>14</sup> std::numeric\_limits<double>::digits == 53,

with a defined floating-point standard.

**Rationale**

**Use of scaled-integer or fixed-point arithmetic shall be documented.**

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 146 Floating point implementations shall

The width of long double type, and therefore width of the significand, is implementation-

• 64 bits, as the C++14 Language Standard allows long double to provide at least

• 80 bits, as the IEEE 754 standard allows extended precision formats (see:

**The implementations in the chosen compiler shall strictly comply with the**

It is important to determine whether implementations provided by the chosen compiler

Since the ISO/IEC 14882:2014 C++ Language Standard, the integer division and modulo operator results are no longer implementation-defined. The sentence "if both operands are nonnegative then the remainder is nonnegative; if not, the sign of the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• 128 bits, as the IEEE 754 standard defines quadruple precision format

<sup>1</sup> //% \$Id: A0-4-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

comply with a defined floating point standard.

**Rule A0-4-2 (required, implementation, automated)**

**Type long double shall not be used.**

The width of long double type can be either:

as much precision as type double does, or

[Extended-Precision-Format](#page-393-1)), or

**Rule A0-4-3 (required, toolchain, automated)**

strictly follow the ISO/IEC 14882:2014 C++ Language Standard.

<sup>4</sup> float f1{0.1F}; // Compliant <sup>5</sup> double f2{0.1}; // Compliant <sup>6</sup> long double f3{0.1L}; // Non-compliant

**C++14 Language Standard.**

**Rationale**

defined.

**Example**

**See also**

**Rationale**

**Example**

29 of 397

• none

<sup>3</sup> {

<span id="page-28-0"></span><sup>7</sup> }

<sup>2</sup> void Fn() noexcept

remainder is implementation-defined" from ISO/IEC 14882:2003 is no longer present in the standard since ISO/IEC 14882:2011. Note that this rule also covers the modulo

Deducing the type of an auto variable initialized using auto x{<value>} is implemented differently depending on the language standard. In C++11 and C++14, x will be a std::initializer\_list, whereas in C++17, x will be a type deduced from the specified <value>. Furthermore, some compilers may already implement

Note: Rule [A8-5-3](#page-133-0) forbids initializing an auto variable with the curly braces ({})

Other features provided by the chosen compiler also should follow the ISO/IEC

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 1-0-3 The implementation of integer division in the

**All code shall conform to ISO/IEC 14882:2014 - Programming Language C++**

The current version of the C++ language is as defined by the ISO International Standard ISO/IEC 14822:2014(E) "Information technology - Programming languages -

The C++14 is the improved version of the C++11. It is also "the state of the art" of C++

Any reference in this document to "C++ Language Standard" refers to the ISO/IEC

Note that all of the deprecated features of C++ Language Standard are defined in ISO/IEC 14882:2014 - Programming Language C++ Annexes C "Compatibility" and D

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

operator as it is defined in terms of integer division.

14882:2014 C++ Language Standard.

syntax.

**See also**

<span id="page-29-0"></span>**General**

**Rationale**

14822:2014 standard.

"Compatibility features".

C++".

**Example**

30 of 397

<span id="page-29-1"></span>**Scope**

the C++17 behavior even when operated in C++14 mode.

chosen compiler shall be determined and documented.

**Rule A1-1-1 (required, implementation, automated)**

development that is required by ISO 26262 standard [\[5\]](#page-300-8).

**and shall not use deprecated features.**

• C++ Core Guidelines [\[10\]](#page-300-6): F.46: [int is the return type for main\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-main)

<sup>1</sup> //% \$Id: A1-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> // \_\_try // Non-compliant - \_\_try is a part of Visual Studio extension <sup>9</sup> try // Compliant - try keyword is a part of C++ Language Standard

<sup>15</sup> // \_\_finally // Non-compliant - \_\_finally is a part of Visual Studio

<sup>19</sup> // finally block, only try and catch blocks

C++ Standard Incorporating Technical Corrigendum 1"

**Rule M1-0-2 (required, implementation, non-automated)**

**Rule A1-1-2 (required, toolchain, non-automated)**

• HIC++ v4.0 [\[8\]](#page-300-4): [1.3.4 Do not use deprecated STL library features.](http://www.codingstandard.com/rule/1-3-4-do-not-use-deprecated-stl-library-features/)

<sup>18</sup> std::exception&) // Compliant - C++ Language Standard does not define

• MISRA C++ 2008 [\[6\]](#page-300-2): 1-0-1 All code shall conform to ISO/IEC 14882:2003 "The

• JSF December 2005 [\[7\]](#page-300-3): 4.4.1 All code shall conform to ISO/IEC 14882:2002(E)

• HIC++ v4.0 [\[8\]](#page-300-4): [1.1.1 Ensure that code complies with the 2011 ISO C++](http://www.codingstandard.com/section/1-1-implementation-compliance/)

**Multiple compilers shall only be used if they have a common, defined**

**A warning level of the compilation process shall be set in compliance with**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept> <sup>4</sup> void F(std::int32\_t i)

<sup>6</sup> std::int32\_t\* a = nullptr;

<sup>11</sup> a = new std::int32\_t[i];

<sup>5</sup> {

<sup>10</sup> {

<sup>13</sup> }

<sup>20</sup> {

<span id="page-30-0"></span><sup>23</sup> } <sup>24</sup> }

**See also**

**interface.**

<sup>12</sup> // ...

<sup>16</sup> // extension <sup>17</sup> catch (

<sup>21</sup> delete[] a; <sup>22</sup> a = nullptr;

standard C++.

See MISRA C++ 2008 [\[6\]](#page-300-2)

**project policies.**

31 of 397

[Language Standard.](http://www.codingstandard.com/section/1-1-implementation-compliance/)

7

14

If compiler enables the high warning level, then it is able to generate useful warning messages that point out potential run-time problems during compilation time. The

Also, note that enabling the highest compiler warning level may produce numerous useless messages during compile time. It is important that the valid warning level for

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 218 Compiler warning levels will be set in

**An optimization option that disregards strict standard compliance shall not**

Enabling optimizations that disregard compliance with the C++ Language Standard may create an output program that should strictly comply to the standard no longer

**When using a compiler toolchain (including preprocessor, compiler itself, linker, C++ standard libraries) in safety-related software, the tool confidence level (TCL) shall be determined. In case of TCL2 or TCL3, the compiler shall undergo a "Qualification of a software tool", as per ISO 26262-8.11.4.6 [\[5\]](#page-300-8).**

Vulnerabilities and errors in the compiler toolchain impact the binary that is built.

The following mechanisms could help to increase the Tool error Detection (TD) and

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

information can be used to resolve certain errors before they occur at run-time.

Note that it is common practice to turn warnings into errors.

**Rule A1-1-3 (required, implementation, automated)**

**Rule A1-2-1 (required, implementation, non-automated)**

thus allowing to reduce the Tool Confidence Level:

the specific compiler is established in the project.

compliance with project policies.

**be turned on in the chosen compiler.**

**Rationale**

**See also**

**Rationale**

valid.

**See also**

**Rationale**

**Example**

32 of 397

• none

<span id="page-31-0"></span>**Normative references**

1. Achievement of MC/DC code coverage on generated project assembly code

(e.g. two micro-controllers)

a project), see table 4 in ISO 26262-8:

<span id="page-32-0"></span>**Implementation compliance**

[Cyclomatic Complexity.](http://www.codingstandard.com/rule/8-3-1-do-not-write-functions-with-an-excessive-mccabe-cyclomatic-complexity/)

[parameters.](http://www.codingstandard.com/rule/8-2-2-do-not-declare-functions-with-an-excessive-number-of-parameters/)

**See also**

**Rationale**

**See also**

33 of 397

3. Usage of diverse compilers or compilation options

at several levels (e.g. unit testing, integration testing)

• ISO 26262-8 [\[5\]](#page-300-8): 11 Confidence in the use of software tools.

**Rule A1-4-1 (required, implementation, non-automated) Code metrics and their valid boundaries shall be defined.**

boundaries for each metric to define objectives of the measurement.

**Rule A1-4-2 (required, implementation, non-automated)**

**All code shall comply with defined boundaries of code metrics.**

4. Diversity at the level of operating system

1. Evaluation of the tool development process

derived from the C++ language specification

2. Diverse implementation of safety requirements at software or even at system level

5. Extensive testing (e.g. equivalence class testing, boundary value testing), testing

Note that in most automotive applications, the compiler is evaluated TCL3 or TCL2. In case of TCL2 or TCL3, the following are typically performed (by compiler vendor or by

2. Validation of the software tool, by performing automatic compiler tests that are

Code metrics that concern i.a. project's structure, function's complexity and size of a source code shall be defined at the project level. It is also important to determine valid

• HIC++ v4.0 [\[8\]](#page-300-4): [8.3.1 Do not write functions with an excessive McCabe](http://www.codingstandard.com/rule/8-3-1-do-not-write-functions-with-an-excessive-mccabe-cyclomatic-complexity/)

• HIC++ v4.0 [\[8\]](#page-300-4): [8.3.2 Do not write functions with a high static program path count.](http://www.codingstandard.com/rule/8-3-2-do-not-write-functions-with-a-high-static-program-path-count/)

• HIC++ v4.0 [\[8\]](#page-300-4): [8.2.2 Do not declare functions with an excessive number of](http://www.codingstandard.com/rule/8-2-2-do-not-declare-functions-with-an-excessive-number-of-parameters/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Source code metrics needs to be measured for the project and comply with defined boundaries. This gives valuable information whether the source code is complex,

**Only those characters specified in the C++ Language Standard basic source**

"The basic source character set consists of 96 characters: the space character, the control characters representing horizontal tab, vertical tab, form feed, and new-line, plus the following 91 graphical characters: a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z 0 1 2 3 4 5 6 7 8 9 \_ { } [ ] # (

**Rationale**

**See also**

• none

<span id="page-33-1"></span>**Character sets**

**Rationale**

**Exception**

**Example**

**See also**

34 of 397

<sup>4</sup> {

<sup>9</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> void Fn() noexcept

maintainable and efficient.

<span id="page-33-0"></span>**Lexical conventions**

) < > % : ; . ? \* + - / ^ & | ~ ! =, \ " '

<sup>5</sup> std::int32\_t sum = 0; // Compliant

<sup>7</sup> // sum += £\_value; // Non-compliant

" [C++ Language Standard [\[3\]](#page-300-1)]

**Rule A2-2-1 (required, implementation, automated)**

It is permitted to use other characters inside the text of a wide string.

<sup>1</sup> // \$Id: A2-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 9: Only those characters specified in the C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

A character @ does not violate the rule. See rule [A2-8-3.](#page-37-0)

<sup>6</sup> // std::int32\_t £\_value = 10; // Non-compliant

basic source character set will be used.

<sup>8</sup> // Variable sum stores £ pounds // Non-compliant

**character set shall be used in the source code.**

Trigraphs are denoted to be a sequence of 2 question marks followed by a specified third character (e.g. ??' represents a ~character. They can cause accidental confusion

**Rule A2-5-1 (required, implementation, automated)**

The Trigraphs are: ??=, ??/, ??', ??(, ??), ??!, ??<, ??>, ??-.

<sup>10</sup> std::cout << "Enter date dd/mm/yy"; // Compliant

<sup>1</sup> //% \$Id: A2-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>6</sup> // after trigraph translation

<sup>5</sup> std::cout << "Enter date ??/??/??"; // Non-compliant, ??/??/?? becomes \\??

• MISRA C++2008: Rule 2-3-1 (Required) Trigraphs shall not be used.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 11 Trigraphs will not be used.

• HIC++ v4.0 [\[8\]](#page-300-4): 2.2.1 Do not use digraphs or trigraphs.

**Rule A2-6-1 (required, implementation, automated)**

The use of digraphs may not meet developer expectations.

<span id="page-34-0"></span>**Trigraph sequences**

**Rationale**

**Example**

<sup>3</sup> void Fn1()

<sup>8</sup> void Fn2()

**See also**

<span id="page-34-1"></span>**Alternative tokens**

**Rationale**

**Example**

35 of 397

**Digraphs shall not be used.**

The digraphs are: <%, %>, <:, :>, %:, %:%:.

<sup>4</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> }

<sup>2</sup> #include <iostream>

**Trigraphs shall not be used.**

with other uses of two question marks.

<sup>1</sup> //% \$Id: A2-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• MISRA C++ 2008 [\[6\]](#page-300-2): advisory 2-5-1 Digraphs should not be used.

**The character \ shall not occur as a last character of a C++ comment.**

<sup>1</sup> // \$Id: A2-8-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>6</sup> // Incrementing idx before the loop starts // Requirement X.X.X \\

character occurrence in the end of C++ comment

<sup>7</sup> ++idx; // Non-compliant - ++idx was unexpectedly commented-out because of \

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

If the last character in a single-line C++ comment is \, then the comment will continue in the next line. This may lead to sections of code that are unexpectedly commented

• HIC++ v4.0 [\[8\]](#page-300-4): 2.2.1 Do not use digraphs or trigraphs.

**Rule A2-8-1 (required, implementation, automated)**

• JSF December 2005 [\[7\]](#page-300-3): 4.4.1 AV Rule 12 The following digraphs will not be

<sup>2</sup> class A

<sup>4</sup> public:

<sup>5</sup> void F2() {}

<sup>9</sup> // a<:0:>->f2();

<sup>13</sup> a[0]->F2();

used.

<span id="page-35-0"></span>**Comments**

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

36 of 397

**See also**

<sup>7</sup> // void fn1(A\* a<:10:>) // Non-compliant

<sup>11</sup> void Fn2(A\* a[10]) // Compliant, equivalent to the above

<sup>3</sup> {

<sup>6</sup> };

<sup>8</sup> // <%

<sup>10</sup> // %>

<sup>12</sup> {

<sup>14</sup> }

Comments, using both C-style and C++ comments, should only be used to explain aspect of the source code. Code that is commented-out may become out of date,

Additionally, C-style comment markers do not support nesting, and for this purpose

Note that the code that is a part of a comment (e.g. for clarification of the usage of the function, for specifying function behavior) does not violate this rule. As it is not possible to determine if a commented block is a textual comment, a code example or a commented-out piece of code, this rule is not enforceable by static analysis tools.

<sup>1</sup> // \$Id: A2-8-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> // \*/ // Non-compliant - C-style comments nesting is not supported,

<sup>18</sup> // ++i; // Incrementing the variable i // Non-compliant - code should not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A2-8-2 (required, implementation, non-automated)**

**Sections of code shall not be "commented out".**

which may lead to confusion while maintaining the code.

commenting out code is dangerous, see: [A2-8-4.](#page-38-0)

<sup>7</sup> // \* ++i; /\* incrementing the variable i \*/

<sup>12</sup> // ...

**See also**

**Rationale**

**Example**

<sup>6</sup> // /\*

<sup>12</sup> // ...

<sup>22</sup> // ...

37 of 397

<sup>15</sup> void Fn2() noexcept

<sup>17</sup> std::int32\_t i = 0;

<sup>19</sup> // be commented-out <sup>20</sup> for (; i < 10; ++i)

<sup>4</sup> {

<sup>11</sup> {

<sup>13</sup> } <sup>14</sup> }

<sup>21</sup> {

<sup>23</sup> } <sup>24</sup> }

<sup>16</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> void Fn1() noexcept

<sup>5</sup> std::int32\_t i = 0;

<sup>10</sup> for (; i < 10; ++i)

<sup>9</sup> // compilation error

• none

<span id="page-36-0"></span><sup>13</sup> } <sup>14</sup> }

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 2-7-2 Sections of code shall not be "commented out"

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 2-7-3 Sections of code should not be "commented

**All declarations of "user-defined" types, static and non-static data members, functions and methods shall be preceded by documentation using "///"**

This is compatible with the C++ standard library documentation. This forces a programmer to provide a clarification for defined types and its data members responsibilities, methods and functions usage, their inputs and outputs specification (e.g. memory management, ownership, valid boundaries), and exceptions that could

Note that the documentation style is also supported by external tools, e.g. doxygen.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A2-8-3.hpp 289445 2017-10-04 11:05:16Z michal.szczepankiewicz \$

<sup>7</sup> std::int32\_t input2); // Non-compliant documentation

<sup>4</sup> void F1(std::int32\_t) noexcept; // Non-compliant documentation

<sup>28</sup> ++i; // Incrementing the variable i using ++i syntax // Compliant - code

<sup>29</sup> // is not commented-out, but ++i occurs in a

**Rule A2-8-3 (required, implementation, automated)**

Every declaration needs to provide a proper documentation.

<sup>25</sup> void Fn3() noexcept

<sup>27</sup> std::int32\_t i = 0;

<sup>30</sup> // comment too <sup>31</sup> for (; i < 10; ++i)

using C-style comments.

out" using C++ comments.

**comments and "@tag" tags.**

<sup>6</sup> std::int32\_t F2(std::int16\_t input1,

<sup>11</sup> /// @param input1 input1 parameter description

<sup>9</sup> /// @brief Function description

<sup>26</sup> {

<sup>32</sup> {

<span id="page-37-0"></span><sup>34</sup> } <sup>35</sup> }

<sup>33</sup> // ...

**See also**

**Rationale**

be thrown.

**Example**

3

5

8

<sup>10</sup> ///

38 of 397

<sup>2</sup> #include <cstdint>

/// @param input2 input2 parameter description

/// @return return value description

/// @brief Constructor description

/// @brief Method description

/// @return return value descrption

/// @brief Data member descpription

/// @brief Data member descpription

**C-style comments shall not be used.**

 /// @param input1 input1 parameter description /// @param input2 input2 parameter description

 /// @brief Class responsibility class C // Compliant documentation

///

};

{

public:

///

///

private:

<span id="page-38-0"></span>float y;

**See also**

**Rationale**

**Example**

39 of 397

{

the C-style comment.

void Fn(bool b1, bool b2) noexcept

#include <cstdint>

• none

std::int32\_t x;

std::int32\_t F3(

std::int16\_t input1,

/// @throw std::runtime\_error conditions to runtime\_error occur

std::int16\_t input2) noexcept(false); // Compliant documentation

C(std::int32\_t input1, float input2) : x{input1}, y{input2} {}

std::int32\_t const\* GetX() const noexcept { return &x; }

**Rule A2-8-4 (required, implementation, automated)**

// Introduces x of type std::int16\_t // Compliant

C-style comment delimiters /\* ... \*/are not supposed to be used as they make the source code less readable and introduce errors when nesting a C-style comment in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A2-8-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> // std::int16\_t x = 0; // commented out temporarily, type too small //

<sup>22</sup> // /\* TODO: should we do something? \*/ // Non-compliant - compilation

• HIC++ v4.0 [\[8\]](#page-300-4): [2.3.1 Do not use the C comment delimiters /\\* ... \\*/.](http://www.codingstandard.com/rule/2-3-1-do-not-use-the-c-comment-delimiters/)

**Rule A2-9-1 (required, implementation, automated)**

makes include-directives and project view more readable.

• MISRA C++ 2008 [\[6\]](#page-300-2): 2-7-1 The character sequence /\* shall not be used within a

**A header file name shall be identical to a type name declared in it if it declares**

Naming a header file with a name of a type (e.g. a struct, a class, etc.) declared in it

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> \* Do something special here // Non-compliant

<sup>19</sup> // /\* disable this code temporarily

C-style comment.

<sup>6</sup> std::int32\_t x = 0;

<sup>8</sup> // Compliant <sup>9</sup> if (b1)

<sup>11</sup> if (b2)

<sup>15</sup> \*/

<sup>20</sup> // if (b1)

<sup>23</sup> // error <sup>24</sup> // } <sup>25</sup> // \*/

**See also**

<span id="page-39-0"></span>**Header names**

**a type.**

**Rationale**

**See also**

• none

<span id="page-39-1"></span>**Identifiers**

40 of 397

<sup>10</sup> {

<sup>12</sup> { <sup>13</sup> /\*

<sup>16</sup> } <sup>17</sup> }

<sup>21</sup> // {

18

<sup>26</sup> }

**An identifier declared in an inner scope shall not hide an identifier declared**

If an identifier is declared in an inner scope and it uses the same name as an identifier that already exists in an outer scope, then the innermost declaration will "hide" the outer one. This may lead to developer confusion. The terms outer and inner scope are

• Identifiers that have file scope can be considered as having the outermost scope.

Note that declaring identifiers in different named namespaces, classes, structs or enum classes will not hide other identifiers from outer scope, because they can be accessed

An identifier declared within a namespace using the same name as an identifier of the

An identifier declared locally inside a lambda expression and not referring to a name

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A2-11-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>6</sup> std::int32\_t sum; // Non-compliant, hides sum in outer scope

<sup>10</sup> std::int32\_t sum; // Compliant, does not hide sum in outer scope

<sup>14</sup> std::int32\_t sum; // Compliant, does not hide sum in outer scope

**Rule M2-10-1 (required, implementation, automated)**

**Rule A2-11-1 (required, implementation, automated)**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**in an outer scope.**

defined as follows:

using fully-qualified id.

**Exception**

**Example**

<sup>4</sup> namespace

<sup>8</sup> class C1

<sup>12</sup> namespace n1

41 of 397

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> };

<sup>13</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> std::int32\_t sum = 0;

**Rationale**

**Different identifiers shall be typographically unambiguous.**

• Identifiers that have block scope have a more inner scope.

• Successive, nested blocks, introduce more inner scopes.

containing namespace does not violate the rule.

of a captured variable does not violate the rule.

}

{

{

 { } } }

void F3()

<span id="page-41-0"></span> }; }

**See also**

42 of 397

{

 std::int32\_t idx; void F1(std::int32\_t);

std::int32\_t max = 5;

 std::int32\_t i = 0; std::int32\_t j = 0; auto lambda = [i]() { std::int32\_t j =

return i + j;

identifier.

See MISRA C++ 2008 [\[6\]](#page-300-2)

// j in outer scope

for (std::int32\_t idx = 0; idx < max;

for (std::int32\_t idx = 0; idx < max;

++idx) // Non-compliant, hides idx in outer scope

++idx) // Non-compliant, hides idx in outer scope

10; // Compliant - j was not captured, so it does not hide

not hide an identifier declared in an outer scope.

• HIC++ v4.0 [\[8\]](#page-300-4): 3.1.1 Do not hide declarations.

**Rule M2-10-3 (required, implementation, automated)**

**Rule A2-11-2 (required, implementation, automated)**

**A "using" name shall be a unique identifier within a namespace.**

• MISRA C++ 2008 [\[6\]](#page-300-2): required 2-10-2 Identifiers declared in an inner scope shall

• JSF December 2005 [\[7\]](#page-300-3): 4.15 AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and therefore hide that

**A typedef name (including qualification, if any) shall be a unique identifier.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void F2()

Reusing a using name either as another using name or for any other purpose may lead to developer confusion. The same using shall not be duplicated anywhere within

<sup>1</sup> //% \$Id: A2-11-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> void (\*)(void); // Non-compliant, reuses func identifier declared

<sup>16</sup> std::int32\_t); // Compliant, reuses func identifier but

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 2-10-3 (Required) A typedef name (including

• JSF December 2005 [\[7\]](#page-300-3): 4.15 AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and therefore hide that

• HIC++ v4.0 [\[8\]](#page-300-4): 2.4.1 Ensure that each identifier is distinct from any other visible

**A "user-defined" type name shall be a unique identifier within a namespace.**

Reusing a user-defined type name, either as another type or for any other purpose, may lead to developer confusion. The user-defined type name shall not be duplicated anywhere in the project, even if the declaration is identical. The term user-defined type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

is defined as follows: - class - struct - union - enumeration - typedef / using

<sup>17</sup> // in another namespace

qualification, if any) shall be a unique identifier.

**Rule A2-11-3 (required, implementation, automated)**

<sup>5</sup> using func = void (\*)(std::int32\_t, std::int32\_t);

<sup>10</sup> // in the same namespace

<sup>15</sup> using func = void (\*)(std::int32\_t,

**Rationale**

**Example**

<sup>3</sup> namespace n1

<sup>6</sup> void F1()

<sup>13</sup> namespace n2

**See also**

identifier.

identifier

**Rationale**

**Example**

43 of 397

<sup>4</sup> {

<sup>7</sup> {

<sup>11</sup> } <sup>12</sup> }

<sup>14</sup> {

<span id="page-42-0"></span><sup>18</sup> }

a namespace.

<sup>2</sup> #include <cstdint>

<sup>8</sup> using func =

• MISRA C++ 2008 [\[6\]](#page-300-2): required 2-10-4 A class, union or enum name (including

• JSF December 2005 [\[7\]](#page-300-3): 4.15 AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and therefore hide that

• HIC++ v4.0 [\[8\]](#page-300-4): 2.4.1 Ensure that each identifier is distinct from any other visible

**The identifier name of a non-member object with static storage duration or**

No identifier with static storage duration should be re-used in the same namespace

This may lead to the developer or development tool confusing the identifier with another

<sup>12</sup> // static std::int32\_t globalvariable = 0; // Non-compliant - identifier reused

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A2-11-3.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<span id="page-43-0"></span><sup>7</sup> // enum class Type : std::int8\_t { }; // Non-compliant, Type name reused

<sup>6</sup> // struct Type { }; // Non-compliant, Type name reused

qualification, if any) shall be a unique identifier.

**Rule A2-11-4 (required, implementation, automated)**

**static function shall not be reused within a namespace.**

<sup>1</sup> //% \$Id: A2-11-4.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<sup>2</sup> #include <cstdint>

identifier.

identifier

across any source files in the project.

<sup>6</sup> static std::int32\_t globalvariable = 0;

<sup>13</sup> // in ns1 namespace in f1.cpp

<sup>17</sup> static std::int32\_t globalvariable =

**Rationale**

one.

**Example**

<sup>3</sup> // f1.cpp <sup>4</sup> namespace ns1

<sup>9</sup> // f2.cpp <sup>10</sup> namespace ns1

<sup>15</sup> namespace ns2

44 of 397

<sup>5</sup> {

<sup>7</sup> } 8

<sup>11</sup> {

<sup>14</sup> }

<sup>16</sup> {

<sup>2</sup> #include <cstdint>

<sup>3</sup> class Type

**See also**

<sup>4</sup> { <sup>5</sup> };

• MISRA C++ 2008 [\[6\]](#page-300-2): advisory 2-10-5 The identifier name of a non-member

**An identifier name of a function with static storage duration or a non-member**

Regardless of scope, no identifier with static storage duration should be re-used across any source files in the project. This includes objects or functions with external linkage and any objects or functions with static storage class specifier. While the compiler can understand this, the possibility exists for the developer or development tool to

Note: This rule does not apply to objects without linkage, e.g. function local static

<sup>1</sup> //% \$Id: A2-11-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> static std::int32\_t filevariable = 5; // Compliant - identifier not reused

<sup>14</sup> // static std::int32\_t globalvariable = 0; // Non-compliant - identifier reused <sup>15</sup> static std::int16\_t modulevariable = 10; // Compliant - identifier not reused

<span id="page-44-0"></span><sup>21</sup> static void Globalfunction(); // Non-compliant - identifier reused <sup>22</sup> static std::int16\_t modulevariable2 = 15; // Non-compliant - identifier reused

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

object or function with static storage duration should not be reused.

<sup>18</sup> 0; // Compliant - identifier reused, but in another namespace

<span id="page-44-1"></span><sup>23</sup> 0; // Compliant - identifier reused, but in another namespace

**Rule A2-11-5 (advisory, implementation, automated)**

incorrectly associate unrelated variables with the same name.

**object with external or internal linkage should not be reused.**

<sup>19</sup> } 20

<sup>21</sup> // f3.cpp

**See also**

**Rationale**

objects.

**Example**

<sup>3</sup> // f1.cpp <sup>4</sup> namespace n\_s1

<sup>11</sup> // f2.cpp <sup>12</sup> namespace n\_s1

<sup>17</sup> namespace n\_s2

45 of 397

<sup>5</sup> {

<sup>7</sup> }

10

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> {

<sup>20</sup> }

<sup>2</sup> #include <cstdint>

<sup>6</sup> static std::int32\_t globalvariable = 0;

<sup>19</sup> static std::int16\_t modulevariable2 = 20;

<sup>9</sup> static void Globalfunction();

<sup>22</sup> static std::int32\_t globalvariable =

• MISRA C++ 2008 [\[6\]](#page-300-2): advisory 2-10-5 The identifier name of a non-member

**If an identifier refers to a type, it shall not also refer to an object or a function**

**Only those escape sequences that are defined in ISO/IEC 14882:2014 shall**

The use of an undefined escape sequence leads to undefined behavior. The defined escape sequences (ISO/IEC 14882:2014) are: \', \", \?, \\, \a, \b, \f, \n, \r, \t, \v, \<Octal

• MISRA C++ 2008 [\[6\]](#page-300-2): required 2-13-1 Only those escape sequences that are

**Octal constants (other than zero) and octal escape sequences (other than**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

object or function with static storage duration should not be reused.

**Rule M2-10-6 (required, implementation, automated)**

**Rule A2-14-1 (required, implementation, automated)**

Number>, \x<Hexadecimal Number>, \U<Unicode Character Name>

<sup>5</sup> const std::string a = "\k"; // Non-compliant <sup>6</sup> const std::string b = "\n"; // Compliant <sup>7</sup> const std::string c = "\U0001f34c"; // Compliant

defined in ISO/IEC14882:2003 shall be used.

**Rule M2-13-2 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A2-14-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**See also**

<span id="page-45-0"></span>**Literals**

**be used.**

**Rationale**

**Example**

<sup>3</sup> void F()

**See also**

46 of 397

**"\0" ) shall not be used.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<sup>4</sup> {

<span id="page-45-1"></span><sup>8</sup> }

<sup>2</sup> #include <string>

**in the same scope.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**A "U" suffix shall be applied to all octal or hexadecimal integer literals of**

**String literals with different encoding prefixes shall not be concatenated.**

"In translation phase 6 (2.2), adjacent string-literals are concatenated. If both stringliterals have the same encoding-prefix, the resulting concatenated string literal has that encoding-prefix. If one string-literal has no encoding-prefix, it is treated as a string-literal of the same encoding-prefix as the other operand. If a UTF-8 string literal token is adjacent to a wide string literal token, the program is ill-formed. Any other concatenations are conditionally-supported with implementation-defined behavior. [ Note: This concatenation is an interpretation, not a conversion. Because the interpretation happens in translation phase 6 (after each character from a literal has been translated into a value from the appropriate character set), a string-literal's initial rawness has no effect on the interpretation or well-formedness of the concatenation.

Concatenation of wide and narrow string literals leads to undefined behavior.

**Rule M2-13-3 (required, implementation, automated)**

**Rule M2-13-4 (required, implementation, automated)**

**Rule A2-14-2 (required, implementation, automated)**

**Literal suffixes shall be upper case.**

-end note ]" [C++14 Language Standard] [\[3\]](#page-300-1)

<sup>1</sup> //% \$Id: A2-14-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>5</sup> u"World"; // Compliant, "u" stands for char16\_t type

<sup>9</sup> U"World"; // Compliant, "U" stands for char32\_t type

<sup>13</sup> L"World"; // Compliant, "L" stands for wchar\_t type - violates A2-14-3

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**unsigned type.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

**Example**

<sup>4</sup> u"Hello"

<sup>8</sup> U"Hello"

<sup>12</sup> L"Hello"

47 of 397

<sup>3</sup> char16\_t nArray[] =

<sup>7</sup> char32\_t nArray2[] =

<sup>11</sup> wchar\_t wArray[] =

<sup>14</sup> // rule.

2

6

10

<sup>28</sup> // wchar\_t mixed1[] = u"Hello" L"World"; // Non-compliant - compilation error

<sup>30</sup> // char32\_t mixed2[] = u"Hello" U"World"; // Non-compliant - compilation error

**Rule A2-14-3 (required, implementation, automated)**

• MISRA C++ 2008 [\[6\]](#page-300-2): required 2-13-5 Narrow and wide string literals shall not be

• HIC++ v4.0 [\[8\]](#page-300-4): 2.5.1 Do not concatenate strings with different encoding prefixes

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

15

19

23

27

<span id="page-47-2"></span>29

<sup>16</sup> wchar\_t mixed1[] =

<sup>20</sup> char32\_t mixed2[] =

<sup>24</sup> char16\_t mixed3[] =

<sup>18</sup> L"World"; // Compliant

<sup>22</sup> U"World"; // Compliant

<sup>26</sup> u"World"; // Compliant

concatenated.

**Type wchar\_t shall not be used.**

Width of wchar\_t type is implementation-defined.

<sup>2</sup> char16\_t string1[] = u"ABC"; // Compliant <sup>3</sup> char32\_t string2[] = U"DEF"; // Compliant <sup>4</sup> wchar\_t string3[] = L"GHI"; // Non-compliant

Types char16\_t and char32\_t should be used instead.

<sup>1</sup> //% \$Id: A2-14-3.cpp 266557 2017-02-07 13:08:19Z piotr.tanski \$

<sup>17</sup> "Hello"

<sup>21</sup> "Hello"

<sup>25</sup> "Hello"

**See also**

**Rationale**

**Example**

**See also**

48 of 397

• none

<span id="page-47-0"></span>**Basic concepts**

<span id="page-47-1"></span>**Declarations and definitions**

**It shall be possible to include any header file in multiple translation units**

A header file is a file that holds declarations used in more than one translation unit and acts as an interface between separately compiled parts of a program. A header file often contains classes, object declarations, enums, functions, inline functions,

In particular, a header file is not supposed to contain or produce definitions of global objects or functions that occupy storage, especially objects that are not declared

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 3-1-1 It shall be possible to include any header file in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

multiple translation units without violating the One Definition Rule.

**Rule A3-1-1 (required, implementation, automated)**

"extern" or definitions of functions that are not declared "inline".

<sup>15</sup> std::int32\_t a; // Non-compliant <sup>16</sup> extern std::int32\_t b; // Compliant <sup>17</sup> constexpr static std::int32\_t c = 10; // Compliant

 constexpr static std::int32\_t d = 100; // Compliant const static std::int32\_t e = 50; // Compliant static std::int32\_t f; // Non-compliant static void F6() noexcept; // Non-compliant

<sup>1</sup> //% \$Id: A3-1-1.hpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**without violating the One Definition Rule.**

templates, typedefs, type aliases and macros.

**Rationale**

**Example**

<sup>5</sup> void F3()

<sup>6</sup> {

<sup>9</sup> {

<sup>13</sup> {

<sup>19</sup> {

<span id="page-48-0"></span><sup>24</sup> }

<sup>2</sup> #include <cstdint>

<sup>7</sup> } // Non-compliant <sup>8</sup> static inline void F4()

<sup>11</sup> template <typename T>

<sup>10</sup> } // Compliant

<sup>14</sup> } // Compliant

<sup>18</sup> namespace ns

**See also**

49 of 397

<sup>12</sup> void F5(T)

<sup>3</sup> void F1(); // Compliant <sup>4</sup> extern void F2(); // Compliant

**Header files, that are defined locally in the project, shall have a file name**

This is consistent with developer expectations to provide header files with one of the

• JSF December 2005 [\[7\]](#page-300-3): 4.9.2 AV Rule 53 Header files will always have a file

**Implementation files, that are defined locally in the project, should have a file**

This is consistent with developer expectations to provide C++ implementation files with

Note that compilers support various file name extensions for C++ implementation files.

• JSF December 2005 [\[7\]](#page-300-3): 4.9.2 AV Rule 54 Implementation files will always have

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A3-1-2 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A3-1-2.cpp 266557 2017-02-07 13:08:19Z piotr.tanski \$

**Rule A3-1-3 (advisory, implementation, automated)**

**Rule M3-1-2 (required, implementation, automated) Functions shall not be declared at block scope.**

**extension of one of: ".h", ".hpp" or ".hxx".**

**Rationale**

**Example**

<span id="page-49-0"></span>**See also**

**Rationale**

**See also**

50 of 397

standard file name extensions.

 //#include <h3.h> // Compliant //#include <h1.hpp> // Compliant //#include <h2.hxx> // Compliant //#include <h4.cpp> // Non-compliant //#include <h5.c> // Non-compliant //#include <h6.hdr> // Non-compliant //#include <h7.inc> // Non-compliant

name extension of ".h".

**name extension of ".cpp".**

the standard file name extension.

See MISRA C++ 2008 [\[6\]](#page-300-2)

a file name extension of ".cpp".

**When an array with external linkage is declared, its size shall be stated**

Although it is possible to declare an array of incomplete type and access its elements,

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 3-1-3 When an array is declared, its size shall either

**All declarations of an object or function shall have compatible types.**

**A type, object or function that is used in multiple translation units shall be**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**An identifier with external linkage shall have exactly one definition.**

it is safer to do so when the size of the array can be explicitly determined.

<sup>1</sup> //% \$Id: A3-1-4.hpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

be stated explicitly or defined implicitly by initialization.

**Rule M3-2-1 (required, implementation, automated)**

**Rule M3-2-2 (required, implementation, automated)**

**Rule M3-2-3 (required, implementation, automated)**

**Rule M3-2-4 (required, implementation, automated)**

**The One Definition Rule shall not be violated.**

<sup>3</sup> extern std::int32\_t array1[]; // Non-compliant <sup>4</sup> extern std::int32\_t array2[42]; // Compliant

**Rule A3-1-4 (required, implementation, automated)**

**explicitly.**

**Rationale**

**Example**

**See also**

<sup>2</sup> #include <cstdint>

<span id="page-50-0"></span>**One Definition Rule**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

51 of 397

**declared in one and only one file.**

**Objects or functions with external linkage (including members of named**

Placing the declarations of objects and functions with external linkage in a header file

If external linkage is not needed, then the object or function is supposed to be either declared in an unnamed namespace or declared static in the implementation file. This reduces the visibility of objects and functions, which allows to reach a higher

Note that members of named namespace are by default external linkage objects.

This rule does not apply to main, or to members of unnamed namespaces.

<sup>1</sup> //% \$Id: A3-3-1.hpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>1</sup> //% \$Id: A3-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>4</sup> std::int32\_t a2 = 0; // Non-compliant, static keyword not used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>3</sup> std::int32\_t a1 = 0; // Compliant, external linkage

<sup>5</sup> static std::int32\_t a3 = 0; // Compliant, internal linkage

<sup>8</sup> std::int32\_t a5; // Compliant, external linkage

<sup>8</sup> std::int32\_t a4 = 0; // Compliant by exception <sup>9</sup> void F1() // Compliant by exception

<sup>15</sup> void F2() // Compliant, external linkage

means that they are intended to be accessible from other translation units.

**Rule A3-3-1 (required, implementation, automated)**

**namespaces) shall be declared in a header file.**

<span id="page-51-0"></span>**Scope**

**Rationale**

**Exception**

**Example**

<sup>5</sup> namespace n

<sup>7</sup> void F2();

<sup>6</sup> namespace

<sup>13</sup> namespace n

52 of 397

<sup>6</sup> {

<sup>9</sup> }

<sup>7</sup> {

<sup>10</sup> { <sup>11</sup> } <sup>12</sup> }

<sup>14</sup> {

<sup>16</sup> { <sup>17</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> extern std::int32\_t a1;

<sup>4</sup> extern void F4();

<sup>2</sup> #include "A3-3-1.hpp"

encapsulation and isolation.

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 3-3-1 Objects or functions with external linkage shall

**Non-POD type objects with static storage duration shall not be used.**

Using global and static variables of a non-POD type makes the API of a class to be spurious about its true dependencies, as they can be accessed from any place of the source code. Using static or global variables makes the code more difficult to maintain,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

extern std::int32\_t a7; // Non-compliant, extern object declared in .cpp file

std::int32\_t a6 = 0; // Non-compliant, external linkage

static void F3() // Compliant, static keyword used

void F5() // Non-compliant, static keyword not used

int main(int, char\*\*) // Compliant by exception

be declared in a header file.

less readable and significantly less testable.

**Rule A3-3-2 (required, implementation, automated)**

void F4() // Compliant, external linkage

}

 { }

{

}

{

}

{

<span id="page-52-0"></span>}

 F1(); n::F2(); F3(); F4(); F5();

**See also**

**Rationale**

53 of 397

 a1 = 1; a2 = 1; a3 = 1; a4 = 1; n::a5 = 1; n::a6 = 1; a7 = 1;

 a1 = 2; a2 = 2; a3 = 2; a4 = 2; n::a5 = 2; n::a6 = 2; a7 = 2;

Another problem is that the order in which constructors and initializers for static variables are called is only partially specified in the C++ Language Standard and can even change from build to build. This can cause issues that are difficult to find or debug.

Note that the rule applies to:

• static variables

**Exception**

**Example**

{

 }; 

{

 }; 

{

class B

public:

private:

class C

public:

namespace

54 of 397

};

public:

 #include <cstdint> #include <limits> #include <string>

class A // Non-POD type

static std::string const

 std::uint8\_t A::instanceId = 0; float const A::pi = 3.14159265359;

std::string const A::separator = "==========";

// Implementation

// Implementation

constexpr C() = default;

• global variables (i.e. extern)

• static class member variables

• static function-scope variables

Defining "static constexpr" variables of non-POD type is permitted.

// \$Id: A3-3-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

separator; // Non-compliant - static variable of nonPOD type

static A a; // Non-compliant - static variable of non-POD type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 static std::uint8\_t instanceId; // Compliant - static variable of POD type static float const pi; // Compliant - static variable of POD type

std::numeric\_limits<std::int32\_t>::max(); // Compliant - static constexpr

c{}; // Compliant by exception - constexpr static variable of non-POD type

static B\* instance; // Compliant - static variable of non-POD type, because

• HIC++ v4.0 [\[8\]](#page-300-4): [3.3.1 Do not use variables with static storage duration.](http://www.codingstandard.com/section/3-3-storage-duration/)

**If a function has internal linkage then all re-declarations shall include the**

Note: Static storage duration class specifier is redundant and does not need to be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Google C++ Style Guide [\[11\]](#page-300-7): [Static and Global Variables.](https://google.github.io/styleguide/cppguide.html#Static_and_Global_Variables)

**Rule M3-3-2 (required, implementation, automated)**

specified if a function is placed in an unnamed namespace.

// variable of POD type

A instance{}; // Non-compliant - static variable of non-POD type

 static A a{}; // Non-compliant static std::int32\_t counter{0}; // Compliant

{

{

 } 

{

<span id="page-54-0"></span>};

public:

private:

**See also**

55 of 397

constexpr C

} // namespace

void Fn() noexcept

class D // Singleton

 D(D const&) = default; D(D&&) = default;

B\* D::instance = nullptr;

 D& operator=(D const&) = default; D& operator=(D&&) = default;

**static storage class specifier.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

// it is a raw pointer

D() = default;

~D() = default;

constexpr std::int32\_t maxInt32 =

**An identifier declared to be an object or type shall be defined in a block that**

• C++ Core Guidelines [\[10\]](#page-300-6): ES.21: [Don't introduce a variable \(or constant\) before](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es21-dont-introduce-a-variable-or-constant-before-you-need-to-use-it)

**The types used for an object, a function return type, or a function parameter shall be token-for-token identical in all declarations and re-declarations.**

**Fixed width integer types from <cstdint>, indicating the size and signedness,**

The basic numerical types of char, int, short, long are not supposed to be used,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M3-4-1 (required, implementation, automated)**

**Rule M3-9-1 (required, implementation, automated)**

**Rule A3-9-1 (required, implementation, automated)**

**shall be used in place of the basic numerical types.**

specific-length types from <cstdint> header need be used instead.

<span id="page-55-0"></span>**Name lookup**

**See also**

<span id="page-55-1"></span>**Types**

**Rationale**

**minimizes its visibility.**

[you need to use it.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es21-dont-introduce-a-variable-or-constant-before-you-need-to-use-it)

See MISRA C++ 2008 [\[6\]](#page-300-2)

Fixed width integer types are:

• std::int8\_t

• std::int16\_t

• std::int32\_t

• std::int64\_t

• std::uint8\_t

• std::uint16\_t

• std::uint32\_t

• std::uint64\_t

56 of 397

See MISRA C++ 2008 [\[6\]](#page-300-2)

The wchar\_t does not need a typedef as it always maps to a type that supports wide

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 3-9-2 typedefs that indicate size and signedness

**The underlying bit representations of floating-point values shall not be used.**

**Expressions with type bool shall not be used as operands to built-in operators other than the assignment operator =, the logical operators &&, ||, !, the equality operators** == **and** ! =**, the unary & operator, and the**

**Expressions with type enum or enum class shall not be used as operands to built-in and overloaded operators other than the subscript operator [ ],**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A3-9-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

should be used in place of the basic numerical types.

**Rule M3-9-3 (required, implementation, automated)**

**Rule M4-5-1 (required, implementation, automated)**

**Rule A4-5-1 (required, implementation, automated)**

**Exception**

characters.

**Example**

<sup>3</sup> void F()

**See also**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-56-0"></span>**Standard conversions**

**conditional operator.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

57 of 397

<span id="page-56-1"></span>**Integral promotions**

<sup>4</sup> {

<span id="page-56-2"></span><sup>11</sup> }

<sup>2</sup> #include <cstdint>

 std::int32\_t i1 = 5; // Compliant int i2 = 10; // Non-compliant std::int64\_t i3 = 250; // Compliant long int i4 = 50; // Non-compliant std::int8\_t i5 = 16; // Compliant char i6 = 23; // Non-compliant

**the assignment operator** =**, the equality operators** == **and** ! =**, the unary &**

Enumerations, i.e. enums or enum classes, have implementation-defined

Note that only enums can be implicitly used as operands to other built-in operators, like operators +, −, ∗, etc. Enum class needs to provide definitions of mentioned operators

It is allowed to use the enumeration as operand to all built-in and overloaded operators

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

representations and they are not supposed to be used in arithmetic contexts.

// \$Id: A4-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**operator, and the relational operators** <**,** <=**,** >**,** >=**.**

if the enumeration satisfies the ["BitmaskType" concept](http://en.cppreference.com/w/cpp/concept/BitmaskType) [\[15\]](#page-300-9).

**Rationale**

**Exception**

**Example**

{

};

{

 { }

 { }

 { } }

 Model1, Model2, Model3, ModelsCount

58 of 397

{

};

{

 Red, Green, Blue,

#include <cstdint>

ColoursCount

enum Colour : std::uint8\_t

void F1() noexcept(false)

Colour colour = Red;

enum class Car : std::uint8\_t

void F2() noexcept(false)

if (colour == Green) // Compliant

if (colour == (Red + Blue)) // Non-compliant

if (colour < ColoursCount) // Compliant

in order to be used as operand.

Car car = Car::Model1;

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

{

}

{

}

void F5()

// ...

59 of 397

if (car != Car::Model2) // Compliant

if (car == Car::Model3) // Compliant

if (car < Car::ModelsCount) // Compliant

Car operator+(Car lhs, Car rhs)

return Car::Model3;

void F3() noexcept(false)

Car car = Car::Model3;

enum Team : std::uint8\_t

TeamMembersCount = 4

// Implementation

 TeamMembersStart = TeamMember1, TeamMembersEnd = TeamMember2,

const char\* team[TeamMembersCount]; // Compliant

<span id="page-58-0"></span>F4(team[TeamMember2]); // Compliant

void F4(const char\* teamMember)

 TeamMember1 = 0, TeamMember2 = 1, TeamMember3 = 2, TeamMember4 = 3,

 // if (car == (Car::Model1 + Car::Model2)) // Non-compliant - // operator+ not provided for Car enum class, compilation error

 if (car == (Car::Model1 + Car::Model2)) // Non-compliant - overloaded // operator+ provided, no // compilation error

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 4-5-2 Expressions with type enum shall not be used as operands to built-in operators other than the subscript operator [ ], the assignment operator =, the equality operators == and !=, the unary & operator,

**Expressions with type (plain) char and wchar\_t shall not be used as operands to built-in operators other than the assignment operator =, the**

Implicit conversions, casts and arithmetic expressions may lead to data loss, e.g.

Integral expressions need to be performed on proper integral types that ensure that the data loss will not occur or appropriate guards should be used to statically detect or

<sup>1</sup> // \$Id: A4-7-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>14</sup> return (x + y); // Compliant - ranges of x and y checked before the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>4</sup> std::int8\_t Fn1(std::int8\_t x, std::int8\_t y) noexcept

<sup>8</sup> std::int8\_t Fn2(std::int8\_t x, std::int8\_t y)

<sup>10</sup> if (x > 100 || y > 100) // Range check

<sup>15</sup> // arithmetic operation

<sup>6</sup> return (x + y); // Non-compliant - may lead to overflow

<sup>12</sup> throw std::logic\_error("Preconditions check error");

<sup>17</sup> std::int16\_t Fn3(std::int8\_t x, std::int8\_t y) noexcept

and the relational operators <, <=, >, >=.

**Rule M4-5-3 (required, implementation, automated)**

**Rule A4-7-1 (required, implementation, automated) An integer expression shall not lead to data loss.**

**equality operators** == **and** ! =**, and the unary & operator.**

**See also**

See MISRA C++ 2008 [\[6\]](#page-300-2)

overflows, underflows or wrap-around.

counteract such a data loss.

<span id="page-59-0"></span>**Integral conversion**

**Rationale**

**Example**

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> {

<sup>13</sup> }

60 of 397

<sup>16</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

 return (static\_cast<std::int16\_t>(x) + y); // Compliant - std::int16\_t type // is enough for this arithmetic

// operation

return (x \* y); // Non-compliant - may lead to wrap-around

return static\_cast<std::int8\_t>(x); // Non-compliant - data loss

return x; // Non-compliant - data loss by implicit conversion

Fn2(250, 250); // Compliant - No overflow, range checks

// inside fn2() function

// std::int8\_t

std::int8\_t x11 = x9 << 5; // Non-compliant

 Fn1(5, 10); // Compliant - overflow will not occur for these values std::int8\_t x2 = Fn1(250, 250); // Non-compliant - Overflow occurs

 std::int16\_t x4 = Fn3(250, 250); // Compliant - No overflow, arithmetic // operation underlying type is wider than

 std::uint8\_t x5 = Fn4(50, 10); // Non-compliant - Wrap-around occurs std::int8\_t x6 = Fn5(100); // Compliant - data loss will not occur std::int8\_t x7 = Fn5(300); // Non-compliant - Data loss occurs std::int8\_t x8 = Fn6(300); // Non-compliant - Data loss occurs

 std::int16\_t x10 = static\_cast<std::int16\_t>(x9 + x9); // Non-compliant x10 = x9 + x9; // Non-compliant x10 = static\_cast<std::int16\_t>(x9) + x9; // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::uint8\_t Fn4(std::uint8\_t x, std::uint8\_t y) noexcept

std::int8\_t Fn5(std::int16\_t x)

std::int8\_t Fn6(std::int16\_t x)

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

61 of 397

std::int8\_t x1 =

std::int8\_t x3 =

catch (std::logic\_error&)

// Handle an error

std::int8\_t x9 = 150;

 std::int8\_t x12 = 127; ++x12; // Non-compliant

std::uint8\_t x13 = 255;

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 5-0-6 An implicit integral or floating-point conversion

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 5-0-8 An explicit integral or floating-point conversion

• HIC++ v4.0 [\[8\]](#page-300-4): [4.2.2 Ensure that data loss does not demonstrably occur in an](http://www.codingstandard.com/rule/4-2-2-ensure-that-data-loss-does-not-demonstrably-occur-in-an-integral-expression/)

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.46: Avoid lossy \(narrowing, truncating\) arithmetic](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-narrowingaes46-avoid-lossy-narrowing-truncating-arithmetic-conversions)

shall not increase the size of the underlying type of a cvalue expression.

shall not reduce the size of the underlying type.

**Rule M4-10-1 (required, implementation, automated)**

**Rule A4-10-1 (required, implementation, automated)**

<sup>10</sup> F1(NULL); // Non-compliant - NULL used as an integer,

**Only nullptr literal shall be used as the null-pointer-constant.**

In C++, the literal NULL is both the null-pointer-constant and an integer type. To meet developer expectations, only nullptr pointer literal shall be used as the null-pointer-

Note that, nullptr pointer literal allows parameters forwarding via a template function.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A4-10-1.cpp 289448 2017-10-04 11:11:03Z michal.szczepankiewicz \$

**NULL shall not be used as an integer value.**

<sup>69</sup> ++x13; // Non-compliant

[integral expression.](http://www.codingstandard.com/rule/4-2-2-ensure-that-data-loss-does-not-demonstrably-occur-in-an-integral-expression/)

[conversions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-narrowingaes46-avoid-lossy-narrowing-truncating-arithmetic-conversions)

<span id="page-61-0"></span>**Pointer conversions**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

constant.

**Example**

<sup>7</sup> void F3()

62 of 397

4

<sup>8</sup> {

<sup>2</sup> #include <cstddef> <sup>3</sup> #include <cstdint>

<sup>5</sup> void F1(std::int32\_t); <sup>6</sup> void F2(std::int32\_t\*);

<sup>9</sup> F1(0); // Compliant

<sup>70</sup> }

**See also**

<sup>12</sup> // f1(nullptr); // Non-compliant - nullptr used as an integer

<sup>14</sup> F2(0); // Non-compliant - 0 used as the null posinter constant <sup>15</sup> F2(NULL); // Non-compliant - NULL used as the null pointer constant

<sup>26</sup> // f5(f4, NULL); // Non-compliant - function f4(std::int32\_t) not declared

• HIC++ v4.0 [\[8\]](#page-300-4): [2.5.3 Use nullptr for the null pointer constant](http://www.codingstandard.com/rule/2-5-3-use-nullptr-for-the-null-pointer-constant/)

**Literal zero (0) shall not be used as the null-pointer-constant.**

**Rule M4-10-2 (required, implementation, automated)**

**Rule A5-0-1 (required, implementation, automated)**

**The value of an expression shall be the same under any order of evaluation**

Apart from a few operators (notably &&, ||, ?: and ,) the order in which subexpressions are evaluated is unspecified and can vary. This means that no reliance can be placed on the order of evaluation of sub-expressions and, in particular, no reliance can be placed on the order in which side effects occur. Those points in the evaluation of an expression at which all previous side effects can be guaranteed to have taken place are called "sequencing". Sequencing and side effects are described

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>11</sup> // compilable

<sup>17</sup> }

<sup>21</sup> {

<sup>23</sup> }

<sup>25</sup> {

<sup>28</sup> }

<sup>13</sup> // compilation error

<sup>18</sup> void F4(std::int32\_t\*); <sup>19</sup> template <class F, class A>

<sup>20</sup> void F5(F f, A a)

<sup>22</sup> F4(a);

<sup>24</sup> void F6()

**See also**

<sup>16</sup> F2(nullptr); // Compliant

<span id="page-62-2"></span><sup>27</sup> F5(F4, nullptr); // Compliant

See MISRA C++ 2008 [\[6\]](#page-300-2)

**that the standard permits.**

in Section 1.9(7) of ISO/IEC 14882:2014 [\[3\]](#page-300-1).

<span id="page-62-0"></span>**Expressions**

<span id="page-62-1"></span>**General**

**Rationale**

63 of 397

Note that the "order of evaluation" problem is not solved by the use of parentheses, as

// \$Id: A5-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 // The following notes give some guidance on how dependence on order of // evaluation may occur, and therefore may assist in adopting the rule.

 // This will give different results depending on whether arr[idx] is evaluated // before idx++ or vice versa. The problem could be avoided by putting the

void F1(std::uint8\_t (&arr)[10], std::uint8\_t idx) noexcept(false)

// increment operation in a separate statement. For example:

void F2(std::uint8\_t (&arr)[10], std::uint8\_t idx) noexcept(false)

// The order of evaluation of function arguments is unspecified.

// This will give different results depending on which of the functions two

// If a function is called via a function pointer there shall be no

// on the order in which function-designator and function arguments are

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

extern std::uint8\_t Func(std::uint8\_t x, std::uint8\_t y);

this is not a precedence issue.

// 1) Increment or decrement operators

std::uint16\_t x = arr[idx] + idx++;

std::uint8\_t x = arr[idx] + idx;

std::uint8\_t x = Func(i++, i);

// parameters is evaluated first.

void F4(S\* p) noexcept(false)

p->TaskStartFn(p++);

// 4) Function calls

64 of 397

void TaskStartFn(S\* obj) noexcept(false);

// 2) Function arguments

void F3() noexcept(false)

std::uint8\_t i = 0;

// 3) Function pointers

// dependence

 // evaluated. struct S

// As an example of what can go wrong, consider

**Example**

{

}

{

 } 

{

}

{

};

{

 } 

idx++;

 #include <cstdint> #include <stack>

 // Functions may have additional effects when they are called (e.g. modifying // some global data). Dependence on order of evaluation could be avoided by // invoking the function prior to the expression that uses it, making use of a

 // As an example of what can go wrong, consider an expression to take two values // off a stack, subtract the second from the first, and push the result back on

// This will give different results depending on which of the pop() function

x = y = y++; // It is undefined whether the final value of y is 4 or 5

// side effect (changing the value of the volatile). It will usually be

 // The volatile type qualifier is provided in C++ to denote objects whose value // can change independently of the execution of the program (for example an // input register). If an object of volatile qualified type is accessed this may // change its value. C++ compilers will not optimize out reads of a volatile. In // addition, as far as a C++ program is concerned, a read of a volatile has a

 // necessary to access volatile data as part of an expression, which then means // there may be dependence on order of evaluation. Where possible, though, it is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // Assignments nested within expressions cause additional side effects. The best // way to avoid any possibility of this leading to a dependence on order of // evaluation is not to embed assignments within expressions. For example, the

// calls is evaluated first (because pop() has side effects).

 // temporary variable for the value. For example: extern std::uint16\_t G(std::uint8\_t) noexcept(false); extern std::uint16\_t Z(std::uint8\_t) noexcept(false);

void F5(std::uint8\_t a) noexcept(false)

void F6(std::uint8\_t a) noexcept(false)

std::int32\_t Pop(std::stack<std::int32\_t>& s)

std::uint16\_t x = G(a) + Z(a);

// could be written as

x += Z(a);

// the stack:

 s.pop(); return ret;

std::uint16\_t x = G(a);

std::int32\_t ret = s.top();

s.push(Pop(s) - Pop(s));

void F7(std::stack<std::int32\_t>& s)

// 5) Nested assignment statements

// following is not recommended:

std::int32\_t y = 4;

// 6) Accessing a volatile

void F8(std::int32\_t& x) noexcept(false)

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

65 of 397

// recommended that volatiles only be accessed in simple assignment statements,

 // The rule addresses the order of evaluation problem with side effects. Note // that there may also be an issue with the number of times a sub-expression is // evaluated, which is not covered by this rule. This can be a problem with // function invocations where the function is implemented as a macro. For // example, consider the following function-like macro and its invocation:

// The definition evaluates the first parameter twice if a > b but only once if

 // order in which side effects occur is undefined, the result of an operation is // otherwise well-defined and is controlled by the structure of the expression. // In the following example, f1 and f2 are floating-point variables; F3, F4

 // The addition operations are, or at least appear to be, performed in the order // determined by the position of the parentheses, i.e. firstly F4 is added to F5 // then secondly F3 is added to give the value of f1. Provided that F3, F4 and // F5 contain no side effects, their values are independent of the order in // which they are evaluated. However, the values assigned to f1 and f2 are not // guaranteed to be the same because floating-point rounding following the

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 5-0-1 The value of an expression shall be the same

• HIC++ v4.0 [\[8\]](#page-300-4): 5.1.2: [Do not rely on the sequence of evaluation within an](http://www.codingstandard.com/rule/5-1-2-do-not-rely-on-the-sequence-of-evaluation-within-an-expression/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// a = b. The macro invocation may thus increment i either once or twice,

 // It should be noted that magnitude-dependent effects, such as those due to // floating-point rounding, are also not addressed by this rule. Although

// such as the following:

volatile std::uint16\_t v;

{

 } 

// ...

// the

// and

**See also**

66 of 397

 // f1 = F3 + ( F4 + F5 ); // f2 = ( F3 + F4 ) + F5;

[expression.](http://www.codingstandard.com/rule/5-1-2-do-not-rely-on-the-sequence-of-evaluation-within-an-expression/)

{

}

 // ... x = v;

void F9(std::uint16\_t& x) noexcept(false)

#define MAX(a, b) (((a) > (b)) ? (a) : (b))

void F10(std::uint32\_t& i, std::uint32\_t j)

std::uint32\_t z = MAX(i++, j);

// depending on the values of i and j.

// F5 denote expressions with floating-point types.

<span id="page-65-0"></span>// addition operations are dependent on the values being added.

under any order of evaluation that the standard permits

• C++ Core Guidelines [\[10\]](#page-300-6): ES.43: [Avoid expressions with undefined order of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es43-avoid-expressions-with-undefined-order-of-evaluation)

• C++ Core Guidelines [\[10\]](#page-300-6): ES.44: [Don't depend on order of evaluation of function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es44-dont-depend-on-order-of-evaluation-of-function-arguments)

• C++ Core Guidelines [\[10\]](#page-300-6): R.13: [Perform at most one explicit resource allocation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r13-perform-at-most-one-explicit-resource-allocation-in-a-single-expression-statement)

**Limited dependence should be placed on C++ operator precedence rules in**

**A cvalue expression shall not be implicitly converted to a different underlying**

**An implicit integral conversion shall not change the signedness of the**

**An implicit integral or floating-point conversion shall not reduce the size of**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M5-0-2 (advisory, implementation, partially automated)**

**Rule M5-0-3 (required, implementation, automated)**

**Rule M5-0-4 (required, implementation, automated)**

**Rule M5-0-5 (required, implementation, automated) There shall be no implicit floating-integral conversions.**

**Rule M5-0-6 (required, implementation, automated)**

[evaluation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es43-avoid-expressions-with-undefined-order-of-evaluation)

[arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es44-dont-depend-on-order-of-evaluation-of-function-arguments)

**expressions.**

**type.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**underlying type.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**the underlying type.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

67 of 397

[in a single expression statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r13-perform-at-most-one-explicit-resource-allocation-in-a-single-expression-statement)

**There shall be no explicit floating-integral conversions of a cvalue**

Note: Standard library functions, i.e. std::floor and std::ceil, return a floating-point data

**An explicit integral or floating-point conversion shall not increase the size of**

**An explicit integral conversion shall not change the signedness of the**

**If the bitwise operators ~and** << **are applied to an operand with an underlying type of unsigned char or unsigned short, the result shall be immediately cast**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>7</sup> std::int8\_t x1 = static\_cast<std::int8\_t>(f); // Compliant, x1 = -4

<sup>9</sup> static\_cast<std::int8\_t>(std::floor(f)); // Compliant, x2 = -5

<sup>11</sup> static\_cast<std::int8\_t>(std::ceil(f)); // Compliant, x3 = -4

**Rule M5-0-8 (required, implementation, automated)**

**Rule M5-0-9 (required, implementation, automated)**

**Rule M5-0-10 (required, implementation, automated)**

**the underlying type of a cvalue expression.**

**underlying type of a cvalue expression.**

**to the underlying type of the operand.**

**Rule M5-0-7 (required, implementation, automated)**

**expression.**

<sup>1</sup> #include <cmath> <sup>2</sup> #include <cstdint>

<sup>4</sup> void Fn() noexcept

<sup>6</sup> float f = -4.5;

<sup>8</sup> std::int8\_t x2 =

<sup>10</sup> std::int8\_t x3 =

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

68 of 397

type:

3

<sup>5</sup> {

<span id="page-67-0"></span><sup>12</sup> }

See MISRA C++ 2008 [\[6\]](#page-300-2)

**The plain char type shall only be used for the storage and use of character**

**Signed char and unsigned char type shall only be used for the storage and**

**The condition of an if-statement and the condition of an iteration statement**

If an expression with type other than bool is used in the condition of an if-statement or iteration-statement, then its result will be implicitly converted to bool. The condition expression shall contain an explicit test (yielding a result of type bool) in order to clarify

Note that if a type defines an explicit conversion to type bool, then it is said to be "contextually converted to bool" (Section 4.0(4) of ISO/IEC 14882:2014 [\[3\]](#page-300-1)) and can be

A condition of the form type-specifier-seq declarator is not required to have type bool. This exception is introduced because alternative mechanisms for achieving the same

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A5-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule M5-0-11 (required, implementation, automated)**

**Rule M5-0-12 (required, implementation, automated)**

**Rule A5-0-2 (required, implementation, automated)**

used as a condition of an if-statement or iteration statement.

**values.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**use of numeric values.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**shall have type bool.**

the intentions of the developer.

effect are cumbersome and error-prone.

**Rationale**

**Exception**

**Example**

<sup>8</sup> {

<sup>12</sup> {

69 of 397

10

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory>

<sup>6</sup> extern bool Fn3();

<sup>4</sup> extern std::int32\_t\* Fn(); <sup>5</sup> extern std::int32\_t Fn2();

<sup>7</sup> void F() noexcept(false)

<sup>9</sup> std::int32\_t\* ptr = nullptr;

<sup>11</sup> while ((ptr = Fn()) != nullptr) // Compliant

if (!uptr) // Compliant - std::unique\_ptr defines an explicit conversion to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

while (std::int32\_t length = Fn2()) // Compliant by exception

// The following is a cumbersome but compliant example

// Code

std::int32\_t\* ptr = Fn();

} while (true); // Compliant

// type bool.

std::unique\_ptr<std::int32\_t> uptr;

while (bool flag = Fn3()) // Compliant

 if (std::int32\_t\* ptr = Fn()) ; // Compliant by exception

 if (bool flag = Fn3()) ; // Compliant

; // Non-compliant

 bool boolean1 = false; bool boolean2 = true;

if (u && (boolean1 <= boolean2))

std::uint8\_t u = 8;

 if (std::int32\_t length = Fn2()) ; // Compliant by exception

if (nullptr == ptr)

}

 do {

{

}

break;

// Code

// Code

// Code

// Code

if (u)

70 of 397

{

}

{

}

{

}

• MISRA C++ 2008 [\[6\]](#page-300-2): 5-0-13 The condition of an if-statement and the condition

**A pointer operand and any pointer resulting from pointer arithmetic using**

Note: The next element beyond the end of an array indicates the end of the array.

**Subtraction between pointers shall only be applied to pointers that address**

>**,** >=**,** <**,** <= **shall not be applied to objects of pointer type, except where**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>64</sup> ; // Non-compliant

<sup>67</sup> ; // Non-compliant

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

71 of 397

**elements of the same array.**

**they point to the same array.**

<sup>66</sup> for (std::int32\_t x = 10; x; --x)

of an iteration statement shall have type bool.

**Rule M5-0-14 (required, implementation, automated)**

**Rule M5-0-15 (required, implementation, automated)**

**Rule M5-0-16 (required, implementation, automated)**

**Rule M5-0-17 (required, implementation, automated)**

**Rule M5-0-18 (required, implementation, automated)**

**Array indexing shall be the only form of pointer arithmetic.**

**that operand shall both address elements of the same array.**

**The first operand of a conditional-operator shall have type bool.**

65

<span id="page-70-0"></span><sup>68</sup> }

**See also**

**The declaration of objects shall contain no more than two levels of pointer**

Use of more than two levels of indirection can seriously impair the ability to understand

**Rule A5-0-3 (required, implementation, automated)**

the behavior of the code, and therefore should be avoided.

// \$Id: A5-0-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**indirection.**

**Rationale**

**Example**

struct S

{

};

{

}

// Explanation of types

// to std::int8\_t.

72 of 397

#include <cstdint>

 S\* ps1; // Compliant S\*\* ps2; // Compliant S\*\*\* ps3; // Non-compliant

using IntPtr = std::int8\_t\*;

 std::int8\_t\* s1; // Compliant std::int8\_t\*\* s2; // Compliant std::int8\_t\*\*\* s3; // Non-compliant

 std::int8\_t\*\* (\*pfunc1)(); // Compliant std::int8\_t\*\* (\*\*pfunc2)(); // Compliant std::int8\_t\*\* (\*\*\*pfunc3)(); // Non-compliant std::int8\_t\*\*\* (\*\*pfunc4)(); // Non-compliant

 void Fn(std::int8\_t\* par1, // Compliant std::int8\_t\*\* par2, // Compliant std::int8\_t\*\*\* par3, // Non-compliant IntPtr\* par4, // Compliant IntPtr\* const\* const par5, // Non-compliant std::int8\_t\* par6[], // Compliant std::int8\_t\*\* par7[]) // Non-compliant

 std::int8\_t\* ptr1; // Compliant std::int8\_t\*\* ptr2; // Compliant std::int8\_t\*\*\* ptr3; // Non-compliant IntPtr\* ptr4; // Compliant IntPtr\* const\* const ptr5 = nullptr; // Non-compliant std::int8\_t\* ptr6[10]; // Compliant std::int8\_t\*\* ptr7[10]; // Compliant

// 1) par1 and ptr1 are of type pointer to std::int8\_t.

// This is three levels and is non-compliant.

 // 2) par2 and ptr2 are of type pointer to pointer to std::int8\_t. // 3) par3 and ptr3 are of type pointer to a pointer to a pointer

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• MISRA C++ 2008 [\[6\]](#page-300-2): 5-0-19 The declaration of objects shall contain no more

**Non-constant operands to a binary bitwise operator shall have the same**

**Bitwise operators shall only be applied to operands of unsigned underlying**

**Literal values shall not be used apart from type initialization, otherwise**

Avoid use of "magic" numbers and strings in expressions in preference to constant variables with meaningful names. Literal values are supposed to be used only in type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>41</sup> // 4) par4 and ptr4 are expanded to a type of pointer to a pointer to

<sup>43</sup> // 5) par5 and ptr5 are expanded to a type of const pointer to a const

<sup>52</sup> // converted to a pointer to the initial element of the array. This is

<span id="page-72-1"></span><sup>55</sup> // 9) ptr7 is of type array of pointer to pointer to std::int8\_t. This

<sup>48</sup> // to a pointer to the initial element of the array. <sup>49</sup> // 7) ptr6 is of type pointer to array of std::int8\_t. <sup>50</sup> // 8) par7 is of type pointer to pointer to pointer to

than two levels of pointer indirection.

**Rule M5-0-20 (required, implementation, automated)**

**Rule M5-0-21 (required, implementation, automated)**

**Rule A5-1-1 (required, implementation, partially automated)**

initialization constructs, e.g. assignments and constructors.

**symbolic names shall be used instead.**

<sup>45</sup> // to a pointer to std::int8\_t. This is three levels and is non-compliant. <sup>46</sup> // 6) par6 is of type pointer to pointer to std::int8\_t because arrays

<sup>42</sup> // std::int8\_t.

<sup>47</sup> // are converted

<sup>56</sup> // is compliant.

**underlying type.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-72-0"></span>**Primary expression**

**See also**

**type.**

**Rationale**

73 of 397

<sup>51</sup> // std::int8\_t because arrays are

<sup>54</sup> // levels and is non-compliant.

<sup>44</sup> // pointer

<sup>53</sup> // three

The use of named constants improves both the readability and maintainability of the

It is allowed to use literal values in combination with logging mechanism.

// \$Id: A5-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 const std::int32\_t maxIterations = 10; // Compliant - assignment const char\* const loopIterStr = "iter "; // Compliant - assignment const char separator = ':'; // Compliant - assignment

std::cout << "iter " << i << ':' << '\n'; // Compliant by exception

std::cout << loopIterStr << i << separator << '\n'; // Compliant

std::cout << "iter " << i << ':' << '\n'; // Compliant by exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

for (std::int32\_t i = 0; i < 10; ++i) // Non-compliant

for (std::int32\_t i = 0; i < maxIterations; ++i) // Compliant

for (std::int32\_t i = 0; i < maxIterations; ++i) // Compliant

throw std::logic\_error("Logic Error"); // Compliant

C() : x(0), y(nullptr) // Compliant - initialization

C(std::int8\_t num, std::int32\_t\* ptr) : x(num), y(ptr) {}

// initialization of exception object

code.

**Exception**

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

 } }

{

}

{

void F2()

// ...

class C

 { }

public:

private:

74 of 397

std::int8\_t x;

 #include <array> #include <cstdint> #include <iostream> #include <stdexcept>

void F1() noexcept

static std::int32\_t\* globalPointer = nullptr; // Compliant - assignment

C c2(0, globalPointer); // Compliant - initialization of C object

std::array<std::int8\_t, 5> arr{{1, 2, 3, 4, 5}}; // Compliant

**Rule A5-1-2 (required, implementation, automated)**

• HIC++ v4.0 [\[8\]](#page-300-4): [5.1.1 Use symbolic names instead of literal values in code.](http://www.codingstandard.com/rule/5-1-1-use-symbolic-names-instead-of-literal-values-in-code/)

Capturing variables explicitly helps document the intention of the author. It also allows for different variables to be explicitly captured by copy or by reference within the lambda

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

It is allowed to implicitly capture variables with non-automatic storage duration.

// \$Id: A5-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Variables shall not be implicitly captured in a lambda expression.**

std::int32\_t F4(std::int32\_t x, std::int32\_t y) noexcept

std::int32\_t ret = F4(2, 5); // Non-compliant

std::int32\_t\* y;

void F3() noexcept

return x + y;

void F5() noexcept

 std::int32\_t x = 2; std::int32\_t y = 5;

ret = F4(x, y); // Compliant

// ...

**See also**

**Rationale**

definition.

**Exception**

**Example**

75 of 397

{

 #include <algorithm> #include <cstdint> #include <vector>

std::uint64\_t sum = 0;

void Fn1(const std::vector<std::int32\_t>& v)

};

{

}

{

}

{

<span id="page-74-0"></span>}

 C c1; // ...

std::for\_each(v.begin(), v.end(), [&](std::int32\_t lhs) {

std::for\_each(v.begin(), v.end(), [&sum](std::int32\_t lhs) {

 sum += lhs; }); // Non-compliant

 sum += lhs; }); // Compliant

 constexpr std::uint8\_t n = 10; static std::int32\_t j = 0;

[\(no default capture\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f54-if-you-capture-this-capture-all-variables-explicitly-no-default-capture)

can be called without any parameters.

include (), even though it is not strictly required.

std::int32\_t array[n]; // Compliant

j += 1; // Compliant by exception

**Rule A5-1-3 (required, implementation, automated)**

• HIC++ v4.0 [\[8\]](#page-300-4): [5.1.4 Do not capture variables implicitly in a lambda.](http://www.codingstandard.com/rule/5-1-4-do-not-capture-variables-implicitly-in-a-lambda)

• C++ Core Guidelines [\[10\]](#page-300-6): F.54: [If you capture this, capture all variables explicitly](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f54-if-you-capture-this-capture-all-variables-explicitly-no-default-capture)

**Parameter list (possibly empty) shall be included in every lambda**

The lambda-declarator is optional in a lambda expression and results in a closure that

To avoid any visual ambiguity with other C++ constructs, it is recommended to explicitly

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A5-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

auto lambda1 = [&i, &j] { ++i, ++j; }; // Non-compliant

sum = 0;

void Fn2()

[n]() {

**See also**

**expression.**

**Rationale**

**Example**

void Fn()

 ++i; ++j;

76 of 397

{

#include <cstdint>

 std::int32\_t i = 0; std::int32\_t j = 0;

}; // Compliant

auto lambda2 = [&i, &j]() {

<span id="page-75-0"></span> }; }

}

{

• HIC++ v4.0 [\[8\]](#page-300-4): [5.1.5 Include a \(possibly empty\) parameter list in every lambda](http://www.codingstandard.com/rule/5-1-5-include-a-possibly-empty-parameter-list-in-every-lambda-expression)

**A lambda expression object shall not outlive any of its reference-captured**

When an object is captured by reference in a lambda, lifetime of the object is not tied

If a lambda object leaves the scope of one of its reference-captured object, the execution of the lambda expression results in an undefined behavior once the

<sup>1</sup> // \$Id: A5-1-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>15</sup> return ([i]() mutable -> std::int32\_t { return ++i; }); // Compliant

• SEI CERT C++ [\[9\]](#page-300-5): [EXP61-CPP. A lambda object must not outlive any of its](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP61-CPP.+A+lambda+object+must+not+outlive+any+of+its+reference+captured+objects)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<sup>20</sup> std::int32\_t i = lambda1(); // Undefined behavior

<sup>22</sup> i = lambda2(); // lambda2() returns 13

[reference captured objects.](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP61-CPP.+A+lambda+object+must+not+outlive+any+of+its+reference+captured+objects)

**Rule A5-1-4 (required, implementation, automated)**

<span id="page-76-0"></span><sup>12</sup> }

**See also**

**objects.**

**Rationale**

**Example**

<sup>5</sup> {

<sup>11</sup> }

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> {

<span id="page-76-1"></span><sup>23</sup> }

<sup>17</sup> void Fn()

**See also**

77 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <functional>

<sup>8</sup> i = 100; <sup>9</sup> return i;

<sup>6</sup> std::int32\_t i = 12;

<sup>10</sup> }); // Non-compliant

<sup>14</sup> std::int32\_t i = 12;

<sup>19</sup> auto lambda1 = F();

<sup>21</sup> auto lambda2 = G();

[expression](http://www.codingstandard.com/rule/5-1-5-include-a-possibly-empty-parameter-list-in-every-lambda-expression)

to the lifetime of the lambda.

reference-captured object is accessed.

<sup>4</sup> std::function<std::int32\_t()> F()

<sup>12</sup> std::function<std::int32\_t()> G()

<sup>7</sup> return ([&i]() -> std::int32\_t {

• C++ Core Guidelines [\[10\]](#page-300-6): F.53: [Avoid capturing by reference in lambdas that will](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f53-avoid-capturing-by-reference-in-lambdas-that-will-be-used-nonlocally-including-returned-stored-on-the-heap-or-passed-to-another-thread) [be used nonlocally, including returned, stored on the heap, or passed to another](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f53-avoid-capturing-by-reference-in-lambdas-that-will-be-used-nonlocally-including-returned-stored-on-the-heap-or-passed-to-another-thread)

**If a lambda expression is used in the same scope in which it has been**

Copying objects captured to lambda by value may be a performance overhead. It is correct to capture objects by reference when using the lambda expression locally only.

It is permitted to capture by copy objects that size is lesser or equal to 16 bytes (i.e.

// \$Id: A5-1-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

// Implementation - size of UDPClient class exceeds 16 bytes

 buffer]() // Non-compliant - it is inefficient to capture // UDPClient and buffer objects by copy in lambda

[&client, &buffer]() // Compliant - be aware that this construct

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A5-1-5 (advisory, implementation, non-automated)**

**defined, the lambda should capture objects by reference.**

[thread.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f53-avoid-capturing-by-reference-in-lambdas-that-will-be-used-nonlocally-including-returned-stored-on-the-heap-or-passed-to-another-thread)

**Rationale**

**Exception**

**Example**

namespace

{

}

{

};

{

{

};

{

};

78 of 397

// Code

auto lambda2 =

// Code

 #include <cstdint> #include <functional>

class UDPClient

void F1() noexcept(false)

auto lambda1 = [client,

std::uint8\_t buffer[bufferMax];

lambda1(); // lambda1 used locally only

// may introduce data races in parallel calls.

UDPClient client;

\* sizeof(std::uint32\_t)).

 constexpr std::int32\_t bufferMax = 1024; constexpr std::int8\_t receiversMax = 10;

 auto lambda3 = [number1, number2]() // Compliant by exception - the size of // std::uint32\_t is 4 bytes (lesser or // equal to the size of a pointer -

[&client]() // Non-compliant - lambda is not used locally, client

<span id="page-78-0"></span>receiver(); // Undefined behavior, client object went out of scope

• C++ Core Guidelines [\[10\]](#page-300-6): [F.52: Prefer capturing by reference in lambdas that](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#Rf-reference-capture)

**Return type of a non-void return type lambda expression should be explicitly**

If a non-void return type lambda expression does not specify its return type, then it may

Note that, while the return type is specified, implicit conversion between type of returned value and return type specified in the lambda expression may occur. This

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[will be used locally, including passed to algorithms captured objects.](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#Rf-reference-capture)

// depending on architecture)

lambda2(); // lambda2 used locally only

lambda3(); // lambda3 used locally only

std::function<void()> receiver;

UDPClient client;

receiver =

// Code

if (currentReceiver < receiversMax)

void F2(std::int8\_t currentReceiver) noexcept(false)

// object will go out of scope

**Rule A5-1-6 (advisory, implementation, automated)**

be confusing which type it returns. It leads to developers confusion.

 std::uint32\_t number1 = 10; std::uint32\_t number2 = 20;

{

};

}

{

{

{

 }; }

// ...

**See also**

**specified.**

problem should not be ignored.

**Rationale**

79 of 397

}

// Code

// \$Id: A5-1-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

}; // Non-compliant - returned type is not specified

"The type of the lambda-expression (which is also the type of the closure object) is a

Each lambda expression has a different unique underlying type, and therefore the type is not to be used as a decltype or typeid argument. It is allowed to use it as a template

unique, unnamed non-union class type [...]" [C++14 Language Standard] [\[3\]](#page-300-1)

// \$Id: A5-1-7.cpp 289815 2017-10-06 11:19:11Z michal.szczepankiewicz \$

if (typeid(lambda1) == typeid(lambda2)) // Non-compliant - types of lambda1

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// and lambda2 are different

 auto lambda1 = []() -> std::int8\_t { return 1; }; auto lambda2 = []() -> std::int8\_t { return 1; };

**Example**

{

<span id="page-79-0"></span>}

 #include <cstdint> void Fn() noexcept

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

80 of 397

 #include <cstdint> #include <functional> #include <vector>

parameter and a function argument.

• none

auto lambda1 = []() -> std::uint8\_t {

 auto x = lambda1(); // Type of x is std::uint8\_t auto y = lambda2(); // What is the type of y?

**Rule A5-1-7 (required, implementation, automated)**

**A lambda shall not be an operand to decltype or typeid.**

std::uint8\_t ret = 0U;

// v.push\_back([]() { return 1; }); // Compilation error, type of pushed

 using lambda3\_t = decltype(lambda3); // Non-compliant - lambda3\_t type can // not be used for lambda expression

// using mylambda\_t = decltype([](){ return 1; }); // Non-compliant -

// lambda3\_t lambda4 = []() { return 2; }; // Conversion error at

if (typeid(f1) == typeid(f2)) // Compliant - types are equal

std::vector<decltype(lambda1)> v; // Non-compliant

// declarations

 std::function<std::int32\_t()> f1 = []() { return 3; }; std::function<std::int32\_t()> f2 = []() { return 3; };

**Rule A5-1-8 (advisory, implementation, automated)**

**Lambda expressions should not be defined inside another lambda**

Defining lambda expressions inside other lambda expressions reduces readability of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A5-1-8.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

// lambda is different than decltype(lambda1)

auto lambda3 = []() { return 2; };

// compilation error

// compile-time

{

<span id="page-80-0"></span>}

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

81 of 397

{

#include <cstdint>

 std::int16\_t x = 0; auto f1 = [&x]() {

template <typename T>

Foo([]() {}); // Compliant

7

10

13

15

<sup>17</sup> }

<sup>19</sup> {

<sup>24</sup> }

<sup>9</sup> f2();

<sup>12</sup> f4();

<sup>16</sup> f1();

<sup>18</sup> void Fn2()

<sup>23</sup> f5();

**See also**

• none

<span id="page-81-0"></span>**Postfix expressions**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**polymorphic types.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

82 of 397

**class by means of dynamic\_cast.**

<sup>14</sup> }; // Non-compliant

<sup>20</sup> auto f5 = []() { <sup>21</sup> // Implementation <sup>22</sup> }; // Compliant

<sup>8</sup> auto f2 = []() {}; // Non-compliant

<sup>11</sup> auto f4 = []() {}; // Non-compliant

**Rule M5-2-1 (required, implementation, automated)**

**Rule M5-2-2 (required, implementation, automated)**

**Rule M5-2-3 (advisory, implementation, automated)**

**Each operand of a logical &&, || shall be a postfix expression.**

**A pointer to a virtual base class shall only be cast to a pointer to a derived**

**Casts from a base class to a derived class should not be performed on**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Note: Type is polymorphic if it declares or inherits at least one virtual function.

Implementations of dynamic\_cast mechanism are unsuitable for use with real-time

If dynamic casting is essential for your program, usage of its custom implementation should be considered. Also, usage of the dynamic\_cast can be replaced with

• C++ Core Guidelines [\[10\]](#page-300-6): [C.146: Use dynamic\\_cast where class hierarchy](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

• Journal of Computing Science and Engineering, Damian Dechev, Rabi Mahapatra, Bjarne Stroustrup: [Practical and Verifiable C++ Dynamic Cast for](http://www.stroustrup.com/fdc_jcse.pdf)

• Software-Practice and Experience, Michael Gibbs and Bjarne Stroustrup: [Fast](http://www.stroustrup.com/fast_dynamic_casting.pdf)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

systems where low memory usage and determined performance are essential.

<sup>1</sup> // \$Id: A5-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A5-2-1 (advisory, implementation, automated)**

**dynamic\_cast should not be used.**

polymorphism, i.e. virtual functions.

<sup>5</sup> virtual void F() noexcept;

<sup>10</sup> void F() noexcept override {}

<sup>19</sup> // Use B class interface

<sup>23</sup> // Use A class interface

[navigation is unavoidable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

[Hard Real-Time Systems.](http://www.stroustrup.com/fdc_jcse.pdf)

[dynamic casting.](http://www.stroustrup.com/fast_dynamic_casting.pdf)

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

<span id="page-82-0"></span><sup>24</sup> } <sup>25</sup> }

**See also**

83 of 397

C-style casts are more dangerous than the C++ named conversion operators. The Cstyle casts are difficult to locate in large programs and the intent of the conversion is

• C-style casts enable most any type to be converted to most any other type without

• C-style cast syntax is difficult to identify for both reviewers and tools. Consequently, both the location of conversion expressions as well as the subsequent analysis of the conversion rationale proves difficult for C-style casts

Thus, C++ introduces casts (const\_cast, dynamic\_cast, reinterpret\_cast, and static\_cast) that address these problems. These casts are not only easy to identify,

but they also explicitly communicate the developer's intent for applying a cast.

<sup>1</sup> // \$Id: A5-2-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>26</sup> C\* a4 = const\_cast<C\*>(&a3); // Compliant - violates another rule <sup>27</sup> E\* d1 = reinterpret\_cast<E\*>(a4); // Compliant - violates another rule <sup>28</sup> D\* d2 = dynamic\_cast<D\*>(a2); // Compliant - violates another rule

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A5-2-2 (required, implementation, automated)**

**Traditional C-style casts shall not be used.**

Traditional C-style casts raise several concerns:

any indication of the reason for the conversion

**Rationale**

not explicit.

**Example**

<sup>3</sup> class C

<sup>5</sup> public:

<sup>11</sup> public:

<sup>19</sup> return 7;

<sup>4</sup> {

<sup>8</sup> };

<sup>10</sup> {

<sup>13</sup> }; <sup>14</sup> class E

<sup>15</sup> { <sup>16</sup> };

<sup>18</sup> {

<sup>20</sup> }

<sup>22</sup> {

<sup>2</sup> #include <cstdint>

<sup>9</sup> class D : public C

<sup>6</sup> explicit C(std::int32\_t) {} <sup>7</sup> virtual void Fn() noexcept {}

<sup>12</sup> void Fn() noexcept override {}

<sup>23</sup> C a1 = C{10}; // Compliant <sup>24</sup> C\* a2 = (C\*)(&a1); // Non-compliant

<sup>17</sup> std::int32\_t G() noexcept

<sup>21</sup> void F() noexcept(false)

<sup>25</sup> const C a3(5);

84 of 397

• MISRA C++ 2008 [\[6\]](#page-300-2): 5-2-4 C-style casts (other than void casts) and functional

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 185 C++ style casts (const\_cast, reinterpret\_cast, and static\_cast) shall be used instead of the traditional C-style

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

<sup>29</sup> std::int16\_t x1 = 20;

<sup>32</sup> std::int32\_t x4 = 10;

<span id="page-84-0"></span><sup>39</sup> }

**See also**

casts.

**Rationale**

**Example**

<sup>4</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>12</sup> };

<sup>14</sup> {

<sup>8</sup> class C

<sup>10</sup> public:

85 of 397

<sup>2</sup> #include <cstdint>

**pointer or reference.**

it may lead to undefined behavior.

<sup>3</sup> void F1(const char\* str) noexcept(false)

qualification shall not be used.

<sup>5</sup> \*(const\_cast<char\*>(str)) =

<sup>11</sup> explicit C(std::int32\_t) {}

<sup>13</sup> void F2() noexcept(false)

<sup>15</sup> C const a1 = C(10);

<sup>16</sup> C\* a2 = const\_cast<C\*>(&a1); // Non-compliant - const qualification removed <sup>17</sup> C\* a3 = (C\*)&a1; // Non-compliant - const qualification removed

<span id="page-85-0"></span><sup>28</sup> (std::int32\_t\*)ptr1; // Non-compliant - volatile qualification removed

• MISRA C++ 2008 [\[6\]](#page-300-2): 5-2-5 A cast shall not remove any const or volatile

**A cast shall not convert a pointer to a function to any other pointer type,**

Use of reinterpret\_cast may violate type safety and cause the program to access a

<sup>7</sup> std::int32\_t\* ptr = reinterpret\_cast<std::int32\_t\*>(&str); // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A5-2-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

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

<sup>18</sup> }

<sup>21</sup> {

<sup>29</sup> }

<sup>20</sup> void F4() noexcept

<sup>27</sup> std::int32\_t\* ptr3 =

See MISRA C++ 2008 [\[6\]](#page-300-2)

<sup>23</sup> // ...

<sup>26</sup> // ...

**See also**

**Rationale**

**Example**

<sup>5</sup> {

<sup>8</sup> }

<sup>10</sup> {

<sup>9</sup> struct A

86 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string> <sup>4</sup> void F1() noexcept

<sup>11</sup> std::int32\_t x; <sup>12</sup> std::int32\_t y;

<sup>6</sup> std::string str = "Hello";

 }; class B

{

};

 { };

 { };

{

}

public:

private:

virtual ~B() {}

std::int32\_t x;

class C : public B

class D : public B

A\* a2 = (A\*)

D d;

**See also**

void F2(A\* ptr) noexcept

std::int32\_t num = 0;

B\* b1 = reinterpret\_cast<B\*>(ptr); // Non-compliant

A\* a1 = reinterpret\_cast<A\*>(num); // Non-compliant

B\* b2 = reinterpret\_cast<B\*>(num); // Non-compliant

// A5-2-2. Cross-cast.

**an object with pointer type.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

87 of 397

Note: Obligation level changed.

num; // Compliant with this rule, but non-compliant with Rule A5-2-2.

C\* c2 = (C\*)&d; // Compliant with this rule, but non-compliant with Rule

converted to an unrelated pointer type, either directly or indirectly.

• C++ Core Guidelines [\[10\]](#page-300-6): [Type.1: Don't use reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-reinterpretcast)

**Rule M5-2-8 (required, implementation, automated)**

**Rule M5-2-9 (required, implementation, automated)**

**A cast shall not convert a pointer type to an integral type.**

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 5-2-7 An object with pointer type shall not be

**An object with integer type or pointer to void type shall not be converted to**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

C\* c1 = reinterpret\_cast<C\*>(&d); // Non-compliant - cross cast

<span id="page-86-0"></span>B\* b3 = &d; // Compliant - class D is a subclass of class B

**The increment (**++**) and decrement (**−−**) operators shall not be mixed with**

**The comma operator, && operator and the || operator shall not be overloaded.**

To avoid undefined behavior, range checks should be coded to ensure that the array

This could be also achieved by accessing an array via subscript operator with constant

Note that this rule applies to C-style arrays and all other containers that access their

Also, note that calculating an address one past the last element of the array is well

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

access via pointer arithmetic or subscript operator is within defined bounds.

<sup>1</sup> // \$Id: A5-2-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>11</sup> array[0]; // Compliant - access with constant literal that

<sup>14</sup> array[12]; // Compliant - access with constant literal that

**Rule M5-2-10 (required, implementation, automated)**

**Rule M5-2-11 (required, implementation, automated)**

**Rule A5-2-5 (required, implementation, automated) An array shall not be accessed beyond its range.**

elements using input index without range-checks.

defined, but dereferencing it is not.

<sup>7</sup> constexpr std::int32\_t arraySize = 16; <sup>8</sup> std::int32\_t array[arraySize]{0};

<sup>12</sup> // is less than ArraySize

<sup>15</sup> // is less than ArraySize

**other operators in an expression.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

indexes only.

**Example**

<sup>6</sup> {

9

 #include <array> #include <cstdint> #include <iostream> void Fn1() noexcept

<sup>10</sup> std::int32\_t elem1 =

<sup>13</sup> std::int32\_t elem2 =

88 of 397

Note: Obligation level changed.

for (std::int32\_t idx = 0; idx < 20; ++idx)

array[idx]; // Non-compliant - access beyond ArraySize

\*(array + shift); // Non-compliant - access beyond ArraySize bounds

array[index]; // Non-compliant - index may exceed the ArraySize bounds

std::int32\_t elem6 = array[index]; // Compliant - range check coded

array[10]; // Compliant - access with constant literal that

 array.at(50); // Compliant - at() method provides a // range check, throwing an exception if

// input exceeds the bounds

array[index]; // Non-compliant - access beyond ArraySize bounds

for (auto&& e : array) // The std::array provides a possibility to iterate

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// over its elements with range-based loop

// bounds, which has 16 elements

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

// Iterate over all elements

// Handle an error

{

}

{

 } }

 try {

}

{

}

{

<span id="page-88-0"></span> } }

89 of 397

{

• HIC++ v4.0 [\[8\]](#page-300-4): [5.2.1 Ensure that pointer or array access is demonstrably within](http://www.codingstandard.com/rule/5-2-1-ensure-that-pointer-or-array-access-is-demonstrably-within-bounds-of-a-valid-object/)

**An identifier with array type passed as a function argument shall not decay**

• C++ Core Guidelines [\[10\]](#page-300-6): C.152: [Never assign a pointer to an array of derived](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c152-never-assign-a-pointer-to-an-array-of-derived-class-objects-to-a-pointer-to-its-base)

• C++ Core Guidelines [\[10\]](#page-300-6): R.2: [In interfaces, use raw pointers to denote](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r2-in-interfaces-use-raw-pointers-to-denote-individual-objects-only)

• C++ Core Guidelines [\[10\]](#page-300-6): I.13: [Do not pass an array as a single pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#i13-do-not-pass-an-array-as-a-single-pointer)

**Each operand of the ! operator, the logical && or the logical || operators**

**The unary minus operator shall not be applied to an expression whose**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**See also**

**to a pointer.**

**See also**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-89-0"></span>**Unary expressions**

**shall have type bool.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

90 of 397

**underlying type is unsigned.**

[bounds of a valid object.](http://www.codingstandard.com/rule/5-2-1-ensure-that-pointer-or-array-access-is-demonstrably-within-bounds-of-a-valid-object/)

**Rule M5-2-12 (required, implementation, automated)**

**Rule M5-3-1 (required, implementation, automated)**

**Rule M5-3-2 (required, implementation, automated)**

**Rule M5-3-3 (required, implementation, automated)**

**The unary & operator shall not be overloaded.**

[class objects to a pointer to its base.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c152-never-assign-a-pointer-to-an-array-of-derived-class-objects-to-a-pointer-to-its-base)

[individual objects \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r2-in-interfaces-use-raw-pointers-to-denote-individual-objects-only)

**Evaluation of the operand to the sizeof operator shall not contain side**

**Evaluation of the operand to the typeid operator shall not contain side**

The operand of typeid operator is evaluated only if it is a function call which returns a

Providing side effects to typeid operator, which takes place only under special

<sup>1</sup> // \$Id: A5-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>20</sup> typeid(SideEffects()); // Non-compliant - sideEffects() function not called <sup>21</sup> typeid(A::F1()); // Non-compliant - A::f1() functions called to determine

&&[, ||, sizeof, typeid or a function passed to condition\\_variable::wait.](http://www.codingstandard.com/rule/5-1-6-do-not-code-side-effects-into-the-right-hand-operands-of-sizeof-typeid-or-a-function-passed-to-condition_variablewait/)

• HIC++ v4.0 [\[8\]](#page-300-4): [5.1.6 Do not code side effects into the right-hand operands of:](http://www.codingstandard.com/rule/5-1-6-do-not-code-side-effects-into-the-right-hand-operands-of-sizeof-typeid-or-a-function-passed-to-condition_variablewait/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M5-3-4 (required, implementation, automated)**

**Rule A5-3-1 (required, implementation, non-automated)**

circumstances, makes the code more difficult to maintain.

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

<sup>23</sup> }

<sup>8</sup> class A

<sup>10</sup> public:

<sup>14</sup> private: <sup>15</sup> static A a;

**See also**

91 of 397

<sup>2</sup> #include <typeinfo>

<sup>5</sup> // Implementation <sup>6</sup> return true;

<sup>12</sup> virtual ~A() {}

<sup>18</sup> void F2() noexcept(false)

<sup>3</sup> bool SideEffects() noexcept

<sup>11</sup> static A& F1() noexcept { return a; }

<sup>22</sup> // the polymorphic type

See MISRA C++ 2008 [\[6\]](#page-300-2)

reference to a polymorphic type.

**The right hand operand of the integer division or remainder operators shall**

The result is undefined if the right hand operand of the integer division or the remainder

<sup>1</sup> // \$Id: A5-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>4</sup> std::int32\_t Division1(std::int32\_t a, std::int32\_t b) noexcept

<sup>6</sup> return (a / b); // Non-compliant - value of b could be zero

<sup>14</sup> return (a / b); // Compliant - value of b checked before division

<sup>18</sup> std::int32\_t x = 20 / 0; // Non-compliant - undefined behavior

<sup>21</sup> 0); // Preconditions check will throw a runtime\_error from

• HIC++ v4.0 [\[8\]](#page-300-4): [5.5.1 Ensure that the right hand operand of the division or](http://www.codingstandard.com/section/5-5-multiplicative-operators/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>23</sup> std::int32\_t remainder = 20 % 0; // Non-compliant - undefined behavior

<sup>8</sup> std::int32\_t Division2(std::int32\_t a, std::int32\_t b)

<sup>19</sup> x = Division1(20, 0); // Undefined behavior

[remainder operators is demonstrably non-zero.](http://www.codingstandard.com/section/5-5-multiplicative-operators/)

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.105: Don't divide by zero.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-zeroaes105-dont-divide-by-zero)

<sup>22</sup> // division2() function

<sup>12</sup> throw std::runtime\_error("Division by zero error");

<span id="page-91-0"></span>**Multiplicative operators**

**not be equal to zero.**

**Rationale**

**Example**

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> {

<sup>13</sup> }

<sup>16</sup> double Fn()

**See also**

<span id="page-91-1"></span>**Shift operators**

92 of 397

<sup>20</sup> x = Division2(20,

<sup>15</sup> }

<sup>17</sup> {

<sup>24</sup> }

operator is zero.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>10</sup> if (b == 0)

**Rule A5-5-1 (required, implementation, automated)**

**The right hand operand of a shift operator shall lie between zero and one less than the width in bits of the underlying type of the left hand operand.**

**A pointer to member virtual function shall only be tested for equality with**

The result of equality comparison between pointer to member virtual function and anything other than null-pointer-constant (i.e. nullptr, see: [A4-10-1\)](#page-61-0) is unspecified.

• HIC++ v4.0 [\[8\]](#page-300-4): [5.7.2 Ensure that a pointer to member that is a virtual function is](http://www.codingstandard.com/rule/5-7-2-ensure-that-a-pointer-to-member-that-is-a-virtual-function-is-only-compared-with-nullptr/)

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 97.1 Neither operand of an equality operator

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

(== or !=) shall be a pointer to a virtual member function.

<sup>1</sup> // \$Id: A5-10-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule M5-8-1 (required, implementation, partially automated)**

**Rule A5-10-1 (required, implementation, automated)**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**null-pointer-constant.**

<sup>5</sup> virtual ~A() = default; <sup>6</sup> void F1() noexcept {} <sup>7</sup> void F2() noexcept {}

<sup>8</sup> virtual void F3() noexcept {}

 bool b1 = (&A::F1 == &A::F2); // Compliant bool b2 = (&A::F1 == nullptr); // Compliant bool b3 = (&A::F3 == nullptr); // Compliant bool b4 = (&A::F3 != nullptr); // Compliant bool b5 = (&A::F3 == &A::F1); // Non-compliant

[only compared \(==\) with nullptr.](http://www.codingstandard.com/rule/5-7-2-ensure-that-a-pointer-to-member-that-is-a-virtual-function-is-only-compared-with-nullptr/)

<span id="page-92-0"></span>**Equality operators**

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>11</sup> void Fn()

**See also**

93 of 397

<sup>3</sup> {

<sup>9</sup> }; 10

<sup>12</sup> {

<sup>18</sup> }

**The right hand operand of a logical &&, || operators shall not contain side**

**The ternary conditional operator shall not be used as a sub-expression.**

operators makes the code less readable and more difficult to maintain.

<sup>1</sup> // \$Id: A5-16-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>12</sup> x + (i == 0 ? (x >= 0 ? x : -x) : i); // Non-compliant - nested <sup>13</sup> // conditional operator

<sup>19</sup> : (j > 0 ? j : 0)); // Non-compliant - nested conditional operator

• HIC++ v4.0 [\[8\]](#page-300-4): [5.8.1 Do not use the conditional operator \(?:\) as a sub-](http://www.codingstandard.com/rule/5-8-1-do-not-use-the-conditional-operator-as-a-sub-expression/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> // and used as a <sup>15</sup> // sub-expression

Using the result of the ternary conditional operator as an operand or nesting conditional

**Rule M5-14-1 (required, implementation, automated)**

**Rule A5-16-1 (required, implementation, automated)**

<span id="page-93-0"></span>**Logical AND operator**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-93-1"></span>**Conditional operator**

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

94 of 397

<sup>3</sup> constexpr bool Fn1(std::int32\_t x)

<sup>5</sup> return (x > 0); // Compliant

<sup>7</sup> std::int32\_t Fn2(std::int32\_t x)

<sup>18</sup> ? (j > 0 ? i + j : i)

[expression.](http://www.codingstandard.com/rule/5-8-1-do-not-use-the-conditional-operator-as-a-sub-expression/)

<sup>9</sup> std::int32\_t i = (x >= 0 ? x : 0); // Compliant

**The semantic equivalence between a binary operator and its assignment**

**Evaluation of constant unsigned integer expressions shall not lead to wrap-**

It is allowed that a condition of the form type-specifier-seq declarator uses an assignment operator. This exception is introduced because alternative mechanisms

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-94-0"></span>**Assignment and compound assignment operation**

**operator form shall be preserved.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-94-2"></span>**Constant expression**

See MISRA C++ 2008 [\[6\]](#page-300-2)

Note: Obligation level changed

Note: This rule applies to bit-fields, too.

**around.**

<span id="page-94-3"></span>**Statements**

**Exception**

95 of 397

<span id="page-94-4"></span>**Expression statement**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-94-1"></span>**Comma operator**

**Rule M5-17-1 (required, implementation, non-automated)**

**Rule M5-18-1 (required, implementation, automated)**

**Rule M5-19-1 (required, implementation, automated)**

**Rule M6-2-1 (required, implementation, automated)**

**Assignment operators shall not be used in sub-expressions.**

for achieving the same effect are cumbersome and error-prone.

**The comma operator shall not be used.**

**Floating-point expressions shall not be directly or indirectly tested for**

**Before preprocessing, a null statement shall only occur on a line by itself; it may be followed by a comment, provided that the first character following**

**The statement forming the body of a switch, while, do ... while or for**

**An if ( condition ) construct shall be followed by a compound statement. The else keyword shall be followed by either a compound statement, or another**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M6-2-2 (required, implementation, partially automated)**

**Rule M6-2-3 (required, implementation, automated)**

**Rule M6-3-1 (required, implementation, automated)**

**Rule M6-4-1 (required, implementation, automated)**

**Rule M6-4-2 (required, implementation, automated)**

**Rule M6-4-3 (required, implementation, automated)**

**A switch statement shall be a well-formed switch statement.**

**All if ... else if constructs shall be terminated with an else clause.**

**statement shall be a compound statement.**

**the null statement is a white-space character.**

**equality or inequality.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-95-1"></span>**Selection statements**

**if statement.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

96 of 397

<span id="page-95-0"></span>**Compound statement or block**

**A switch-label shall only be used when the most closely-enclosing**

**An unconditional throw or break statement shall terminate every non-empty**

Note: "'The condition shall be of integral type, enumeration type, or class type. If of class type, the condition is contextually implicitly converted (Clause 4) to an integral or

**A switch statement shall have at least two case-clauses, distinct from the**

A switch statement constructed with less than two case-clauses can be expressed as

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

enumeration type."' [C++14 Language Standard, 6.4.2 The switch statement]

**Rule M6-4-4 (required, implementation, automated)**

**Rule M6-4-5 (required, implementation, automated)**

**Rule M6-4-6 (required, implementation, automated)**

**Rule M6-4-7 (required, implementation, automated)**

**Rule A6-4-1 (required, implementation, automated)**

Note that a switch statement with no case-clauses is redundant.

<sup>1</sup> // \$Id: A6-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**The final clause of a switch statement shall be the default-clause.**

**The condition of a switch statement shall not have bool type.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**default label.**

an if statement more naturally.

<sup>3</sup> void F1(std::uint8\_t choice) noexcept

**Rationale**

**Example**

97 of 397

<sup>4</sup> {

<sup>2</sup> #include <cstdint>

<sup>5</sup> switch (choice)

**switch-clause.**

**compound statement is the body of a switch statement.**

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 6-4-8 Every switch statement shall have at least one

• HIC++ v4.0 [\[8\]](#page-300-4): [6.1.4 Ensure that a switch statement has at least two case labels,](http://www.codingstandard.com/rule/6-1-4-ensure-that-a-switch-statement-has-at-least-two-case-labels-distinct-from-the-default-label/)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

} // Non-compliant, the switch statement is redundant

if (choice == 0) // Compliant, an equivalent if statement

void F2(std::uint8\_t choice) noexcept

} // Non-compliant, only 1 case-clause

{

}

{

{

 } else {

}

{

}

{

 default: break;

switch (choice)

 case 0: // ... break;

 default: // ... break;

// ...

// ...

switch (choice)

 case 0: // ... break;

 case 1: // ... break;

 default: // ... break; } // Compliant

**See also**

98 of 397

case-clause.

[distinct from the default label.](http://www.codingstandard.com/rule/6-1-4-ensure-that-a-switch-statement-has-at-least-two-case-labels-distinct-from-the-default-label/)

// ...

**A for-loop that loops through all elements of the container and does not use**

A for-loop that simply loops through all elements of the container and does not use its loop-counter is equivalent to a range-based for statement that reduces the amount of

// \$Id: A6-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

std::uint32\_t array[arraySize] = {0, 1, 2, 3, 4, 5, 6};

for (std::int8\_t idx = 0; idx < arraySize / 2;

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Compliant

++idx) // Compliant - for does not loop though all elements

for (std::uint32\_t\* iter = std::begin(array); iter != std::end(array);

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Non-compliant

array) // Compliant - equivalent to non-compliant loops above

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A6-5-1 (required, implementation, automated)**

**its loop-counter shall not be used.**

code to maintain correct loop semantics.

constexpr std::int8\_t arraySize = 7;

<span id="page-98-0"></span>**Iteration statements**

**Rationale**

**Example**

{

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

// ...

// ...

// ...

// ...

99 of 397

 #include <cstdint> #include <iterator> void Fn() noexcept

array[idx] = idx;

++iter) // Non-compliant

for (std::uint32\_t value :

• HIC++ v4.0 [\[8\]](#page-300-4): [6.2.1 Implement a loop that only uses element values as a range-](http://www.codingstandard.com/rule/6-2-1-implement-a-loop-that-only-uses-element-values-as-a-range-based-loop/)

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.71: Prefer a range-for-statement to a for-statement](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

**A for loop shall contain a single loop-counter which shall not have floating-**

A for loop without a loop-counter is simply a while loop. If this is the desired behavior,

Floating types, as they should not be tested for equality/inequality, are not to be used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A6-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>37</sup> for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Compliant

**Rule A6-5-2 (required, implementation, automated)**

<sup>38</sup> {

<sup>40</sup> {

<span id="page-99-0"></span><sup>42</sup> } <sup>43</sup> } <sup>44</sup> }

**See also**

<sup>41</sup> // ...

<sup>39</sup> if ((idx % 2) == 0)

[based loop.](http://www.codingstandard.com/rule/6-2-1-implement-a-loop-that-only-uses-element-values-as-a-range-based-loop/)

**point type.**

as loop-counters.

<sup>2</sup> #include <cstdint>

<sup>10</sup> void Fn() noexcept

<sup>12</sup> std::int32\_t y = 0;

**Rationale**

**Example**

<sup>3</sup> namespace

<sup>4</sup> {

<sup>9</sup> }

<sup>11</sup> {

<sup>16</sup> {

<sup>18</sup> }

<sup>17</sup> // ...

100 of 397

13

19

[when there is a choice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

then a while loop is more appropriate.

<sup>5</sup> constexpr std::int32\_t xlimit = 20; <sup>6</sup> constexpr std::int32\_t ylimit = 15; <sup>7</sup> constexpr float zlimit = 2.5F;

<sup>8</sup> constexpr std::int32\_t ilimit = 100;

<sup>20</sup> for (float z = 0.0F; z != zlimit;

<sup>14</sup> for (std::int32\_t x = 0; x < xlimit && y < ylimit; <sup>15</sup> x++, y++) // Non-compliant, two loop-counters

<sup>26</sup> for (float z = 0.0F; z < zlimit; z += 0.1F) // Non-compliant, float with <

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 6-5-1 A for loop shall contain a single loop-counter

• C++ Core Guidelines [\[10\]](#page-300-6): ES.72: [Prefer a for-statement to a while-statement](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es72-prefer-a-for-statement-to-a-while-statement-when-there-is-an-obvious-loop-variable)

**If loop-counter is not modified by** −− **or** ++**, then, within condition, the loop-**

**The loop-counter shall not be modified within condition or statement.**

**The loop-counter shall be modified by one of:** −−**,** ++**,** − = n**, or** + = n**;**

Note: "n remains constant for the duration of the loop" means that "n" can be either a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>21</sup> z += 0.1F) // Non-compliant, float with !=

<sup>31</sup> for (std::int32\_t i = 0; i < ilimit; ++i) // Compliant

which shall not have floating type.

[when there is an obvious loop variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es72-prefer-a-for-statement-to-a-while-statement-when-there-is-an-obvious-loop-variable)

**Rule M6-5-2 (required, implementation, automated)**

**Rule M6-5-3 (required, implementation, automated)**

**Rule M6-5-4 (required, implementation, automated)**

**where** n **remains constant for the duration of the loop.**

**counter shall only be used as an operand to** <=**,** <**,** > **or** >=**.**

<sup>22</sup> {

<sup>24</sup> }

<sup>27</sup> {

<sup>29</sup> }

<sup>32</sup> {

<span id="page-100-0"></span><sup>34</sup> } <sup>35</sup> }

25

30

<sup>23</sup> // ...

<sup>28</sup> // ...

<sup>33</sup> // ...

**See also**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

101 of 397

literal, a constant or constexpr value.

**A loop-control-variable other than the loop-counter shall not be modified**

**A loop-control-variable other than the loop-counter which is modified in**

Do-statements are bug-prone, as the termination condition is checked at the end and

A do-statement may be used in a function-like macro to ensure that its invocation behaves like an expression statement consisting of a function call (see http://c-

Note: Rule [A16-0-1](#page-259-1) forbids function-like macros. This exception is kept in case rule

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M6-5-5 (required, implementation, automated)**

**Rule M6-5-6 (required, implementation, automated)**

**Rule A6-5-3 (advisory, implementation, automated)**

<sup>1</sup> // \$Id: A6-5-3.cpp 291350 2017-10-17 14:31:34Z jan.babst \$

**within condition or expression.**

**statement shall have type bool.**

**Do statements should not be used.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

**Exception**

**Example**

<sup>3</sup> #include <cstdint>

<sup>12</sup> } while (0)

<sup>14</sup> // Non-compliant

102 of 397

<sup>5</sup> // Compliant by exception

<sup>15</sup> #define SWAP2(a, b) \ <sup>16</sup> decltype(a) tmp = (a); \

 #define SWAP(a, b) \ <sup>7</sup> do \ <sup>8</sup> { \ decltype(a) tmp = (a); \ (a) = (b); \ (b) = tmp; \

2

4

13

can be overlooked.

faq.com/cpp/multistmt.html).

[A16-0-1](#page-259-1) is disabled in a project.

// Does not compile, because only the first line is used in the body of the

Using goto statement significantly complicates the logic, makes the code difficult to read and maintain, and may lead to incorrect resources releases or memory leaks.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A6-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 // if-statement. In other cases this may even cause a run-time error. // The expansion contain two semicolons in a row, which may be flagged by

• C++ Core Guidelines [\[10\]](#page-300-6): ES.75: [Avoid do-statements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#es75-avoid-do-statements)

**Rule A6-6-1 (required, implementation, automated)**

**The goto statement shall not be used.**

constexpr std::int32\_t loopLimit = 100;

void F1(std::int32\_t n) noexcept

(a) = (b); \

(b) = tmp;

int main(void)

 if (a > 12) SWAP(a, b);

 // if (a > 12) // SWAP2(a, b);

 // Expands to: // if (a > 12)

 // (a) = (b); // (b) = tmp;;

return 0;

**See also**

**Rationale**

**Example**

namespace

103 of 397

{

}

#include <cstdint>

<span id="page-102-0"></span>**Jump statements**

// compiler warnings.

// decltype(a) tmp = (a);

 uint8\_t a = 24; uint8\_t b = 12;

}

{

// goto exit; // Non-compliant - jumping to exit from here crosses ptr

// pointer initialization, compilation

std::int32\_t\* ptr = new std::int32\_t(n);

{

{

}

 // ... exit:

}

{

}

{

<span id="page-103-0"></span>}

{

{

{

{

 } } } }

loop\_break:; // ...

**See also**

104 of 397

// ...

if (n < 0)

// error

delete ptr;

// ...

// ...

void F2() noexcept

void F3() noexcept

goto error; // Non-compliant

error:; // Error handling and cleanup

if ((i == j) && (j == k))

for (std::int32\_t i = 0; i < loopLimit; ++i)

for (std::int32\_t j = 0; j < loopLimit; ++j)

for (std::int32\_t k = 0; k < loopLimit; ++k)

goto loop\_break; // Non-compliant

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.76: Avoid goto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-goto)

[function and goto exit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rnr-goto-exit)

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 189 The goto statement shall not be used.

• C++ Core Guidelines [\[10\]](#page-300-6): [NR.6: Don't: Place all cleanup actions at the end of a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rnr-goto-exit)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Any label referenced by a goto statement shall be declared in the same block,**

**The goto statement shall jump to a label declared later in the same function**

**The continue statement shall only be used within a well-formed for loop.**

**Constexpr or const specifiers shall be used for immutable data declaration.**

If data is declared to be const or constexpr then its value can not be changed by

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

mistake. Also, such declaration can offer the compiler optimization opportunities.

Note that the constexpr specifier in an object declaration implies const as well.

<sup>1</sup> //% \$Id: A7-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> 5; // Non-compliant - x3 is not modified but not declared as

**Rule M6-6-1 (required, implementation, automated)**

**Rule M6-6-2 (required, implementation, automated)**

**Rule M6-6-3 (required, implementation, automated)**

**Rule A7-1-1 (required, implementation, automated)**

<sup>6</sup> const std::int16\_t x1 = 5; // Compliant <sup>7</sup> constexpr std::int16\_t x2 = 5; // Compliant

<sup>10</sup> // constant (const or constexpr)

**or in a block enclosing the goto statement.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-104-0"></span>**Declaration**

<span id="page-104-1"></span>**Specifiers**

**Rationale**

**Example**

<sup>4</sup> void Fn()

105 of 397

<sup>5</sup> {

<span id="page-104-2"></span><sup>11</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <limits>

<sup>8</sup> std::int16\_t x3 =

**body.**

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.25: Declare objects const or constexpr unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

• C++ Core Guidelines [\[10\]](#page-300-6): Con.4: [Use const to define objects with values that do](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con4-use-const-to-define-objects-with-values-that-do-not-change-after-construction)

**The constexpr specifier shall be used for values that can be determined at**

The constexpr specifier declares that it is possible to evaluate the value of the function or variable at compile time, e.g. integral type overflow/underflow, configuration options or some physical constants. The compile-time evaluation can have no side effects so

Note that the constexpr specifier in an object declaration implies const, and when used

Note also that since 2014 C++ Language Standard constexpr specifier in member function declaration no longer implicitly implies that the member function is const.

<sup>1</sup> //% \$Id: A7-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>15</sup> constexpr std::int16\_t i1 = 20; // Compliant, evaluated at compile-time <sup>16</sup> const std::int16\_t i2 = 20; // Non-compliant, possible run-time evaluation

<sup>21</sup> // static\_assert(threeSquare == 9, "pow1(3) did not succeed."); // Value

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>8</sup> std::int32\_t number) // Possible compile-time computing <sup>9</sup> // because of constexpr specifier

<sup>18</sup> Pow1(2); // Non-compliant, possible run-time evaluation

<sup>20</sup> Pow1(3); // Non-compliant, possible run-time evaluation

• C++ Core Guidelines [\[10\]](#page-300-6): Con.1: [By default, make objects immutable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con1-by-default-make-objects-immutable)

**See also**

**compile time.**

**Rationale**

**Example**

<sup>4</sup> {

<sup>6</sup> }

<sup>10</sup> {

<sup>12</sup> }

<sup>14</sup> {

<sup>13</sup> void Fn()

106 of 397

<sup>2</sup> #include <cstdint>

[want to modify its value later on.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

[not change after construction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con4-use-const-to-define-objects-with-values-that-do-not-change-after-construction)

it is more reliable than const expressions.

in a function declaration it implies inline.

<sup>3</sup> std::int32\_t Pow1(std::int32\_t number)

<sup>5</sup> return (number \* number);

<sup>7</sup> constexpr std::int32\_t Pow2(

<sup>11</sup> return (number \* number);

<sup>17</sup> std::int32\_t twoSquare =

<sup>19</sup> const std::int32\_t threeSquare =

<sup>22</sup> // can not be static\_assert-ed

**Rule A7-1-2 (required, implementation, automated)**

<sup>23</sup> constexpr std::int32\_t fiveSquare =

<sup>28</sup> // constexpr std::int32\_t int32Max =

<sup>30</sup> // Compliant - compilation error due to

<sup>31</sup> // compile-time evaluation (integer overflow)

<sup>40</sup> // to be static members, compilation error

**Rule M7-1-2 (required, implementation, automated)**

**Rule A7-1-3 (required, implementation, automated)**

<sup>42</sup> constexpr A() = default; // Compliant

[at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**typedef or a using name.**

<sup>25</sup> static\_assert(fiveSquare == 25,

<sup>32</sup> }

<sup>34</sup> {

38

41

<span id="page-106-0"></span><sup>43</sup> };

**See also**

**See also**

**Rationale**

**Example**

107 of 397

to.

[consts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con3-by-default-pass-pointers-and-references-to-consts)

<sup>33</sup> class A

<sup>35</sup> public:

<sup>24</sup> Pow2(5); // Compliant, evaluated at compile time

<sup>29</sup> // std::numeric\_limits<std::int32\_t>::max() + 1; //

<sup>26</sup> "pow2(5) did not succeed."); // Compliant, constexpr <sup>27</sup> // evaluated at compile time

<sup>36</sup> static constexpr double pi = 3.14159265; // Compliant - value of PI can be <sup>37</sup> // determined in compile time

• C++ Core Guidelines [\[10\]](#page-300-6): [Con.5: Use constexpr for values that can be computed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

**A pointer or reference parameter in a function shall be declared as pointer to**

• C++ Core Guidelines [\[10\]](#page-300-6): Con.3: [By default, pass pointers and references to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con3-by-default-pass-pointers-and-references-to-consts)

**CV-qualifiers shall be placed on the right hand side of the type that is a**

If the type is a typedef or a using name, placing const or volatile qualifier on the left hand side may result in confusion over what part of the type the qualification applies

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**const or reference to const if the corresponding object is not modified.**

<sup>39</sup> // constexpr double e = 2.71828182; // Non-compliant - constexprs need

// \$Id: A7-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

&value1; // Non-compliant - deduced type is std::int32\_t\*

// ptr1 = &value2; // Compilation error, ptr1 is read-only variable

// ptr2 = &value2; // Compilation error, ptr2 is read-only variable

// ptr3 = &value2; // Compilation error, ptr3 is read-only variable

const ConstIntPtr ptr5 = &value1; // Non-compliant, type is const

<span id="page-107-0"></span>&value1; // Compliant - type is const std::int32\_t\* const

ConstIntPtr ptr4 = &value1; // Compliant - type is const std::int32\_t\*

// std::int32\_t\* const, not const const

• HIC++ v4.0 [\[8\]](#page-300-4): [7.1.4 Place CV-qualifiers on the right hand side of the type they](http://www.codingstandard.com/rule/7-1-4-place-cv-qualifiers-on-the-right-hand-side-of-the-type-they-apply-to/)

This feature was deprecated in the 2011 C++ Language Standard [\[2\]](#page-300-10) and may be

Moreover, most compilers ignore register specifier and perform their own register

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

IntConstPtr ptr3 = &value1; // Compliant - type is std::int32\_t\* const, no

&value1; // Compliant - deduced type is std::int32\_t\* const

// additional qualifiers needed

// std::int32\_t\*

**Rule A7-1-4 (required, implementation, automated)**

**The register keyword shall not be used.**

#include <cstdint>

{

}

**See also**

**Rationale**

assignments.

108 of 397

[apply to](http://www.codingstandard.com/rule/7-1-4-place-cv-qualifiers-on-the-right-hand-side-of-the-type-they-apply-to/)

using IntPtr = std::int32\_t\*;

 std::int32\_t value1 = 10; std::int32\_t value2 = 20;

const IntPtr ptr1 =

IntPtr const ptr2 =

ConstIntPtr const ptr6 =

withdrawn in a later version.

 using IntConstPtr = std::int32\_t\* const; using ConstIntPtr = const std::int32\_t\*;

void Fn(const std::uint8\_t& input) // Compliant

// const, not const std::int32\_t\*

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 140 The register storage class specifier shall

**The auto specifier shall not be used apart from following cases: (1) to declare that a variable has the same type as return type of a function call, (2) to declare that a variable has the same type as initializer of non-fundamental type, (3) to declare parameters of a generic lambda expression, (4) to declare**

Using the auto specifier may lead to unexpected type deduction results, and therefore to developers confusion. In most cases using the auto specifier makes the code less

1. When declaring a variable that is initialized with a function call or initializer of non-fundamental type. Using the auto specifier for implicit type deduction in such cases will ensure that no unexpected implicit conversions will occur. In such case,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A7-1-4.cpp 289448 2017-10-04 11:11:03Z michal.szczepankiewicz \$

<sup>3</sup> std::int32\_t F1(register std::int16\_t number) noexcept // Non-compliant

**Example**

<sup>4</sup> {

<sup>6</sup> }

<sup>8</sup> {

<sup>12</sup> }

<span id="page-108-0"></span><sup>11</sup> // ...

**See also**

**Rationale**

readable.

**Example**

109 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector>

not be used.

<sup>2</sup> #include <cstdint>

<sup>5</sup> return ((number \* number) + number);

<sup>7</sup> void F2(std::int16\_t number) noexcept // Compliant

<sup>9</sup> register std::int8\_t x = 10; // Non-compliant <sup>10</sup> std::int32\_t result = F1(number); // Compliant

• HIC++ v4.0 [\[8\]](#page-300-4): [1.3.2 Do not use the register keyword](http://www.codingstandard.com/rule/1-3-2-do-not-use-the-register-keyword/)

**Rule A7-1-5 (required, implementation, automated)**

**a function template using trailing return type syntax.**

Note that it is allowed to use the auto specifier in following cases:

explicit type declaration would not aid readability of the code.

2. When declaring a generic lambda expression with auto parameters

3. When declaring a function template using trailing return type syntax

<sup>1</sup> // \$Id: A7-1-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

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

auto B<T>::Fn(T t) -> T // Compliant with case (4)

auto x4 = v.size(); // Compliant with case (1) - x4 is of size\_t type that

 { };

{

}

{

}

{

}

{

};

{

<span id="page-109-0"></span>}

class B

 public: T Fn(T t);

 // ... return t;

**See also**

110 of 397

class A

void F1() noexcept

return 5U;

void F2() noexcept

return (t + u);

template <typename T>

template <typename T>

// expression type

return (x + y);

template <typename T, typename U>

std::vector<std::int32\_t> v;

auto a = A{}; // Compliant with case (2)

// std::uint16\_t type

auto lambda1 = []() -> std::uint16\_t {

• HIC++ v4.0 [\[8\]](#page-300-4): [7.1.8 Use auto id = expr when declaring a variable to have the](http://www.codingstandard.com/rule/7-1-8-use-auto-id-expr-when-declaring-a-variable-to-have-the-same-type-as-its-initializer-function-call/)

• Google C++ Style Guide [\[11\]](#page-300-7): [Use auto to avoid type names that are noisy,](https://google.github.io/styleguide/cppguide.html#auto)

The typedef specifier can not be easily used for defining alias templates. Also, the

For defining aliases, as well as template aliases, it is recommended to use the using

Note that active issues related to the using syntax are listed below, in the "See also"

[same type as its initializer function call.](http://www.codingstandard.com/rule/7-1-8-use-auto-id-expr-when-declaring-a-variable-to-have-the-same-type-as-its-initializer-function-call/)

**Rule A7-1-6 (required, implementation, automated)**

<sup>1</sup> // \$Id: A7-1-6.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>5</sup> typedef std::int32\_t (\*fPointer1)(std::int32\_t); // Non-compliant

<sup>10</sup> // typedef std::int32\_t (\*fPointer3)(T); // Non-compliant - compilation error

• C++ Core Guidelines [\[10\]](#page-300-6): [T.43: Prefer using over typedef for defining aliases](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#t43-prefer-using-over-typedef-for-defining-aliases)

• C++ Standard Core Language Active Issues, Revision 96 [\[17\]](#page-300-11): [1554. Access and](http://www.open-std.org/jtc1/sc22/wg21/docs/cwg_active.html#1554)

• C++ Standard Core Language Defect Reports and Accepted Issues, Revision 96

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[\[17\]](#page-300-11): [1558. Unused arguments in alias template specializations.](http://open-std.org/JTC1/SC22/WG21/docs/cwg_defects.html#1558)

<sup>7</sup> using fPointer2 = std::int32\_t (\*)(std::int32\_t); // Compliant

<sup>13</sup> using fPointer3 = std::int32\_t (\*)(T); // Compliant

• C++ Core Guidelines [\[10\]](#page-300-6): [Use auto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#S-unclassified)

**The typedef specifier shall not be used.**

typedef syntax makes the code less readable.

[obvious, or unimportant.](https://google.github.io/styleguide/cppguide.html#auto)

syntax instead of the typedef.

**Rationale**

section.

**Example**

4

6

8

11

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <type\_traits>

<sup>9</sup> // template<typename T>

<span id="page-110-0"></span><sup>12</sup> template <typename T>

[alias templates.](http://www.open-std.org/jtc1/sc22/wg21/docs/cwg_active.html#1554)

**See also**

111 of 397

**Each expression statement and identifier declaration shall be placed on a**

Declaring an identifier on a separate line makes the identifier declaration easier to find and the source code more readable. Also, combining objects, references and pointers declarations with assignments and function calls on the same line may become

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

It is permitted to declare identifiers in initialization statement of a for loop.

// \$Id: A7-1-7.cpp 292454 2017-10-23 13:14:23Z michal.szczepankiewicz \$

 typedef std::int32\_t\* ptr; // Compliant typedef std::int32\_t \*pointer, value; // Non-compliant

 std::int32\_t x = 0; // Compliant std::int32\_t y = 7, \*p1 = nullptr; // Non-compliant std::int32\_t const \*p2, z = 1; // Non-compliant

std::vector<std::int32\_t> v{1, 2, 3, 4, 5};

++iter) // Compliant by exception

std::int32\_t y{15}; // Non-compliant

for (std::int32\_t i{0}; i < 100; ++i)

for (auto iter{v.begin()}, end{v.end()}; iter != end;

**Rule A7-1-7 (required, implementation, automated)**

**separate line.**

**Rationale**

confusing.

**Exception**

**Example**

{

 } 

{

{

 } } 

x++;

{

}

112 of 397

{

void Fn2()

// ...

void Fn3() noexcept

std::int32\_t x{5};

++y; // Non-compliant

Fn2(); // Compliant

 #include <cstdint> #include <vector>

void Fn1() noexcept

• HIC++ v4.0 [\[8\]](#page-300-4): [7.1.1 Declare each identifier on a separate line in a separate](http://www.codingstandard.com/rule/7-1-1-declare-each-identifier-on-a-separate-line-in-a-separate-declaration/)

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 42 Each expression-statement will be on a

• C++ Core Guidelines [\[10\]](#page-300-6): [NL.20: Don't place two statements on the same line.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-stmt)

• C++ Core Guidelines [\[10\]](#page-300-6): C.7: [Don't define a class or enum and declare a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c7-dont-define-a-class-or-enum-and-declare-a-variable-of-its-type-in-the-same-statement)

**A non-type specifier shall be placed before a type specifier in a declaration.**

Placing a non-type specifier, i.e. typedef, friend, constexpr, register, static, extern, thread\_local, mutable, inline, virtual, explicit, before type specifiers makes the source

• HIC++ v4.0 [\[8\]](#page-300-4): [7.1.3 Do not place type specifiers before non-type specifiers in a](http://www.codingstandard.com/rule/7-1-3-do-not-place-type-specifiers-before-non-type-specifiers-in-a-declaration/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A7-1-8.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<span id="page-112-1"></span><sup>35</sup> }

**See also**

**Rationale**

**Example**

3

6

<sup>8</sup> {

<sup>16</sup> };

<sup>7</sup> class C

<sup>9</sup> public:

<sup>13</sup> private:

**See also**

113 of 397

[declaration.](http://www.codingstandard.com/rule/7-1-3-do-not-place-type-specifiers-before-non-type-specifiers-in-a-declaration/)

<span id="page-112-0"></span>**Enumeration declaration**

code more readable.

<sup>4</sup> typedef std::int32\_t int1; // Compliant <sup>5</sup> std::int32\_t typedef int2; // Non-compliant

<sup>10</sup> virtual inline void F1(); // Compliant <sup>11</sup> inline virtual void F2(); // Compliant <sup>12</sup> void virtual inline F3(); // Non-compliant

<sup>14</sup> std::int32\_t mutable x; // Non-compliant <sup>15</sup> mutable std::int32\_t y; // Compliant

<sup>2</sup> #include <cstdint>

[declaration.](http://www.codingstandard.com/rule/7-1-1-declare-each-identifier-on-a-separate-line-in-a-separate-declaration/)

separate line.

[variable of its type in the same statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c7-dont-define-a-class-or-enum-and-declare-a-variable-of-its-type-in-the-same-statement)

**Rule A7-1-8 (required, implementation, automated)**

**An expression with enum underlying type shall only have values**

It is unspecified behavior if the evaluation of an expression with enum underlying type yields a value which does not correspond to one of the enumerators of the enumeration.

Additionally, other rules in this standard assume that objects of enum type only contain values corresponding to the enumerators. This rule ensures the validity of these

One way of ensuring compliance when converting to an enumeration is to use a switch

// \$Id: A7-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

result = static\_cast<E>(val); // Non-compliant - value 3 does not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// correspond to any of E's

**Rule A7-2-1 (required, implementation, automated)**

**Rationale**

assumptions.

statement.

**Example**

 Ok = 0, Repeat, Error

{

};

{

{

{

}

{

}

{

}

{

114 of 397

#include <cstdint>

switch (number)

break;

break;

break;

case 0:

case 1:

case 2:

case 3:

enum class E : std::uint8\_t

E Convert1(std::uint8\_t number) noexcept

result = E::Ok; // Compliant

result = E::Repeat; // Compliant

result = E::Error; // Compliant

constexpr std::int8\_t val = 3;

E result = E::Ok; // Compliant

**corresponding to the enumerators of the enumeration.**

static\_cast<E>(0); // Compliant - value 0 corresponds to E::Ok

 E result = static\_cast<E>(userInput); // Non-compliant - the range of // userInput may not correspond to

result = static\_cast<E>(userInput); // Compliant - the range of

// it to E enumerator

**Rule A7-2-2 (required, implementation, automated)**

// \$Id: A7-2-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

**Enumeration underlying base type shall be explicitly defined.**

// userInput checked before casting

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 7-2-1 An expression with enum underlying type shall

only have values corresponding to the enumerators of the enumeration.

The enumeration underlying type is implementation-defined, with the only restriction that the type must be able to represent the enumeration values. Although scoped enum will implicitly define an underlying type of int, the underlying base type of enumeration should always be explicitly defined with a type that will be large enough to store all

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// any of E's enumerators

// enumerators

E Convert2(std::uint8\_t userInput) noexcept

E Convert3(std::uint8\_t userInput) noexcept

break;

result =

break;

return result;

return result;

<span id="page-114-0"></span>return result;

**See also**

**Rationale**

enumerators.

**Example**

115 of 397

 E result = E::Error; if (userInput < 3)

default:

}

{

 } }

}

{

}

{

{

}

}

#include <cstdint>

{

{

{

{

{

};

 E10, E11, E12 };

 E20, E21, E22 };

 E30, E31, E32 };

 E40, E41, E42 };

E50 = 255,

**See also**

**Rationale**

116 of 397

// std::uint8\_t

// std::uint8\_t

// - compilation error

<span id="page-115-0"></span>// - compilation error

lead to developer's confusion.

[enough to store all enumerators](http://www.codingstandard.com/rule/7-2-1-use-an-explicit-enumeration-base-and-ensure-that-it-is-large-enough-to-store-all-enumerators/)

**Rule A7-2-3 (required, implementation, automated)**

**Enumerations shall be declared as scoped enum classes.**

enum class E1 // Non-compliant

enum E3 // Non-compliant

enum class E2 : std::uint8\_t // Compliant

enum E4 : std::uint8\_t // Compliant - violating another rule

enum class E5 : std::uint8\_t // Non-compliant - will not compile

// E5\_1, // E5\_1 = 256 which is outside of range of underlying type

// E5\_2 // E5\_2 = 257 which is outside of range of underlying type

• HIC++ v4.0 [\[8\]](#page-300-4): [7.2.1 Use an explicit enumeration base and ensure that it is large](http://www.codingstandard.com/rule/7-2-1-use-an-explicit-enumeration-base-and-ensure-that-it-is-large-enough-to-store-all-enumerators/)

If unscoped enumeration enum is declared in a global scope, then its values can redeclare constants declared with the same identifier in the global scope. This may

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Using enum-class as enumeration encloses its enumerators in its inner scope and

Note that enum class enumerators disallow implicit conversion to numeric values.

// \$Id: A7-2-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

// static std::int32\_t E1\_0 = 5; // E1\_0 symbol redeclaration, compilation

static std::int32\_t e20 = 5; // No redeclarations, no compilation error

F1(E11); // Implicit conversion from enum to std::int32\_t type

 E2::E21)); // Only explicit conversion allows to // pass E2\_1 value to f1() function

// f1(E2::E2\_1); // Implicit conversion not possible, compilation error

• C++ Core Guidelines [\[10\]](#page-300-6): [Enum.3: Prefer class enums over "'plain"' enums.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-class)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

prevent redeclaring identifiers from outer scope.

enum E1 : std::int32\_t // Non-compliant

enum class E2 : std::int32\_t // Compliant

extern void F1(std::int32\_t number)

F1(static\_cast<std::int32\_t>(

**Example**

{

{

 { } 

{

<span id="page-116-0"></span>}

 E10, E11, E12 }; 

 E20, E21, E22 }; 

// error

void F2()

F1(0);

**See also**

117 of 397

#include <cstdint>

**In an enumeration, either (1) none, (2) the first or (3) all enumerators shall be**

Explicit initialization of only some enumerators in an enumeration, and relying on

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 8-5-3 In an enumerator list, the = construct shall not be used to explicitly initialize members other than the first, unless all items are

• HIC++ v4.0 [\[8\]](#page-300-4): [7.2.2 Initialize none, the first only or all enumerators in an](http://www.codingstandard.com/rule/7-2-2-initialize-none-the-first-only-or-all-enumerators-in-an-enumeration/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

compiler to initialize the remaining ones, may lead to developer's confusion.

**Rule A7-2-4 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A7-2-4.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>9</sup> enum class Enum2 : std::uint32\_t // Compliant (none)

<sup>15</sup> enum class Enum3 : std::uint32\_t // Compliant (the first)

<sup>21</sup> enum class Enum4 : std::uint32\_t // Compliant (all)

**initialized.**

**Rationale**

**Example**

<sup>4</sup> {

<sup>8</sup> };

<sup>10</sup> {

<sup>14</sup> };

<sup>16</sup> {

<sup>20</sup> };

<sup>22</sup> {

<sup>26</sup> };

<sup>5</sup> One,

<sup>7</sup> Three

<sup>11</sup> One, <sup>12</sup> Two, <sup>13</sup> Three

<sup>17</sup> One = 1, <sup>18</sup> Two, <sup>19</sup> Three

<sup>23</sup> One = 1, <sup>24</sup> Two = 2, <sup>25</sup> Three = 3

**See also**

explicitly initialized.

[enumeration.](http://www.codingstandard.com/rule/7-2-2-initialize-none-the-first-only-or-all-enumerators-in-an-enumeration/)

<span id="page-117-0"></span>**Namespaces**

118 of 397

<sup>2</sup> #include <cstdint>

<sup>3</sup> enum class Enum1 : std::uint32\_t

<sup>6</sup> Two = 2, // Non-compliant

**The global namespace shall only contain main, namespace declarations and**

**The identifier main shall not be used for a function other than the global**

See: [Using-directive](http://en.cppreference.com/w/cpp/language/namespace#Using-directives) [\[15\]](#page-300-9) concerns an inclusion of specific namespace with all its types,

**Multiple declarations for an identifier in the same namespace shall not**

**Using-directives and using-declarations (excluding class scope or function**

See: [Using-declaration](http://en.cppreference.com/w/cpp/language/using_declaration) [\[15\]](#page-300-9) concerns an inclusion of specific type, e.g. using

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M7-3-1 (required, implementation, automated)**

**Rule M7-3-2 (required, implementation, automated)**

**Rule M7-3-3 (required, implementation, automated)**

**Rule M7-3-4 (required, implementation, automated)**

**Rule M7-3-5 (required, implementation, automated)**

**Rule M7-3-6 (required, implementation, automated)**

**scope using-declarations) shall not be used in header files.**

**straddle a using-declaration for that identifier.**

**Using-directives shall not be used.**

**There shall be no unnamed namespaces in header files.**

**extern "C" declarations.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

e.g. using namespace std.

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-118-0"></span>**The asm declaration**

std::string.

119 of 397

**function main.**

**Rule A7-4-1 (required, implementation, automated)**

Inline assembly code restricts the portability of the code.

<sup>1</sup> // \$Id: A7-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**The asm declaration shall not be used.**

<sup>3</sup> std::int32\_t Fn1(std::int32\_t b) noexcept

<sup>13</sup> : "r"(b)); // Non-compliant

<sup>16</sup> std::int32\_t Fn2(std::int32\_t b) noexcept

<sup>20</sup> ret += b; // Compliant - equivalent to asm(...) above

• HIC++ v4.0 [\[8\]](#page-300-4): [7.5.1 Do not use the asm declaration.](http://www.codingstandard.com/section/7-5-the-asm-declaration/)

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

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<sup>11</sup> "popq %%rax" <sup>12</sup> : "=r"(ret)

<sup>14</sup> return ret;

<span id="page-119-0"></span><sup>21</sup> return ret;

**See also**

120 of 397

<sup>19</sup> // ...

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

needed (7.1.6, 2.13, 2.13.5, 8.3.4, 12.2)." [C++14 Language Standard [\[3\]](#page-300-1)]

**Rule M7-4-3 (required, implementation, automated)**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-120-0"></span>**Linkage specification**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

lifetime of the reference.

and std::weak\_ptr, too.

**passed by reference to const.**

**See also**

**Rationale**

behavior.

121 of 397

**Assembly language shall be encapsulated and isolated.**

**Rule M7-5-1 (required, implementation, non-automated)**

**Rule M7-5-2 (required, implementation, non-automated)**

• C++ Core Guidelines [\[10\]](#page-300-6): F.45: [Don't return a T&&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref-ref)

**Rule A7-5-1 (required, implementation, automated)**

**(including parameters), defined within the function.**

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

122 of 397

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

• MISRA C++ 2008 [\[6\]](#page-300-2): A function shall not return a reference or a pointer to a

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

<span id="page-122-0"></span><sup>71</sup> }

**See also**

**Rationale**

**Exception**

time.

**Example**

123 of 397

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

124 of 397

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

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 7-5-4 Functions should not call themselves, either

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 119 Functions shall not call themselves, either

• HIC++ v4.0 [\[8\]](#page-300-4): [5.2.2 Ensure that functions do not call themselves, either directly](http://www.codingstandard.com/rule/5-2-2-ensure-that-functions-do-not-call-themselves-either-directly-or-indirectly/)

**An init-declarator-list or a member-declarator-list shall consist of a single**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

directly or indirectly (i.e. recursion shall not be allowed).

**Rule M8-0-1 (required, implementation, automated)**

**init-declarator or member-declarator respectively.**

<sup>56</sup> std::int32\_t sum = Fn5<std::int32\_t, std::uint8\_t, float, double>( <sup>57</sup> 10, 5, 2.5, 3.5); // An example call to variadic template function

<sup>61</sup> constexpr std::int32\_t Fn7(std::int32\_t x, std::int8\_t n)

<sup>67</sup> // compile time

directly or indirectly.

[or indirectly.](http://www.codingstandard.com/rule/5-2-2-ensure-that-functions-do-not-call-themselves-either-directly-or-indirectly/)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-124-2"></span>**Ambiguity resolution**

<span id="page-124-0"></span>**Declarators**

<span id="page-124-1"></span>**General**

125 of 397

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

**When declaring function templates, the trailing return type syntax shall be**

Use of trailing return type syntax avoids a fully qualified return type of a function along

• HIC++ v4.0 [\[8\]](#page-300-4): [7.1.7 Use a trailing return type in preference to type](http://www.codingstandard.com/rule/7-1-7-use-a-trailing-return-type-in-preference-to-type-disambiguation-using-typename/)

**Parameters in an overriding virtual function shall either use the same default arguments as the function they override, or else shall not specify any default**

Note: Overriding non-virtual functions in a subclass is called function "hiding" or

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A8-2-1 (required, implementation, automated)**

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

<span id="page-125-0"></span>**Meaning of declarators**

See MISRA C++ 2008 [\[6\]](#page-300-2)

"redefining". It is prohibited by [A10-2-1.](#page-144-0)

**arguments.**

126 of 397

**See also**

with the typename keyword.

<sup>7</sup> using Type = std::int32\_t;

<sup>9</sup> Type F(T const&) noexcept; <sup>10</sup> Type G(T const&) noexcept;

**used if the return type depends on the type of parameters.**

<sup>1</sup> // \$Id: A8-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>13</sup> typename A<T>::Type A<T>::F(T const&) noexcept // Non-compliant

<sup>18</sup> auto A<T>::G(T const&) noexcept -> Type // Compliant

**Rule M8-3-1 (required, implementation, automated)**

[disambiguation using typename.](http://www.codingstandard.com/rule/7-1-7-use-a-trailing-return-type-in-preference-to-type-disambiguation-using-typename/)

Passing arguments via an ellipsis bypasses the type checking performed by the compiler. Additionally, passing an argument with non-POD class type leads to

Variadic templates offer a type-safe alternative for ellipsis notation. If use of a variadic template is not possible, function overloading or function call chaining can

<sup>1</sup> // \$Id: A8-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> void Print2(const First& first, const Rest&... args) // Compliant

<sup>8</sup> template <typename First, typename... Rest>

<sup>3</sup> void Print1(char\* format, ...) // Non-compliant - variadic arguments are used

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 8-4-1 Functions shall not be defined using the ellipsis

• C++ Core Guidelines [\[10\]](#page-300-6): [Type.8: Avoid reading from varargs or passing vararg](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#SS-type)

**The identifiers used for the parameters in a re-declaration of a function shall**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[8\]](#page-300-4): [14.1.1 Use variadic templates rather than an ellipsis.](http://www.codingstandard.com/section/14-1-template-declarations/)

[arguments. Prefer variadic template parameters instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#SS-type)

**Rule M8-4-2 (required, implementation, automated)**

**be identical to those in the declaration.**

• C++ Core Guidelines [\[10\]](#page-300-6): F.55: [Don't use va\\_arg arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f55-dont-use-va_arg-arguments)

**Rule A8-4-1 (required, implementation, automated)**

**Functions shall not be defined using the ellipsis notation.**

<span id="page-126-0"></span>**Function definitions**

undefined behavior.

be considered.

**Example**

<sup>5</sup> // ...

<sup>11</sup> // ...

**See also**

notation.

See MISRA C++ 2008 [\[6\]](#page-300-2)

127 of 397

2

<sup>4</sup> {

<sup>6</sup> } 7

<sup>10</sup> {

<span id="page-126-1"></span><sup>12</sup> }

**Rationale**

**All exit paths from a function with non-void return type shall have an explicit**

In a function with non-void return type, return expression gives the value that the function returns. The absence of a return with an expression leads to undefined

A function may additionally exit due to exception handling (i.e. a throw statement).

<sup>1</sup> // \$Id: A8-4-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>11</sup> throw std::logic\_error("Logic Error"); // Compliant by exception

<sup>20</sup> throw std::logic\_error("Logic Error"); // Compliant by exception

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 8-4-3 All exit paths from a function with non-void

• SEI CERT C++ [\[9\]](#page-300-5): [MSC52-CPP. Value-returning functions must return a value](https://www.securecoding.cert.org/confluence/display/cplusplus/MSC52-CPP.+Value-returning+functions+must+return+a+value+from+all+exit+paths)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

return type shall have an explicit return statement with an expression.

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

<span id="page-127-0"></span><sup>27</sup> }

<sup>22</sup> if (y > x)

**See also**

128 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>9</sup> if (x > 100)

<sup>14</sup> return x; // Compliant

<sup>18</sup> if (x > 100 || y > 100)

<sup>24</sup> return (y - x); // Compliant

<sup>26</sup> return (x - y); // Compliant

[from all exit paths.](https://www.securecoding.cert.org/confluence/display/cplusplus/MSC52-CPP.+Value-returning+functions+must+return+a+value+from+all+exit+paths)

**A function identifier shall either be used to call the function or it shall be**

**Multiple output values from a function should be returned as a struct or tuple.**

Returning multiple values from a function using a struct or tuple clearly states output parameters and allows to avoid confusion of passing them as a reference in a function call. Returning a struct or tuple will not have an additional overhead for compilers that

In C++14, a returned tuple can be conveniently processed using std::tie at the call site, which will put the tuple elements directly into existing local variables. In C++17, structured bindings allow to initialize local variables directly from members or elements

Note: For return types representing an abstraction, a struct should be preferred over a

Note: This rule applies equally to std::pair, which is a special kind of tuple for

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A8-4-4.cpp 289816 2017-10-06 11:19:42Z michal.szczepankiewicz \$

<sup>5</sup> // Non-compliant, remainder returned as the output parameter

<sup>12</sup> // Compliant, both quotient and remainder returned as a tuple

<sup>15</sup> return std::make\_tuple(dividend / divisor, dividend % divisor);

<sup>18</sup> // Compliant since C++17, return tuple using list-initialization

<sup>19</sup> // std::tuple<int, int> Divide3(int dividend, int divisor)

<sup>6</sup> int Divide1(int dividend, int divisor, int& remainder)

<sup>13</sup> std::tuple<int, int> Divide2(int dividend, int divisor)

**Rule M8-4-4 (required, implementation, automated)**

**Rule A8-4-4 (advisory, design, automated)**

**preceded by &.**

**Rationale**

generic tuple.

**Example**

<sup>3</sup> #include <tuple>

2

4

<sup>7</sup> {

<sup>10</sup> } 11

<sup>14</sup> {

<sup>16</sup> } 17

129 of 397

exactly two elements.

See MISRA C++ 2008 [\[6\]](#page-300-2)

support return-value-optimization.

<sup>8</sup> remainder = dividend % divisor; <sup>9</sup> return dividend / divisor;

of a returned struct or tuple.

<sup>27</sup> std::tie(quotient, remainder) = Divide2(26, 5); // store in local variables

• C++ Core Guidelines [\[10\]](#page-300-6): F.21: [To return multiple "out" values, prefer returning](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi)

**In an initialization list, the order of initialization shall be following: (1) virtual base classes in depth and left to right order of the inheritance graph, (2) direct base classes in left to right order of inheritance list, (3) non-static data**

To avoid confusion and possible use of uninitialized data members, it is recommended

Regardless of the order of member initializers in a initialization list, the order of

• Virtual base classes in depth and left to right order of the inheritance graph.

Note that "The order of derivation is relevant only to determine the order of default initialization by constructors and cleanup by destructors." [C++14 Language Standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Direct non-virtual base classes in left to right order of inheritance list.

• Non-static member data in order of declaration in the class definition.

<sup>28</sup> // auto [quotient, remainder] = Divide3(26, 5); // since C++17, by

<sup>21</sup> // return { dividend / divisor, dividend % divisor };

**Rule M8-5-1 (required, implementation, automated)**

**Rule A8-5-1 (required, implementation, automated)**

that the initialization list matches the actual initialization order.

**All variables shall have a defined value before they are used.**

**members in the order they were declared in the class definition.**

<sup>20</sup> //{

<sup>22</sup> //} 23

<sup>25</sup> {

<sup>31</sup> }

<sup>24</sup> int main()

<sup>30</sup> return 0;

**See also**

<span id="page-129-0"></span>**Initializers**

**Rationale**

[\[3\]](#page-300-1)]

130 of 397

initialization is always:

<sup>26</sup> int quotient, remainder;

<sup>29</sup> // structured bindings

[a tuple or struct.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi)

See MISRA C++ 2008 [\[6\]](#page-300-2)

// C() : A(), B() { } // Non-compliant - incorrect order of initialization

class F : public virtual A, public B, public virtual D, public E

**Rule M8-5-2 (required, implementation, automated)**

**initialization of arrays and structures.**

F() : A(), D(), B(), E(), number1(0), number2(0U) {} // Compliant

: B(), E(), A(), D(), number1(oth.number1), number2(oth.number2)

• HIC++ v4.0 [\[8\]](#page-300-4)[:12.4.4 Write members in an initialization list in the order in which](http://www.codingstandard.com/rule/12-4-4-write-members-in-an-initialization-list-in-the-order-in-which-they-are-declared/)

**Braces shall be used to indicate and match the structure in the non-zero**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A8-5-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

**Example**

class A

public:

private:

std::string s;

 { }; class B

 { };

{

 }; class D

 { }; class E

 { };

{

public:

private:

**See also**

131 of 397

{

<span id="page-130-0"></span>};

F(F const& oth)

 std::int32\_t number1; std::uint8\_t number2;

[they are declared](http://www.codingstandard.com/rule/12-4-4-write-members-in-an-initialization-list-in-the-order-in-which-they-are-declared/)

 } // Non-compliant - incorrect // order of initialization

 #include <cstdint> #include <string>

class C : public virtual B, public A

C() : B(), A(), s() {} // Compliant

**Braced-initialization {}, without equals sign, shall be used for variable**

Braced-initialization using {} braces is simpler and less ambiguous than other forms of initialization. It is also safer, because it does not allow narrowing conversions for

The use of an equals sign for initialization misleads into thinking that an assignment is taking place, even though it is not. For built-in types like int, the difference is academic, but for user-defined types, it is important to explicitly distinguish initialization from

Note that most vexing parse is a form of syntactic ambiguity resolution in C++, e.g. "Class c()" could be interpreted either as a variable definition of class "Class" or a

Note that in order to avoid grammar ambiguities, it is highly recommended to use only

If a class declares both a constructor taking std::initializer\_list argument and a constructor which invocation will be ignored in favor of std::initializer\_list constructor,

See MISRA C++ 2008 [\[6\]](#page-300-2)

**initialization.**

**Rationale**

**Exception**

**Example**

<sup>5</sup> {

<sup>16</sup> }

<sup>18</sup> {

<sup>17</sup> class A

<sup>19</sup> public:

132 of 397

<sup>2</sup> #include <cstdint>

<sup>4</sup> void F1() noexcept

<sup>6</sup> std::int32\_t x1 =

<sup>12</sup> std::int8\_t x4 =

<sup>3</sup> #include <initializer\_list>

**Rule A8-5-2 (required, implementation, automated)**

numeric values, and it is immune to C++'s most vexing parse.

assignment, because different function calls are involved.

function declaration which returns an object of type "Class".

this rule is not violated by calling a constructor using () parentheses.

<sup>1</sup> // \$Id: A8-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> 7.9; // Non-compliant - x1 becomes 7 without compilation error <sup>8</sup> // std::int32\_t y {7.9}; // Compliant - compilation error, narrowing

<sup>10</sup> std::int8\_t x3 = {50}; // Non-compliant - std::int8\_t x3 {50} is equivalent

<sup>13</sup> 1.0; // Non-compliant - implicit conversion from double to std::int8\_t

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> std::int8\_t x5 = 300; // Non-compliant - narrowing occurs implicitly

braced-initialization {} within templates.

<sup>9</sup> std::int8\_t x2{50}; // Compliant

<sup>15</sup> std::int8\_t x6(x5); // Non-compliant

<sup>11</sup> // and more readable

A(std::int32\_t first, std::int32\_t second) : x{first}, y{second} {}

C(std::int32\_t first, std::int32\_t second) : x{first}, y{second} {}

C(std::initializer\_list<std::int32\_t> list) : x{0}, y{0} {}

A a1{1, 5}; // Compliant - calls constructor of class A

B b1{5, 0}; // Compliant - struct members initialization

// C(std::int32\_t, std::int32\_t) constructor

// called with an empty initializer\_list

// C(std::initializer\_list<std::int32\_t>)

// auto y = T(u); // Non-compliant - is it construction or cast?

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

private:

struct B

public:

private:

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

133 of 397

• C++ Core Guidelines [\[10\]](#page-300-6): [T.68: Use {} rather than \(\) within templates to avoid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namert-castat68-use--rather-than--within-templates-to-avoid-ambiguities)

• Effective Modern C++ [\[12\]](#page-300-12): Item 7. Distinguish between () and {} when creating

**A variable of type auto shall not be initialized using {} or ={} braced-**

If an initializer of a variable of type auto is enclosed in braces, then the result of type deduction may lead to developer confusion, as the variable initialized using {} or ={} will

Note that some compilers, e.g. GCC or Clang, can implement this differently initializing a variable of type auto using {} will deduce an integer type, and initializing using ={} will deduce a std::initializer\_list type. This is desirable type deduction which

<sup>71</sup> F1(0, "abcd"); // Compile-time error, cast from const char\* to int

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.23 Prefer the {} initializer syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-list)

**Rule A8-5-3 (required, implementation, automated)**

will be introduced into the C++ Language Standard with C++17.

<sup>7</sup> // not compliant with A8-5-2.

<sup>12</sup> // non-compliant with A8-5-2.

<sup>15</sup> std::int8\_t x5{10}; // Compliant

<sup>1</sup> // \$Id: A8-5-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> auto x2{10}; // Non-compliant - according to C++14 standard the

<sup>6</sup> auto x1(10); // Compliant - the auto-declared variable is of type int, but

<sup>9</sup> // auto-declared variable is of type std::initializer\_list. <sup>10</sup> // However, it can behave differently on different compilers. <sup>11</sup> auto x3 = 10; // Compliant - the auto-declared variable is of type int, but

<sup>13</sup> auto x4 = {10}; // Non-compliant - the auto-declared variable is of type <sup>14</sup> // std::initializer\_list, non-compliant with A8-5-2.

• Effective Modern C++ [\[12\]](#page-300-12): Item 2. Understand auto type deduction.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-133-0"></span><sup>72</sup> }

**See also**

[ambiguities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namert-castat68-use--rather-than--within-templates-to-avoid-ambiguities)

objects.

**initialization.**

always be of std::initializer\_list type.

**Rationale**

**Example**

<sup>5</sup> {

<sup>16</sup> }

**See also**

134 of 397

<sup>2</sup> #include <cstdint>

<sup>4</sup> void Fn() noexcept

<sup>3</sup> #include <initializer\_list>

• Effective Modern C++ [\[12\]](#page-300-12): Item 7. Distinguish between () and {} when creating

**A constructor taking parameter of type std::initializer\_list shall only be**

If an object is initialized using {} braced-initialization, the compiler strongly prefers constructor taking parameter of type std::initializer\_list to other constructors. Usage of constructors taking parameter of type std::initializer\_list needs to be limited in order

A class that internally stores a collection of objects is the case in which constructors taking parameter of type std::initializer\_list are reasonable, allowing readable

**Rule A8-5-4 (advisory, implementation, non-automated)**

initialization of a class with a list of its elements.

A(std::initializer\_list<std::int32\_t> list)

B(std::initializer\_list<std::int32\_t> list)

// of objects

**defined in classes that internally store a collection of objects.**

to avoid implicit calls to wrongly deduced constructor candidate of a class.

// \$Id: A8-5-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

A(std::int32\_t first, std::int32\_t second) : x(first), y(second) {}

B(std::int32\_t size, std::int32\_t value) : collection(size, value) {}

list) // Compliant - class B stores a collection of objects

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

: x(0), y(0) // Non-compliant - class A does not store a collection

objects.

**Rationale**

**Example**

class A

public:

{

{

}

 }; class B

{

// ...

 std::int32\_t x; std::int32\_t y;

B() : collection() {}

: collection(

private:

public:

{

135 of 397

 #include <algorithm> #include <cstdint>

#include <vector>

#include <initializer\_list>

A() : x(0), y(0) {}

: array{0} // Compliant - class C stores a collection of objects

: C{list} // Compliant - class D inherits a collection of objects

: container{list} // Compliant - class E stores class C which

// stores a collection of objects

 A a2{{}}; // Calls A::A(std::initializer\_list<std::int32\_t>) A a3{0, 1}; // Calls A::A(std::initializer\_list<std::int32\_t>)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A a4(0, 1); // Calls A::A(std::int32\_t, std::int32\_t)

}

private:

public:

{

}

private:

public:

 { } }; class E

public:

 { }

private:

C container;

void F1() noexcept

void F2() noexcept

136 of 397

A a1{}; // Calls A::A()

};

{

}

{

E() : container() {}

{

class D : public C

D() : C() {}

};

{

C() : array{0} {}

std::int32\_t array[size];

std::vector<std::int32\_t> collection;

C(std::initializer\_list<std::int32\_t> list)

static constexpr std::int32\_t size = 100;

D(std::initializer\_list<std::int32\_t> list)

E(std::initializer\_list<std::int32\_t> list)

// from class C

std::copy(list.begin(), list.end(), array);

 }; class C

{

<sup>83</sup> B b2{{}}; // Calls B::B(std::initializer\_list<std::int32\_t>) <sup>84</sup> B b3{1, 2}; // Calls B::B(std::initializer\_list<std::int32\_t>)

<sup>90</sup> C c2{{}}; // Calls C::C(std::initializer\_list<std::int32\_t>) <sup>91</sup> C c3{1, 2, 3}; // Calls C::C(std::initializer\_list<std::int32\_t>)

<sup>96</sup> D d2{{}}; // Calls D::D(std::initializer\_list<std::int32\_t>) <sup>97</sup> D d3{1, 2, 3}; // Calls D::D(std::initializer\_list<std::int32\_t>)

<sup>102</sup> E e2{{}}; // Calls E::E(std::initializer\_list<std::int32\_t>) <sup>103</sup> E e3{1, 2, 3}; // Calls E::E(std::initializer\_list<std::int32\_t>)

**Rule M9-3-1 (required, implementation, automated)**

Note: This rule applies to smart pointers, too.

• Effective Modern C++ [\[12\]](#page-300-12): Item 7. Distinguish between () and {} when creating

**Const member functions shall not return non-const pointers or references**

Note: "The class-data for a class is all non-static member data and any resources

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

acquired in the constructor or released in the destructor." [MISRA C++ 2008 [\[6\]](#page-300-2)]

<sup>85</sup> B b4(10, 0); // Calls B::B(std::int32\_t, std::int32\_t)

<sup>82</sup> B b1{}; // Calls B::B()

<sup>89</sup> C c1{}; // Calls C::C()

<sup>95</sup> D d1{}; // Calls D::D()

<sup>101</sup> E e1{}; // Calls E::E()

<sup>86</sup> }

<sup>88</sup> {

<sup>92</sup> }

<sup>94</sup> {

<sup>98</sup> }

<sup>100</sup> {

<sup>104</sup> }

<sup>87</sup> void F3() noexcept

<sup>93</sup> void F4() noexcept

<sup>99</sup> void F5() noexcept

**See also**

<span id="page-136-0"></span>**Classes**

137 of 397

objects.

<span id="page-136-1"></span>**Member function**

**to class-data.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Member functions shall not return non-const "raw" pointers or references to**

By implementing class interfaces with member functions the implementation retains more control over how the object state can be modified and helps to allow a class to be maintained without affecting clients. Returning a handle to data that is owned by the class allows for clients to modify the state of the object without using an interface.

Note that this rule applies to data that are owned by the class (i.e. are class-data). Nonconst handles to objects that are shared between different classes may be returned.

Classes that mimic smart pointers and containers do not violate this rule.

// \$Id: A9-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

GetX() noexcept // Non-compliant - x is a resource owned by the A class

explicit B(std::shared\_ptr<std::int32\_t> ptr) : sharedptr(std::move(ptr)) {}

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

number = 15; // External modification of private class data

std::shared\_ptr<std::int32\_t> GetSharedPtr() const

**Rule A9-3-1 (required, implementation, partially automated)**

**private or protected data owned by the class.**

explicit A(std::int32\_t number) : x(number) {}

**Rationale**

See: [Ownership](#page-390-1).

**Exception**

**Example**

class A

public:

{

{

}

private:

A a{10};

};

{

}

{

class B

public:

138 of 397

 #include <cstdint> #include <memory> #include <utility>

 // Implementation std::int32\_t&

return x;

std::int32\_t x;

void Fn1() noexcept

// Implementation

std::int32\_t& number = a.GetX();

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

<span id="page-138-0"></span>\*ptr = 20; // Internal data of class C modified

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

139 of 397

};

{

}

public:

// Implementation

return ownedptr;

return \*ownedptr;

void Fn3() noexcept

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 9-3-2 Member functions shall not return non-const

**If a member function can be made static then it shall be made static,**

Note: Static methods can only modify static members of a class, they are not able to

Note: Const methods can only modify static members of a class or mutable-declared

• C++ Core Guidelines [\[10\]](#page-300-6): Con.2: [By default, make member functions const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#con2-by-default-make-member-functions-const)

Unions are not type safe and their usage can be misleading and easily misinterpreted

It is allowed to use tagged unions until std::variant is available in the C++ Standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: M9-5-1.cpp 289442 2017-10-04 10:57:23Z michal.szczepankiewicz \$

**See also**

**See also**

<span id="page-139-0"></span>**Unions**

**Rationale**

**Exception**

**Example**

<sup>4</sup> // Compliant <sup>5</sup> struct Tagged

<sup>9</sup> UINT, <sup>10</sup> FLOAT

140 of 397

2

<sup>6</sup> {

<sup>8</sup> {

by developers.

Library (C++17)

<sup>3</sup> #include <cstdint>

<sup>7</sup> enum class TYPE

handles to class-data.

See MISRA C++ 2008 [\[6\]](#page-300-2)

access data of a class instance.

members of a class instance.

**Unions shall not be used.**

**Rule M9-3-3 (required, implementation, automated)**

**Rule A9-5-1 (required, implementation, automated)**

**otherwise if it can be made const then it shall be made const.**

<sup>11</sup> }; <sup>12</sup> union {

<sup>15</sup> };

<sup>17</sup> }; 18

<sup>20</sup> {

22

25

28

<sup>30</sup> }

<sup>13</sup> uint32\_t u; <sup>14</sup> float f;

<sup>16</sup> TYPE which;

<sup>19</sup> int main(void)

<sup>21</sup> Tagged un;

<sup>23</sup> un.u = 12;

<sup>29</sup> return 0;

**See also**

[unions](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c182-use-anonymous-unions-to-implement-tagged-unions)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**type of unsigned integral type).**

<span id="page-140-0"></span>**Bit-fields**

141 of 397

<sup>26</sup> un.u = 3.14f;

<sup>24</sup> un.which = Tagged::TYPE::UINT;

<sup>27</sup> un.which = Tagged::TYPE::FLOAT;

integral or enumeration types only

• MISRA C++ 2008 [\[6\]](#page-300-2): M9-5-1: Unions shall not be used

• C++ Core Guidelines [\[10\]](#page-300-6): C.181: [Avoid "naked" unions](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c181-avoid-naked-unions)

**Rule M9-6-1 (required, implementation, non-automated)**

**Rule A9-6-1 (required, implementation, automated)**

**then the behavior and packing of bit-fields shall be documented.**

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 153: Bit-fields shall have explicitly unsigned

• C++ Core Guidelines [\[10\]](#page-300-6): C.182: [Use anonymous unions to implement tagged](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c182-use-anonymous-unions-to-implement-tagged-unions)

• C++ Core Guidelines [\[10\]](#page-300-6): Type.7: [Avoid naked union: Use variant instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c181-avoid-naked-unions)

**When the absolute positioning of bits representing a bit-field is required,**

**Bit-fields shall be either unsigned integral, or enumeration (with underlying**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Explicitly declaring a bit-field unsigned prevents unexpected sign extension, overflows

Note that if a bit-field has enumeration type, then the enumeration base needs to be

// \$Id: A9-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

std::int32\_t a : 2; // Non-compliant - signed integral type

bool c : 1; // Non-compliant - it is implementation-defined whether bool is

E2 f2 : 2; // Non-compliant - E2 enum class underlying type is signed

E3 f3 : 2; // Non-compliant - E3 enum class does not explicitly define

E4 f4 : 2; // Non-compliant - E4 enum does not explicitly define underlying

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::uint8\_t b : 2U; // Compliant

 // signed or unsigned char d : 2; // Non-compliant wchar\_t e : 2; // Non-compliant E1 f1 : 2; // Compliant

// underlying type

// int

// type

**Rationale**

**Example**

{

{

{

{

{

};

142 of 397

 E11, E12, E13 };

 E21, E22, E23 };

 E31, E32, E33 }; enum E4

 E41, E42, E43 }; class C

public:

enum class E3

#include <cstdint>

enum class E1 : std::uint8\_t

enum class E2 : std::int16\_t

and implementation-defined behavior.

declared of an explicitly unsigned type.

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 154 Bit-fields shall have explicitly unsigned

• HIC++ v4.0 [\[8\]](#page-300-4): [9.2.1 Declare bit-fields with an explicitly unsigned integral or](http://www.codingstandard.com/section/9-2-bit-fields/)

**Class shall not be derived from more than one base class which is not an**

Multiple inheritance exposes derived class to multiple implementations. This makes

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A10-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>44</sup> void Fn() noexcept

<sup>47</sup> c.f1 = E1::E11;

integral or enumeration types only.

**Rule A10-1-1 (required, implementation, automated)**

[enumeration type.](http://www.codingstandard.com/section/9-2-bit-fields/)

<span id="page-142-0"></span>**Derived Classes**

**interface class.**

the code more difficult to maintain.

<sup>6</sup> void F1() noexcept(false) {}

<sup>15</sup> void F2() noexcept(false) {}

See: [Diamond-Problem](#page-393-2), [Interface-Class](#page-393-3)

**Rationale**

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

<sup>8</sup> private:

<sup>14</sup> public:

<sup>17</sup> private:

143 of 397

<sup>4</sup> {

7

<sup>11</sup> }; <sup>12</sup> class B

<sup>13</sup> {

16

<sup>2</sup> #include <cstdint>

<sup>9</sup> std::int32\_t x{0}; <sup>10</sup> std::int32\_t y{0};

<sup>18</sup> std::int32\_t x{0};

<span id="page-142-1"></span>**Multiple base Classes**

<sup>45</sup> {

<sup>48</sup> }

<sup>46</sup> C c;

**See also**

public B // Non-compliant - A and B are both not interface classes

public E // Non-compliant - A and B are both not interface classes

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 88 Multiple inheritance shall only be allowed in the following restricted form: n interfaces plus m private implementations, plus at

• HIC++ v4.0 [\[8\]](#page-300-4): [10.3.1 Ensure that a derived class has at most one base class](http://www.codingstandard.com/section/10-3-abstract-classes/)

• C++ Core Guidelines [\[10\]](#page-300-6): [C.135: Use multiple inheritance to represent multiple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-mi-interfaceac135-use-multiple-inheritance-to-represent-multiple-distinct-interfaces)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

public E // Compliant - D and E are interface classes

**Rule M10-1-1 (advisory, implementation, automated) Classes should not be derived from virtual bases.**

};

 { }; class D

{

 }; class E

{

};

 { };

<span id="page-143-0"></span> { };

public:

public:

class C : public A,

virtual ~D() = 0;

virtual ~E() = 0;

 class F : public A, public B, public D,

 class G : public A, public D,

**See also**

144 of 397

 virtual void F3() noexcept = 0; virtual void F4() noexcept = 0;

virtual void F5() noexcept = 0;

static constexpr std::int32\_t value{10};

most one protected implementation.

[which is not an interface class.](http://www.codingstandard.com/section/10-3-abstract-classes/)

[distinct interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-mi-interfaceac135-use-multiple-inheritance-to-represent-multiple-distinct-interfaces)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**A base class shall only be declared virtual if it is used in a diamond hierarchy.**

**An accessible base class shall not be both virtual and non-virtual in the same**

**All accessible entity names within a multiple inheritance hierarchy should be**

**Non-virtual member functions shall not be redefined in derived classes.**

A non-virtual member function specifies an invariant over the hierarchy. It cannot be overridden in derived classes, but it can be hidden by a derived class member (data or function) with the same identifier. The effect of this hiding is to defeat polymorphism by causing an object to behave differently depending on which interface is used to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M10-1-2 (required, implementation, automated)**

**Rule M10-1-3 (required, implementation, automated)**

**Rule M10-2-1 (advisory, implementation, automated)**

**Rule A10-2-1 (required, implementation, automated)**

manipulate it, resulting in unnecessary complexity and error.

<sup>1</sup> // \$Id: A10-2-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-144-0"></span>**Member name lookup**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**hierarchy.**

**unique.**

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>10</sup> class B : public A

145 of 397

<sup>5</sup> virtual ~A() = default; <sup>6</sup> void F() noexcept {}

<sup>7</sup> virtual void G() noexcept {}

<sup>3</sup> {

<sup>8</sup> }; 9

<sup>11</sup> {

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 94 An inherited nonvirtual function shall not be

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.12: Do not reuse names in nested scopes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-reuse)

**Virtual function declaration shall contain exactly one of the three specifiers:**

Specifying more than one of these three specifiers along with virtual function

It is recommended to use the virtual specifier only for new virtual function declaration, the override specifier for overrider declaration, and the final specifier for final overrider

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A10-3-1 (required, implementation, automated)**

declaration is redundant and a potential source of errors.

Note that this applies to virtual destructors and virtual operators, too.

<sup>1</sup> // \$Id: A10-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>14</sup> F() noexcept // Non-compliant - f() function from A class hidden by B class

<sup>17</sup> void G() noexcept override // Compliant - g() function from A class

<sup>18</sup> // overridden by B class

<sup>24</sup> object.F(); // Calls f() function from A <sup>25</sup> object.G(); // Calls g() function from B

redefined in a derived class.

**(1) virtual, (2) override, (3) final.**

<sup>12</sup> public: <sup>13</sup> void

<sup>15</sup> { <sup>16</sup> }

<sup>19</sup> { <sup>20</sup> } <sup>21</sup> };

<sup>23</sup> {

<sup>26</sup> }

<sup>28</sup> {

<sup>31</sup> }

<sup>29</sup> B b; <sup>30</sup> Fn1(b);

**See also**

<sup>22</sup> void Fn1(A& object) noexcept

<sup>27</sup> void Fn2() noexcept

<span id="page-145-0"></span>**Virtual functions**

**Rationale**

declaration.

**Example**

146 of 397

<sup>2</sup> class A

virtual void G() noexcept final = 0; // Non-compliant - virtual final pure

virtual void F() noexcept override // Non-compliant - function is specified

final // Non-compliant - function is specified with override and final

void J() noexcept // Non-compliant - virtual function but not marked as

 A& operator+=(A const& rhs) noexcept override // Compliant - to override // the operator correctly, // its signature needs to be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// with virtual and override

virtual void M() noexcept // Compliant - violates A10-3-2

// function is redundant

virtual A& operator+=(A const& rhs) noexcept // Compliant

~B() override {} // Compliant

void Z() noexcept override // Compliant

// overrider

H() noexcept final // Non-compliant - function is virtual and final

 virtual ~A() {} // Compliant virtual void F() noexcept = 0; // Compliant

virtual void K() noexcept // Compliant

virtual void M() noexcept // Compliant

virtual void Z() noexcept // Compliant

virtual void J() noexcept {}

{

 { }

 { }

 { }

 { }

{

 } };

 { }

 { }

 { }

 { }

 { }

147 of 397

public:

{

// ...

return \*this;

void K() noexcept override

class B : public A

public:

virtual void

• C++ Core Guidelines [\[10\]](#page-300-6): [C.128: Virtual functions should specify exactly one of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

**Each overriding virtual function shall be declared with the override or final**

Explicit use of the override or final specifier enables the compiler to catch mismatch of

Also, note that this rule applies to a pure virtual function which overrides another pure

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

types and names between base and derived classes virtual functions.

// \$Id: A10-3-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

Note that this rule applies to virtual destructor overriders, too.

// the same as in the base

// class

**Rule A10-3-2 (required, implementation, automated)**

{

<span id="page-147-0"></span> } };

// ...

**See also**

**specifier.**

virtual function.

virtual ~A() {}

class B : public A

 virtual void F() noexcept = 0; virtual void G() noexcept {} virtual void Z() noexcept {}

 ~B() override {} // Compliant void F() noexcept // Non-compliant

virtual A& operator+=(A const& oth) = 0;

virtual void G() noexcept // Non-compliant

void Z() noexcept override // Compliant

**Example**

class A

public:

{

};

{

public:

 { }

 { }

{

148 of 397

**Rationale**

return \*this;

[virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

• HIC++ v4.0 [\[8\]](#page-300-4): [10.2.1 Use the override special identifier when overriding a virtual](http://www.codingstandard.com/rule/10-2-1-use-the-override-special-identifier-when-overriding-a-virtual-function/)

• C++ Core Guidelines [\[10\]](#page-300-6): [C.128: Virtual functions should specify exactly one of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

Declaring a class as final explicitly specifies that the class cannot be inherited. Declaring a virtual function inside a class specifies that the function can be overriden

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A10-3-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

B& operator+=(A const& oth) override // Compliant

 ~C() {} // Non-compliant void F() noexcept override // Compliant

void G() noexcept override // Compliant

void Z() noexcept override // Compliant

C& operator+=(A const& oth) // Non-compliant

**Rule A10-3-3 (required, implementation, automated) Virtual functions shall not be introduced in a final class.**

}

{

 } };

 { }

 { }

 { }

{

<span id="page-148-0"></span> } };

**See also**

**Rationale**

**Example**

class A

public:

149 of 397

virtual ~A() = default;

virtual void F() noexcept = 0;

{

public:

{

return \*this;

return \*this;

[function](http://www.codingstandard.com/rule/10-2-1-use-the-override-special-identifier-when-overriding-a-virtual-function/)

[virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

in the inherited class, which is inconsistent.

class C : public A

• HIC++ v4.0 [\[8\]](#page-300-4): [9.1.5 Do not introduce virtual functions in a final class.](http://www.codingstandard.com/rule/9-1-5-do-not-introduce-virtual-functions-in-a-final-class/)

If an overloaded operator is declared virtual in a base class A, then in its subclasses B and C identical arguments list needs to be provided for the overriders. This allows to call an assignment operator of class B that takes an argument of type C which may

Note that this rule applies to all assignment operators, as well to copy and move

// \$Id: A10-3-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

B& operator=(A const& oth) override // It needs to take an argument of type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 virtual A& operator=(A const& oth) = 0; // Non-compliant virtual A& operator+=(A const& rhs) = 0; // Non-compliant

// A& in order to override

virtual void G() noexcept {}

void F() noexcept final // Compliant

void G() noexcept override // Non-compliant

 virtual void H() noexcept = 0; // Non-compliant virtual void Z() noexcept // Non-compliant

**Rule A10-3-5 (required, implementation, automated) A user-defined assignment operator shall not be virtual.**

class B final : public A

};

{

public:

 { }

 { }

<span id="page-149-0"></span> { } };

**See also**

**Rationale**

**Example**

class A

public:

public:

150 of 397

{

class B : public A

return \*this;

{

};

{

lead to undefined behavior.

assignment operators.

 B& operator+=(A const& oth) override // It needs to take an argument of // type A& in order to override

C& operator=(A const& oth) override // It needs to take an argument of type

 C& operator+=(A const& oth) override // It needs to take an argument of // type A& in order to override

// D& operator=(D const& oth) override // Compile time error - this method

// D& operator+=(D const& oth) override // Compile time error - this method

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 b = c; // Calls B::operator= and accepts an argument of type C b += c; // Calls B::operator+= and accepts an argument of type C

// A& in order to override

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

// }

// {

 // } //};

 B b; C c;

151 of 397

{

// signature

// signature

void Fn() noexcept

public:

{

return \*this;

return \*this;

return \*this;

return \*this;

return \*this;

// class D : public A

// return \*this;

// return \*this;

class C : public A

B& operator-=(B const& oth) // Compliant

C& operator-=(C const& oth) // Compliant

// does not override because of different

// does not override because of different

**A virtual function shall only be overridden by a pure virtual function if it is**

<sup>66</sup> c = b; // Calls C::operator= and accepts an argument of type B <sup>67</sup> c += b; // Calls C::operator+= and accepts an argument of type B <sup>68</sup> // b -= c; // Compilation error, because of types mismatch. Expected

**Rule M10-3-3 (required, implementation, automated)**

See: [A10-3-2](#page-147-0) for pure virtual function overriders declaration.

**Rule M11-0-1 (required, implementation, automated) Member data in non-POD class types shall be private.**

**Rule A11-0-1 (advisory, implementation, automated)**

**A non-POD type should be defined as class.**

See: [POD-type](#page-392-0), [Standard-Layout-Class](#page-392-1), [Trivially-Copyable](#page-392-2)

its invariant, interface and could provide custom-defined constructors.

Types that are not POD types are supposed to be defined as class objects, as a class specifier forces the type to provide private access control for all its members by default. This is consistent with developer expectations, because it is expected that a class has

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**itself declared as pure virtual.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-151-0"></span>**Member access control**

See MISRA C++ 2008 [\[6\]](#page-300-2)

<sup>70</sup> // c -= b; // Compilation error, because of types mismatch. Expected

<sup>69</sup> // behavior

<sup>71</sup> // behavior

<sup>73</sup> B b2; <sup>74</sup> C c2; <sup>75</sup> b -= b2; <sup>76</sup> c -= c2;

**See also**

<span id="page-151-1"></span>**General**

**Rationale**

152 of 397

• none

72

<span id="page-151-2"></span><sup>77</sup> }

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

**Example**

{

public:

};

{

};

{

};

{

public:

153 of 397

private:

 std::int32\_t x; std::int32\_t y;

// M11-0-1

 std::int32\_t x; std::int32\_t y;

public:

 #include <cstdint> #include <limits>

// interface

A() : x(maxValue) {}

B() : x(maxValue) {}

 B(B const&) = default; B(B&&) = default;

 A(A const&) = default; A(A&&) = default;

• C++ Core Guidelines [\[10\]](#page-300-6): [C.2: Use class if the class has an invariant; use struct](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#c2-use-class-if-the-class-has-an-invariant-use-struct-if-the-data-members-can-vary-independently)

• stackoverflow.com [\[16\]](#page-300-13): [When should you use a class vs a struct in C++?](http://stackoverflow.com/questions/54585/when-should-you-use-a-class-vs-a-struct-in-c)

**another struct or class, (4) not inherit from another struct or class.**

<sup>1</sup> // \$Id: A11-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**A type defined as struct shall: (1) provide only public data members, (2) not provide any special member functions or methods, (3) not be a base of**

This is consistent with developer expectations that a class provides its invariant, interface and encapsulation guarantee, while a struct is only an aggregate without any

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[if the data members can vary independently.](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#c2-use-class-if-the-class-has-an-invariant-use-struct-if-the-data-members-can-vary-independently)

**Rule A11-0-2 (required, implementation, automated)**

<span id="page-153-0"></span><sup>51</sup> };

**See also**

**Rationale**

class-like features.

See: [POD-type](#page-392-0).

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

<sup>21</sup> public:

<sup>24</sup> protected:

154 of 397

<sup>11</sup> A a;

An example of a struct type is POD type.

• stackoverflow.com [\[16\]](#page-300-13): [When should you use a class vs a struct in C++?](http://stackoverflow.com/questions/54585/when-should-you-use-a-class-vs-a-struct-in-c)

Friend declarations reduce encapsulation and result in code that is more difficult to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A11-3-1 (required, implementation, automated)**

// \$Id: A11-3-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

B const operator+(B const& lhs, B const& rhs) // Compliant

friend A const operator+(A const& lhs, A const& rhs); // Non-compliant

**Friend declarations shall not be used.**

};

{

};

 { };

private:

public:

private:

**See also**

<span id="page-154-0"></span>**Friends**

**Rationale**

maintain.

**Example**

class A

public:

public:

155 of 397

A& operator+=(A const& oth);

B& operator+=(B const& oth);

// Implementation

{

 }; class B

{

};

{

}

std::int32\_t z;

std::int32\_t x;

struct E // Non-compliant

void Fn() noexcept {}

void F1() noexcept(false) {}

struct F : public D // Non-compliant

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 70 A class will have friends only when a function or object requires access to the private elements of the class, but is unable to be

**If a class defines any special member function "=default", "=delete" or with a function definition, then all of the special member functions shall be defined.**

Semantics of all of the special member functions are closely related to each other. If any special member function needs to be non-default, then all others need to be

Also, note that the rule allows to follow "the rule of zero" for types that do not need to

Note that this rule is also known as "the rule of five" or "the rule of six".

<sup>1</sup> // \$Id: A12-0-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>3</sup> class A // Compliant - the class A follow the "Rule of six" rule

<sup>13</sup> class B // Non-compliant - some special functions are defined but not all of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

a member of the class for logical or efficiency reasons.

• HIC++ v4.0 [\[8\]](#page-300-4): [11.2.1 Do not use friend declarations.](http://www.codingstandard.com/rule/11-2-1-do-not-use-friend-declarations/)

**Rule A12-0-1 (required, implementation, automated)**

<span id="page-155-0"></span>**Special member functions**

define any special member function.

<sup>6</sup> A(); // Non-default constructor

<sup>9</sup> A& operator=(A const&) = default;

**See also**

<span id="page-155-1"></span>**General**

**Rationale**

defined too.

**Example**

<sup>5</sup> public:

<sup>4</sup> {

<sup>12</sup> };

<sup>15</sup> {

19

<sup>2</sup> #include <cstdint>

<sup>7</sup> ~A() = default;

<sup>10</sup> A(A&&) = delete;

<sup>14</sup> // them

<sup>16</sup> public: <sup>17</sup> B(); <sup>18</sup> ~B();

156 of 397

<sup>8</sup> A(A const&) = default;

<sup>11</sup> A& operator=(A&&) = delete;

• C++ Core Guidelines [\[10\]](#page-300-6): [C.21: If you define or =delete any default operation,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

• C++ Core Guidelines [\[10\]](#page-300-6): C.81: [Use =delete when you want to disable default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

**Constructors shall explicitly initialize all virtual base classes, all direct non-**

A constructor of a class is supposed to completely initialize its object. Explicit initialization of all virtual base classes, direct non-virtual base classes and non-static

data members reduces the risk of an invalid state after successful construction.

<sup>17</sup> : Base{}, j{0} // Non-compliant - VirtualBase base class and member

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>20</sup> private:

**See also**

<span id="page-156-0"></span>**Constructors**

**Rationale**

**Example**

<sup>3</sup> class Base

<sup>4</sup> {

<sup>6</sup> };

<sup>8</sup> { <sup>9</sup> };

<sup>11</sup> {

<sup>12</sup> public:

<sup>14</sup> { <sup>15</sup> }

<sup>19</sup> {

157 of 397

<sup>2</sup> #include <cstdint>

<sup>7</sup> class VirtualBase

<sup>16</sup> A(A const& oth)

<sup>5</sup> // Implementation

<sup>22</sup> };

<sup>24</sup> {

<sup>26</sup> };

<sup>21</sup> std::int32\_t\* pointer;

<sup>25</sup> std::int32\_t number;

[define or =delete them all.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

<sup>23</sup> struct C // Compliant - no special functions are defined

[behavior \(without wanting an alternative\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

**Rule A12-1-1 (required, implementation, automated)**

**virtual base classes and all non-static data members.**

<sup>1</sup> // \$Id: A12-1-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>10</sup> class A : public virtual VirtualBase, public Base

<sup>18</sup> // i not initialized

<sup>13</sup> A() : VirtualBase{}, Base{}, i{0}, j{0} // Compliant

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 12-1-2 All constructors of a class should explicitly call a constructor for all of its immediate base classes and all virtual base classes.

• HIC++ v4.0 [\[8\]](#page-300-4)[:12.4.2 Ensure that a constructor initializes explicitly all base](http://www.codingstandard.com/rule/12-4-2-ensure-that-a-constructor-initializes-explicitly-all-base-classes-and-non-static-data-members/)

**An object's dynamic type shall not be used from the body of its constructor**

Note: This rule prohibits both direct and indirect usage of object's dynamic type from

• C++ Core Guidelines [\[10\]](#page-300-6): C.50: [Use a factory function if you need "virtual](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c50-use-a-factory-function-if-you-need-virtual-behavior-during-initialization)

**Both NSDMI and a non-static member initializer in a constructor shall not be**

Since 2011 C++ Language Standard it is allowed to initialize a non-static member along with the declaration of the member in the class body using NSDMI ("non-static data member initializer"). To avoid possible confusion which values are actually used, if any member is initialized by NSDMI or with a constructor, then all others should be

The move and copy constructors are exempt from this rule, because these constructors

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>20</sup> }

<sup>22</sup> private:

**See also**

<sup>23</sup> std::int32\_t i; <sup>24</sup> std::int32\_t j;

<span id="page-157-0"></span><sup>27</sup> std::int32\_t A::k{0};

**or destructor.**

**See also**

**Rationale**

**Exception**

**Example**

158 of 397

See MISRA C++ 2008 [\[6\]](#page-300-2)

its constructor or destructor.

**used in the same type.**

initialized the same way.

[behavior" during initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c50-use-a-factory-function-if-you-need-virtual-behavior-during-initialization)

copy the existing values from other objects.

<sup>25</sup> static std::int32\_t k;

[classes and non-static data members.](http://www.codingstandard.com/rule/12-4-2-ensure-that-a-constructor-initializes-explicitly-all-base-classes-and-non-static-data-members/)

**Rule M12-1-1 (required, implementation, automated)**

**Rule A12-1-2 (required, implementation, automated)**

21

<sup>26</sup> };

// \$Id: A12-1-2.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

 A() : i1{0}, i2{0} // Compliant - i1 and i2 are initialized by the // constructor only. Not compliant with A12-1-3

0}; // Compliant - both i1 and i2 are initialized by NSDMI only

C() : i2{0} // Non-compliant - i1 is initialized by NSDMI, i2 is in

C(C const& oth) : i1{oth.i1}, i2{oth.i2} // Compliant by exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

i2{std::move(oth.i2)} // Compliant by exception

// member in member initializer list

 #include <cstdint> #include <utility>

// Implementation

 std::int32\_t i1; std::int32\_t i2;

// Implementation

 std::int32\_t i1{0}; std::int32\_t i2{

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

private:

**See also**

159 of 397

<span id="page-158-0"></span>};

C(C&& oth)

// Implementation

 std::int32\_t i1{0}; std::int32\_t i2;

: i1{std::move(oth.i1)},

{

 }; class B

{

 }; class C

{

• HIC++ v4.0 [\[8\]](#page-300-4)[:12.4.3 Do not specify both an NSDMI and a member initializer in](http://www.codingstandard.com/rule/12-4-3-do-not-specify-both-an-nsdmi-and-a-member-initializer-in-a-constructor-for-the-same-non-static-member/)

**If all user-defined constructors of a class initialize data members with constant values that are the same across all constructors, then data**

Using NSDMI lets the compiler to generate the function that can be more efficient than a user-defined constructor that initializes data member variables with pre-defined

// \$Id: A12-1-3.cpp 291949 2017-10-19 21:26:22Z michal.szczepankiewicz \$

[a constructor for the same non static member](http://www.codingstandard.com/rule/12-4-3-do-not-specify-both-an-nsdmi-and-a-member-initializer-in-a-constructor-for-the-same-non-static-member/)

**Rule A12-1-3 (required, implementation, automated)**

**members shall be initialized using NSDMI instead.**

A() : x(0), y(0.0F), str() // Non-compliant

 std::int32\_t x = 0; // Compliant float y = 0.0F; // Compliant std::string str = ""; // Compliant

C() : C(0, 0.0F, decltype(str)()) // Compliant

C(std::int32\_t i, float f, std::string s) : x(i), y(f), str(s) // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**Example**

class A

 { } // ...

public:

private:

 public: // ...

private:

public:

 { }

{

160 of 397

float y;

std::int32\_t x;

std::string str;

{

 }; class B

{

 }; class C

{

constant values.

 #include <cstdint> #include <string>

0; // Non-compliant - there's a constructor that initializes C

float y = 0.0F; // Non-compliant - there's a constructor that initializes C

• C++ Core Guidelines [\[10\]](#page-300-6): [C.45: Don't define a default constructor that only](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

**All constructors that are callable with a single argument of fundamental type**

The explicit keyword prevents the constructor from being used to implicitly convert a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A12-1-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

explicit A(std::int32\_t number) : x(number) {} // Compliant

B(std::int32\_t number) : x(number) {} // Non-compliant

std::string str = ""; // Non-compliant - there's a constructor that

[initializes data members; use in-class member initializers instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

<span id="page-160-0"></span>// initializes C class with user input

**Rule A12-1-4 (required, implementation, automated)**

 } // ...

private:

**See also**

**Rationale**

**Example**

class A

public:

private:

public:

161 of 397

std::int32\_t x;

{

 }; class B

{

#include <cstdint>

 A(A const&) = default; A(A&&) = default;

B(B const&) = default;

A& operator=(A const&) = default;

A& operator=(A&&) = default;

std::int32\_t x =

// class with user input

// class with user input

**shall be declared explicit.**

fundamental type to the class type.

See: [Fundamental-Types](#page-393-4).

};

// f1(10); // Compilation error - because of explicit constructor it is not

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 12-1-3 (Required) All constructors that are callable

**Common class initialization for non-constant members shall be done by a**

Common initialization of non-constant members in a delegating constructor prevents

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

with a single argument of fundamental type shall be declared explicit.

F2(20); // No compilation error - implicit conversion occurs

**Rule A12-1-5 (required, implementation, partially automated)**

from code repetition, accidental differences and maintenance problems.

// \$Id: A12-1-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

A(std::int32\_t x, std::int32\_t y) : x(x + 8), y(y) {}

explicit A(std::int32\_t x) : A(x, 0) {}

B(B&&) = default;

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

class A

public:

162 of 397

#include <cstdint>

// Compliant

{

};

 { }

 { }

{

<span id="page-161-0"></span>}

private:

 B& operator=(B const&) = default; B& operator=(B&&) = default;

// possible to implicitly convert integer

• HIC++ v4.0 [\[8\]](#page-300-4): 12.4.5: [Use delegating constructors to reduce code duplication.](http://www.codingstandard.com/rule/12-4-5-use-delegating-constructors-to-reduce-code-duplication/)

• C++ Core Guidelines [\[10\]](#page-300-6): C.51: [Use delegating constructors to represent](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c51-use-delegating-constructors-to-represent-common-actions-for-all-constructors-of-a-class)

**Derived classes that do not need further explicit initialization and require all**

Reimplementing constructors that do not need further initialization is error-prone and

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**the constructors from the base class shall use inheriting constructors.**

// \$Id: A12-1-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

private:

 }; 

{

<span id="page-162-0"></span>};

class B

public:

private:

**See also**

**Rationale**

**Example**

class A

public:

private:

#include <cstdint>

 std::int32\_t x; std::int32\_t y;

// Non-compliant

163 of 397

 }; 

{

 std::int32\_t x; std::int32\_t y;

// Non-compliant

 std::int32\_t x; std::int32\_t y;

B(std::int32\_t x, std::int32\_t y) : x(x + 8), y(y) {}

[common actions for all constructors of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c51-use-delegating-constructors-to-represent-common-actions-for-all-constructors-of-a-class)

**Rule A12-1-6 (required, implementation, automated)**

may lead to using wrong base class constructor accidentally.

A(std::int32\_t x, std::int32\_t y) : x(x + 8), y(y) {}

explicit A(std::int32\_t x) : A(x, 0) {}

explicit B(std::int32\_t x) : x(x + 8), y(0) {}

• C++ Core Guidelines [\[10\]](#page-300-6): C.52: [Use inheriting constructors to import](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c52-use-inheriting-constructors-to-import-constructors-into-a-derived-class-that-does-not-need-further-explicit-initialization) [constructors into a derived class that does not need further explicit initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c52-use-inheriting-constructors-to-import-constructors-into-a-derived-class-that-does-not-need-further-explicit-initialization)

**Destructor of a base class shall be public virtual, public override or protected**

If an object is supposed to be destroyed through a pointer or reference to its base class, the destructor in the base class needs to be virtual. Otherwise, destructors for

Note that if it is prohibited to destroy an object through a pointer or reference to its base

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>17</sup> class B : public A

<sup>20</sup> B(std::int32\_t x, std::int32\_t y) : A(x, y) {}

**Rule A12-4-1 (required, implementation, automated)**

class, the destructor in the base class is supposed to be protected.

<sup>1</sup> // \$Id: A12-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>21</sup> explicit B(std::int32\_t x) : A(x) {}

<sup>18</sup> {

<sup>22</sup> }; 23

<sup>26</sup> {

<sup>29</sup> };

<sup>19</sup> public:

<sup>24</sup> // Compliant

<sup>27</sup> public:

<sup>25</sup> class C : public A

<sup>28</sup> using A::A;

<span id="page-163-0"></span>**Destructors**

**non-virtual.**

derived types will not be invoked.

<sup>5</sup> ~A() // Non-compliant

<sup>9</sup> class B : public A

**Rationale**

**Example**

<sup>2</sup> class A

<sup>6</sup> { <sup>7</sup> } <sup>8</sup> };

<sup>4</sup> public:

164 of 397

<sup>3</sup> {

<sup>10</sup> { <sup>11</sup> }; <sup>12</sup> class C

<sup>13</sup> {

**See also**

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 78 All base classes with a virtual function shall

• HIC++ v4.0 [\[8\]](#page-300-4): [12.2.1 Declare virtual, private or protected the destructor of a](http://www.codingstandard.com/section/12-2-destructors/)

• C++ Core Guidelines [\[10\]](#page-300-6): [C.35: A base class destructor should be either public](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

• C++ Core Guidelines [\[10\]](#page-300-6): [Discussion: Make base class destructors public and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namesd-dtoradiscussion-make-base-class-destructors-public-and-virtual-or-protected-and-nonvirtual)

**If a public destructor of a class is non-virtual, then the class should be**

If a public destructor of a class is non-virtual (i.e. no virtual, override or final keyword), then the class is not supposed to be used as a base class in inheritance hierarchy.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> public:

<sup>19</sup> class D : public C

<sup>25</sup> ~E(); // Compliant

<sup>30</sup> void F1(A\* obj1, C\* obj2)

define a virtual destructor.

[type used as a base class.](http://www.codingstandard.com/section/12-2-destructors/)

[and virtual, or protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

**Rule A12-4-2 (advisory, implementation, automated)**

[virtual, or protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namesd-dtoradiscussion-make-base-class-destructors-public-and-virtual-or-protected-and-nonvirtual)

<sup>33</sup> delete obj1; // Only destructor of class A will be invoked <sup>34</sup> delete obj2; // Both destructors of D and C will be invoked

<sup>27</sup> class F : public E

<sup>24</sup> protected:

<sup>32</sup> // ...

<sup>36</sup> void F2()

**See also**

<sup>38</sup> A\* a = new B; <sup>39</sup> C\* c = new D; <sup>40</sup> F1(a, c);

**declared final.**

**Rationale**

165 of 397

<sup>16</sup> { <sup>17</sup> } <sup>18</sup> };

<sup>20</sup> { <sup>21</sup> }; <sup>22</sup> class E

<sup>23</sup> {

<sup>26</sup> };

<sup>28</sup> { <sup>29</sup> };

<sup>31</sup> {

<sup>35</sup> }

<sup>37</sup> {

<span id="page-164-0"></span><sup>41</sup> }

<sup>15</sup> virtual ~C() // Compliant

Note that a destructor needs to be virtual in a base class in order to correctly destroy

an instance of a derived class through a pointer to the base class.

// its destructor is not virtual, but it is

~A() = default; // Public non-virtual destructor

// because its destructor is not virtual

~B() = default; // Public non-virtual destructor

virtual ~C() = default; // Public virtual destructor

// not declared final

 A& operator=(A const&) = default; A& operator=(A&&) = default;

 B& operator=(B const&) = default; B& operator=(B&&) = default;

// can be used as a base class

 C& operator=(C const&) = default; C& operator=(C&&) = default;

 A(A const&) = default; A(A&&) = default;

// \$Id: A12-4-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

class A // Non-compliant - class A should not be used as a base class because

class B final // Compliant - class B can not be used as a base class, because

class C // Compliant - class C is not final, and its destructor is virtual. It

// class BA : public B // Compilation error - can not derive from final base

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// it is declared final, and it should not be derived

**Example**

public:

A() = default;

{

};

{

};

{

};

 { };

 //{ //};

 { };

// class B

public:

C() = default;

class AA : public A

class CA : public C

void Fn() noexcept

166 of 397

 C(C const&) = default; C(C&&) = default;

public:

B() = default;

 B(B const&) = default; B(B&&) = default;

**All class data members that are initialized by the constructor shall be**

Using the constructor's member initializers is more efficient than assigning a copy of passed values to data members in the constructor's body. Also, it supports the

Note that if a data member is already initialized using member initializer, then changing

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>48</sup> {

53

<sup>56</sup> }

<sup>49</sup> AA obj1; <sup>50</sup> CA obj2;

**See also**

• none

<span id="page-166-0"></span>**Initialization**

**Rationale**

**Example**

<sup>4</sup> class A

<sup>8</sup> { <sup>9</sup> }

<sup>6</sup> public:

<sup>12</sup> private:

<sup>18</sup> public:

167 of 397

<sup>5</sup> {

11

<sup>15</sup> }; <sup>16</sup> class B

<sup>17</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string>

<sup>10</sup> // Implementation

<sup>13</sup> std::int32\_t number; <sup>14</sup> std::string str;

<sup>51</sup> A& ref1 = obj1; <sup>52</sup> C& ref2 = obj2;

<sup>54</sup> ref1.~A(); // Calls A::~A() only

<sup>55</sup> ref2.~C(); // Calls both CA::~CA() and C::~C()

**Rule A12-6-1 (required, implementation, automated)**

programmer to prevent "data usage before initialization" errors.

<sup>1</sup> // \$Id: A12-6-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>7</sup> A(std::int32\_t n, std::string s) : number{n}, str{s} // Compliant

its value in the constructor's body does not violate this rule.

**initialized using member initializers.**

<sup>19</sup> B(std::int32\_t n, std::string s) // Non-compliant - no member initializers

<sup>33</sup> C(std::int32\_t n, std::string s) : number{n}, str{s} // Compliant

<sup>37</sup> str.begin() + 1); // This does not violate the rule

**Rule A12-7-1 (required, implementation, automated)**

• C++ Core Guidelines [\[10\]](#page-300-6): [C.49: Prefer initialization to assignment in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

**If the behavior of a user-defined special member function is identical to implicitly defined special member function, then it shall be defined "=default"**

If a user-defined version of a special member function is the same as would be provided by the compiler, it will be less error prone and more maintainable to replace it with

See: [Implicitly-Defined-Default-Constructor](#page-394-0), [Implicitly-Defined-](#page-394-1)[Copy-Constructor](#page-394-1), [Implicitly-Defined-Move-Constructor](#page-394-2),

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

"=default" definition or leave it undefined to let the compiler define it implicitly.

Note that this rule applies to all special member functions of a class.

<sup>35</sup> n += 1; // This does not violate the rule

<sup>20</sup> {

<sup>23</sup> }

<sup>26</sup> private:

<sup>32</sup> public:

<sup>34</sup> {

<sup>38</sup> }

<sup>41</sup> private:

**See also**

**Rationale**

168 of 397

40

<sup>44</sup> };

25

<sup>29</sup> }; <sup>30</sup> class C

<sup>31</sup> {

<sup>21</sup> number = n; <sup>22</sup> str = s;

<sup>24</sup> // Implementation

<sup>27</sup> std::int32\_t number; <sup>28</sup> std::string str;

<sup>36</sup> str.erase(str.begin(),

<sup>39</sup> // Implementation

<sup>42</sup> std::int32\_t number; <sup>43</sup> std::string str;

[constructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

**or be left undefined.**

<span id="page-167-0"></span>**Construction and destructions**

[Implicitly-Defined-Copy-Assignment-Operator](#page-394-3), [Implicitly-Defined-](#page-394-4)

[Move-Assignment-Operator](#page-394-4), [Implicitly-Defined-Destructor](#page-395-0)

A(std::int32\_t first, std::int32\_t second) : x(first), y(second) {} //

y(oth.y) // Non-compliant - equivalent to the implicitly

oth.y)) // Non-compliant - equivalent to the implicitly

~A() // Non-compliant - equivalent to the implicitly defined destructor

B(std::int32\_t first, std::int32\_t second) : x(first), y(second) {} //

default; // Compliant - equivalent to the copy constructor of class A

 default; // Compliant - equivalent to the move constructor of class A ~B() = default; // Compliant - equivalent to the destructor of class A

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// defined copy constructor

// defined move constructor

 B() {} // Non-compliant - x and y are not initialized // should be replaced with: B() : x{0}, y{0} {}

// -

// \$Id: A12-7-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

**Example**

class A

public:

{

 { }

 { }

 { }

private:

public:

B(B&&) =

169 of 397

 std::int32\_t x; std::int32\_t y;

Compliant B(const B&) =

 }; class B

{

A(A&& oth)

 #include <cstdint> #include <utility>

Compliant

 // anyway, such // a constructor // cannot be // defaulted. A(const A& oth) : x(oth.x),

A() : x(0), y(0) {} // Compliant

: x(std::move(oth.x)),

y(std::move(

 D() : ptr(nullptr) {} // Compliant - this is not equivalent to what the // implicitly defined default constructor would do

// constructor is needed to perform deep copy on ptr variable

// needed to delete allocated memory

**Rule A12-8-1 (required, implementation, automated)**

**classes and data members of a class, without any side effects.**

// class E uses only implicit definitions

D(const D&) = default; // Shallow copy will be performed, user-defined copy

D(D&&) = default; // ptr variable will be moved, so ptr will still point to

~D() = default; // ptr will not be deleted, the user-defined destructor is

class E // Compliant - special member functions definitions are not needed as

• HIC++ v4.0 [\[8\]](#page-300-4): [12.5.2 Define special members =default if the behavior is](http://www.codingstandard.com/rule/12-5-2-define-special-members-default-if-the-behavior-is-equivalent/)

• C++ Core Guidelines [\[10\]](#page-300-6): [C.80: Use =default if you have to be explicit about](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

**Move and copy constructors shall only move and respectively copy base**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 }; class C

{

 }; class D

{

};

 { };

private:

public:

public:

 private: C\* ptr;

**See also**

170 of 397

[equivalent.](http://www.codingstandard.com/rule/12-5-2-define-special-members-default-if-the-behavior-is-equivalent/)

 std::int32\_t x; std::int32\_t y;

 C() = default; // Compliant C(const C&) = default; // Compliant C(C&&) = default; // Compliant

D(C\* p) : ptr(p) {} // Compliant

// the same object

[using the default semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

<span id="page-169-0"></span>**Copying and moving class objects**

It is expected behavior that the move/copy constructors are only used to move/copy the object of the class type and eventually set copied-from or moved-from object to a

Move and copy constructors of an object are frequently called by STL algorithms and containers, so they are not supposed to provide any performance overhead or side

effects that could affect moving or copying the object.

A(A const& oth) : x(oth.x) // Compliant

B(B&& oth) : ptr(std::move(oth.ptr)) // Compliant

x = x % 2; // Non-compliant - unrelated side-effect

 oth.ptr = nullptr; // Compliant - this is not a side-effect, in this // case it is essential to leave moved-from object // in a valid state, otherwise double deletion will

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A12-8-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

**Rationale**

valid state.

**Example**

class A

 { }

public:

private:

public:

{

}

private:

public:

// ...

171 of 397

{

}

 }; class C

{

{

 }; class B

{

 #include <cstdint> #include <utility>

// Implementation

std::int32\_t x;

// Implementation

~B() { delete ptr; }

std::int32\_t\* ptr;

// Implementation

C(C const& oth) : x(oth.x)

// occur.

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 12-8-1 A copy constructor shall only initialize its base

• HIC++ v4.0 [\[8\]](#page-300-4): [12.5.3 Ensure that a user defined move/copy constructor only](http://www.codingstandard.com/rule/12-5-3-ensure-that-a-user-defined-movecopy-constructor-only-movescopies-base-and-member-objects/)

**User-defined copy and move assignment operators should use user-defined**

Using a non-throwing swap operation in the copy and move assignment operators helps to achieve Strong Exception Safety. Each assignment operator is also simplified

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A12-8-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

classes and the nonstatic members of the class of which it is a member.

[moves/copies base and member objects.](http://www.codingstandard.com/rule/12-5-3-ensure-that-a-user-defined-movecopy-constructor-only-movescopies-base-and-member-objects/)

**no-throw swap function.**

**Rule A12-8-2 (advisory, implementation, automated)**

because it does not require check for assignment to itself.

private:

**See also**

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

172 of 397

public:

{

 #include <cstdint> #include <utility>

A(const A& oth)

A(A&& oth) noexcept

A& operator=(const A& oth) & // Compliant

A& operator=(A&& oth) & noexcept // Compliant

// ...

// ...

A tmp(oth);

 Swap(\*this, tmp); return \*this;

 A tmp(std::move(oth)); Swap(\*this, tmp); return \*this;

<span id="page-171-0"></span>};

std::int32\_t x;

• HIC++ v4.0 [\[8\]](#page-300-4): [12.5.6 Use an atomic, non-throwing swap operation to implement](http://www.codingstandard.com/rule/12-5-6-use-an-atomic-non-throwing-swap-operation-to-implement-the-copy-and-move-assignment-operators/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

static void Swap(A& lhs, A& rhs) noexcept

B& operator=(const B& oth) & // Non-compliant

ptr1 = new std::int32\_t(\*oth.ptr1);

// a memory leak of ptr1

B& operator=(B&& oth) & noexcept // Non-compliant

[the copy and move assignment operators](http://www.codingstandard.com/rule/12-5-6-use-an-atomic-non-throwing-swap-operation-to-implement-the-copy-and-move-assignment-operators/)

\*oth.ptr2); // Exception thrown here results in

ptr2 = new std::int32\_t(

 ptr1 = std::move(oth.ptr1); ptr2 = std::move(oth.ptr2);

 std::swap(lhs.ptr1, rhs.ptr1); std::swap(lhs.ptr2, rhs.ptr2);

{

}

private:

public:

{

}

}

{

{

}

private:

**See also**

173 of 397

}

<span id="page-172-0"></span>};

{

 std::int32\_t\* ptr1; std::int32\_t\* ptr2;

if (this != &oth)

return \*this;

return \*this;

 std::int32\_t\* ptr1; std::int32\_t\* ptr2;

if (this != &oth)

 oth.ptr1 = nullptr; oth.ptr2 = nullptr;

 }; class B

{

Except in rare circumstances, an object will be left in an unspecified state after its values has been moved into another object. Accessing data members of such object

It is permitted to access internals of a moved-from object if it is guaranteed to be left in

The following Standard Template Library functions are guaranteed to leave the moved-

• move construction, move assignment, "converting" move construction and

• move construction, move assignment, "converting" move construction,

• move construction and move assignment from a std::unique\_ptr of

• move construction, move assignment, "converting" move construction and

• move construction, move assignment, "converting" move construction and

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A12-8-3 (required, implementation, partially automated)**

**Moved-from object shall not be read-accessed.**

may result in abnormal behavior and portability concerns.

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

• move constructor and move assignment of std::thread type

**Rationale**

**Exception**

**Example**

174 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <iostream> <sup>4</sup> #include <memory>

a well-specified state.

from object in a well-specified state:

std::shared\_ptr type

• std::move() of std::basic\_ios type

<sup>11</sup> std::cout << s1 << "\n"; // Non-compliant - s1 does not contain "string"

<sup>16</sup> std::unique\_ptr<std::int32\_t> ptr1 = std::make\_unique<std::int32\_t>(0);

<sup>18</sup> std::cout << ptr1.get() << std::endl; // Compliant by exception - move <sup>19</sup> // construction of std::unique\_ptr <sup>20</sup> // leaves moved-from object in a

• SEI CERT C++ [\[9\]](#page-300-5): [EXP63-CPP Do not rely on the value of a moved-from object.](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP63-CPP.+Do+not+rely+on+the+value+of+a+moved-from+object)

**Move constructor shall not initialize its class members and base classes**

Data members or base classes initialization in move constructor needs to be done with move semantics. Move construction is an optimization strategy and the copyinitialization for data members and base classes will have negative impact on the

In move constructor, copy initialization for data members of scalar types does not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

program's performance, as well as it does not meet developer expectations.

<sup>1</sup> // \$Id: A12-8-4.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<span id="page-174-0"></span><sup>21</sup> // well-specified state

**Rule A12-8-4 (required, implementation, automated)**

<sup>12</sup> // value after move operation

<sup>17</sup> std::unique\_ptr<std::int32\_t> ptr2{std::move(ptr1)};

<sup>5</sup> #include <string>

<sup>8</sup> std::string s1{"string"}; <sup>9</sup> std::string s2{std::move(s1)};

**using copy semantics.**

<sup>6</sup> void F1()

<sup>10</sup> // ...

<sup>14</sup> void F2()

**See also**

**Rationale**

**Exception**

**Example**

<sup>4</sup> class A

<sup>6</sup> public: <sup>7</sup> // ...

175 of 397

<sup>5</sup> {

violate this rule.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <string>

See: [Scalar-Types](#page-394-5).

<sup>7</sup> {

<sup>13</sup> }

<sup>15</sup> {

<sup>22</sup> }

: x(oth.x), // Compliant by exception, std::int32\_t is of scalar

• SEI CERT C++ [\[9\]](#page-300-5): [OOP11-CPP Do not copy-initialize members or base classes](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP11-CPP.+Do+not+copy-initialize+members+or+base+classes+from+a+move+constructor)

**A copy assignment and a move assignment operators shall handle self-**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

: x(oth.x), // Compliant by exception

**Rule A12-8-5 (required, implementation, automated)**

s(std::move(oth.s)) // Compliant

A(A&& oth)

 { }

private:

 public: // ... B(B&& oth)

 { }

private:

 public: // ... C(C&& oth)

 { }

private:

**See also**

176 of 397

std::int32\_t x = 0;

**assignment.**

std::string s = "Default string";

[from a move constructor.](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP11-CPP.+Do+not+copy-initialize+members+or+base+classes+from+a+move+constructor)

<span id="page-175-0"></span>};

 std::int32\_t x; std::string s;

 }; class C

{

 std::int32\_t x; std::string s;

// type

s(oth.s) // Non-compliant

 }; class B

{

 : x(std::move(oth.x)), // Compliant s(std::move(oth.s)) // Compliant

User-defined copy assignment operator and move assignment operator need to prevent self-assignment, so the operation will not leave the object in an indeterminate state. If the given parameter is the same object as the local object, destroying object-local resources will invalidate them. It violates the copy/move assignment

Note that STL containers assume that self-assignment of an object is correctly handled.

Self-assignment problem can also be solved using swap operators. See rule: [A12-8-2.](#page-171-0)

 aPtr = new A(\*oth.aPtr); // If this is the self-copy case, then // the oth.a\_ptr is already deleted

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Otherwise it may lead to unexpected behavior of an STL container.

// \$Id: A12-8-5.cpp 271773 2017-03-23 13:16:53Z piotr.tanski \$

B& operator=(B const& oth) // Non-compliant

**Rationale**

postconditions.

**Example**

struct A

 public: // ...

 try {

}

{

}

private:

177 of 397

}

 i = oth.i; delete aPtr;

catch (std::bad\_alloc&)

aPtr = nullptr;

return \*this;

 std::int16\_t i = 0; A\* aPtr = nullptr;

{

{

 }; class B

{

 }; class C

{

 #include <cstdint> #include <stdexcept>

 std::int32\_t number; std::int32\_t\* ptr; // Implementation

public:

{

}

{

}

private:

**See also**

**Rationale**

**Example**

178 of 397

}

}

{

<span id="page-177-0"></span>};

if (this != &oth)

 i = oth.i; delete aPtr; aPtr = tmpPtr;

return \*this;

if (this != &oth)

 i = oth.i; delete aPtr; aPtr = tmpPtr;

return \*this;

 std::int16\_t i = 0; A\* aPtr = nullptr;

{

C& operator=(C const& oth) // Compliant

A\* tmpPtr = new A(\*oth.aPtr);

C& operator=(C&& oth) // Compliant

A\* tmpPtr = new A{std::move(\*oth.aPtr)};

• SEI CERT C++ [\[9\]](#page-300-5): [OOP54-CPP Gracefully handle self-assignment.](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP54-CPP.+Gracefully+handle+self-assignment)

**Rule A12-8-6 (required, implementation, automated)**

in "slicing" where only the base sub-objects being copied or moved.

// \$Id: A12-8-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• C++ Core Guidelines [\[10\]](#page-300-6): [C.62: Make copy assignment safe for self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-selfac62-make-copy-assignment-safe-for-self-assignment)

**Copy and move constructors and copy assignment and move assignment operators shall be declared protected or defined "=delete" in base class.**

Invoking copy or move constructor or copy assignment or move assignment operator from the top of a class hierarchy bypasses the underlying implementations. This results

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 #include <memory> #include <utility> #include <vector>

A() = default;

virtual ~A() = 0;

class B : public A

 C() = default; virtual ~C() = 0;

class D : public C

 E() = default; virtual ~E() = 0;

class F : public E

G() = default;

virtual ~G() = default;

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

179 of 397

public:

public:

protected:

public:

class A // Abstract base class

class C // Abstract base class

class E // Abstract base class

class G // Non-abstract base class

 A(A const&) = default; // Non-compliant A(A&&) = default; // Non-compliant

 A& operator=(A const&) = default; // Non-compliant A& operator=(A&&) = default; // Non-compliant

 C(C const&) = default; // Compliant C(C&&) = default; // Compliant C& operator=(C const&) = default; // Compliant C& operator=(C&&) = default; // Compliant

 E(E const&) = delete; // Compliant E(E&&) = delete; // Compliant E& operator=(E const&) = delete; // Compliant E& operator=(E&&) = delete; // Compliant

 G(G const&) = default; // Non-compliant G(G&&) = default; // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

//\*ptr3 = \*ptr4; // Compilation error - copy assignment operator of class C

//\*ptr3 = std::move(\*ptr4); // Compilation error - move assignment operator

//\*ptr5 = \*ptr6; // Compilation error - use of deleted copy assignment

//\*ptr5 = std::move(\*ptr6); // Compilation error - use of deleted move

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 G& operator=(G const&) = default; // Non-compliant G& operator=(G&&) = default; // Non-compliant

\*ptr1 = \*ptr2; // Partial assignment only

\*ptr7 = \*ptr8; // Partial assignment only

\*ptr7 = std::move(\*ptr8); // Partial move only

 I(I const&) = default; // Compliant I(I&&) = default; // Compliant I& operator=(I const&) = default; // Compliant I& operator=(I&&) = default; // Compliant

\*ptr1 = std::move(\*ptr2); // Partial move only

};

 { };

{

class H : public G

void Fn1() noexcept

 A\* ptr1 = &obj1; A\* ptr2 = &obj2;

 C\* ptr3 = &obj3; C\* ptr4 = &obj4;

// is protected

 E\* ptr5 = &obj5; E\* ptr6 = &obj6;

 G\* ptr7 = &obj7; G\* ptr8 = &obj8;

 I() = default; ~I() = default;

class J : public I

180 of 397

// assignment operator

class I // Non-abstract base class

// operator

 H obj7; H obj8;

}

{

};

{

public:

protected:

// of class C is protected

 B obj1; B obj2;

 D obj3; D obj4;

 F obj5; F obj6;

<sup>115</sup> // v1.push\_back(J{}); // Compilation-error on calling a deleted move

<sup>117</sup> // v1.push\_back(I{}); // Compilation-error on calling a deleted move

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 12-8-2 The copy assignment operator shall be

• HIC++ v4.0 [\[8\]](#page-300-4): [12.5.8 Make the copy assignment operator of an abstract class](http://www.codingstandard.com/rule/12-5-8-make-the-copy-assignment-operator-of-an-abstract-class-protected-or-define-it-delete/)

• C++ Core Guidelines [\[10\]](#page-300-6): [C.67: A base class should suppress copying, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-virtualac67-a-base-class-should-suppress-copying-and-provide-a-virtual-clone-instead-if-copying-is-desired)

• C++ Core Guidelines [\[10\]](#page-300-6): C.81: [Use =delete when you want to disable default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

User declared assignment operators differ from built-in operators in a way that they accept rvalues as parameters, which is confusing. Adding & to the function declaration prohibits rvalue parameters and ensures that all of the calls can only be made on lvalue

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 v3.push\_back(std::unique\_ptr<I>{}); // No compilation error v3.push\_back(std::make\_unique<I>()); // No compilation error v3.push\_back(std::make\_unique<J>()); // No compilation error v3.emplace\_back(); // No compilation error

declared protected or private in an abstract class.

[provide a virtual clone instead if "'copying"' is desired.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-virtualac67-a-base-class-should-suppress-copying-and-provide-a-virtual-clone-instead-if-copying-is-desired)

[behavior \(without wanting an alternative\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c81-use-delete-when-you-want-to-disable-default-behavior-without-wanting-an-alternative)

**Rule A12-8-7 (advisory, implementation, automated)**

objects, which results with the same behavior as for built-in types.

**Assignment operators should be declared with the ref-qualifier &.**

<sup>116</sup> // constructor of I class, slicing does not occur

<sup>121</sup> v2.push\_back(J{}); // No compilation error

<sup>123</sup> std::vector<std::unique\_ptr<I>> v3;

[protected or define it =delete.](http://www.codingstandard.com/rule/12-5-8-make-the-copy-assignment-operator-of-an-abstract-class-protected-or-define-it-delete/)

<sup>104</sup> public:

<sup>111</sup> };

<sup>113</sup> {

119

122

<span id="page-180-0"></span><sup>128</sup> }

**See also**

**Rationale**

181 of 397

<sup>105</sup> J() = default; <sup>106</sup> ~J() = default;

<sup>112</sup> void Fn2() noexcept

<sup>114</sup> std::vector<I> v1;

<sup>120</sup> std::vector<J> v2;

<sup>118</sup> // constructor of I class

<sup>107</sup> J(J const&) = default; <sup>108</sup> J(J&&) = default;

<sup>109</sup> J& operator=(J const&) = default; <sup>110</sup> J& operator=(J&&) = default;

Note that this rule applies to all assignment operators, e.g. operator=(), operator\*=(),

// \$Id: A12-8-7.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

F1() \*= 10; // Temporary result of f1() multiplied by 10. No compile-time

• HIC++ v4.0 [\[8\]](#page-300-4): [12.5.7 Declare assignment operators with the ref-qualifier &.](http://www.codingstandard.com/rule/12-5-7-declare-assignment-operators-with-the-ref-qualifier/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// f2() \*= 10; // Compile-time error due to ref-qualifier

// f3() \*= 10; // Compile-time error on built-in type

A& operator\*=(std::int32\_t i) // Non-compliant

B& operator\*=(std::int32\_t) & // Compliant

operator+=.

#include <cstdint>

A() = default;

return \*this;

// ...

A F1() noexcept

return A{};

B() = default;

return \*this;

std::int32\_t F3() noexcept

// error.

int main(int, char\*\*)

// ...

B F2() noexcept

return B{};

return 1;

**Example**

class A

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

182 of 397

}

public:

public:

{

• cppreference.com [\[15\]](#page-300-9): [Assignment operators.](http://en.cppreference.com/w/cpp/language/operator_assignment)

**Rule A13-1-1 (required, implementation, automated)**

User-defined literals permits only following types for parameter lists:

A programmer has limited control on the types of parameters passed to user-defined conversion operators. Also, it is implementation-defined whether fixed-size types from

Note that user-defined literals are not widespread in C++ Standard Library. They are used to convert literals to objects of type std::chrono::duration (i.e. h, min, s, ms, us,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<cstdint> header are compatible with the types allowed by user-defined literals.

<sup>1</sup> // \$Id: A13-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**User-defined literals shall not be used.**

<span id="page-182-0"></span>**Overloading**

**Rationale**

• const char\*

• long double

• char

• wchar\_t

• char16\_t

• char32\_t

**Example**

183 of 397

<sup>5</sup> {

<sup>2</sup> #include <cstdint>

<sup>6</sup> // Implementation <sup>7</sup> return feet;

• unsigned long long int

• const char\*, std::size\_t

• const wchar\_t\*, std::size\_t

• const char16\_t\*, std::size\_t

• const char32\_t\*, std::size\_t

ns), std::complex and basic\_string.

<sup>3</sup> constexpr unsigned long long int operator"" \_ft( <sup>4</sup> unsigned long long int feet) // Non-compliant

<span id="page-182-1"></span>**Overloadable declarations**

// constexpr std::uint64\_t operator"" \_m(std::uint64\_t meters) // Non-compliant

// std::uint64\_t meters = 300\_m; // Compilation error - uint64\_t has

**Rule A13-1-2 (required, implementation, automated)**

**underscore followed by one or more letters.**

 // type, not compatible with user-defined literals. On 64-bit machines, // uint64\_t is defined as unsigned long, and not unsigned long long

**User defined suffixes of the user defined literal operators shall start with**

Suffixes that do not begin with the underscore character are reserved for operators

 // \$Id: A13-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$ constexpr long double operator"" \_m(long double meters) // Compliant

constexpr long double operator"" \_kg(long double kilograms) // Compliant

constexpr long double operator"" m(long double meters) // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}

//{

//}

{

<span id="page-183-0"></span>}

 // // Implementation // return meters;

unsigned long long int feets = 200\_ft;

void Fn() noexcept

// invalid

**See also**

**Rationale**

**Example**

 // Implementation return meters;

 // Implementation return kilograms;

 // Implementation return meters;

// Implementation

184 of 397

 constexpr long double operator"" kilograms( long double kilograms) // Non-compliant

{

}

{

}

{

}

{

provided by the standard library.

• none

**User defined literals operators shall only perform conversion of passed**

It is expected behavior that the user-defined literals operators are only used to convert passed parameters to the type of declared return value. User-defined literals are not

// \$Id: A13-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

constexpr explicit Cube(unsigned long long int v) : volume(v) {}

constexpr explicit Temperature(unsigned long long int k) : kelvins(k) {}

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constexpr Temperature operator"" \_K(unsigned long long int kelvins)

constexpr Cube operator"" \_m3(unsigned long long int volume)

return kilograms;

 long double weight = 20.0\_kg; long double distance = 204.8\_m;

**Rule A13-1-3 (required, implementation, automated)**

supposed to provide any other side-effects.

unsigned long long int volume;

return Cube(volume); // Compliant

unsigned long long int kelvins;

overallDistance += distance;

return Temperature(kelvins); // Compliant

static void SumDistances(std::int32\_t distance)

static std::int32\_t overallDistance = 0;

}

{

}

void Fn()

**See also**

• none

**parameters.**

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

185 of 397

 #include <cstdint> #include <iostream>

struct Temperature

struct Distance

long double kilometers;

Distance operator"" \_m(long double meters)

return Distance(meters / 1000);

void operator"" \_print(const char\* str)

// side-effect

explicit Distance(long double kms) : kilometers(kms) {}

**Rule A13-2-1 (required, implementation, automated)**

**An assignment operator shall return a reference to "this".**

// \$Id: A13-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

A& operator=(const A&) & // Compliant

Returning a type "T&" from an assignment operator is consistent with the C++ Standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

SumDistances(meters); // Non-compliant - function has a side-effect

// does not perform conversion and has a

std::cout << str << '\n'; // Non-compliant - user-defined literal operator

{

};

{

}

{

}

**See also**

**Rationale**

Library.

class A

{

 } }; 

class B

 public: // ...

186 of 397

{

 public: // ...

// ...

return \*this;

{

**Example**

• none

<span id="page-185-0"></span>**Declaration matching**

• HIC++ v4.0 [\[8\]](#page-300-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

• C++ Core Guidelines [\[10\]](#page-300-6): [F.47: Return T& from assignment operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerf-assignment-opaf47-return-t-from-assignment-operators)

**A binary arithmetic operator and a bitwise operator shall return a "prvalue".**

Returning a type "T" from binary arithmetic and bitwise operators is consistent with the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

const B& operator=(const B&) & // Non-compliant - violating consistency

// with standard types

C operator=(const C&) & // Non-compliant

D\* operator=(const D&) & // Non-compliant

[operator matches the built-in counterparts.](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**Rule A13-2-2 (required, implementation, automated)**

// \$Id: A13-2-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

{

 } }; 

class C

{

 } }; 

class D

{

<span id="page-186-0"></span> } };

 public: // ...

// ...

**See also**

**Rationale**

**Example**

187 of 397

C++ Standard Library.

See: [prvalue](#page-394-6).

#include <cstdint>

return this;

{

 public: // ...

// ...

return \*this;

{

// ...

return \*this;

A operator+(A const&, A const&) noexcept // Compliant

A operator&(A const&, A const&)noexcept // Compliant

std::int32\_t operator/(A const&, A const&) noexcept // Compliant

const A operator-(A const&, std::int32\_t) noexcept // Non-compliant

• HIC++ v4.0 [\[8\]](#page-300-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

Returning a type "bool" from a relational operator is consistent with the C++ Standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A\* operator|(A const&, A const&) noexcept // Non-compliant

[operator matches the built-in counterparts.](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**Rule A13-2-3 (required, implementation, automated) A relational operator shall return a boolean value.**

// \$Id: A13-2-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

bool operator==(A const&, A const&) noexcept // Compliant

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

<span id="page-187-0"></span>}

class A

return A{};

return 0;

return A{};

return A{};

**See also**

**Rationale**

Library.

class A

188 of 397

 { }; 

{

**Example**

#include <cstdint>

return new A{};

<sup>12</sup> bool operator<(A const&, A const&) noexcept // Compliant

<sup>24</sup> A operator>=(A const&, A const&) noexcept // Non-compliant

[operator matches the built-in counterparts.](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**Rule A13-3-1 (required, implementation, automated)**

developer's confusion on which function will be called.

"=delete" does not violate this rule.

<sup>16</sup> bool operator!=(A const& lhs, A const& rhs) noexcept // Compliant

<sup>20</sup> std::int32\_t operator>(A const&, A const&) noexcept // Non-compliant

<sup>28</sup> const A& operator<=(A const& lhs, A const& rhs) noexcept // Non-compliant

• HIC++ v4.0 [\[8\]](#page-300-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**A function that contains "forwarding reference" as its argument shall not be**

A template parameter that is declared "T&&" (Scott Meters called it a "universal reference", while C++ Language Standard calls it a "forwarding reference") will deduce for any type. Overloading functions with "forwarding reference" argument may lead to

Declaring an overloading function that takes a "forwarding reference" parameter to be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A13-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>10</sup> return true;

<sup>14</sup> return false;

<sup>22</sup> return -1;

<sup>26</sup> return A{};

<sup>30</sup> return lhs;

<span id="page-188-0"></span>**Overload resolution**

**overloaded.**

**Rationale**

**Exception**

**Example**

189 of 397

**See also**

<sup>18</sup> return !(operator==(lhs, rhs));

<sup>11</sup> }

<sup>13</sup> {

<sup>15</sup> }

<sup>17</sup> {

<sup>19</sup> }

<sup>21</sup> {

<sup>23</sup> }

<sup>25</sup> {

<sup>27</sup> }

<sup>29</sup> {

<sup>31</sup> }

<sup>8</sup> std::int32\_t&& t) noexcept // Non-compliant - overloading a function with

<sup>9</sup> // forwarding reference

<sup>16</sup> void F2(std::int32\_t&) = delete; // Compliant by exception

**Rule A13-5-1 (required, implementation, automated)**

<sup>26</sup> // f2(x); // Compilation error, the overloading function is deleted

• HIC++ v4.0 [\[8\]](#page-300-4): [13.1.2 If a member of a set of callable functions includes a](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/) [universal reference parameter, ensure that one appears in the same position for](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/)

• Effective Modern C++ [\[12\]](#page-300-12): Item 26. Avoid overloading on universal references.

**If "operator[]" is to be overloaded with a non-const version, const version**

A non-const overload of the subscript operator allows an object to be modified, by returning a reference to member data, but it does not allow reading from const objects. The const version of "operator[]" needs to be implemented to ensure that the operator

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>2</sup> #include <cstdint> <sup>3</sup> template <typename T>

<sup>12</sup> template <typename T>

<sup>18</sup> int main(int, char\*\*)

<sup>20</sup> std::int32\_t x = 0;

<sup>5</sup> { <sup>6</sup> }

<sup>10</sup> { <sup>11</sup> }

<sup>14</sup> { <sup>15</sup> }

17

<sup>19</sup> {

<sup>27</sup> }

**See also**

**Rationale**

190 of 397

<sup>7</sup> void F1(

<sup>4</sup> void F1(T&& t) noexcept(false)

<sup>13</sup> void F2(T&& t) noexcept(false)

<sup>21</sup> F1(x); // Calls f1(T&&) with T = int& <sup>22</sup> F1(+x); // Calls f1(std::int32\_t&&) <sup>23</sup> F1(0); // Calls f1(std::int32\_t&&)

<sup>25</sup> F2(0); // Calls f2(T&&) with T = int

[all other members.](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/)

**shall also be implemented.**

can be invoked on a const object.

<span id="page-189-0"></span>**Overloaded operators**

<sup>24</sup> F1(0U); // Calls f1(T&&) with T = unsigned int

Note that one can provide a const version of operator[] (to support read-only access to

// \$Id: A13-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

std::int32\_t index) // Compliant - non-const version

std::int32\_t index) const // Compliant - const version

elements), but without a non-const version.

**Example**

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

std::int32\_t container[maxSize];

};

{

}

{

<span id="page-190-0"></span>};

public:

private:

**See also**

191 of 397

{

 #include <cstdint> class Container1

std::int32\_t& operator[](

std::int32\_t operator[](

return container[index];

return container[index];

std::int32\_t container[maxSize];

 e = c2[0]; // Const version called // c2[0] = 20; // Compilation error

static constexpr std::int32\_t maxSize = 10;

[implement both const and non-const versions.](http://www.codingstandard.com/rule/13-2-4-when-overloading-the-subscript-operator-operator-implement-both-const-and-non-const-versions/)

static constexpr std::int32\_t maxSize = 10;

 std::int32\_t e = c1[0]; // Non-const version called c1[0] = 20; // Non-const version called

class Container2 // Non-compliant - only non-const version of operator[]

std::int32\_t& operator[](std::int32\_t index) { return container[index]; }

• HIC++ v4.0 [\[8\]](#page-300-4): [13.2.4 When overloading the subscript operator \(operator\[\]\)](http://www.codingstandard.com/rule/13-2-4-when-overloading-the-subscript-operator-operator-implement-both-const-and-non-const-versions/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Without explicit keyword, a single user defined conversion can be invoked in a standard

**Rule A13-5-2 (required, implementation, automated)**

conversion sequence, which can lead to accidental errors.

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>7</sup> private: <sup>8</sup> double d;

<sup>11</sup> int main(void)

<sup>19</sup> return 0;

**See also**

**Rationale**

192 of 397

<sup>15</sup> double tmp1{a};

<sup>17</sup> // precision loss

<span id="page-191-0"></span>**Build-in operators**

<sup>5</sup> explicit A(double d) : d(d) {}

<sup>3</sup> {

<sup>9</sup> }; 10

<sup>12</sup> {

14

18

<sup>20</sup> }

**All user-defined conversion operators shall be defined explicit.**

<sup>1</sup> // \$Id: A13-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>13</sup> A a{3.1415926535897932384626433832795028841971693993751058209749445923078};

<sup>16</sup> // float tmp2{a}; //compilation error instead of worning, prevents from data

• HIC++ v4.0 [\[8\]](#page-300-4): 12.1.1: [Do not declare implicit user defined conversions.](http://www.codingstandard.com/rule/12-1-1-do-not-declare-implicit-user-defined-conversions/)

**Digit sequences separators ' shall only be used as follows: (1) for decimal, every 3 digits, (2) for hexadecimal, every 2 digits, (3) for binary, every 4 digits.**

Since C++14 Language Standard it is allowed (optionally) to separate any two digits in digit sequences with separator '. However, to meet developer expectations, usage of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

separator in integer and floating-point digit sequences should be unified:

• C++ Core Guidelines [\[10\]](#page-300-6): C.164: [Avoid conversion operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c164-avoid-conversion-operators)

**Rule A13-6-1 (required, implementation, automated)**

<sup>6</sup> explicit operator double() const { return d; } // Compliant

• for decimal values, separator can be placed every 3 digits, e.g. 3'000'000,

• for hexadecimal values, separator can be placed every 2 digits, e.g.

• for binary values, separator can be placed very 4 digits, e.g. 0b1001'1101'0010

<sup>1</sup> // \$Id: A13-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• ISO 26262-6 [\[4\]](#page-300-14): 8.4.4 e) readability and comprehensibility

**Rule A14-1-1 (advisory, implementation, non-automated)**

without having any information about the specific class.

**A template should check if a specific template argument is suitable for this**

If a template class or function requires specific characteristics from a template type (e.g. if it is move constructible, copyable, etc.), then it needs to check whether the type matches the requirements to detect possible faults. The goal of this rule is to ensure that a template defines all of the preconditions that a template argument needs to fulfill

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 std::uint32\_t decimal1 = 3'000'000; // Compliant std::uint32\_t decimal2 = 4'500; // Compliant std::uint32\_t decimal3 = 54'00'30; // Non-compliant float decimal4 = 3.141'592'653; // Compliant float decimal5 = 3.1'4159'265'3; // Non-compliant std::uint32\_t hex1 = 0xFF'FF'FF'FF; // Compliant std::uint32\_t hex2 = 0xFAB'1'FFFFF; // Non-compliant std::uint8\_t binary1 = 0b1001'0011; // Compliant std::uint8\_t binary2 = 0b10'00'10'01; // Non-compliant

3.141'592'653

0xFF'FF'FF'FF

**Example**

<sup>4</sup> {

<sup>14</sup> }

**See also**

• none

<span id="page-192-0"></span>**Templates**

**template.**

**Rationale**

193 of 397

<span id="page-192-2"></span>**Template parameters**

<span id="page-192-1"></span>**General**

<sup>2</sup> #include <cstdint> <sup>3</sup> void Fn() noexcept

This can be achieved in compile time using static\_assert assertion.

// \$Id: A14-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

"Given template type is not copy constructible."); // Compliant

"Given template type is not trivially copy constructible.");

"Given template type is not trivially move constructible.");

"Given template type is not trivially copy assignable.");

"Given template type is not trivially move assignable.");

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

static\_assert(std::is\_trivially\_copy\_constructible<T>(),

static\_assert(std::is\_trivially\_move\_constructible<T>(),

static\_assert(std::is\_trivially\_copy\_assignable<T>(),

static\_assert(std::is\_trivially\_move\_assignable<T>(),

**Example**

class A

public:

{

 }; class B

{

};

{

}

{

class C

public:

#include <utility>

 A() = default; ~A() = default;

A(A&&) = delete;

B() = default;

B(B&&) = default;

template <typename T>

template <typename T>

// Compliant

// Compliant

// Compliant

// Compliant

public:

194 of 397

static\_assert(

A(A const&) = delete;

B(B const&) = default;

A& operator=(A const&) = delete;

B& operator=(B const&) = default;

void F1(T const& obj) noexcept(false)

std::is\_copy\_constructible<T>(),

B& operator=(B&&) = default;

A& operator=(A&&) = delete;

 D(D const&) = default; // Non-compliant - T may not be copyable D& operator=(D const&) = default; // Non-compliant - T may not be copyable D(D&&) = default; // Non-compliant - T may not be movable D& operator=(D&&) = default; // Non-compliant - T may not be movable

// f1<A>(a); // Class A is not copy constructible, compile-time error

// D<A> d2 = d1; // Class D can not be copied, because class A is not

// C<A> c1; // Class A can not be used for template class C, compile-time

// D<A> d3 = std::move(d1); // Class D can not be moved, because class A is

• C++ Core Guidelines [\[10\]](#page-300-6): [T.150: Check that a class matches a concept using](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

F1<B>(b); // Class B is copy constructible

// copyable, compile=time error occurs

// not movable, compile-time error occurs

C<B> c2; // Class B can be used for template class C

C() = default;

};

{

};

{

 private: T c;

class D

public:

 private: T d;

 A a; B b;

// occurs

D<A> d1;

 D<B> d4; D<B> d5 = d4;

**See also**

195 of 397

}

C(C&&) = default;

template <typename T>

D() = default;

void F2() noexcept

// error occurs

D<B> d6 = std::move(d4);

[static\\_assert.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

<span id="page-194-0"></span>**Template declarations**

C(C const&) = default;

C& operator=(C const&) = default;

C& operator=(C&&) = default;

**A copy constructor shall be declared when there is a template constructor**

Note: Move constructor will not be generated implicitly if a user defines a copy

**A copy assignment operator shall be declared when there is a template**

**In a class template with a dependent base, any name that may be found in**

**A type used as a template argument shall provide all members that are used**

If a type used as a template argument does not provide all the members used by the template, the instantiation of the template will result in an ill-formed program. It is not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

clear for developer whether the template should be used with the type.

<sup>1</sup> // \$Id: A14-7-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**that dependent base shall be referred to using a qualified-id or this->.**

**assignment operator with a parameter that is a generic parameter.**

**Rule M14-5-2 (required, implementation, automated)**

**with a single parameter that is a generic parameter.**

**Rule M14-5-3 (required, implementation, automated)**

**Rule M14-6-1 (required, implementation, automated)**

**Rule A14-7-1 (required, implementation, automated)**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**by the template.**

**Rationale**

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

196 of 397

<sup>4</sup> {

<sup>2</sup> #include <cstdint>

<span id="page-195-1"></span>**Template instantiation and specialization**

<span id="page-195-0"></span>**Name resolution**

constructor.

void SetProperty(std::int32\_t x) noexcept { property = x; }

D<A> d1; // Compliant - struct A provides all needed members

// d2.f2(); // Compilation error - no 'property' in struct B

D<C> d3; // Non-compliant - struct C does not provide property

// d3.F2(); // Compilation error - no property in struct C

D<B> d2; // Non-compliant - struct B does not provide needed members

// d2.f3(); // Compilation error - no member named 'doSomething' in struct

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void DoSomething() noexcept {}

void DoSomething() noexcept {}

std::int32\_t property;

template <typename T>

t.SetProperty(0);

t.DoSomething();

void Fn() noexcept

};

 { }; class C

{

};

{

private:

struct B

public:

class D

{

}

{

 } }; 

{

<span id="page-196-0"></span>}

public:

T t;

void F3()

T t;

 d1.F1(); d1.F2(); d1.F3();

d2.F1();

d3.F1();

d3.F3();

**See also**

197 of 397

// B

 void F1() {} void F2()

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 14-7-2 (Required) For any given template specialization, an explicit instantiation of the template with the template arguments used in the specialization shall not render the program ill-formed.

**All partial and explicit specializations for a template shall be declared in the**

Note: If no partial or explicit specializations for a template are needed, then they do

**The set of function overloads should not contain function templates,**

If a function template or function specialization and a non-template overloading function are equivalent after overload resolution, the non-template overloading function will be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

chosen by the compiler. This may be inconsistent with developer expectations.

This rule does not apply to copy constructors or copy assignment operators.

<sup>1</sup> // \$Id: A14-8-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule M14-7-3 (required, implementation, automated)**

**same file as the declaration of their primary template.**

**Rule M14-8-1 (required, implementation, automated)**

**Rule A14-8-1 (advisory, implementation, automated)**

**Overloaded function templates shall not be explicitly specialized.**

**functions specializations and non-template overloading functions.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

not have to be declared.

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

**Exception**

**Example**

<sup>4</sup> void F1(T t)

198 of 397

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> template <typename T>

<sup>6</sup> // Implementation

<sup>8</sup> void F1(std::int16\_t n)

<span id="page-197-0"></span>**Function template specializations**

// Implementation

std::int16\_t x = 0;

template <typename T>

// Implementation

// Implementation

// Implementation

void Fn2() noexcept

void F2(std::int16\_t n)

std::int16\_t x = 0;

F2<std::int16\_t>(x +

void F3(std::int16\_t n)

void F3(std::int32\_t n)

std::int16\_t x = 0;

template <typename T>

void F4(T t)

199 of 397

// Implementation

// Implementation

void Fn3() noexcept

void F2<std::int16\_t>(std::int16\_t n)

void F2(T t)

template <>

 F1(x); // F1(std::int16\_t) is called F1(x + 10); // F1(T) is called with T = int

 F2(x); // f2(std::int16\_t) is called F2(x + 10); // f2(T) is called with T = int

 F3(x); // f3(std::int16\_t) is called F3(x + 10); // f3(std::int32\_t) is called

F2<>(x + 10); // explicit call to f2(T) with T = int

F2<>(x); // explicit call to f2<std::int16\_t>(std::int16\_t)

10); // explicit call to f2<std::int16\_t>(std::int16\_t)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

F1<>(x); // explicit call to F1(T) with T = short int

F1<>(x + 10); // explicit call to F1(T) with T = int

void Fn1() noexcept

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

}

{

}

{

}

{

<sup>71</sup> F4(x); // f4(T) with T = short int is called

<sup>73</sup> F4<std::int16\_t>(x + 100); // explicit call to f4(T) with T = short int

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 14-8-2 (Advisory) The viable function set for a function call should either contain no function specializations, or only contain function

"The exception handling mechanism can provide an effective and clear means of handling error conditions, particularly where a function needs to return both some desired result together with an indication of success or failure. However, because of its ability to transfer control back up the call tree, it can also lead to code that is difficult to understand. Hence it is required that the mechanism is only used to capture behavior that is in some sense undesirable, and which is not expected to be seen in

"The preferred mechanism for reporting errors in a C++ program is exceptions rather than using error codes. A number of core language facilities, including dynamic\_cast, operator new(), and typeid, report failures by throwing exceptions. In addition, the C++ standard library makes heavy use of exceptions to report several different kinds of failures. Few C++ programs manage to avoid using some of these facilities." [ISO C++

Consequently, C++ programs need to be prepared for exceptions to occur and need to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>72</sup> F4(x + 10); // f4(T) with T = int is called

<sup>61</sup> // Implementation

<sup>66</sup> // Implementation

<sup>70</sup> std::int16\_t x = 0;

specializations.

<span id="page-199-0"></span>**Exception handling**

Core Guidelines].

200 of 397

handle each appropriately.

**Challenges of using exceptions**

**Advantages of using exceptions**

normal program execution." [MISRA C++ 2008]

**Issue: Solution:**

<sup>68</sup> void Fn4() noexcept

<sup>64</sup> void F4<std::int16\_t>(std::int16\_t n)

<sup>62</sup> }

<sup>65</sup> {

<sup>67</sup> }

<sup>69</sup> {

<sup>74</sup> }

**See also**

<sup>63</sup> template <>

Correctness of the exception handling Exception handling mechanism is implemented by

Hidden control flow ISO 26262-6 (Table \*) recommends "no hidden

Additional exit point from functions ISO 26262-6 (Table \*) highly recommends "one

safety requirements.

assigned task.

to maintain.

Code readability If exceptions are used correctly, in particularly by

Impact on runtime performance If a function does not throw an exception (i.e. error

thrown.

Impact on worst-case execution time The [A15-0-7](#page-215-0) rule requires that the

— AUTOSAR CONFIDENTIAL —

Exception safety and program state consistency after exception is

thrown

201 of 397

AUTOSAR AP Release 17-10

the compiler (by its library functions and machine code generator) and defined by the C++ Language Standard. Rule [A1-2-1](#page-31-0) requires that the compiler (including its exception handling routines), when used for safety-related software, meets appropriate

data flow or control flow" for ASIL A software and highly recommends it for ASIL B/C/D. Therefore, the Rule [A15-0-1](#page-202-0) prohibits the usage of exceptions for normal control flow of software - they are allowed only for errors where a function failed to perform its

entry and one exit point in subprograms and functions" for ASIL A software. Therefore, the Rule [A15-0-1](#page-202-0) prohibits the usage of exceptions for normal control flow of software - they are allowed only for errors where a function failed to perform its assigned task. Moreover, AUTOSAR C++ Coding Guidelines does not force developers to strictly follow single-point of exit approach as it does not necessarily make the code more readable or easier

using checked and unchecked exception types, see Rules: [A15-0-4](#page-210-0) and [A15-0-5,](#page-212-0) the code is easier to read and maintain than if using error codes. It avoids

The Rule [A15-0-2](#page-205-0) requires that functions provide at least "basic exception safety" (Note: this C++ term

conditions do not occur), then there could be a little overhead due to exception handling mechanism initialization. However, some compilers offer "zero cost exception handling", which means that there is no performance overhead if the exception is not

exception handling mechanism provides real-time implementation. Note that this is not the case for e.g. GCC compiler that allocates dynamic memory on throwing an exception. However, it is possible to

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

fix it simply by avoiding memory allocation.

nesting if/else error-checking statements.

is not related to functional safety)

Maturity of exceptions Exceptions are a widespread concept in several

Tool support There are several tools that support exceptions well:

exceptions.

**Table 6.1: Challenges of exceptions usage**

Like MISRA introduces a concept of "underlying type", AUTOSAR C++14 Guidelines introduces a concept of unchecked and checked exceptions. This is based on the classification used in Java language, having as a goal an efficient, complete and consistent way of specifying the exceptions. There are therefore two exclusive

• Unchecked Exceptions: Used to represent errors that a program can not recover from, so they are not supposed to be declared by functions nor caught by caller functions. These are all exceptions (either built-in or user-defined) that are

• Checked Exceptions: Used to represent errors that are expected and reasonable to recover from, so they are supposed to be declared by functions and caught and handled. These are all standard and user-defined exceptions that are not classified as "unchecked", i.e. they are instances or subclasses of one of the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

instances or subclasses of one of the following standard exception type:

Appropriate usage of exceptions in

**Checked and unchecked exceptions**

categories of exceptions:

**–** logic\_error

**–** bad\_typeid

**–** bad\_weak\_ptr

**–** bad\_exception

following standard exception type:

**–** bad\_function\_call

**–** bad\_cast

**–** bad\_alloc

**–** exception

202 of 397

implementation

AUTOSAR AP Release 17-10

programming languages, not only in C++, but also in e.g. Ada, Java, Modula-3, ML, OCaml, Python,

compilers (e.g. gcc, clang, visual studio), IDEs (e.g. eclipse, clion, visual studio), static analysis tools (e.g. QA C++, Coverity Prevent) and compiler

Exceptions need to be used properly in the code, therefore this document specifies almost 40 precise rules defining how to code using exceptions, in particular defining the rules for checked/unchecked

Ruby, C#, Lisp, Eiffel, and Modula-2.

validation suites (e.g. supertest).

"Checked exceptions are a wonderful feature of the Java programming language. Unlike return codes, they force the programmer to deal with exceptional conditions,

The following sections specify several specific rules defining the usage of exceptions,

**A function shall not exit with an exception if it is able to complete its task.**

"The notion of an exception is provided to help get information from the point where an error is detected to a point where it can be handled. A function that cannot cope with a problem throws an exception, hoping that its (direct or indirect) caller can handle the problem. A function that wants to handle a kind of problem indicates that by catching

Exceptions are only supposed to be used to capture incorrect, and which is not expected to be seen in normal program, execution. Using exception handling mechanism to transfer control back up the call stack, in error-free situation, leads to code that is difficult to understand and significantly less efficient than returning from a

Note that most of the monitoring or supervision functions are not supposed to throw an

<sup>1</sup> //% \$Id: A15-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>15</sup> "Computed CRC is invalid."); // Non-compliant - CheckMessageCRC()

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>16</sup> // was able to perform

greatly enhancing reliability." [Effective Java 2nd Edition [\[14\]](#page-300-15)]

in particular concerning the use of unchecked and checked exceptions.

**Rule A15-0-1 (required, implementation, non-automated)**

the corresponding exception." [The C++ Programming Language [\[13\]](#page-300-16)]

**–** runtime\_error

<span id="page-202-0"></span>**General**

**Rationale**

function.

**Example**

<sup>8</sup> {

<sup>13</sup> {

203 of 397

11

 #include <fstream> #include <stdexcept> #include <string> #include <vector>

exception when an error is detected.

<sup>6</sup> std::uint8\_t ComputeCrc(std::string& msg); <sup>7</sup> bool IsMessageCrcCorrect1(std::string& message)

<sup>10</sup> std::uint8\_t receivedCRC = message.at(0);

<sup>12</sup> if (computedCRC != receivedCRC)

<sup>14</sup> throw std::logic\_error(

<sup>9</sup> std::uint8\_t computedCRC = ComputeCrc(message);

// its task, nothing exceptional about its invalid result

false; // Compliant - if CRC is not correct, then return "false"

 throw std::logic\_error("Preconditions are not met."); // Compliant - // SendData() was // not able to // perform its

 "Timeout on sending a message has been reached."); // Compliant - // SendData() // did not // perform its

std::int32\_t FindIndex(std::vector<std::int32\_t>& v, std::int32\_t x) noexcept

if (v.at(i) == x) // v.at() throws an std::out\_of\_range exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// task

// task

bool IsMessageCrcCorrect2(std::string& message)

std::uint8\_t receivedCRC = message.at(0);

if (computedCRC != receivedCRC)

void SendData(std::string message)

bool sendTimeoutReached = false;

throw std::runtime\_error(

std::size\_t size = v.size();

for (std::size\_t i = 0U; i < size; ++i)

std::uint8\_t computedCRC = ComputeCrc(message);

}

return true;

isCorrect =

return isCorrect;

if (message.empty())

// Implementation

if (sendTimeoutReached)

bool isCorrect = true;

}

{

}

{

{

}

{

 } }

 try {

{

204 of 397

{

{

}

throw i; // Non-compliant - nothing exceptional about finding a

foundIdx) // Non-compliant - nothing exceptional about finding a

e) // Compliant - std::out\_of\_range error shall be handled

 "File cannot be opened"); // Compliant - error on opening a // file is an exceptional case

"Cannot read from file"); // Compliant - error on reading from

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// file is an exceptional case

{

 } } }

catch (std::size\_t

return foundIdx;

return -1;

return -1;

catch (std::out\_of\_range&

if (!file.is\_open())

char c = file.get();

catch (std::exception& e)

return false;

return true;

205 of 397

if (!file.good())

throw std::runtime\_error(

throw std::runtime\_error(

}

{

 try {

{

}

{

 } }

{

}

{

}

{

}

// value in vector

// value in vector

bool ReadFile(std::string& filename) noexcept

std::ifstream file(filename, std::ios\_base::in);

std::uint32\_t x) // Non-compliant - inefficient and less readable version

std::uint32\_t x) // Compliant - the same functionality as fn1() function

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-0-1 (Document) Exceptions shall only be used for error

• Effective Java 2nd Edition [\[14\]](#page-300-15): [Item 57: Use exceptions only for exceptional](http://jtechies.blogspot.com/2012/07/item-57-use-exceptions-only-for.html)

**At least the basic guarantee for exception safety shall be provided for all operations. In addition, each function may offer either the strong guarantee**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[10\]](#page-300-6): [E.3: Use exceptions for error handling only](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

• The C++ Programming Language [\[13\]](#page-300-16), 13.1.1. Exceptions

**Rule A15-0-2 (required, implementation, partially automated)**

// than its obvious alternative, e.g. fn2()

}

{

void Fn1(

// function

if (x < 10)

throw 10;

// Action "A"

// Action "B"

// Action "B"

// Action "A"

handling.

[conditions](http://jtechies.blogspot.com/2012/07/item-57-use-exceptions-only-for.html)

**or the nothrow guarantee**

catch (std::int32\_t y)

 try {

{

}

}

{

 } }

{

 } else {

<span id="page-205-0"></span> } }

**See also**

206 of 397

{

void Fn2(

if (x < 10)

Exceptions introduce additional data flow into a program. It is important to consider all the effects of code taking such paths to always recover from an exception error properly

"Well-designed functions are exception safe, meaning they offer at least the basic exception safety guarantee (i.e., the basic guarantee). Such functions assure callers that even if an exception is thrown, program invariants remain intact (i.e., no data structures are corrupted) and no resources are leaked. Functions offering the strong exception safety guarantee (i.e., the strong guarantee) assure callers that if an exception arises, the state of the program remains as it was prior to the call." [effective

The C++ standard library always provides one of the following guarantees for its

• Basic guarantee for all operations: The basic invariants of all objects are maintained, and no resources, such as memory, are leaked. In particular, the basic invariants of every built-in and standard-library type guarantee that you can

• Strong guarantee for key operations: in addition to providing the basic guarantee,

• Nothrow guarantee for some operations: in addition to providing the basic

guarantee, some operations are guaranteed not to throw any exception.

Nothrow means in this context that the function not only does not exit with an exception,

<sup>1</sup> //% \$Id: A15-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> CopyBad(rhs); // Non-compliant - if an exception is thrown, an object

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>11</sup> CopyGood(rhs); // Compliant - full object will be properly copied or

<sup>10</sup> // will be left in an indeterminate state

<sup>12</sup> // none of its properties will be changed

operations, the same needs to be followed by code compliant to the guidelines. "

destroy an object or assign to it after every standard-library operation

either the operation succeeds, or it has no effect.

but also that internally an exception cannot occur.

**Rationale**

modern c++]

**Example**

<sup>4</sup> class C1

<sup>6</sup> public:

<sup>8</sup> {

<sup>13</sup> }

<sup>16</sup> {

<sup>18</sup> {

207 of 397

<sup>5</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <cstring>

<sup>7</sup> C1(const C1& rhs)

<sup>14</sup> ~C1() { delete[] e; }

<sup>17</sup> if (this != &rhs)

<sup>15</sup> void CopyBad(const C1& rhs)

and always preserve object's invariants.

" [C++ Programming Reference]

e = nullptr; // e changed before the block where an exception can

s = rhs.s; // s changed before the block where an exception can be

e = new std::int32\_t[s]; // If an exception will be thrown

eTmp = new std::int32\_t[rhs.s]; // If an exception will be thrown

// object will be left unchanged

 C2() : a1(new A), a2(new A) // Non-compliant - if a2 memory allocation // fails, a1 will never be deallocated

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::memcpy(eTmp, rhs.e, rhs.s \* sizeof(std::int32\_t));

 // here, the // object will be left in an indeterminate

// here, the

std::memcpy(e, rhs.e, s \* sizeof(std::int32\_t));

delete[] e;

if (s > 0)

// state

if (rhs.s > 0)

 delete[] e; e = eTmp; s = rhs.s;

 std::int32\_t\* e; std::size\_t s;

A() = default;

{

 } } }

{

{

}

}

private:

public:

class C2

public:

private:

208 of 397

 { }

 }; class A

{

};

{

// be thrown

// thrown

void CopyGood(const C1& rhs)

std::int32\_t\* eTmp = nullptr;

a2 = new A; // If memory allocation for a2 fails, catch-block will

• SEI CERT C++ [\[9\]](#page-300-5): [ERR56-CPP. Guarantee exception safety](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR56-CPP.+Guarantee+exception+safety)

**Exception safety guarantee of a called function shall be considered.**

Supplying an external function with an object that throws an exception on specific operations (e.g. in special member functions) may lead to function's unexpected

Note that the result of a function call supplied with an object which throws on specific operations may differ when the function guarantees the basic exception safety and the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A15-0-3 (required, implementation, non-automated)**

//% \$Id: A15-0-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

 A\* a1; A\* a2;

class C3

public:

 try {

}

{

 } }

 private: A\* a1; A\* a2;

**See also**

**Rationale**

behavior.

**Example**

209 of 397

strong exception safety.

<span id="page-208-0"></span>};

a1 = new A;

catch (...)

throw;

 delete a1; a1 = nullptr; delete a2; a2 = nullptr;

{

C3() : a1(nullptr), a2(nullptr) // Compliant

// deallocate a1

};

{

explicit A(std::int32\_t value) noexcept(false) : x(value)

throw std::invalid\_argument("Constructor: Invalid Argument");

std::vector<A> vec1; // Constructor and assignment operator of A class

vec1.push\_back(A(i)); // Constructor of A class will not throw for

 0); // Non-compliant - constructor A(0) throws in an // emplace() method of std::vector. This leads to // unexpected result of emplace() method. Throwing an // exception inside an object constructor in emplace() // leads to duplication of one of vector's elements.

// Vector invariants are valid and the object is destructible.

vec2.push\_back(A(i)); // Compliant - constructor of A(0) throws for

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 #include <cstdint> #include <stdexcept> #include <vector>

if (x == 0)

std::int32\_t x;

int main(int, char\*\*)

constexpr std::int32\_t limit = 10;

vec1.emplace(vec1.begin(),

catch (std::invalid\_argument& e)

// Handle an exception

 std::vector<A> vec2; vec2.reserve(limit);

// throw exceptions

for (std::int32\_t i = 1; i < limit; ++i)

// value from 1 to 10

for (std::int32\_t i = limit - 1; i >= 0; --i)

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

}

}

{

}

 try {

{

210 of 397

 // i = 0, but in this case strong exception // safety is guaranteed. While push\_back() // offers strong exception safety guarantee, // push\_back can only succeed to add a new // element or fails and does not change the

<sup>58</sup> // container

**Rule A15-0-4 (required, implementation, non-automated)**

instances of unchecked exceptions category. Such problems include:

It is not possible to recover from such errors in a meaningful way.

<sup>1</sup> //% \$Id: A15-0-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>5</sup> class InvalidArguments : public std::logic\_error // Compliant - invalid <sup>6</sup> // arguments error is <sup>7</sup> // "unchecked" exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**caller cannot reasonably be expected to recover.**

**Unchecked exceptions shall be used to represent errors from which the**

Problems that are unpreventable and not expected by the caller are represented with

• Software errors, i.e. preconditions/postconditions violations, arithmetic errors, failed assertions, sanity checks or invalid variable access, that in C++ are represented by logic\_error, bad\_exception, bad\_cast and bad\_typeid exceptions

• Internal errors of the executable (like VirtualMachineError of Java language), that in C++ are represented by bad\_alloc and bad\_array\_new\_length exceptions

<sup>61</sup> catch (std::invalid\_argument& e)

<sup>63</sup> // Handle an exception

or their subclasses

<sup>10</sup> using std::logic\_error::logic\_error;

<sup>59</sup> } <sup>60</sup> }

<sup>62</sup> {

<sup>64</sup> }

<span id="page-210-0"></span><sup>66</sup> return 0;

**See also**

**Rationale**

**Example**

<sup>8</sup> {

<sup>9</sup> public:

211 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept> <sup>4</sup> #include <vector>

• none

65

<sup>67</sup> }

 class OutOfMemory : public std::bad\_alloc // Compliant - insufficient memory // error is "unchecked" exception

class DivisionByZero : public std::logic\_error // Compliant - division by zero

"Division by zero error"); // Unchecked exception thrown correctly

// error is "unchecked"

 class CommunicationError : public std::logic\_error // Non-compliant - // communication error // should be "checked"

double Division(std::int32\_t a, std::int32\_t b) noexcept(false)

throw OutOfMemory(); // Unchecked exception thrown correctly

 throw InvalidArguments("Invalid parameters passed"); // Unchecked // exception // thrown // correctly

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// exception

};

{

};

{

};

{

};

{

{

}

}

{

}

{

public:

public:

public:

 // ... if (b == 0)

// ...

// ...

// ...

{

 } }

212 of 397

using std::bad\_alloc::bad\_alloc;

using std::logic\_error::logic\_error;

// exception but defined to be "unchecked"

using std::logic\_error::logic\_error;

void Allocate(std::uint32\_t bytes) noexcept(false)

void InitializeSocket() noexcept(false)

bool validParameters = true;

if (!validParameters)

throw DivisionByZero(

<sup>70</sup> throw CommunicationError("Could not send data"); // Unchecked exception <sup>71</sup> // thrown when checked <sup>72</sup> // exception should

<sup>73</sup> // be.

<sup>77</sup> std::uint64\_t length) noexcept(false)

<sup>79</sup> for (std::uint64\_t idx{0U}; idx < length; ++idx)

<sup>85</sup> // correctly

**Rule A15-0-5 (required, implementation, non-automated)**

**can reasonably be expected to recover.**

<sup>76</sup> void IterateOverContainer(const std::vector<std::int32\_t>& container,

 int32\_t value = container.at(idx); // at() throws std::out\_of\_range // exception when passed integer // exceeds the size of container. // Unchecked exception thrown

• Effective Java: [Item 58: Use checked exceptions for recoverable conditions and](http://thefinestartist.com/effective-java/58) [runtime exceptions for programming errors,](http://thefinestartist.com/effective-java/58) [Item 60: Favor the use of standard](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

**Checked exceptions shall be used to represent errors from which the caller**

All expected by the caller, but also reasonable to recover from, problems are represented with instances of checked exceptions, in C++ represented by instances or subclasses of std::exception and std::runtime\_error exceptions. Such problems include input/output and other application's runtime errors. It is possible to handle such errors

"Overuse of checked exceptions can make an API far less pleasant to use. If a method throws one or more checked exceptions, the code that invokes the method must handle the exceptions in one or more catch blocks, or it must declare that it throws the exceptions and let them propagate outward. Either way, it places a nontrivial burden

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>62</sup> void SendData(std::int32\_t socket) noexcept(false)

<sup>65</sup> bool isSentSuccessfully = true;

<sup>68</sup> if (!isSentSuccessfully)

<sup>63</sup> {

66

<sup>64</sup> // ...

<sup>67</sup> // ...

<sup>69</sup> {

<sup>74</sup> } <sup>75</sup> }

<sup>80</sup> {

<span id="page-212-0"></span><sup>86</sup> } <sup>87</sup> }

**See also**

**Rationale**

[exceptions](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

in a meaningful way.

on the programmer.

213 of 397

<sup>78</sup> {

The burden is justified if the exceptional condition cannot be prevented by proper use of the API and the programmer using the API can take some useful action once confronted with the exception. Unless both of these conditions hold, an unchecked

exception is more appropriate." [Effective Java 2nd Edition [\[14\]](#page-300-15)]

//% \$Id: A15-0-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

: public std::exception // Compliant - communication error is "checked"

CommunicationError& operator=(CommunicationError const&) noexcept = default;

 explicit CommunicationError(const char\* message) : msg(message) {} CommunicationError(CommunicationError const&) noexcept = default;

: public CommunicationError // Compliant - bus error is "checked"

class Timeout : public std::runtime\_error // Compliant - communication timeout

 class PreconditionsError : public std::exception // Non-compliant - error on // preconditions check should // be "unchecked" but is // defined to be "checked"

void Fn1(std::uint8\_t\* buffer, std::uint8\_t bufferLength) noexcept(false)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

const char\* what() const noexcept override { return msg; }

~CommunicationError() override = default;

using CommunicationError::CommunicationError;

using std::runtime\_error::runtime\_error;

// is "checked"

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

// ...

214 of 397

{

public:

private:

public:

public:

class BusError

const char\* msg;

// Implementation

bool sentSuccessfully = true;

throw CommunicationError(

if (!sentSuccessfully)

 #include <cstdint> #include <stdexcept> #include <system\_error> class CommunicationError

"Could not send data"); // Checked exception thrown correctly

void Fn2(std::uint8\_t\* buffer, std::uint8\_t bufferLength) noexcept(false)

 throw PreconditionsError(); // An exception thrown on preconditions // check failure should be "Unchecked", but

// PreconditionsError is "Checked"

"Could not send data"); // Checked exception thrown correctly

throw Timeout("Timeout reached"); // Checked exception thrown correctly

"Resource is busy now"); // Checked exception thrown correctly

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 } }

{

}

// ...

// ...

// ...

// ...

{

 } }

{

public:

// ...

215 of 397

{

if (isTimeout)

{

}

{

 } }

{

bool initSuccessfully = true;

bool sentSuccessfully = true;

void Fn3(std::uint8\_t\* buffer) noexcept(false)

class Thread // Class which mimics the std::thread

bool isResourceBusy = false;

throw std::runtime\_error(

if (isResourceBusy)

// Implementation

Thread() noexcept(false)

bool resourcesAvailable = false;

bool isTimeout = false;

if (!sentSuccessfully)

throw BusError(

if (!initSuccessfully)

{

• Effective Java: [Item 58 - Use checked exceptions for recoverable conditions and](http://thefinestartist.com/effective-java/58)

**An analysis shall be performed to analyze the failure modes of exception handling. In particular, the following failure modes shall be analyzed: (a) worst time execution time not existing or cannot be determined, (b) stack not correctly unwound, (c) exception not thrown, other exception thrown, wrong catch activated, (d) memory not available while exception handling.**

Note that the worst-case execution time and behavior of exception handling can be hardware specific. This rule requires only that the exception handling is deterministic

Note: this analysis can be performed by the compiler supplier or it can be done by the

**Exception handling mechanism shall guarantee a deterministic worst-case**

Compilers, i.e. GCC or Clang, uses dynamic memory allocation in order to allocate currently thrown exception in their exception handling mechanism implementations. This causes a non-deterministic execution time and run-time allocation errors. A possible working approach is to modify the memory allocator so that the dynamic

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

memory does not need to be obtained (from OS) when an exception is thrown.

**Rule A15-0-7 (required, implementation, partially automated)**

<sup>100</sup> static\_cast<int>(std::errc::resource\_unavailable\_try\_again), <sup>101</sup> std::generic\_category()); // Compliant - correct usage of <sup>102</sup> // checked exception system\_error

<sup>97</sup> if (!resourcesAvailable)

<sup>99</sup> throw std::system\_error(

[runtime exceptions for programming errors.](http://thefinestartist.com/effective-java/58)

in the sense that it has a deterministic behavior.

**Rule A15-0-6 (required, verification, non-automated)**

<sup>98</sup> {

<span id="page-215-0"></span><sup>103</sup> } <sup>104</sup> } <sup>105</sup> };

**See also**

**Rationale**

project.

**See also**

**Rationale**

216 of 397

• none

**time execution time.**

A static code analysis can search for a use of dynamic memory in the implementation of the try/catch mechanism of the compiler, to show if worst-case time cannot be ensured.

GCC compiler uses following gcc library's functions to provide exception handling

• Specific stack unwinding functions, i.e. \_Unwind\_RaiseException,

\_Unwind\_Resume, \_Unwind\_DeleteException, etc.

//% \$Id: A15-0-7.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

extern "C" void\* CxaAllocateExceptionDynamically(size\_t thrownSize)

FatalError("Not enough memory to allocate exception!");

extern "C" void\* CxaAllocateExceptionStatically(size\_t thrownSize)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

malloc(size)); // Non-compliant - dynamic memory allocation used

mechanism routines:

• \_\_cxa\_throw

• \_\_cxa\_allocate\_exception

// Exception's structure implementation

extern "C" void FatalError(const char\* msg)

memset(buffer, 0, sizeof(CxaException));

extern "C" void\* StaticMalloc(size\_t size)

// Allocates memory using static memory pool

// Reports an error and terminates the program

 size\_t size = thrownSize + sizeof(CxaException); CxaException\* buffer = static\_cast<CxaException\*>(

• \_\_cxa\_free\_exception

• \_\_cxa\_begin\_catch

• \_\_cxa\_end\_catch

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

}

 #include <cstdlib> #include <cstring> struct CxaException

if (!buffer)

return buffer + 1;

void\* mem = NULL;

return mem;

217 of 397

<sup>35</sup> size\_t size = thrownSize + sizeof(CxaException);

<sup>44</sup> memset(buffer, 0, sizeof(CxaException));

**particular the exceptions processing.**

<sup>36</sup> CxaException\* buffer = static\_cast<CxaException\*>(StaticMalloc(

<sup>41</sup> FatalError("Not enough memory to allocate exception!");

**Rule A15-0-8 (required, implementation, non-automated)**

**Rule A15-1-1 (required, implementation, automated)**

**Only instances of types derived from std::exception shall be thrown.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**A worst-case execution time (WCET) analysis shall be performed to determine maximum execution time constraints of the software, covering in**

Some systems require a guarantee that an action will be performed within predictable time constraints. Such real-time systems are allowed to use exception handling mechanism only if there is a tool support for accurate predicting such maximum time

"Before deciding that you cannot afford or don't like exception-based error handling, have a look at the alternatives; they have their own complexities and problems. Also, as far as possible, measure before making claims about efficiency." [C++ Core Guidelines]

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-0-1 (Document) Exceptions shall only be used for error

• open-std.org [\[17\]](#page-300-11): [ISO/IEC TR 18015:2006\(E\). Technical Report on C++](http://www.open-std.org/jtc1/sc22/wg21/docs/TR18015.pdf)

<sup>37</sup> size)); // Compliant - memory allocation on static memory pool used

<sup>34</sup> {

38

43

<sup>46</sup> }

<sup>40</sup> {

<sup>42</sup> }

**See also**

**Rationale**

boundaries.

**See also**

218 of 397

handling.

[Performance](http://www.open-std.org/jtc1/sc22/wg21/docs/TR18015.pdf)

<span id="page-217-0"></span>**Throwing an exception**

• none

<sup>39</sup> if (!buffer)

<sup>45</sup> return buffer + 1;

If an object that inherits from std::exception is thrown, there's a guarantee that it serves to document the cause of an exception in an unified way. Also, "it makes your code easier to learn and re-use, because it matches established conventions with which

This means that only standard library exceptions or user-defined exceptions that inherit

Note that direct instances of std::exception are not to be thrown as they can not be

programmers are already familiar.". [Effective Java 2nd Edition [\[14\]](#page-300-15)]

//% \$Id: A15-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

from std::exception base class shall be used for exceptions.

**Rationale**

unique.

**Example**

class A

public:

void F1()

void F2()

void F3()

void F4()

void F5()

void F6()

219 of 397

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

 #include <memory> #include <stdexcept>

// Implementation

// Implementation

class MyException : public std::logic\_error

throw - 1; // Non-compliant - integer literal thrown

throw nullptr; // Non-compliant - null-pointer-constant thrown

"Logic Error"}; // Compliant - std library exception thrown

 throw MyException{"Logic Error"}; // Compliant - user-defined type that // inherits from std::exception thrown

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw A(); // Non-compliant - user-defined type that does not inherit from

using std::logic\_error::logic\_error;

// std::exception thrown

throw std::logic\_error{

<sup>40</sup> std::logic\_error("Logic Error")); // Non-compliant - shared\_ptr does <sup>41</sup> // not inherit from std::exception

<sup>51</sup> // std::shared\_ptr<std::exception> type will not

• HIC++ v4.0 [\[8\]](#page-300-4): [15.1.1 Only use instances of std::exception for exceptions](http://www.codingstandard.com/rule/15-1-1-only-use-instances-of-stdexception-for-exceptions)

• C++ Core Guidelines [\[10\]](#page-300-6): [E.14: Use purpose-designed user-defined types as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

• Effective Java 2nd Edition [\[14\]](#page-300-15): [Item 60: Favor the use of standard exceptions](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

If an exception object of pointer type is thrown and that pointer refers to a dynamically created object, then it may be unclear which function is responsible for destroying it,

If an exception object of pointer type is thrown and that pointer refers to an automatic variable, it allows using a variable after its destruction, leading to undefined behavior.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>56</sup> catch (std::shared\_ptr<std::exception>& e) // An exception of

<sup>38</sup> {

<sup>42</sup> }

<sup>44</sup> {

49

<sup>43</sup> void F7()

<sup>47</sup> F6();

<sup>45</sup> try <sup>46</sup> {

<sup>48</sup> }

<sup>53</sup> {

<sup>55</sup> }

<sup>61</sup> {

<span id="page-219-0"></span><sup>63</sup> } <sup>64</sup> }

**See also**

**Rationale**

220 of 397

<sup>39</sup> throw std::make\_shared<std::exception>(

<sup>50</sup> catch (std::exception& e) // An exception of

<sup>52</sup> // be caught here

<sup>54</sup> // Handle an exception

<sup>59</sup> // unable to access

<sup>57</sup> // std::shared\_ptr<std::exception> <sup>58</sup> // type will be caught here, but

[exceptions \(not built-in types\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

and when. This may lead to memory leak.

**Rule A15-1-2 (required, implementation, automated)**

This ambiguity does not exist if a copy of the object is thrown.

**An exception object shall not be a pointer.**

<sup>60</sup> // std::logic\_error information

<sup>62</sup> // Handle an exception

//% \$Id: A15-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

throw a1; // Compliant - copyable object thrown

throw A(); // Compliant - copyable object thrown

throw a2; // Compliant - copyable object thrown

throw & a1; // Non-compliant - pointer type thrown

throw a3; // Non-compliant - pointer type thrown

throw new A; // Non-compliant - pointer type thrown

throw(\*a3); // Compliant - memory leak occurs, violates other rules

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Example**

class A

 A a1; A& a2 = a1; A\* a3 = new A;

if (i < 10)

else if (i < 20)

else if (i < 30)

else if (i < 40)

else if (i < 50)

else if (i < 60)

{

};

{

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

<span id="page-220-0"></span> } }

 else {

**See also**

221 of 397

#include <cstdint>

// Implementation

void Fn(std::int16\_t i)

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-0-2 An exception object should not have pointer type.

• C++ Core Guidelines [\[10\]](#page-300-6): [E.13: Never throw while being the direct owner of an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

**Control shall not be transferred into a try or catch block using a goto or a**

**The assignment-expression of a throw statement shall not itself cause an**

**An empty throw (throw;) shall only be used in the compound statement of a**

Defining unique exceptions in the project significantly simplifies debug process.

An exception is considered to be unique if at least one of the following conditions is

• The error message (i.e. message itself, error code, etc.) of the exception does

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

• The type of the exception does not occur in any other place in the project

**Rule M15-0-3 (required, implementation, automated)**

**Rule M15-1-1 (required, implementation, automated)**

**Rule M15-1-2 (required, implementation, automated)**

**Rule M15-1-3 (required, implementation, automated)**

**Rule A15-1-3 (advisory, implementation, automated)**

**All thrown exceptions should be unique.**

not occur in any other place in the project

**NULL shall not be thrown explicitly.**

[object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

**switch statement.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**exception to be thrown.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**catch handler.**

**Rationale**

fulfilled:

222 of 397

//% \$Id: A15-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

const std::string& message) noexcept

s << "(" << file << ", " << func << ":" << line << "): " << message;

throw std::logic\_error("Error"); // Non-compliant - both exception type and

throw std::logic\_error("f3(): preconditions were not met"); // Compliant -

"postconditions were not met")); // Compliant - error message is unique

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // error // message is // unique

// error message are not unique

"Error"); // Compliant - exception type is unique

 static std::string ComposeMessage(const char\* file, const char\* func, std::int32\_t line,

**Example**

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

223 of 397

 #include <iostream> #include <sstream> #include <stdexcept> #include <string>

std::stringstream s;

throw std::logic\_error("Error");

throw std::invalid\_argument(

void F4() noexcept(false)

void F5() noexcept(false)

throw std::logic\_error(ComposeMessage(

return s.str();

std::cout << e.what() << '\n'; // Only f3() throws this type of

// function threw

// function threw

// which function threw

**Rule A15-1-4 (required, implementation, partially automated)**

// exception, it is easy to deduce which

 std::cout << e.what() << '\n'; // f1() and f2() throw exactly the same // exceptions, unable to deduce which

 std::cout << e.what() << '\n'; // Debugging process simplified, because // of unique error message it is known

• Effective Java 2nd Edition [\[14\]](#page-300-15): [Item 63: Include failure-capture information in](http://jtechies.blogspot.com/2012/07/item-63-include-failure-capture.html)

**If a function exits with an exception, then before a throw, the function shall place all objects/resources that the function constructed in valid states or it**

If the only handler to dynamically allocated memory or system resource (e.g. file, lock, network connection or thread) goes out of scope due to throwing an exception, memory

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 try {

}

{

}

{

}

}

{

<span id="page-223-0"></span> } }

**See also**

**Rationale**

224 of 397

 try {

 F4(); F5();

 F1(); F2(); F3();

catch (std::invalid\_argument& e)

catch (std::logic\_error& e)

catch (std::logic\_error& e)

[detail messages](http://jtechies.blogspot.com/2012/07/item-63-include-failure-capture.html)

**shall delete them.**

leak occurs. Memory leaks lead to performance degradation, security violations and

Allocated memory or system resource can be released by explicit call to resource deinitialization or memory deallocation function (such as operator delete), before each return/try/break/continue statement. However, this solution is error prone and difficult

The recommended way of releasing dynamically allocated objects and resources is to follow RAII ("'Resource Acquisition Is Initialization"') design pattern, also known as Scope-Bound Resource Management or "Constructor Acquires, Destructor Releases" (CADRe). It allows to bind the life cycle of the resource to the lifetime of a scope-bound object. It guarantees that resources are properly deinitialized and released when data

Examples of RAII design pattern that significantly simplifies releasing objects/resources on throwing an exception are C++ smart pointers: std::unique\_ptr

<sup>1</sup> //% \$Id: A15-1-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>14</sup> throw(\*e); // Non-compliant - fVeryBad() is not able to clean-up

<sup>29</sup> throw std::logic\_error("Logic Error 2"); // Non-compliant - exits from <sup>30</sup> // fBad() without cleaning-up <sup>31</sup> // allocated resources and

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>8</sup> std::logic\_error\* e = new std::logic\_error("Logic Error 1");

software crashes.

flow reaches the end of the scope.

and std::shared\_ptr.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory> <sup>4</sup> #include <stdexcept>

<sup>5</sup> extern std::uint32\_t F1(); <sup>6</sup> void FVeryBad() noexcept(false)

<sup>10</sup> std::uint32\_t i = F1();

<sup>21</sup> void FBad() noexcept(false)

<sup>25</sup> std::uint32\_t i = F1();

<sup>15</sup> // allocated memory

<sup>23</sup> std::int32\_t\* x = new std::int32\_t(0);

**Example**

<sup>9</sup> // ...

<sup>12</sup> if (i < 10)

<sup>7</sup> {

11

17

<sup>20</sup> }

<sup>22</sup> {

26

<sup>28</sup> {

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> // ... <sup>19</sup> delete e;

<sup>24</sup> // ...

<sup>27</sup> if (i < 10)

225 of 397

to maintain.

// causes a memory leak

// memory leak

 throw std::runtime\_error("Runtime Error 3"); // Non-compliant - exits // from fBad() without // cleaning-up allocated // resources and causes a

delete x; // Deallocates claimed resource only in the end of fBad() scope

 delete y; // Deletes allocated resource before throwing an exception throw std::logic\_error("Logic Error 4"); // Compliant - deleting y // variable before exception // leaves the fGood() scope

 delete y; // Deletes allocated resource before throwing an exception throw std::runtime\_error("Runtime Error 5"); // Compliant - deleting y

delete y; // Deletes allocated resource before throwing an exception

delete y; // Deallocates claimed resource also in the end of fGood() scope

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // variable before // exception leaves the

// fGood() scope

// again, difficult to maintain

// fGood() scope

 "Invalid Argument 1"); // Compliant - deleting // y variable before // exception leaves the

throw std::invalid\_argument(

}

{

}

// ...

// ...

if (i < 10)

else if (i < 20)

else if (i < 30)

}

{

{

}

{

}

{

}

// ...

226 of 397

else if (i < 20)

void FGood() noexcept(false)

std::uint32\_t i = F1();

std::int32\_t\* y = new std::int32\_t(0);

std::unique\_ptr<std::int32\_t> z = std::make\_unique<std::int32\_t>(0);

 throw std::logic\_error("Logic Error 6"); // Compliant - leaving the // fBest() scope causes // deallocation of all

 throw std::runtime\_error("Runtime Error 3"); // Compliant - leaving the // fBest() scope causes // deallocation of all // automatic variables, // unique\_ptrs, too

 "Invalid Argument 2"); // Compliant - leaving the fBest() scope // causes deallocation of all automatic

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// variables, unique\_ptrs,

}

{

{

}

{

}

{

}

}

{

// ...

if (i < 10)

else if (i < 20)

else if (i < 30)

// too

// ...

public:

{

}

private:

227 of 397

};

{

~CRaii()

 delete x; x = nullptr;

std::int32\_t\* x;

void FBest2() noexcept(false)

throw std::invalid\_argument(

// z is deallocated automatically here, too

class CRaii // Simple class that follows RAII pattern

CRaii(std::int32\_t\* pointer) noexcept : x(pointer) {}

void FBest() noexcept(false)

std::uint32\_t i = F1();

// automatic variables, unique\_ptrs, too

 throw std::logic\_error("Logic Error 7"); // Compliant - leaving the // fBest2() scope causes a1 // variable deallocation

 throw std::runtime\_error("Runtime Error 4"); // Compliant - leaving the // fBest2() scope causes

"Invalid Argument 3"); // Compliant - leaving the fBest2() scope

• SEI CERT C++ [\[9\]](#page-300-5): [ERR57-CPP. Do not leak resources when handling](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR57-CPP.+Do+not+leak+resources+when+handling+exceptions)

An execution boundary is the delimitation between code compiled by differing compilers, including different versions of a compiler produced by the same vendor. For instance, a function may be declared in a header file but defined in a library that is loaded at runtime. The execution boundary is between the call site in the executable and the function implementation in the library. Such boundaries are also called ABI (application binary interface) boundaries because they relate to the interoperability of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// causes a1 variable deallocation

• C++ Core Guidelines [\[10\]](#page-300-6): [E.6: Use RAII to prevent leaks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-raii)

**Rule A15-1-5 (required, implementation, non-automated)**

**Exceptions shall not be thrown across execution boundaries.**

// automatically

 // a1 variable // deallocation // automatically

CRaii a1(new std::int32\_t(10));

std::uint32\_t i = F1();

// ...

if (i < 10)

else if (i < 20)

else if (i < 30)

throw std::invalid\_argument(

// automatically

<span id="page-227-0"></span>// a1 is deallocated automatically here, too

{

}

{

}

{

}

// ...

**See also**

**Rationale**

228 of 397

application binaries.

[exceptions](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR57-CPP.+Do+not+leak+resources+when+handling+exceptions)

}

Throwing an exception across an execution boundary requires that both sides of the execution boundary use the same ABI for exception handling, which may be difficult to

If it can be ensured that the execution boundaries use the same ABI for exception handling routines on both sides, then throwing an exception across these execution

• SEI CERT C++ [\[9\]](#page-300-5): [ERR59-CPP. Do not throw an exception across execution](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR59-CPP.+Do+not+throw+an+exception+across+execution+boundaries)

**Constructors that are not noexcept shall not be invoked before program**

Before the program starts executing the body of main function, it is in a start-up phase, constructing and initializing static objects. There is nowhere an exception handler can be placed to catch exceptions thrown during this phase, so if an exception is thrown it

Such errors may be more difficult to find because an error message can not be logged,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

leads to the program being terminated in an implementation-defined manner.

due to lack of exception handling mechanism during static initialization.

<sup>1</sup> //% \$Id: A15-2-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

ensure.

**Exception**

**See also**

**startup.**

**Rationale**

**Example**

<sup>4</sup> class A

<sup>8</sup> {

<sup>10</sup> }

<sup>12</sup> {

<sup>15</sup> }

<sup>6</sup> public:

<sup>9</sup> // ...

<sup>13</sup> // ...

229 of 397

<sup>5</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>7</sup> A() noexcept : x(0)

<sup>11</sup> explicit A(std::int32\_t n) : x(n)

<sup>14</sup> throw std::runtime\_error("Unexpected error");

<sup>16</sup> A(std::int32\_t i, std::int32\_t j) noexcept : x(i + j)

boundaries is allowed.

[boundaries](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR59-CPP.+Do+not+throw+an+exception+across+execution+boundaries)

<span id="page-228-0"></span>**Constructors and destructors**

**Rule A15-2-1 (required, implementation, automated)**

 static A a1; // Compliant - default constructor of type A is noexcept static A a2(5); // Non-compliant - constructor of type A throws, and the

static A a3(5, 10); // Compliant - constructor of type A is noexcept, it

• SEI CERT C++ [\[9\]](#page-300-5): [ERR51-CPP. Handle all exceptions.](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR58-CPP.+Handle+all+exceptions+thrown+before+main%28%29+begins+executing)

**Rule A15-2-2 (required, implementation, partially automated)**

Leaving the constructor with invalid object state leads to undefined behavior.

**If a constructor is not noexcept and the constructor cannot finish object initialization, then it shall deallocate the object's resources and it shall throw**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// handles exceptions internally

// exception will not be caught by the handler in main function

{

 try {

}

 { } }

private:

};

{

 try {

}

{

}

}

// ...

// ...

std::int32\_t x;

int main(int, char\*\*)

// program code

// Handle exceptions

catch (...)

<span id="page-229-0"></span>return 0;

**See also**

**an exception.**

**Rationale**

**Example**

230 of 397

throw std::runtime\_error("Error");

catch (std::exception& e)

//% \$Id: A15-2-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 : a1(new A), a2(new A) // Non-compliant - if a2 memory allocation // fails, a1 will never be deallocated

 noexcept : a1(pA1), a2(pA2) // Compliant - memory allocated outside of C1 // constructor, and no exceptions can be thrown

a2 = new A; // If memory allocation for a2 fails, catch-block will

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw; // Non-compliant - whenever a2 allocation throws an

// exception, a1 will never be deallocated

C2() noexcept(false) : a1(nullptr), a2(nullptr)

 #include <fstream> #include <stdexcept>

A() = default;

noexcept(false)

C1(A\* pA1, A\* pA2)

class A

public:

class C1

 public: C1()

 { }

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

231 of 397

};

a1 = new A;

// deallocate a1

catch (std::exception& e)

{

};

{

{

};

{

C3() noexcept(false) : a1(nullptr), a2(nullptr), file("./filename.txt")

throw; // Compliant - all resources are deallocated before the

// Does not need to check preconditions here - x and y initialized with

y); // Compliant - if constructor failed to create a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// valid object, then throw an exception

std::int32\_t y) noexcept(false)

// constructor exits with an exception

throw std::runtime\_error("Could not open file.");

{

};

{

public:

 try {

{

 } }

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

232 of 397

 a1 = new A; a2 = new A;

 delete a1; a1 = nullptr; delete a2; a2 = nullptr; file.close();

std::ofstream file;

C4() : x(0), y(0)

// correct values

CheckPreconditions(x,

if (x < 0 || x > 1000)

C4(std::int32\_t first, std::int32\_t second)

static void CheckPreconditions(std::int32\_t x,

noexcept(false) : x(first), y(second)

if (!file.good())

catch (std::exception& e)

{

• C++ Core Guidelines [\[10\]](#page-300-6): [C.42: If a constructor cannot construct a valid object,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

<sup>103</sup> {

<sup>106</sup> }

<sup>109</sup> {

<sup>112</sup> } <sup>113</sup> }

<sup>115</sup> private:

**See also**

107

114

<sup>118</sup> };

<sup>104</sup> throw std::invalid\_argument(

<sup>110</sup> throw std::invalid\_argument(

<sup>108</sup> else if (y < 0 || y > 1000)

[throw an exception](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

<span id="page-232-0"></span>**Handling an exception**

See MISRA C++ 2008 [\[6\]](#page-300-2)

handler will be executed.

**functions.**

**Rationale**

**Exception**

233 of 397

<sup>105</sup> "Preconditions of class C4 were not met");

<sup>111</sup> "Preconditions of class C4 were not met");

**Rule M15-3-1 (required, implementation, automated)**

**Rule A15-3-1 (advisory, implementation, automated)**

handling mechanisms that depend on user input or usage.

**Exceptions shall be raised only after start-up and before termination.**

**Unchecked exceptions should be handled only in main or thread's main**

Unchecked exceptions (e.g. bad\_alloc, out\_of\_range, length\_error, invalid\_argument) either are a consequence of faulty logic within the program or are unpreventable and the program can not recover from them with meaningful action. In this case, propagate the exception up the call tree to the main (or thread's main) function where one common

This rule does not apply to C++ Standard Library, as it can provide different error

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>116</sup> std::int32\_t x; // Acceptable range: <0; 1000> <sup>117</sup> std::int32\_t y; // Acceptable range: <0; 1000>

Functions listed in the rule [A15-5-1](#page-251-0) have to handle unchecked exceptions internally to

//% \$Id: A15-3-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 catch (OutOfMemory& e) // Non-compliant - program is not able to handle an // OutOfMemory error in a meaningful way, the error

throw; // Non-compliant - it is inefficient to catch and re-throw an

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

F1(); // Compliant - OutOfMemory error can not be handled in f4()

class OutOfMemory : public std::logic\_error // Unchecked exception

meet requirements of the rule [A15-5-2.](#page-254-0)

using std::logic\_error::logic\_error;

throw OutOfMemory("Not enough memory");

// will still exist

**Example**

public:

// ...

void F2() noexcept

{

};

{

}

{

 try {

}

{

 } }

}

{

 } }

// ...

// ...

234 of 397

{

}

 // ... try {

 // ... F1();

{

F1();

 #include <cstdint> #include <stdexcept>

void F1() noexcept(false)

// Handle an exception

void F3() noexcept(false)

catch (OutOfMemory& e)

void F4() noexcept(false)

// Nothing to do, just re-throw

// error that can not be handled in f3()

 catch (OutOfMemory& e) // Compliant - OutOfMemory caught in main() function // so the program can clean-up and exit correctly

**If a function throws a checked exception, it shall be handled when**

Provide checked exception handlers only for functions that actually are able to take recovery actions. Implementing meaningless exception handlers that only re-throw

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**meaningful actions can be taken, otherwise it shall be propagated.**

caught exception results in a code that is inefficient and difficult to maintain.

//% \$Id: A15-3-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

class CommunicationError : public std::exception

/// @throw CommunicationError Exceptional communication errors

 extern void Send(std::uint8\_t\* buffer) noexcept(false); void SendData1(std::uint8\_t\* data) noexcept(false)

// Report the error and exit from the program correctly

**Rule A15-3-2 (required, implementation, non-automated)**

int main(int, char\*\*)

{

 try {

}

{

}

}

F4();

<span id="page-234-0"></span>return 0;

**See also**

**Rationale**

**Example**

{

};

{

 try {

}

{

235 of 397

 #include <cstdint> #include <iostream> #include <stdexcept>

// Implementation

Send(data);

catch (CommunicationError& e)

• none

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

// Compliant - including SendData2() exception handler, exception is now

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw; // Compliant - exception is partially handled and re-thrown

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

236 of 397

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

// Compliant - exception is fully handled

SendData2(buffer);

BusRestart();

Send(data);

 BufferClean(); BusRestart();

// fully handled

void SendData2(std::uint8\_t\* data) noexcept(false)

throw; // Non-compliant - exception is not handled, just re-thrown

**There shall be at least one exception handler to catch all otherwise**

If a program throws an unhandled exception in main function, as well as in init thread function, the program terminates in an implementation-defined manner. In particular, it is implementation-defined whether the call stack is unwound, before termination, so the destructors of any automatic objects may or may not be executed. By enforcing the provision of a "last-ditch catch-all", the developer can ensure that the program

Note that the objective of the previous rule is that a program should catch all exceptions that it is expected to throw. This rule's objective is to ensure that exceptions that were

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A15-3-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A15-3-3 (required, implementation, automated)**

<span id="page-236-0"></span><sup>71</sup> } <sup>72</sup> }

**See also**

**Rationale**

**Example**

<sup>4</sup> {

<sup>5</sup> try <sup>6</sup> {

<sup>8</sup> }

<sup>10</sup> {

<sup>12</sup> }

<sup>14</sup> {

<sup>16</sup> }

<sup>18</sup> {

<sup>20</sup> }

<sup>22</sup> {

<sup>24</sup> }

<sup>21</sup> catch (...)

237 of 397

<sup>2</sup> #include <stdexcept>

<sup>7</sup> // program code

• none

**unhandled exceptions.**

terminates in a consistent manner.

<sup>3</sup> int MainGood(int, char\*\*) // Compliant

<sup>9</sup> catch (std::runtime\_error& e)

<sup>11</sup> // Handle runtime errors

<sup>13</sup> catch (std::logic\_error& e)

<sup>15</sup> // Handle logic errors

<sup>17</sup> catch (std::exception& e)

<sup>19</sup> // Handle all expected exceptions

<sup>23</sup> // Handle all unexpected exceptions

not expected are also caught.

char\*\*) // Non-compliant - unexpected exceptions are not caught

void ThreadMainBad() // Non-compliant - unexpected exceptions are not caught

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

// thread code

catch (std::exception& e)

catch (std::exception& e)

}

{

 try {

}

{

}

{

 } }

 try {

}

{

}

238 of 397

{

catch (...)

return 0;

int MainBad(int,

// program code

catch (std::runtime\_error& e)

// Handle runtime errors

catch (std::logic\_error& e)

// Handle logic errors

catch (std::exception& e)

// Handle all expected exceptions

void ThreadMainGood() // Compliant

// Handle all expected exception

// Handle all unexpected exception

// Handle all expected exceptions

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-3-2 There should be at least one exception handler to

**Catch-all (ellipsis and std::exception) handlers shall be used only in (a) main, (b) task main functions, (c) in functions that are supposed to isolate independent components and (d) when calling third-party code that uses**

Catching an exception through catch-all handlers does not provide any detailed information about caught exception. This does not allow to take meaningful actions to recover from an exception other than to re-throw it. This is inefficient and results in

<sup>1</sup> //% \$Id: A15-3-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>16</sup> // Handle all unexpected exceptions from fn() function

<sup>22</sup> Fn(); // Non-compliant - can not be sure whether fn() throws or not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>4</sup> extern std::int32\_t Fn(); // Prototype of external third-party library function

<sup>76</sup> // Uncaught unexpected exception will cause an immediate program termination

catch all otherwise unhandled exceptions.

• SEI CERT C++ [\[9\]](#page-300-5): [ERR51-CPP. Handle all exceptions](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR51-CPP.+Handle+all+exceptions)

**Rule A15-3-4 (required, implementation, non-automated)**

**exceptions not according to AUTOSAR C++14 guidelines.**

• Effective Java 2nd Edition [\[14\]](#page-300-15): [Item 65: Don't ignore exceptions](http://jtechies.blogspot.com/2012/07/item-65-dont-ignore-exceptions.html)

<sup>77</sup> }

**See also**

**Rationale**

**Example**

<sup>6</sup> {

<sup>7</sup> try <sup>8</sup> {

<sup>11</sup> }

<sup>15</sup> {

<sup>17</sup> } <sup>18</sup> }

<sup>20</sup> {

23

12

<sup>10</sup> // ...

<sup>13</sup> // ...

239 of 397

<sup>2</sup> #include <stdexcept> <sup>3</sup> #include <thread>

<sup>5</sup> void F1() noexcept(false)

<sup>9</sup> std::int32\_t ret = Fn();

<sup>14</sup> catch (...) // Compliant

<sup>19</sup> void F2() noexcept(false)

<sup>21</sup> std::int32\_t ret =

code that is difficult to maintain.

if (ret < 10)

// ...

else if (ret < 20)

else if (ret < 30)

void F3() noexcept(false)

// Nothing to do

void F4() noexcept(false)

// Nothing to do

class ExecutionManager

 ExecutionManager() = default; void Execute() noexcept(false)

throw std::underflow\_error("Error");

throw std::overflow\_error("Error");

throw std::range\_error("Error");

 catch (std::exception& e) // Non-compliant - caught exception is too // general, no information which error occured

catch (...) // Non-compliant - no information about the exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

 } }

public:

240 of 397

{

{

F2();

throw;

F3();

throw;

{

 else {

{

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

}

{

}

// ...

241 of 397

// ...

 // ... F4();

{

F3();

// ...

{

F3();

catch (std::exception& e) // Compliant

// Handle all unexpected exceptions

catch (std::exception& e) // Compliant

// Handle all unexpected exceptions

ExecutionManager execManager;

std::thread t(&ThreadMain);

catch (std::exception& e) // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// Handle all expected exceptions

execManager.Execute();

// Handle all expected exceptions

// Handle all expected exceptions

catch (...) // Compliant

void ThreadMain() noexcept

catch (...) // Compliant

int main(int, char\*\*)

// ...

**Handlers of a function-try-block implementation of a class constructor or destructor shall not reference non-static members from this class or its**

**Each exception explicitly thrown in the code shall have a handler of a**

**A class type exception shall be caught by reference or const reference.**

<sup>1</sup> //% \$Id: A15-3-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

If a class type exception object is caught by value, slicing occurs. That is, if the exception object is of a derived class and is caught as the base, only the base class's functions (including virtual functions) can be called. Also, any additional member data in the derived class cannot be accessed. If the exception is caught by reference or

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>126</sup> catch (...) // Compliant

<sup>128</sup> // Handle all unexpected exceptions

**Rule M15-3-3 (required, implementation, automated)**

**Rule M15-3-4 (required, implementation, automated)**

**Rule A15-3-5 (required, implementation, automated)**

**compatible type in all call paths that could lead to that point.**

<sup>127</sup> {

<sup>129</sup> }

<sup>131</sup> return 0;

**See also**

• none

**bases.**

**Rationale**

**Example**

<sup>6</sup> public:

242 of 397

<sup>5</sup> {

<sup>2</sup> #include <iostream> <sup>3</sup> #include <stdexcept>

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

const reference, slicing does not occur.

<sup>4</sup> class Exception : public std::runtime\_error

<sup>7</sup> using std::runtime\_error::runtime\_error;

<sup>8</sup> const char\* what() const noexcept(true) override

130

<span id="page-241-0"></span><sup>132</sup> }

catch (const std::logic\_error& e) // Compliant - caught by const reference

std::cout << e.what() << "\n"; // "Error" or "Exception error message"

e) // Non-compliant - derived types will be caught as the base type

 << "\n"; // Will always call what() method from std::runtime\_error throw e; // The exception re-thrown is of the std::runtime\_error type,

• SEI CERT C++ [\[9\]](#page-300-5): [ERR61-CPP. Catch exceptions by lvalue reference](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR61-CPP.+Catch+exceptions+by+lvalue+reference)

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-3-5 A class type exception shall always be caught by

• C++ Core Guidelines [\[10\]](#page-300-6): [E.15: Catch exceptions from a hierarchy by reference](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

**Where multiple handlers are provided in a single try-catch statement or**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

catch (std::runtime\_error& e) // Compliant - caught by reference

throw e; // The exception re-thrown is of its original type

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

<span id="page-242-0"></span> } }

**See also**

243 of 397

catch (

std::cout

return "Exception error message";

throw std::runtime\_error("Error");

// will be printed, depending upon the

// not the original exception type

**Rule M15-3-6 (required, implementation, automated)**

// actual type of thrown object

throw Exception("Error");

// Handle exception

std::runtime\_error

<< e.what()

reference.

**function-try-block for a derived class and some or all of its bases, the**

**Where multiple handlers are provided in a single try-catch statement or**

This feature was deprecated in the 2011 C++ Language Standard (See: [Deprecating](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html)

1. Run-time checking: Exception specifications are checked at runtime, so the program does not guarantee that all exceptions will be handled. The run-time

2. Run-time overhead: Run-time checking requires the compiler to produce

3. Unusable in generic code: It is not possible to know what types of exceptions may be thrown from templates arguments operations, so a precise exception

In place of dynamic exception-specification, use noexcept specification that allows to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**function-try-block, any ellipsis (catch-all) handler shall occur last.**

**handlers shall be ordered most-derived to base class.**

**Rule M15-3-7 (required, implementation, automated)**

**Rule A15-4-1 (required, implementation, automated) Dynamic exception-specification shall not be used.**

Main issues with dynamic exception specifications are:

failure mode does not lend itself to recovery.

additional code that hampers optimizations.

declare whether a function throws or does not throw exceptions.

<sup>1</sup> //% \$Id: A15-4-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>5</sup> void F2() throw(); // Non-compliant - dynamic exception-specification is

<sup>3</sup> void F1() noexcept; // Compliant - note that noexcept is the same as

<sup>8</sup> void F4() throw(std::runtime\_error); // Non-compliant - dynamic

specification cannot be written.

<sup>4</sup> // noexcept(true)

<sup>7</sup> void F3() noexcept(false); // Compliant

<sup>6</sup> // deprecated

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-243-0"></span>**Exception specifications**

[Exception Specifications\)](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html).

**Rationale**

**Example**

244 of 397

<sup>2</sup> #include <stdexcept>

• C++ Core Guidelines [\[10\]](#page-300-6): [E.12: Use noexcept when exiting a function because](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

**If a function is declared to be noexcept, noexcept(true) or noexcept(<true**

If a function declared to be noexcept, noexcept(true) or noexcept(true condition) throws an exception, then std::terminate() is called immediately. It is implementation-defined

To ensure that the rule is not violated, if function's noexcept specification can not be

<sup>11</sup> ...); // Non-compliant - dynamic exception-specification is deprecated

• open-std.org [\[17\]](#page-300-11): [open std Deprecating Exception Specifications](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html)

<sup>9</sup> // exception-specification is deprecated

<span id="page-244-0"></span><sup>13</sup> void F6() noexcept(noexcept(T())); // Compliant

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

<sup>19</sup> "Error"); // Compliant - exception will not leave f2

<sup>10</sup> void F5() throw(

**See also**

**Rationale**

**Example**

<sup>3</sup> // library.h

<sup>8</sup> // ...

<sup>7</sup> {

<sup>12</sup> }

<sup>14</sup> {

<sup>15</sup> try <sup>16</sup> {

<sup>20</sup> }

<sup>17</sup> // ...

245 of 397

<sup>2</sup> #include <stdexcept>

<sup>4</sup> void LibraryFunc(); <sup>5</sup> // project.cpp <sup>6</sup> void F1() noexcept

<sup>13</sup> void F2() noexcept(true)

<sup>18</sup> throw std::runtime\_error(

<sup>21</sup> catch (std::runtime\_error& e)

<sup>12</sup> template <class T>

false) // Compliant - no information whether library\_func() throws or not

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-5-3 The terminate() function shall not be called implicitly.

• HIC++ v4.0 [\[8\]](#page-300-4): [15.3.2 Ensure that a program does not result in a call to](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

• SEI CERT C++ [\[9\]](#page-300-5): [ERR50-CPP. Do not abruptly terminate the program](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR50-CPP.+Do+not+abruptly+terminate+the+program)

**Function's noexcept specification shall be either identical or more restrictive**

If any declaration of a function has a noexcept specification, other declarations of the same function have to specify either the same or more restrictive noexcept-

specification. The same restriction apply to all overriders of a member function.

// void fn() noexcept(false) // Non-compliant - different exception specifier

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

//% \$Id: A15-4-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A15-4-3 (required, implementation, automated)**

**across all translation units and all overriders.**

{

 } }

// ...

{

}

{

}

// Handle runtime error

throw std::runtime\_error("Error"); // Compliant

void F3() noexcept(false)

void F4() noexcept(

LibraryFunc();

[std::terminate](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

**See also**

**Rationale**

**Example**

// f1.hpp

// f1.cpp

// f2.cpp

{

}

// {

// }

void Fn() noexcept;

// #include <f1.hpp>

// Implementation

// #include <f1.hpp>

// Implementation

246 of 397

void Fn() noexcept // Compliant

// void A::f() noexcept(false) // Non-compliant - different exception specifier

// void A::g() noexcept // Non-compliant - different exception specifier than

// void v1() noexcept(false) override // Non-compliant - looser exception

**A declaration of non-throwing function shall contain noexcept specification.**

Noexcept specification is a method for a programmer to inform the compiler whether or not a function should throw exceptions. The compiler can use this information to enable certain optimizations on non-throwing functions as well as enable the noexcept

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

class A

public:

void F() noexcept;

// than in declaration

// Implementation

// Implementation

// non-compilable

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

void V2() noexcept override // Compliant

**Rule A15-4-4 (required, implementation, automated)**

// specifier in derived method,

{

};

{

}

{

}

{

public:

{

}

{

<span id="page-246-0"></span> } };

**See also**

**Rationale**

247 of 397

• none

operator, which can check at compile time if a particular expression is declared to throw

Noexcept specification is also a method to inform other programmers that a function

A non-throwing function needs to declare noexcept specifier. A function that may or may not throw exceptions depending on a template argument, needs to explicitly

Note that it is assumed that a function which does not contain explicit noexcept specification throws exceptions, similarly to functions that declare noexcept(false)

//% \$Id: A15-4-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

 void F2() noexcept; // Compliant - f2 does not throw exceptions void F3() noexcept(true); // Compliant - f3 does not throw exceptions void F4() noexcept(false); // Compliant - f4 declares to throw exceptions void F5() noexcept // Compliant - f5 does not throw exceptions

F1(); // Exception handling needed, f1 has no noexcept specification

F2(); // Exception handling not needed, f2 is noexcept

F3(); // Exception handling not needed, f3 is noexcept(true)

F4(); // Exception handling needed, f4 is noexcept(false)

 void F6() noexcept(noexcept(T())); // Compliant - function f6() may be // noexcept(true) or noexcept(false)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void F1(); // Compliant - f1, without noexcept specification, declares to throw

specify its behavior using noexcept(<condition>) specifier.

any exceptions.

specifier.

**Example**

{

 try {

}

{

}

 try {

}

{

 } }

 #include <iostream> #include <stdexcept>

does not throw any exceptions.

// exceptions implicitly

catch (std::exception& e)

// Handle exceptions

catch (std::exception& e)

// Handle exceptions

template <class T>

248 of 397

// depending on constructor of class T

A() noexcept(noexcept(T())) // Compliant - constructor of class A may be

true) // Compliant - constructor of class C1 does not throw exceptions

C2() // Compliant - constructor of class C2 throws exceptions

void F7() noexcept // Compliant - f7 does not throw exceptions

**Rule A15-4-5 (required, implementation, automated)**

 std::cout << noexcept(A<C1>()) << '\n'; // prints '1' - constructor of // A<C1> class is noexcept(true) // because constructor of C1 class // is declared to be noexcept(true) std::cout << noexcept(A<C2>()) << '\n'; // prints '0' - constructor of // A<C2> class is noexcept(false) // because constructor of C2 class

// has no noexcept specifier

**Checked exceptions that could be thrown from a function shall be specified together with the function declaration using the "@throw ExceptionName**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// noexcept(true) or noexcept(false) depending on

template <class T>

// constructor of class T

class A

 { } };

{

class C1

 public: C1() noexcept(

 { } // ...

class C2

public:

 { } // ...

};

{

}

**See also**

249 of 397

• none

};

{

public:

{

**description" syntax, and they shall be identical in all function declarations**

In C++ language, all exceptions are unchecked, because the compiler does not force to either handle the exception or specify it. Because dynamic-exception specification is obsolete and error prone, an alternative mechanism of specifying checked exceptions using C++ comments along with function declarations is used. It is a concept that is

When analyzing a given function f, a static code analysis needs to analyze functions invoked by f and analyze if they throw any checked exceptions that are not caught by f

Within generic code, it is not generally possible to know what types of exceptions may be thrown from operations on template arguments, so a precise exception specification

cannot be written. Therefore, this rule does not apply for templates.

<sup>1</sup> //% \$Id: A15-4-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>23</sup> std::uint8\_t bufferLength) noexcept(false) // Compliant - All and only <sup>24</sup> // those checked exceptions <sup>25</sup> // that can be thrown are

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**and for all its overriders.**

based on Java exception handling mechanism.

and not listed by f in the function comment.

<sup>4</sup> class CommunicationError : public std::exception

<sup>8</sup> class BusError : public CommunicationError

<sup>12</sup> class Timeout : public std::runtime\_error

<sup>15</sup> using std::runtime\_error::runtime\_error;

<sup>18</sup> /// @throw CommunicationError Communication error

<sup>26</sup> // specified

<sup>20</sup> /// @throw Timeout On send timeout exception

**Rationale**

**Exception**

**Example**

<sup>5</sup> {

<sup>7</sup> };

<sup>9</sup> {

<sup>11</sup> };

<sup>13</sup> {

<sup>17</sup> };

<sup>27</sup> {

<sup>14</sup> public:

<sup>21</sup> void Send1(

<sup>28</sup> // ...

250 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>6</sup> // Implementation

<sup>10</sup> // Implementation

<sup>16</sup> // Implementation

<sup>19</sup> /// @throw BusError Bus error

<sup>29</sup> throw CommunicationError();

<sup>22</sup> std::uint8\_t\* buffer,

 std::uint8\_t bufferLength) noexcept(false) // Non-compliant - checked // exceptions that can be // thrown are missing from

/// @throw MemoryPartitioningError Memory partitioning error prevents message

 std::uint8\_t bufferLength) noexcept(false) // Non-compliant - additional // checked exceptions are

• Effective Java 2nd Edition [\[14\]](#page-300-15): [Item 62: Document all exceptions thrown by each](http://jtechies.blogspot.com/2012/07/item-62-document-all-exceptions-thrown.html)

**Unchecked exceptions should not be specified together with a function**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// specification

// ...

// ...

// ...

void Send2(

// ...

// ...

// ...

// Implementation

/// from being sent.

std::uint8\_t\* buffer,

void Send3(

// ...

// ...

// ...

**See also**

[method](http://jtechies.blogspot.com/2012/07/item-62-document-all-exceptions-thrown.html)

**declaration.**

251 of 397

}

{

}

{

};

{

}

throw BusError();

std::uint8\_t\* buffer,

throw CommunicationError();

/// @throw BusError Bus error

throw CommunicationError();

throw Timeout("Timeout reached");

throw Timeout("Timeout reached");

class MemoryPartitioningError : std::exception

/// @throw Timeout On send timeout exception

/// @throw CommunicationError Communication error

// specified

**Rule A15-4-6 (advisory, implementation, automated)**

throw Timeout("Timeout reached");

/// @throw CommunicationError Communication error

Unchecked exceptions are those which do not have an appropriate application-specific handling by the caller - it is only needed to catch them in main (or in task main functions). Specifying them is a significant overhead, while they do not bring added value and they restrict the evolution of functions. Such exceptions can occur anywhere in a program, and in a typical one they can be very numerous. Having to add such

Specifying unchecked exceptions in function declarations by C++ Standard Library does not violate this rule. Standard library can not know if an exception is meaningful

exceptions in every method declaration would reduce a program's clarity.

<sup>1</sup> //% \$Id: A15-4-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>9</sup> /// @throw InvalidInitParameters Error caused by passing invalid initialization

<sup>11</sup> void Send1(std::uint8\_t\* buffer, std::uint8\_t bufferLengtd) noexcept(

<sup>17</sup> void Send2(std::uint8\_t\* buffer, std::uint8\_t bufferLengtd) noexcept(

<sup>12</sup> false) // Non-compliant - unchecked exception documented

<sup>18</sup> false) // Compliant - unchecked exception not documented

**Rule A15-5-1 (required, implementation, automated)**

**A class destructor, "delete" operators, move constructor, move assignment**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>15</sup> throw InvalidInitParameters("Invalid parameters");

<sup>21</sup> throw InvalidInitParameters("Invalid parameters");

<sup>4</sup> class InvalidInitParameters : public std::logic\_error

<sup>7</sup> using std::logic\_error::logic\_error;

**Rationale**

**Exception**

for the caller.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

**Example**

<sup>6</sup> public:

<sup>10</sup> /// parameters

<sup>14</sup> // ...

<sup>20</sup> // ...

**See also**

252 of 397

• none

<span id="page-251-0"></span>**Special functions**

<sup>5</sup> {

<sup>8</sup> };

<sup>13</sup> {

<sup>16</sup> }

<sup>19</sup> {

<sup>22</sup> }

**operator and "swap" function shall not exit with an exception. They shall be**

When an exception is thrown, the call stack is unwound up to the point where the exception is to be handled. The destructors for all automatic objects declared between the point where the exception is thrown and where it is to be handled will be invoked. If one of these destructors or "delete" operators exits with an exception, then the program

Move constructor and move assignment operator are intended to be noexcept. If they throw exceptions, strong exception safety can not be guaranteed, because the original

The standard-library containers and algorithms will not work correctly if a swap of two

Note that if move constructor is not noexcept, then the standard library containers will

Note that it is acceptable for a destructor to throw an exception that is handled within

Also, note that a destructor is noexcept by default, but the keyword noexcept needs to

**all specified as "noexcept".**

elements exits with an exception.

will terminate in an implementation-defined manner.

type values could be already modified or partially modified.

use the copy constructor rather than the move constructor.

be specified to explicitly state that it can not throw any exception.

<sup>1</sup> //% \$Id: A15-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> noexcept // Compliant - move constructor declared to be noexcept

<sup>16</sup> ~C1() noexcept // Compliant - no exceptions thrown from destructor

<sup>12</sup> // declared to be noexcept

<sup>21</sup> // with an exception

<sup>11</sup> C1& operator=(C1&& rhs) noexcept // Compliant - move assignment operator

<sup>20</sup> void Swap(C1& lhs, C1& rhs) noexcept // Compliant - swap function does not exit

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

this destructor, for example within a try-catch block.

**Rationale**

**Example**

<sup>3</sup> class C1

<sup>5</sup> public:

<sup>9</sup> { <sup>10</sup> }

<sup>13</sup> {

<sup>15</sup> }

<sup>17</sup> { <sup>18</sup> } <sup>19</sup> };

<sup>22</sup> {

<sup>4</sup> {

<sup>2</sup> #include <stdexcept>

<sup>6</sup> C1() = default; <sup>7</sup> C1(C1&& rhs)

<sup>14</sup> return \*this;

<sup>23</sup> // Implementation

253 of 397

noexcept // Compliant - move constructor declared to be noexcept

"Error"); // Exception will not leave move constructor

C2& operator=(C2&& rhs) noexcept // Compliant - move assignment operator

"Error"); // Exception will not leave assignment operator

~C2() // Non-compliant - the destructor does not contain the noexcept

"Error"); // Exception will not leave the destructor

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// declared to be noexcept

}

{

class C2

public:

 try {

}

{

 } }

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

254 of 397

// ...

// ...

return \*this;

// specification

{

{

 C2() = default; C2(C2&& rhs)

// ...

throw std::runtime\_error(

catch (std::exception& e)

// Handle runtime error

throw std::runtime\_error(

catch (std::exception& e)

// Handle runtime error

throw std::runtime\_error(

catch (std::exception& e)

// Handle runtime error

false) // Non-compliant - swap function declared to be noexcept(false)

// exception

C3(C3&& rhs) // Non-compliant - move constructor throws

~C3() // Non-compliant - destructor exits with an exception

static void operator delete(void\* ptr, std::size\_t sz)

C3 c1; // program terminates when c1 is destroyed

delete c2; // program terminates when c2 is deleted

 throw std::runtime\_error("Swap function failed"); // Non-compliant - swap // function exits with an

C3& operator=(C3&& rhs) // Non-compliant - move assignment operator throws

throw std::runtime\_error("Error"); // Non-compliant - operator delete

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-5-1 A class destructor shall not exit with an exception.

• C++ Core Guidelines [\[10\]](#page-300-6): E.16: [Destructors, deallocation, and swap must never](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

• HIC++ v4.0 [\[8\]](#page-300-4): [15.2.1 Do not throw an exception from a destructor](http://www.codingstandard.com/rule/15-2-1-do-not-throw-an-exception-from-a-destructor/)

// exits with an exception

 } };

{

}

{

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

<span id="page-254-0"></span>}

void Fn()

// ...

**See also**

[fail](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

255 of 397

void Swap(C2& lhs, C2& rhs) noexcept(

throw std::runtime\_error("Error");

throw std::runtime\_error("Error");

throw std::runtime\_error("Error");

// Implementation

C3() = default;

// ...

// ...

// ...

C3\* c2 = new C3;

return \*this;

**Program shall not be abruptly terminated. In particular, an implicit or explicit invocation of std::abort(), std::quick\_exit(), std::\_Exit(), std::terminate() shall**

Functions that are used to terminate the program in an immediate fashion, i.e. std::abort(), std::quick\_exit(), std::\_Exit(), do so without calling exit handlers or calling destructors of automatic, thread or static storage duration objects. It is implementationdefined whether opened streams are flushed and closed, and temporary files are

The std::terminate() function calls std::abort() implicitly in its terminate handler, and it

Calling an std::exit() function from main() or from task main functions is acceptable,

• C++ Core Guidelines [\[10\]](#page-300-6): C.85: [Make swap noexcept](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

**not be done.**

**Rationale**

removed.

**Exception**

**Example**

<sup>6</sup> {

<sup>9</sup> }

<sup>11</sup> {

<sup>12</sup> try <sup>13</sup> {

<sup>15</sup> }

<sup>17</sup> {

<sup>19</sup> } <sup>20</sup> }

<sup>24</sup> // ...

256 of 397

<sup>22</sup> {

<sup>16</sup> catch (...)

<sup>2</sup> #include <cstdlib> <sup>3</sup> #include <exception>

<sup>4</sup> void F1() noexcept(false); <sup>5</sup> void F2() // Non-compliant

<sup>10</sup> void F3() // Compliant

<sup>8</sup> // std::terminate()

<sup>18</sup> // Handle an exception

<sup>21</sup> void F4(const char\* log)

<sup>23</sup> // Report a log error

**Rule A15-5-2 (required, implementation, partially automated)**

is implementation-defined whether or not stack unwinding will occur.

because it properly deallocates resources and calls std::atexit() handlers.

<sup>1</sup> //% \$Id: A15-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> F1(); // A call to throwing f1() may result in an implicit call to

<sup>14</sup> F1(); // Handles all exceptions from f1() and does not re-throw

<sup>25</sup> std::exit(0); // Call std::exit() function which safely cleans up resources

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-5-3 (Required) The terminate() function shall not be

• HIC++ v4.0 [\[8\]](#page-300-4): [15.3.2 Ensure that a program does not result in a call to](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

• SEI CERT C++ [\[9\]](#page-300-5): [ERR50-CPP. Do not abruptly terminate the program](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR50-CPP.+Do+not+abruptly+terminate+the+program)

It is implementation-defined whether the call stack is unwound before std::terminate() is called. There is no guarantee that the destructors of automatic thread or static storage

These are following ways to call std::terminate() function implicitly, according to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A15-5-3 (required, implementation, automated)**

**The std::terminate() function shall not be called implicitly.**

<sup>26</sup> }

<sup>28</sup> {

<sup>29</sup> try <sup>30</sup> {

<sup>32</sup> }

<sup>34</sup> {

<sup>36</sup> } <sup>37</sup> }

<sup>41</sup> {

<sup>43</sup> }

<sup>46</sup> {

<sup>48</sup> }

<sup>50</sup> // ... <sup>51</sup> return 0;

**See also**

**Rationale**

257 of 397

<sup>39</sup> {

44

49

<span id="page-256-0"></span><sup>52</sup> }

<sup>31</sup> F1();

<sup>33</sup> catch (...)

<sup>38</sup> int main(int, char\*\*)

<sup>27</sup> void F5() // Compliant by exception

<sup>35</sup> F4("f1() function failed");

<sup>40</sup> if (std::atexit(&F2) != 0)

<sup>45</sup> if (std::atexit(&F3) != 0)

<sup>42</sup> // Handle an error

<sup>47</sup> // Handle an error

called implicitly.

[std::terminate](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

duration objects will be called.

[\(std::terminate\(\) in CppReference](http://en.cppreference.com/w/cpp/error/terminate) [\[15\]](#page-300-9)):

1. an exception is thrown and not caught (it is implementation-defined whether any

2. an exception is thrown during exception handling (e.g. from a destructor of some local object, or from a function that had to be called during exception handling)

3. the constructor or the destructor of a static or thread-local object throws an

5. a noexcept specification is violated (it is implementation-defined whether any

6. a dynamic exception specification is violated and the default handler for

7. a non-default handler for std::unexpected throws an exception that violates the previously violated dynamic exception specification, if the specification does not

8. std::nested\_exception::rethrow\_nested is called for an object that isn't holding a

9. an exception is thrown from the initial function of std::thread

<sup>1</sup> //% \$Id: A15-5-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>16</sup> throw std::runtime\_error("Error2"); // Non-compliant - std::terminate() <sup>17</sup> // called on throwing an exception <sup>18</sup> // from noexcept(true) destructor

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

10. a joinable std::thread is destroyed or assigned to

4. a function registered with std::atexit or std::at\_quick\_exit throws an exception

stack unwinding is done in this case)

stack unwinding is done in this case)

std::unexpected is executed

include std::bad\_exception

captured exception

**Example**

<sup>5</sup> class A

<sup>9</sup> {

<sup>12</sup> } <sup>13</sup> ~A() <sup>14</sup> {

<sup>19</sup> } <sup>20</sup> }; <sup>21</sup> class B

<sup>23</sup> public:

258 of 397

<sup>22</sup> {

<sup>7</sup> public:

<sup>10</sup> // ...

<sup>15</sup> // ...

<sup>6</sup> {

<sup>2</sup> #include <stdexcept> <sup>3</sup> #include <thread> <sup>4</sup> extern bool F1();

<sup>8</sup> A() noexcept(false)

<sup>24</sup> ~B() noexcept(false)

<sup>11</sup> throw std::runtime\_error("Error1");

exception

A a; // Throws an exception from a's constructor and does not handle it in

std::thread t(&ThreadFunc); // Non-compliant - std::terminate() called

F2(); // Non-compliant - std::terminate() called if there is no

 B b; // Non-compliant - std::terminate() called on throwing an // exception from b's destructor during exception handling

static A a; // Non-compliant - std::terminate() called on throwing an exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

F3(); // Non-compliant - std::terminate() called if std::logic\_error is

// on throwing an exception from

// thread\_func()

// active exception to be re-thrown by f2

throw std::logic\_error("Error4");

// during program's start-up phase

{

 } };

{

}

{

}

{

void F2()

throw;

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

return 0;

259 of 397

 else {

 try {

void ThreadFunc()

if (F1())

// thread\_func()

// ...

throw std::runtime\_error("Error3");

• MISRA C++ 2008 [\[6\]](#page-300-2): 15-5-3 (Required) The terminate() function shall not be

**The pre-processor shall only be used for unconditional and conditional file inclusion and include guards, and using the following directives: (1) #ifndef, (2) #ifdef, (3) #if, (4) #if defined, (5) #elif, (6) #else, (7) #define, (8) #endif, (9)**

C++ provides safer, more readable and easier to maintain ways of achieving what is often done using the pre-processor. The pre-processor does not obey the linkage, lookup and function call semantics. Instead, constant objects, constexprs, inline

<sup>1</sup> // \$Id: A16-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>2</sup> #pragma once // Non-compliant - implementation-defined feature

<sup>7</sup> #include <cstdint> // Compliant - unconditional file inclusion

<sup>10</sup> #include <windows.h> // Compliant - conditional file inclusion

<sup>16</sup> std::int16\_t y) noexcept; // Non-compliant - not a file inclusion

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>20</sup> #include <array> // Compliant - conditional file inclusion

<sup>22</sup> #include <vector> // Compliant - conditional file inclusion

<sup>4</sup> #ifndef HEADER\_FILE\_NAME // Compliant - include guard <sup>5</sup> #define HEADER\_FILE\_NAME // Compliant - include guard

<sup>19</sup> #if defined VERSION && VERSION > 2011L // Compliant

<sup>21</sup> #elif VERSION > 1998L // Compliant

<sup>23</sup> #endif // Compliant

**See also**

<span id="page-259-1"></span>**General**

**#include.**

**Rationale**

**Example**

<sup>9</sup> #ifdef WIN32

<sup>13</sup> #ifdef WIN32 <sup>14</sup> std::int32\_t fn1( <sup>15</sup> std::int16\_t x,

260 of 397

<sup>11</sup> #endif

<sup>17</sup> #endif

3

6

8

12

18

24

called implicitly.

<span id="page-259-0"></span>**Preprocessing directives**

functions and templates are to be used.

**Rule A16-0-1 (required, implementation, automated)**

 #define MAX\_ARRAY\_SIZE 1024U // Non-compliant #ifndef MAX\_ARRAY\_SIZE // Non-compliant

 #endif // Non-compliant #undef MAX\_ARRAY\_SIZE // Non-compliant

 } 

{

// ...

// ...

// ...

// ...

**See also**

261 of 397

void Fn2() noexcept

#error "MAX\_ARRAY\_SIZE has not been defined" // Non-compliant

#define MIN(a, b) (((a) < (b)) ? (a) : (b)) // Non-compliant

 #define STARTIF if( // Non-compliant - language redefinition #define HEADER "filename.h" // Non-compliant - string literal

#ifdef \_\_linux\_\_ // Non-compliant - ifdef not used for file inclusion

#elif WIN32 // Non-compliant - elif not used for file inclusion

#else // Non-compliant - else not used for file inclusion

guards, type qualifiers, or storage class specifiers.

shall be used: 1. #ifndef 2. #define 3. #endif 4. #include.

the multiple inclusions of header files will not be used.

<span id="page-260-0"></span>#endif // Compliant - include guard

inclusion and include guards.

#elif \_\_APPLE\_\_ // Non-compliant - elif not used for file inclusion

#endif // Non-compliant - endif not used for file inclusion or include guards

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 16-2-1 The pre-processor shall only be used for file

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 16-2-2 C++ macros shall only be used for: include

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 26 Only the following pre-processor directives

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 27 #ifndef, #define and #endif will be used to prevent multiple inclusions of the same header file. Other techniques to prevent

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 #define PLUS2(X) ((X) + 2) // Non-compliant - function should be used instead #define PI 3.14159F // Non-compliant - constexpr should be used instead #define std ::int32\_t long // Non-compliant - 'using' should be used instead

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 28 The #ifndef and #endif pre-processor directives will only be used as defined in AV Rule 27 to prevent multiple inclusions

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 29 The #define pre-processor directive shall not be used to create inline macros. Inline functions shall be used instead.

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 30 The #define pre-processor directive shall not be used to define constant values. Instead, the const qualifier shall be applied to

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 31 The #define pre-processor directive will only be used as part of the technique to prevent multiple inclusions of the same

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 32 The #include pre-processor directive will

• HIC++ v4.0 [\[8\]](#page-300-4): [16.1.1 Use the preprocessor only for implementing include](http://www.codingstandard.com/rule/16-1-1-use-the-preprocessor-only-for-implementing-include-guards-and-including-header-files-with-include-guards/)

**#include directives in a file shall only be preceded by other pre-processor**

**Arguments to a function-like macro shall not contain tokens that look like**

Note: Function-like macros are anyway not allowed, see [A16-0-1.](#page-259-1) This rule is kept in

**In the definition of a function-like macro, each instance of a parameter shall be enclosed in parentheses, unless it is used as the operand of # or ##.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Macros shall only be #define'd or #undef'd in the global namespace.**

of the same header file.

header file.

**directives or comments.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

262 of 397

**pre-processing directives.**

case [A16-0-1](#page-259-1) is disabled in a project.

variable declarations to specify constant values.

[guards, and including header files with include guards.](http://www.codingstandard.com/rule/16-1-1-use-the-preprocessor-only-for-implementing-include-guards-and-including-header-files-with-include-guards/)

**Rule M16-0-1 (required, implementation, automated)**

**Rule M16-0-2 (required, implementation, automated)**

**Rule M16-0-5 (required, implementation, automated)**

**Rule M16-0-6 (required, implementation, automated)**

only be used to include header (\*.h) files.

Note: Function-like macros are anyway not allowed, see [A16-0-1.](#page-259-1) This rule is kept in

**Undefined macro identifiers shall not be used in #if or #elif pre-processor**

Note: "#if" and "#elif" are anyway only allowed for conditional file inclusion, see [A16-0-](#page-259-1)

**If the # token appears as the first token on a line, then it shall be immediately**

**The defined pre-processor operator shall only be used in one of the two**

Note: "#if defined" is anyway only allowed for conditional file inclusion, see [A16-0-1.](#page-259-1)

**All #else, #elif and #endif pre-processor directives shall reside in the same**

Note: "#if", "#elif", "#else" and "#ifded" are anyway only allowed for conditional file

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

inclusion, see [A16-0-1.](#page-259-1) This rule is kept in case [A16-0-1](#page-259-1) is disabled in a project.

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-262-0"></span>**Conditional inclusion**

**standard forms.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-262-1"></span>**Source file inclusion**

263 of 397

case [A16-0-1](#page-259-1) is disabled in a project.

**Rule M16-0-7 (required, implementation, automated)**

[1.](#page-259-1) This rule is kept in case [A16-0-1](#page-259-1) is disabled in a project.

**Rule M16-0-8 (required, implementation, automated)**

**Rule M16-1-1 (required, implementation, automated)**

This rule is kept in case [A16-0-1](#page-259-1) is disabled in a project.

**Rule M16-1-2 (required, implementation, automated)**

**file as the #if or #ifdef directive to which they are related.**

**followed by a pre-processing token.**

**directives, except as operands to the defined operator.**

**The ', ", /\*, //, \ characters shall not occur in a header file name or in**

It is undefined behavior if the ', ", /\*, //, \\ characters are used in #include

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 16-2-4 The ', ", /\* or // characters shall not occur in a

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 16-2-5 The \character shall not occur in a header file

Presence of unused include directives considerably slows down compilation phase,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M16-2-3 (required, implementation, automated)**

**Rule A16-2-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A16-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>3</sup> // #include <directory/headerfile.hpp> // Compliant

<sup>5</sup> // #include "directory/headerfile.hpp" // Compliant

<span id="page-263-0"></span><sup>10</sup> // #include <directory\\headerfile.hpp> // Non-compliant

**Rule A16-2-2 (required, implementation, automated)**

makes the code base larger and introduces unneeded dependencies.

<sup>1</sup> // \$Id: A16-2-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>2</sup> #include <algorithm> // Non-compliant - nothing from algorithm header file is

**There shall be no unused include directives.**

**Include guards shall be provided.**

directive, between < and > or " " delimiters.

<sup>4</sup> // #include <headerfile.hpp> // Compliant

 // #include "headerfile.hpp" // Compliant // #include <directory/\*.hpp> // Non-compliant // #include <header'file.hpp> // Non-compliant // #include <"headerfile.hpp"> // Non-compliant

See MISRA C++ 2008 [\[6\]](#page-300-2)

**#include directive.**

**Rationale**

**Example**

**See also**

**Rationale**

**Example**

used

264 of 397

name.

header file name.

2

• HIC++ v4.0 [\[8\]](#page-300-4): [16.1.5 Include directly the minimum number of headers required](http://www.codingstandard.com/rule/16-1-5-include-directly-the-minimum-number-of-headers-required-for-compilation/)

All header files that define types used in a file should be included explicitly. Relying on inclusion dependencies of other header files makes the code more difficult to maintain.

Note that in header files some include directives could be easily replaced with forward

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// \$Id: A16-2-3.hpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A16-2-3 (required, implementation, non-automated) All used include directives shall be explicitly stated.**

#include <array> // Non-compliant - nothing from array header file is used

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

<span id="page-264-0"></span> } }

**See also**

**Rationale**

declarations.

 #ifndef HEADER\_HPP #define HEADER\_HPP

#include <array>

265 of 397

**Example**

// ...

#include <vector> // Compliant - vector is used

#include <stdexcept> // Compliant - out\_of\_range is used

class B; // Compliant - type B can be included using forward declaration

: public std::out\_of\_range // Non-compliant - <stdexcept> which defines

 // out\_of\_range included // implicitly through <array>

mArray; // Compliant - <array> included explicitly

**Rule M16-3-1 (required, implementation, automated)**

**Rule M16-3-2 (advisory, implementation, automated)**

**The # and ## operators should not be used.**

**There shall be at most one occurrence of the # or ## operators in a single**

Note: Operators # and ## are anyway not allowed, see [M16-3-2.](#page-265-0) This rule is kept in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int32\_t mX; // Compliant - <cstdint> included explicitly

using std::out\_of\_range::out\_of\_range;

#include <cstdint>

 // std::into // the header file

class OutOfRangeException

// Interface of class A

std::array<std::uint32\_t, 10>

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

• none

<span id="page-265-0"></span>**Macro replacement**

**macro definition.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

266 of 397

case [M16-3-2](#page-265-0) is disabled in a project.

Using the pre-processor #error directive may lead to code that is complicated and not clear for developers. The #error directive can not be applied to templates as it will not

Static assertion, similarly to #error directive, provides a compile-time error checking. However, static\_assert behaves correctly in all C++ concepts and makes the code

Note: "#error" is anyway not allowed, see [A16-0-1.](#page-259-1) This rule is kept in case [A16-0-1](#page-259-1) is

<sup>1</sup> // \$Id: A16-6-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>10</sup> static\_assert(value <= 10, "Incorrect value"); // Compliant

<sup>17</sup> "f2() function requires copying"); // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>16</sup> static\_assert(std::is\_copy\_constructible<T>::value,

**Rule A16-6-1 (required, implementation, automated)**

more readable and does not rely on pre-processor directives.

be evaluated as a per-instance template deduction.

**#error directive shall not be used.**

<span id="page-266-0"></span>**Error directive**

**Rationale**

disabled in a project.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <type\_traits>

<sup>8</sup> void F1() noexcept

<sup>13</sup> template <typename T>

<sup>5</sup> #if value > 10

<sup>7</sup> #endif

<sup>11</sup> // ...

<sup>18</sup> // ...

**See also**

267 of 397

• none

<span id="page-266-1"></span>**Pragma directive**

<sup>14</sup> void F2(T& a)

<sup>9</sup> {

<sup>12</sup> }

<sup>15</sup> {

<sup>19</sup> }

<sup>4</sup> constexpr std::int32\_t value = 0;

<sup>6</sup> #error "Incorrect value" // Non-compliant

**Example**

The #pragma directive is implementation-defined and causes the implementation to

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 16-6-1 All uses of the #pragma directive shall be

**Reserved identifiers, macros and functions in the C++ standard library shall**

It is generally bad practice to #undef a macro that is defined in the standard library. It is also bad practice to #define a macro name that is a C++ reserved identifier, or C++ keyword or the name of any macro, object or function in the standard library. For example, there are some specific reserved words and function names that are known to give rise to undefined behavior if they are redefined or undefined, including defined,

Refer to C++ Language Standard for a list of the identifiers that are reserved. Generally,

Note that this rule applies regardless of which header files, if any, are actually included.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

\_\_LINE\_\_, \_\_FILE\_\_, \_\_DATE\_\_, \_\_TIME\_\_, \_\_STDC\_\_, errno and assert.

all identifiers that begin with the underscore character are reserved.

**Rule A16-7-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A16-7-1.hpp 270497 2017-03-14 14:58:50Z piotr.tanski \$ <sup>2</sup> // #pragma once // Non-compliant - implementation-defined manner

**Rule A17-0-1 (required, implementation, automated)**

**not be defined, redefined or undefined.**

<sup>3</sup> #ifndef A16\_7\_1\_HPP // Compliant - equivalent to #pragma once directive

**The #pragma directive shall not be used.**

behave in implementation-defined manner.

**Rationale**

**Example**

5

7

<sup>6</sup> // ...

<sup>8</sup> #endif

**See also**

<span id="page-267-1"></span>**General**

**Rationale**

**Example**

268 of 397

<sup>4</sup> #define A16\_7\_1\_HPP

documented.

<span id="page-267-0"></span>**Library introduction - partial**

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 17-0-1 Reserved identifiers, macros and functions in

the standard library shall not be defined, redefined or undefined.

**The names of standard library functions shall not be overridden.**

**The names of standard library macros and objects shall not be reused.**

**All project's code including used libraries (including standard and userdefined libraries) and any third-party user code shall conform to the**

Note that library code can be provided as source code or be provided in a compiled

As for any rule in this standard, a deviation procedure can be performed for this rule and the project needs to argue what are the measures ensuring that non-compliant

1. interference from the non-compliant code (for example, a library function

<span id="page-268-1"></span>2. residual errors in non-compliant code resulting with its wrong outputs, which are subsequently used (for example, a library function delivers wrong return value

If a function is defined in a library or any third-party user code but it is ensured that the function will not be used (directly or indirectly) in the project, then the function may not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A17-0-1.cpp 271389 2017-03-21 14:41:05Z piotr.tanski \$

**Rule M17-0-2 (required, implementation, automated)**

**Rule M17-0-3 (required, implementation, automated)**

**Rule A17-0-2 (required, implementation, automated)**

**AUTOSAR C++14 Coding Guidelines.**

form. The rule applies for any form of libraries.

libraries can be used in a project, addressing:

used by the caller).

overwrites the stack or heap of the caller)

conform to the AUTOSAR C++14 Coding Guidelines.

<span id="page-268-0"></span><sup>2</sup> #undef \_\_TIME\_\_ // Non-compliant <sup>3</sup> #define \_\_LINE\_\_ 20 // Non-compliant

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

**Exception**

**See also**

269 of 397

**See also**

**Rule M17-0-5 (required, implementation, automated)**

**Rule A17-1-1 (required, implementation, non-automated)**

**Use of the C Standard Library shall be encapsulated and isolated.**

<sup>1</sup> // \$Id: A17-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>8</sup> void Fn1(const char\* filename) // Compliant - C code is isolated; fn1()

<sup>24</sup> Fn1("filename.txt"); // Compliant - fn1() allows you to use C code like

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>9</sup> // function is a wrapper.

<sup>14</sup> throw std::system\_error(errno, std::system\_category());

<sup>11</sup> FILE\* handle = fopen(filename, "rb");

<sup>25</sup> // C++ code

The C Standard Library leaves the responsibility for handling errors, data races and security concerns up to developers. Therefore, use of the C Standard Library needs to be separated and wrapped with functions that will be fully responsible for all specific

**The setjmp macro and the longjmp function shall not be used.**

• none

See: [A6-6-1.](#page-102-0)

**Rationale**

**Example**

7

<sup>10</sup> {

<sup>13</sup> {

<sup>15</sup> } <sup>16</sup> // ...

<sup>18</sup> } 19

<sup>21</sup> {

<sup>22</sup> try <sup>23</sup> {

270 of 397

 #include <cerrno> #include <cstdio> #include <cstring> #include <iostream> #include <stdexcept>

<sup>12</sup> if (handle == NULL)

<sup>17</sup> fclose(handle);

<sup>20</sup> void Fn2() noexcept

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-269-0"></span>**The C standard library**

checks and error handling.

std::cerr << "Error: " << e.code() << " - " << e.what() << '\n';

std::int32\_t Fn3(const char\* filename) noexcept // Non-compliant - placing C

std::cerr << "An error occured: " << errno << " - " << strerror(errno)

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 19-3-1 The error indicator errno shall not be used.

• JSF December 2005 [\[7\]](#page-300-3): Chapter 4.5.1: Standard Libraries, AV Rule 17 - AV Rule

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[8\]](#page-300-4): [17.2.1 Wrap use of the C Standard Library.](http://www.codingstandard.com/rule/17-2-1-wrap-use-of-the-c-standard-library/)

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

// ...

// cleanup, etc.

if (handle == NULL)

fclose(handle);

fclose(handle);

fclose(handle);

return errno;

25.

271 of 397

**See also**

catch (std::system\_error& e)

catch (std::exception& e)

 << '\n'; return errno;

catch (std::system\_error& e)

 // functions calls along with C++ // code forces a developer to be // responsible for C-specific error // handling, explicit resource

FILE\* handle = fopen(filename, "rb");

The corresponding chapter in the C++ standard defines the fundamental support

**The C library facilities shall only be accessed through C++ library headers.**

C libraries (e.g. <stdio.h>) also have corresponding C++ libraries (e.g. <cstdio>). This

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 18-0-1 (Required) The C library shall not be used.

**The library functions atof, atoi and atol from library <cstdlib> shall not be**

These functions have undefined behavior associated with them when the string cannot

Since C++11 Language Standard, new numeric conversion functions [\(See: std::stoi,](http://en.cppreference.com/w/cpp/string/basic_string/stol)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[std::stol, std::stoll](http://en.cppreference.com/w/cpp/string/basic_string/stol) [\[15\]](#page-300-9)) were introduced. They guarantee defined behavior.

<sup>1</sup> // \$Id: A18-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

• HIC++ v4.0 [\[8\]](#page-300-4): [1.3.3 Do not use the C Standard Library .h headers.](http://www.codingstandard.com/rule/1-3-3-do-not-use-the-c-standard-library-h-headers/)

The corresponding section in the C++14 standard provides a glossary only.

libraries, including integer types, dynamic memory, start and termination.

**Rule A18-0-1 (required, implementation, automated)**

**Rule A18-0-2 (required, implementation, automated)**

<span id="page-271-1"></span>**Language support library - partial**

rule requires that the C++ version is used.

<span id="page-271-0"></span>**Definitions**

<span id="page-271-2"></span>**General**

**Rationale**

**See also**

**used.**

**Rationale**

**Example**

272 of 397

<sup>6</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <cstdlib> <sup>4</sup> #include <string>

<sup>5</sup> std::int32\_t F1(const char\* str) noexcept

be converted.

• MISRA C++ 2008 [\[6\]](#page-300-2): Rule 18-0-2 The library functions atof, atoi and atol from

**The library functions abort, exit, getenv and system from library <cstdlib>**

<sup>7</sup> return atoi(str); // Non-compliant - undefined behavior if str can not

<sup>12</sup> return std::stoi(str); // Compliant - throws a std::invalid\_argument <sup>13</sup> // exception if str can not be converted

<sup>8</sup> // be converted

<sup>10</sup> std::int32\_t F2(std::string const& str) noexcept(false)

**Rule M18-0-3 (required, implementation, automated)**

**Rule M18-0-4 (required, implementation, automated)**

**Rule M18-0-5 (required, implementation, automated)**

**Rule A18-0-3 (required, implementation, automated)**

**The time handling functions of library <ctime> shall not be used.**

**The unbounded functions of library <cstring> shall not be used.**

**The library <clocale> (locale.h) and the setlocale function shall not be used.**

A call to the setlocale function introduces a data race with other calls to setlocale

It may also introduce a data race with calls to functions that are affected by the current locale settings: fprintf, isprint, iswdigit, localeconv, tolower, fscanf, ispunct, iswgraph, mblen, toupper, isalnum, isspace, iswlower, mbstowcs, towlower, isalpha, isupper, iswprint, mbtowc, towupper, isblank, iswalnum, iswpunct, setlocale, wcscoll, iscntrl, iswalpha, iswspace, strcoll, wcstod, isdigit, iswblank, iswupper, strerror, wcstombs, isgraph, iswcntrl, iswxdigit, strtod, wcsxfrm, islower, iswctype, isxdigit, strxfrm, wctomb.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

library <cstdlib> shall not be used.

<sup>9</sup> }

<sup>11</sup> {

<span id="page-272-0"></span><sup>14</sup> }

**See also**

**shall not be used.**

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

function.

**See also**

273 of 397

• JSF December 2005 [\[7\]](#page-300-3): AV Rule 19 <locale.h> and the setlocale function shall

C-style array is implicitly convertible to raw pointer and easily loses information about its size. This construct is unsafe, unmaintainable and is a source of potential errors.

For fixed-size, stack-allocated arrays, std::array is supposed to be used instead. The

It is allowed to declare a static constexpr data member of a C-style array type.

<sup>12</sup> std::sort(a2.begin(), a2.end()); // More readable and maintainable way of

<sup>18</sup> static constexpr std::uint8\_t array[]{0, 1, 2}; // Compliant by exception

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.27: Use std::array or stack\\_array for arrays on the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-stackaes27-use-stdarray-or-stackarray-for-arrays-on-the-stack)

• C++ Core Guidelines [\[10\]](#page-300-6): [SL.con.1: Prefer using STL array or vector instead of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namersl-arraysaslcon1-prefer-using-stl-array-or-vector-instead-of-a-c-array)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<sup>13</sup> // working with STL algorithms

<sup>1</sup> // \$Id: A18-1-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**Rule A18-1-1 (advisory, implementation, automated)**

STL library std::array is designed to work with STL algorithms.

<sup>8</sup> std::int32\_t a1[size]; // Non-compliant <sup>9</sup> std::array<std::int32\_t, size> a2; // Compliant

**C-style arrays should not be used.**

not be used.

<span id="page-273-0"></span>**Types**

**Rationale**

**Exception**

**Example**

<sup>10</sup> // ...

<sup>6</sup> {

<sup>14</sup> }

<sup>16</sup> {

<span id="page-273-1"></span><sup>19</sup> };

<sup>15</sup> class A

<sup>17</sup> public:

**See also**

274 of 397

[stack.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-stackaes27-use-stdarray-or-stackarray-for-arrays-on-the-stack)

[a C array.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namersl-arraysaslcon1-prefer-using-stl-array-or-vector-instead-of-a-c-array)

 #include <algorithm> #include <array> #include <cstdint> void Fn() noexcept

<sup>7</sup> const std::uint8\_t size = 10;

<sup>11</sup> std::sort(a1, a1 + size);

The std::vector<bool> specialization does not work with all STL algorithms as expected. In particular operator[] does not return a contiguous sequence of elements

The C++ Language Standard guarantees that elements of an STL container can be

Note that fixed-size std::array of bools, std::deque<bool> or creating POD wrapper for

The std::auto\_ptr smart pointer is deprecated since C++11 Language Standard and it

The std::auto\_ptr provides unusual copy semantics and it can not be placed in STL

**Rule A18-1-2 (required, implementation, automated)**

safely concurrently modified, except for an std::vector<bool>.

bool type and using it with std::vector are possible alternatives.

• HIC++ v4.0 [\[8\]](#page-300-4): [17.1.1 Do not use std::vector<bool>.](http://www.codingstandard.com/rule/17-1-1-do-not-use-stdvector/)

**Rule A18-1-3 (required, implementation, automated)**

is planned to be withdrawn in C++17 Language Standard.

containers. It is recommended to use std::unique\_ptr instead.

<sup>1</sup> // \$Id: A18-1-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>7</sup> std::auto\_ptr<std::int32\_t> ptr1(new std::int32\_t(10)); // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A18-1-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

**The std::vector<bool> shall not be used.**

<sup>6</sup> std::vector<std::uint8\_t> v1; // Compliant <sup>7</sup> std::vector<bool> v2; // Non-compliant

**The std::auto\_ptr shall not be used.**

**Rationale**

**Example**

**See also**

**Rationale**

**Example**

275 of 397

<sup>6</sup> {

 #include <cstdint> #include <memory> #include <vector> void Fn() noexcept

<sup>5</sup> {

<span id="page-274-0"></span><sup>8</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector> <sup>4</sup> void Fn() noexcept

as it does for other types.

std::unique\_ptr<std::int32\_t> ptr2 =

• cppreference.com [\[15\]](#page-300-9): [std::auto\\_ptr.](http://en.cppreference.com/w/cpp/memory/auto_ptr)

deleter to std::make\_shared function.

<span id="page-275-0"></span>}

**See also**

**Rationale**

**Example**

class A

// error

276 of 397

 { };

{

}

{

 #include <array> #include <memory> #include <vector>

void F1() noexcept(false)

 A cArray[10]; // Compliant std::shared\_ptr<A> ptr1(

std::shared\_ptr<std::array<A, 10>> ptr4 =

std::shared\_ptr<std::vector<A>> ptr5 =

std::make\_shared<std::array<A, 10>>(); // Compliant

std::make\_shared<std::vector<A>>(10, A()); // Compliant

std::shared\_ptr<A> ptr2(

void F2() noexcept(false)

// such constructor in class A

 std::make\_unique<std::int32\_t>(10); // Compliant std::vector<std::auto\_ptr<std::int32\_t>> v; // Non-compliant

**Rule A18-1-4 (required, implementation, automated) The std::shared\_ptr shall not refer to an array type.**

An std::array or std::vector can be used instead of the raw array type.

Note that it is allowed to use the std::unique\_ptr with T[] template argument.

// \$Id: A18-1-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

cArray); // Non-compliant - ptr1 will not delete all of its elements

 new A[10]); // Non-compliant - ptr2 will not delete all of its elements // std::shared\_ptr<A[]> ptr3(new A[10]); // Non-compliant - compilation

// std::unique\_ptr<A> ptr1 = std::make\_unique<A>(10); // Non-compliant - no

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[8\]](#page-300-4): [1.3.4 Do not use deprecated STL library features.](http://www.codingstandard.com/rule/1-3-4-do-not-use-deprecated-stl-library-features/)

Memory allocated for array type needs to be deallocated using delete[] syntax. Shared pointers do not have such information, and it is not possible to pass a custom array

new A[10]}; // Non-compliant - ptr2 will not delete all of its elements

std::make\_unique<A[]>(10); // Compliant - std::unique\_ptr provides a

• HIC++ v4.0 [\[8\]](#page-300-4): [17.3.4 Do not create smart pointers of array type.](http://www.codingstandard.com/rule/17-3-4-do-not-create-smart-pointers-of-array-type/)

**The std::unique\_ptr shall not be passed to a function by const reference.**

A parameter of type const std::unique\_ptr& provides constness benefits for std::unique\_ptr only, not for an object it is pointing to. This may lead to confusion

Instead, const pointer or const reference to the underlying object should be passed.

// specialization for T[] types

**Rule A18-1-5 (required, implementation, automated)**

void Fn1(std::unique\_ptr<std::int32\_t> ptr) // Compliant

void Fn2(std::unique\_ptr<std::int32\_t>& ptr) // Compliant

whether a function is allowed to modify the underlying pointer or not.

// \$Id: A18-1-5.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

// fn2() is explicitly allowed to make a ptr to refer to a different object

// fn3 takes ptr by const reference but still it is able to make a ptr to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void Fn3(const std::unique\_ptr<std::int32\_t>& ptr) // Non-compliant

std::unique\_ptr<A> ptr2{

<span id="page-276-0"></span>}

**See also**

**Rationale**

**Example**

{

 } 

{

 } 

{

 } 

{

277 of 397

 #include <cstdint> #include <memory>

// fn1() now owns ptr

// refer to a different object

\*ptr = 10; // No compilation error

// fn4 takes a const raw pointer

void Fn4(const std::int32\_t\* ptr) // Compliant

std::unique\_ptr<A[]> ptr3 =

<sup>34</sup> std::unique\_ptr<std::int32\_t> ptr = std::make\_unique<std::int32\_t>(0);

• HIC++ v4.0 [\[8\]](#page-300-4): [8.2.4 Do not pass std::unique\\_ptr by const reference.](http://www.codingstandard.com/rule/8-2-4-do-not-pass-stdunique_ptr-by-const-reference/)

• C++ Core Guidelines [\[10\]](#page-300-6): [R.33: Take a unique\\_ptr<widget>& parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-reseatar33-take-a-uniqueptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

**All std::hash specializations for user-defined types shall have a noexcept**

Some of standard library containers use std::hash indirectly. Function call operator should be defined as noexcept to prevent container simple access from throwing an

Note: Consider own hash specializations to use standard library specializations

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A18-1-6.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>27</sup> //\*ptr = 10; // Compilation error

<sup>32</sup> Fn1(std::make\_unique<std::int32\_t>(0));

[express that a function reseats the widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-reseatar33-take-a-uniqueptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

**Rule A18-1-6 (required, implementation, automated)**

<sup>28</sup> } 29

<sup>31</sup> {

<sup>38</sup> }

33

<sup>30</sup> void Fn5()

<sup>35</sup> Fn2(ptr); <sup>36</sup> Fn3(ptr);

**See also**

**Rationale**

exception.

**Example**

5

10

<sup>7</sup> {

<sup>6</sup> class A

<sup>8</sup> public:

<sup>13</sup> private: <sup>14</sup> uint32\_t x; <sup>15</sup> uint32\_t y;

278 of 397

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <functional> <sup>4</sup> #include <iostream>

<span id="page-277-0"></span><sup>37</sup> Fn4(ptr.get());

**function call operator.**

combined with XOR (ˆ) operation.

<sup>9</sup> A(uint32\_t x, uint32\_t y) : x(x), y(y) {}

<sup>11</sup> uint32\_t GetX() const { return x; } <sup>12</sup> uint32\_t GetY() const { return y; }

 }; 

{

 }; 

{

{

{

 } };

{

{

 } }; } 

{

int main()

A a(5, 7);

 B b(3, 1); B bb(121, 17);

279 of 397

A aa(1215, 545467);

{

}

 // Non-compliant template <> struct hash<B>

class B

public:

 private: uint32\_t x; uint32\_t y;

namespace std

 // Compliant template <> struct hash<A>

B(uint32\_t x, uint32\_t y) : x(x), y(y) {}

std::size\_t operator()(const A& a) const noexcept

std::size\_t operator()(const B& b) const

 auto h1 = std::hash<decltype(a.GetX())>{}(a.GetX()); auto h2 = std::hash<decltype(a.GetY())>{}(a.GetY());

throw std::runtime\_error("B class hash operator exception");

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 auto h1 = std::hash<decltype(b.GetX())>{}(b.GetX()); auto h2 = std::hash<decltype(b.GetY())>{}(b.GetY());

 uint32\_t GetX() const { return x; } uint32\_t GetY() const { return y; }

return h1 ^ (h2 << 1);

if (b.GetX() > 5)

return h1 ^ (h2 << 1);

<sup>70</sup> std::cout << std::hash<A>{}(a) << " " << std::hash<A>{}(aa)

• C++ Core Guidelines [\[10\]](#page-300-6): C.89: [Make a hash noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c89-make-a-hash-noexcept)

**Rule M18-2-1 (required, implementation, automated)**

The dynamic memory management provides flexible mechanism of allocating and deallocating blocks of memory during run-time phase of the program. The application is allowed to acquire as much memory as it needs in its current state, and return it once

Moreover, this is a convenient way of extending lifetime of objects outside the functions where the objects were created. In other words, a function can create objects on dynamic memory and then exit and the objects that were created in the dynamic

The dynamic memory management uses the Operating System routines to allocate and deallocate memory, what introduces several issues. Therefore, the AUTOSAR C++14 Coding Guidelines defines specific rules for appropriate usage and

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

memory are preserved and can be used subsequently by other functions.

**The macro offsetof shall not be used.**

implementation of dynamic memory management.

<span id="page-279-2"></span>**Challenges arising due to dynamic memory usage**

<sup>72</sup> std::cout << std::hash<B>{}(b) << std::endl; <sup>73</sup> std::cout << std::hash<B>{}(bb) << std::endl;

67

<sup>68</sup> try <sup>69</sup> {

<sup>74</sup> }

<sup>76</sup> {

<sup>78</sup> }

<sup>80</sup> return 0;

**See also**

79

<sup>81</sup> }

<sup>71</sup> << std::endl;

<span id="page-279-0"></span>**Implementation properties**

See MISRA C++ 2008 [\[6\]](#page-300-2)

the memory is not used.

280 of 397

<span id="page-279-1"></span>**Dynamic memory management**

<sup>75</sup> catch (const std::runtime\_error& e)

<sup>77</sup> std::cout << e.what() << std::endl;

Memory leaks RAII design pattern usage is highly recommended

Memory fragmentation Memory allocator used in the project needs to

Invalid memory access C-style functions malloc/calloc/realloc must not be

[5-5\)](#page-286-0).

Erroneous memory allocations The application program needs to define the

[\(A18-5-5\)](#page-286-0).

[\(A18-5-7\)](#page-288-0).

**Table 6.2: Challenged of dynamic memory usage**

C-style allocation/deallocation using malloc/calloc/realloc/free functions is not type safe

Note that invoking free function on a pointer allocated with new, as well as invoking delete on a pointer allocated with malloc/realloc/calloc function, result in undefined

— AUTOSAR CONFIDENTIAL —

**Rule A18-5-1 (required, implementation, automated)**

and does not invoke class's constructors and destructors.

**Functions malloc, calloc, realloc and free shall not be used.**

[\(A18-5-5\)](#page-286-0).

**Issue: Solution:**

Not deterministic execution time of memory

allocation and deallocation

**Rationale**

behavior.

281 of 397

AUTOSAR AP Release 17-10

for managing resource and memory acquisition and release [\(A18-5-2\)](#page-282-0). It is prohibited to make calls to new and delete operators explicitly, to force programmers to assign each allocated memory block to manager object which deallocates the memory automatically on leaving its scope. Also, the form of delete operator used for memory deallocation needs to match the form of new operator used for memory allocation [\(A18-5-3\)](#page-284-0).

guarantee that no memory fragmentation occurs

used in the project, so memory block can not be accessed as it would be of another type. Memory allocator used in the project needs to guarantee that objects do not overlap in the physical storage [\(A18-](#page-286-0)

maximum amount of dynamic memory it needs, so running out of memory must not occur during faultless execution. The memory would be preallocated before run-time phase of the program

Memory allocator used in the project needs to guarantee that memory allocation and deallocation are executed within defined time constraints that are appropriate for the response time constraints defined for the real-time system and its programs

Also, note that realloc function should only be used on memory allocated via malloc or

This rule does not apply to dynamic memory allocation/deallocation performed in userdefined overloads of new and delete operators or malloc and free functions custom

// \$Id: A18-5-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

static\_cast<std::int32\_t\*>(calloc(10, sizeof(std::int32\_t)));

static\_cast<std::int32\_t\*>(realloc(array1, 10 \* sizeof(std::int32\_t)));

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int32\_t\* p1 = static\_cast<std::int32\_t\*>(malloc(sizeof(std::int32\_t)));

calloc functions.

implementations.

 #include <cstdint> #include <cstdlib>

// Non-compliant

void F1() noexcept(false)

std::int32\_t\* p2 = new std::int32\_t(0);

std::int32\_t\* array3 = new std::int32\_t[10];

**Exception**

**Example**

\*p1 = 0;

// Compliant

 // Compliant delete p2;

free(p1);

// Non-compliant

// Non-compliant

// Non-compliant

// Compliant

 // Compliant delete[] array3;

 // Non-compliant free(array2);

 // Non-compliant free(array1);

// Non-compliant

282 of 397

void F2() noexcept(false)

std::int32\_t\* array1 =

std::int32\_t\* array2 =

{

}

{

<sup>42</sup> std::int32\_t\* p1 = static\_cast<std::int32\_t\*>(malloc(sizeof(std::int32\_t)));

• HIC++ v4.0 [\[8\]](#page-300-4): [5.3.2 Allocate memory using new and release it using delete.](http://www.codingstandard.com/rule/5-3-2-allocate-memory-using-new-and-release-it-using-delete/)

If a resource returned by operator new is assigned to a raw pointer, then a developer's

It is highly recommended to follow RAII design pattern or use manager objects that

Note: When passing pointers among scopes, use std::unique\_ptr to transfer ownership and std::shared\_ptr to share ownership. Use std::weak\_ptr to break cycles of std::shared\_ptr. Functions that do not extend lifetime shall not take parameters as

If the result of explicit resource allocation using new operator is immediately given to a manager object or a RAII class which does not provide a safe alternative for memory

This rule does not apply to dynamic memory allocation/deallocation performed in user-

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[10\]](#page-300-6): [R.10: Avoid malloc\(\) and free\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-mallocfree)

**Rule A18-5-2 (required, implementation, partially automated)**

manage the lifetime of variables with dynamic storage duration, e.g.:

**Operators new and delete shall not be called explicitly.**

mistake, an exception or a return may lead to memory leak.

• std::unique\_ptr along with std::make\_unique

• std::shared\_ptr along with std::make\_shared

allocation, then it is not a violation of the rule.

defined RAII classes and managers.

<sup>43</sup> // Non-compliant - undefined behavior

<sup>49</sup> void operator delete(void\* ptr) noexcept

<span id="page-282-0"></span><sup>51</sup> std::free(ptr); // Compliant by exception

<sup>46</sup> std::int32\_t\* p2 = new std::int32\_t(0); // Compliant <sup>47</sup> free(p2); // Non-compliant - undefined behavior

<sup>44</sup> delete p1;

**See also**

**Rationale**

• std::string

• std::vector

smart pointers.

**Exception**

**Example**

283 of 397

45

<sup>48</sup> }

<sup>50</sup> {

<sup>52</sup> }

// \$Id: A18-5-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

new std::int32\_t{0}; // Non-compliant - new called explicitly

throw std::runtime\_error{"Error"}; // Memory leak could occur here

std::unique\_ptr<std::int32\_t> ptr1 = std::make\_unique<std::int32\_t>(

// alternative for dynamic array

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw std::runtime\_error{"Error"}; // No memory leaks

0); // Compliant - alternative for 'new std::int32\_t(0)'

 0}); // Non-compliant - unique\_ptr provides make\_unique // function which shall be used instead of explicit

 #include <cstdint> #include <memory> #include <vector> std::int32\_t Fn1()

std::int32\_t errorCode{0};

std::int32\_t\* ptr =

if (errorCode != 0)

if (errorCode != 0)

std::int32\_t Fn2()

std::int32\_t errorCode{0};

// new operator

if (errorCode != 0)

if (errorCode != 0)

std::shared\_ptr<std::int32\_t> ptr3 =

return 1; // No memory leaks

return 1; // Memory leak could occur here

return errorCode; // Memory leak could occur here

std::unique\_ptr<std::int32\_t> ptr2(new std::int32\_t{

std::make\_shared<std::int32\_t>(0); // Compliant

std::vector<std::int32\_t> array; // Compliant

{

// ...

{

 } // ...

{

 } // ...

}

{

{

 } // ...

{

}

284 of 397

// ...

public:

 private: T\* object;

 template <typename T> class ObjectManager

// Implementation

std::int32\_t Fn3()

if (errorCode != 0)

if (errorCode != 0)

std::int32\_t errorCode{0};

}

{

};

{

{

 } // ...

{

 } // ...

**See also**

}

return errorCode; // No memory leaks

~ObjectManager() { delete object; }

ObjectManager<std::int32\_t> manager{

return 1; // No memory leak

[management functions.](hhttp://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-newaes60-avoid-new-and-delete-outside-resource-management-functions)

[where a pointer is needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unique_ptr)

[than smart pointers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f7-for-general-use-take-t-or-t-arguments-rather-than-smart-pointers)

[ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r20-use-unique_ptr-or-shared_ptr-to-represent-ownership)

285 of 397

<span id="page-284-0"></span>return errorCode; // No memory leak

[resource allocation to a manager object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-immediate-allocar12-immediately-give-the-result-of-an-explicit-resource-allocation-to-a-manager-object)

explicit ObjectManager(T\* obj) : object{obj} {}

new std::int32\_t{0}}; // Compliant by exception

throw std::runtime\_error{"Error"}; // No memory leak

• C++ Core Guidelines [\[10\]](#page-300-6): [R.11: Avoid calling new and delete explicitly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-newdeletear11-avoid-calling-new-and-delete-explicitly)

• C++ Core Guidelines [\[10\]](#page-300-6): [R.12: Immediately give the result of an explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-immediate-allocar12-immediately-give-the-result-of-an-explicit-resource-allocation-to-a-manager-object)

• C++ Core Guidelines [\[10\]](#page-300-6): [ES.60: Avoid new and delete outside resource](hhttp://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-newaes60-avoid-new-and-delete-outside-resource-management-functions)

• C++ Core Guidelines [\[10\]](#page-300-6): F.7: [For general use, take T\\* or T& arguments rather](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f7-for-general-use-take-t-or-t-arguments-rather-than-smart-pointers)

• C++ Core Guidelines [\[10\]](#page-300-6): F.26: [Use a unique\\_ptr<T> to transfer ownership](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unique_ptr)

• C++ Core Guidelines [\[10\]](#page-300-6): R.20: [Use unique\\_ptr or shared\\_ptr to represent](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r20-use-unique_ptr-or-shared_ptr-to-represent-ownership)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

• C++ Core Guidelines [\[10\]](#page-300-6): F.27: [Use a shared\\_ptr<T> to share ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-shared_ptr)

• C++ Core Guidelines [\[10\]](#page-300-6): R.21: [Prefer unique\\_ptr over shared\\_ptr unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r21-prefer-unique_ptr-over-shared_ptr-unless-you-need-to-share-ownership)

• C++ Core Guidelines [\[10\]](#page-300-6): R.24: [Use std::weak\\_ptr to break cycles of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r24-use-stdweak_ptr-to-break-cycles-of-shared_ptrs)

• C++ Core Guidelines [\[10\]](#page-300-6): R.30: [Take smart pointers as parameters only to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r30-take-smart-pointers-as-parameters-only-to-explicitly-express-lifetime-semantics)

• C++ Core Guidelines [\[10\]](#page-300-6): R.32: [Take a unique\\_ptr<widget> parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r32-take-a-unique_ptrwidget-parameter-to-express-that-a-function-assumes-ownership-of-a-widget)

• C++ Core Guidelines [\[10\]](#page-300-6): R.33: [Take a unique\\_ptr<widget>& parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r33-take-a-unique_ptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

• C++ Core Guidelines [\[10\]](#page-300-6): R.34: [Take a shared\\_ptr<widget> parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r34-take-a-shared_ptrwidget-parameter-to-express-that-a-function-is-part-owner)

• C++ Core Guidelines [\[10\]](#page-300-6): R.35: [Take a shared\\_ptr<widget>& parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r35-take-a-shared_ptrwidget-parameter-to-express-that-a-function-might-reseat-the-shared-pointer)

• C++ Core Guidelines [\[10\]](#page-300-6): R.36: [Take a const shared\\_ptr<widget>& parameter](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r36-take-a-const-shared_ptrwidget-parameter-to-express-that-it-might-retain-a-reference-count-to-the-object-)

• C++ Core Guidelines [\[10\]](#page-300-6): R.37: [Do not pass a pointer or reference obtained](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r37-do-not-pass-a-pointer-or-reference-obtained-from-an-aliased-smart-pointer)

**The form of delete operator shall match the form of new operator used to**

Plain and array forms of new and delete operators must not be mixed. If new or new[] operator was used to allocate the memory, then respectively delete or delete[] operator

<sup>1</sup> // \$Id: A18-5-3.cpp 289442 2017-10-04 10:57:23Z michal.szczepankiewicz \$

<sup>6</sup> new std::int32\_t[10]; // new[] operator used to allocate the

<sup>9</sup> delete[] array; // Non-compliant - delete[] operator supposed to be used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>7</sup> // memory for an array

• C++ Core Guidelines [\[10\]](#page-300-6): R.22: [Use make\\_shared\(\) to make shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r22-use-make_shared-to-make-shared_ptrs)

• C++ Core Guidelines [\[10\]](#page-300-6): R.23: [Use make\\_unique\(\) to make unique\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r23-use-make_unique-to-make-unique_ptrs)

[need to share ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r21-prefer-unique_ptr-over-shared_ptr-unless-you-need-to-share-ownership)

[explicitly express lifetime semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r30-take-smart-pointers-as-parameters-only-to-explicitly-express-lifetime-semantics)

[express that a function reseats the widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r33-take-a-unique_ptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

[express that a function is part owner.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r34-take-a-shared_ptrwidget-parameter-to-express-that-a-function-is-part-owner)

[from an aliased smart pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r37-do-not-pass-a-pointer-or-reference-obtained-from-an-aliased-smart-pointer)

is supposed to be used to deallocate it.

**allocate the memory.**

**Rationale**

**Example**

<sup>3</sup> void Fn1()

<sup>8</sup> // ...

286 of 397

<sup>4</sup> {

<sup>2</sup> #include <cstdint>

<sup>5</sup> std::int32\_t\* array =

[express that a function assumes ownership of a widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r32-take-a-unique_ptrwidget-parameter-to-express-that-a-function-assumes-ownership-of-a-widget)

[express that a function might reseat the shared pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r35-take-a-shared_ptrwidget-parameter-to-express-that-a-function-might-reseat-the-shared-pointer)

**Rule A18-5-3 (required, implementation, automated)**

[to express that it might retain a reference count to the object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r36-take-a-const-shared_ptrwidget-parameter-to-express-that-it-might-retain-a-reference-count-to-the-object-)

[shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r24-use-stdweak_ptr-to-break-cycles-of-shared_ptrs)

• HIC++ v4.0 [\[8\]](#page-300-4): [5.3.3 Ensure that the form of delete matches the form of new](http://www.codingstandard.com/rule/5-3-3-ensure-that-the-form-of-delete-matches-the-form-of-new-used-to-allocate-the-memory/)

**If a project has sized or unsized version of operator "delete" globally defined,**

Since C++14 Language Standard it is allowed to overload both sized and unsized versions of the "delete" operator. Sized version provides more efficient way of memory deallocation than the unsized one, especially when the allocator allocates in size

std::int32\_t\* object = new std::int32\_t{0}; // new operator used to

delete object; // Non-compliant - delete operator supposed to be used

// integer type

 std::int32\_t\* object = new std::int32\_t{0}; std::int32\_t\* array = new std::int32\_t[10];

 delete[] array; // Compliant delete object; // Compliant

[used to allocate the memory.](http://www.codingstandard.com/rule/5-3-3-ensure-that-the-form-of-delete-matches-the-form-of-new-used-to-allocate-the-memory/)

**Rule A18-5-4 (required, implementation, automated)**

categories instead of storing the size nearby the object.

//% \$Id: A18-5-4.cpp 289415 2017-10-04 09:10:20Z piotr.serwa \$

void\* ptr) noexcept // Compliant - sized version is defined

std::size\_t size) noexcept // Compliant - unsized version is defined

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**then both sized and unsized versions shall be defined.**

// allocate the memory for an

}

{

}

{

<span id="page-286-1"></span>}

void Fn2()

// ...

void Fn3()

// ...

**See also**

**Rationale**

**Example**

{

}

{

}

 #include <cstdlib> void operator delete(

std::free(ptr);

<span id="page-286-0"></span>std::free(ptr);

void\* ptr,

287 of 397

void operator delete(

**Memory management functions shall ensure the following: (a) deterministic behavior resulting with the existence of worst-case execution time, (b) avoiding memory fragmentation, (c) avoid running out of memory, (d) avoiding mismatched allocations or deallocations, (e) no dependence on**

Memory management errors occur commonly and they can affect application stability and correctness. The main problems of dynamic memory management are as

• Non deterministic worst-case execution time of allocation and deallocation

Custom memory management functions (custom allocators) need to address all of this

To ensure the worst-case execution time, the memory management functions need to

To prevent running out of memory, an executable is supposed to define its maximal

Memory management functions include operators new and delete, as well as lowlevel functions malloc and free. Nevertheless code written in C++ language uses new and delete operators, and direct use of malloc and free operations do not occur, some libraries, e.g. exception handling mechanism routines of libgcc uses malloc and free functions directly and omits new and delete operators usage. Custom memory management functionality needs to provide custom implementation of C++ new and delete operators, as well as implementation of malloc and free operations to hide

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

memory needs, which are pre-allocated for this executable during its startup.

incorrect dynamic memory allocation/deallocation in linked libraries.

<sup>1</sup> //% \$Id: A18-5-5.cpp 289815 2017-10-06 11:19:11Z michal.szczepankiewicz \$

**Rule A18-5-5 (required, implementation, partially automated)**

**See also**

**Rationale**

following:

**Example**

288 of 397

<sup>3</sup> #define \_\_GNU\_SOURCE <sup>4</sup> #include <dlfcn.h> <sup>5</sup> #include <cstddef>

2

• none

**non-deterministic calls to kernel.**

• Invalid memory access

• Memory fragmentation

• Running out of memory

• Mismatched allocations and deallocations

problems for the project and all libraries used in the project.

be executed without context switch and without syscalls.

<sup>7</sup> void\* MallocBad(size\_t size) // Non-compliant, malloc from libc does not <sup>8</sup> // guarantee deterministic execution time

<sup>10</sup> void\* (\*libcMalloc)(size\_t) = (void\* (\*)(size\_t))dlsym(RTLD\_NEXT, "malloc");

<sup>14</sup> void FreeBad(void\* ptr) // Non-compliant, malloc from libc does not guarantee

<sup>21</sup> void\* MallocGood(size\_t size) // Compliant - custom malloc implementation that <sup>22</sup> // will guarantee deterministic execution time

<sup>24</sup> // Custom implementation that provides deterministic worst-case execution

<sup>28</sup> void FreeGood(void\* ptr) // Compliant - custom malloc implementation that will

<sup>31</sup> // Custom implementation that provides deterministic worst-case execution

**An analysis shall be performed to analyze the failure modes of dynamic memory management. In particular, the following failure modes shall be analyzed: (a) non-deterministic behavior resulting with nonexistence of worst-case execution time, (b) memory fragmentation, (c) running out of memory, (d) mismatched allocations and deallocations, (e) dependence on**

The worst-case execution time and behavior of memory management functions are specific to each implementation. In order to use dynamic memory in the project, an analysis needs to be done to determine possible errors and worst-case execution time

Note that standard C++ implementation violates some of this requirements. However,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

listed problems can be addressed by implementing a custom memory allocator.

<sup>29</sup> // guarantee deterministic execution time

**Rule A18-5-6 (required, implementation, non-automated)**

**non-deterministic calls to kernel.**

of allocation and deallocation functions.

<sup>17</sup> void (\*libcFree)(void\*) = (void (\*)(void\*))dlsym(RTLD\_NEXT, "free");

<sup>15</sup> // deterministic execution time

6

<sup>9</sup> {

<sup>12</sup> } 13

<sup>16</sup> {

<sup>19</sup> } 20

<sup>23</sup> {

<sup>26</sup> } 27

<sup>30</sup> {

<span id="page-288-0"></span><sup>33</sup> }

<sup>25</sup> // time

<sup>32</sup> // time

**See also**

**Rationale**

289 of 397

• none

<sup>11</sup> return libcMalloc(size);

<sup>18</sup> libcFree(ptr);

**If non-realtime implementation of dynamic memory management functions is used in the project, then memory shall only be allocated and deallocated**

If worst-case execution time of memory management functions can not be determined, then dynamic memory usage is prohibited during realtime program phase, but it can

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

**See also**

**Rationale**

**Example**

{

{

{

}

{

 } }

290 of 397

}

{

return retCode;

int main(int, char\*\*)

See: [Real-time](#page-390-2).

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

 std::vector<std::int32\_t> vec; // Compliant vec.reserve(10); // Compliant

**Local objects shall be allocated on the stack.**

**Rule A18-5-8 (required, implementation, partially automated)**

Allocating local objects on stack implies that there is no additional allocation and

Note: This rule applies only to objects created in a scope, it does not forbid this object

Objects causing high memory utilization may be allocated on heap using memory

deallocation cost, which would occur when using memory managing objects.

//% \$Id: A18-5-8.cpp 289816 2017-10-06 11:19:42Z michal.szczepankiewicz \$

std::int8\_t code = AppMainLoop();

to internally allocate memory on heap.

constexpr static size\_t maxSize = 65535;

using BitmapRawType = std::array<uint8\_t, maxSize>;

// read bitmapSize bytes from the file path

void AddWidgetToLayout(int32\_t row, int32\_t col)

StackBitmap(const std::string& path, uint32\_t bitmapSize)

const BitmapRawType& GetBitmap() const noexcept { return bmp; }

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-290-0"></span>}

return code;

• none

**See also**

**Rationale**

**Exception**

**Example**

{

{

}

private:

291 of 397

BitmapRawType bmp;

 }; 

public:

managing objects.

 #include <cstdint> #include <memory> #include <vector>

class StackBitmap

• C++ Core Guidelines [\[10\]](#page-300-6): R.5: [Prefer scoped objects, don't heap-allocate](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r5-prefer-scoped-objects-dont-heap-allocate-unnecessarily)

Using the std::bind function makes the function call less readable and may lead to the developer confusing one function parameter with another. Also, compilers are less

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>24</sup> auto idx = std::make\_pair(row, col); // Compliant

<sup>32</sup> std::vector<uint8\_t> bmp1(bitmapSize); // Compliant

<sup>34</sup> StackBitmap bmp2(path, bitmapSize); // Non-compliant

<sup>41</sup> CalcAverageBitmapColor("path/to/bitmap.bmp", 32000);

——————————————————————————

**Rule M18-7-1 (required, implementation, automated)**

**Rule A18-9-1 (required, implementation, automated)**

likely to inline the functions that are created using std::bind.

It is recommended to use lambda expressions instead.

**The signal handling facilities of <csignal> shall not be used.**

<sup>26</sup> row, col); // Non-compliant

<sup>27</sup> // addWidget to index idx

<sup>33</sup> // read bitmap from path

<sup>40</sup> AddWidgetToLayout(5, 8);

[unnecessarily.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#r5-prefer-scoped-objects-dont-heap-allocate-unnecessarily)

<span id="page-291-0"></span>**Other runtime support**

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

292 of 397

**The std::bind shall not be used.**

<sup>35</sup> bmp2.GetBitmap();

<sup>38</sup> int main(int, char\*\*)

<sup>43</sup> return 0;

**See also**

<sup>25</sup> auto spIdx = std::make\_shared<std::pair<int32\_t, int32\_t>>(

<sup>30</sup> uint8\_t CalcAverageBitmapColor(const std::string& path, uint32\_t bitmapSize)

<sup>23</sup> {

<sup>28</sup> } 29

<sup>31</sup> {

<sup>36</sup> } 37

<sup>39</sup> {

42

<sup>44</sup> }

// \$Id: A18-9-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

auto function = std::bind(&Fn, std::placeholders::\_1, y); // Non-compliant

• Effective Modern C++ [\[12\]](#page-300-12): Item 34: Prefer lambdas to std::bind

**Forwarding values to other functions shall be done via: (1) std::move if the value is an rvalue reference, (2) std::forward if the value is forwarding**

The std::move function unconditionally casts an rvalue reference to rvalue, while the std::forward function does the same if and only if the argument was initialized with an

• std::move should be used for forwarding rvalue references to other functions, as

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A18-9-2 (required, implementation, automated)**

rvalue. Both functions should be used as follows:

rvalue reference always bounds to rvalue

**Example**

class A

{

};

{

}

{

}

{

<span id="page-292-0"></span>}

 #include <cstdint> #include <functional>

// Implementation

// Implementation

void F1() noexcept

double y = 0.0;

 A const a{}; function(a);

void F2() noexcept

 Fn(a, y); }; // Compliant

 A const a{}; lambda(a);

**reference.**

**Rationale**

293 of 397

// ...

**See also**

double y = 0.0;

// ...

void Fn(A const& a, double y) noexcept

auto lambda = [](A const& a) -> void {

• std::forward should be used for forwarding forwarding references to other

Note that parameter of type "auto&&" is also considered as a forwarding reference for

functions, as forwarding reference might be bound to lvalue or rvalue

// \$Id: A18-9-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

: str(std::move(s)) // Compliant - forwarding rvalue reference

Fn1(std::forward<T>(param)); // Compliant - forwarding forwarding reference

Fn1(std::move(param)); // Non-compliant - forwarding forwarding reference

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

the purpose of this rule.

explicit A(std::string&& s)

**Example**

class A

public:

private:

std::string str;

void Fn1(const B& lval)

void Fn1(B&& rval)

 template <typename T> void Fn2(T&& param)

 template <typename T> void Fn3(T&& param)

void Fn4() noexcept

B& b2 = b1;

// via std::move

 Fn2(b2); // fn1(const B&) is called Fn2(std::move(b1)); // fn1(B&&) is called Fn3(b2); // fn1(B&&) is called Fn3(std::move(b1)); // fn1(B&&) is called

{

 { }

 }; class B

 { };

 { }

 { }

{

}

{

}

{

<span id="page-293-0"></span>}

B b1;

294 of 397

 #include <cstdint> #include <string> #include <utility>

• Effective Modern C++ [\[12\]](#page-300-12): Item 25. Use std::move on rvalue references,

• C++ Core Guidelines [\[10\]](#page-300-6): F.18: [For "consume" parameters, pass by X&& and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume)

• C++ Core Guidelines [\[10\]](#page-300-6): F.19: [For "forward" parameters, pass by TP&& and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

• HIC++ v4.0 [\[8\]](#page-300-4)[:17.3.2 Use std::forward to forward universal references](http://www.codingstandard.com/rule/17-3-2-use-stdforward-to-forward-universal-references/)

**The std::move shall not be used on objects declared const or const&.**

<sup>1</sup> // \$Id: A18-9-3.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

<sup>10</sup> A a2 = a1; // Compliant - copy constructor is called <sup>11</sup> A a3 = std::move(a1); // Non-compliant - copy constructor is called <sup>12</sup> // implicitly instead of move constructor

**Rule A18-9-4 (required, implementation, automated)**

**An argument to std::forward shall not be subsequently used.**

If an object is declared const or const&, then it will actually never be moved using the

• HIC++ v4.0 [\[8\]](#page-300-4): [17.3.1 Do not use std::move on objects declared with const or](http://www.codingstandard.com/rule/17-3-1-do-not-use-stdmove-on-objects-declared-with-const-or-const-type/)

Depending on the value category of parameters used in the call, std::forward may result in a move of the parameter. When the value is an lvalue, modifications to the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::forward on universal references.

[std::move the parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume)

[only std::forward the parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

**Rule A18-9-3 (required, implementation, automated)**

**See also**

**Rationale**

std::move.

**Example**

<sup>3</sup> class A

<sup>7</sup> void F1()

**See also**

**Rationale**

295 of 397

<sup>4</sup> {

<sup>6</sup> };

<sup>8</sup> {

<span id="page-294-0"></span><sup>13</sup> }

<sup>2</sup> #include <utility>

<sup>9</sup> const A a1{};

<sup>5</sup> // Implementation

[const& type.](http://www.codingstandard.com/rule/17-3-1-do-not-use-stdmove-on-objects-declared-with-const-or-const-type/)

parameter will affect the argument of the caller. If the value is an rvalue, the value may

• HIC++ v4.0 [\[8\]](#page-300-4): [17.3.3 Do not subsequently use the argument to std::forward.](http://www.codingstandard.com/rule/17-3-3-do-not-subsequently-use-the-argument-to-stdforward/)

<sup>1</sup> // \$Id: A18-9-4.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

be in indeterminate state after the call to std::forward.

<sup>12</sup> f1(std::forward<T1>(t1), std::forward<T2>(t2));

**Rule M19-3-1 (required, implementation, automated)**

**Rule A23-0-1 (required, implementation, automated)**

return to a const\_iterator, removes implicit conversions.

**An iterator shall not be implicitly converted to const\_iterator.**

The Standard Template Library introduced methods for returning const iterators to containers. Making a call to these methods and immediately assigning the value they

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**The error indicator errno shall not be used.**

**Example**

<sup>7</sup> // ...

**See also**

<span id="page-295-1"></span>**Error numbers**

<span id="page-295-3"></span>**General**

**Rationale**

296 of 397

See MISRA C++ 2008 [\[6\]](#page-300-2)

<span id="page-295-2"></span>**Containers library - partial**

<sup>8</sup> };

<sup>11</sup> {

<sup>14</sup> };

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <iostream> <sup>4</sup> #include <utility>

<sup>5</sup> template <typename T1, typename T2> <sup>6</sup> void F1(T1 const& t1, T2& t2){

<sup>9</sup> template <typename T1, typename T2>

<span id="page-295-0"></span>**Diagnostics library - partial**

<sup>10</sup> void F2(T1&& t1, T2&& t2)

<sup>13</sup> ++t2; // Non-compliant

//% \$Id: A23-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

for (std::vector<std::int32\_t>::const\_iterator iter{v.cbegin()},

void Fn1(std::vector<std::int32\_t>& v) noexcept

void Fn2(std::vector<std::int32\_t>& v) noexcept

void Fn3(std::vector<std::int32\_t>& v) noexcept

for (auto iter{v.cbegin()}, end{v.cend()}; iter != end;

for (std::vector<std::int32\_t>::const\_iterator iter{v.begin()},

**Rule M27-0-1 (required, implementation, automated)**

**The stream input/output library <cstdio> shall not be used.**

• HIC++ v4.0 [\[8\]](#page-300-4): [17.4.1 Use const container calls when result is immediately](http://www.codingstandard.com/rule/17-4-1-use-const-container-calls-when-result-is-immediately-converted-to-a-const-iterator/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Example**

{

{

 } } 

{

 } } 

{

 } }

// ...

**See also**

<span id="page-296-1"></span>**General**

297 of 397

{

{

// ...

// ...

 end{v.end()}; iter != end;

++iter) // Non-compliant

[converted to a const iterator.](http://www.codingstandard.com/rule/17-4-1-use-const-container-calls-when-result-is-immediately-converted-to-a-const-iterator/)

<span id="page-296-0"></span>**Input/output library - partial**

 #include <cstdint> #include <vector>

 end{v.cend()}; iter != end;

++iter) // Compliant

++iter) // Compliant

An "attacker" who fully or partially controls the content of an application's buffer can crash the process, view the content of the stack, view memory content, write to random

This rule concerns network inputs, as well as inputs that are received from other

processes or other software components over IPC or through component APIs.

// \$Id: A27-0-1.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

void F1(const char\* name) // name restricted to 256 or fewer characters

name); // Non-compliant - no additional check for overflows

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 static const char format[] = "Name: %s ."; size\_t len = strlen(name) + sizeof(format);

**Rule A27-0-1 (required, implementation, non-automated) Inputs from independent components shall be validated.**

memory locations or execute code with permissions of the process.

See MISRA C++ 2008 [\[6\]](#page-300-2)

**Rationale**

**Example**

{

{

}

{

}

{

}

}

{

 #include <string.h> #include <cstdint> #include <cstdio>

char\* msg = new char[len];

if (msg == nullptr)

 std::int32\_t ret = snprintf(msg, len, format,

if (ret < 0)

// Handle an error

// Handle an error

// Handle truncated output

else if (ret >= len)

fprintf(stderr, msg);

void F2(const char\* name)

delete[] msg;

298 of 397

 fprintf(stderr, format, name); // Compliant - untrusted input passed as one // of the variadic arguments, not as part of

• SEI CERT C++ [\[9\]](#page-300-5): [FIO30-C. Exclude user input from format strings.](https://www.securecoding.cert.org/confluence/display/c/FIO30-C.+Exclude+user+input+from+format+strings)

**A C-style string shall guarantee sufficient space for data and the null**

To prevent buffer overflows, it needs to be ensured that the destination is of sufficient

Note that C-style string requires additional space for null character to indicate the end

// vulnerable format string

**Rule A27-0-2 (required, implementation, automated)**

size to hold the character data to be copied and the null terminator.

// \$Id: A27-0-2.cpp 289436 2017-10-04 10:45:23Z michal.szczepankiewicz \$

std::cin >> string1 >> string2; // Compliant - no buffer overflows

std::cin >> buffer; // Non-compliant - this could lead to a buffer overflow

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

of the string, while the C++ std::basic\_string does that implicitly.

static const char format[] = "Name: %s .";

}

**See also**

**terminator.**

**Rationale**

**Example**

{

}

{

}

{

 try {

}

{

}

299 of 397

 #include <iostream> #include <string> void F1() noexcept

char buffer[10];

void F2() noexcept

char buffer[32];

 std::string string1; std::string string2;

void F3(std::istream& in) noexcept

in.read(buffer, sizeof(buffer));

catch (std::ios\_base::failure&)

// Handle an error

• SEI CERT C++ [\[9\]](#page-300-5): [STR50-CPP. Guarantee that storage for strings has sufficient](https://www.securecoding.cert.org/confluence/display/cplusplus/STR50-CPP.+Guarantee+that+storage+for+strings+has+sufficient+space+for+character+data+and+the+null+terminator)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::string str(buffer); // Non-compliant - if 'buffer' is not null

// to undefined behavior.

std::string str(buffer, in.gcount()); // Compliant

[space for character data and the null terminator.](https://www.securecoding.cert.org/confluence/display/cplusplus/STR50-CPP.+Guarantee+that+storage+for+strings+has+sufficient+space+for+character+data+and+the+null+terminator)

void F4(std::istream& in) noexcept

in.read(buffer, sizeof(buffer));

catch (std::ios\_base::failure&)

// Handle an error

char buffer[32];

// terminated, then constructing std::string leads

}

{

 try {

}

{

}

**See also**

300 of 397

}

[1] *ISO/IEC 14882:2003, The C++ Standard Incorporating Technical Corrigendum 1*,

<span id="page-300-10"></span>[2] *ISO/IEC 14882:2011, ISO International Standard ISO/IEC 14882:2011(E) - Programming Language C++*, International Organization of Standardization, 2011.

<span id="page-300-1"></span>[3] *ISO/IEC 14882:2014, ISO International Standard ISO/IEC 14882:2014(E) - Programming Language C++*, International Organization for Standardization, 2016.

<span id="page-300-14"></span>[4] *ISO 26262-6, Road vehicles - Functional safety - Part 6: Product development at*

<span id="page-300-8"></span>[5] *ISO 26262-8, Road vehicles - Functional safety - Part 8: Supporting processes*,

<span id="page-300-2"></span>[6] *MISRA C++:2008 Guidelines for the use of the C++ language in critical systems*,

<span id="page-300-3"></span>[7] *Joint Strike Fighter Air Vehicle C++ Coding Standards for the System Development and Demonstration Program*, Document Number 2RDU00001 Rev C, Lockheed

<span id="page-300-4"></span>[8] *High Integrity C++ Coding Standard Version 4.0*, Programming Research Ltd, 2013.

<span id="page-300-5"></span>[9] *Software Engineering Institute CERT C++ Coding Standard*, Software Engineering

<span id="page-300-16"></span>[12] Scott Meyers, *Effective Modern C++*, ISBN: 978-1-491-90399-5, O'Reilly, 2015.

[13] Bjarne Stroustrup, *The C++ Programming Language, Fourth Edition*, ISBN: 978-

<span id="page-300-15"></span>[14] Joshua Bloch, *Effective Java, Second Edition*, ISBN: 978-0321356680, Addison-

<span id="page-300-9"></span>[15] *cppreference.com, online reference for the C and C++ languages and standard*

<span id="page-300-11"></span>[17] *open-std.org, site holding a number of web pages for groups producing open*

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

*the software level*, International Organization for Standardization, 2011.

International Organization for Standardization, 2003.

International Organization for Standardization, 2011.

Institute Division at Carnegie Mellon University, 2016.

<span id="page-300-13"></span>[16] *stackoverflow.com, community of programmers*, 2017

<span id="page-300-12"></span>[11] *Google C++ Style Guide*, Google, 2017.

0-321-56384-2, Addison-Wesley, 2013.

<span id="page-300-7"></span><span id="page-300-6"></span>[10] Bjarne Stroustrup, Herb Sutter, *C++ Core Guidelines*, 2017.

Martin Corporation, 2005.

Wesley, 2008

*libraries*, 2017

*standards*, 2017

301 of 397

The Motor Industry Software Reliability Association, 2008.

<span id="page-300-0"></span>**7 References**

**Bibliography**

This section demonstrates the traceability of AUTOSAR C++14 rules to existing

1. Identical (only for MISRA C++): the rule text, rationale, exceptions, code example are identical. Only the rule classification can be different. There can be also an

2. Small differences: the content of the rule is included by AUTOSAR C++14 rules

3. Significant differences: the content of the rule is included by AUTOSAR C++14

4. Rejected: the rule in the referred document is rejected by AUTOSAR C++14

5. Implemented (only for ISO 26262): An ISO 26262 clause is implemented by the

MISRA C++:2008 [\[6\]](#page-300-2) is a required prerequisite for readers of the document. MISRA

The following table demonstrates the traceability to MISRA C++:2008. This is not considered as a reproduction of a part of MISRA C++:2008, but a mean to compare

— AUTOSAR CONFIDENTIAL —

**rule:**

2 - Small differences [M0-1-2](#page-17-2) Note about

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1 - Identical [M0-1-1](#page-17-2) -

1 - Identical [M0-1-3](#page-17-2) -

1 - Identical [M0-1-4](#page-17-2) -

1 - Identical [M0-1-5](#page-17-2) -

**Comment:**

added.

constexpr functions

6. Not yet analyzed: The rule is not yet analyzed in the current release.

<span id="page-301-0"></span>**A Traceability to existing standards**

important C++ coding standards and to ISO 26262.

For each rule, the relation is identified:

with minor differences.

AUTOSAR C++14 rules.

<span id="page-301-1"></span>**Traceability to MISRA C++:2008**

0-1-1 (Required) A project shall not

0-1-2 (Required) A project shall not

0-1-3 (Required) A project shall not

0-1-4 (Required) A project shall not contain non-volatile POD variables

0-1-5 (Required) A project shall not contain unused type declarations.

C++:2008 can be purchased over MISRA web store.

**MISRA Rule: Relation type: Related**

guidelines.

the two standards.

contain unreachable code.

contain infeasible paths.

contain unused variables.

having only one use.

302 of 397

additional note with clarifications.

rules with significant differences.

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

303 of 397

be documented.

AUTOSAR AP Release 17-10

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

2 - Small differences [A0-1-1](#page-17-2) Example reworked.

[A0-1-2](#page-19-0)

2 - Small differences [A0-1-2](#page-19-0) Rationale

1 - Identical [M0-1-8](#page-20-0) -

1 - Identical [M0-1-9](#page-20-0) -

3 - Significant differences [A0-1-4](#page-22-0) Unused

3 - Significant differences [A0-1-5](#page-24-0) Unused

1 - Identical [M0-2-1](#page-26-0) -

1 - Identical [M0-3-1](#page-26-1) -

1 - Identical [M0-3-2](#page-26-1) -

1 - Identical [M0-4-1](#page-26-2) -

1 - Identical [M0-4-2](#page-26-2) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [M0-1-10,](#page-20-0)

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

common, defined interface.

defined floating-point standard.

Corrigendum 1".

documented.

be documented.

used.

be used.

comments.

304 of 397

C++ comments.

AUTOSAR AP Release 17-10

floating-point implementations need to comply with IEEE 754 standard.

code shall conform to ISO/IEC 14882:2014.

the implementation of integer division shall comply with the C++ Language

character set explicitly specified

in rationale. Example extended.

level changed to

comments is not

out code sections is not allowed.

level changed to

"Required". Commentingout code sections is not allowed.

"Required".

allowed.

Standard.

in [A2-2-1.](#page-33-1)

3 - Significant differences [A0-4-1](#page-26-2) Specified that

2 - Small differences [A1-1-1](#page-29-1) Specified that the

3 - Significant differences [A0-4-2](#page-27-0) Specified that

4 - Rejected - Rule rejected. The

2 - Small differences [A2-5-1](#page-34-0) All trigraphs listed

3 - Significant differences [A2-8-4](#page-38-0) Using the C-style

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A2-8-1](#page-35-0) Commenting-

2 - Small differences [A2-8-1](#page-35-0) Obligation

1 - Identical [M2-10-1](#page-39-1) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A2-6-1](#page-34-1) Obligation

1 - Identical [M1-0-2](#page-30-0) -

2-10-2 (Required) Identifiers declared in an inner scope shall not hide an identifier declared in an outer scope.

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

14882:2003 shall be used.

a unique identifier.

be reused.

be used.

be upper case.

be concatenated.

One Definition Rule.

initialization.

305 of 397

compatible types.

declared at block scope.

AUTOSAR AP Release 17-10

rationale. Example

name" changed to "A user-defined type name". Example extended.

level changed to

to ISO/IEC 14882:2014.

reformulated. Example extended.

this rule applies to arrays with external linkage only.

"Required". Rationale reformulated.

extended.

enum

2 - Small differences [A2-11-1](#page-39-1) Added a note to

2 - Small differences [A2-11-3](#page-42-0) "A class, union or

2 - Small differences [A2-14-1](#page-45-0) Standard changed

2 - Small differences [A2-14-2](#page-45-1) Example extended.

2 - Small differences [A3-1-4](#page-49-0) Specified that

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A3-1-1](#page-47-1) Rationale

3 - Significant differences [A2-11-4](#page-43-0) Obligation

1 - Identical [M2-10-6](#page-44-0) -

1 - Identical [M2-13-2](#page-45-1) -

1 - Identical [M2-13-3](#page-45-1) -

1 - Identical [M2-13-4](#page-45-1) -

1 - Identical [M3-1-2](#page-49-0) -

1 - Identical [M3-2-1](#page-50-0) -

— AUTOSAR CONFIDENTIAL —

1 - Identical [M2-10-3](#page-41-0) -

1 - Identical [M3-2-2](#page-50-0) -

1 - Identical [M3-2-3](#page-50-0) -

1 - Identical [M3-2-4](#page-50-0) -

1 - Identical [M3-3-2](#page-54-0) -

1 - Identical [M3-4-1](#page-55-0) -

1 - Identical [M3-9-1](#page-55-1) -

3 - Significant differences [M3-9-1](#page-55-1) Rule

1 - Identical [M3-9-3](#page-56-2) -

1 - Identical [M4-5-1](#page-56-1) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A4-5-1](#page-56-1) Changed the rule

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A3-3-1](#page-51-0) Added a note to

3-2-2 (Required) The One Definition

3-2-3 (Required) A type, object or function that is used in multiple translation units shall be declared in

3-2-4 (Required) An identifier with external linkage shall have exactly one

3-3-1 (Required) Objects or functions with external linkage shall be declared

3-3-2 (Required) If a function has internal linkage then all re-declarations shall include the static storage class

3-4-1 (Required) An identifier declared to be an object or type shall be defined in a block that minimizes its visibility.

3-9-1 (Required) The types used for an object, a function return type, or a function parameter shall be token-fortoken identical in all declarations and

3-9-2 (Advisory) typedefs that indicate size and signedness should be used in place of the basic numerical types.

3-9-3 (Required) The underlying bit representations of floating-point values

4-5-1 (Required) Expressions with type bool shall not be used as operands to built-in operators other than the assignment operator =, the logical operators &&, ||, !, the equality operators == and !=, the unary & operator, and the conditional operator.

4-5-2 (Required) Expressions with type enum shall not be used as operands to built-in operators other than the subscript operator [ ], the assignment operator =, the equality operators == and !=, the unary & operator, and the relational operators <, <=, >, >=.

Rule shall not be violated.

one and only one file.

definition.

specifier.

in a header file.

re-declarations.

shall not be used.

306 of 397

AUTOSAR AP Release 17-10

rationale. Example

title and rationale reformulated to use types from <cstdint> header file. All types that should be used were listed. Example changed.

so it applies to enum classes too.

Rationale reformulated. Example extended.

extended.

1 - Identical [M4-5-3](#page-58-0) -

1 - Identical [M4-10-1](#page-61-0) -

1 - Identical [M4-10-2](#page-62-2) -

1 - Identical [M5-0-2](#page-65-0) -

1 - Identical [M5-0-3](#page-65-0) -

1 - Identical [M5-0-4](#page-65-0) -

1 - Identical [M5-0-5](#page-65-0) -

1 - Identical [M5-0-6](#page-65-0) -

1 - Identical [M5-0-7](#page-65-0) -

1 - Identical [M5-0-8](#page-67-0) -

1 - Identical [M5-0-9](#page-67-0) -

1 - Identical [M5-0-10](#page-67-0) -

1 - Identical [M5-0-11](#page-67-0) -

1 - Identical [M5-0-12](#page-67-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

1 - Identical [A5-0-1](#page-62-1) Example

4-5-3 (Required) Expressions with type (plain) char and wchar\_t shall not be used as operands to built-in operators other than the assignment operator =, the equality operators == and !=, and

4-10-1 (Required) NULL shall not be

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

underlying type of the operand.

use of character values.

values.

307 of 397

the unary & operator.

constant.

standard permits.

different underlying type.

a cvalue expression.

of a cvalue expression.

of a cvalue expression.

used as an integer value.

AUTOSAR AP Release 17-10

rewritten to compile with C++ compiler

5-0-13 (Required) The condition of an if-statement and the condition of an iteration statement shall have type

5-0-14 (Required) The first operand of a conditional-operator shall have type

5-0-15 (Required) Array indexing shall be the only form of pointer arithmetic.

5-0-16 (Required) A pointer operand and any pointer resulting from pointer arithmetic using that operand shall both address elements of the same

5-0-17 (Required) Subtraction between pointers shall only be applied to pointers that address elements of the

5-0-18 (Required) >, >=, <, <= shall not be applied to objects of pointer type, except where they point to the same

5-0-19 (Required) The declaration of objects shall contain no more than two

5-0-20 (Required) Non-constant operands to a binary bitwise operator shall have the same underlying type.

5-0-21 (Required) Bitwise operators shall only be applied to operands of

5-2-1 (Required) Each operand of a logical && or ||shall be a postfix

5-2-2 (Required) A pointer to a virtual base class shall only be cast to a pointer to a derived class by means of

5-2-3 (Advisory) Casts from a base class to a derived class should not be performed on polymorphic types.

5-2-4 (Required) C-style casts (other than void casts) and functional notation casts (other than explicit constructor

levels of pointer indirection.

unsigned underlying type.

expression.

dynamic\_cast.

308 of 397

calls) shall not be used.

bool.

bool.

array.

array.

same array.

AUTOSAR AP Release 17-10

2 - Small differences [A5-0-2](#page-67-0) Example extended.

1 - Identical [M5-0-14](#page-70-0) -

1 - Identical [M5-0-15](#page-70-0) -

1 - Identical [M5-0-16](#page-70-0) -

1 - Identical [M5-0-17](#page-70-0) -

1 - Identical [M5-0-18](#page-70-0) -

1 - Identical [M5-0-20](#page-72-1) -

1 - Identical [M5-0-21](#page-72-1) -

1 - Identical [M5-2-1](#page-81-0) -

1 - Identical [M5-2-2](#page-81-0) -

1 - Identical [M5-2-3](#page-81-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A5-2-2](#page-82-0) Rule

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A5-0-3](#page-70-0) Example changed

- typedef replaced

title and rationale reformulated, detailed

explanation and

alternatives added. Example reworked.

possible

with using.

5-2-5 (Required) A cast shall not remove any const or volatile qualification from the type of a pointer

5-2-6 (Required) A cast shall not convert a pointer to a function to any other pointer type, including a pointer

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

shall not be overloaded.

contain side effects.

the left hand operand.

shall not contain side effects.

or reference.

to function type.

indirectly.

type.

type.

expression.

unsigned.

309 of 397

AUTOSAR AP Release 17-10

rationale. Example

title and rationale reformulated to

level changed to

level changed to

"Required".

"Required".

reinterpret\_cast usage. Example

reworked.

prohibit

reworked.

2 - Small differences [A5-2-3](#page-84-0) Added a note to

1 - Identical [M5-2-6](#page-85-0) -

3 - Significant differences [A5-2-4](#page-85-0) Rule

1 - Identical [M5-2-8](#page-86-0) -

1 - Identical [M5-2-11](#page-86-0) -

1 - Identical [M5-2-12](#page-88-0) -

1 - Identical [M5-3-1](#page-89-0) -

1 - Identical [M5-3-2](#page-89-0) -

1 - Identical [M5-3-3](#page-89-0) -

1 - Identical [M5-3-4](#page-89-0) -

1 - Identical [M5-8-1](#page-91-1) -

1 - Identical [M5-14-1](#page-93-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-9](#page-86-0) Obligation

2 - Small differences [M5-2-10](#page-86-0) Obligation

1 - Identical [M5-17-1](#page-94-0) -

1 - Identical [M5-18-1](#page-94-1) -

1 - Identical [M6-2-1](#page-94-4) -

1 - Identical [M6-2-2](#page-94-4) -

1 - Identical [M6-2-3](#page-94-4) -

1 - Identical [M6-3-1](#page-95-0) -

1 - Identical [M6-4-1](#page-95-1) -

1 - Identical [M6-4-2](#page-95-1) -

1 - Identical [M6-4-3](#page-95-1) -

1 - Identical [M6-4-4](#page-95-1) -

1 - Identical [M6-4-5](#page-95-1) -

1 - Identical [M6-4-6](#page-95-1) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-19-1](#page-94-2) Obligation

5-17-1 (Required) The semantic equivalence between a binary operator and its assignment operator form shall

(Required) The comma operator shall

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

body of a switch statement.

shall not lead to wrap-around.

not be used in subexpressions.

be preserved.

not be used.

or inequality.

5-18-1

6-2-1

6-

statement.

statement.

else clause.

6-4-

clause.

clause.

310 of 397

AUTOSAR AP Release 17-10

level changed to

"Required".

1 - Identical [M6-4-7](#page-95-1) -

1 - Identical [M6-5-2](#page-100-0) -

1 - Identical [M6-5-3](#page-100-0) -

1 - Identical [M6-5-4](#page-100-0) -

1 - Identical [M6-5-5](#page-100-0) -

1 - Identical [M6-5-6](#page-100-0) -

1 - Identical [M6-6-1](#page-103-0) -

1 - Identical [M6-6-2](#page-103-0) -

1 - Identical [M6-6-3](#page-103-0) -

— AUTOSAR CONFIDENTIAL —

4 - Rejected The goto statement

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A6-4-1](#page-95-1) Rule reformulated.

2 - Small differences [A6-5-2](#page-99-0) Additional

6-4-7 (Required) The condition of a switch statement shall not have bool

4-8 (Required) Every switch statement shall have at least one case-clause.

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

enclosing the goto statement.

the same function body.

well-formed for loop.

loop termination.

311 of 397

for the duration of the loop.

shall not have floating type.

type.

6-

>=.

or statement.

or expression.

6-

bool.

AUTOSAR AP Release 17-10

Example reworked.

note about floating types added. Rule

shall not be used, see: [A6-6-1.](#page-102-0) There can be more than one break in an iteration statement.

extended.

6-6-5 (Required) A function shall have a single point of exit at the end of the

7-1-1 (Required) A variable which is not modified shall be const qualified.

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

shall be documented.

than the global function main.

object is not modified.

"C" declarations.

not be used.

7-3-6

7-4-

7-

declaration.

312 of 397

function.

AUTOSAR AP Release 17-10

approach does not

improve readability, maintainability and testability. A function can have multiple points of

[A7-1-1,](#page-104-1) [A7-1-2](#page-104-2) that concern constexpr and const

specifiers.

necessarily

exit.

4 - Rejected Single point of exit

4 - Rejected - Rule replaced with

2 - Small differences [A7-1-2](#page-104-2) Example extended.

1 - Identical [M7-1-2](#page-106-0) -

1 - Identical [M7-3-1](#page-117-0) -

1 - Identical [M7-3-2](#page-117-0) -

1 - Identical [M7-3-3](#page-117-0) -

1 - Identical [M7-3-4](#page-117-0) -

1 - Identical [M7-3-5](#page-117-0) -

1 - Identical [M7-3-6](#page-117-0) -

1 - Identical [M7-4-1](#page-119-0) -

1 - Identical [M7-4-2](#page-119-0) -

1 - Identical [M7-4-3](#page-119-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1 - Identical [M7-5-1](#page-120-0) -

2 - Small differences [M7-5-2](#page-120-0) Added

3 - Significant differences [A7-5-2](#page-122-0) Rule reformulated

2 - Small differences [A7-5-1](#page-120-0) Obligation

1 - Identical [M8-0-1](#page-124-1) -

1 - Identical [M8-3-1](#page-125-0) -

1 - Identical [M8-4-2](#page-126-1) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A8-4-1](#page-126-0) Rationale

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

7-5-1 (Required) A function shall not return a reference or a pointer to an automatic variable (including parameters), defined within

7-5-2 (Required) The address of an object with automatic storage shall not be assigned to another object that may persist after the first object has ceased

7-5-3 (Required) A function shall not return a reference or a pointer to a parameter that is passed by reference

7-5-4 (Advisory) Functions should not call themselves, either directly or

8-0-1 (Required) An init-declaratorlist or a member-declarator-list shall consist of a single init-declarator or member-declarator respectively.

8-3-1 (Required) Parameters in an overriding virtual function shall either use the same default arguments as the function they override, or else shall not

8-4-1 (Required) Functions shall not be defined using the ellipsis notation.

8-4-2 (Required) The identifiers used for the parameters in a re-declaration of a function shall be identical to those

in the declaration.

313 of 397

specify any default arguments.

the function.

to exist.

indirectly.

or const reference.

AUTOSAR AP Release 17-10

a note saying that the rule applies to std::unique\_ptr, std::shared\_ptr and std::weak\_ptr

so it is allowed to return a reference or a pointer to nonconst reference

level changed to

Example reworked.

parameter. Rationale reformulated. Example reworked.

"Required".

reformulated. Added a note that variadic templates should be used instead. Example

extended.

too.

8-4-3 (Required) All exit paths from a function with non-void return type shall have an explicit return statement with

8-4-4 (Required) A function identifier shall either be used to call the function

8-5-1 (Required) All variables shall have a defined value before they are

8-5-2 (Required) Braces shall be used to indicate and match the structure in the non-zero initialization of arrays and

8-5-3 (Required) In an enumerator list, the = construct shall not be used to explicitly initialize members other than the first, unless all items are explicitly

1 (Required) const member functions shall not return non-const pointers or

9-3-2 (Required) Member functions shall not return non-const handles to

9-3-3 (Required) If a member function can be made static then it shall be made static, otherwise if it can be made const then it shall be made

9-5-1 (Required) Unions shall not be

9-6-1 (Required) When the absolute positioning of bits representing a bitfield is required, then the behavior and packing of bit-fields shall be

9-6-2 (Required) Bit-fields shall be either bool type or an explicitly unsigned or signed integral type.

9-6-3 (Required) Bit-fields shall not

references to class-data.

or it shall be preceded by &.

an expression.

used.

structures.

initialized.

class-data.

const.

used.

documented.

have enum type.

314 of 397

9-3-

AUTOSAR AP Release 17-10

int.

reformulated. Example reworked.

improved.

Example reworked.

changed. New rule introduced: [A9-6-](#page-140-0)

changed. New rule introduced: [A9-6-](#page-140-0)

[1.](#page-140-0)

[1.](#page-140-0)

so it applies to void return type functions. Example reworked so there is no throwing an exception of type

2 - Small differences [A8-4-2](#page-126-1) Rule reformulated

3 - Significant differences [A7-2-4](#page-116-0) Rule and rationale

1 - Identical [M8-4-4](#page-127-0) -

1 - Identical [M8-5-1](#page-129-0) -

1 - Identical [M8-5-2](#page-130-0) -

1 - Identical [M9-3-1](#page-136-1) -

1 - Identical [M9-3-3](#page-138-0) -

2 - Small differences [A9-5-1](#page-139-0) -

1 - Identical [M9-6-1](#page-140-0) -

— AUTOSAR CONFIDENTIAL —

4 - Rejected - Permitted types

4 - Rejected - Permitted types

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A9-3-1](#page-136-1) Explanation

9-6-4 (Required) Named bit-fields with signed integer type shall have a length

10-1-1 (Advisory) Classes should not

10-1-2 (Required) A base class shall only be declared virtual if it is used in

10-1-3 (Required) An accessible base class shall not be both virtual and non-

10-2-1 (Advisory) All accessible entity names within a multiple inheritance

10-3-1 (Required) There shall be no more than one definition of each virtual function on each path through the

10-3-2 (Required) Each overriding virtual function shall be declared with

10-3-3 (Required) A virtual function shall only be overridden by a pure virtual function if it is itself declared as

11-0-1 (Required) Member data in non-POD class types shall be private.

12-1-1 (Required) An object's dynamic type shall not be used from the body of

12-1-2 (Advisory) All constructors of a class should explicitly call a constructor for all of its immediate base classes

12-1-3 (Required) All constructors that are callable with a single argument of fundamental type shall be declared

its constructor or destructor.

and all virtual base classes.

be derived from virtual bases

virtual in the same hierarchy.

hierarchy should be unique.

inheritance hierarchy.

the virtual keyword.

pure virtual.

explicit.

315 of 397

of more than one bit.

a diamond hierarchy.

AUTOSAR AP Release 17-10

[1.](#page-140-0)

changed. New rule introduced: [A9-6-](#page-140-0)

covered by [A10-1-1](#page-142-1) and [A10-3-1](#page-145-0)

reformulated so the

specifier should be used instead of virtual keyword. Example reworked.

level changed to "Required". Rule reformulated to cover non-static class data

members. Rationale reformulated. Example reworked.

override

4 - Rejected - Permitted types

4 - Rejected - Rule already

3 - Significant differences [A10-3-2](#page-147-0) Rule and rationale

1 - Identical [M10-1-1](#page-143-0) -

1 - Identical [M10-1-3](#page-143-0) -

1 - Identical [M10-2-1](#page-144-0) -

1 - Identical [M10-3-3](#page-151-2) -

1 - Identical [M11-0-1](#page-151-1) -

1 - Identical [M12-1-1](#page-157-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A12-1-1](#page-156-0) Obligation

2 - Small differences [A12-1-4](#page-160-0) Example reworked.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

1 - Identical -

12-8-1 (Required) A copy constructor shall only initialize its base classes and the non-static members of the class of

8-2 (Required) The copy assignment operator shall be declared protected or

8-2 (Required) The copy assignment operator shall be declared protected or

14-5-1 (Required) A nonmember generic function shall only be declared in a namespace that is not an

14-5-2 (Required) A copy constructor shall be declared when there is a template constructor with a single parameter that is a generic parameter.

14-5-3 (Required) A copy assignment operator shall be declared when there is a template assignment operator with a parameter that is a generic

14-6-1 (Required) In a class template with a dependent base, any name that may be found in that dependent base shall be referred to using a qualified-id

private in an abstract class.

private in an abstract class.

associated namespace.

parameter.

or this->.

316 of 397

which it is a member.

12-

12-

AUTOSAR AP Release 17-10

to cover move constructors, too. Rationale reformulated. Example reworked.

to cover move

operators and all

classes. Rationale reformulated. Example reworked.

to cover move constructors, too. Rationale reformulated. Example reworked.

ADL functionality is allowed. It is also used in STL for overloaded operators lookup in e.g. out streams, STL containers.

assignment

base

3 - Significant differences [A12-8-1](#page-169-0) Rule reformulated

3 - Significant differences [A12-8-6](#page-177-0) Rule reformulated

3 - Significant differences [A12-8-1](#page-169-0) Rule reformulated

4 - Rejected - Usage of the

1 - Identical [M14-5-2](#page-194-0) -

1 - Identical [M14-5-3](#page-194-0) -

1 - Identical [M14-6-1](#page-195-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

14-6-2 (Required) The function chosen by overload resolution shall resolve to a function declared previously in the

14-7-1 (Required) All class templates, function templates, class template member functions and class template static members shall be instantiated at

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

only be used for error handling.

should not have pointer type.

not itself cause an exception.

thrown explicitly.

catch handler.

317 of 397

translation unit.

least once.

program ill-formed.

specialized.

AUTOSAR AP Release 17-10

ADL functionality is allowed. It is also used in STL for overloaded operators lookup in e.g. out streams, STL containers.

use all of the public methods of a class.

to explicitly state what is required. Example reworked.

reformulated. Example significantly reworked.

example significantly extended.

level changed, rule reformulated.

4 - Rejected - Usage of the

4 - Rejected - It is allowed to not

3 - Significant differences [A14-7-1](#page-195-1) Rule reformulated

3 - Small differences [A14-8-1](#page-197-0) Rule slightly

3 - Significant differences [A15-0-1](#page-202-0) Rule reformulated,

3 - Significant differences [A15-1-2](#page-219-0) Obligation

1 - Identical [M15-0-3](#page-220-0) -

1 - Identical [M15-1-1](#page-220-0) -

1 - Identical [M15-1-2](#page-220-0) -

1 - Identical [M15-1-3](#page-220-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

1 - Identical [M14-7-3](#page-196-0) -

1 - Identical [M14-8-1](#page-197-0) -

1 - Identical [M15-3-1](#page-232-0) -

1 - Identical [M15-3-3](#page-241-0) -

1 - Identical [M15-3-4](#page-241-0) -

1 - Identical [M15-3-6](#page-242-0) -

1 - Identical [M15-3-7](#page-242-0) -

2 - Small differences [A15-3-3](#page-236-0) Obligation level

2 - Small differences [A15-3-5](#page-241-0) Possibility to catch

4 - Rejected - Dynamic exception

3 - Significant differences [A15-5-1](#page-251-0) Rule significantly

4-Rejected - Dynamic exception

2 - Small differences [A15-5-3](#page-256-0) Rationale and

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

15-3-1 (Required) Exceptions shall be raised only after start-up and before

15-3-2 (Advisory) There should be at least one exception handler to catch all otherwise unhandled exceptions.

15-3-3 (Required) Handlers of a function-try-block implementation of a class constructor or destructor shall not reference non-static members from

15-3-4 (Required) Each exception explicitly thrown in the code shall have a handler of a compatible type in all call paths that could lead to that point.

3-5 (Required) A class type exception shall always be caught by reference.

15-3-6 (Required) Where multiple handlers are provided in a single trycatch statement or function-try-block for a derived class and some or all of its bases, the handlers shall be ordered

15-3-7 (Required) Where multiple handlers are provided in a single trycatch statement or function-try-block, any ellipsis (catch-all) handler shall

15-4-1 (Required) If a function is declared with an exceptionspecification, then all declarations of the same function (in other translation units) shall be declared with the same

15-5-1 (Required) A class destructor

15-5-2 (Required) Where a function's declaration includes an exceptionspecification, the function shall only be capable of throwing exceptions of the

15-5-3 (Required) The std::terminate() function shall not be called implicitly.

shall not exit with an exception.

most-derived to base class.

termination of the program.

this class or its bases.

15-

occur last.

set of type-ids.

indicated type(s).

318 of 397

AUTOSAR AP Release 17-10

changed. Rule extended to cover multi-threading.

by const reference

specification was

Noexcept specifier shall be used

with other special functions and

specification was

example extended.

prohibited.

instead.

extended

operators.

prohibited.

added

1 - Identical [M16-0-1](#page-260-0) -

1 - Identical [M16-0-2](#page-260-0) -

4 - Rejected - The

4 - Rejected - The

1 - Identical [M16-0-5](#page-260-0) -

1 - Identical [M16-0-6](#page-260-0) -

1 - Identical [M16-0-7](#page-260-0) -

1 - Identical [M16-0-8](#page-260-0) -

1 - Identical [M16-1-1](#page-262-0) -

1 - Identical [M16-1-2](#page-262-0) -

4 - Rejected - The

4 - Rejected - The

1 - Identical [M16-2-3](#page-262-1) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

16-0-1 (Required) #include directives in a file shall only be preceded by other preprocessor directives or comments.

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

319 of 397

used.

AUTOSAR AP Release 17-10

rule replaced with global rule: [A16-0-](#page-259-1)

rule replaced with global rule: [A16-0-](#page-259-1)

rule replaced with global rule: [A16-0-](#page-259-1)

rule replaced with global rule: [A16-0-](#page-259-1)

[1.](#page-259-1)

[1.](#page-259-1)

[1.](#page-259-1)

[1.](#page-259-1)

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

320 of 397

not be used.

shall not be used.

file name.

file name.

16-6-

AUTOSAR AP Release 17-10

5.

4.

MISRA Rule 16-2-

level changed to

Merged with MISRA Rule 16-2-

forms allowed by the C++ Language Standard; No need for a new rule.

directive shall not be used, see: [A16-](#page-266-1)

replaced with [A17-](#page-268-0) [0-2](#page-268-0) saying that all code shall conform

AUTOSAR C++14 Coding Guidelines.

alternatives added into rationale.

[7-1.](#page-266-1)

to

"Required".

2 - Small differences [A16-2-1](#page-262-1) Merged with

4 - Rejected - These are the only

4 - Rejected - The #pragma

2 - Small differences [A17-0-1](#page-267-1) Example extended.

4 - Rejected - The rule

2 - Small differences [A18-0-1](#page-271-2) Rule reformulated.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A18-0-2](#page-271-2) Compliant

2 - Small differences [A16-2-1](#page-262-1) Obligation

1 - Identical [M16-3-1](#page-265-0) -

1 - Identical [M16-3-2](#page-265-0) -

1 - Identical [M17-0-2](#page-268-0) -

1 - Identical [M17-0-3](#page-268-0) -

1 - Identical [M17-0-5](#page-268-1) -

1 - Identical [M18-0-3](#page-272-0) -

1 - Identical [M18-0-4](#page-272-0) -

1 - Identical [M18-0-5](#page-272-0) -

1 - Identical [M18-2-1](#page-279-0) -

1 - Identical [M18-7-1](#page-291-0) -

1 - Identical [M19-3-1](#page-295-1) -

1 - Identical [M27-0-1](#page-296-1) -

**Table A.1: MISRA C++**

The following table demonstrates the traceability to High Integrity C++ Coding Standard Version 4.0 [\[8\]](#page-300-4). This is not considered as a reproduction, but a mean to compare the

This document complies with the conditions of use of HIC++ v4.0, as any rule in this

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M0-1-1](#page-17-2)

2 - Small differences [M0-1-9](#page-20-0)

2 - Small differences [M4-5-1](#page-56-1)

document that is based on HIC++ v4.0 refers to the related HIC++ v4.0 rule.

**HIC++ Rule: Relation type: Related**

1.3.2 Do not use the register keyword. 2 - Small differences [A7-1-4](#page-107-0)

4 - Rejected - Dynamic heap

**rule:**

2 - Small differences [A1-1-1](#page-29-1) Specified that the

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

18-0-3 (Required) The library functions abort, exit, getenv and system from library <cstdlib> shall not be used.

18-0-4 (Required) The time handling functions of library <ctime> shall not be

18-0-5 (Required) The unbounded functions of library <cstring> shall not

18-2-1 (Required) The macro offsetof

18-4-1 (Required) Dynamic heap memory allocation shall not be used.

18-7-1 (Required) The signal handling facilities of <csignal> shall not be used.

19-3-1 (Required) The error indicator

0-1 (Required) The stream input/output library <cstdio> shall not be used.

<span id="page-320-0"></span>**Traceability to HIC++ v4.0**

1.1.1 Ensure that code complies with the 2011 ISO C++ Language Standard.

1.2.1 Ensure that all statements are

1.2.2 Ensure that no expression or

1.3.1 Do not use the increment operator (++) on a variable of type bool

sub-expression is redundant.

errno shall not be used.

two standards.

reachable.

321 of 397

used.

be used.

27-

shall not be used.

AUTOSAR AP Release 17-10

memory allocation usage is allowed conditionally, see: [A18-5-1,](#page-279-2) [A18-5-2,](#page-282-0)

[A18-5-3.](#page-284-0)

**Comment:**

14882:2014

code shall conform to ISO/IEC

2.2.1 Do not use digraphs or trigraphs. 2 - Small differences [A2-5-1,](#page-34-0) [A2-](#page-34-1)

2.3.2 Do not comment out code. 2 - Small differences [A2-8-2](#page-36-0)

3.1.1 Do not hide declarations. 2 - Small differences [A2-11-1](#page-39-1)

2 - Small differences [A18-0-1](#page-271-2)

2 - Small differences [A15-4-1](#page-243-0)

2 - Small differences [A2-8-4](#page-38-0)

2 - Small differences [M2-10-1](#page-39-1)

2 - Small differences [A2-14-2](#page-45-1)

2 - Small differences [M2-13-2](#page-45-1)

2 - Small differences [A4-10-1](#page-61-0)

2 - Small differences [M3-1-2](#page-49-0)

2 - Small differences [M7-5-1](#page-120-0)

2 - Small differences [M7-5-2](#page-120-0)

2 - Small differences [A3-9-1,](#page-55-1)

3.4.3 Use RAII for resources. 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A1-1-1,](#page-29-1) [A18-](#page-274-0)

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

3.5.1 Do not make any assumptions about the internal representation of a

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

value or object.

322 of 397

storage duration.

AUTOSAR AP Release 17-10

Coding Guidelines does not introduce rules related to coding style or

POD type objects

Coding Guidelines does not define rules for coding patterns. Note that usage of RAII is recommended, see: [A15-1-4.](#page-223-0)

only.

naming convention.

[1-3,](#page-274-0) [A18-9-1](#page-291-0)

4 - Rejected AUTOSAR C++

[6-1](#page-34-1)

3 - Significant differences [A3-3-2](#page-52-0) Limited to non-

[M3-9-3,](#page-56-2) [M5-](#page-70-0) [0-15,](#page-70-0) [M5-0-](#page-72-1) [21,](#page-72-1) [A9-5-1,](#page-139-0) [M18-2-1](#page-279-0)

2 - Small differences [M5-2-12](#page-88-0)

2 - Small differences [M2-13-2](#page-45-1)

2 - Small differences [A4-7-1,](#page-59-0) [M5-](#page-65-0)

2 - Small differences [A4-7-1,](#page-59-0) [M5-](#page-65-0)

2 - Small differences [A5-1-1](#page-72-0)

2 - Small differences [A5-0-1](#page-62-1)

2 - Small differences [A5-1-2](#page-74-0)

2 - Small differences [A5-1-3](#page-75-0)

2 - Small differences [A5-2-5](#page-86-0)

2 - Small differences [A7-5-2](#page-122-0)

2 - Small differences [M5-3-2](#page-89-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A5-3-1,](#page-89-0) [M5-](#page-89-0)

2 - Small differences [A5-](#page-62-1)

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

5.3.2 Allocate memory using new and

operands of unsigned type.

release it using delete.

323 of 397

conversion.

expression.

floating point type.

standard library functions.

literal values in code.

in a lambda.

expression.

condition\_variable::wait.

of a valid object.

AUTOSAR AP Release 17-10

are related: [M5-0-](#page-65-0) [3,](#page-65-0) [M5-0-5,](#page-65-0) [M5-0-6,](#page-65-0)

The condition\_variable::wait is not yet covered, this will be addressed in future when C++ libraries are analyzed.

new and delete shall not be used explicitly, see:

[A18-5-2.](#page-282-0)

[M5-0-7,](#page-65-0)

[0-4,](#page-65-0) [M5-0-6,](#page-65-0) [M5-0-9](#page-67-0)

[0-1,](#page-62-1) [M5-2-1,](#page-81-0) [M5-2-10,](#page-86-0)

[3-4,](#page-89-0) [M5-14-1](#page-93-0)

2 - Small differences [A18-5-1](#page-279-2) Note that operators

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[0-6](#page-65-0)

4 - Rejected Rules that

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

6.1.4 Ensure that a switch statement has at least two case labels, distinct

6.2.1 Implement a loop that only uses element values as a range-based loop.

6.2.2 Ensure that a loop has a single loop counter, an optional control variable, and is not degenerate.

multi-way selection statements.

compared (==) with nullptr.

allocate the memory.

or explicit constructor call.

enumeration type.

to a derived class.

signed operands.

results.

statement.

324 of 397

to the next label.

from the default label.

AUTOSAR AP Release 17-10

new and delete shall not be used explicitly, see:

an expression to an enumeration type, but an expression shall have a value that corresponds to an enumerator of the enumeration, see: [A7-2-1.](#page-112-0)

Note that the dynamic\_cast is unsuitable for use with real-time

systems.

[A18-5-2.](#page-282-0)

2 - Small differences [A18-5-3](#page-284-0) Note that operators

[2-2,](#page-82-0) [A5-2-3,](#page-84-0) [A5-2-4](#page-85-0)

[2-3,](#page-81-0) [A5-2-1](#page-81-0)

4 - Rejected It is allowed to cast

2 - Small differences [A5-2-1,](#page-81-0) [A5-](#page-82-0)

3 - Small differences [M5-2-2,](#page-81-0) [M5-](#page-81-0)

2 - Small differences [A5-5-1](#page-91-0)

2 - Small differences [M5-0-21](#page-72-1)

2 - Small differences [M6-2-2](#page-94-4)

2 - Small differences [A5-10-1](#page-92-0)

2 - Small differences [A5-16-1](#page-93-1)

2 - Small differences [M6-4-2](#page-95-1)

2 - Small differences [M6-4-5](#page-95-1)

2 - Small differences [A6-4-1](#page-95-1)

2 - Small differences [A6-5-1](#page-98-0)

2 - Small differences [A6-5-2](#page-99-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-3-1,](#page-95-0) [M6-](#page-95-1)

[4-1](#page-95-1)

2 - Small differences [M6-5-3](#page-100-0)

2 - Small differences [M6-6-1](#page-103-0)

2 - Small differences [A8-4-2](#page-126-1)

2 - Small differences [M3-4-1](#page-55-0)

2 - Small differences [A7-1-7](#page-110-0)

2 - Small differences [A7-1-8](#page-112-1)

2 - Small differences [A7-1-3](#page-106-0)

2 - Small differences [A8-2-1](#page-124-2)

3 - Significant differences [A7-1-5](#page-108-0) The

7.1.5 Do not inline large functions. 4 - Rejected Code metrics are

— AUTOSAR CONFIDENTIAL —

7.1.2 Use const whenever possible. 2 - Small differences [A7-1-1,](#page-104-1) [A7-](#page-104-2)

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

7.1.8 Use auto id = expr when declaring a variable to have the same type as its initializer function call.

7.1.9 Do not explicitly specify the return

the for expression.

enclosing block.

long as possible.

a declaration.

integer types.

using typename.

type of a lambda.

325 of 397

AUTOSAR AP Release 17-10

loop.

alter a control or counter variable within condition or statement of a

not covered by AUTOSAR C++ Coding Guidelines.

Coding Guidelines forces to use typedefs for built-in numerical types.

rule is formulated

type conversion return type of lambda expression needs to be specified explicitly, see: [A5-1-6.](#page-78-0)

differently.

3 - Significant differences [M6-5-3](#page-100-0) It is prohibited to

[1-2](#page-104-2)

3 - Significant differences [A3-9-1](#page-55-1) AUTOSAR C++

4 - Rejected To avoid implicit

2 - Small differences [A7-2-2](#page-114-0)

2 - Small differences [A7-2-4](#page-116-0)

2 - Small differences [A3-1-1,](#page-47-1) [M3-](#page-50-0)

2 - Small differences [A3-1-1,](#page-47-1) [M3-](#page-50-0)

2 - Small differences [M3-9-1](#page-55-1)

2 - Small differences [A18-1-5](#page-276-0)

— AUTOSAR CONFIDENTIAL —

[2-2](#page-50-0)

[2-4](#page-50-0)

3 - Significant differences [A5-0-3](#page-70-0) At most two levels

4 - Rejected Code metrics are

4 - Rejected The rule is vague,

4 - Rejected Code metrics are

4 - Rejected Code metrics are

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

of

pointer indirection are allowed.

not covered by AUTOSAR C++ Coding Guidelines.

"small" has no technical meaning.

not covered by AUTOSAR C++ Coding Guidelines.

not covered by AUTOSAR C++ Coding Guidelines.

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

8.2.4 Do not pass std::unique\_ptr by

8.3.1 Do not write functions with an excessive McCabe Cyclomatic

8.3.2 Do not write functions with a high

or identical in all declarations.

copy constructor by value.

static program path count.

const reference.

Complexity.

326 of 397

7.3.1 Do not use using directives. 2 - Small differences [M7-3-4](#page-117-0)

7.5.1 Do not use the asm declaration. 2 - Small differences [A7-4-1](#page-118-0)

store all enumerators.

in the main source file.

single header file.

pointer indirection.

AUTOSAR AP Release 17-10

to use the static\_assert instead of #error

directive.

3 - Significant differences [A16-6-1](#page-266-0) It is recommended

2 - Small differences [A13-3-1,](#page-188-0)

2 - Small differences [M8-5-1,](#page-129-0)

2 - Small differences [M8-5-2](#page-130-0)

2 - Small differences [M9-3-3](#page-138-0)

2 - Small differences [M8-3-1](#page-125-0)

2 - Small differences [A10-3-3](#page-148-0)

2 - Small differences [A9-6-1](#page-140-0)

2 - Small differences [A10-3-2](#page-147-0)

2 - Small differences [M11-0-1](#page-151-1)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M9-3-1,](#page-136-1) [A9-](#page-136-1)

3 - Significant differences [A9-3-1](#page-136-1) It

[3-1](#page-136-1)

3 - Significant differences [A10-1-1](#page-142-1) Inheritance

2 - Small differences [A10-1-1](#page-142-1) Note that

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[A18-9-3](#page-293-0)

[A12-8-3](#page-172-0)

8.3.3 Do not use default arguments. 4 - Rejected Using

8.3.4 Define =delete functions with parameters of type rvalue reference to

8.4.1 Do not access an invalid object or an object with indeterminate value.

8.4.2 Ensure that a braced aggregate initializer matches the layout of the

9.1.1 Declare static any member function that does not require this. Alternatively, declare const any member function that does not modify the externally visible state

9.1.2 Make default arguments the same or absent when overriding a

9.1.3 Do not return non-const handles to class data from const member

9.1.4 Do not write member functions which return non-const handles to data less accessible than the member

9.1.5 Do not introduce virtual functions

9.2.1 Declare bit-fields with an explicitly unsigned integral or

10.1.1 Ensure that access to base class subobjects does not require

10.2.1 Use the override special identifier when

10.3.1 Ensure that a derived class has at most one base class which is not an

11.1.1 Declare all data members

11.2.1 Do not use friend declarations. 2 - Small differences [A11-3-1](#page-154-0)

const.

aggregate object.

of the object.

virtual function.

functions.

function.

in a final class.

enumeration type.

interface class.

private.

327 of 397

explicit disambiguation.

overriding a virtual function.

AUTOSAR AP Release 17-10

default arguments is allowed with some restrictions, see e.g. [M8-3-1.](#page-125-0)

is allowed to return non-const handles to static data.

from more than one base class is

the definition of an interface changed, see: [Interface-](#page-393-3)

prohibited.

[Class](#page-393-3).

3 - Significant differences [A12-1-4,](#page-160-0)

2 - Small differences [M12-1-1](#page-157-0)

2 - Small differences [A12-1-1](#page-156-0)

2 - Small differences [A8-5-1](#page-129-0)

2 - Small differences [A12-1-5](#page-161-0)

3 - Significant differences [A12-0-1](#page-155-1)

2 - Small differences [A12-7-1](#page-167-0)

2 - Small differences [A12-8-1](#page-169-0)

2 - Small differences [A12-8-1](#page-169-0)

2 - Small differences [A12-8-2](#page-171-0)

2 - Small differences [A12-8-7](#page-180-0)

— AUTOSAR CONFIDENTIAL —

12.1.1 Do not declare implicit user

12.2.1 Declare virtual, private or protected the destructor of a type used

12.3.1 Correctly declare overloads for

12.4.1 Do not use the dynamic type of an object unless the object is fully

12.4.2 Ensure that a constructor initializes explicitly all base classes and

12.4.3 Do not specify both an NSDMI and a member initializer in a constructor for

12.4.4 Write members in an initialization list in the order in which they are declared.

12.4.5 Use delegating constructors to

12.5.1 Define explicitly =default or =delete implicit special member functions of concrete

12.5.2 Define special members =default if the behavior is equivalent.

12.5.3 Ensure that a user defined move/copy constructor only moves/copies base and member

12.5.4 Declare noexcept the move constructor and move assignment

12.5.5 Correctly reset moved-from handles to resources in the move

12.5.6 Use an atomic, non-throwing swap operation to implement the copy and move assignment operators.

12.5.7 Declare assignment operators

defined conversions.

operator new and delete.

non-static data members.

the same non static member.

reduce code duplication.

classes.

objects.

operator.

constructor.

328 of 397

with the ref-qualifier &.

as a base class.

constructed.

AUTOSAR AP Release 17-10

a base class shall be public virtual, public override or

protected non-virtual.

and

for a new rule.

member initializer list in one class is

Coding Guidelines

additional functions to be noexcept.

requires

not allowed.

[A13-5-2](#page-190-0)

3 - Significant differences [A12-4-1](#page-163-0) Destructor of

4 - Rejected There is no need

2 - Significant differences [A12-1-2](#page-157-0) Using both NSDMI

3 - Significant differences [A15-5-1](#page-251-0) AUTOSAR C++

2 - Small differences [M7-3-5](#page-117-0)

2 - Small differences [M5-2-11,](#page-86-0)

2 - Small differences [A13-5-1](#page-189-0)

2 - Small differences [M14-7-3](#page-196-0)

2 - Small differences [M14-8-1](#page-197-0)

2 - Small differences [A15-1-1](#page-217-0)

2 - Small differences [A15-5-1](#page-251-0)

4 - Rejected

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A13-](#page-185-0)

12.5.8 Make the copy assignment operator of an abstract class protected

13.1.1 Ensure that all overloads of a function are visible from where it is

13.1.2 If a member of a set of callable functions includes a universal reference parameter, ensure that one appears in the same position for all

13.2.1 Do not overload operators with

13.2.2 Ensure that the return type of an overloaded binary operator matches

13.2.3 Declare binary arithmetic and bitwise operators as non-members.

13.2.4 When overloading the subscript operator (operator[]) implement both

13.2.5 Implement a minimal set of operators and use them to implement

14.1.1 Use variadic templates rather

14.2.1 Declare template specializations in the same file as the primary template they specialize.

14.2.2 Do not explicitly specialize a function template that is overloaded

14.2.3 Declare extern an explicitly

15.1.1 Only use instances of

15.2.1 Do not throw an exception from

const and non-const versions.

all other related operators.

than an ellipsis.

with other templates.

instantiated template.

a destructor.

329 of 397

std::exception for exceptions.

or define it =delete.

called.

other members.

special semantics.

the built-in counterparts.

AUTOSAR AP Release 17-10

Coding Guidelines

additional functions to be comply with

requires

this rule.

"forwarding

design

rule.

design

rule.

variadic arguments.

reference" shall not be overloaded.

principle; There is no need for a new

principle; There is no need for a new

Coding Guidelines prohibits usage of

3 - Significant differences [A12-8-6](#page-177-0) AUTOSAR C++

3 - Significant differences [A13-3-1](#page-188-0) A function taking

[M5-3-3](#page-89-0)

4 - Rejected Non-generic

4 - Rejected Non-generic

3 - Significant differences [A8-4-1](#page-126-0) AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[2-1,](#page-185-0) [A13-2-](#page-186-0) [2,](#page-186-0) [A13-2-3](#page-187-0)

4 - Rejected

17.1.1 Do not use std::vector<bool>. 2 - Small differences [A18-1-2](#page-273-1)

2 - Small differences [M15-3-3](#page-241-0)

2 - Small differences [A15-5-2,](#page-254-0)

2 - Small differences [A17-1-1](#page-269-0)

2 - Small differences [A18-9-3](#page-293-0)

2 - Small differences [A18-9-2](#page-292-0)

2 - Small differences [A18-9-4](#page-294-0)

— AUTOSAR CONFIDENTIAL —

[A15-5-3](#page-256-0)

3 - Significant differences [A16-2-1](#page-262-1) Path specifier /is

4 - Rejected The rule defines a

4 - Rejected There shall be

3 - Significant differences [A18-1-4](#page-275-0) This especially

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A16-0-1](#page-259-1) Conditional

15.3.1 Do not access non-static members from a catch handler of constructor/destructor

15.3.2 Ensure that a program does not

16.1.1 Use the preprocessor only for implementing include guards, and including header files with include

16.1.2 Do not include a path specifier in filenames supplied in #include

16.1.3 Match the filename in a #include directive to the one on the file system.

16.1.4 Use <> brackets for system and standard library headers. Use quotes

16.1.5 Include directly the minimum number of headers required

17.2.1 Wrap use of the C Standard

17.3.1 Do not use std::move on objects declared with const or const & type.

17.3.2 Use std::forward to forward

17.3.3 Do not subsequently use the

17.3.4 Do not create smart pointers of

result in a call to std::terminate.

function try block.

guards.

directives.

for all other headers.

for compilation.

Library.

array type.

330 of 397

universal references.

argument to std::forward.

AUTOSAR AP Release 17-10

and unconditional file inclusion is

allowed to specify a path relative to path passed to the

coding style.

these are the only forms allowed by the C++ Language Standard. No need for a new rule.

no unused include directives, however all needed headers shall be included explicitly. See: [A16-2-2,](#page-263-0) [A16-2-3.](#page-264-0)

allowed.

compiler.

Anyway,

concerns std::shared\_ptr, because std::unique\_ptr provides partial specialization for

array types.

2 - Small differences [A23-0-1](#page-295-3)

2 - Small differences [A0-1-2](#page-19-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A18-5-2](#page-282-0) [A18-5-](#page-282-0)

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected The

17.3.5 Do not create an rvalue

17.4.1 Use const container calls when result is immediately converted to a

17.4.2 Use API calls that construct

17.5.1 Do not ignore the result of std::remove, std::remove\_if or

18.1.1 Do not use platform specific

18.2.1 Use high\_integrity::thread in

18.2.2 Synchronize access to data shared between threads using a single

reference of std::array.

const iterator.

std::unique.

multi-threading facilities.

place of std::thread.

lock.

331 of 397

objects in place.

AUTOSAR AP Release 17-10

hint

reference.

reference.

saying that passing std::array by rvalue reference would be less efficient than passing it by

However, usage depends on the case, and it should be allowed to pass std::array by rvalue

[2](#page-282-0) prohibits explicit calls to new and delete operators, std::make\_shared, std::make\_unique and similar constructions are recommended.

chapter is not yet covered, this will be addressed in

high\_integrity::thread is not part of the C++ Language

chapter is not yet covered, this will be addressed in

future.

Standard.

future.

4 - Rejected The rule is only a

18.2.3 Do not share volatile data

18.2.4 Use std::call\_once rather than the Double-Checked Locking pattern.

18.3.1 Within the scope of a lock, ensure that no static path results in a

18.3.2 Ensure that order of nesting of

18.3.3 Do not use

18.3.4 Only use std::unique\_lock when std::lock\_guard cannot be used.

18.3.5 Do not access the members of

18.4.1 Do not use std::condition\_variable\_any on

locks in a project forms a DAG.

lock of the same mutex.

std::recursive\_mutex.

std::mutex directly.

a std::mutex

332 of 397

between threads.

AUTOSAR AP Release 17-10

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

chapter is not yet covered, this will be addressed in

future.

future.

future.

future.

future.

future.

future.

future.

future.

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

5 - Not yet analyzed The "Concurrency"

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

18.3.6 Do not use relaxed atomics. 5 - Not yet analyzed The "Concurrency"

**Table A.2: HIC++ v4.0**

The following table demonstrates the traceability to Joint Strike Fighter Air Vehicle C++ Coding Standard [\[7\]](#page-300-3). This is not considered as a reproduction, but a mean to compare

5 - Not yet analyzed

2 - Small differences [A1-1-1](#page-29-1)

2 - Small differences [A2-2-1](#page-33-1)

2 - Small differences [A2-6-1](#page-34-1)

2 - Small differences [M2-13-4](#page-45-1)

2 - Small differences [M0-3-1](#page-26-1)

2 - Small differences [M19-3-1](#page-295-1)

2 - Small differences [M18-2-1](#page-279-0)

2 - Small differences [A18-0-3](#page-272-0)

2 - Small differences [M17-0-5](#page-268-1)

2 - Small differences [M18-7-1](#page-291-0)

2 - Small differences [M27-0-1](#page-296-1)

— AUTOSAR CONFIDENTIAL —

Note that the copyright of JSF-AV 2005 allows an unlimited distribution anyway.

**JSF Rule: Relation type: Related**

AV Rule 11 Trigraphs will not be used. 2 - Small differences [A2-5-1](#page-34-0)

<span id="page-332-0"></span>**Traceability to JSF**

AV Rule 8 All code shall conform to ISO/IEC 14882:2002(E) standard C++.

AV Rule 9 Only those characters specified in the C++ basic source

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

<stdio.h> shall not be used.

character set will be used. [...].

the two standards.

not be used [...].

letters.

used.

333 of 397

programming).

SEAL 1) code.

shall not be used.

AUTOSAR AP Release 17-10

**Comment:**

type only, [A2-14-3.](#page-47-2)

**rule:**

4 - Rejected Agreed for wchar\_t

4 - Rejected JSF-specific rule.

2 - Small differences [A18-0-2](#page-271-2)

2 - Small differences [M18-0-3](#page-272-0)

2 - Small differences [M18-0-4](#page-272-0)

2 - Small differences [A16-0-1](#page-259-1)

2 - Small differences [A16-0-1,](#page-259-1)

2 - Small differences [A16-0-1](#page-259-1)

2 - Small differences [A16-0-1](#page-259-1)

2 - Small differences [A16-0-1](#page-259-1)

2 - Small differences [A16-0-1](#page-259-1)

2 - Small differences [A16-0-1](#page-259-1)

2 - Small differences [A3-3-1](#page-51-0)

2 - Small differences [M16-2-3](#page-262-1)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Including

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

files using quotes is also possible.

[M16-2-3](#page-262-1)

AV Rule 23 The library functions atof, atoi and atol from library <stdlib.h>

AV Rule 24 The library functions abort, exit, getenv and system from library

AV Rule 25 The time handling functions of library

AV Rule 26 Only the following preprocessor directives shall be used: 1. #ifndef 2. #define 3. #endif 4.

AV Rule 27 #ifndef, #define and #endif will be used to prevent multiple inclusions of the same header file. Other techniques to prevent the multiple inclusions of header files will

AV Rule 28 The #ifndef and #endif preprocessor directives will only be used as defined in AV Rule 27 to prevent multiple inclusions of the same header

AV Rule 29 The #define pre-processor directive shall not be used to create inline macros. Inline functions shall be

AV Rule 30 The #define pre-processor directive shall not be used to define constant values. Instead, the const qualifier shall be applied to variable declarations to

AV Rule 31 The #define pre-processor directive will only be used as part of the technique to prevent multiple inclusions of the same header file.

AV Rule 32 The #include preprocessor directive will only be used to

AV Rule 33 The #include directive shall use the <filename.h> notation to

AV Rule 34 Header files should contain logically related declarations only.

AV Rule 35 A header file will contain a mechanism that prevents multiple

<stdlib.h> shall not be used.

<time.h> shall not be used.

shall not be used.

#include.

not be used.

used instead.

specify constant values.

include header (\*.h) files.

include header files.

inclusions of itself.

334 of 397

file.

4 - Rejected The

3 - Significant differences [A16-2-3](#page-264-0) Forward

[3-1](#page-51-0)

[3-1](#page-51-0)

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M3-2-4,](#page-50-0) [A3-](#page-51-0)

2 - Small differences [M3-2-4,](#page-50-0) [A3-](#page-51-0)

2 - Small differences [A7-1-7](#page-110-0)

AV Rule 43 Tabs should be avoided. 4 - Rejected Coding style is not

— AUTOSAR CONFIDENTIAL —

[A16-2-3](#page-264-0)

2 - Small differences [A16-2-2,](#page-263-0)

AV Rule 36 Compilation dependencies should be minimized when possible.

AV Rule 37 Header (include) files should include only those header files that are required for them to successfully compile. Files that are only used by the associated .cpp file should be placed in the .cpp file - not

AV Rule 38 Declarations of classes that are only accessed via pointers (\*) or references (&) should be supplied by forward headers that contain only

AV Rule 39 Header files (\*.h) will not contain non-const variable definitions

AV Rule 40 Every implementation file shall include the header files that uniquely define the inline functions,

AV Rule 41 Source lines will be kept to a length of 120 characters or less.

AV Rule 42 Each expression-statement will be on

AV Rule 44 All indentations will be at least two spaces and be consistent

AV Rule 45 All words in an identifier will be separated by the "\_" character.

within the same source file.

the .h file.

forward declarations.

or function definitions.

a separate line.

335 of 397

types, and templates used.

AUTOSAR AP Release 17-10

38.

declarations considered as a possible solution for unnecessarry

inclusions.

covered

covered

covered

covered

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

rule is vague; more precisely explained by AV Rules 37 and

3 - Significant differences [A17-0-1](#page-267-1)

AV Rule 46 User-specified identifiers (internal and external) will not rely on significance of more than 64

AV Rule 47 Identifiers will not begin with the underscore character "\_".

AV Rule 48 Identifiers will not differ by: (a) Only a mixture of case, (b) The presence/absence of the underscore character, (c) The interchange of the letter "O", with the number "0" or the letter "D", (d) The interchange of the letter "I", with the number "1" or the letter "l", (e) The interchange of the letter "S" with the number "5", (f) The interchange of the letter "Z" with the number "2", (g) The interchange of the

AV Rule 49 All acronyms in an identifier will be composed of uppercase letters.

AV Rule 50 The first word of the name of a class, structure, namespace, enumeration, or type created with typedef will begin with an uppercase letter. All others letters will be

AV Rule 51 All letters contained in function and variable names will be composed entirely of lowercase letters.

AV Rule 52 Identifiers for constant and enumerator values shall be lowercase.

AV Rule 53 Header files will always have a file name extension of ".h".

AV Rule 53.1 The following character sequences shall not appear in header

AV Rule 54 Implementation files will always have a file name extension of

AV Rule 55 The name of a header file should reflect the logical entity for

which it provides declarations.

file names: ', \, /\*, //, or ".

".cpp".

336 of 397

letter "n" with the letter "h".

lowercase.

characters.

AUTOSAR AP Release 17-10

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

by AUTOSAR C++ Coding Guidelines.

by AUTOSAR C++ Coding Guidelines.

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A3-1-2](#page-48-0)

2 - Small differences [A16-2-1](#page-262-1)

2 - Small differences [A3-1-3](#page-49-0)

2 - Small differences [A2-9-1](#page-39-0)

5 - Not yet analyzed

AV Rule 56 The name of an implementation file should reflect the logical entity for which it provides definitions and have a ".cpp" extension (this name will normally be identical to the header file that provides the corresponding declarations.)

AV Rule 57 The public, protected, and private sections of a class will be declared in that order (the public section is declared before the protected section which is declared

AV Rule 58 When declaring and defining functions with more than two parameters, the leading parenthesis and the first argument will be written on the same line as the function name. Each additional argument will be written on a separate line (with the closing parenthesis directly after the

AV Rule 59 The statements forming the body of an if, else if, else, while, do...while or for statement shall always be enclosed in braces, even if the

AV Rule 60 Braces ("{}") which enclose a block will be placed in the same column, on separate lines directly

AV Rule 61 Braces ("{}") which enclose a block will have nothing else on the line except comments (if necessary).

AV Rule 62 The dereference operator "\*" and the address-of operator "&" will be directly connected with the type-

AV Rule 63 Spaces will not be used around "." or "->", nor between unary

AV Rule 64 A class interface should be

operators and operands.

complete and minimal.

braces form an empty block.

before and after the block.

before the private section).

last argument).

specifier.

337 of 397

AUTOSAR AP Release 17-10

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

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Code metrics are

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M6-3-1](#page-95-0)

3 - Significant differences [A11-0-2](#page-153-0)

3 - Significant differences [A11-0-1](#page-151-1)

2 - Small differences [M11-0-1](#page-151-1)

2 - Small differences [M9-3-3](#page-138-0)

2 - Small differences [M12-1-1](#page-157-0)

2 - Small differences [A12-0-1,](#page-155-1)

2 - Small differences [A12-6-1](#page-166-0)

2 - Small differences [A8-5-1](#page-129-0)

— AUTOSAR CONFIDENTIAL —

[A12-1-3](#page-158-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

3 - Significant differences 12-0-1 It

4 - Rejected Friend declarations

AV Rule 65 A structure should be used to model an entity that does not require

AV Rule 66 A class should be used to model an entity that maintains an

AV Rule 67 Public and protected data should only be used in structs - not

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

begins or after its lifetime ends.

or any of its constructors.

accessible operation.

body of a constructor.

the class.

338 of 397

shall be explicitly disallowed.

an invariant.

invariant.

classes.

const.

reasons.

initialized.

AUTOSAR AP Release 17-10

is allowed to follow both "Rule of zero" and "Rule of six".

are prohibited, see:

[A11-3-1.](#page-154-0)

5 - Not yet analyzed

5 - Not yet analyzed

2 - Small differences [A12-7-1](#page-167-0)

2 - Small differences [A12-4-1](#page-163-0)

2 - Small differences [A15-1-4,](#page-223-0)

2 - Small differences [A12-0-1](#page-155-1)

2 - Small differences [A12-8-5](#page-175-0)

2 - Small differences [A13-2-1](#page-185-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

[A18-5-2](#page-282-0)

4 - Rejected The rule is vague.

4 - Rejected The rule is vague.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Design

rule.

Design

rule.

principle; There is no need for a new

principle; There is no need for a new

AV Rule 76 A copy constructor and an assignment operator shall be declared for classes that contain pointers to data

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

based on abstract classes.

destructor.

destructor.

reasonable semantics.

conventional manner.

terms of the other.

concepts.

339 of 397

items or nontrivial destructors.

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A10-2-1](#page-144-0)

2 - Small differences [M8-3-1](#page-125-0)

2 - Small differences [M5-2-12](#page-88-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A10-1-1](#page-142-1)

2 - Small differences [M10-1-3](#page-143-0)

AV Rule 88 Multiple inheritance shall only be allowed in the following restricted form: n interfaces plus m private implementations, plus at most

AV Rule 88.1 A stateful virtual base shall be explicitly declared in each

AV Rule 89 A base class shall not be both virtual and non-virtual in the same

AV Rule 90 Heavily used interfaces should be minimal, general

AV Rule 91 Public inheritance will be used to implement "is-a" relationships.

AV Rule 92 A subtype (publicly derived classes) will conform to the following guidelines with respect to all classes involved in the polymorphic assignment of different subclass instances to the same variable or parameter during the execution of the system: (1) Preconditions of derived methods must be at least as weak as the preconditions of the methods they override. (2) Postconditions of derived methods must be at least as strong as the postconditions of the methods they override. In other words, subclass methods must expect less and deliver more than the base class methods they override. This rule implies that subtypes will conform to the Liskov

one protected implementation.

derived class that accesses it.

hierarchy.

and abstract.

Substitution Principle.

public inheritance.

derived class.

should be used.

340 of 397

AV Rule 93 "has-a" or "is-implementedin-terms-of" relationships will be modeled through membership or non-

AV Rule 94 An inherited nonvirtual function shall not be redefined in a

AV Rule 95 An inherited default parameter shall never be redefined.

AV Rule 97 Arrays shall not be used in interfaces. Instead, the Array class AUTOSAR AP Release 17-10

should not be used, see: [M10-1-1.](#page-143-0)

principle; There is no need for a new

principle; There is no need for a new

Design

rule.

Design

rule.

4 - Rejected Virtual inheritance

4 - Rejected The rule is vague.

4 - Rejected The rule is vague.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M3-1-2](#page-49-0)

2 - Small differences [A8-4-1](#page-126-0)

2 - Small differences [M7-3-1](#page-117-0)

3 - Significant differences [M7-3-4,](#page-117-0) [M7-](#page-117-0)

AV Rule 97.1 Neither operand of an equality operator (== or !=) shall be a pointer to a virtual member function.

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

some namespace.

arguments.

instantiations.

dependence

minimized.

appropriate.

used.

341 of 397

declared at file scope.

intended to be inlined.

7 arguments will not be used.

AUTOSAR AP Release 17-10

with nullpointer-constant is

AUTOSAR general requirements.

code review

not covered by AUTOSAR C++ Coding Guidelines.

process.

process.

allowed.

the

3 - Significant differences [A5-10-1](#page-92-0) Testing for equality

4 - Rejected Not compliant with

[3-6](#page-117-0)

4 - Rejected Rule concerns

4 - Rejected Rule concerns test

4 - Rejected Code metrics are

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A7-5-2](#page-122-0)

4 - Rejected This rule is vague.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M7-5-2](#page-120-0)

2 - Small differences [A8-4-2](#page-126-1)

2 - Small differences [A8-4-2](#page-126-1)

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

342 of 397

not be modified.

AUTOSAR AP Release 17-10

exit are permitted by AUTOSAR C++ Coding Guidelines.

It is not a coding

rule.

4 - Rejected Multiple points of

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

4 - Rejected

4 - Rejected

4 - Rejected

4 - Rejected

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A2-8-4](#page-38-0)

2 - Small differences [A2-8-2](#page-36-0)

3 - Significant differences [A2-8-3](#page-37-0)

3 - Significant differences [A2-8-3](#page-37-0)

2 - Small differences [A2-11-1](#page-39-1)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

AV Rule 121 Only functions with 1 or 2 statements should be considered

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

343 of 397

functions should be inlined.

objects should be avoided.

comments (//) shall be used.

being documented.

line of code.

is in the code).

candidates for inline functions.

minimized.

AUTOSAR AP Release 17-10

not covered by AUTOSAR C++ Coding Guidelines.

It is not a coding

rule.

4 - Rejected Code metrics are

4 - Rejected This rule is vague.

2 - Small differences [M3-4-1](#page-55-0)

3 - Significant differences [A3-3-1](#page-51-0)

2 - Small differences [M3-3-2](#page-54-0)

2 - Small differences [M3-2-3](#page-50-0)

2 - Small differences [A7-1-4](#page-107-0)

2 - Small differences [M8-5-1](#page-129-0)

2 - Small differences [M3-4-1](#page-55-0)

2 - Small differences [M8-5-2](#page-130-0)

2 - Small differences [A7-2-4](#page-116-0)

2 - Small differences [A0-4-1](#page-26-2)

2 - Small differences [M3-9-3](#page-56-2)

2 - Small differences [M2-13-2](#page-45-1)

2 - Small differences [A5-1-1](#page-72-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed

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

344 of 397

letters.

unit.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

2 - Small differences [A9-6-1](#page-140-0)

2 - Small differences [M5-14-1](#page-93-0)

2 - Small differences [M5-2-1](#page-81-0)

2 - Small differences [M5-2-11,](#page-86-0)

2 - Small differences [M6-2-1](#page-94-4)

2 - Small differences [M5-8-1](#page-91-1)

2 - Small differences [M5-8-1](#page-91-1)

2 - Small differences [M5-3-2](#page-89-0)

2 - Small differences [M5-3-4](#page-89-0)

3 - Significant differences [A0-4-2](#page-27-0)

2 - Small differences [M5-18-1](#page-94-1)

3 - Significant differences [A5-0-3](#page-70-0)

3 - Significant differences [A5-0-3](#page-70-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

[M5-3-3](#page-89-0)

AV Rule 153 Unions shall not be used. 2 - Small differences [A9-5-1](#page-139-0)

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

AV Rule 170 More than 2 levels of pointer indirection shall not be used.

or comparison operations.

not be used.

negative value.

contain side effects.

taken into account.

not be used.

345 of 397

expression.

purpose of saving space.

effects.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-3](#page-81-0)

2 - Small differences [A4-7-1](#page-59-0)

2 - Small differences [M5-0-5](#page-65-0)

2 - Small differences [M5-0-18](#page-70-0)

2 - Small differences [M7-5-2](#page-120-0)

4 - Rejected Only nullptr

3 - Significant differences [M5-2-9](#page-86-0) Not fully covered.

4 - Rejected It is not a coding

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

rule.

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

AV Rule 184 Floating point numbers shall not be converted to integers unless such a conversion is a specified algorithmic requirement or is necessary for a hardware interface.

pointer to a derived class.

of the same array).

be de-referenced.

NULL; use plain 0 instead.

declaring function pointers.

functions should be avoided.

cases)

not be used.

used.

346 of 397

will not be used.

AUTOSAR AP Release 17-10

constant shall be used, see: [A4-10-](#page-61-0)

[1.](#page-61-0)

2 - Small differences [A5-2-2](#page-82-0)

2 - Small differences [M0-1-1](#page-17-2)

2 - Small differences [M0-1-9](#page-20-0)

3 - Significant differences [A6-6-1](#page-102-0)

2 - Small differences [A6-6-1](#page-102-0)

2 - Small differences [M6-4-5](#page-95-1)

2 - Small differences [M6-4-2](#page-95-1)

2 - Small differences [M6-4-6](#page-95-1)

2 - Small differences [M6-4-7](#page-95-1)

2 - Small differences [A6-4-1](#page-95-1)

2 - Small differences [M6-5-2](#page-100-0)

3 - Significant differences [A6-5-2](#page-99-0)

2 - Small differences [M6-5-3](#page-100-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-4-3,](#page-95-1) [M6-](#page-95-1)

4 - Rejected The continue

[4-5](#page-95-1)

AV

style casts.

not be used.

shall not be used.

unreachable code.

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

AV Rule 200 Null initialize or increment expressions in for loops will not be used; a while loop will be used instead.

AV Rule 201 Numeric variables being used within a for loop for iteration counting shall not be modified in the

not represent a Boolean value.

of a single for loop parameter.

to the next value for the loop.

cases of a switch statement).

clause is not necessary.

default clause.

potential default.

body of the loop.

347 of 397

except in switch statements.

AUTOSAR AP Release 17-10

statement usage is allowed within forloops, see: [M6-6-3.](#page-103-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-2-2](#page-94-4)

2 - Small differences [M5-19-1,](#page-94-2)

2 - Small differences [A5-0-1](#page-62-1)

2 - Small differences [A18-5-3](#page-284-0)

2 - Small differences [A3-3-2](#page-52-0)

2 - Small differences [A3-9-1](#page-55-1)

4 - Rejected C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[A7-1-2](#page-104-2)

AV Rule 202 Floating point variables shall not be tested for exact equality or

AV Rule 203 Evaluation of expressions shall not lead to overflow/underflow (unless required algorithmically and then should be heavily documented).

AV Rule 204 A single operation with side-effects shall only be used in the following contexts: 1. by itself 2. the right-hand side of an assignment 3. a condition 4. the only argument expression with a side-effect in a function call 5. condition of a loop 6. switch condition 7. single part of a

AV Rule 204.1 The value of an expression shall be the same under any order of evaluation that the

AV Rule 205 The volatile keyword shall not be used unless directly interfacing

AV Rule 206 Allocation/deallocation from/to the free store (heap) shall not

AV Rule 207 Unencapsulated global

AV Rule 208 C++ exceptions shall not be used (i.e. throw, catch and try shall

AV Rule 209 The basic types of int, short, long, float and double shall not be used, but specificlength equivalents should be typedef'd accordingly for each compiler, and these type names used in the code.

AV Rule 210 Algorithms shall not make assumptions concerning how data is represented in memory (e.g. big

vs. little endian, base class subobject ordering in derived classes, nonstatic data member ordering across access

AV Rule 210.1 Algorithms shall not make assumptions concerning the order of allocation of nonstatic data members separated by an access

inequality.

chained operation.

standard permits.

with hardware.

not be used.)

endian

specifiers, etc.)

specifier.

348 of 397

occur after initialization.

data will be avoided.

AUTOSAR AP Release 17-10

exceptions may be used conditionally.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

**Table A.3: JSF**

The following table demonstrates the traceability to SEI CERT C++ Coding Standard [\[9\]](#page-300-5). This is not considered as a reproduction, but a mean to compare the two standards.

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A1-1-2](#page-30-0)

2 - Small differences [A5-0-1](#page-62-1)

3 - Significant differences [M5-0-15](#page-70-0) Pointer arithmetic

4 - Rejected It is not a coding

4 - Rejected It is not a coding

4 - Rejected It is not a coding

4 - Rejected It is not a coding

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

AV Rule 221 Structural coverage of a class within an inheritance hierarchy containing virtual functions shall include testing every possible resolution for each set of identical

<span id="page-348-0"></span>**Traceability to SEI CERT C++**

particular addresses.

in any special way.

shall not be done.

run-time errors.

flattened classes.

349 of 397

polymorphic references.

policies.

expressions.

be used.

AUTOSAR AP Release 17-10

may be used for array indexing.

rule.

rule.

rule.

rule.

Note that the copyright of SEI CERT C++ Coding Standard allows an unlimited

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M7-3-3](#page-117-0)

2 - Small differences [M3-2-2](#page-50-0)

2 - Small differences [A5-0-2,](#page-67-0) [M6-](#page-94-4)

[2-1](#page-94-4)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M7-5-2](#page-120-0)

2 - Small differences [M3-9-1](#page-55-1)

2 - Small differences [A8-4-1](#page-126-0)

2 - Small differences [A13-1-2,](#page-183-0)

2 - Small differences [A8-5-2](#page-130-0)

3 - Significant differences [A18-5-3,](#page-284-0)

**SEI CERT Rule: Relation type: Related**

distribution anyway.

object.

variadic function.

same scope.

DCL55-

boundary.

file.

rule.

type.

data.

350 of 397

pointers.

temporary lifetime.

a reserved identifier.

type with const or volatile.

ambiguous declarations.

DCL30-C. Declare objects with

DCL40-C. Do not create incompatible declarations of the same function or

DCL50-CPP. Do not define a C-style

DCL51-CPP. Do not declare or define

DCL52-CPP. Never qualify a reference

DCL53-CPP. Do not write syntactically

DCL54-CPP. Overload allocation and deallocation functions as a pair in the

CPP. Avoid information leakage when passing a class object across a trust

DCL56-CPP. Avoid cycles during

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

in selection statements.

initialization of static objects.

or deallocation functions.

standard namespaces.

appropriate storage durations.

AUTOSAR AP Release 17-10

**Comment:**

Coding Guidelines specifies more functions that need to be noexcept.

**rule:**

[A17-0-1](#page-267-1)

[A18-5-4](#page-286-1)

2 - Significant differences [A15-5-1](#page-251-0) AUTOSAR C++

4 - Rejected Use

2 - Small differences [A5-0-1](#page-62-1)

2 - Small differences [A5-2-3](#page-84-0)

3 - Significant differences [M5-3-4,](#page-89-0) [A5-](#page-89-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A5-1-4](#page-76-0)

2 - Small differences [A12-8-3](#page-172-0)

2 - Small differences [A4-7-1,](#page-59-0) [M5-](#page-94-2)

4 - Rejected Use of

[3-1](#page-89-0)

4 - Rejected Use of

4 - Rejected Use of offsetof()

[19-1](#page-94-2)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

EXP46-C. Do not use a bitwise operator with a Boolean-like operand.

EXP47-C. Do not call va\_arg with an

EXP50-CPP. Do not depend on the order of evaluation for side effects.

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

object's value representation.

of a moved-from object.

operations do not wrap.

pointers to incomplete classes.

correct type to va\_start.

types and members.

EXP60-CPP.

objects.

351 of 397

in unevaluated operands.

outside of its lifetime.

cv-unqualified type.

memory.

argument of the incorrect type.

AUTOSAR AP Release 17-10

of bitwise operators

to following cases: [M5-0-10,](#page-67-0) [M5-0-20,](#page-72-1)

variable arguments are prohibited, see:

variable arguments are prohibited, see:

is prohibited, see:

[A8-4-1.](#page-126-0)

[M18-2-1.](#page-279-0)

restricted

[M5-0-21.](#page-72-1)

[A8-4-1.](#page-126-0)

3 - Significant differences [A4-7-1,](#page-59-0) [M5-](#page-70-0)

2 - Small differences [A4-7-1](#page-59-0)

2 - Small differences [A5-5-1](#page-91-0)

2 - Small differences [M5-8-1](#page-91-1)

3 - Significant differences [A3-9-1](#page-55-1)

2 - Small differences [A7-2-1](#page-112-0)

3 - Significant differences [A5-2-5](#page-86-0)

3 - Significant differences [M5-0-16,](#page-70-0)

3 - Significant differences [M5-0-16,](#page-70-0)

3 - Significant differences [M5-0-16,](#page-70-0)

3 - Significant differences [A5-2-5](#page-86-0)

3 - Significant differences [M5-0-15](#page-70-0)

3 - Significant differences [M5-0-15](#page-70-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

CTR53-CPP. Use valid iterator ranges. 3 - Significant differences [M5-0-16,](#page-70-0)

2 - Small differences [M5-2-8,](#page-86-0) [M5-](#page-86-0)

[0-15](#page-70-0)

[2-9](#page-86-0)

[M5-0-17](#page-70-0)

[M5-0-17](#page-70-0)

[M5-0-17](#page-70-0)

[M5-0-17](#page-70-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

INT31-C. Ensure that integer conversions do not result

INT32-C. Ensure that operations on signed integers do not result in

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

objects should not be mutable.

not form invalid pointers.

scaled integer to a pointer.

in lost or misinterpreted data.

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

352 of 397

overflow.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

STR30-C. Do not attempt to modify

STR32-C. Do not pass a non-nullterminated character sequence to a library function that expects a string

STR34-C. Cast characters to unsigned char before converting to larger integer

STR37-C. Arguments to character-handling functions must be representable as an unsigned char.

STR38-C. Do not confuse narrow and wide character strings and functions.

STR51-CPP. Do not attempt to create

STR52-CPP. Use valid references, pointers, and iterators to reference

STR53-CPP. Range check element

MEM31-C. Free dynamically allocated memory when no longer needed.

MEM34-C. Only free memory allocated

MEM35-C. Allocate sufficient memory

Do not modify the alignment of objects

MEM50-CPP. Do not access freed

MEM51-CPP. Properly deallocate dynamically allocated resources.

a std::string from a null pointer.

elements of a basic\_string.

string literals.

sizes.

access.

dynamically.

for an object.

MEM36-C.

memory.

353 of 397

by calling realloc().

AUTOSAR AP Release 17-10

arrays, apart from static constexpr

is prohibited. See:

members,

[A18-1-1.](#page-273-0)

of [A5-2-5.](#page-86-0)

[A18-5-1.](#page-279-2)

[A18-5-1.](#page-279-2)

operators

[A18-5-4.](#page-286-1)

malloc, calloc and realloc functions is prohibited, see:

malloc, calloc and realloc functions is prohibited, see:

memory allocation and deallocation

limited by [A18-5-2,](#page-282-0)

4 - Rejected Use of C-style

3 - Significant differences [A5-2-5](#page-86-0) The specific case

4 - Rejected Use of

4 - Rejected Use of

3 - Significant differences [A18-5-3](#page-284-0) Use of

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

FIO38-C. Do not copy a FILE object. 4 - Rejected [M27-0-1](#page-296-1) The C IO library is

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A27-0-1](#page-296-1)

4 - Rejected [M27-0-1](#page-296-1) The C IO library is

4 - Rejected [M27-0-1](#page-296-1) The C IO library is

4 - Rejected [M27-0-1](#page-296-1) The C IO library is

4 - Rejected [M27-0-1](#page-296-1) The C IO library is

4 - Rejected [M27-0-1](#page-296-1) The C IO library is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A15-](#page-205-0)

MEM52-CPP.

errors.

Detect and handle memory allocation

MEM53-CPP. Explicitly construct and destruct objects when manually

MEM54-CPP. Provide placement new with properly aligned pointers to

Honor replacement dynamic storage

MEM56-CPP. Do not store an alreadyowned pointer value in an unrelated

MEM57-CPP. Avoid using default operator new for over-aligned types.

FIO50-CPP. Do not alternately input and output from a file stream without

FIO51-CPP. Close files when they are

FIO30-C. Exclude user input from

FIO32-C. Do not perform operations on devices that are only appropriate for

FIO34-C. Distinguish between characters read from a file and EOF or

FIO37-C. Do not assume that fgets() or fgetws() returns a nonempty string

FIO39-C. Do not alternately input and output from a stream without an intervening flush or positioning call.

FIO40-C. Reset strings on fgets() or

FIO41-C. Do not call getc(), putc(), getwc(), or putwc() with a stream

argument that has side effects.

an intervening positioning call.

managing object lifetime.

sufficient storage capacity.

management requirements.

MEM55-CPP.

smart pointer.

no longer needed.

format strings.

when successful.

fgetws() failure.

354 of 397

files.

WEOF.

AUTOSAR AP Release 17-10

use of operators new and delete is

object lifetime also covered by [A18-5-](#page-279-2)

prohibited. Managing

[1,](#page-279-2) [A18-5-3.](#page-284-0)

not used.

not used.

not used.

not used.

not used.

not used.

[0-2,](#page-205-0) [A15-2-](#page-229-0) [2,](#page-229-0) [A15-3-3,](#page-236-0) [A15-5-3](#page-256-0)

4 - Rejected [A18-5-2](#page-282-0) Explicit

5 - Not yet analyzed

FIO46-C. Do not access a closed file. 4 - Rejected [M27-0-1](#page-296-1) The C IO library is

FIO47-C. Use valid format strings. 4 - Rejected [M27-0-1](#page-296-1) The C IO library is

3 - Small differences [M0-3-2,](#page-26-1)

2 - Small differences [A15-5-2,](#page-254-0)

2 - Small differences [M17-0-5](#page-268-1)

2 - Small differences [M15-3-6,](#page-242-0)

2 - Small differences [A15-0-2](#page-205-0)

3 - Significant differences [A15-](#page-205-0)

— AUTOSAR CONFIDENTIAL —

FIO42-C. Close files when they are no

FIO44-C. Only use values for fsetpos() that are returned from fgetpos().

FIO45-C. Avoid TOCTOU race conditions while accessing files.

ERR30-C. Set errno to zero before calling a library function known to set errno, and check errno only after the function returns a value indicating

ERR32-C. Do not rely on indeterminate

ERR33-C. Detect and handle standard

ERR50-CPP. Do not abruptly terminate

ERR52-CPP. Do not use setjmp() or

ERR53-CPP. Do not reference base classes or class data members in a constructor or destructor function-try-

ERR54-CPP. Catch handlers should order their parameter types from most

ERR55-CPP. Honor exception

ERR56-CPP. Guarantee exception

ERR57-CPP. Do not leak resources

when handling exceptions.

ERR51-CPP. Handle all exceptions. 2 - Small differences [A15-3-3,](#page-236-0)

longer needed.

failure.

values of errno.

library errors.

the program.

longjmp().

block handler.

specifications.

safety.

355 of 397

derived to least derived.

AUTOSAR AP Release 17-10

not used.

not used.

not used.

not used.

[M19-3-1.](#page-295-1)

[M19-3-1.](#page-295-1)

is prohibited, see:

is prohibited, see:

blocks is anyway not recommended. See: [A15-3-5.](#page-241-0)

dynamic exception specification is prohibited, see:

[4-1.](#page-243-0) The noexcept specifier should be used instead.

[A15-](#page-243-0)

4 - Rejected [M27-0-1](#page-296-1) The C IO library is

4 - Rejected [M27-0-1](#page-296-1) The C IO library is

4 - Rejected Use of the errno

4 - Rejected Use of the errno

[A15-0-3](#page-208-0)

[A15-5-3](#page-256-0)

[A15-5-3](#page-256-0)

3 - Significant differences [M15-3-3](#page-241-0) Use of function-try-

[M15-3-7](#page-242-0)

3 - Significant differences [A15-4-2](#page-244-0) Use of

[0-2,](#page-205-0) [A15-1-](#page-219-0) [2,](#page-219-0) [A15-1-4](#page-223-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A15-2-1](#page-228-0)

2 - Small differences [A15-1-5](#page-227-0)

3 - Significant differences [A15-5-3](#page-256-0)

2 - Small differences [A15-3-5](#page-241-0)

2 - Small differences [M12-1-1](#page-157-0)

2 - Small differences [A12-8-6,](#page-177-0)

2 - Small differences [A12-4-1,](#page-163-0)

2 - Small differences [A8-5-1](#page-129-0)

2 - Small differences [A12-8-5](#page-175-0)

2 - Small differences [A12-8-1](#page-169-0)

[A15-3-5](#page-241-0)

[A12-4-2](#page-164-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

ERR58-CPP. Handle all exceptions thrown before main() begins executing.

CPP. Do not throw an exception across

ERR60-CPP. Exception objects must

ERR61-CPP. Catch exceptions by

CPP. Detect errors when converting a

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

CON53-CPP. Avoid deadlock by

CON54-CPP. Wrap functions that can

CON55-CPP. Preserve thread safety and liveness when using condition

CON56-CPP. Do not speculatively lock a non-recursive mutex that is already

locking in a predefined order.

spuriously wake up in a loop.

owned by the calling thread.

be nothrow copy constructible.

ERR59-

ERR62-

destructors.

objects.

execution boundaries.

lvalue reference.

string to a number.

virtual destructor.

the canonical order.

nonexistent members.

handler requirements.

while it is locked.

conditions.

threads.

variables.

356 of 397

C Standard Library functions.

not mutate the source object.

copy assignment.

OOP53-CPP.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A8-4-2](#page-126-1)

2 - Small differences [A6-5-2](#page-99-0)

3 - Significant differences [M5-0-5,](#page-65-0) [M5-](#page-65-0)

CON33-C. Avoid race conditions when

CON37-C. Do not call signal() in a

CON40-C. Do not refer to an atomic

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

357 of 397

MSC40-C. Do not violate constraints. 5 - Not yet analyzed

variable twice in an expression.

using library functions.

multithreaded program

spuriously in a loop.

multithreaded code.

the asctime() function.

implemented as a macro.

AUTOSAR AP Release 17-10

handling facilities of <csignal> is prohibited, see:

handling functions of <ctime> is prohibited, see:

errno, setjmp() and variadic arguments shall not be used, see: [M19-3-1,](#page-295-1) [M17-0-5,](#page-268-1) [A8-4-1.](#page-126-0)

variadic arguments is prohibited, see:

handling facilities of <csignal> is prohibited, see:

[M18-7-1.](#page-291-0)

[A8-4-1.](#page-126-0)

[M18-7-1.](#page-291-0)

[M18-0-4.](#page-272-0)

4 - Rejected Use of signal

4 - Rejected Use of time

4 - Rejected Error indicator

4 - Rejected Use of

4 - Rejected Use of signal

[0-6,](#page-65-0) [M5-0-7](#page-65-0)

5 - Not yet analyzed

5 - Not yet analyzed

**Table A.4: SEI CERT C++**

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [M5-0-5,](#page-65-0) [M5-](#page-65-0)

4 - Rejected In

2 - Small differences [M3-9-3](#page-56-2)

3 - Significant differences [A15-5-2,](#page-254-0)

3 - Significant differences [A18-0-3,](#page-272-0)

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

PRE32-C. Do not use preprocessor directives in invocations of function-like

objects in signal handlers.

ENV33-C. Do not call system(). 5 - Not yet analyzed

operation that may invalidate it.

point type.

normally.

functions.

signal handler.

PRE31-

macros.

358 of 397

unsafe macros.

through concatenation.

floating-point values.

certain functions.

AUTOSAR AP Release 17-10

general, a project shall not rely on environmentspecific

implementations.

handling facilities of <csignal> is prohibited, see:

handling facilities of <csignal> is prohibited, see:

handling facilities of <csignal> is prohibited, see:

like macros is prohibited, see:

Defining functionlike macros is prohibited, see:

[M18-7-1.](#page-291-0)

[M18-7-1.](#page-291-0)

[M18-7-1.](#page-291-0)

[A16-0-1.](#page-259-1)

[A16-0-1.](#page-259-1)

[0-6,](#page-65-0) [M5-0-7](#page-65-0)

[A15-5-3](#page-256-0)

[M19-3-1](#page-295-1)

4 - Rejected Use of signal

4 - Rejected Use of signal

4 - Rejected Use of signal

3 - Significant differences Defining function-

The following table demonstrates the traceability to C++ Core Guidelines [\[10\]](#page-300-6). This is

[P.1: Express ideas directly in code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-direct) 4 - Rejected The rule is vague.

[P.3: Express intent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-what) 4 - Rejected The rule is vague.

3 - Significant differences [M0-3-1](#page-26-1)

2 - Small differences [A7-1-1](#page-104-1)

5 - Not yet analyzed - -

[I.1: Make interfaces explicit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-explicit) 4 - Rejected The rule is vague.

[I.5: State preconditions \(if any\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-pre) 4 - Rejected The rule is vague.

[I.7: State postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-post) 4 - Rejected The rule is vague.

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A0-1-2,](#page-19-0) [M0-](#page-26-1)

not considered as a reproduction, but a mean to compare the two standards.

**C++ Core Guidelines Rule: Relation type: Related**

[P.2: Write in ISO Standard C++.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-Cplusplus) 2 - Small differences [A0-4-3](#page-28-0)

[P.7: Catch run-time errors early.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-early) 3 - Significant differences [A0-](#page-19-0)

[P.8: Don't leak any resources.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-leak) 3 - Significant differences [A18-](#page-279-2)

[I.2 Avoid global variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global) 2 - Small differences [A3-3-2](#page-52-0) [I.3: Avoid singletons.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-singleton) 2 - Small differences [A3-3-2](#page-52-0)

[P.9: Don't waste time or space.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-waste) 3 - Significant differences [M0-1-1,](#page-17-2) [A0-](#page-17-2)

Note that the [copyright of C++ Core Guidelines](https://github.com/isocpp/CppCoreGuidelines/blob/master/LICENSE) allows a derivative work anyway.

<span id="page-358-0"></span>**Traceability to C++ Core Guidelines**

[P.4: Ideally, a program should be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-typesafe)

[P.5: Prefer compile-time checking to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-compile-time)

[P.6: What cannot be checked at](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time) [compile time should be checkable at](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time)

[P.10: Prefer immutable data to mutable](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-mutable)

[P.11: Encapsulate messy constructs,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library) [rather than spreading through the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library)

[I.4: Make interfaces precisely and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-typed)

[I.6: Prefer Expects\(\) for expressing](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-expects)

[statically type safe.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-typesafe)

[run-time checking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-compile-time)

[run time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time)

[data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-mutable)

[code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library)

[strongly typed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-typed)

[preconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-expects)

359 of 397

AUTOSAR AP Release 17-10

**Comment:**

by: [A5-2-1,](#page-81-0) [A5-2-](#page-82-0) [2,](#page-82-0) [A5-2-4,](#page-85-0) [M5-2-](#page-88-0) [12,](#page-88-0) [A8-5-2,](#page-130-0) [A9-5-1](#page-139-0)

part of Language

Standard.

**rule:**

3 - Significant differences The rule is covered

[3-2](#page-26-1)

[1-2,](#page-19-0) [M0-3-2,](#page-26-1) [A5-2-5,](#page-86-0) [A15-](#page-210-0) [0-4,](#page-210-0) [A15-0-5](#page-212-0)

[5-1,](#page-279-2) [A18-5-](#page-282-0) [2,](#page-282-0) [A15-1-4](#page-223-0)

[1-1,](#page-17-2) [M0-1-8,](#page-20-0) [M0-1-9](#page-20-0)

4 - Rejected The rule is vague.

4 - Rejected Expects() is not

3 - Significant differences [A14-1-1](#page-192-2)

2 - Small differences [A15-0-1](#page-202-0)

2 - Small differences [M5-2-12](#page-88-0)

3 - Significant differences [A3-3-2](#page-52-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A7-1-2](#page-104-2)

[F.3: Keep functions short and simple.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-single) 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A10-1-1](#page-142-1) Multiple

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

[I.26: If you want a cross-compiler ABI,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abi)

[F.1: "Package" meaningful operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-package)

[F.2: A function should perform a single](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-logical)

[F.4: If a function may have to be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr) [evaluated at compile time, declare it](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr)

[parameters of the same type.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-unrelated)

[interfaces to class hierarchies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abstract)

[use a C-style subset.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abi)

[logical operation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-logical)

[constexpr.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr)

360 of 397

[as carefully named functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-package)

[its parameters using concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

[to perform a required task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-except)

[postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-ensures)

[pointer \(T\\*\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-raw)

[pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-array)

[null as not\\_null.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nullptr)

[global objects.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global-init)

[arguments low.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nargs)

[I.9:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

AUTOSAR AP Release 17-10

part of Language

part of Language

Coding Guidelines does not define code metrics, see:

inheritance limited to only one base class, but multiple interface classes can be inherited.

Coding Guidelines does not define code metrics, see:

[A1-4-1.](#page-32-0)

Standard.

[A1-4-1.](#page-32-0)

Standard.

4 - Rejected Ensures() is not

4 - Rejected The not\_null is not

4 - Rejected AUTOSAR C++

[F.8: Prefer pure functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-pure) 4 - Rejected - There is no need

2 - Small differences [A15-4-4](#page-246-0)

2 - Small differences [A0-1-4,](#page-22-0) [A0-](#page-24-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

2 - Small differences [A18-9-2](#page-292-0)

2 - Small differences [A18-9-2](#page-292-0)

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

[F.23: Use a not\\_null<T> to indicate that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-nullptr)

[F.24: Use a span<T> or a span\\_p<T>](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-range) [to designate a half-open sequence.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-range)

[designate a single object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr)

["null" is not a valid value.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-nullptr)

[ways of passing information.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-conventional)

[others by reference to const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in)

[reference to non-const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inout)

[critical, declare it inline.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inline)

[declare it noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-noexcept)

[unnamed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unused)

[parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

361 of 397

AUTOSAR AP Release 17-10

Coding Guidelines does not define code metrics, see:

and a reference in

[A1-4-1.](#page-32-0)

this rule.

a tuple.

Standard.

Standard.

Standard.

part of Language

part of Language

the span<T> nor the span\_p<T> are part of Language

not

not

for a new rule.

4 - Rejected AUTOSAR C++

2 - Small differences [A18-5-2](#page-282-0) Added as a note

[1-5](#page-24-0)

3 - Significant differences [A8-4-4](#page-127-0) Prefer to return as

3 - Significant differences [M5-2-12](#page-88-0) The owner<T\*> is

4 - Rejected The not\_null<T> is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Neither

4 - Rejected Neither

5 - Not yet analyzed - -

3 - Significant differences [M5-](#page-70-0)

[F.45: Don't return a T&&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref-ref) 2 - Small differences [M7-5-2](#page-120-0) Added as

[F.46: int is the return type for main\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-main) 2 - Small differences [A0-4-3](#page-28-0) Added as

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A18-5-2](#page-282-0) Added as a note to

3 - Significant differences [A18-5-2](#page-282-0) Added as a note to

[0-15,](#page-70-0) [M5-0-](#page-70-0) [16,](#page-70-0) [M5-0-17,](#page-70-0) [M5-0-18](#page-70-0)

2 - Small differences [M7-5-2](#page-120-0) Added as a note to

3 - Significant differences [A9-3-1](#page-136-1) Do not return non-

2 - Small differences [A13-2-1](#page-185-0) Added as

4 - Rejected Design

4 - Rejected Design

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[F.25:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-string)

[ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-shared_ptr)

[\(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ptr)

[object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-dangle)

[isn't needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref)

[operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-assignment-op)

362 of 397

[Use a zstring or a not\\_null<zstring> to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-string)

[F.26: Use a unique\\_ptr<T> to transfer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unique_ptr) [ownership where a pointer is needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-unique_ptr)

[F.27: Use a shared\\_ptr<T> to share](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-shared_ptr)

[F.60: Prefer T\\* over T& when no](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr-ref)

[F.42: Return a T\\* to indicate a position](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ptr)

[F.43: Never \(directly or indirectly\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-dangle) [return a pointer or a reference to a local](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-dangle)

[F.44: Return a T& when copy is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref) [undesirable and returning no object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref)

[F.47: Return T& from assignment](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-assignment-op)

[F.50: Use a lambda when a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload) [won't do \(to capture local variables, or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload)

[F.51: Where there is a choice, prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-default-args) [default arguments over overloading.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-default-args)

[to write a local function\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload)

[designate a C-style string.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-string)

[argument is a valid option.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr-ref)

AUTOSAR AP Release 17-10

are

Standard.

this rule.

this rule.

this rule.

rule.

rule.

rule.

scope.

const reference to private fields.

a reference to this

a reference to this

a reference to this

principle. Prefer using lambda over functions while variables capture is required or it is defined in a local

principle. Prefer default arguments over overloading.

the zstring nor the not\_null<zstring>

part of Language

[F.55: Don't use va\\_arg arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#f55-dont-use-va_arg-arguments) 2 - Small differences [A8-4-1](#page-126-0) Added as

2 - Small differences [A5-1-5](#page-76-1)

2 - Small differences [A5-1-4](#page-76-0)

3 - Significant differences [A5-1-2](#page-74-0) AUTOSAR C++

3 - Significant differences Class shall be used

4 - Rejected This rule is vague.

[A11-0-1](#page-151-1)

4 - Rejected This rule is vague.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[3-1,](#page-136-1) [M11-0-1](#page-151-1)

2 - Small differences [M9-3-3](#page-138-0)

2 - Small differences [A7-1-7](#page-110-0)

2 - Small differences [M11-0-1,](#page-151-1)

[C.9: Minimize exposure of members.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-private) 3 - Significant differences [M9-3-1,](#page-136-1) [A9-](#page-136-1)

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

4 - Rejected Design

[F.52: Prefer capturing by reference](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-reference-capture) [in lambdas that will be used locally,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-reference-capture)

[F.53: Avoid capturing by reference in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture) [lambdas that will be used nonlocally,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture) [including returned, stored on the heap,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture)

[F.54: If you capture this, capture all](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-this-capture) [variables explicitly \(no default capture\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-this-capture)

[C.1: Organize related data into](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-org)

[C.2: Use class if the class has](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-struct) [an invariant; use struct if the data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-struct) [members can vary independently.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-struct)

[C.3: Represent the distinction between](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-interface) [an interface and an implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-interface)

[C.4: Make a function a member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-member) [only if it needs direct access to the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-member)

[C.5: Place helper functions in the same](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-helper) [namespace as the class they support.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-helper)

[C.7: Don't define a class or enum and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-standalone) [declare a variable of its type in the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-standalone)

[C.8: Use class rather than struct if any](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-class)

[C.10 Prefer concrete types over class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-concrete)

[using a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-interface)

[same statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-standalone)

[hierarchies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-concrete)

363 of 397

[member is non-public.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-class)

[representation of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-member)

[structures \(structs or classes\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-org)

[including passed to algorithms.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-reference-capture)

[or passed to another thread.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture)

AUTOSAR AP Release 17-10

Coding Guidelines prohibits implicit variables capturing into a lambda

a reference to this

principle. There is no need for a new

for all non-POD types (see: [A11-](#page-151-1) [0-1\)](#page-151-1), and a struct for types defined in

Concrete types and class

are highly context

hierarchies

dependent.

expression.

rule.

rule..

[A11-0-2.](#page-153-0)

[C.11: Make concrete types regular.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-regular) 4 - Rejected This rule is vague.

2 - Small differences [A12-0-1](#page-155-1)

2 - Small differences [A12-1-1,](#page-156-0)

2 - Small differences [A12-4-1](#page-163-0)

2 - Small differences [A15-](#page-229-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Design

[C.20: If you can avoid defining default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-zero)

[C.21: If you define or =delete any](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five) [default operation, define or =delete](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

[C.22: Make default operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-matched)

[C.30: Define a destructor if a class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor) [needs an explicit action at object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor)

[C.31: All resources acquired by a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-release) [class must be released by the class's](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-release)

[C.32: If a class has a raw pointer \(T\\*\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr) [or reference \(T&\), consider whether it](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr)

[C.33: If a class has an owning pointer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr2)

[C.34: If a class has an owning](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ref) [reference member, define a destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ref)

[C.35: A base class destructor](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual) [should be either public and virtual, or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

[C.40: Define a constructor if a class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor)

[C.41: A constructor should create a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-complete)

[C.36: A destructor may not fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-fail) 2 - Small differences [A15-5-1](#page-251-0) [C.37: Make destructors noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-noexcept) 2 - Small differences [A15-5-1](#page-251-0)

[member, define a destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr2)

[protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

[has an invariant.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor)

[fully initialized object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-complete)

364 of 397

[operations, do.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-zero)

[them all.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

[consistent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-matched)

[destruction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor)

[destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-release)

[might be owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr)

AUTOSAR AP Release 17-10

2 - Small differences [A12-0-1](#page-155-1) Following "the rule

[A12-8-1](#page-169-0)

4 - Rejected Design principle.

4 - Rejected Implementation

4 - Rejected Memory managing

4 - Rejected Memory managing

4 - Rejected Memory managing

[2-2,](#page-229-0) [A12-1-](#page-156-0) [1,](#page-156-0) [M8-5-1](#page-129-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

"Concrete types" has no technical

zero" is permitted if no special member functions need to

Destructor shall be defined only if a class needs an explicit action at object destruction.

principle. There is no need for a new

objects are recommended.

objects are recommended.

objects are recommended.

principle. There is no need for a new

rule.

rule.

meaning.

be defined.

of

2 - Small differences [A15-2-2](#page-229-0)

2 - Small differences [A12-1-3,](#page-158-0)

2 - Small differences [A12-1-4](#page-160-0)

2 - Small differences [A8-5-1](#page-129-0)

2 - Small differences [A12-6-1](#page-166-0)

2 - Small differences [A12-1-5](#page-161-0)

2 - Small differences [A12-1-6](#page-162-0)

2 - Small differences [A10-3-5,](#page-149-0)

2 - Small differences [A12-8-5](#page-175-0)

2 - Small differences [A10-3-5,](#page-149-0)

— AUTOSAR CONFIDENTIAL —

[A13-2-1](#page-185-0)

[A12-8-2](#page-171-0)

[A13-2-1](#page-185-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [M12-1-1](#page-157-0) Added

4 - Rejected This rule is vague.

[A12-7-1](#page-167-0)

3 - Significant differences [A12-1-3](#page-158-0) AUTOSAR C++

4 - Rejected Non-generic

[C.42: If a constructor cannot construct](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw) [a valid object, throw an exception.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

[C.43: Ensure that a class has a default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default0)

[C.44: Prefer default constructors to be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default00)

[Don't define a default constructor that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default) [only initializes data members; use in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)[class member initializers instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

[C.46: By default, declare single-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-explicit)

[C.47: Define and initialize member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order) [variables in the order of member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order)

[C.48: Prefer in-class initializers to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer) [member initializers in constructors for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer)

[C.49: Prefer initialization to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

[C.50: Use a factory function if](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory) [you need "virtual behavior" during](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory)

[C.51: Use delegating constructors](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delegating) [to represent common actions for all](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delegating)

[C.52: Use inheriting constructors to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting) [import constructors into a derived class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting) [that does not need further explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting)

[C.60: Make copy assignment non](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-assignment)[virtual, take the parameter by const&,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-assignment)

[C.62: Make copy assignment safe for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-self)

[C.63: Make move assignment non](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-assignment)[virtual, take the parameter by &&, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-assignment)

[C.61: A copy operation should copy.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-semantic) 2 - Small differences [A12-8-1,](#page-169-0)

[assignment in constructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

[constructors of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delegating)

[and return by non-const&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-assignment)

[argument constructors explicit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-explicit)

[simple and non-throwing.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default00)

[constructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default0)

[C.45:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

[declaration.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order)

[initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory)

[initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting)

[self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-self)

365 of 397

[return by non-const&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-assignment)

[constant initializers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer)

AUTOSAR AP Release 17-10

design

rule.

with

principle; There is no need for a new

Coding Guidelines states that NSDMI shall not be mixed

member initializer list of constructors, see: [A12-1-2.](#page-157-0)

as a reference to this rule, as it has a good example of virtual behaviour during initialization.

2 - Small differences [A12-8-1,](#page-169-0)

2 - Small differences [A12-8-5](#page-175-0)

2 - Small differences [A15-5-1](#page-251-0)

2 - Small differences [A12-8-6](#page-177-0)

2 - Small differences [A12-7-1](#page-167-0)

2 - Small differences [A12-0-1,](#page-155-1)

2 - Small differences [M12-1-1](#page-157-0)

5 - Not yet analyzed - -

4 - Rejected Non-generic

4 - Rejected Non-generic

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences AUTOSAR C++

[C.64: A move operation should move](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-semantic) [and leave its source in a valid state.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-semantic)

[C.65: Make move assignment safe for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-self)

[C.66: Make move operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-noexcept)

[C.67: A base class should suppress](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-virtual) [copying, and provide a virtual clone](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-virtual)

[C.80: Use =default if you have to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault) [be explicit about using the default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

[C.81: Use =delete when you want](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delete) [to disable default behavior \(without](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delete)

[C.82: Don't call virtual functions in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor-virtual)

[C.83: For value-like types, consider](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap) [providing a noexcept swap function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap)

[C.86: Make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq) == [symmetric with respect to operand](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

[C.120: Use class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain) [hierarchies to represent concepts with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain) [inherent hierarchical structure \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain)

[C.121: If a base class is used as an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract) [interface, make it a pure abstract class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract)

[C.122: Use abstract classes as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation) [interfaces when complete separation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation) [of interface and implementation is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation)

[needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation)

366 of 397

[C.84: A swap function may not fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap-fail) 2 - Small differences [A15-5-1](#page-251-0) [C.85: Make swap noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap-noexcept) 2 - Small differences [A15-5-1](#page-251-0)

[C.89: Make a hash noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-hash) 2 - Small differences [A18-1-6](#page-277-0)

[C.87: Beware of == on base classes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq-base) 5 - Not yet analyzed - -

— AUTOSAR CONFIDENTIAL —

[instead if copying" is desired.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-virtual)

[wanting an alternative\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delete)

[types and noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

[constructors and destructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor-virtual)

[self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-self)

[noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-noexcept)

[semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

AUTOSAR AP Release 17-10

[A12-8-4](#page-174-0)

[A12-8-6](#page-177-0)

3 - Significant differences [A12-8-2](#page-171-0) The swap

function is explicitly recommended for copy and move

assignment operators only.

design

rule.

Coding

definition,

[Class](#page-393-3).

design

rule.

principle; There is no need for a new

Guidelines defines an interface class

see: [Interface-](#page-393-3)

principle; There is no need for a new

[C.126: An abstract class typically](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract-ctor)

[C.127: A class with a virtual function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor) [should have a virtual or protected](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor)

[C.128: Virtual functions should specify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override) [exactly one of virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

[C.129: When](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind) [designing a class hierarchy, distinguish](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind) [between implementation inheritance](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind)

[C.130: Redefine or prohibit copying](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy) [for a base class; prefer a virtual clone](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy)

[C.132: Don't make a function virtual](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-virtual)

[C.134: Ensure all non-const data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-public) [members have the same access level.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-public)

[C.135: Use multiple inheritance to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-interface) [represent multiple distinct interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-interface)

[C.136: Use multiple inheritance to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation) [represent the union of implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation)

[C.137: Use virtual bases to avoid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-vbase)

[overly general base classes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-vbase)

[doesn't need a constructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract-ctor)

[and interface inheritance.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind)

[function instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy)

[without reason.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-virtual)

[attributes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation)

367 of 397

[destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor)

AUTOSAR AP Release 17-10

design

rule.

design

rule.

design

rule.

principle; There is no need for a new

principle; There is no need for a new

in non-POD types shall be private.

principle; There is no need for a new

in non-POD types shall be private.

implementation inheritance is

by AUTOSAR C++ Coding Guidelines, it allows only multiple interface

virtual inheritance only in a diamond hierarchy, see: [M10-1-1,](#page-143-0) [M10-1-2.](#page-143-0)

prohibited

inheritance.

4 - Rejected Non-generic

4 - Rejected Non-generic

4 - Rejected Non-generic

[A11-0-2](#page-153-0)

4 - Rejected It is allowed to use

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Multiple

2 - Small differences [A12-4-1](#page-163-0)

2 - Small differences [A10-3-1](#page-145-0)

2 - Small differences [A12-8-6](#page-177-0)

2 - Small differences [M11-0-1,](#page-151-1)

2 - Small differences [A10-1-1](#page-142-1)

[C.131: Avoid trivial getters and setters.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-get) 4 - Rejected All members

[C.133: Avoid protected data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-protected) 3 - Significant differences [M11-0-1](#page-151-1) All members

[C.139: Use final sparingly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-final) 3 - Significant differences [A12-4-2](#page-164-0) Class shall

2 - Small differences [M8-3-1](#page-125-0)

3 - Significant differences [A12-8-6,](#page-177-0)

2 - Small differences [A5-2-1](#page-81-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [M5-2-12](#page-88-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [M5-2-2,](#page-81-0) [M5-](#page-81-0)

4 - Rejected Design

4 - Rejected Design

[A15-3-5](#page-241-0)

4 - Rejected The dynamic\_cast

4 - Rejected The dynamic\_cast

[2-3,](#page-81-0) [A5-2-1](#page-81-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Design

[C.138: Create an overload set for a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-using) [derived class and its bases with using.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-using)

[C.140: Do not provide different default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider) [arguments for a virtual function and an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider)

[C.145: Access polymorphic objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-poly) [through pointers and references.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-poly)

[C.146: Use dynamic\\_cast where class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast) [hierarchy navigation is unavoidable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

[C.147: Use dynamic\\_cast to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast) [reference type when failure to find the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast) [required class is considered an error.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast)

[C.148: Use dynamic\\_cast to a pointer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast) [type when failure to find the required](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast) [class is considered a valid alternative.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast)

[C.149: Use unique\\_ptr or shared\\_ptr](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart) [to avoid forgetting to delete objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart)

[C.150: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique) [make\\_unique\(\) to construct objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique)

[C.151: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared) [make\\_shared\(\) to construct objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared)

[C.152: Never assign a pointer to an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array) [array of derived class objects to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array)

[C.153: Prefer virtual function to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c153-prefer-virtual-function-to-casting)

[C.160: Define operators primarily to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conventional)

[C.161: Use nonmember functions for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-symmetric)

[created using new.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart)

[owned by unique\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique)

[owned by shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared)

[mimic conventional usage.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conventional)

[symmetric operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-symmetric)

[pointer to its base.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array)

[casting.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#c153-prefer-virtual-function-to-casting)

368 of 397

[overrider.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider)

AUTOSAR AP Release 17-10

rule.

principle. There is no need for a new

be declared final if it has a non-virtual

Functionalities that could lead to slicing are prohibited.

should not be used, see: [A5-2-1.](#page-81-0)

should not be used, see: [A5-2-1.](#page-81-0)

principle. There is no need for a new

principle. There is no need for a new

rule.

rule.

destructor.

[C.164: Avoid conversion operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conversion) 2 - Small differences [A13-5-2](#page-190-0)

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

2 - Small differences [A9-5-1](#page-139-0) Tagged

4 - Rejected Unions shall not be

3 - Significant differences [A16-0-1](#page-259-1) Usage of macros is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[C.180: Use unions to save memory.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-union) 4 - Rejected Unions shall not be

— AUTOSAR CONFIDENTIAL —

[C.181: Avoid "naked" unions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-naked) 2 - Small differences [A9-5-1](#page-139-0)

4 - Rejected Implementation

3 - Significant differences [M5-3-3](#page-89-0) The unary

[C.162: Overload operations that are](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent)

[C.163: Overload only for operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent-2)

[C.165: Use using for customization](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-custom)

[C.166: Overload unary & only as part](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of) [of a system of smart pointers and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of)

[Use an operator for an operation with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

[C.168: Define overloaded operators in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-namespace) [the namespace of their operands.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-namespace)

[C.170: If you feel like overloading a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-lambda)

[C.182: Use anonymous unions to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-anonymous)

[C.183: Don't use a union for type](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-pun)

[Enum.1: Prefer enumerations over](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-macro)

[implement tagged unions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-anonymous)

[punning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-pun)

[macros.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-macro)

369 of 397

[lambda, use a generic lambda.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-lambda)

[its conventional meaning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

[that are roughly equivalent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent-2)

[roughly equivalent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent)

[points.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-custom)

[references.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of)

[C.167:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

AUTOSAR AP Release 17-10

rule.

rule.

rule.

rule.

rule.

[5.](#page-108-0)

principle. There is no need for a new

principle. There is no need for a new

principle. There is no need for a new

& operator shall not be overloaded.

principle; There is no need for a new

principle. There is no need for a new

principle; There is no need for a new rule. Creating generic lambda expressions is allowed, see: [A7-1-](#page-108-0)

used, see: [A9-5-1.](#page-139-0)

unions allowed as an exception, but only as POD.

used, see: [A9-5-1.](#page-139-0)

prohibited.

4 - Rejected Design

3 - Significant differences [A7-2-3](#page-115-0) Only strongly typed

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-2-3](#page-115-0) Enum classes shall

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-2-4](#page-116-0) It is defined how

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M5-2-12](#page-88-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A7-2-3](#page-115-0)

[Enum.2:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-set)

["plain" enums.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-class)

[enumerators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-caps)

[enumerations.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-unnamed)

[Use enumerations to represent sets of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-set)

[Enum.3: Prefer class enums over](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-class)

[Enum.4: Define operations on](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-oper) [enumerations for safe and simple use.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-oper)

[Enum.5: Don't use ALL\\_CAPS for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-caps)

[Enum.6: Avoid unnamed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-unnamed)

[Enum.7: Specify the underlying type of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-underlying) [an enumeration only when necessary.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-underlying)

[Enum.8: Specify enumerator values](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-value)

[R.1: Manage resources automatically](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-raii) [using resource handles and RAII](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-raii) [\(Resource Acquisition Is Initialization\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-raii)

[R.2: In interfaces, use raw pointers to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-use-ptr) [denote individual objects \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-use-ptr)

[only when necessary.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-value)

370 of 397

[related named constants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-set)

AUTOSAR AP Release 17-10

rule.

naming convention.

class.

forces

[9-1.](#page-55-1)

[5-2.](#page-282-0)

underlying

enumerators values should be

Coding Guidelines does not define rules for coding patterns. Note that usage of RAII is recommended, see: [A15-1-4,](#page-223-0) [A18-](#page-282-0)

specified.

principle; There is no need for a new

enums are allowed.

Coding Guidelines does not introduce rules related to coding style or

be used instead of enums; it is not allowed to declare unnamed enum

Coding Guidelines

a programmer to specify the

base type explicitly, as only fixed-width numeric types shall be used. See: [A3-](#page-55-1)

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

[R.23: Use make\\_unique\(\) to make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_unique)

[R.24: Use std::weak\\_ptr to break](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-weak_ptr)

[R.30: Take](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam) [smart pointers as parameters only to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam) [explicitly express lifetime semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam)

[owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ptr)

[owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ref)

[unnecessarily.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-scoped)

[explicitly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-newdelete)

[manager object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-immediate-alloc)

[expression statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-single-alloc)

[represent ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-owner)

[shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_shared)

[unique\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_unique)

371 of 397

[need to share ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-unique)

[cycles of shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-weak_ptr)

[allocation/deallocation pairs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-pair)

AUTOSAR AP Release 17-10

[5-2.](#page-282-0)

[5-2.](#page-282-0)

non-

variables.

covered by memory managing objects, see: [A18-](#page-282-0)

covered by memory managing objects, see: [A18-](#page-282-0)

POD type objects with static storage duration besides static constexpr

and a reference in

this rule.

4 - Rejected Ownership is

4 - Rejected Ownership is

2 - Small differences [A18-5-8](#page-290-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A5-0-1](#page-62-1)

3 - Significant differences [A18-5-3](#page-284-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-2](#page-282-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A18-5-2](#page-282-0) Added as a note

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[R.6: Avoid non-const global variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-global) 3 - Significant differences [A3-3-2](#page-52-0) There shall be no

[R.10: Avoid malloc\(\) and free\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-mallocfree) 2 - Small differences [A18-5-1](#page-279-2)

[R.14: ??? array vs. pointer parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ap) 2 - Small differences [M5-2-12](#page-88-0)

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

[ES.5: Keep scopes small.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-scope) 2 - Small differences [M3-4-1](#page-55-0)

— AUTOSAR CONFIDENTIAL —

[reseats thewidget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-reseat)

[part owner.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-owner)

[smart pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrget)

[code".](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lib)

[scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-cond)

372 of 397

[std.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smart)

AUTOSAR AP Release 17-10

for a new rule. Smart pointers are a part of Language

a reference in this

a reference in this

a reference in this

a reference in this

a reference in this

a reference in this

principle; There is no need for a new

principle; There is no need for a new

from the [A7-](#page-110-0) [1-7,](#page-110-0) it is allowed to declare variables in for-statement initializer.

Standard.

rule.

rule.

rule.

rule.

rule.

rule.

rule.

rule.

4 - Rejected There is no need

2 - Small differences [A18-5-2](#page-282-0) Added as

2 - Small differences [A18-5-2](#page-282-0) Added as

2 - Small differences [A18-5-2](#page-282-0) Added as

2 - Small differences [A18-5-2](#page-282-0) Added as

2 - Small differences [A18-5-2](#page-282-0) Added as

2 - Small differences [A18-5-2](#page-282-0) Added as

2 - Small differences [M3-4-1](#page-55-0) As an exeception

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Design

4 - Rejected Design

[ES.9: Avoid ALL\\_CAPS names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-not-CAPS) 4 - Rejected AUTOSAR C++

2 - Small differences [A7-1-7](#page-110-0)

2 - Small differences [A2-11-1](#page-39-1)

2 - Small differences [M3-4-1](#page-55-0)

3 - Significant differences [A18-](#page-282-0)

2 - Small differences [A7-1-1](#page-104-1)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M3-4-1,](#page-55-0) [M8-](#page-129-0)

[ES.8: Avoid similar-looking names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-similar) 2 - Small differences [M2-10-1](#page-39-1)

[ES.20: Always initialize an object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-always) 2 - Small differences [M8-5-1](#page-129-0)

[ES.23: Prefer the {} initializer syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-list) 2 - Small differences [A8-5-2](#page-130-0)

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

373 of 397

[unrelated purposes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-recycle)

[nonlocal names longer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-length)

AUTOSAR AP Release 17-10

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

not recommended to use the auto specifier, but it is

AUTOSAR C++ Coding Guidelines does not force a programmer to use std::unique\_ptr, it is just highly recommended within examples and rationales.

"Unrelated" is highly context

dependent.

naming convention.

naming convention.

allowed.

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-1-5](#page-108-0) It is

[5-1](#page-129-0)

[5-2,](#page-282-0) [A15-1-](#page-223-0) [4,](#page-223-0) [A18-1-3](#page-274-0)

4 - Rejected This rule is vague.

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

374 of 397

[for arrays on the stack.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-stack)

[const variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lambda-init)

[text manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros)

[them unique names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-MACROS)

[or "functions".](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros2)

[names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ALL_CAPS)

[function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ellipses)

AUTOSAR AP Release 17-10

not be used, and it is recommended to use std::array

principle. There is no need for a new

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

[A6-4-1.](#page-95-1)

3 - Significant differences [A18-1-1](#page-273-0) C-style arrays shall

2 - Small differences [A16-0-1](#page-259-1) Usage of macros is

2 - Small differences [A16-0-1](#page-259-1) Usage of macros is

4 - Rejected AUTOSAR C++

4 - Rejected Design principle;

3 - Significant differences [A6-5-1](#page-98-0) It is recommended

3 - Significant differences [A6-5-2](#page-99-0) It is required that a

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Design

2 - Small differences [M2-10-1](#page-39-1)

2 - Small differences [A8-4-1](#page-126-0)

2 - Small differences [A6-5-2](#page-99-0)

2 - Small differences [M6-4-5](#page-95-1)

2 - Small differences [M6-5-3](#page-100-0)

2 - Small differences [A5-0-1](#page-62-1)

2 - Small differences [A5-0-1](#page-62-1)

2 - Small differences [A5-1-1](#page-72-0)

2 - Small differences [A4-10-1](#page-61-0)

2 - Small differences [A5-2-2](#page-82-0)

3 - Significant differences [A12-](#page-172-0)

2 - Small differences [A18-5-2](#page-282-0)

2 - Small differences [A18-5-3](#page-284-0)

2 - Small differences [M5-0-16](#page-70-0)

5 - Not yet analyzed - -

2 - Small differences [A4-7-1,](#page-59-0) [M5-](#page-65-0)

[0-6](#page-65-0)

[2-2,](#page-82-0) [A5-2-3,](#page-84-0) [A5-2-4](#page-85-0)

[8-3,](#page-172-0) [A18-9-](#page-292-0) [2,](#page-292-0) [A18-9-3](#page-293-0)

[A15-3-5](#page-241-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Vulnerabilities of std::move() are

The functionalities that could lead to slicing were

prohibited.

explained.

5 - Not yet analyzed - -

[ES.75: Avoid do-statements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-do) 2 - Small differences [A6-5-3](#page-100-0) [ES.76: Avoid goto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-goto) 2 - Small differences [A6-6-1](#page-102-0)

[ES.85: Make empty statements visible.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-empty) 2 - Small differences [M6-3-1,](#page-95-0) [M6-](#page-95-1)

[ES.48: Avoid casts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts) 2 - Small differences [A5-2-1,](#page-81-0) [A5-](#page-82-0)

[ES.50: Don't cast away const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-const) 2 - Small differences [A5-2-3](#page-84-0)

[ES.63: Don't slice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-slice) 3 - Significant differences [A12-8-6,](#page-177-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected

[ES.74: Prefer to declare a loop](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-init) [variable in the initializer part of a for-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-init)

[ES.78: Always end a non-empty case](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-break)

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

[ES.56: Write std::move\(\) only when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move) [you need to explicitly move an object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move)

[ES.60: Avoid new and delete outside](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-new) [resource management functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-new)

[ES.61: Delete arrays using delete\[\]](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-del)

[ES.62: Don't compare pointers into](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-arr2)

[and non-arrays using delete.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-del)

[precedence, parenthesize.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-parens)

[undefined order of evaluation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-order)

[and straightforward.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ptr)

[symbolic constants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-magic)

[ES.40: Avoid complicated expressions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-complicated) 4 - Rejected

[statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-init)

[with a break.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-break)

[loops.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-loop-counter)

[NULL.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-nullptr)

[named cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-named)

[checking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-range-checking)

[to another scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move)

[different arrays.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-arr2)

375 of 397

AUTOSAR AP Release 17-10

each identifier is defined in a block that minimizes its

visibility.

3 - Significant differences [M3-4-1](#page-55-0) It is required that

[4-1,](#page-95-1) [M6-4-1](#page-95-1)

[Per.1: Don't optimize without reason.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-reason) 4 - Rejected Implementation

[Per.2: Don't optimize prematurely.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-Knuth) 4 - Rejected Implementation

[Per.7: Design to enable optimization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-efficiency) 4 - Rejected Design

[Per.19: Access memory predictably.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-access) 5 - Not yet analyzed - -

[Per.10: Rely on the static type system.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-type) 4 - Rejected Implementation

— AUTOSAR CONFIDENTIAL —

[ES.103: Don't overflow.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-overflow) 2 - Small differences [A4-7-1](#page-59-0) [ES.104: Don't underflow.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-underflow) 2 - Small differences [A4-7-1](#page-59-0) [ES.105: Don't divide by zero.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-zero) 2 - Small differences [A5-5-1](#page-91-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Implementation

4 - Rejected Implementation

4 - Rejected Implementation

4 - Rejected Implementation

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M5-0-21](#page-72-1)

[ES.100: Don't mix signed and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-mix)

[ES.101: Use unsigned types for bit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unsigned)

[ES.102: Use signed types for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-signed)

[Per.3: Don't optimize something that's](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-critical)

[Per.4: Don't assume that complicated](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple) [code is necessarily faster than simple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple)

[Per.5: Don't assume that low-level](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low) [code is necessarily faster than high-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low)

[Per.6: Don't make claims about](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-measure) [performance without measurements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-measure)

[not performance critical.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-critical)

[code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple)

[level code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low)

376 of 397

[unsigned arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-mix)

[manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unsigned)

[arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-signed)

AUTOSAR AP Release 17-10

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

rule.

rule.

rule.

rule.

rule.

rule.

rule.

rule.

[CP.2: Avoid data races.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-races) 5 - Not yet analyzed The "Concurrency

— AUTOSAR CONFIDENTIAL —

[CP.1: Assume that your code will run](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-multi) [as part of a multi-threaded program.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-multi)

[CP.3: Minimize explicit sharing of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data)

[CP.4: Think in terms of tasks, rather](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-task)

[CP.8: Don't try to use volatile for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile)

[CP.20: Use RAII, never plain](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii)

[CP.21: Use std::lock\(\) to acquire](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lock)

[writable data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data)

[than threads.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-task)

[synchronization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile)

[lock\(\)/unlock\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii)

[multiple mutexes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lock)

377 of 397

AUTOSAR AP Release 17-10

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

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

55 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

[CP.22: Never call unknown code while](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-unknown) [holding a lock \(e.g., a callback\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-unknown)

[CP.23: Think of a joining thread as a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join)

[CP.24: Think of a detached thread as a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detach)

[CP.25: Prefer gsl::raii\\_thread over](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii_thread) [std::thread unless you plan to detach\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii_thread)

[CP.26: Prefer gsl::detached\\_thread](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detached_thread) [over std::thread if you plan to detach\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detached_thread)

[CP.27: Use plain std::thread for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread) [threads that detach based on a run-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread)

[CP.28: Remember to join scoped](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join-undetached) [threads that are not detach\(\)ed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join-undetached)

[time condition \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread)

378 of 397

[scoped container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join)

[global container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detach)

AUTOSAR AP Release 17-10

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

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

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[CP.40: Minimize context switching.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-switch) 5 - Not yet analyzed The "Concurrency

[CP.42: Don't wait without a condition.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-wait) 5 - Not yet analyzed The "Concurrency

— AUTOSAR CONFIDENTIAL —

[CP.30: Do not pass pointers to local](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RRconc-pass)

[CP.31: Pass small amounts of data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value) [between threads by value, rather than](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value)

[\[CP.32: To share ownership between](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-shared) [unrelated threads use shared\\_ptr.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-shared)

[CP.41: Minimize thread creation and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-create)

[CP.43: Minimize time spent in a critical](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-time)

[destruction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-create)

[section.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-time)

379 of 397

[variables to non-raii\\_threads.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RRconc-pass)

[by reference or pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value)

AUTOSAR AP Release 17-10

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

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

55 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

[CP.44: Remember to name your](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-name)

[P.50: Define a mutex together with the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-mutex)

[CP.60: Use a future to return a value](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-future)

[CP.61: Use a async\(\) to spawn a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-async)

[CP.100: Don't](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree) [use lock-free programming unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree)

[CP.101: Distrust your](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-distrust) [hardware/compiler combination.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-distrust)

[lock\\_guards and unique\\_locks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-name)

[data it guards.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-mutex)

[from a concurrent task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-future)

[concurrent task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-async)

[absolutely have to.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree)

380 of 397

AUTOSAR AP Release 17-10

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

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

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[CP.102: Carefully study the literature.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-literature) 5 - Not yet analyzed The "Concurrency

[CP.110: Do not write your own double](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double)[checked locking for initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double)

[CP.111: Use a conventional pattern](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern) [if you really need double-checked](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern)

[CP.200: Use volatile only to talk to non-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile2)

[E.1: Develop an error-handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design)

[E.2: Throw an exception to signal that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw) [a function can't perform its assigned](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw)

[E.3: Use exceptions for error handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

[E.4: Design your error-handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design-invariants)

[E.5: Let a constructor establish an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-invariant)

[invariant, and throw if it cannot.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-invariant)

[strategy early in a design.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design)

[strategy around invariants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design-invariants)

[locking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern)

[C++ memory.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile2)

[task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw)

[only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

381 of 397

AUTOSAR AP Release 17-10

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

future.

future.

future.

rule.

rule.

rule.

rule.

rule.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

4 - Rejected Design

4 - Rejected Design

2 - Small differences [A15-0-1](#page-202-0)

2 - Small differences [A15-0-1](#page-202-0)

2 - Small differences [A15-2-2](#page-229-0)

[E.6: Use RAII to prevent leaks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-raii) 4 - Rejected Design

[E.7: State your preconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-precondition) 4 - Rejected Design

[E.8: State your postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-postcondition) 4 - Rejected Design

2 - Small differences [A15-4-4](#page-246-0)

2 - Small differences [A15-3-5](#page-241-0)

2 - Small differences [A15-5-1](#page-251-0)

2 - Small differences [A15-3-1,](#page-232-0)

[E.12: Use noexcept when exiting](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept) [a function because of a throw is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

[E.13: Never throw while being the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

[E.14: Use purpose-designed user](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)[defined types as exceptions \(not built-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

[Catch exceptions from a hierarchy by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

[E.16: Destructors, deallocation, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

[E.17: Don't try to catch every](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-not-always)

[E.18: Minimize the use of explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-catch)

[E.19: Use a final\\_action object to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally) [express cleanup if no suitable resource](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally)

[E.25: If you can't throw](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii) [exceptions, simulate RAII for resource](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii)

[impossible or unacceptable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

[direct owner of an object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

[in types\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

[E.15:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

[reference.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

[try/catch.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-catch)

[handle is available.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally)

[management.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii)

382 of 397

[swap must never fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

[exception in every function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-not-always)

AUTOSAR AP Release 17-10

release all acquired resources and objects before a throw or a return

required that userdefined exceptions

from std::exception

AUTOSAR C++ Coding Guidelines introduces checked and unchecked

Whether they

be propagated or caught, It depends on the type of an

principle; There is no need for a new

finally is not part of the C++ Language

pattern; There is no need for a new rule. On the other hand, usage of RAII is recommended in the example of the

exceptions.

exception.

rule.

Standard.

[A15-1-4.](#page-223-0)

should

statement.

inherit

class.

3 - Significant differences [A15-1-4](#page-223-0) It is required to

3 - Significant differences [A15-1-1](#page-217-0) It is

[A15-3-2](#page-234-0)

4 - Rejected Implementation

3 - Rejected the RAII is a coding

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected The

[E.26: If you can't throw exceptions,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-crash)

[E.27: If you can't throw exceptions, use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-codes)

[E.28: Avoid error handling based on](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw)

[Con.1: By default, make objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-immutable)

[Con.2: By default, make member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-fct)

[Con.3: By default, pass pointers and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-ref)

[Con.4: Use const to define objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const) [with values that do not change after](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const)

[Con.5: Use constexpr for values that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr) [can be computed at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

[T.1: Use templates to raise the level of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-raise)

[T.2: Use templates to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo) [express algorithms that apply to many](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo)

[T.3: Use templates to express](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cont)

[T.4: Use templates to express syntax](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-expr)

[T.5: Combine](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo) [generic and OO techniques to amplify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo)

[their strengths, not their costs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo)

[consider failing fast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-crash)

[error codes systematically.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-codes)

[global state \(e.g. errno\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw)

[immutable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-immutable)

[functions const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-fct)

[construction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const)

[references to consts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-ref)

[abstraction of code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-raise)

[argument types.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo)

[containers and ranges.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cont)

[tree manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-expr)

383 of 397

AUTOSAR AP Release 17-10

rule.

handling

[M0-3-2.](#page-26-1)

principle; There is no need for a new

Coding Guidelines does not force any specific error

mechanism. It requires that every error information will be tested, see:

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

rule.

rule.

rule.

rule.

rule.

4 - Rejected Implementation

4 - Rejected AUTOSAR C++

2 - Small differences [M19-3-1](#page-295-1)

2 - Small differences [A7-1-1](#page-104-1)

2 - Small differences [M9-3-3](#page-138-0)

2 - Small differences [M7-1-2](#page-106-0)

2 - Small differences [A7-1-1](#page-104-1)

2 - Small differences [A7-1-2](#page-104-2)

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[T.22: Specify axioms for concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-axiom) 4 - Rejected Concepts are not

— AUTOSAR CONFIDENTIAL —

[T.10: Specify concepts for all template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concepts)

[T.11: Whenever possible use standard](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-concepts)

[T.12: Prefer concept names over auto](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-auto)

[T.13: Prefer the shorthand notation for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand) [simple, single-type argument](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand)

[T.20: Avoid "concepts" without](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-low)

[T.21: Require a complete set of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RT-operations)

[T.23: Differentiate a refined concept](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine) [from its more general case by adding](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine)

[T.24: Use tag classes or traits to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag) [differentiate concepts that differ only in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag)

[T.25: Avoid complementary](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-not)

[arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concepts)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-concepts)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand)

[for local variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-auto)

[meaningful semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-low)

[operations for a concept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RT-operations)

[new use patterns..](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine)

[semantics..](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag)

[constraints.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-not)

384 of 397

AUTOSAR AP Release 17-10

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

Language Standard.

Language Standard.

Language Standard.

Language Standard.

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

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

[T.26: Prefer to define concepts in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use) [terms of use-patterns rather than](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use)

[T.40: Use function objects to pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fo)

[T.41: Require only essential properties](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-essential)

[T.42: Use template aliases to simplify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias) [notation and hide implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias)

[T.43: Prefer using over typedef for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-using)

[T.44: Use function templates to deduce](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce) [class template argument types \(where](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce)

[T.46: Require template arguments to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-regular) [be at least Regular or SemiRegular.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-regular)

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

[implementations of a function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag-dispatch)

[templates to avoid ambiguities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cast)

[simple syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use)

[details.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias)

[feasible\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce)

[erasure.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-erasure)

[dependencies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-depend)

[base class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nondependent)

[T.65:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag-dispatch)

[members \(SCARY\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-scary)

[customization point.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-customization)

[hierarchy.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-hier)

385 of 397

[defining aliases.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-using)

[with common names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-visible)

[operations to algorithms.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fo)

[in a template's concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-essential)

AUTOSAR AP Release 17-10

part of the C++14

principle; There is no need for a new

part of the C++14

principle; There is no need for a new

rule.

Language Standard.

rule.

Language Standard.

4 - Rejected Concepts are not

4 - Rejected Implementation

4 - Rejected Concepts are not

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

2 - Small differences [A14-1-1,](#page-192-2)

2 - Small differences [A8-5-2](#page-130-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Implementation

[A14-7-1](#page-195-1)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A7-1-6](#page-109-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

[A14-8-1](#page-197-0)

[A18-0-1](#page-271-2)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M14-8-1,](#page-197-0)

2 - Small differences [A14-1-1](#page-192-2)

4 - Rejected

— AUTOSAR CONFIDENTIAL —

[CPL.1: Prefer C++ to C.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-C) 2 - Small differences [A17-1-1,](#page-269-0)

2 - Small differences [A8-4-1](#page-126-0)

[T.81: Do not mix hierarchies and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-array)

[T.83: Do not declare a member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-virtual)

[T.84: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi) [a non-template core implementation to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi) [provide an ABI-stable interface.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi)

[T.100: Use variadic templates when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic) [you need a function that takes a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic) [variable number of arguments of a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic)

[T.103: Don't use variadic templates for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic-not)

[T.120: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta) [template metaprogramming only when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta)

[T.121: Use template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate) [metaprogramming primarily to emulate](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate)

[T.122: Use templates \(usually template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp) [aliases\) to compute types at compile](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp)

[T.123: Use constexpr functions to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fct) [compute values at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fct)

[T.124: Prefer to use standard-library](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-tmp)

[T.125: If you need to go beyond the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lib) [standard-library TMP facilities, use an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lib)

[T.140: Name all operations with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-name)

[T.141: Use an unnamed lambda if you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda) [need a simple function object in one](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda)

[T.142?: Use template variables to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-var)

[T.143: Don't write unintentionally](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nongeneric)

[T.144: Don't specialize function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-specialize-function)

[T.150: Check that a class matches a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

[CPL.2: If you must use C, use the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-subset) [common subset of C and C++, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-subset)

[CPL.3: If you must use C for interfaces,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-interface) [use C++ in the calling code using such](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-interface)

[concept using static\\_assert.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

[compile the C code as C++.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-subset)

[homogeneous argument lists.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic-not)

[function template virtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-virtual)

[variety of types.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic)

[you really need to.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate)

[TMP facilities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-tmp)

[existing library.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lib)

[place only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda)

[templates.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-specialize-function)

[interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-interface)

386 of 397

[potential for reuse.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-name)

[simplify notation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-var)

[nongeneric code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nongeneric)

[time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp)

[arrays.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-array)

3 - Significant differences [A3-1-2,](#page-48-0) [A3-](#page-49-0)

2 - Small differences [A3-1-1](#page-47-1)

2 - Small differences [M3-2-2,](#page-50-0) [A3-](#page-51-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Design

5 - Not yet analyzed Not yet analyzed,

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M16-0-1](#page-260-0)

2 - Small differences [M7-3-6](#page-117-0)

2 - Small differences [M16-2-3](#page-262-1)

2 - Small differences [M7-3-3](#page-117-0)

2 - Small differences [A18-1-1](#page-273-0)

2 - Small differences [M5-2-2](#page-81-0)

2 - Small differences [A5-2-3](#page-84-0)

— AUTOSAR CONFIDENTIAL —

[SL.1: Use libraries wherever possible.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-lib) 4 - Rejected Design

[SL.io.50: Avoid endl.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rio-endl) 5 - Not yet analyzed - -

[Type.1: Don't use reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-reinterpretcast) 2 - Small differences [A5-2-4](#page-85-0)

[1-3](#page-49-0)

[3-1](#page-51-0)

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

[SL.con.1: Prefer using STL array or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-arrays)

[SL.con.2: Prefer using STL vector by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector) [default unless you have a reason to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector)

[Don't use static\\_cast downcasts. Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

[Type.3: Don't use const\\_cast to cast](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-constcast)

[vector instead of a C array.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-arrays)

[use a different container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector)

[dynamic\\_cast instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

[away const \(i.e., at all\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-constcast)

[used in multiple source files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-declaration-header)

[file\(s\) that defines its interface.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-consistency)

[declarations in a file.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-include-order)

[among source files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-cycles)

[convention.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-file-suffix)

[definitions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-inline)

[a header file.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-using-directive)

[files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-guards)

[a header.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed)

[other libraries.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-sl)

[Type.2:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

387 of 397

AUTOSAR AP Release 17-10

For header file names, AUTOSAR C++ Coding Guidelines allows either ".h", ".hpp" or ".hxx" extension.

principle; There is no need for a new

principle; There is no need for a new

this rule will be address later.

rule.

rule.

2 - Small differences [A5-2-2](#page-82-0)

2 - Small differences [M8-5-1](#page-129-0)

2 - Small differences [M8-5-1](#page-129-0)

2 - Small differences [A9-5-1](#page-139-0)

2 - Small differences [A8-4-1](#page-126-0)

2 - Small differences [M5-0-15](#page-70-0)

2 - Small differences [A5-2-5](#page-86-0)

[NL.2: State intent in comments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments-intent) 4 - Rejected AUTOSAR C++

[NL.3: Keep comments crisp.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments-crisp) 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

naming convention.

naming convention.

naming convention.

naming convention.

[Type.4: Don't](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast) [use C-style \(T\) expression casts that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast) [would perform a static\\_cast downcast,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast)

[Type.5: Don't use a variable before it](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-init)

[Type.6: Always initialize a member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-memberinit)

[Type.7: Avoid accessing members of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-unions) [raw unions. Prefer variant instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-unions)

[Type.8: Avoid reading from varargs](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-varargs) [or passing vararg arguments. Prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-varargs) [variadic template parameters instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-varargs)

[Bounds.1: Don't use pointer arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arithmetic)

[Bounds.2: Only index into arrays using](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arrayindex)

[Bounds.4: Don't use standard library](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-stdlib) [functions and types that are not](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-stdlib)

[NL.1: Don't say in comments what can](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments)

[NL.4: Maintain a consistent indentation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-indent)

[style.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-indent)

388 of 397

[Bounds.3: No array-to-pointer decay.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-decay) 2 - Small differences [M5-2-12](#page-88-0)

[const\\_cast, or reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-cstylecast)

[has been initialized.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-init)

[Use span instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arithmetic)

[bounds-checked.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-stdlib)

[constant expressions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arrayindex)

[be clearly stated in code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments)

[variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-memberinit)

[NL.8: Use a consistent naming style.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name) 4 - Rejected AUTOSAR C++

[NL.10: Avoid CamelCase.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-camel) 4 - Rejected AUTOSAR C++

[NL.15: Use spaces sparingly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-space) 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

[NL.5 Don't encode type information in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-type)

[NL.7: Make the length of a name](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length) [roughly proportional to the length of its](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length)

[NL.9: Use ALL\\_CAPS for macro](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-all-caps)

[names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-type)

[scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length)

[names only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-all-caps)

389 of 397

AUTOSAR AP Release 17-10

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

naming convention.

naming convention.

naming convention.

naming convention.

naming convention.

naming convention.

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

[NL.17: Use K&R-derived layout.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-knr) 4 - Rejected AUTOSAR C++

2 - Small differences [M2-10-1](#page-39-1)

2 - Small differences [A7-1-7](#page-110-0)

**Table A.5: ISOCPP**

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

390 of 397

[member declaration order.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-order)

AUTOSAR AP Release 17-10

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

declarations only.

naming convention.

naming convention.

naming convention.

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-1-7](#page-110-0) It is required for

<span id="page-390-2"></span>Real-time application (RTA) A real-time application is a program that guarantees response

cvalue expression An expression that should not undergo further conversions, either

<span id="page-390-1"></span>Ownership Ownership of a resource means that the resource's lifetime is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

implicitly or explicitly, is called a cvalue expression.

hardware platform.

MISRA Motor Industry Software Reliability Association.

instance lifetime.

HIC++ High Integrity C++ Coding Standard.

within defined time constraints. The latency must be less than a defined value, usually measured in seconds or milliseconds. Whether or not a given application program qualifies as an RTA depends on the worst-case execution time (WCET) - the maximum length of time a defined task requires on a given

fully managed by the single class instance or tied with the class

<span id="page-390-0"></span>**B Glossary**

391 of 397

**Abbreviation / Acronym: Description:**

program.

unit where it is odr-used.

requires it to be complete.

long as all of the following is true:

One definition rule The rule states that:

AUTOSAR AP Release 17-10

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

392 of 397

declarations, but only one definition is allowed.

<span id="page-392-0"></span>POD Type POD (Plain Old Data) type is the type that is compatible with

• has no virtual functions

• has a trivial destructor • has a default constructor

members

• has no virtual base classes

directly in its binary form.

<span id="page-392-2"></span>Trivially Copyable Class A class that:

<span id="page-392-1"></span>Standard-Layout Class A class that:

393 of 397

types used in the C programming language, can be manipulated using C library functions, and can be exchanged with C libraries

• has no non-trivial default constructors

• has no non-trivial copy and move constructors

• has no non-trivial copy and move assignment operators

• has no non-static data members of type non-standardlayout class (or array of such types) or reference • has no virtual functions and no virtual base classes

• has the same access control for all non-static data

• has at most one base class subobject of any given type • has all non-static data members and bit-fields in the class and its base classes first declared in the same class • has no element of the set M(X) of types as a base class

**–** If X is a non-union class type, the set M(X) is empty if X has no (possibly inherited) non-static data members; otherwise, it consists of the type of the first non-static data member of X (where said member may be an anonymous union), X0, and the

**–** If X is a union type, the set M(X) is the union of all M(Ui) and the set containing all Ui, where each Ui is the type of the i-th non-static data member of X. **–** If X is a non-class type, the set M(X) is empty.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• has no non-standard-layout base classes

where M(X) is defined as follows:

elements of M(X0).

— AUTOSAR CONFIDENTIAL —

<span id="page-393-0"></span>Dataflow Anomaly The state of a variable at a point in a program can be described using the following terms:

an expression).

before the specified use.

never subsequently used.

with no intermediate use.

Dead Code Dead code (also known as redundant code) consists of evaluated

Unreachable Code Unreachable code is code to which there is no syntactic (control

<span id="page-393-2"></span>Diamond Problem The "diamond problem" is an ambiguity that arises when two

<span id="page-393-3"></span>Interface class An interface class is a class which has following properties:

constexpr

basic formats.

requirement.

394 of 397

<span id="page-393-1"></span>Extended precision format The IEEE Standard for Floating-Point Arithmetic (IEEE 754)

<span id="page-393-4"></span>Fundamental types C++ built-in types defined in C++ Language Standard [\[3\]](#page-300-1) in

— AUTOSAR CONFIDENTIAL —

See: [Wikipedia.org](https://en.wikipedia.org/wiki/Multiple_inheritance) for more details.

a value.

defined:

indirectly.

AUTOSAR AP Release 17-10

• Undefined (U): The value of the variable is indeterminate. • Referenced (R): The variable is used in some way (e.g. in

• Defined (D): The variable is explicitly initialized or assigned

• UR dataflow anomaly: Variable not assigned a value

• DU dataflow anomaly: Variable is assigned a value that is

• DD dataflow anomaly: Variable is assigned a value twice

expressions whose removal would not affect the output program.

flow) path, e.g. a function which is never called, either directly or

classes B and C inherit from A, and class D inherits from both B and C. If there is a method provided by class A, that is overriden in both B and C and D does not override it, then there is an ambiguity which version of the method does D actually inherit.

• if there are any, all methods are public pure virtual

• if there are any, all data members are public static

specifies extended precision formats, that are recommended for allowing a greater precision format than that provided by the

For an extended format the exponent range must be as great as that of the next wider basic format. For instance, 64-bit extended precision binary number must have an "exponent max" of at least 16383, which is equal to "exponent max" of 128 bit binary floating-point. The 80-bit extended format meets this

chapter 3.9.1, e.g. char, signed char, unsigned char, int, long long int, wchar\_t, bool, float, double, void, std::nullptr\_t, etc.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Given the above, the following dataflow anomalies can be

<span id="page-394-5"></span>Scalar types A scalar type is a type that provides built-in functionality for the

• floating point types

lvalue An lvalue represents an object that occupies identifiable location

xvalue An xvalue refers to an object, usually near the end of its lifetime, so that its resources may be moved.

<span id="page-394-6"></span>prvalue A prvalue is an rvalue that is not an xvalue, e.g. a literal (such as

empty initializer list.

initialization.

type is not a reference is a prvalue.

initialization with an xvalue argument.

copy assignment operator for class types.

— AUTOSAR CONFIDENTIAL —

• scoped and unscoped enumerations

• integral types

• pointers

• std::nullptr\_t

types:

glvalue A glvalue is an lvalue or an xvalue.

rvalue An rvalue is an xvalue or a prvalue.

<span id="page-394-0"></span>Implicitly-defined default

<span id="page-394-1"></span>Implicitly-defined copy

<span id="page-394-2"></span>Implicitly-defined move

<span id="page-394-3"></span>Implicitly-defined copy

<span id="page-394-4"></span>Implicitly-defined move

assignment operator

assignment operator

395 of 397

constructor

constructor

constructor

in memory.

addition operator without overloads. Following types are scalar

true, nullptr, etc.) or the result of calling a function whose return

Implicitly-defined default constructor calls default constructors of its base classes and non-static data members. It has exactly the same effect as a user-defined constructor with empty body and

Implicitly-defined copy constructor of a class type (class or struct) performs full member-wise copy of the object's bases and nonstatic data members, in their initialization order, using direct

Implicitly-defined move constructor of a class type (class or struct) performs full member-wise move of the object's bases and non-static members, in their initialization order, using direct

Implicitly-defined copy assignment operator of a class type (class or struct) performs full member-wise copy assignment of the object's bases and non-static data members, in their initialization order, using built-in assignment for the scalars and

Implicitly-defined move assignment operator of a class type (class or struct) performs full member-wise move assignment of the object's direct bases and immediate non-static data members, in their initialization order, using built-in assignment for the scalars, member-wise move-assignment for arrays, and move assignment operator for class types (called non-virtually).

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-395-0"></span>Implicitly-defined destructor Implicitly-defined destructor has an empty body. After the body of

the destructors of all virtual bases.

**Table B.1: Acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

396 of 397

the destructor is executed, the destructors for all non-static nonvariant data members of the class are called, in reverse order of declaration. Then it calls destructors of all direct non-virtual base classes, in reverse order of construction, and then it calls

This section shows changes done between document releases.

Title, example, exceptions [A7-1-7,](#page-110-0) [A15-0-4,](#page-210-0) [A15-0-5,](#page-212-0) [A15-3-1,](#page-232-0) [A18-5-2](#page-282-0)

MISRA review changes [A0-1-3,](#page-20-0) [A2-11-5,](#page-44-1) [A5-1-7,](#page-79-0) [M10-1-2](#page-143-0)

References [A0-4-3,](#page-28-0) [M3-4-1,](#page-55-0) [M5-2-12,](#page-88-0) [A5-0-1,](#page-62-1) [A5-1-2,](#page-74-0) [A5-1-4,](#page-76-0) [A6-5-2,](#page-99-0) [M7-](#page-106-0)

New rule [A0-1-4,](#page-22-0) [A0-1-5,](#page-24-0) [A6-5-3,](#page-100-0) [A8-4-4,](#page-127-0) [A9-5-1,](#page-139-0) [A12-1-5,](#page-161-0) [A12-1-6,](#page-162-0) [A13-](#page-190-0)

Other Traceability updated for HIC (see [A.2\)](#page-320-0), CERT (see [A.4\)](#page-348-0), C++

**Table C.1: Changelog for release 17-10.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[A18-5-2,](#page-282-0) [A18-9-2](#page-292-0)

[5-2,](#page-190-0) [A18-1-6,](#page-277-0) [A18-5-8](#page-290-0)

[1-2,](#page-106-0) [M7-5-2,](#page-120-0) [A7-1-1,](#page-104-1) [A7-1-7,](#page-110-0) [A8-4-1,](#page-126-0) [M9-3-3,](#page-138-0) [A12-0-1,](#page-155-1) [A12-8-6,](#page-177-0)

Core Guideline (see [A.5\)](#page-358-0). Added changelog appendix chapter.

**Type of change: Modified rules:**

Rule classification [A9-3-1](#page-136-1)

<span id="page-396-1"></span>**C Changelog**

<span id="page-396-0"></span>**Release 17-10**

397 of 397